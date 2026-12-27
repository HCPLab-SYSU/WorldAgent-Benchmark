from __future__ import annotations

import copy
import json
from dataclasses import dataclass, field
from typing import Any

OPS = {"eq", "ne", "lt", "le", "gt", "ge", "in", "not_in", "contains", "not_contains", "is_true", "is_false"}
KINDS = {"state", "location", "event", "containment", "route", "branch"}


class _Missing:
    def __repr__(self) -> str:
        return "<missing>"


MISSING = _Missing()


def _walk_get(root: Any, parts: list[str]) -> Any:
    cur = root
    for part in parts:
        if not isinstance(cur, dict):
            return None
        cur = cur.get(part)
    return cur


def _walk_lookup(root: Any, parts: list[str]) -> tuple[bool, Any]:
    cur = root
    for part in parts:
        if not isinstance(cur, dict) or part not in cur:
            return False, None
        cur = cur[part]
    return True, cur


def _walk_set(root: dict, parts: list[str], value: Any) -> Any:
    cur = root
    for part in parts[:-1]:
        nxt = cur.get(part)
        if not isinstance(nxt, dict):
            nxt = {}
            cur[part] = nxt
        cur = nxt
    before = cur.get(parts[-1])
    cur[parts[-1]] = value
    return before


def substitute(value: Any, bindings: dict[str, Any]) -> Any:
    if isinstance(value, str) and value.startswith("$") and value[1:] in bindings:
        return bindings[value[1:]]
    if isinstance(value, dict):
        return {k: substitute(v, bindings) for k, v in value.items()}
    if isinstance(value, list):
        return [substitute(v, bindings) for v in value]
    return value


def _compare(actual: Any, op: str, expected: Any) -> bool:
    if op == "eq":
        return actual == expected
    if op == "ne":
        return actual != expected
    if op == "lt":
        return actual is not None and actual < expected
    if op == "le":
        return actual is not None and actual <= expected
    if op == "gt":
        return actual is not None and actual > expected
    if op == "ge":
        return actual is not None and actual >= expected
    if op == "in":
        return actual in expected
    if op == "not_in":
        return actual not in expected
    if op == "contains":
        return expected in actual
    if op == "not_contains":
        return expected not in actual
    if op == "is_true":
        return actual is True
    if op == "is_false":
        return actual is False
    raise ValueError(f"unknown op: {op}")


@dataclass
class Context:
    world: "World"
    navigation: Any = None
    applied: list[Any] = field(default_factory=list)


@dataclass
class Condition:
    ref: str = ""
    path: str = "holder"
    op: str = "eq"
    value: Any = None
    kind: str = "state"
    id: str = ""
    at: Any = None
    at_ref: str | None = None
    event: str | None = None
    action: str | None = None
    match: dict[str, Any] = field(default_factory=dict)
    container: str | None = None
    from_ref: str | None = None
    to_ref: str | None = None
    mode: str | None = None
    conditions: list["Condition"] = field(default_factory=list)
    over: dict[str, Any] | None = None
    source: str = ""
    description: str = ""

    def __post_init__(self) -> None:
        if self.kind not in KINDS:
            raise ValueError(f"unknown condition kind: {self.kind}")
        if self.kind == "state" and self.op not in OPS:
            raise ValueError(f"unknown op: {self.op}")

    def resolve_ref(self, bindings: dict[str, Any]) -> Any:
        if isinstance(self.ref, str) and self.ref.startswith("$") and self.ref[1:] in bindings:
            return bindings[self.ref[1:]]
        return self.ref

    def _resolve_value(self, world: "World", bindings: dict[str, Any]) -> Any:
        value = substitute(self.value, bindings)
        if isinstance(value, dict) and set(value) == {"ref", "path"}:
            target = value["ref"]
            if isinstance(target, str) and target.startswith("$") and target[1:] in bindings:
                target = bindings[target[1:]]
            found, resolved = world.lookup(target, value["path"])
            return resolved if found else MISSING
        return value

    def _test_state(self, world: "World", bindings: dict[str, Any]) -> bool:
        target = self.resolve_ref(bindings)
        found, actual = world.lookup(target, self.path)
        if not found:
            return False
        expected = self._resolve_value(world, bindings)
        if expected is MISSING:
            return False
        return _compare(actual, self.op, expected)

    def _test_location(self, world: "World", bindings: dict[str, Any]) -> bool:
        target = self.resolve_ref(bindings)
        cell = world.cell_of(target)
        if self.at_ref:
            other = self.at_ref
            if isinstance(other, str) and other.startswith("$") and other[1:] in bindings:
                other = bindings[other[1:]]
            wanted = world.cell_of(other)
            return cell is not None and cell == wanted
        raw = substitute(self.at, bindings)
        wanted = raw if isinstance(raw, list) else [raw]
        return cell in wanted

    def _test_event(self, ctx: Context, bindings: dict[str, Any]) -> bool:
        for record in ctx.applied:
            event_id = getattr(record, "event_id", None)
            rule_id = getattr(record, "rule_id", None)
            inputs = getattr(record, "inputs", {})
            if self.event and event_id != self.event:
                continue
            if self.action and rule_id != self.action:
                continue
            matched = True
            for key, expected in self.match.items():
                expected = substitute(expected, bindings)
                if inputs.get(key) != expected:
                    matched = False
                    break
            if matched:
                return True
        return False

    def _test_containment(self, world: "World", bindings: dict[str, Any]) -> bool:
        target = self.resolve_ref(bindings)
        container = self.container
        if isinstance(container, str) and container.startswith("$") and container[1:] in bindings:
            container = bindings[container[1:]]
        return world.contains(target, container)

    def _test_route(self, ctx: Context, bindings: dict[str, Any]) -> bool:
        if ctx.navigation is None:
            return False
        start_ref = self.from_ref
        goal_ref = self.to_ref
        if isinstance(start_ref, str) and start_ref.startswith("$") and start_ref[1:] in bindings:
            start_ref = bindings[start_ref[1:]]
        if isinstance(goal_ref, str) and goal_ref.startswith("$") and goal_ref[1:] in bindings:
            goal_ref = bindings[goal_ref[1:]]
        start = ctx.world.cell_of(start_ref)
        goal = ctx.world.cell_of(goal_ref)
        if start is None or goal is None:
            return False
        path = ctx.navigation.shortest(ctx.world, self.mode or "walk", start, goal)
        return path is not None

    def _test_branch(self, ctx: Context, bindings: dict[str, Any]) -> bool:
        op = (self.over or {}).get("op") or (self.op if self.op in {"all", "any", "not"} else "all")
        if self.over:
            ref = self.over.get("ref", "")
            if isinstance(ref, str) and ref.startswith("$"):
                values = bindings.get(ref[1:], [])
            else:
                values = ref if isinstance(ref, list) else []
            template = self.over.get("condition") or {
                key: self.over[key] for key in ("kind", "path", "op", "value", "at", "at_ref") if key in self.over
            }
            results = []
            for value in values or []:
                local = dict(bindings)
                local["each"] = value
                results.append(Condition.from_dict(template).test(ctx.world, local, ctx))
        else:
            results = [c.test(ctx.world, bindings, ctx) for c in self.conditions]
        if op == "all":
            return all(results)
        if op == "any":
            return any(results)
        if op == "not":
            return not all(results)
        raise ValueError(f"unknown branch op: {op}")

    def test(self, world: "World", bindings: dict[str, Any], ctx: Context | None = None) -> bool:
        ctx = ctx or Context(world)
        if ctx.world is not world:
            ctx = Context(world, ctx.navigation, ctx.applied)
        if self.kind == "state":
            return self._test_state(world, bindings)
        if self.kind == "location":
            return self._test_location(world, bindings)
        if self.kind == "event":
            return self._test_event(ctx, bindings)
        if self.kind == "containment":
            return self._test_containment(world, bindings)
        if self.kind == "route":
            return self._test_route(ctx, bindings)
        if self.kind == "branch":
            return self._test_branch(ctx, bindings)
        raise ValueError(f"unknown condition kind: {self.kind}")

    def to_dict(self) -> dict[str, Any]:
        out: dict[str, Any] = {"kind": self.kind}
        if self.id:
            out["id"] = self.id
        for key in ("ref", "path", "op", "value", "at", "at_ref", "event", "action", "match", "container", "from_ref", "to_ref", "mode", "source", "description"):
            value = getattr(self, key)
            if value not in (None, "", {}, []):
                out[key] = value
        if self.conditions:
            out["conditions"] = [c.to_dict() for c in self.conditions]
        if self.over:
            out["over"] = self.over
        return out

    def semantic_key(self) -> tuple[Any, ...]:
        data = self.to_dict()
        for key in ("id", "source", "description"):
            data.pop(key, None)
        kind = data.get("kind", "state")
        data["kind"] = kind
        if kind == "state":
            data.setdefault("path", "holder")
            data.setdefault("op", "eq")
        return tuple(sorted((key, json.dumps(value, sort_keys=True, ensure_ascii=False) if isinstance(value, (dict, list)) else value) for key, value in data.items()))

    def equivalent(self, other: "Condition") -> bool:
        return self.semantic_key() == other.semantic_key()

    @classmethod
    def from_dict(cls, data: dict[str, Any]) -> "Condition":
        data = dict(data)
        data["conditions"] = [c if isinstance(c, Condition) else cls.from_dict(c) for c in data.get("conditions", [])]
        return cls(**data)


@dataclass
class Write:
    ref: str
    path: str
    value: Any

    def to_dict(self) -> dict[str, Any]:
        return {"ref": self.ref, "path": self.path, "value": self.value}


@dataclass
class Item:
    id: str
    type_id: str
    name: str = ""
    description: str = ""
    properties: dict[str, Any] = field(default_factory=dict)
    state: dict[str, Any] = field(default_factory=dict)
    holder: dict[str, Any] | None = None

    def to_dict(self) -> dict[str, Any]:
        return {
            "id": self.id,
            "type_id": self.type_id,
            "name": self.name,
            "description": self.description,
            "properties": self.properties,
            "state": self.state,
            "holder": self.holder,
        }


@dataclass
class World:
    items: dict[str, Item] = field(default_factory=dict)
    types: dict[str, dict[str, Any]] = field(default_factory=dict)
    locations: dict[str, dict[str, Any]] = field(default_factory=dict)
    edges: dict[str, dict[str, Any]] = field(default_factory=dict)
    regions: dict[str, dict[str, Any]] = field(default_factory=dict)
    navigation: Any = None
    transit: dict[str, dict[str, Any]] = field(default_factory=dict)
    now: float = 0.0

    def _item(self, item_id: str) -> Item:
        try:
            return self.items[item_id]
        except KeyError:
            raise KeyError(f"unknown item: {item_id}") from None

    def get(self, item_id: str, path: str) -> Any:
        item = self._item(item_id)
        if path == "holder":
            return item.holder
        if path == "name":
            return item.name
        if path == "type":
            return item.type_id
        parts = path.split(".")
        if parts[0] == "state":
            return _walk_get(item.state, parts[1:])
        if parts[0] == "properties":
            return _walk_get(item.properties, parts[1:])
        raise ValueError(f"unsupported path: {path}")

    def lookup(self, item_id: str, path: str) -> tuple[bool, Any]:
        item = self.items.get(item_id)
        if item is None:
            return False, None
        if path == "holder":
            return True, item.holder
        if path == "name":
            return True, item.name
        if path == "type":
            return True, item.type_id
        parts = path.split(".")
        if parts[0] == "state":
            return _walk_lookup(item.state, parts[1:])
        if parts[0] == "properties":
            return _walk_lookup(item.properties, parts[1:])
        raise ValueError(f"unsupported path: {path}")

    def set(self, item_id: str, path: str, value: Any) -> tuple[Any, Any]:
        item = self._item(item_id)
        if path == "holder":
            before = item.holder
            item.holder = value
            return before, value
        if path == "name":
            before = item.name
            item.name = value
            return before, value
        parts = path.split(".")
        if parts[0] == "state":
            before = _walk_set(item.state, parts[1:], value)
            return before, value
        if parts[0] == "properties":
            before = _walk_set(item.properties, parts[1:], value)
            return before, value
        raise ValueError(f"unsupported path: {path}")

    def holder(self, item_id: str) -> dict[str, Any] | None:
        return self._item(item_id).holder

    def move(self, item_id: str, holder: dict[str, Any]) -> tuple[Any, Any]:
        return self.set(item_id, "holder", holder)

    def chain(self, item_id: str) -> list[str]:
        chain: list[str] = []
        seen: set[str] = set()
        current = item_id
        while current not in seen:
            seen.add(current)
            chain.append(current)
            item = self.items.get(current)
            if item is None or not item.holder:
                return chain
            if item.holder.get("kind") == "item":
                current = item.holder.get("id")
                continue
            return chain
        return chain

    def in_transit(self, ref: str) -> bool:
        record = self.transit.get(ref)
        return bool(record and record.get("start", 0) <= self.now < record.get("end", 0))

    def cell_of(self, ref: str) -> str | None:
        if ref in self.locations:
            return ref
        if ref not in self.items:
            return None
        current = ref
        seen: set[str] = set()
        while current in self.items and current not in seen:
            if self.in_transit(current):
                return None
            seen.add(current)
            item = self.items[current]
            holder = item.holder
            if not holder:
                return None
            if holder.get("kind") == "second_level_graph":
                return holder.get("id")
            current = holder.get("id")
        return None

    def contains(self, item_id: str, container: str) -> bool:
        return container in self.chain(item_id)

    def copy(self) -> "World":
        return copy.deepcopy(self)

    def restore(self, snapshot: "World") -> None:
        self.items = copy.deepcopy(snapshot.items)
        self.types = copy.deepcopy(snapshot.types)
        self.locations = copy.deepcopy(snapshot.locations)
        self.edges = copy.deepcopy(snapshot.edges)
        self.regions = copy.deepcopy(snapshot.regions)
        self.navigation = snapshot.navigation
        self.transit = copy.deepcopy(snapshot.transit)
        self.now = snapshot.now
