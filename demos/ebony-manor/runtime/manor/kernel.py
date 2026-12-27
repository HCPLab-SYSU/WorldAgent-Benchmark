"""Opt-in game profile of the repository's WorldAgent Engine.

Absolute in-game seconds are the sole clock. The agenda is the Engine queue:
a wake entry gives the case a chance to submit a transaction at a boundary.
Movement uses the original Engine's planned holder changes and transit locks.
Every transaction, including a shared group, is checked, applied, and logged
by the existing Engine. This profile does not affect benchmark scheduling.
"""

from __future__ import annotations

import copy
from dataclasses import asdict
from typing import Any

from engine import Engine, Event, Item, World, Rule, Condition, Write
from engine.engine import AppliedEvent, PlannedWrite
from engine.navigation import Navigation

CORE_ROOMS = {
    "H": "大厅",
    "S": "书房",
    "B": "管家房",
    "R": "发电机房",
    "M": "商人房",
    "G": "庄园大门",
}
WING_ROOMS = {
    "K": "厨房",
    "D": "餐厅",
    "Y": "后庭",
    "W": "柴房",
    "C": "东翼长廊",
    "I": "医生房",
    "A": "女仆房",
    "T": "作家房",
}
ROOMS = {**CORE_ROOMS, **WING_ROOMS}
EXTRA_EDGES = ("HD", "HC", "BK", "KD", "RY", "YW", "WG", "CI", "CA", "CT", "CM")
NAMES = {
    "detective": "侦探",
    "doctor": "医生",
    "butler": "管家",
    "writer": "作家",
    "merchant": "商人",
    "host": "庄园主人",
    "cook": "厨师",
    "pianist": "钢琴家",
    "gardener": "园丁",
    "hunter": "猎人",
    "old_lady": "老妇人",
    "nurse": "护士",
    "maid": "女仆",
}
CORE_PEOPLE = {
    **dict.fromkeys(["detective", "doctor", "writer"], "H"),
    "butler": "B",
    "merchant": "M",
    "host": "S",
}
WING_PEOPLE = {
    "cook": "K",
    "pianist": "D",
    "gardener": "Y",
    "hunter": "W",
    "old_lady": "W",
    "nurse": "I",
    "maid": "A",
}
PEOPLE = {**CORE_PEOPLE, **WING_PEOPLE}
INITIAL = {
    "opened": False,
    "until": 120,
    "lights": True,
    "spare": True,
    "cleared": False,
    "sealed": False,
    "ending": "",
    "assignment": "none",
    "sources": {},
    "ledger": "boxed",
    "verification": "none",
    "merchant_consent": False,
    "attack": "pending",
    "witnessed": False,
    "evidence": {},
    "seen": {},
    "steps": {},
    "private_steps": {},
    "deposition": {},
    "side": {},
    "fetched": False,
}
PERSON = {
    "alive": True,
    "duty": "idle",
    "target": "",
    "activity": "",
    "goal": "",
    "known": {},
    "at_start": 0,
    "due": 0,
    "origin": "",
    "destination": "",
}


def place(room: str) -> dict:
    return {"kind": "second_level_graph", "id": room}


def held_by(person: str) -> dict:
    return {"kind": "item", "id": person}


def state(name: str, value: Any, who: str = "case", op: str = "eq") -> Condition:
    return Condition(ref=who, path="state." + name, op=op, value=value)


def here(person: str, room: str) -> Condition:
    return Condition(kind="location", ref=person, at=room)


def schema(defaults):
    names = {int: "number", bool: "boolean", str: "string"}
    return {
        "state": {
            k: {"value_type": names[type(v)]} if type(v) in names else {}
            for k, v in defaults.items()
        }
    }


def initial_world(full=False) -> World:
    cells = {
        r: {"id": r, "state": {"enterable": True}}
        for r in (ROOMS if full else CORE_ROOMS)
    }
    edges = {
        "H_" + r: {"a": "H", "b": r, "form": "door"} for r in CORE_ROOMS if r != "H"
    }
    if full:
        edges.update(
            {a + "_" + b: {"a": a, "b": b, "form": "door"} for a, b in EXTRA_EDGES}
        )
    world = World(
        locations=cells,
        edges=edges,
        types={
            "case": schema(INITIAL),
            "person": schema(PERSON),
            "prop": {
                "holder": {
                    "mode": "required",
                    "allowed_item_type_ids": ["person", "prop"],
                }
            },
        },
    )
    world.items["case"] = Item("case", "case", state=copy.deepcopy(INITIAL))
    for who, room in (PEOPLE if full else CORE_PEOPLE).items():
        props = copy.deepcopy(PERSON)
        props["alive"] = who != "host"
        world.items[who] = Item(
            who, "person", name=NAMES[who], holder=place(room), state=props
        )
    for obj, room in {
        "lamp": "H",
        "hook_M": "M",
        "hook_G": "G",
        "ledger": "R",
        "box": "R",
        "desk": "S",
        "generator": "R",
        "gate": "G",
    }.items():
        world.items[obj] = Item(obj, "prop", holder=place(room))
    world.items["lamp"].properties = {"mass": 800, "lit_until": 360, "ring": "brass"}
    for room in ("M", "G"):
        world.items["hook_" + room].properties = {"capacity": 1500, "mount": "brass"}
    world.items["key"] = Item("key", "prop", holder=held_by("butler"))
    return world


def change(name, value, who="case"):
    return Write(who, "state." + name, value)


class ManorKernel(Engine):
    """Adds ranked game boundaries, causal IDs and data-only checkpoints."""

    def __init__(self, full=False):
        w = initial_world(full)
        nav = Navigation(
            w.edges, {}, {"default_edge_length": 600, "speeds": {"walk": 1}}
        )
        alarm = Rule(
            "manor.wake",
            "manor.wake",
            inputs={
                "rank": {"value_type": "number"},
                "key": {"value_type": "string"},
                "args": {},
            },
        )
        super().__init__(w, [alarm], navigation=nav)
        self.records = []

    @property
    def minute(self):
        return int(self.clock // 60)

    @property
    def facts(self):
        return self.world.items["case"].state

    def person(self, who):
        return self.world.items[who].state

    def _queue_key(self, event):
        # Actors must return before handover. Detective arrives *after* hazards.
        rank = event.inputs.get("rank", 40 if event.source == "player" else 15)
        return event.phase_time, rank, 0 if event.phase == "end" else 1, event.seq

    def schedule(self, minute: int, rank: int, key: str, **args):
        self.submit(
            "manor.wake",
            {"rank": rank, "key": key, "args": args},
            at=minute * 60,
            source="agenda",
        )

    def _take(self, rule, checked, source, ident):
        # Submit through the standard registry and validation path. Execute the
        # current sub-batch before unrelated future queue entries at this tick.
        self.add_rule(rule)
        ev = self.submit(rule.id, checked=checked, event_id=ident, source=source)
        self._queue.remove(ev)
        return ev, self._start_event(ev)

    def journal(self, ev, result, kind, actor, parents, details):
        if not result or result["status"] != "applied":
            raise ValueError("行动校验未通过：" + (result or {}).get("reason", kind))
        self.records.append(
            dict(
                id=ev.event_id,
                at=self.minute,
                actor=actor,
                kind=kind,
                parents=list(dict.fromkeys(p for p in parents if p)),
                details=details,
                operation_sequence=self.history[-1]["operation_sequence"],
                logic_id=ev.rule_id,
                changes=result["changes"],
                start=ev.submitted_at // 60,
            )
        )
        return ev.event_id

    def emit(
        self, kind, actor="world", *, writes=(), requires=(), parents=(), details=None
    ):
        """One shared pre-state. Reject inconsistent writes instead of last-wins."""
        ident = f"ev-{self._seq + 1}"
        causes = list(dict.fromkeys(p for p in parents if p))
        checked = [Condition(kind="event", event=p, source=p) for p in causes]
        rule = Rule(
            "manor." + kind, kind, requires=list(requires), effects=list(writes)
        )
        ev, result = self._take(rule, checked, actor, ident)
        return self.journal(ev, result, kind, actor, causes, details or {})

    def evaluate_review(self, guard, plan, origin):
        """Read the shared pre-batch state. No generated code runs on the host."""
        room = self.world.cell_of("detective")
        observed = {
            "lights": self.facts["lights"],
            "prior": bool(plan["claim_refs"]),
            "verified": "mark:verify_claim" in self.facts["steps"].get(origin, ()),
            "witness": any(who != "detective" and self.world.cell_of(who) == room
                           and self.person(who)["alive"] for who in plan["reserve"]),
        }
        actual = {key: observed[key] for key in guard["when"]}
        return {"when": guard["when"], "then": guard["then"], "actual": actual,
                "applied": actual == guard["when"]}

    def walk(self, movers, parents=()):
        """One native durational transaction for all co-departing actors."""
        if not movers:
            return
        for who, dest in movers.items():
            if (
                who not in PEOPLE
                or who not in self.world.items
                or dest not in self.world.locations
            ):
                raise ValueError("移动对象或地点不存在")
            start = self.world.cell_of(who)
            p = self.person(who)
            if (
                not start
                or start == dest
                or not any(
                    {start, dest} == {e["a"], e["b"]} for e in self.world.edges.values()
                )
                or not p["alive"]
                or p["activity"]
                or not self.navigation.shortest(self.world, "walk", start, dest)
            ):
                raise ValueError("移动批次包含不可到达或尚被占用的人物")
        writes, guards, starts = [], [], []
        for who, destination in movers.items():
            origin = self.world.cell_of(who)
            guards += [here(who, origin), state("alive", True, who)]
            writes.append(Write(who, "holder", place(destination)))
            starts.append(
                self.emit(
                    "depart",
                    who,
                    parents=parents,
                    details={
                        "origin": origin,
                        "destination": destination,
                        "end": self.minute + 10,
                        "batch": list(movers),
                    },
                    writes=[
                        change("activity", "move", who),
                        change("origin", origin, who),
                        change("destination", destination, who),
                        change("at_start", self.minute, who),
                        change("due", self.minute + 10, who),
                    ],
                )
            )
        rule = Rule(
            "manor.walk",
            "move",
            requires=guards,
            effects=writes,
            duration=600,
            stage="progress",
        )
        event, result = self._take(
            rule,
            [Condition(kind="event", event=p) for p in starts],
            "player" if "detective" in movers else "npc",
            f"ev-{self._seq + 1}",
        )
        if result is not None or event.phase != "end":
            raise ValueError("无法安排这段行程")
        return event.event_id

    def advance(self, target, dispatch, stopped=lambda: False):
        """Step until the specified minute, or stop on the first terminal commit."""
        count = 0
        until = target * 60
        while (
            self._queue
            and self._queue[0].phase_time <= until
            and not self.facts["ending"]
        ):
            count += 1
            if count > 1024:
                raise RuntimeError("过多同刻过程，已停止本次提交")
            ev = self._queue.pop(0)
            self.clock = self.world.now = ev.phase_time
            if ev.rule_id == "manor.wake":
                dispatch(ev.inputs["key"], **ev.inputs["args"])
            else:
                if ev.phase != "end" or ev.rule_id != "manor.walk":
                    raise RuntimeError("未知队列项")
                result = self._end_event(ev)
                destinations = {m["target_id"]: m["to_cell"] for m in ev.movements}
                self.journal(
                    ev,
                    result,
                    "move_batch",
                    ev.source,
                    [c.event for c in ev.checked],
                    {"destinations": destinations},
                )
                for who, dest in destinations.items():
                    self.emit(
                        "arrival",
                        who,
                        parents=[ev.event_id],
                        details={"room": dest},
                        writes=[change("activity", "", who), change("due", 0, who)],
                    )
                dispatch("arrived", destinations=destinations)
            if stopped():
                return
        if not self.facts["ending"]:
            self.clock = self.world.now = until

    def checkpoint(self):
        pending = []
        for ev in self._queue:
            # Tuple-keyed transient write cache is never needed after start.
            raw = asdict(ev)
            raw.pop("planned")
            pending.append(raw)
        return dict(
            clock=self.clock,
            seq=self._seq,
            sequence=self.log.sequence,
            items={k: v.to_dict() for k, v in self.world.items.items()},
            transit=self.world.transit,
            pending=pending,
        )

    @classmethod
    def restore_checkpoint(cls, data, records, full=False):
        k = cls(full=full)
        k.clock = k.world.now = data["clock"]
        k._seq = data["seq"]
        k.log.sequence = data["sequence"]
        if set(data["items"]) != set(k.world.items):
            raise ValueError("案件实体版本不匹配")
        for name, raw in data["items"].items():
            k.world.items[name] = Item(**raw)
        k.world.transit = data["transit"]
        k.records = records
        k.applied = [
            AppliedEvent(r["id"], r["logic_id"], {}, r["start"] * 60, r["at"] * 60)
            for r in records
        ]
        for raw in data["pending"]:
            ev = Event(
                **{
                    **raw,
                    "plan": [PlannedWrite(**w) for w in raw["plan"]],
                    "checked": [Condition.from_dict(c) for c in raw["checked"]],
                }
            )
            k._enqueue(ev)
        return k
