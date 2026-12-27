from __future__ import annotations

import copy
import json
import math
from dataclasses import dataclass, field
from typing import Any

from .errors import CONFLICT, NECESSITY, NEW_STATE, Unresolved
from .log import OperationLog
from .model import Condition, Context, World, substitute
from .rules import Rule, registered


class ActionRejected(Exception):
    def __init__(self, reason: str, details: dict[str, Any] | None = None) -> None:
        super().__init__(reason)
        self.reason = reason
        self.details = details or {}


@dataclass
class AppliedEvent:
    event_id: str
    rule_id: str
    inputs: dict[str, Any]
    start: float
    end: float
    stage: str = "instant"


@dataclass
class PlannedWrite:
    item_id: str
    path: str
    value: Any
    before: Any
    from_cell: str | None = None
    to_cell: str | None = None
    before_found: bool = True


@dataclass
class Event:
    time: float
    seq: int
    rule_id: str
    inputs: dict[str, Any] = field(default_factory=dict)
    checked: list[Condition] = field(default_factory=list)
    checked_results: list[bool] = field(default_factory=list)
    submitted_at: float = 0
    source: str = ""
    event_id: str = ""
    stage: str = "instant"
    movements: list[dict[str, Any]] = field(default_factory=list)
    phase: str = "start"
    phase_time: float = 0
    end_time: float | None = None
    started_at: float | None = None
    finished_at: float | None = None
    plan: list[PlannedWrite] = field(default_factory=list)
    changes: list[dict[str, Any]] = field(default_factory=list)
    planned: dict[tuple[str, str], Any] = field(default_factory=dict)
    start_state: dict[str, Any] = field(default_factory=dict)
    end_state: dict[str, Any] = field(default_factory=dict)
    transit_subjects: list[str] = field(default_factory=list)
    result: dict[str, Any] | None = None
    status: str | None = None

    def __getattr__(self, name: str) -> Any:
        inputs = object.__getattribute__(self, "inputs")
        if name in inputs:
            return inputs[name]
        raise AttributeError(name)


class _Writer:
    def __init__(self, engine: "Engine", event: Event) -> None:
        self._engine = engine
        self._event = event

    def get(self, item_id: str, path: str) -> Any:
        return self._engine.world.get(item_id, path)

    def holder(self, item_id: str) -> dict[str, Any] | None:
        return self._engine.world.holder(item_id)

    def set(self, item_id: str, path: str, value: Any) -> Any:
        self._engine._write(self._event, item_id, path, value)
        return value

    def move(self, item_id: str, holder: dict[str, Any]) -> Any:
        return self.set(item_id, "holder", holder)


class Engine:
    def __init__(
        self,
        world: World,
        rules: list[Rule] | None = None,
        log: OperationLog | None = None,
        clock: float = 0,
        navigation: Any = None,
        timing: dict[str, Any] | None = None,
    ) -> None:
        self.world = world
        self.world.now = clock
        self.navigation = navigation if navigation is not None else getattr(world, "navigation", None)
        self.timing = timing or {}
        self.rules: dict[str, Rule] = {}
        for r in (rules if rules is not None else registered().values()):
            self.add_rule(r)
        self.log = log if log is not None else OperationLog(None)
        self.clock = clock
        self._seq = 0
        self._queue: list[Event] = []
        self._events_by_id: dict[str, Event] = {}
        self._results_by_id: dict[str, dict[str, Any]] = {}
        self._requests_by_id: dict[str, str] = {}
        self.history: list[dict[str, Any]] = []
        self.applied: list[AppliedEvent] = []
        self.unresolved: list[Unresolved] = []

    def add_rule(self, r: Rule) -> Rule:
        self.rules[r.id] = r
        return r

    def _next_seq(self) -> int:
        self._seq += 1
        return self._seq

    def _signature(
        self,
        rule_id: str,
        inputs: dict[str, Any],
        checked: list[Condition],
        stage: str,
        source: str,
        start: Any,
    ) -> str:
        return json.dumps(
            {
                "rule_id": rule_id,
                "inputs": inputs,
                "checked": [c.to_dict() for c in checked],
                "stage": stage,
                "source": source,
                "start": start,
            },
            sort_keys=True,
            ensure_ascii=False,
            default=str,
        )

    def _context(self) -> Context:
        return Context(self.world, self.navigation, self.applied)

    def _queue_key(self, event: Event) -> tuple[float, int, int]:
        return (event.phase_time, 0 if event.phase == "end" else 1, event.seq)

    def _enqueue(self, event: Event) -> None:
        self._queue.append(event)
        self._queue.sort(key=self._queue_key)

    def _validate_inputs(self, rule: Rule, inputs: dict[str, Any]) -> None:
        for name in inputs:
            if name not in rule.inputs:
                raise Unresolved(
                    NEW_STATE,
                    f"undeclared input for {rule.id}: {name}",
                    {
                        "rule_id": rule.id,
                        "field": name,
                        "declared": sorted(rule.inputs),
                        "needs": f"declare input {name!r} on rule {rule.id!r} or remove it",
                    },
                )
        for name, spec in rule.inputs.items():
            if name not in inputs:
                if spec.get("nullable"):
                    continue
                raise Unresolved(
                    NECESSITY,
                    f"missing input for {rule.id}: {name}",
                    {"rule_id": rule.id, "field": name, "needs": f"provide input {name!r}"},
                )
            value = inputs[name]
            if value is None and not spec.get("nullable"):
                raise Unresolved(
                    NECESSITY,
                    f"input is null for {rule.id}: {name}",
                    {"rule_id": rule.id, "field": name, "needs": f"provide a non-null input {name!r}"},
                )
            if value is None:
                continue
            value_type = spec.get("value_type")
            if value_type == "item_ref" and value not in self.world.items:
                raise Unresolved(
                    NECESSITY,
                    f"unknown item ref for {name}: {value}",
                    {"rule_id": rule.id, "field": name, "value": value, "needs": "declare the referenced item"},
                )
            if value_type == "second_level_graph_ref" and value not in self.world.locations:
                raise Unresolved(
                    NECESSITY,
                    f"unknown location ref for {name}: {value}",
                    {"rule_id": rule.id, "field": name, "value": value, "needs": "declare the referenced location"},
                )
            if value_type == "item_ref_list":
                if not isinstance(value, list) or not all(v in self.world.items for v in value):
                    raise Unresolved(
                        NECESSITY,
                        f"unknown item ref list for {name}: {value}",
                        {"rule_id": rule.id, "field": name, "value": value, "needs": "declare all referenced items"},
                    )
            if value is not None and value_type in {"string", "number", "boolean"}:
                if not self._value_matches(value, value_type):
                    raise Unresolved(
                        NECESSITY,
                        f"input type mismatch for {rule.id}: {name}",
                        {"rule_id": rule.id, "field": name, "value": value, "expected": value_type},
                    )

    @staticmethod
    def _value_matches(value: Any, value_type: str) -> bool:
        if value_type == "string":
            return isinstance(value, str)
        if value_type == "number":
            return isinstance(value, (int, float)) and not isinstance(value, bool)
        if value_type == "boolean":
            return isinstance(value, bool)
        return True

    def _synthetic_event(
        self,
        rule_id: str,
        inputs: dict[str, Any] | None,
        checked: list[Condition] | None,
        at: float,
        source: str,
        event_id: str,
        stage: str,
    ) -> Event:
        return Event(
            time=at,
            seq=self._next_seq(),
            rule_id=rule_id,
            inputs=dict(inputs or {}),
            checked=list(checked or []),
            submitted_at=at,
            source=source,
            event_id=event_id,
            stage=stage or "instant",
            phase_time=at,
            started_at=at,
        )

    def _record_failure(
        self,
        event: Event,
        status: str,
        reason: str | None = None,
        failed: list[dict[str, Any]] | None = None,
        unresolved: Unresolved | None = None,
        error: Exception | None = None,
    ) -> dict[str, Any]:
        if unresolved is not None:
            self.unresolved.append(unresolved)
        return self._finish(event, status, [], reason=reason, failed=failed, unresolved=unresolved, error=error)

    def submit(
        self,
        rule_id: str,
        inputs: dict[str, Any] | None = None,
        checked: list[Condition | dict[str, Any]] | None = None,
        at: float | None = None,
        source: str = "",
        event_id: str = "",
        stage: str | None = None,
    ) -> Event:
        inputs = dict(inputs or {})
        conds = [c if isinstance(c, Condition) else Condition.from_dict(c) for c in (checked or [])]
        submitted_at = self.clock if at is None else float(at)
        if not math.isfinite(submitted_at):
            event = self._synthetic_event(rule_id, inputs, conds, self.clock, source, event_id, stage or "instant")
            self._record_failure(event, "rejected", reason="invalid_time")
            raise ActionRejected("invalid_time", {"at": submitted_at, "clock": self.clock})
        stage_hint = stage or (self.rules[rule_id].stage if rule_id in self.rules else "instant")
        signature = self._signature(rule_id, inputs, conds, stage_hint, source, submitted_at if at is not None else "<clock>")
        if event_id and event_id in self._events_by_id:
            if self._requests_by_id.get(event_id) != signature:
                raise ActionRejected(
                    "event_id_conflict",
                    {"event_id": event_id, "reason": "same event_id was already used for a different request"},
                )
            return self._events_by_id[event_id]
        if submitted_at < self.clock:
            event = self._synthetic_event(rule_id, inputs, conds, submitted_at, source, event_id, stage or "instant")
            self._record_failure(event, "rejected", reason="past_event")
            raise ActionRejected("past_event", {"at": submitted_at, "clock": self.clock})
        rule = self.rules.get(rule_id)
        if rule is None:
            event = self._synthetic_event(rule_id, inputs, conds, submitted_at, source, event_id, stage or "instant")
            unresolved = Unresolved(
                NEW_STATE,
                f"unknown action: {rule_id}",
                {
                    "action": rule_id,
                    "known_actions": sorted(self.rules),
                    "needs": f"register rule {rule_id!r} or use a declared action",
                },
            )
            self._record_failure(event, "unresolved", unresolved=unresolved)
            raise unresolved
        try:
            self._validate_inputs(rule, inputs)
        except Unresolved as unresolved:
            event = self._synthetic_event(rule_id, inputs, conds, submitted_at, source, event_id, stage or rule.stage)
            self._record_failure(event, "unresolved", unresolved=unresolved)
            raise
        except Exception as exc:
            event = self._synthetic_event(rule_id, inputs, conds, submitted_at, source, event_id, stage or rule.stage)
            self._finish(event, "error", [], error=exc)
            raise
        estimate = self._estimate_end(rule, inputs, submitted_at, stage or rule.stage)
        event = Event(
            time=estimate,
            seq=self._next_seq(),
            rule_id=rule_id,
            inputs=inputs,
            checked=conds,
            submitted_at=submitted_at,
            source=source,
            event_id=event_id,
            stage=stage or rule.stage,
            phase="start",
            phase_time=submitted_at,
        )
        if event_id:
            self._events_by_id[event_id] = event
            self._requests_by_id[event_id] = signature
        self._enqueue(event)
        return event

    def _estimate_end(self, rule: Rule, inputs: dict[str, Any], at: float, stage: str) -> float:
        base = float(rule.duration)
        if stage == "progress" and base <= 0:
            base = float(self.timing.get("default_progress_seconds", 1))
        if at != self.clock or self.navigation is None:
            return at + base
        durations: list[float] = [base]
        try:
            for write in rule.effects:
                if write.path != "holder":
                    continue
                item_id = self._write_target(write.ref, inputs)
                before = self.world.cell_of(item_id)
                after = self._holder_cell(substitute(write.value, inputs))
                if before and after and before != after:
                    mode = rule.movement_mode or self.navigation.mode_for_type(self._type_of(item_id))
                    route = self.navigation.shortest(self.world, mode, before, after)
                    if route is not None:
                        durations.append(float(self.navigation.duration(mode, route["length"])))
        except Exception:
            return at + base
        return at + max(durations)

    def run(self, until: float | None = None) -> list[dict[str, Any]]:
        if until is not None and not math.isfinite(until):
            raise ValueError("run until must be a finite time")
        results: list[dict[str, Any]] = []
        while self._queue:
            event = self._queue[0]
            if until is not None and event.phase_time > until:
                break
            self._queue.pop(0)
            if event.phase_time > self.clock:
                self.clock = event.phase_time
            self.world.now = self.clock
            if event.phase == "start":
                result = self._start_event(event)
            else:
                result = self._end_event(event)
            if result is not None:
                results.append(result)
        if until is not None and until > self.clock:
            self.clock = until
            self.world.now = until
        return results

    def apply(
        self,
        rule_id: str,
        inputs: dict[str, Any] | None = None,
        checked: list[Condition | dict[str, Any]] | None = None,
    ) -> dict[str, Any]:
        try:
            event = self.submit(rule_id, inputs, checked)
        except Unresolved:
            return self.history[-1]
        return self._drive(event)

    def execute_event(
        self,
        rule_id: str,
        inputs: dict[str, Any] | None = None,
        checked: list[Condition | dict[str, Any]] | None = None,
        event_id: str = "",
        stage: str = "instant",
        start: float | None = None,
        source: str = "",
    ) -> dict[str, Any]:
        if event_id and event_id in self._results_by_id:
            start_time = self.clock if start is None else float(start)
            conds = [c if isinstance(c, Condition) else Condition.from_dict(c) for c in (checked or [])]
            signature = self._signature(rule_id, dict(inputs or {}), conds, stage or "instant", source, start_time if start is not None else "<clock>")
            if self._requests_by_id.get(event_id) != signature:
                raise ActionRejected(
                    "event_id_conflict",
                    {"event_id": event_id, "reason": "same event_id was already applied for a different request"},
                )
            return self._results_by_id[event_id]
        try:
            event = self.submit(rule_id, inputs, checked, at=start, source=source, event_id=event_id, stage=stage)
        except ActionRejected as rejected:
            if rejected.reason == "event_id_conflict":
                raise
            return self.history[-1]
        except Unresolved:
            return self.history[-1]
        return self._drive(event)

    def _drive(self, event: Event) -> dict[str, Any]:
        guard = 0
        while event.result is None:
            guard += 1
            if guard > 10000:
                raise RuntimeError(f"event {event.seq} did not finish")
            self.run(until=event.phase_time)
            if event.result is None and not self._queue:
                return self._finish(event, "error", [], error=RuntimeError("event left the queue without a result"))
        return event.result

    def _subjects(self, rule: Rule, inputs: dict[str, Any]) -> list[str]:
        subjects: list[str] = []
        for name, spec in rule.inputs.items():
            value = inputs.get(name)
            value_type = spec.get("value_type")
            if value_type == "item_ref" and value in self.world.items:
                subjects.append(value)
            elif value_type == "item_ref_list" and isinstance(value, list):
                subjects.extend(v for v in value if v in self.world.items)
        for write in rule.effects:
            target = self._write_target(write.ref, inputs)
            if target in self.world.items:
                subjects.append(target)
        return sorted(set(subjects))

    def _transit_conflicts(self, rule: Rule, inputs: dict[str, Any]) -> list[str]:
        return [subject for subject in self._subjects(rule, inputs) if self.world.in_transit(subject)]

    def _state_of(self, refs: list[str]) -> dict[str, Any]:
        out: dict[str, Any] = {}
        for ref in refs:
            item = self.world.items.get(ref)
            if item is None:
                continue
            out[ref] = {
                "holder": copy.deepcopy(item.holder),
                "state": copy.deepcopy(item.state),
                "properties": copy.deepcopy(item.properties),
            }
        return out

    def _affected_refs(self, rule: Rule, inputs: dict[str, Any]) -> list[str]:
        refs = set(self._subjects(rule, inputs))
        for write in rule.effects:
            refs.add(self._write_target(write.ref, inputs))
        return sorted(ref for ref in refs if ref)

    def _missing_field(self, target: str, path: str) -> dict[str, Any]:
        item = self.world.items.get(target)
        prefix = path.split(".")[0]
        field = ".".join(path.split(".")[1:]) or path
        type_spec = self.world.types.get(item.type_id, {}) if item is not None else {}
        declared = field in (type_spec.get(prefix) or {}) if prefix in {"state", "properties"} else False
        if item is None:
            needs = "declare the referenced item"
        elif not type_spec:
            needs = f"declare item type {item.type_id!r} and field {field!r}"
        elif not declared:
            needs = f"declare {prefix} field {field!r} on type {item.type_id!r} or correct the condition"
        else:
            needs = f"add {prefix} field {field!r} to instance {target!r}"
        return {
            "item_id": target,
            "type_id": item.type_id if item is not None else None,
            "path": path,
            "field": field,
            "declared_in_type": declared,
            "needs": needs,
        }

    def _missing_conditions(self, conditions: list[Condition], inputs: dict[str, Any]) -> list[dict[str, Any]]:
        missing: list[dict[str, Any]] = []
        for condition in conditions:
            if condition.kind == "state":
                target = condition.resolve_ref(inputs)
                found, _ = self.world.lookup(target, condition.path)
                if not found:
                    missing.append(self._missing_field(target, condition.path))
            elif condition.kind == "branch":
                missing.extend(self._missing_conditions(condition.conditions, inputs))
                if condition.over:
                    ref = condition.over.get("ref", "")
                    values = inputs.get(ref[1:], []) if isinstance(ref, str) and ref.startswith("$") else (ref if isinstance(ref, list) else [])
                    template = condition.over.get("condition")
                    if template:
                        for value in values or []:
                            local = dict(inputs)
                            local["each"] = value
                            missing.extend(self._missing_conditions([Condition.from_dict(template)], local))
        return missing

    def _start_event(self, event: Event) -> dict[str, Any] | None:
        rule = self.rules[event.rule_id]
        event.started_at = event.phase_time
        self.clock = max(self.clock, event.phase_time)
        self.world.now = self.clock
        ctx = self._context()
        try:
            missing = self._missing_conditions(list(event.checked) + list(rule.requires), event.inputs)
            if missing:
                raise Unresolved(
                    NEW_STATE,
                    "condition references an undeclared state field",
                    {"fields": missing, "needs": missing[0]["needs"]},
                )
            checked_ok = [c.test(self.world, event.inputs, ctx) for c in event.checked]
            if not all(checked_ok):
                failed = [c.to_dict() for c, ok in zip(event.checked, checked_ok) if not ok]
                event.end_time = event.phase_time
                return self._finish(event, "rejected", [], reason="checked_condition_false", failed=failed)
            event.checked_results = checked_ok
            failed = [c.to_dict() for c in rule.requires if not c.test(self.world, event.inputs, ctx)]
            if failed:
                event.end_time = event.phase_time
                return self._finish(event, "rejected", [], reason="requires_failed", failed=failed)
            conflicts = self._transit_conflicts(rule, event.inputs)
            if conflicts:
                event.end_time = event.phase_time
                return self._finish(
                    event,
                    "rejected",
                    [],
                    reason="subject_in_transit",
                    failed=[{"subject": subject, "transit": copy.deepcopy(self.world.transit.get(subject, {}))} for subject in conflicts],
                )
            refs = self._affected_refs(rule, event.inputs)
            event.start_state = self._state_of(refs)
        except Unresolved as unresolved:
            event.end_time = event.phase_time
            self.unresolved.append(unresolved)
            return self._finish(event, "unresolved", [], unresolved=unresolved)
        except Exception as exc:
            event.end_time = event.phase_time
            self._finish(event, "error", [], error=exc)
            raise
        snapshot = self.world.copy()
        event.plan = []
        event.changes = []
        event.movements = []
        event.planned = {}
        try:
            for write in rule.effects:
                target = self._write_target(write.ref, event.inputs)
                value = substitute(write.value, event.inputs)
                self._write(event, target, write.path, value)
            if rule.fn is not None:
                rule.fn(_Writer(self, event), event)
        except Unresolved as unresolved:
            self.world.restore(snapshot)
            self.world.now = self.clock
            event.movements = []
            event.end_time = event.phase_time
            self.unresolved.append(unresolved)
            return self._finish(event, "unresolved", [], unresolved=unresolved)
        except Exception as exc:
            self.world.restore(snapshot)
            self.world.now = self.clock
            event.movements = []
            event.end_time = event.phase_time
            self._finish(event, "error", [], error=exc)
            raise

        durations = [float(rule.duration)]
        if event.stage == "progress":
            durations.append(float(self.timing.get("default_progress_seconds", 1)))
        durations.extend(float(m["duration"]) for m in event.movements)
        duration = max(durations)
        event.end_time = event.phase_time + duration
        event.time = event.end_time

        if duration <= 0:
            self._clear_transit(event)
            event.end_state = self._state_of(sorted(set(refs) | set(event.transit_subjects)))
            self.applied.append(AppliedEvent(event.event_id, event.rule_id, dict(event.inputs), event.submitted_at, event.end_time, event.stage))
            return self._finish(event, "applied", list(event.changes), duration=duration, logic_duration=self._logic_duration(event, duration))

        transit = copy.deepcopy(self.world.transit)
        for subject in event.transit_subjects:
            record = transit.get(subject)
            if record is not None and record.get("event_seq") == event.seq:
                record["end"] = event.end_time
        self.world.restore(snapshot)
        self.world.transit = transit
        self.world.now = self.clock
        event.phase = "end"
        event.phase_time = event.end_time
        self._enqueue(event)
        return None

    def _end_event(self, event: Event) -> dict[str, Any] | None:
        event.end_time = event.phase_time
        event.time = event.end_time
        snapshot = self.world.copy()
        changes: list[dict[str, Any]] = []
        expected: dict[tuple[str, str], tuple[bool, Any]] = {}
        try:
            for planned in event.plan:
                key = (planned.item_id, planned.path)
                found, before_now = self.world.lookup(planned.item_id, planned.path)
                wanted_found, wanted_before = expected.get(key, (planned.before_found, planned.before))
                if (found, before_now) != (wanted_found, wanted_before):
                    raise Unresolved(
                        CONFLICT,
                        f"planned write changed before completion: {planned.item_id}.{planned.path}",
                        {
                            "event_id": event.event_id,
                            "item_id": planned.item_id,
                            "path": planned.path,
                            "expected_before": wanted_before,
                            "actual_before": before_now,
                        },
                    )
                _, after = self.world.set(planned.item_id, planned.path, planned.value)
                expected[key] = (True, planned.value)
                change: dict[str, Any] = {
                    "target_kind": "item",
                    "target_id": planned.item_id,
                    "path": planned.path,
                    "before": before_now,
                    "after": after,
                }
                if planned.path == "holder":
                    change["from_cell"] = planned.from_cell
                    change["to_cell"] = planned.to_cell
                changes.append(change)
            self._clear_transit(event)
        except Unresolved as unresolved:
            self.world.restore(snapshot)
            self.world.now = self.clock
            self._clear_transit(event)
            event.movements = []
            self.unresolved.append(unresolved)
            return self._finish(event, "unresolved", [], unresolved=unresolved)
        except Exception as exc:
            self.world.restore(snapshot)
            self.world.now = self.clock
            self._clear_transit(event)
            event.movements = []
            self._finish(event, "error", [], error=exc)
            raise
        duration = float(event.end_time - event.submitted_at)
        refs = {planned.item_id for planned in event.plan}
        event.end_state = self._state_of(sorted(refs | set(event.transit_subjects)))
        self.applied.append(AppliedEvent(event.event_id, event.rule_id, dict(event.inputs), event.submitted_at, event.end_time, event.stage))
        return self._finish(event, "applied", changes, duration=duration, logic_duration=self._logic_duration(event, duration))

    def _logic_duration(self, event: Event, duration: float) -> float:
        return duration if event.stage == "progress" else 0.0

    def _clear_transit(self, event: Event) -> None:
        for subject, record in list(self.world.transit.items()):
            if record.get("event_seq") == event.seq:
                del self.world.transit[subject]

    def _write_target(self, ref: str, inputs: dict[str, Any]) -> str:
        target = ref[1:] if ref.startswith("$") and ref[1:] in inputs else ref
        return inputs[target] if target in inputs else target

    def _type_of(self, item_id: str) -> str | None:
        item = self.world.items.get(item_id)
        return item.type_id if item else None

    def _holder_cell(self, holder: Any) -> str | None:
        if not isinstance(holder, dict):
            return None
        kind = holder.get("kind")
        target = holder.get("id")
        if kind in {"second_level_graph", "graph"}:
            return target if target in self.world.locations else None
        if kind == "item":
            return self.world.cell_of(target)
        return None

    def _write(self, event: Event, item_id: str, path: str, value: Any) -> dict[str, Any]:
        self._validate_write(item_id, path, value, event.rule_id)
        key = (item_id, path)
        if key in event.planned and event.planned[key] != value:
            raise Unresolved(
                CONFLICT,
                f"conflicting writes in one event: {item_id}.{path}",
                {"item_id": item_id, "path": path, "previous": event.planned[key], "value": value},
            )
        event.planned[key] = value
        before_found, before = self.world.lookup(item_id, path)
        before_cell = None
        to_cell = None
        movement: dict[str, Any] | None = None
        if path == "holder":
            before_cell = self.world.cell_of(item_id)
            to_cell = self._holder_cell(value)
            if before_cell and to_cell and before_cell != to_cell:
                if self.navigation is None:
                    raise Unresolved(
                        NECESSITY,
                        f"navigation unavailable for movement {before_cell} -> {to_cell}",
                        {"item_id": item_id, "from": before_cell, "to": to_cell, "needs": "provide a navigation graph"},
                    )
                mode = self.rules[event.rule_id].movement_mode or self.navigation.mode_for_type(self._type_of(item_id))
                route = self.navigation.shortest(self.world, mode, before_cell, to_cell)
                if route is None:
                    raise Unresolved(
                        NECESSITY,
                        f"no {mode} route {before_cell} -> {to_cell}",
                        {"item_id": item_id, "mode": mode, "from": before_cell, "to": to_cell},
                    )
                duration = float(self.navigation.duration(mode, route["length"]))
                movement = {
                    "target_id": item_id,
                    "mode": mode,
                    "from_cell": before_cell,
                    "to_cell": to_cell,
                    "path": list(route["edges"]),
                    "cells": list(route["cells"]),
                    "length": float(route["length"]),
                    "duration": duration,
                }
        _, after = self.world.set(item_id, path, value)
        change: dict[str, Any] = {
            "target_kind": "item",
            "target_id": item_id,
            "path": path,
            "before": before,
            "after": after,
        }
        if path == "holder":
            change["from_cell"] = before_cell
            change["to_cell"] = to_cell
            if movement is not None:
                subjects = [item_id] + [other for other in self.world.items if other != item_id and self.world.contains(other, item_id)]
                start = float(event.submitted_at)
                end = start + float(movement["duration"])
                for subject in subjects:
                    self.world.transit[subject] = {
                        "start": start,
                        "end": end,
                        "carrier": item_id,
                        "path": list(movement["path"]),
                        "mode": movement["mode"],
                        "event_seq": event.seq,
                    }
                movement["transit"] = subjects
                event.movements.append(movement)
                for subject in subjects:
                    if subject not in event.transit_subjects:
                        event.transit_subjects.append(subject)
        event.plan.append(PlannedWrite(item_id, path, value, before, before_cell, to_cell, before_found))
        event.changes.append(change)
        return change

    def _validate_write(self, item_id: str, path: str, value: Any, rule_id: str) -> None:
        item = self.world.items.get(item_id)
        if item is None:
            raise Unresolved(
                NEW_STATE,
                f"unknown item: {item_id}",
                {"rule_id": rule_id, "item_id": item_id, "needs": "declare the target item or correct the ref"},
            )
        type_spec = self.world.types.get(item.type_id)
        if type_spec is None:
            if self.world.types:
                raise Unresolved(
                    NEW_STATE,
                    f"undeclared item type: {item.type_id}",
                    {"rule_id": rule_id, "item_id": item_id, "type_id": item.type_id, "needs": "declare the item type"},
                )
            return
        if path == "holder":
            self._validate_holder(item, type_spec, value, rule_id)
            return
        if path == "name":
            if not isinstance(value, str):
                raise Unresolved(NEW_STATE, "name must be a string", {"item_id": item_id, "value": value})
            return
        parts = path.split(".")
        if parts[0] not in {"state", "properties"} or len(parts) < 2:
            raise ValueError(f"unsupported write path: {path}")
        group = type_spec.get(parts[0]) or {}
        field = parts[1]
        if field not in group:
            raise Unresolved(
                NEW_STATE,
                f"undeclared {parts[0]} field: {item.type_id}.{field}",
                {
                    "rule_id": rule_id,
                    "item_id": item_id,
                    "type_id": item.type_id,
                    "path": path,
                    "field": field,
                    "value": value,
                    "needs": f"declare {parts[0]} field {field!r} on type {item.type_id!r} or correct the rule",
                },
            )
        self._validate_schema_value(item_id, path, value, group[field], rule_id)

    def _validate_schema_value(self, item_id: str, path: str, value: Any, spec: dict[str, Any], rule_id: str) -> None:
        if value is None:
            if not spec.get("nullable", False):
                raise Unresolved(
                    NEW_STATE,
                    f"null is not allowed for {path}",
                    {"rule_id": rule_id, "item_id": item_id, "path": path, "needs": "write a non-null value or mark the field nullable"},
                )
            return
        value_type = spec.get("value_type")
        if value_type is None:
            return
        if value_type == "item_ref":
            ok = isinstance(value, str) and value in self.world.items
        elif value_type == "item_ref_list":
            ok = isinstance(value, list) and all(isinstance(v, str) and v in self.world.items for v in value)
        elif value_type in {"string", "number", "boolean"}:
            ok = self._value_matches(value, value_type)
        else:
            raise ValueError(f"unknown schema value_type: {value_type}")
        if not ok:
            raise Unresolved(
                NEW_STATE,
                f"value does not match schema {path}: {value_type}",
                {"rule_id": rule_id, "item_id": item_id, "path": path, "value": value, "expected": value_type},
            )

    def _validate_holder(self, item: Any, type_spec: dict[str, Any], value: Any, rule_id: str) -> None:
        schema = type_spec.get("holder") or {}
        if value is None:
            if schema.get("mode") == "required":
                raise Unresolved(
                    NECESSITY,
                    f"holder is required for {item.id}",
                    {"rule_id": rule_id, "item_id": item.id, "needs": "move the item to a location or item"},
                )
            return
        if not isinstance(value, dict) or not value.get("kind") or not value.get("id"):
            raise Unresolved(
                NEW_STATE,
                f"invalid holder value for {item.id}",
                {"rule_id": rule_id, "item_id": item.id, "value": value, "needs": "use {kind, id} holder form"},
            )
        kind = value["kind"]
        target = value["id"]
        if kind in {"second_level_graph", "graph"}:
            if schema and not schema.get("allow_second_level_graph", True):
                raise Unresolved(NECESSITY, f"{item.type_id} cannot be held by a graph location", {"item_id": item.id, "holder": value})
            if target not in self.world.locations:
                raise Unresolved(
                    NECESSITY,
                    f"unknown location holder for {item.id}: {target}",
                    {"rule_id": rule_id, "item_id": item.id, "holder": value, "needs": "declare the location"},
                )
            return
        if kind == "item":
            if target == item.id:
                raise Unresolved(CONFLICT, f"item cannot contain itself: {item.id}", {"item_id": item.id})
            other = self.world.items.get(target)
            if other is None:
                raise Unresolved(
                    NECESSITY,
                    f"unknown item holder for {item.id}: {target}",
                    {"rule_id": rule_id, "item_id": item.id, "holder": value, "needs": "declare the container item"},
                )
            allowed = schema.get("allowed_item_type_ids") or []
            if allowed and other.type_id not in allowed:
                raise Unresolved(
                    NECESSITY,
                    f"{item.type_id} cannot be held by {other.type_id}",
                    {"rule_id": rule_id, "item_id": item.id, "holder": other.id, "allowed": allowed},
                )
            if item.id in self.world.chain(target):
                raise Unresolved(CONFLICT, f"holder cycle for {item.id}", {"item_id": item.id, "holder": other.id})
            return
        raise Unresolved(
            NEW_STATE,
            f"unsupported holder kind: {kind}",
            {"rule_id": rule_id, "item_id": item.id, "holder": value, "needs": "use item or second_level_graph holder kind"},
        )

    def _finish(
        self,
        event: Event,
        status: str,
        changes: list[dict[str, Any]],
        reason: str | None = None,
        failed: list[dict[str, Any]] | None = None,
        unresolved: Unresolved | None = None,
        duration: float = 0.0,
        logic_duration: float = 0.0,
        error: Exception | None = None,
    ) -> dict[str, Any]:
        successful = status == "applied"
        finish_time = event.end_time if successful and event.end_time is not None else max(self.clock, event.submitted_at)
        event.finished_at = finish_time
        timed_changes = [change | {"time": finish_time} for change in changes] if successful else []
        result: dict[str, Any] = {
            "status": status,
            "time": finish_time,
            "event_seq": event.seq,
            "event_id": event.event_id,
            "stage": event.stage,
            "start": event.submitted_at,
            "end": finish_time,
            "duration": duration if successful else 0.0,
            "logic_duration": logic_duration if successful else 0.0,
            "path": event.movements[0]["path"] if successful and event.movements else [],
            "movements": event.movements if successful else [],
            "changes": timed_changes,
            "started_at": event.started_at if event.started_at is not None else event.submitted_at,
            "finished_at": finish_time,
            "checked_results": list(event.checked_results),
            "start_state": copy.deepcopy(event.start_state),
            "end_state": copy.deepcopy(event.end_state),
        }
        if reason is not None:
            result["reason"] = reason
        if failed:
            result["failed_conditions"] = failed
        if unresolved is not None:
            result["unresolved"] = unresolved.to_dict()
        if error is not None:
            result["error"] = {"type": type(error).__name__, "message": str(error)}
        request = {
            "rule_id": event.rule_id,
            "event_id": event.event_id,
            "inputs": event.inputs,
            "checked": [c.to_dict() for c in event.checked],
            "checked_results": event.checked_results,
            "submitted_at": event.submitted_at,
            "started_at": event.started_at,
            "stage": event.stage,
            "source": event.source,
        }
        entry = self.log.record("apply", event.rule_id, request, result)
        stored = entry["result"]
        event.status = status
        event.result = stored
        if event.event_id:
            if status == "applied":
                self._results_by_id[event.event_id] = stored
                self._events_by_id[event.event_id] = event
            else:
                self._results_by_id.pop(event.event_id, None)
                self._events_by_id.pop(event.event_id, None)
                self._requests_by_id.pop(event.event_id, None)
        self.history.append(stored | {"operation_sequence": entry["operation_sequence"], "logic_id": entry["logic_id"]})
        return stored

    def check(
        self,
        rule_id: str,
        inputs: dict[str, Any] | None = None,
        checked: list[Condition | dict[str, Any]] | None = None,
    ) -> dict[str, Any]:
        rule = self.rules.get(rule_id)
        if rule is None:
            raise Unresolved(
                NEW_STATE,
                f"unknown action: {rule_id}",
                {"action": rule_id, "known_actions": sorted(self.rules), "needs": f"register rule {rule_id!r}"},
            )
        inputs = dict(inputs or {})
        self._validate_inputs(rule, inputs)
        conds = [c if isinstance(c, Condition) else Condition.from_dict(c) for c in (checked or [])]
        ctx = self._context()
        requires_hold = [c.test(self.world, inputs, ctx) for c in rule.requires]
        checked_hold = [c.test(self.world, inputs, ctx) for c in conds]
        uncovered = [c.to_dict() for c in rule.requires if not any(c.equivalent(other) for other in conds)]
        return {
            "ok": all(requires_hold) and all(checked_hold),
            "requires": [c.to_dict() for c in rule.requires],
            "requires_hold": requires_hold,
            "checked": [c.to_dict() for c in conds],
            "checked_hold": checked_hold,
            "uncovered": uncovered,
            "missing_fields": self._missing_conditions(list(rule.requires) + list(conds), inputs),
        }

    def probe(
        self,
        rule_id: str,
        inputs: dict[str, Any] | None = None,
        break_writes: list[tuple[str, str, Any]] | None = None,
    ) -> dict[str, Any]:
        clone = self.clone()
        for item_id, path, value in break_writes or []:
            clone.world.set(item_id, path, value)
        try:
            return clone.apply(rule_id, inputs)
        except ActionRejected as rejected:
            return {"status": "rejected", "reason": rejected.reason, "changes": []}
        except Unresolved as unresolved:
            return {"status": "unresolved", "unresolved": unresolved.to_dict(), "changes": []}

    def clone(self) -> "Engine":
        clone = Engine(self.world.copy(), list(self.rules.values()), OperationLog(None), clock=self.clock, navigation=self.navigation, timing=dict(self.timing))
        clone.applied = list(self.applied)
        clone._seq = self._seq
        return clone
