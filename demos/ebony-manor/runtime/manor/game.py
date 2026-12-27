"""One playable investigation. Input history, not a prewritten route, drives the kernel."""

from __future__ import annotations

import copy

from engine import Write
from .activity import Activities
from .case import DIRECT, TOPIC, VERSION, NEEDS_LIGHT, menu, check_params
from .east import EastWing
from .community import Community, digest
from .event_rules import RuleSource
from .household import Household
from .kernel import ManorKernel, PEOPLE, change, here, state, held_by
from .projection import Projection


class Game(Activities, Household, EastWing, Community, Projection):
    @classmethod
    def new(cls, community=False, full=False, pack=None, campaign=False):
        if campaign:
            if community:
                raise ValueError("快案内置支线请在快案模式打开。")
            from .novel.campaign import Chronicle
            return Chronicle.begin(pack=pack)
        g = cls()
        g.community = community
        g.full = full
        g._load_pack(pack)
        g.k = ManorKernel(full=full)
        g.active = {}
        g.inputs = []
        g.interventions = []
        g.history = []
        g.nodes = []
        g.links = []
        g.last = None
        g.k.emit(
            "open", writes=[change("opened", True)], requires=[state("opened", False)]
        )
        g._init_house()
        g._current = {
            "action": "open_01",
            "success": True,
            "steps": [],
            "source": "local",
        }
        g._notes = []
        g._mark("N00")
        g._record("信封与约见")
        return g

    @property
    def minute(self):
        return self.k.minute

    @property
    def room(self):
        if self.k.person("detective")["activity"] == "move":
            return None
        return self.k.world.cell_of("detective")

    @property
    def revision(self):
        return len(self.inputs)

    @property
    def lamp(self):
        return {"H": "hall", "detective": "held", "hook_M": "M", "hook_G": "G"}[
            self.k.world.holder("lamp")["id"]
        ]

    @property
    def can_transfer(self):
        f = self.k.facts
        return self.community and f["merchant_consent"] and f["verification"] == "done"

    def audit(self):
        return copy.deepcopy(self.k.records)

    def dump(self):
        # No provider credentials, arbitrary pickles, viewer assets or prompts.
        return copy.deepcopy(
            dict(
                version=VERSION,
                community=self.community,
                full=self.full,
                world=self.k.checkpoint(),
                active=self.active,
                inputs=self.inputs,
                history=self.history,
                last=self.last,
                interventions=self.interventions,
                nodes=self.nodes,
                links=self.links,
                audit=self.k.records,
                **(
                    {"pack": self.pack, "pack_digest": digest(self.pack)}
                    if self.pack
                    else {}
                ),
            )
        )

    @classmethod
    def restore(cls, data):
        if data.get("campaign"):
            from .novel.campaign import Chronicle
            return Chronicle.resume(data)
        if data.get("version") != VERSION:
            raise ValueError("请恢复此存档对应的案件版本")
        g = cls()
        local = copy.deepcopy(data)
        g.full = local.get("full", False)
        g._load_pack(local.get("pack"))
        if g.pack and digest(g.pack) != local.get("pack_digest"):
            raise ValueError("故事包校验失败")
        g.k = ManorKernel.restore_checkpoint(local["world"], local["audit"], g.full)
        for name in (
            "community",
            "active",
            "inputs",
            "history",
            "last",
            "interventions",
            "nodes",
            "links",
        ):
            setattr(g, name, local[name])
        return g

    def act(self, action, params, provider=None):
        options = menu(self)
        if not isinstance(action, str) or action not in options:
            raise ValueError("当前地点、人物状态或调查进度不允许该行动")
        check_params(self, action, params)
        # A whole request has one commit point. Failure discards all candidate
        # writes, including intermediate batches or provider replies.
        staging = self.restore(self.dump())
        staging._play(
            action, options[action], copy.deepcopy(params), provider or RuleSource()
        )
        self.__dict__.update(staging.__dict__)

    def _play(self, action, option, params, provider):
        self._remaining = getattr(provider, "timeout", 2.0)
        self._calls = 0
        self._provider = provider
        self._plans = []
        self._notes = []
        self.stop_at_boundary = False
        start = self.minute
        end = params.get("until", start + option.minutes)
        cur = self._current = dict(
            action=action,
            params=params,
            success=True,
            closed=False,
            origin=self.room,
            source="local",
            roles=[],
            steps=[],
            was_transferable=self.can_transfer,
            prior_quote="B0" in self.k.facts["evidence"],
        )
        self.inputs.append({"action": action, "params": params, "plans": self._plans})
        move = action.startswith("move:")
        rule_action = action
        if action in self.cards:
            who = self.cards[action]["speaker"]
            rule_action = "side:" + (who or "examine")
        plan = (
            None
            if move or action in DIRECT
            else self._player_plan(rule_action, option.minutes, params)
        )
        intent = self.k.emit(
            "intent",
            "detective",
            details={"action": action, "params": params, "due": end},
            requires=[
                state("ending", ""),
                here("detective", self.room),
                state("alive", True, "detective"),
                state("activity", "", "detective"),
            ],
        )
        if move:
            cur["cause"] = intent
            self._cancel_signature()
            self.k.walk({"detective": option.target}, [intent])
        else:
            cur["roles"] = (
                [who for who in plan["reserve"] if who in PEOPLE]
                if plan
                else ["detective"]
            )
            cur["cause"] = self._reserve(
                action, cur["roles"], end, [intent], room=self.room, actor="detective"
            )
            if plan is not None:
                cur["source"] = plan["source"]
                self._install(plan, cur["cause"])
            else:
                self.k.schedule(end, 40, "simple")
        self.k.advance(end, self._dispatch, lambda: self.stop_at_boundary)
        if not cur["closed"] and not self.k.facts["ending"]:
            raise RuntimeError("事件规则没有关闭行动")
        if self.minute <= start:
            raise RuntimeError("耗时行动未推进案件钟")
        self._record(option.label)
        del self._provider, self._plans

    def _source(self, key, ev):
        self.k.emit(
            "bind_source",
            "detective",
            parents=[ev],
            writes=[change("sources", {**self.k.facts["sources"], key: ev})],
        )

    def _obtain(self, code, parent):
        k = self.k
        evidence = k.facts["evidence"]
        if code in evidence or (code == "B0" and "E2" in evidence):
            return
        e = k.emit(
            "evidence",
            "detective",
            parents=[parent],
            details={"key": code},
            writes=[change("evidence", {**evidence, code: self.minute})],
        )
        self._source(code, e)
        mark = {
            "E1": "N01",
            "B0": "N02",
            "E2": "N03",
            "E3": "N22",
            "E4": "N23",
            "E5": "N14",
        }.get(code)
        if mark:
            self._mark(mark)
        for clues, title in [
            ({"PK", "TC"}, "出餐簿与厨师的说法一致，托盘已离开厨房。"),
            ({"PC", "TP"}, "长廊铃牌与乐声中断的时刻彼此印证。"),
            ({"PY", "TG", "PW", "TL"}, "雪印、柴房登记与目击证言将猎人排除。"),
            ({"PY", "TG", "PW", "TH"}, "雪地与签收记录印证了猎人的行踪。"),
        ]:
            if code in clues and clues <= self.k.facts["evidence"].keys():
                self._notes.append(title)

    def _finish_player(self, cause):
        c = self._current
        if c["closed"]:
            return
        code = c["action"]
        k = self.k
        c["closed"] = True
        released = self._release(c["roles"], code, cause)
        parent = released or cause
        if code in self.cards:
            self._side_finish(code, parent)
        elif code.startswith("inspect:"):
            if self.room in NEEDS_LIGHT and not k.facts["lights"]:
                k.emit(
                    "search_failed",
                    "detective",
                    parents=[parent, self._fact("power_loss")],
                )
                c.update(success=False, reason="dark")
                return
            parent = k.emit(
                "inspect_site",
                "detective",
                parents=[parent],
                requires=[here("detective", code[-1])],
                details={"room": self.room},
            )
        elif code == "show:sleeve":
            self._east_request(parent)
        elif code == "fetch_fuel":
            k.emit(
                "fuel_recovered",
                "detective",
                parents=[parent],
                requires=[
                    here("detective", "W"),
                    state("fetched", False),
                    state("spare", False),
                ],
                writes=[change("spare", True), change("fetched", True)],
            )
        elif code == "search":
            result = k.emit(
                "searched",
                "detective",
                parents=[parent],
                requires=[here("detective", "S")],
            )
            if not k.facts["lights"]:
                k.emit(
                    "search_failed",
                    "detective",
                    parents=[result, self._fact("power_loss")],
                    requires=[state("lights", False)],
                )
                c.update(success=False, reason="dark")
                return
            parent = k.emit(
                "read_page",
                "detective",
                parents=[result],
                requires=[state("lights", True)],
            )
        elif code == "take_portable":
            k.emit(
                "lamp_taken",
                "detective",
                parents=[parent],
                requires=[here("lamp", "H"), here("detective", "H")],
                writes=[Write("lamp", "holder", held_by("detective"))],
            )
        elif code == "hang_lamp":
            hook = "hook_" + self.room
            lamp, fixture = k.world.items["lamp"], k.world.items[hook]
            if (
                lamp.properties["mass"] > fixture.properties["capacity"]
                or lamp.properties["ring"] != fixture.properties["mount"]
            ):
                raise ValueError("灯与挂钩不匹配")
            k.emit(
                "lamp_hung",
                "detective",
                parents=[parent, self._fact("lamp_taken")],
                requires=[here(hook, self.room), state_holder("lamp", "detective")],
                writes=[Write("lamp", "holder", held_by(hook))],
            )
        elif code == "refuel":
            until = max(self.minute, k.facts["until"]) + 240
            k.emit(
                "refuel",
                "detective",
                parents=[parent],
                requires=[state("spare", True), here("detective", "R")],
                writes=[
                    change("spare", False),
                    change("until", until),
                    change("lights", True),
                ],
            )
            self._mark("N20")
            if until - 30 <= 360:
                k.schedule(until - 30, 10, "warning")
            if until <= 360:
                k.schedule(until, 10, "exhaust")
        elif code == "secure_gate":
            k.emit(
                "gate",
                "detective",
                parents=[parent],
                writes=[change("sealed", True)],
                requires=[state("sealed", False), here("detective", "G")],
            )
            self._mark("N15")
        elif code.startswith("assign:"):
            duty = code.split(":")[1]
            record = k.emit(
                "assignment",
                "butler",
                parents=[parent],
                details={"duty": duty},
                requires=[here("butler", "B"), here("detective", "B")],
                writes=[change("assignment", duty)],
            )
            self._seek_help(record)
        elif code == "show:E3":
            record = k.emit(
                "concern",
                "butler",
                parents=[parent, k.facts["sources"]["E3"]],
                requires=[here("butler", "B"), here("detective", "B")],
                writes=[self._know("butler", "concern", parent)],
                details={"topic": "concern"},
            )
            self._seek_help(record)
        elif code == "ask:doctor":
            self._hear_doctor(c, parent)
            if self.full:
                self._east_statement(c, parent)
        elif code == "verify":
            self._mark("N26")
        elif code == "collect":
            parent = k.emit(
                "transfer",
                "butler",
                parents=[parent, self._fact("bell")],
                requires=[
                    state("ledger", "rescued"),
                    state_holder("ledger", "butler"),
                    here("detective", "H"),
                    here("butler", "H"),
                ],
                writes=[
                    change("ledger", "collected"),
                    Write("ledger", "holder", held_by("detective")),
                ],
            )
            self._mark("N09")
        elif code == "compare_copy":
            record = k.emit(
                "consent",
                "merchant",
                parents=[parent],
                requires=[here("merchant", "M"), state("alive", True, "merchant")],
                writes=[change("merchant_consent", True)],
            )
            self._source("consent", record)
            self._mark("X1")
        elif code == "request_witness":
            record = k.emit(
                "application",
                "doctor",
                parents=[parent, self._fact("consent")],
                requires=[state("merchant_consent", True), here("doctor", "H")],
                writes=[change("verification", "pending")],
            )
            self._reserve(
                "verify_sign",
                ["doctor"],
                self.minute + 10,
                [record],
                room="H",
                actor="doctor",
            )
            k.schedule(self.minute + 10, 20, "signature", parent=record)
            self._mark("X2")
            self._mark("X3")
        elif code == "accuse":
            self._accuse(c["params"], parent)
        if code in TOPIC:
            self._obtain(TOPIC[code], parent)

    def _accuse(self, declaration, parent):
        self._mark("N18")
        if self.minute < 180:
            self._mark("N04")
        k = self.k
        cited = set(declaration["evidence"])
        motive = "E1" in cited or (self.full and "PT" in cited)
        handoff = "E2" in cited or (
            self.full and "PA" in cited and bool(cited & {"TM", "TX"})
        )
        timing = bool(cited & {"E3", "E4"}) or (
            self.full
            and (
                {"PI", "TN"} <= cited or ("TP" in cited and bool(cited & {"PC", "PD"}))
            )
        )
        sufficient = motive and handoff and timing
        accurate = all(
            declaration[q] == v
            for q, v in (
                ("motive", "royalties"),
                ("method", "swap"),
                ("window", "1650"),
            )
        )
        # A disposition is itself a use of the ledger, even when the murder
        # argument cites only E1, E2 and the time source.
        grounds = set(cited)
        guards = [here("detective", "H")]
        if declaration["disposition"] in {"sealed", "public"}:
            grounds.add("E5")
            guards.append(state_holder("ledger", "detective"))
        event = k.emit(
            "accusation",
            "detective",
            parents=[parent] + [k.facts["sources"][c] for c in sorted(grounds)],
            requires=guards,
            writes=[change("deposition", declaration)],
        )
        if declaration["suspect"] != "writer":
            self._terminal("F3", event)
        elif not (sufficient and accurate):
            self._current.update(success=False, reason="insufficient")
            self._mark("N19")
        else:
            self._mark("N25")
            disposition = declaration["disposition"]
            if not k.person("merchant")["alive"]:
                ending = "F2"
            elif disposition == "archive" and self.epilogue_choice:
                event = k.emit(
                    "community_closing",
                    "detective",
                    parents=[event]
                    + [k.facts["side"][s] for s in self.pack["closing"]["requires"]],
                    details={"pack": self.pack["id"]},
                )
                ending = "F9"
            elif disposition == "sealed" and self.can_transfer:
                event = k.emit(
                    "sealed_transfer",
                    "detective",
                    parents=[event, self._fact("verified")],
                    requires=[
                        state("verification", "done"),
                        state_holder("ledger", "detective"),
                    ],
                    writes=[
                        Write("ledger", "holder", held_by("doctor")),
                        change("ledger", "sealed"),
                    ],
                )
                ending = "F8"
            elif disposition == "public":
                ending = "F7"
            else:
                ending = "F1"
            self._terminal(ending, event)

    def _terminal(self, ending, cause):
        if self.k.facts["ending"]:
            raise RuntimeError("重复结案")
        if not self._current["closed"]:
            self._cancel_player("terminal")
        self.k.emit(
            "terminal",
            parents=[cause, self._fact("bell")],
            requires=[state("ending", "")],
            writes=[change("ending", ending)],
            details={"ending": ending},
        )
        self.stop_at_boundary = True


def state_holder(obj, owner):
    from engine import Condition

    return Condition(ref=obj, path="holder", value=held_by(owner))
