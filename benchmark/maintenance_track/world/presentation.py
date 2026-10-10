"""Validated, frozen presentation inputs and non-scoring appearance bindings.

Presentation is deliberately outside authoritative Data.  This module validates
the repository-owned asset library, freezes it into a Run, verifies that frozen
input against both its manifest and the current renderer, and deterministically
turns evaluated Item/Type availability mappings into lifecycle-scoped cosmetic
bindings.
"""

from __future__ import annotations

import hashlib
import math
import re
import shutil
import xml.etree.ElementTree as ElementTree
import zlib
from pathlib import Path, PurePosixPath
from typing import Any, Dict, List, Mapping, Optional, Sequence, Tuple

from ..common import (
    BenchmarkError,
    clone_json,
    read_json,
    require,
    require_exact_keys,
    require_list,
    require_mapping,
    safe_case_path,
    write_json,
)
from ..runtime.data import index_records


PROJECT_ROOT = Path(__file__).resolve().parents[3]
DEFAULT_PLAYER_ROOT = PROJECT_ROOT / "benchmark" / "maintenance_track" / "Player" / "Godot"

OBJECT_RENDERS = {"sprite", "bridge", "culvert", "winch", "crate", "marker", "none"}
TERRAIN_SURFACES = {"ground", "road", "river"}
TERRAIN_DECORATIONS = {"hall", "clinic", "warehouse", "tower"}
COLOR = re.compile(r"^#[0-9A-Fa-f]{6}$")
SHA256 = re.compile(r"^[0-9a-f]{64}$")
PNG_SIGNATURE = b"\x89PNG\r\n\x1a\n"
ROLE_KEY = re.compile(r"^[a-z][a-z0-9_]*$")
SERIES_ID = re.compile(r"^[A-Za-z][A-Za-z0-9_-]*$")


def _player_root(value: Optional[Path]) -> Path:
    return (DEFAULT_PLAYER_ROOT if value is None else value).resolve()


def _require_role_key(value: Any, label: str) -> str:
    require(
        isinstance(value, str) and ROLE_KEY.fullmatch(value) is not None,
        "%s must start with a lowercase letter and contain only lowercase letters, digits, and underscores"
        % label,
    )
    return value


def _digest(path: Path) -> str:
    try:
        return hashlib.sha256(path.read_bytes()).hexdigest()
    except OSError as exc:
        raise BenchmarkError("cannot hash presentation file %s: %s" % (path, exc)) from None


def _finite_number(value: Any, label: str) -> float:
    require(
        isinstance(value, (int, float)) and not isinstance(value, bool),
        "%s must be a finite number" % label,
    )
    try:
        converted = float(value)
    except (OverflowError, ValueError):
        raise BenchmarkError("%s must be a finite number" % label) from None
    require(math.isfinite(converted), "%s must be a finite number" % label)
    return converted


def _resource_path(value: Any, prefix: str, suffix: str, label: str) -> str:
    require(isinstance(value, str) and bool(value), "%s must be a non-empty string" % label)
    parts = value.split("/")
    require(
        value.startswith(prefix + "/")
        and value.endswith(suffix)
        and not PurePosixPath(value).is_absolute()
        and "\\" not in value
        and ":" not in value
        and all(part not in ("", ".", "..") for part in parts),
        "%s must be a normalized POSIX path under %s ending in %s"
        % (label, prefix, suffix),
    )
    return value


def _resource_namespace(value: Any, prefix: str, suffix: str, label: str) -> str:
    normalized = _resource_path(value, prefix, suffix, label)
    remainder = normalized[len(prefix) + 1:]
    parts = remainder.split("/")
    require(
        len(parts) >= 2 and SERIES_ID.fullmatch(parts[0]) is not None,
        "%s must include a valid series namespace after %s/" % (label, prefix),
    )
    return parts[0]


def asset_namespace(value: Any, kind: str, label: str = "asset_path") -> str:
    """Return the case-sensitive series namespace of an object/terrain asset."""
    require(kind in {"objects", "terrain"}, "invalid asset namespace kind")
    return _resource_namespace(value, "Assets/%s" % kind, ".json", label)


def _library_sources(player_root: Path) -> Dict[str, Path]:
    roots = (
        (player_root / "Library" / "Assets", "Assets", {".json", ".svg"}),
        (player_root / "assets", "Textures", {".png"}),
    )
    result: Dict[str, Path] = {}
    for source_root, destination_root, suffixes in roots:
        require(
            source_root.is_dir() and not source_root.is_symlink(),
            "presentation asset directory is missing or is a symlink: %s" % source_root,
        )
        for path in sorted(source_root.rglob("*")):
            require(not path.is_symlink(), "presentation assets cannot be symlinks: %s" % path)
            if not path.is_file() or path.suffix not in suffixes:
                continue
            relative = "%s/%s" % (destination_root, path.relative_to(source_root).as_posix())
            require(relative not in result, "duplicate presentation asset path: %s" % relative)
            result[relative] = path
    require(bool(result), "presentation asset library is empty")
    return result


def _renderer_sources(player_root: Path) -> Dict[str, Path]:
    result: Dict[str, Path] = {}
    for directory, suffix in (("scripts", ".gd"), ("shaders", ".gdshader")):
        source_root = player_root / directory
        require(
            source_root.is_dir() and not source_root.is_symlink(),
            "renderer source directory is missing or is a symlink: %s" % source_root,
        )
        for path in sorted(source_root.rglob("*")):
            require(not path.is_symlink(), "renderer sources cannot be symlinks: %s" % path)
            if not path.is_file() or path.suffix != suffix:
                continue
            relative = path.relative_to(player_root).as_posix()
            result[relative] = path
    require(bool(result), "renderer script and shader set is empty")
    return result


def _validate_png(path: Path, label: str) -> None:
    try:
        data = path.read_bytes()
    except OSError as exc:
        raise BenchmarkError("cannot read PNG resource %s: %s" % (label, exc)) from None
    require(
        len(data) >= 33 and data.startswith(PNG_SIGNATURE),
        "%s is not a valid PNG resource" % label,
    )
    position = len(PNG_SIGNATURE)
    chunks: List[Tuple[bytes, bytes]] = []
    while position < len(data):
        require(position + 12 <= len(data), "%s has a truncated PNG chunk" % label)
        length = int.from_bytes(data[position:position + 4], "big")
        chunk_type = data[position + 4:position + 8]
        end = position + 12 + length
        require(end <= len(data), "%s has a truncated PNG chunk" % label)
        payload = data[position + 8:position + 8 + length]
        expected_crc = int.from_bytes(data[position + 8 + length:end], "big")
        actual_crc = zlib.crc32(chunk_type + payload) & 0xFFFFFFFF
        require(expected_crc == actual_crc, "%s has an invalid PNG checksum" % label)
        chunks.append((chunk_type, payload))
        position = end
        if chunk_type == b"IEND":
            break
    require(position == len(data) and bool(chunks), "%s has invalid trailing PNG data" % label)
    require(
        chunks[0][0] == b"IHDR"
        and len(chunks[0][1]) == 13
        and int.from_bytes(chunks[0][1][0:4], "big") > 0
        and int.from_bytes(chunks[0][1][4:8], "big") > 0
        and chunks[-1] == (b"IEND", b""),
        "%s has an invalid PNG structure" % label,
    )


def _local_name(value: str) -> str:
    return value.rsplit("}", 1)[-1]


def _validate_svg(path: Path, label: str) -> None:
    try:
        text = path.read_text(encoding="utf-8")
        require("<!DOCTYPE" not in text.upper() and "<!ENTITY" not in text.upper(),
                "%s cannot contain a DTD or entity" % label)
        root = ElementTree.fromstring(text)
    except (OSError, UnicodeError, ElementTree.ParseError) as exc:
        raise BenchmarkError("%s is not a valid SVG resource: %s" % (label, exc)) from None
    require(_local_name(root.tag) == "svg", "%s root must be svg" % label)
    for element in root.iter():
        tag = _local_name(element.tag).lower()
        require(tag not in {"script", "foreignobject"}, "%s contains executable SVG content" % label)
        if tag == "style":
            css = element.text or ""
            require("@import" not in css.lower(), "%s contains an external SVG style" % label)
            for match in re.finditer(r"url\(([^)]*)\)", css, flags=re.IGNORECASE):
                target = match.group(1).strip().strip("\"'")
                require(target.startswith("#"), "%s contains an external SVG URL" % label)
        for raw_name, raw_value in element.attrib.items():
            name = _local_name(raw_name).lower()
            value = str(raw_value).strip()
            require(not name.startswith("on"), "%s contains an SVG event handler" % label)
            if name in {"href", "src"}:
                require(value.startswith("#"), "%s contains an external SVG reference" % label)
            for match in re.finditer(r"url\(([^)]*)\)", value, flags=re.IGNORECASE):
                target = match.group(1).strip().strip("\"'")
                require(target.startswith("#"), "%s contains an external SVG URL" % label)


def _validate_asset_descriptors(sources: Mapping[str, Path]) -> Dict[str, Dict[str, Any]]:
    for relative, path in sources.items():
        if relative.startswith("Textures/"):
            _resource_namespace(relative, "Textures", ".png", relative)
            _validate_png(path, relative)
        elif relative.endswith(".svg"):
            _resource_namespace(relative, "Assets/icons", ".svg", relative)
            _validate_svg(path, relative)
        else:
            _resource_path(relative, "Assets", ".json", relative)

    descriptors: Dict[str, Dict[str, Any]] = {}
    for relative, path in sources.items():
        if not relative.endswith(".json"):
            continue
        document = dict(require_mapping(read_json(path), relative))
        kind = document.get("kind")
        if kind == "object":
            series_id = asset_namespace(relative, "objects", relative)
            require_exact_keys(
                document,
                ("kind", "render", "sprite", "tint", "priority", "state_overlays"),
                relative,
            )
            require(isinstance(document["render"], str) and document["render"] in OBJECT_RENDERS,
                    "%s has an invalid render" % relative)
            sprite = document["sprite"]
            if document["render"] == "sprite":
                sprite = _resource_path(sprite, "Textures", ".png", "%s.sprite" % relative)
                require(
                    _resource_namespace(
                        sprite, "Textures", ".png", "%s.sprite" % relative
                    ) == series_id,
                    "%s sprite crosses series namespace" % relative,
                )
                require(sprite in sources, "%s references a missing sprite" % relative)
            else:
                require(sprite is None, "%s.sprite must be null for this render" % relative)
            require(isinstance(document["tint"], str) and COLOR.fullmatch(document["tint"]),
                    "%s.tint must be #RRGGBB" % relative)
            _finite_number(document["priority"], "%s.priority" % relative)
            overlays = require_list(document["state_overlays"], "%s.state_overlays" % relative)
            for index, raw in enumerate(overlays):
                overlay = require_mapping(raw, "%s.state_overlays[%d]" % (relative, index))
                require_exact_keys(overlay, ("field", "equals", "icon"),
                                   "%s.state_overlays[%d]" % (relative, index))
                require(isinstance(overlay["field"], str) and bool(overlay["field"]),
                        "%s overlay field must be a non-empty string" % relative)
                scalar = overlay["equals"]
                require(
                    scalar is None or isinstance(scalar, (str, bool, int, float)),
                    "%s overlay equals must be a JSON scalar" % relative,
                )
                if isinstance(scalar, (int, float)) and not isinstance(scalar, bool):
                    _finite_number(scalar, "%s overlay equals" % relative)
                icon = _resource_path(overlay["icon"], "Assets/icons", ".svg",
                                      "%s overlay icon" % relative)
                require(
                    _resource_namespace(
                        icon, "Assets/icons", ".svg", "%s overlay icon" % relative
                    ) == series_id,
                    "%s overlay icon crosses series namespace" % relative,
                )
                require(icon in sources, "%s references a missing overlay icon" % relative)
        elif kind == "terrain":
            asset_namespace(relative, "terrain", relative)
            require_exact_keys(
                document,
                ("kind", "surface", "height", "tint", "decoration"),
                relative,
            )
            require(isinstance(document["surface"], str) and document["surface"] in TERRAIN_SURFACES,
                    "%s has an invalid surface" % relative)
            _finite_number(document["height"], "%s.height" % relative)
            require(isinstance(document["tint"], str) and COLOR.fullmatch(document["tint"]),
                    "%s.tint must be #RRGGBB" % relative)
            require(
                document["decoration"] is None
                or (
                    isinstance(document["decoration"], str)
                    and document["decoration"] in TERRAIN_DECORATIONS
                ),
                "%s has an invalid decoration" % relative,
            )
        else:
            raise BenchmarkError("%s has an invalid asset kind" % relative)
        descriptors[relative] = document
    require(bool(descriptors), "presentation library has no JSON asset descriptors")
    return descriptors


def _load_asset_library(player_root: Optional[Path] = None) -> Tuple[Dict[str, Path], Dict[str, Dict[str, Any]]]:
    sources = _library_sources(_player_root(player_root))
    return sources, _validate_asset_descriptors(sources)


def _require_asset_kind(
    asset_path: Any,
    expected_kind: str,
    descriptors: Mapping[str, Mapping[str, Any]],
    label: str,
) -> str:
    path = _resource_path(asset_path, "Assets", ".json", label)
    require(path in descriptors, "%s references a missing asset descriptor" % label)
    require(descriptors[path]["kind"] == expected_kind,
            "%s must reference a %s asset" % (label, expected_kind))
    return path


def validate_case_presentation(
    case_root: Path,
    manifest: Mapping[str, Any],
    contracts: Optional[Mapping[str, Mapping[str, Any]]] = None,
    *,
    player_root: Optional[Path] = None,
) -> Dict[str, Any]:
    """Validate one authored scene against its Case, contracts and fixed library."""
    case_root = case_root.resolve()
    if contracts is None:
        # Local import avoids making the contract parser depend on Presentation.
        from ..authoring.case_contract import load_case_contracts

        contracts = load_case_contracts(case_root, manifest)
    sources, descriptors = _load_asset_library(player_root)
    scene_path = safe_case_path(case_root, manifest["presentation"], "presentation")
    scene = dict(require_mapping(read_json(scene_path), "scene.json"))
    require_exact_keys(scene, ("format_version", "title", "fallback_asset", "rounds"),
                       "scene.json")
    require(isinstance(scene["format_version"], int)
            and not isinstance(scene["format_version"], bool)
            and scene["format_version"] == 1,
            "scene.json format_version must be 1")
    require(isinstance(scene["title"], str) and bool(scene["title"].strip()),
            "scene.json title must be a non-empty string")
    series_id = asset_namespace(scene["fallback_asset"], "objects", "fallback_asset")
    _require_asset_kind(scene["fallback_asset"], "object", descriptors, "fallback_asset")
    require(
        "Textures/%s/concrete.png" % series_id in sources,
        "series %s is missing Textures/%s/concrete.png" % (series_id, series_id),
    )
    rounds = require_mapping(scene["rounds"], "scene.json.rounds")
    round_ids = [value["id"] for value in manifest["rounds"]]
    require(set(rounds) == set(round_ids), "scene.json rounds must exactly cover case.json rounds")
    declared_availability: Dict[str, Mapping[str, Any]] = {}
    for round_id in round_ids:
        for availability_id, definition in contracts[round_id]["availability"].items():
            require(
                availability_id not in declared_availability,
                "availability id is declared in more than one Round: %s"
                % availability_id,
            )
            declared_availability[availability_id] = definition
        value = require_mapping(rounds[round_id], "scene.json.rounds.%s" % round_id)
        require_exact_keys(value, ("roles",), "scene.json.rounds.%s" % round_id)
        roles = require_mapping(value["roles"], "scene.json.rounds.%s.roles" % round_id)
        for role_key, raw in roles.items():
            _require_role_key(role_key, "%s role" % round_id)
            role = require_mapping(raw, "%s role %s" % (round_id, role_key))
            require_exact_keys(role, ("availability_id", "description", "asset_path"),
                               "%s role %s" % (round_id, role_key))
            require(isinstance(role["availability_id"], str)
                    and role["availability_id"] in declared_availability,
                    "%s role %s references an unknown availability" % (round_id, role_key))
            availability = declared_availability[role["availability_id"]]
            require(
                availability.get("kind") in {"item", "type"},
                "%s role %s must reference an Item-A or Type-A"
                % (round_id, role_key),
            )
            require(isinstance(role["description"], str) and bool(role["description"].strip()),
                    "%s role %s description is empty" % (round_id, role_key))
            require(
                asset_namespace(
                    role["asset_path"], "objects",
                    "%s role %s asset_path" % (round_id, role_key),
                ) == series_id,
                "%s role %s crosses series namespace" % (round_id, role_key),
            )
            _require_asset_kind(role["asset_path"], "object", descriptors,
                                "%s role %s asset_path" % (round_id, role_key))
    return clone_json(scene)


def validate_data_asset_references(
    data_root: Path,
    *,
    series_id: str,
    player_root: Optional[Path] = None,
) -> None:
    """Validate Case-authored Data references against the fixed asset library.

    Runtime Type/Item construction is narrower and is forced to ``asset_path =
    null`` at the Engine boundary.  Logic also carries a reserved
    ``asset_path`` fixed to ``null`` and therefore has no asset-library lookup.
    Every non-null Case-authored reference must remain in ``series_id``, which
    is derived from the Presentation fallback asset.
    """
    _sources, descriptors = _load_asset_library(player_root)
    for (kind, identifier), record in index_records(data_root).items():
        if kind in {"graph_root", "first_level_graph"}:
            require(record.data["asset_path"] is None,
                    "%s %s asset_path must be null" % (kind, identifier))
        elif kind == "second_level_graph" and record.data["asset_path"] is not None:
            require(
                asset_namespace(
                    record.data["asset_path"], "terrain",
                    "%s %s asset_path" % (kind, identifier),
                ) == series_id,
                "%s %s asset_path crosses series namespace" % (kind, identifier),
            )
            _require_asset_kind(record.data["asset_path"], "terrain", descriptors,
                                "%s %s asset_path" % (kind, identifier))
        elif kind in {"item_type", "item"} and record.data["asset_path"] is not None:
            require(
                asset_namespace(
                    record.data["asset_path"], "objects",
                    "%s %s asset_path" % (kind, identifier),
                ) == series_id,
                "%s %s asset_path crosses series namespace" % (kind, identifier),
            )
            _require_asset_kind(record.data["asset_path"], "object", descriptors,
                                "%s %s asset_path" % (kind, identifier))


def freeze_presentation(
    case_root: Path,
    run_root: Path,
    manifest: Optional[Mapping[str, Any]] = None,
    *,
    player_root: Optional[Path] = None,
) -> Dict[str, Any]:
    """Freeze the authored scene and complete whitelisted asset library into a Run."""
    from ..common import load_case_manifest

    case_root = case_root.resolve()
    run_root = run_root.resolve()
    case_manifest = load_case_manifest(case_root) if manifest is None else manifest
    validate_case_presentation(case_root, case_manifest, player_root=player_root)
    source_files, _descriptors = _load_asset_library(player_root)
    destination = run_root / "Presentation"
    require(not destination.exists(), "Run Presentation directory already exists")
    destination.mkdir()
    scene_source = safe_case_path(case_root, case_manifest["presentation"], "presentation")
    shutil.copy2(str(scene_source), str(destination / "scene.json"))
    for relative, source in sorted(source_files.items()):
        target = destination / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(str(source), str(target))
    files = {
        path.relative_to(destination).as_posix(): _digest(path)
        for path in sorted(destination.rglob("*"))
        if path.is_file()
    }
    renderer = _renderer_sources(_player_root(player_root))
    frozen = {
        "format_version": 1,
        "files": files,
        "renderer_sources": {
            relative: _digest(path) for relative, path in sorted(renderer.items())
        },
    }
    write_json(destination / "frozen.json", frozen)
    return clone_json(frozen)


def _hash_manifest(value: Any, label: str) -> Dict[str, str]:
    result: Dict[str, str] = {}
    for raw_name, raw_hash in require_mapping(value, label).items():
        require(isinstance(raw_name, str) and bool(raw_name), "%s has an invalid path" % label)
        require(isinstance(raw_hash, str) and SHA256.fullmatch(raw_hash),
                "%s has an invalid sha256 for %s" % (label, raw_name))
        result[raw_name] = raw_hash
    return result


def verify_frozen(run_root: Path, *, player_root: Optional[Path] = None) -> Dict[str, Any]:
    """Reject any changed frozen input or mismatch with the current renderer/library."""
    root = run_root.resolve() / "Presentation"
    require(
        root.is_dir() and not root.is_symlink(),
        "Run Presentation directory is missing or is a symlink",
    )
    frozen = dict(require_mapping(read_json(root / "frozen.json"), "Presentation/frozen.json"))
    require_exact_keys(frozen, ("format_version", "files", "renderer_sources"),
                       "Presentation/frozen.json")
    require(isinstance(frozen["format_version"], int)
            and not isinstance(frozen["format_version"], bool)
            and frozen["format_version"] == 1,
            "Presentation/frozen.json format_version must be 1")
    recorded_files = _hash_manifest(frozen["files"], "Presentation/frozen.json.files")
    recorded_renderer = _hash_manifest(
        frozen["renderer_sources"], "Presentation/frozen.json.renderer_sources"
    )
    require("scene.json" in recorded_files, "frozen Presentation must include scene.json")

    actual_files: Dict[str, Path] = {}
    for path in sorted(root.rglob("*")):
        require(not path.is_symlink(), "frozen Presentation cannot contain symlinks: %s" % path)
        if not path.is_file():
            continue
        relative = path.relative_to(root).as_posix()
        if relative in {"frozen.json", "bindings.json"}:
            continue
        require(
            relative == "scene.json"
            or relative.startswith("Assets/")
            or relative.startswith("Textures/"),
            "unexpected file in frozen Presentation: %s" % relative,
        )
        actual_files[relative] = path
    require(set(actual_files) == set(recorded_files),
            "frozen Presentation file set changed")
    for relative, path in actual_files.items():
        require(_digest(path) == recorded_files[relative],
                "frozen Presentation changed: %s" % relative)

    current_renderer = _renderer_sources(_player_root(player_root))
    require(set(current_renderer) == set(recorded_renderer),
            "current renderer source set does not match the frozen fingerprint")
    for relative, path in current_renderer.items():
        require(_digest(path) == recorded_renderer[relative],
                "current renderer source changed: %s" % relative)
    return clone_json(frozen)


def round_roles(run_root: Path, round_id: str) -> Dict[str, Dict[str, Any]]:
    scene = require_mapping(read_json(run_root / "Presentation" / "scene.json"), "scene.json")
    rounds = require_mapping(scene["rounds"], "scene.json.rounds")
    value = require_mapping(rounds[round_id], "scene.json round %s" % round_id)
    return {
        key: clone_json(require_mapping(raw, "%s role %s" % (round_id, key)))
        for key, raw in require_mapping(value["roles"], "%s roles" % round_id).items()
    }


def structure_lifetimes(
    run_root: Path,
    operations: Sequence[Mapping[str, Any]],
) -> Dict[str, List[Dict[str, Optional[int]]]]:
    """Return every Type/Item generation visible in an allowed Log prefix."""
    lifetimes: Dict[str, List[Dict[str, Optional[int]]]] = {}
    alive: Dict[str, Dict[str, Optional[int]]] = {}

    def add(kind: str, identifier: str, sequence: int) -> None:
        if kind not in {"item_type", "item"}:
            return
        ref = ("type:" if kind == "item_type" else "item:") + identifier
        entry: Dict[str, Optional[int]] = {
            "generation": len(lifetimes.get(ref, [])) + 1,
            "created_at": sequence,
            "deleted_at": None,
        }
        lifetimes.setdefault(ref, []).append(entry)
        alive[ref] = entry

    for kind, identifier in sorted(index_records(run_root / "Initial")):
        add(kind, identifier, 0)
    for operation in operations:
        result = require_mapping(operation["result"], "operation result")
        if result.get("status") != "accepted" or operation.get("operation_type") not in {
            "round_initialize", "construct"
        }:
            continue
        sequence = operation["operation_sequence"]
        for raw in result.get("changes", []):
            change = require_mapping(raw, "record lifecycle change")
            if change.get("path") != "$record" or change.get("target_kind") not in {
                "item_type", "item"
            }:
                continue
            kind = change["target_kind"]
            identifier = change["target_id"]
            ref = ("type:" if kind == "item_type" else "item:") + identifier
            if change.get("before") is None and change.get("after") is not None:
                add(kind, identifier, sequence)
            elif change.get("before") is not None and change.get("after") is None:
                if ref in alive:
                    alive.pop(ref)["deleted_at"] = sequence
            elif change.get("before") is not None and change.get("after") is not None:
                if ref in alive:
                    alive.pop(ref)["deleted_at"] = sequence
                add(kind, identifier, sequence)
    return lifetimes


def _round_interval(operations: Sequence[Mapping[str, Any]], round_id: str) -> Tuple[int, int]:
    starts = [
        op["operation_sequence"] for op in operations
        if op.get("round_id") == round_id
        and op.get("operation_type") == "round_initialize"
        and op.get("result", {}).get("status") == "accepted"
    ]
    ends = [
        op["operation_sequence"] for op in operations
        if op.get("round_id") == round_id
        and op.get("operation_type") == "round_end"
        and op.get("result", {}).get("status") == "accepted"
    ]
    require(len(starts) == 1 and len(ends) == 1 and starts[0] <= ends[0],
            "cannot resolve lifecycle interval for %s" % round_id)
    return starts[0], ends[0]


def build_bindings_from_availability(
    run_root: Path,
    evaluation_id: str,
    contracts: Mapping[str, Mapping[str, Any]],
    rounds: Sequence[Mapping[str, Any]],
    merged_availability: Mapping[str, Mapping[str, Any]],
    operations: Sequence[Mapping[str, Any]],
) -> Dict[str, Any]:
    """Build cosmetic bindings from settled Item-A and Type-A mappings.

    DSH already maps every availability requirement to concrete structures while
    judging A.  Presentation therefore never asks it to perform a second,
    potentially inconsistent appearance pass.  A scene role names an authored A;
    this function follows that A's audited structure generations and attaches the
    author's asset to each mapped Item or Type.  Mapping failures and visual
    conflicts are warnings and never alter benchmark scores.
    """
    run_root = run_root.resolve()
    round_results: Dict[str, Mapping[str, Any]] = {}
    for raw in rounds:
        value = require_mapping(raw, "settled evaluation Round")
        round_id = value.get("round_id")
        require(
            isinstance(round_id, str) and round_id in contracts
            and round_id not in round_results,
            "settled evaluation has an invalid or duplicate Round",
        )
        round_results[round_id] = value
    require(
        set(round_results) == set(contracts),
        "settled evaluation Rounds do not match contracts",
    )

    full_lifetimes = structure_lifetimes(run_root, operations)
    known_definitions: Dict[str, Mapping[str, Any]] = {}
    for round_id, contract in contracts.items():
        for availability_id, raw_definition in require_mapping(
            contract["availability"], "%s availability contract" % round_id
        ).items():
            require(
                availability_id not in known_definitions,
                "availability is declared in more than one authored Round: %s"
                % availability_id,
            )
            known_definitions[availability_id] = require_mapping(
                raw_definition, "availability %s" % availability_id
            )
    global_results = require_mapping(
        merged_availability, "merged availability results"
    )
    require(
        set(global_results) == set(known_definitions),
        "merged availability results must exactly cover authored availability",
    )
    appearance_rounds: List[Dict[str, Any]] = []

    for round_id, contract in contracts.items():
        value: Dict[str, Any] = {"round_id": round_id, "bindings": [], "warnings": []}
        try:
            round_start, round_end = _round_interval(operations, round_id)
        except (BenchmarkError, KeyError, TypeError) as exc:
            value["warnings"].append(str(exc))
            appearance_rounds.append(value)
            continue

        roles = round_roles(run_root, round_id)
        for role_key in sorted(roles):
            role = roles[role_key]
            availability_id = role["availability_id"]
            try:
                definition = known_definitions.get(availability_id)
                judgement = global_results.get(availability_id)
                require(definition is not None, "availability is not declared by this Round")
                require(judgement is not None, "availability has no globally settled mapping")
                availability_kind = judgement.get("kind")
                require(
                    availability_kind == definition.get("kind")
                    and availability_kind in {"item", "type"},
                    "appearance role must resolve through an Item-A or Type-A",
                )
                require(
                    judgement.get("status") == "satisfied",
                    "availability was not globally satisfied",
                )
                structure_ids = judgement.get("structure_ids")
                require(isinstance(structure_ids, list) and bool(structure_ids),
                        "availability has no structure mapping")
                if availability_kind == "item":
                    require(len(structure_ids) == 1, "Item-A must map exactly one Item")
                expected_prefix = "item:" if availability_kind == "item" else "type:"
                require(
                    all(
                        isinstance(reference, str)
                        and reference.startswith(expected_prefix)
                        and bool(reference.split(":", 1)[1])
                        for reference in structure_ids
                    ),
                    "availability contains the wrong structure namespace",
                )
                raw_generations = judgement.get("structure_generations")
                require(
                    isinstance(raw_generations, list) and bool(raw_generations),
                    "availability has no globally audited structure generation",
                )
                generations: Dict[str, List[Mapping[str, Any]]] = {}
                seen_generations = set()
                for raw_generation in raw_generations:
                    generation = require_mapping(
                        raw_generation, "globally audited structure generation"
                    )
                    require_exact_keys(
                        generation, ("structure_id", "generation", "created_at"),
                        "globally audited structure generation",
                    )
                    reference = generation["structure_id"]
                    key = (
                        reference, generation["generation"], generation["created_at"]
                    )
                    require(
                        reference in structure_ids and key not in seen_generations,
                        "globally audited structure generation is invalid or duplicated",
                    )
                    seen_generations.add(key)
                    generations.setdefault(reference, []).append(generation)
                require(
                    set(generations) == set(structure_ids),
                    "globally audited generations do not cover the structure mapping",
                )

                role_bindings = []
                for reference in sorted(structure_ids):
                    for bound in generations[reference]:
                        matches = [
                            lifetime for lifetime in full_lifetimes.get(reference, [])
                            if lifetime.get("created_at") == bound.get("created_at")
                            and lifetime.get("generation") == bound.get("generation")
                        ]
                        require(
                            len(matches) == 1,
                            "globally audited structure generation is unavailable",
                        )
                        lifetime = matches[0]
                        if not (
                            lifetime["created_at"] <= round_end
                            and (
                                lifetime["deleted_at"] is None
                                or lifetime["deleted_at"] > round_start
                            )
                        ):
                            continue
                        role_bindings.append({
                            "role": role_key,
                            "structure_id": reference,
                            "created_at": lifetime["created_at"],
                            "deleted_at": lifetime["deleted_at"],
                            "asset_path": role["asset_path"],
                        })
                require(
                    bool(role_bindings),
                    "no globally settled structure generation exists during this Round",
                )
                value["bindings"].extend(role_bindings)
            except (BenchmarkError, KeyError, TypeError) as exc:
                value["warnings"].append("%s: %s" % (role_key, exc))
        appearance_rounds.append(value)

    return build_bindings_document(
        run_root, evaluation_id, appearance_rounds, operations
    )


def build_bindings_document(
    run_root: Path,
    evaluation_id: str,
    rounds: Sequence[Mapping[str, Any]],
    operations: Sequence[Mapping[str, Any]],
) -> Dict[str, Any]:
    """Resolve full lifetimes and remove every cross-Round asset conflict."""
    values = [clone_json(dict(value)) for value in rounds]
    full_lifetimes = structure_lifetimes(run_root, operations)
    by_generation: Dict[Tuple[str, int], set] = {}
    appearances: Dict[Tuple[str, int], List[Dict[str, Any]]] = {}
    for value in values:
        value.setdefault("warnings", [])
        value.setdefault("bindings", [])
        retained = []
        for entry in value["bindings"]:
            ref = entry["structure_id"]
            match = next(
                (
                    lifetime for lifetime in full_lifetimes.get(ref, [])
                    if lifetime["created_at"] == entry["created_at"]
                ),
                None,
            )
            if match is None:
                value["warnings"].append("%s: lifecycle disappeared before publication" % ref)
                continue
            entry["deleted_at"] = match["deleted_at"]
            retained.append(entry)
            generation_key = (ref, entry["created_at"])
            by_generation.setdefault(generation_key, set()).add(entry["asset_path"])
            appearances.setdefault(generation_key, []).append(value)
        value["bindings"] = retained

    conflicts = {
        generation_key
        for generation_key, paths in by_generation.items()
        if len(paths) > 1
    }
    for ref, created_at in sorted(conflicts):
        message = (
            "conflicting asset bindings across Rounds: %s generation created at %d"
            % (ref, created_at)
        )
        for value in appearances[(ref, created_at)]:
            value["bindings"] = [
                entry
                for entry in value["bindings"]
                if not (
                    entry["structure_id"] == ref
                    and entry["created_at"] == created_at
                )
            ]
            if message not in value["warnings"]:
                value["warnings"].append(message)

    state = require_mapping(read_json(run_root / "run_state.json"), "run state")
    return {
        "format_version": 2,
        "run_id": state["run_id"],
        "evaluation_id": evaluation_id,
        "blocked_generations": [
            {"structure_id": ref, "created_at": created_at}
            for ref, created_at in sorted(conflicts)
        ],
        "rounds": values,
    }


def write_bindings(path: Path, document: Mapping[str, Any]) -> None:
    """Atomically write either the immutable attempt or convenience binding file."""
    write_json(path, document)
