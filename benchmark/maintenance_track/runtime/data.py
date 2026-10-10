"""Filesystem Data model and structural validation."""

from __future__ import annotations

import shutil
from dataclasses import dataclass
from pathlib import Path, PurePosixPath
from typing import Any, Dict, Iterator, List, Mapping, Optional, Tuple

from ..common import (
    BenchmarkError,
    DIFFICULTIES,
    clone_json,
    read_json,
    require,
    require_exact_keys,
    require_id,
    require_list,
    require_mapping,
    write_json,
)


VALUE_TYPES = {
    "string", "integer", "number", "boolean", "item_ref", "first_level_graph_ref",
    "second_level_graph_ref", "connection_ref",
}


@dataclass
class Record:
    target_kind: str
    id: str
    path: Path
    data: Dict[str, Any]
    relative: str


def is_value_type(value: Any, value_type: str) -> bool:
    is_list = value_type.endswith("_list")
    base = value_type[:-5] if is_list else value_type
    if is_list:
        return isinstance(value, list) and all(is_value_type(item, base) for item in value)
    if base in ("string", "item_ref", "first_level_graph_ref", "second_level_graph_ref", "connection_ref"):
        return isinstance(value, str) and bool(value)
    if base == "integer":
        return isinstance(value, int) and not isinstance(value, bool)
    if base == "number":
        return isinstance(value, (int, float)) and not isinstance(value, bool)
    if base == "boolean":
        return isinstance(value, bool)
    return False


def validate_field_specs(value: Any, label: str) -> Dict[str, Dict[str, Any]]:
    result: Dict[str, Dict[str, Any]] = {}
    for name, raw in require_mapping(value, label).items():
        require_id(name, "%s field" % label)
        spec = dict(require_mapping(raw, "%s.%s" % (label, name)))
        require_exact_keys(spec, ("value_type", "nullable", "description"), "%s.%s" % (label, name))
        value_type = spec["value_type"]
        base = value_type[:-5] if isinstance(value_type, str) and value_type.endswith("_list") else value_type
        require(base in VALUE_TYPES, "%s.%s has invalid value_type" % (label, name))
        require(isinstance(spec["nullable"], bool), "%s.%s nullable must be boolean" % (label, name))
        require(isinstance(spec["description"], str), "%s.%s description must be string" % (label, name))
        result[name] = spec
    return result


def iter_records(root: Path, include_log: bool = False) -> Iterator[Record]:
    graph = root / "Graph"
    if (graph / "meta.json").is_file():
        document = dict(require_mapping(read_json(graph / "meta.json"), "Graph/meta.json"))
        yield Record("graph_root", str(document.get("id")), graph / "meta.json", document, "Graph/meta.json")
    if (graph / "connections.json").is_file():
        document = dict(require_mapping(read_json(graph / "connections.json"), "Graph/connections.json"))
        for connection_id, connection in require_mapping(document.get("connections"), "connections").items():
            yield Record(
                "connection", connection_id, graph / "connections.json", dict(require_mapping(connection, "connection")),
                "Graph/connections.json#connections.%s" % connection_id,
            )
    if graph.is_dir():
        for directory in sorted(p for p in graph.iterdir() if p.is_dir()):
            meta_path = directory / "meta.json"
            if not meta_path.is_file():
                continue
            meta = dict(require_mapping(read_json(meta_path), str(meta_path)))
            yield Record("first_level_graph", str(meta.get("id")), meta_path, meta, meta_path.relative_to(root).as_posix())
            for path in sorted(p for p in directory.glob("*.json") if p.name != "meta.json"):
                value = dict(require_mapping(read_json(path), str(path)))
                yield Record("second_level_graph", str(value.get("id")), path, value, path.relative_to(root).as_posix())
    item_root = root / "Item"
    if item_root.is_dir():
        for directory in sorted(p for p in item_root.iterdir() if p.is_dir()):
            type_path = directory / "type.json"
            if type_path.is_file():
                value = dict(require_mapping(read_json(type_path), str(type_path)))
                yield Record("item_type", str(value.get("id")), type_path, value, type_path.relative_to(root).as_posix())
            for path in sorted(p for p in directory.glob("*.json") if p.name != "type.json"):
                value = dict(require_mapping(read_json(path), str(path)))
                yield Record("item", str(value.get("id")), path, value, path.relative_to(root).as_posix())
    logic_root = root / "Logic"
    if logic_root.is_dir():
        for path in sorted(logic_root.glob("*.json")):
            value = dict(require_mapping(read_json(path), str(path)))
            yield Record("logic", str(value.get("id")), path, value, path.relative_to(root).as_posix())
    if include_log:
        log_root = root / "Log"
        for path in sorted(log_root.rglob("*.json")) if log_root.is_dir() else []:
            value = dict(require_mapping(read_json(path), str(path)))
            yield Record("log", path.relative_to(log_root).as_posix(), path, value, path.relative_to(root).as_posix())


def index_records(root: Path, include_log: bool = False) -> Dict[Tuple[str, str], Record]:
    result: Dict[Tuple[str, str], Record] = {}
    namespace_ids = set()
    graph_kinds = {"graph_root", "first_level_graph", "second_level_graph", "connection"}
    for record in iter_records(root, include_log=include_log):
        key = (record.target_kind, record.id)
        require(key not in result, "duplicate %s id %s" % key)
        namespace = "graph" if record.target_kind in graph_kinds else record.target_kind
        namespace_key = (namespace, record.id)
        require(namespace_key not in namespace_ids, "duplicate %s id %s" % namespace_key)
        namespace_ids.add(namespace_key)
        result[key] = record
    return result


def validate_round_preset(fragment: Path, difficulty: str) -> None:
    """Enforce that Runner never injects a Data kind delegated to the Agent."""
    require(difficulty in DIFFICULTIES, "unknown difficulty")
    forbidden_domains = {
        "easy": (),
        "hard": ("Logic",),
        "extreme": ("Item", "Logic"),
    }[difficulty]
    for domain in forbidden_domains:
        root = fragment / domain
        files = list(root.rglob("*.json")) if root.is_dir() else []
        require(not files, "%s Round preset cannot inject %s" % (difficulty, domain))


def validate_asset_path(value: Any) -> None:
    """Validate the non-authoritative pointer without resolving its resource."""
    if value is None:
        return
    require(isinstance(value, str) and bool(value), "asset_path must be null or a relative asset descriptor")
    path = PurePosixPath(value)
    require(
        not path.is_absolute()
        and value.startswith("Assets/")
        and value.endswith(".json")
        and "\\" not in value
        and ":" not in value
        and all(part not in ("", ".", "..") for part in value.split("/")),
        "asset_path must stay inside Assets/ and reference a JSON descriptor",
    )


def validate_agent_construct_record(
    target_kind: str,
    value: Mapping[str, Any],
    previous: Optional[Mapping[str, Any]] = None,
) -> None:
    """Enforce runtime authority over required ``asset_path`` fields.

    ``validate_data`` accepts Case-authored ``asset_path`` values for Type and
    Item records.  Runtime construction has narrower authority: an Agent must
    preserve the required field but cannot select presentation assets.  Logic
    also carries the field, but it is reserved and fixed to ``null`` throughout
    the current pipeline.  Keeping this check at the construction boundary
    avoids treating a cosmetic choice as an authoritative world mutation.
    """
    if target_kind not in {"item_type", "item", "logic"}:
        return
    require("asset_path" in value, "%s asset_path is required" % target_kind)
    if target_kind == "logic":
        require(
            value["asset_path"] is None,
            "logic asset_path is reserved and must remain null",
        )
        return
    if previous is None:
        require(
            value["asset_path"] is None,
            "%s asset_path is Case-owned and must be null when created by the Agent"
            % target_kind,
        )
    else:
        require(
            value["asset_path"] == previous.get("asset_path"),
            "%s asset_path is Case-owned and must remain unchanged on Agent update"
            % target_kind,
        )


def _validate_graph(root: Path) -> None:
    graph = root / "Graph"
    meta = require_mapping(read_json(graph / "meta.json"), "Graph/meta.json")
    require_exact_keys(meta, ("kind", "type", "id", "name", "description", "first_level_graph_ids", "asset_path"), "Graph/meta.json")
    require(meta["kind"] == "graph" and meta["type"] == "graph_root_meta", "invalid Graph root kind/type")
    root_id = require_id(meta["id"], "Graph root id")
    require(isinstance(meta["name"], str) and isinstance(meta["description"], str), "Graph root name/description must be strings")
    first_ids = require_list(meta["first_level_graph_ids"], "first_level_graph_ids")
    require(len(first_ids) == len(set(first_ids)), "duplicate first_level_graph_ids")
    actual_first = sorted(p.name for p in graph.iterdir() if p.is_dir())
    require(sorted(first_ids) == actual_first, "Graph root first_level_graph_ids do not match directories")
    second_ids = set()
    coordinates: Dict[str, set] = {}
    for first_id in first_ids:
        require_id(first_id, "first-level id")
        directory = graph / first_id
        first = require_mapping(read_json(directory / "meta.json"), "%s/meta.json" % first_id)
        require_exact_keys(first, ("kind", "type", "id", "parent_id", "name", "description", "second_level_graph_ids", "cell_size", "asset_path"), "%s/meta.json" % first_id)
        require(first["kind"] == "graph" and first["type"] == "first_level_graph_meta", "invalid first-level kind/type")
        require(first["id"] == first_id and first["parent_id"] == root_id, "invalid first-level id or parent")
        require(isinstance(first["name"], str) and isinstance(first["description"], str), "first-level name/description must be strings")
        require(isinstance(first["cell_size"], (int, float)) and not isinstance(first["cell_size"], bool) and first["cell_size"] > 0, "cell_size must be positive")
        listed = require_list(first["second_level_graph_ids"], "second_level_graph_ids")
        actual = sorted(p.stem for p in directory.glob("*.json") if p.name != "meta.json")
        require(sorted(listed) == actual and len(listed) == len(set(listed)), "second-level list does not match files")
        coordinates[first_id] = set()
        for second_id in listed:
            require(second_id not in second_ids, "duplicate second-level id")
            second_ids.add(second_id)
            cell = require_mapping(read_json(directory / (second_id + ".json")), second_id)
            require_exact_keys(cell, ("kind", "type", "id", "parent_id", "name", "description", "q", "r", "terrain", "tags", "state", "asset_path"), second_id)
            require(cell["kind"] == "graph" and cell["type"] == "second_level_graph_meta", "invalid second-level kind/type")
            require(cell["id"] == second_id and cell["parent_id"] == first_id, "invalid second-level id or parent")
            require(all(isinstance(cell[field], str) for field in ("name", "description", "terrain")), "second-level text fields must be strings")
            require(isinstance(cell["q"], int) and not isinstance(cell["q"], bool), "q must be integer")
            require(isinstance(cell["r"], int) and not isinstance(cell["r"], bool), "r must be integer")
            coordinate = (cell["q"], cell["r"])
            require(coordinate not in coordinates[first_id], "duplicate hex coordinate in %s" % first_id)
            coordinates[first_id].add(coordinate)
            require(isinstance(cell["tags"], list) and all(isinstance(v, str) for v in cell["tags"]), "tags must be strings")
            state = require_mapping(cell["state"], "cell state")
            require_exact_keys(state, ("visible", "enterable"), "cell state")
            require(all(isinstance(v, bool) for v in state.values()), "cell state values must be booleans")
    connections_doc = require_mapping(read_json(graph / "connections.json"), "Graph/connections.json")
    require_exact_keys(connections_doc, ("kind", "type", "parent_id", "connections"), "Graph/connections.json")
    require(connections_doc["kind"] == "graph" and connections_doc["type"] == "graph_connections", "invalid connections kind/type")
    require(connections_doc["parent_id"] == root_id, "connections parent_id is invalid")
    pairs = set()
    for connection_id, raw in require_mapping(connections_doc["connections"], "connections").items():
        connection = require_mapping(raw, "connection %s" % connection_id)
        require_exact_keys(connection, ("id", "a_id", "b_id", "form", "name", "description", "tags", "state"), "connection %s" % connection_id)
        require(connection["id"] == connection_id, "connection id mismatch")
        require(all(isinstance(connection[field], str) for field in ("form", "name", "description")), "connection text fields must be strings")
        require(connection["a_id"] in second_ids and connection["b_id"] in second_ids, "connection endpoint is missing")
        require(connection["a_id"] != connection["b_id"], "connection self-loop is invalid")
        pair = tuple(sorted((connection["a_id"], connection["b_id"])))
        require(pair not in pairs, "duplicate connection endpoints")
        pairs.add(pair)
        require(isinstance(connection["tags"], list) and all(isinstance(v, str) for v in connection["tags"]), "connection tags must be strings")
        state = require_mapping(connection["state"], "connection state")
        require_exact_keys(state, ("visible", "enterable"), "connection state")
        require(all(isinstance(v, bool) for v in state.values()), "connection state values must be booleans")


def _validate_items(records: Mapping[Tuple[str, str], Record]) -> None:
    types = {key[1]: value.data for key, value in records.items() if key[0] == "item_type"}
    items = {key[1]: value.data for key, value in records.items() if key[0] == "item"}
    second_ids = {key[1] for key in records if key[0] == "second_level_graph"}
    for type_id, value in types.items():
        require_exact_keys(value, ("kind", "type", "id", "name", "description", "properties", "state", "holder", "asset_path"), "Type %s" % type_id)
        require(value["kind"] == "item" and value["type"] == "item_type" and value["id"] == type_id, "invalid Type identity")
        require(isinstance(value["name"], str) and isinstance(value["description"], str), "Type name/description must be strings")
        require(value["id"] == records[("item_type", type_id)].path.parent.name, "Type folder must equal id")
        property_specs = validate_field_specs(value["properties"], "Type %s properties" % type_id)
        state_specs = validate_field_specs(value["state"], "Type %s state" % type_id)
        for spec in list(property_specs.values()) + list(state_specs.values()):
            require(spec["value_type"].replace("_list", "") in {"string", "integer", "number", "boolean", "item_ref", "second_level_graph_ref"}, "Type field uses a Logic-only reference kind")
        holder = require_mapping(value["holder"], "Type holder")
        require_exact_keys(holder, ("mode", "allow_second_level_graph", "allowed_item_type_ids"), "Type holder")
        require(holder["mode"] in ("required", "optional", "none"), "invalid holder mode")
        require(isinstance(holder["allow_second_level_graph"], bool), "holder graph flag must be boolean")
        allowed = require_list(holder["allowed_item_type_ids"], "allowed_item_type_ids")
        require(len(allowed) == len(set(allowed)) and all(value_id in types for value_id in allowed), "holder references duplicate or unknown Type")
        if holder["mode"] == "none":
            require(not holder["allow_second_level_graph"] and not allowed, "none holder cannot allow holders")
    for item_id, value in items.items():
        require_exact_keys(value, ("kind", "type", "id", "item_type_id", "name", "description", "properties", "state", "holder", "asset_path"), "Item %s" % item_id)
        require(value["kind"] == "item" and value["type"] == "item_instance" and value["id"] == item_id, "invalid Item identity")
        require(isinstance(value["name"], str) and isinstance(value["description"], str), "Item name/description must be strings")
        type_id = value["item_type_id"]
        require(type_id in types and records[("item", item_id)].path.parent.name == type_id, "Item Type or folder is invalid")
        type_doc = types[type_id]
        for domain in ("properties", "state"):
            actual = require_mapping(value[domain], "Item %s %s" % (item_id, domain))
            specs = require_mapping(type_doc[domain], "Type %s %s" % (type_id, domain))
            require(set(actual) == set(specs), "Item %s %s fields do not match Type" % (item_id, domain))
            for field, spec_value in specs.items():
                field_value = actual[field]
                spec = require_mapping(spec_value, "field spec")
                require((field_value is None and spec["nullable"]) or is_value_type(field_value, spec["value_type"]), "Item %s.%s has invalid value" % (item_id, field))
                if field_value is not None:
                    refs = field_value if spec["value_type"].endswith("_list") else [field_value]
                    base = spec["value_type"].replace("_list", "")
                    if base == "item_ref":
                        require(all(ref in items for ref in refs), "unknown item_ref")
                    if base == "second_level_graph_ref":
                        require(all(ref in second_ids for ref in refs), "unknown second_level_graph_ref")
        holder_value = value["holder"]
        holder_spec = require_mapping(type_doc["holder"], "Type holder")
        if holder_value is None:
            require(holder_spec["mode"] != "required", "Item %s requires a holder" % item_id)
        else:
            holder = require_mapping(holder_value, "Item holder")
            require_exact_keys(holder, ("kind", "id"), "Item holder")
            if holder["kind"] == "second_level_graph":
                require(holder_spec["allow_second_level_graph"] and holder["id"] in second_ids, "invalid Graph holder")
            elif holder["kind"] == "item":
                require(holder["id"] in items and items[holder["id"]]["item_type_id"] in holder_spec["allowed_item_type_ids"], "invalid Item holder")
            else:
                raise BenchmarkError("invalid holder kind")
    for item_id in items:
        seen = set()
        current = item_id
        while True:
            require(current not in seen, "holder cycle contains %s" % item_id)
            seen.add(current)
            holder = items[current]["holder"]
            if not isinstance(holder, dict) or holder.get("kind") != "item":
                break
            current = holder["id"]


def writable_path(target_kind: str, path: str) -> bool:
    parts = path.split(".")
    if target_kind == "first_level_graph":
        return path in ("name", "description")
    if target_kind == "second_level_graph":
        return path in ("name", "description", "terrain", "tags") or len(parts) == 2 and parts[0] == "state"
    if target_kind == "connection":
        return path in ("name", "description", "tags") or len(parts) == 2 and parts[0] == "state"
    if target_kind == "item":
        return path in ("name", "description", "holder") or len(parts) == 2 and parts[0] in ("properties", "state")
    return False


def _placeholders(value: Any) -> set:
    if isinstance(value, str) and value.startswith("$") and len(value) > 1:
        return {value[1:]}
    if isinstance(value, list):
        result = set()
        for item in value:
            result |= _placeholders(item)
        return result
    if isinstance(value, dict):
        result = set()
        for item in value.values():
            result |= _placeholders(item)
        return result
    return set()


def _validate_logic(records: Mapping[Tuple[str, str], Record]) -> None:
    for key, record in records.items():
        if key[0] != "logic":
            continue
        value = record.data
        require_exact_keys(value, ("kind", "type", "id", "name", "description", "asset_path", "trigger_inputs", "write"), "Logic %s" % key[1])
        require(value["kind"] == "logic" and value["type"] == "logic_definition" and value["id"] == key[1], "invalid Logic identity")
        require(isinstance(value["name"], str) and isinstance(value["description"], str), "Logic name/description must be strings")
        require(value["asset_path"] is None, "Logic asset_path is reserved and must be null")
        require(record.path.stem == key[1], "Logic filename must equal id")
        inputs = validate_field_specs(value["trigger_inputs"], "Logic trigger_inputs")
        if value["write"] is None:
            continue
        write = require_mapping(value["write"], "Logic write")
        require_exact_keys(write, ("target_kind", "target_id", "path", "value"), "Logic write")
        require(write["target_kind"] in ("first_level_graph", "second_level_graph", "connection", "item"), "invalid Logic target_kind")
        require(isinstance(write["path"], str) and writable_path(write["target_kind"], write["path"]), "Logic path is not writable")
        target_id = write["target_id"]
        require(isinstance(target_id, str) and bool(target_id), "Logic target_id is invalid")
        if target_id.startswith("$"):
            input_id = target_id[1:]
            expected = write["target_kind"] + "_ref"
            require(input_id in inputs and inputs[input_id]["value_type"] == expected and not inputs[input_id]["nullable"], "Logic target placeholder has incompatible input")
        else:
            require((write["target_kind"], target_id) in records, "Logic target does not exist")
        require(_placeholders(write["value"]) <= set(inputs), "Logic value references an undeclared trigger input")


def validate_data(root: Path) -> Dict[Tuple[str, str], Record]:
    require((root / "Graph").is_dir() and (root / "Item").is_dir() and (root / "Logic").is_dir(), "Data must contain Graph, Item and Logic")
    _validate_graph(root)
    records = index_records(root)
    for record in records.values():
        if record.target_kind in ("graph_root", "first_level_graph", "second_level_graph", "item_type", "item"):
            asset_path = record.data.get("asset_path")
            if record.target_kind in ("graph_root", "first_level_graph"):
                require(asset_path is None, "%s asset_path must be null" % record.target_kind)
            else:
                validate_asset_path(asset_path)
    _validate_items(records)
    _validate_logic(records)
    return records


def empty_data(root: Path, graph_id: str, name: str, description: str) -> None:
    (root / "Graph").mkdir(parents=True, exist_ok=True)
    (root / "Item").mkdir(parents=True, exist_ok=True)
    (root / "Logic").mkdir(parents=True, exist_ok=True)
    write_json(root / "Graph" / "meta.json", {
        "kind": "graph", "type": "graph_root_meta", "id": graph_id,
        "name": name, "description": description, "first_level_graph_ids": [], "asset_path": None,
    })
    write_json(root / "Graph" / "connections.json", {
        "kind": "graph", "type": "graph_connections", "parent_id": graph_id, "connections": {},
    })


def merge_data_fragment(destination: Path, fragment: Path) -> List[Dict[str, Any]]:
    """Merge an authored fragment into a staging Data directory."""
    changes: List[Dict[str, Any]] = []
    graph_fragment = fragment / "Graph"
    if not graph_fragment.is_dir() and (fragment / "meta.json").is_file():
        graph_fragment = fragment
    if graph_fragment.is_dir():
        root_meta = dict(require_mapping(read_json(destination / "Graph" / "meta.json"), "Graph root"))
        fragment_meta = dict(require_mapping(read_json(graph_fragment / "meta.json"), "Graph fragment root"))
        require_exact_keys(
            fragment_meta,
            ("kind", "type", "id", "name", "description", "first_level_graph_ids", "asset_path"),
            "Graph fragment root",
        )
        require(
            all(
                fragment_meta[field] == root_meta[field]
                for field in ("kind", "type", "id", "name", "description", "asset_path")
            ),
            "Graph fragment root metadata mismatch",
        )
        validate_asset_path(fragment_meta["asset_path"])
        additions = require_list(fragment_meta["first_level_graph_ids"], "fragment first-level ids")
        require(len(additions) == len(set(additions)), "duplicate fragment first-level ids")
        root_before = clone_json(root_meta["first_level_graph_ids"])
        for first_id in additions:
            require_id(first_id, "fragment first-level id")
            target = destination / "Graph" / first_id
            source_first = graph_fragment / first_id
            if target.exists():
                target_meta = dict(require_mapping(read_json(target / "meta.json"), "existing first-level meta"))
                fragment_first = require_mapping(read_json(source_first / "meta.json"), "fragment first-level meta")
                require_exact_keys(
                    fragment_first,
                    (
                        "kind", "type", "id", "parent_id", "name", "description",
                        "second_level_graph_ids", "cell_size", "asset_path",
                    ),
                    "fragment first-level meta",
                )
                require(
                    all(
                        fragment_first[field] == target_meta[field]
                        for field in (
                            "kind", "type", "id", "parent_id", "name", "description",
                            "cell_size", "asset_path",
                        )
                    ),
                    "Graph fragment first-level metadata mismatch",
                )
                validate_asset_path(fragment_first["asset_path"])
                before_ids = clone_json(target_meta["second_level_graph_ids"])
                fragment_second_ids = require_list(
                    fragment_first["second_level_graph_ids"],
                    "fragment second-level ids",
                )
                require(
                    len(fragment_second_ids) == len(set(fragment_second_ids)),
                    "duplicate fragment second-level ids",
                )
                for second_id in fragment_second_ids:
                    require_id(second_id, "fragment second-level id")
                    require(second_id not in target_meta["second_level_graph_ids"], "Graph fragment duplicates %s" % second_id)
                    shutil.copy2(str(source_first / (second_id + ".json")), str(target / (second_id + ".json")))
                    target_meta["second_level_graph_ids"].append(second_id)
                write_json(target / "meta.json", target_meta)
                changes.append({"target_kind": "first_level_graph", "target_id": first_id, "path": "second_level_graph_ids", "before": before_ids, "after": clone_json(target_meta["second_level_graph_ids"])})
                new_cell_paths = [target / (second_id + ".json") for second_id in fragment_second_ids]
            else:
                shutil.copytree(str(source_first), str(target))
                root_meta["first_level_graph_ids"].append(first_id)
                changes.append({"target_kind": "first_level_graph", "target_id": first_id, "path": "$record", "before": None, "after": read_json(target / "meta.json")})
                new_cell_paths = sorted(p for p in target.glob("*.json") if p.name != "meta.json")
            for cell_path in new_cell_paths:
                cell = read_json(cell_path)
                changes.append({"target_kind": "second_level_graph", "target_id": cell["id"], "path": "$record", "before": None, "after": cell})
        write_json(destination / "Graph" / "meta.json", root_meta)
        if additions:
            changes.insert(0, {
                "target_kind": "graph_root", "target_id": root_meta["id"],
                "path": "first_level_graph_ids", "before": root_before,
                "after": clone_json(root_meta["first_level_graph_ids"]),
            })
        current_connections = dict(require_mapping(read_json(destination / "Graph" / "connections.json"), "connections"))
        incoming = require_mapping(read_json(graph_fragment / "connections.json"), "fragment connections")
        require_exact_keys(
            incoming,
            ("kind", "type", "parent_id", "connections"),
            "fragment connections",
        )
        require(
            incoming["kind"] == "graph"
            and incoming["type"] == "graph_connections"
            and incoming["parent_id"] == root_meta["id"],
            "fragment connections metadata mismatch",
        )
        for connection_id, connection in require_mapping(incoming["connections"], "fragment connections").items():
            require(connection_id not in current_connections["connections"], "duplicate connection %s" % connection_id)
            current_connections["connections"][connection_id] = clone_json(connection)
            changes.append({"target_kind": "connection", "target_id": connection_id, "path": "$record", "before": None, "after": clone_json(connection)})
        write_json(destination / "Graph" / "connections.json", current_connections)
    for domain in ("Item", "Logic"):
        source = fragment / domain
        if not source.is_dir():
            continue
        for path in sorted(p for p in source.rglob("*.json") if p.is_file()):
            relative = path.relative_to(source)
            target = destination / domain / relative
            require(not target.exists(), "fragment duplicates %s/%s" % (domain, relative))
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(str(path), str(target))
            data = read_json(path)
            target_kind = "logic" if domain == "Logic" else ("item_type" if path.name == "type.json" else "item")
            changes.append({"target_kind": target_kind, "target_id": data["id"], "path": "$record", "before": None, "after": clone_json(data)})
    # Log replay writes records through write_json(). Normalize newly copied
    # records the same way so author formatting cannot change snapshot bytes.
    records = index_records(destination)
    for change in changes:
        if change["path"] == "$record" and change["target_kind"] != "connection":
            record = records[(change["target_kind"], change["target_id"])]
            write_json(record.path, record.data)
    validate_data(destination)
    return changes


def record_path(root: Path, target_kind: str, target_id: str, data: Optional[Mapping[str, Any]] = None) -> Path:
    records = index_records(root)
    existing = records.get((target_kind, target_id))
    if existing is not None:
        return existing.path
    if target_kind == "item_type":
        return root / "Item" / target_id / "type.json"
    if target_kind == "item":
        require(data is not None and isinstance(data.get("item_type_id"), str), "Item data requires item_type_id")
        return root / "Item" / str(data["item_type_id"]) / (target_id + ".json")
    if target_kind == "logic":
        return root / "Logic" / (target_id + ".json")
    raise BenchmarkError("unsupported constructed target_kind")
