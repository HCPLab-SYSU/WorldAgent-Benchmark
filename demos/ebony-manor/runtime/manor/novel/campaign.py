"""Long edition. Player tasks, hearings, evidence and the 9pm intervention.

The kernel clock orders all individual operations. The public case clock is a
separate staged calendar: travel/re-reading never consumes a witness window.
All progression flags, roles, and changes of custody are real kernel writes.
"""

from __future__ import annotations

from collections import deque
from copy import deepcopy, copy

from ..game import Game
from ..community import digest
from ..case import VERSION, Action
from ..kernel import PEOPLE, ROOMS, NAMES, ManorKernel, change, here
from ..event_rules import RuleSource, validate_player
from . import library as lib
from . import verdict
from .reactions import SCENE_KEYS, recall
from .turning import TurningPoint, STRATEGY

CONTROL = {
    "solve": ("提交推理", "核对当前桌面上的选择。"),
    "board": ("章末推断", "本章仍有可选调查时，可先完成它们。推断正确后本章将封存。"),
    "advance": ("进入下一章", "带上案卷，继续调查。"),
    "strategy": ("九点的安排", "商人约见和焚纸同时临近，你要派谁去哪？"),
    "summation": ("最后陈述", "请在正式指认前核实证据。指错人会立即结案。"),
}


def _walkpath(world, who, room):
    start = world.cell_of(who)
    queue = deque([(start, [])])
    seen = {start}
    while queue:
        loc, path = queue.popleft()
        if loc == room:
            return path
        for edge in world.edges.values():
            a, b = edge["a"], edge["b"]
            if loc not in (a, b):
                continue
            dest = b if a == loc else a
            if dest not in seen:
                seen.add(dest)
                queue.append((dest, path + [dest]))
    raise ValueError("目前没有到目的地的通路")


class Chronicle(TurningPoint, Game):
    campaign = True
    full = True
    community = False
    pack = None

    @property
    def data(self):
        return self.k.facts["side"]

    @property
    def chapter(self):
        return self.data["chapter"]

    @property
    def ch(self):
        data = lib.chapter(self.chapter)
        if self.pack is None:
            return data
        # A previous chapter is immutable here. Missing an optional lead in
        # that chapter cannot make a later chapter impossible to finish.
        filed = {e["id"] for e in self.evidence}
        extra = [
            s
            for s in self.supplement["scenes"][self.chapter]
            if set(s["prior"]) <= filed
        ]
        return {**data, "scenes": [*data["scenes"], *extra]}

    def _bind_supplement(self, raw):
        if raw is not None:
            from .supplement import compile_pack

            self.supplement = compile_pack(raw)
            self.pack = deepcopy(raw)

    @property
    def cid(self):
        return f"c{self.chapter}:"

    @property
    def scenes(self):
        return {s["id"]: s for s in self.ch["scenes"]}

    @property
    def moment(self):
        return self.data["moment"]

    @property
    def provenance(self):
        # Chapter-local IDs may recur. Only records actually committed on this
        # branch can be cited in another chapter or a formal accusation.
        return {
            e["details"]["key"]: e["id"]
            for e in self.k.records
            if e["kind"] == "material"
        }

    @property
    def phase(self):
        return self.data["phase"]

    @property
    def task(self):
        current = self.data["pending"]
        if current == "@board":
            return lib.board(self.ch)
        if current == "@strategy":
            return STRATEGY
        if current:
            return self.scenes[current]["task"]
        return None

    def _commit(self, kind, parents=(), *, details=None, guards=(), writes=(), **delta):
        payload = list(writes)
        if delta:
            payload.append(change("side", {**self.data, **delta}))
        return self.k.emit(
            kind,
            "detective",
            parents=parents,
            requires=guards,
            writes=payload,
            details={
                **(details or {}),
                "chapter": delta.get("chapter", self.data.get("chapter", 1)),
                "case_minute": delta.get("moment", self.data.get("moment", 0)),
            },
        )

    @classmethod
    def begin(cls, pack=None):
        g = cls()
        g._bind_supplement(pack)
        g.k = ManorKernel(full=True)
        g.active = {}
        g.inputs = []
        g.interventions = []
        g.history = []
        g.links = []
        g.evidence = []
        g.nodes = []
        g.recap = []
        g.effects = []
        g.last = {}
        g._init_step("open")
        g._commit(
            "open",
            writes=[change("opened", True)],
            chapter=1,
            moment=0,
            done={},
            pending="",
            phase="investigate",
            attempts=0,
            decisions={},
            conclusions={},
            original=False,
            clock_warning=False,
            verdict_tries=0,
        )
        g._enter(1)
        g._log("风雪抵庄")
        return g

    def _init_step(self, action):
        self._current = {
            "action": action,
            "source": "local",
            "steps": [],
            "closed": False,
            "echo": [],
        }
        self.beats = []
        self.notice = ""
        self._notes = []
        self._plans = []
        self.stop_at_boundary = False
        self._remaining = 2.0
        self._calls = 0

    def _append(self, seq, target=""):
        self.beats.extend(lib.lines(seq, target))

    def _scene_lines(self, scene, part):
        seq = self._scene_opening(scene) if part == "before" else scene[part]
        beats = lib.lines(seq, scene["target"])
        # Cue numbers address the original lines, independent of a preceding
        # witness recollection. A mere mention of music must never strike a key.
        offset = len(seq) - len(scene[part])
        cues = {
            (1, "line", "before"): {0: "signal"},
            (4, "score", "before"): {8: "chord"},
            (4, "pause", "before"): {6: "black"},
            (4, "pause", "after_lines"): {4: "hover"},
            (8, "cloth", "before"): {0: "score"},
            (8, "music", "before"): {6: "hover"},
            (8, "music", "after_lines"): {3: "single"},
        }
        for index, cue in cues.get((self.chapter, scene["id"], part), {}).items():
            beats[offset + index]["piano"] = cue
        return beats

    def _node(self, key, title):
        self.nodes.append(
            {
                "id": self.cid + key,
                "revision": self.revision,
                "time": self.moment,
                "chapter": self.chapter,
                "label": title,
            }
        )

    def _route(self, moves, causes=()):
        """Move several people through the real map. Never set positions directly."""
        paths = {
            who: _walkpath(self.k.world, who, room)
            for who, room in moves.items()
            if self.k.person(who)["alive"]
        }
        parents = list(causes)
        for offset in range(max(map(len, paths.values()), default=0)):
            group = {w: p[offset] for w, p in paths.items() if len(p) > offset}
            self.k.walk(group, parents)
            self.k.advance(self.minute + 10, self._dispatch)
            parents = [self._fact("arrival", w) for w in group]
        return parents

    def _dispatch(self, task, **args):
        if task == "batch":
            self._batch(**args)
        elif task != "arrived":
            raise ValueError("长篇出现无法识别的时序事件")

    def _enter(self, n):
        if n > 1:
            self._commit(
                "new_chapter",
                [self._fact("conclusion")],
                chapter=n,
                phase="investigate",
                pending="",
                done={},
                attempts=0,
                moment=lib.STARTS[n - 1],
            )
        if self.k.facts["lights"] and self.k.facts["until"] <= self.moment:
            self._commit(
                "power_loss",
                [self._fact("generator_choice"), self._fact("new_chapter")],
                writes=[change("lights", False)],
            )
            self._current["echo"].append(
                dict(actor="机房", label="余油耗尽，走廊改用地脚灯")
            )
        # Establish the locations for each chapter and re-route only where a
        # later interview needs a different grouping.
        places = dict(PEOPLE)
        for scene in reversed(lib.chapter(n)["scenes"]):
            for who in lib.characters(scene):
                places[who] = scene["room"]
        places["detective"] = lib.ENTRIES[n - 1]
        self._route(places)
        self._node("opening", self.ch["title"])
        self._append(self.ch["opening"])
        if n == 1:
            for beat, angle in zip(self.beats, (True, "approach")):
                beat["exterior"] = angle
            self.beats[6]["piano"] = "double"
        self._echo(n)

    def _visible(self):
        done = self.data["done"]
        return [s for s in self.ch["scenes"] if set(s["after"]) <= done.keys()]

    def _complete(self):
        return all(
            s["optional"] or s["id"] in self.data["done"] for s in self.ch["scenes"]
        )

    def _menu(self):
        if self.phase == "terminal":
            return {}

        def control(code):
            title, detail = CONTROL[code]
            return Action(title, 0, "", detail)

        if self.phase != "investigate":
            code = {
                "interval": "advance",
                "task": "solve",
                "strategy": "strategy",
                "final": "summation",
            }[self.phase]
            return {code: control(code)}
        actions = {}
        for s in self._visible():
            if s["room"] == self.room and s["id"] not in self.data["done"]:
                actions["visit:" + s["id"]] = Action(
                    s["name"], 1, s["target"], s["hint"]
                )
        if self._complete():
            actions["board"] = control("board")
        for e in self.k.world.edges.values():
            if self.room in (e["a"], e["b"]):
                dst = e["a"] if self.room == e["b"] else e["b"]
                actions["move:" + dst] = Action(
                    "前往" + ROOMS[dst], 0, dst, "章内移动不消耗调查时间。"
                )
        return actions

    def _run_rule(self, kind, title, roles=(), parents=()):
        # Causal references are private tokens, never a future chapter or answer.
        role_ids = sorted(set(roles))
        kernel = self.k
        why = [p for p in dict.fromkeys(parents) if p]
        self._route(dict.fromkeys(role_ids, self.room), why)
        action = ":".join(["folio", kind, *role_ids])
        context = {
            "time": self.moment,
            "room": self.room,
            "chapter": self.chapter,
            "topic": title,
            "lights": kernel.facts["lights"],
            "sources": {"prior" + str(i): p for i, p in enumerate(why[:12])},
        }
        plan = validate_player(
            self._provider.player(action, 5, context), action, 5, context
        )
        roles = ["detective", *role_ids]
        cur = self._current
        start = self.minute
        cur["source"] = plan["source"]
        cur["roles"] = roles
        cur["cause"] = self._reserve(
            cur["action"], roles, start + 5, why, room=self.room, actor="detective"
        )
        self._install(plan, cur["cause"])
        kernel.advance(start + 5, self._dispatch)
        if "resolved" not in cur:
            raise ValueError("场次未得到有效回执")
        cur["steps"] = [x.partition("　")[-1] for x in cur["steps"]]
        return cur["resolved"]

    def _finish_player(self, cause):
        cur = self._current
        cur["resolved"] = self._release(cur["roles"], cur["action"], cause)
        cur["closed"] = True

    def _intermediate_facts(self, code, steps, refs, origin):
        """The optional comparison may precede, coincide with or follow a
        witness's response. Use only already committed steps and this batch."""
        if not code.startswith("folio:"):
            return super()._intermediate_facts(code, steps, refs, origin)
        ops = {s["op"] for s in steps}
        action = self._current["action"]
        if "compare_scope" not in ops or not action.startswith("visit:"):
            return []
        already = self.k.facts["steps"].get(origin, [])
        order = (
            "simultaneous"
            if "verify_claim" in ops
            else "after"
            if "mark:verify_claim" in already
            else "before"
        )
        key = self.cid + action.partition(":")[2]
        roles = self._current["roles"]
        note = {"scene": key, "order": order, "activity": origin}
        return [self._know(actor, "last_scope", note) for actor in roles]

    def _visit(self, scene):
        task = scene.get("task")
        roles = lib.characters(scene)
        if task and task["kind"] == "artifact":
            kind = "exhibit"
        elif task and task["kind"] == "cross":
            kind = "confront"
        elif roles:
            kind = "interview"
        else:
            kind = "examine"
        parents = [self.data["done"][item] for item in scene["after"]]
        reply = recall(self, scene)
        if reply:
            parents.append(reply[0])
            self._current["echo"].append(reply[2])
        if scene.get("prior"):
            past = self.provenance
            parents.extend(past[item] for item in scene["prior"])
        if self.chapter == 7 and scene["id"] == "loan":
            parents.extend(
                [self._fact("sleeve_result"), self._fact("independent_note")]
            )
            if self.flag(4) > 0:
                self._current["echo"] = [
                    dict(actor="女仆", label="原话封存，袖图未公示"),
                    dict(actor="护士", label="请医生与自己分开落笔"),
                ]
            elif "note" in self.k.person("doctor")["known"]:
                self._current["echo"] = [
                    dict(actor="女仆", label="公开小图后，请人先留笔录"),
                    dict(actor="护士", label="当面转告，不让医生先读归还卡"),
                    dict(actor="医生", label="在看图前单独写下衣摆的长度"),
                ]
            else:
                self._current["echo"] = [
                    dict(actor="医生", label="已看过公示的袖图"),
                    dict(actor="护士", label="没有先前收条，无法排除公示影响"),
                ]
        # Imported prose and task content are never sent to the provider.
        title = "查验补充材料" if "prior" in scene else scene["name"]
        rule = self._run_rule(kind, title, roles, parents)
        key = self.cid + scene["id"]
        speaker = SCENE_KEYS.get(key)
        if speaker and speaker in roles:
            attested = self.k.person(speaker)["known"].get("last_scope")
            if (
                attested
                and attested["activity"] == self._current["cause"]
                and attested["scene"] == key
            ):
                # File the memory only after a completed on-site interaction.
                rule = self.k.emit(
                    "scope_attested",
                    speaker,
                    parents=[rule],
                    requires=[here(speaker, self.room)],
                    writes=[
                        self._know(
                            speaker,
                            "review:" + key,
                            {"order": attested["order"], "origin": rule},
                        )
                    ],
                )
        visit = self._commit(
            "inspection",
            [rule],
            details={"scene": scene["id"]},
            guards=[here("detective", scene["room"])],
            moment=self.moment + 1,
            attempts=0,
            phase="task" if task else "investigate",
            pending=scene["id"] if task else "",
        )
        self.beats.extend(self._scene_lines(scene, "before"))
        if not task:
            self._grant(scene, visit)

    def _grant(self, scene, origin):
        name = scene["id"]
        clue = scene["clue"]
        proof = self.cid + name
        if name in self.data["done"]:
            raise ValueError("该证据已经取得")
        rec = self._commit(
            "material",
            [origin],
            details={"key": proof},
            guards=[here("detective", scene["room"])],
        )
        self._commit(
            "filed",
            [rec],
            done={**self.data["done"], name: rec},
            pending="",
            attempts=0,
            phase="investigate",
        )
        self.evidence.append(
            dict(
                id=proof,
                title=clue["name"],
                text=clue["text"],
                source=clue["source"],
                chapter=self.chapter,
                time=self.moment,
            )
        )
        self.beats.extend(self._scene_lines(scene, "after_lines"))
        self._node(name, clue["name"])
        self.links.append(
            dict(
                id=proof,
                label=clue["name"],
                cause=[
                    *(self.cid + a for a in scene["after"]),
                    *scene.get("prior", []),
                ],
                time=self.moment,
                learned=self.moment,
            )
        )

    def _solve(self, answer):
        task = self.task
        pending = self.data["pending"]
        previous = self._fact(
            "inspection" if not pending.startswith("@") else "open_question"
        )
        if task["kind"] == "board":
            if (
                not isinstance(answer, dict)
                or type(answer.get("proof")) is not list
                or any(
                    type(x) is not str or x not in self.data["done"]
                    for x in answer["proof"]
                )
            ):
                raise ValueError("请引用本章已归档的材料")
        correct = lib.evaluate(task, answer)
        if not correct:
            self._commit("revise", [previous], attempts=self.data["attempts"] + 1)
            self.notice = lib.advice(task, answer)
            return
        parents = [previous]
        if task["kind"] == "board":
            parents.extend(self.data["done"][eid] for eid in answer["proof"])
            self._current["chosen"] = task["options"][answer["option"]]
            self._current["proof"] = [self.cid + eid for eid in answer["proof"]]
        elif task["kind"] == "cross":
            parents.append(self.data["done"][answer[1]])
            self._current["proof"] = [self.cid + answer[1]]
        elif task["kind"] == "choice":
            self._current["chosen"] = task["options"][answer]
            parents.append(
                self._run_rule(
                    "arrange" if pending == "@strategy" else "choice",
                    task["options"][answer],
                    parents=parents,
                )
            )
        fact = self._commit(
            "deduction",
            parents,
            details={"task": pending, "kind": task["kind"], "answer": answer},
        )
        if task["kind"] == "board":
            self._conclude(fact, task)
            return
        if pending == "@strategy":
            self._midnight_plan(answer, fact)
            return
        scene = self.scenes[pending]
        if task["kind"] == "choice":
            self._choose(task, answer, fact)
        else:
            self._append([("detective", task["why"], "neutral", "think", "close")])
        self._grant(scene, fact)

    def _conclude(self, proof, task):
        n = self.chapter
        conclusions = {**self.data["conclusions"], str(n): proof}
        phase = "strategy" if n == 5 else "final" if n == 8 else "interval"
        self._commit(
            "conclusion",
            [proof],
            phase=phase,
            pending="",
            conclusions=conclusions,
            moment=lib.STARTS[n - 1] + len(self.ch["scenes"]) + 1,
            attempts=0,
        )
        self.recap.append(dict(chapter=n, title=self.ch["title"], text=task["why"]))
        self._node("conclusion", task["options"][task["answer"]])
        self._append([("detective", task["why"], "neutral", "write", "close")])
        self._append(self.ch["closing"])
        self._after_conclusion(n, proof)

    def _log(self, label):
        t = self.moment
        line = self.notice or (self.beats[-1]["text"] if self.beats else label)
        self.last = dict(
            title=label,
            text=line,
            source=self._current["source"],
            steps=self._current["steps"],
            success=not self.notice,
            speaker="",
        )
        observations = {
            k: self._current[k]
            for k in ("proof", "chosen", "echo")
            if self._current.get(k)
        }
        # Only the visible detective's procedure is public. An NPC's private
        # plan, failed attempts, opaque IDs and rejected instructions stay local.
        procedures = []
        for plan in self._plans:
            if not plan["action"].startswith("folio:"):
                continue
            groups = {}
            for step in plan["steps"]:
                review = self._current.get("review")
                label_text = step["label"]
                if review and step["op"] == review["then"] and not review["applied"]:
                    label_text = "条件未满足，跳过复查"
                groups.setdefault(step["at"], []).append(label_text)
            procedures.append(
                dict(
                    actor=NAMES["detective"],
                    source=plan["source"],
                    **({"review": review} if review else {}),
                    steps=[dict(at=t, labels=v) for t, v in groups.items()],
                )
            )
        if procedures:
            observations["procedures"] = procedures
        self.history.append(
            dict(
                revision=self.revision,
                time=t,
                chapter=self.chapter,
                room=self.room,
                label=label,
                action=self._current["action"],
                source=self.last["source"],
                decision=len(self._menu()) > 1
                or (self.task or {}).get("kind") == "choice",
                text=line,
                nodes=[e["id"] for e in self.nodes if e["revision"] == self.revision],
                **observations,
            )
        )

    def _perform_step(self, action, params, provider):
        options = self._menu()
        if type(action) is not str or action not in options:
            raise ValueError("未开放的调查或已结束的场次")
        if not isinstance(params, dict) or (
            action not in {"solve", "summation"} and params
        ):
            raise ValueError("无效的调查参数")
        self._provider = provider
        self._init_step(action)
        self._remaining = getattr(provider, "timeout", 2.0)
        self.inputs.append({"action": action, "params": params, "plans": self._plans})
        label = options[action].label
        if action.startswith("move:"):
            self._route({"detective": action.split(":")[1]})
        elif action.startswith("visit:"):
            self._visit(self.scenes[action.split(":")[1]])
        elif action in {"board", "strategy"}:
            tag = "@" + action
            steps = (
                [self._fact("conclusion")]
                if action == "strategy"
                else list(self.data["done"].values())
            )
            source = self._run_rule(
                "verify" if action == "board" else "arrange", label, parents=steps
            )
            self._commit(
                "open_question", [source], phase="task", pending=tag, attempts=0
            )
        elif action == "solve":
            if set(params) != {"answer"}:
                raise ValueError("缺少调查答案")
            label = self.task["title"]
            self._solve(params["answer"])
        elif action == "advance":
            self._enter(self.chapter + 1)
            label = self.ch["title"]
        elif action == "summation":
            verdict.execute(self, params)
        self._log(label)
        del self._provider, self._plans

    def act(self, action, params, provider=None):
        # Copy only the working frontier; committed rows are immutable.
        next_game = copy(self)
        next_game.k = ManorKernel.restore_checkpoint(
            deepcopy(self.k.checkpoint()), list(self.k.records), True
        )
        for name in (
            "inputs",
            "history",
            "nodes",
            "links",
            "effects",
            "recap",
            "evidence",
        ):
            setattr(next_game, name, list(getattr(self, name)))
        next_game.active = {}
        next_game._perform_step(action, deepcopy(params), provider or RuleSource())
        if next_game.active or next_game.k._queue:
            raise ValueError("场次尚有未完成的活动")
        self.__dict__.update(next_game.__dict__)

    def dump(self):
        frozen = (
            {"pack": self.pack, "pack_digest": digest(self.pack)}
            if self.pack is not None
            else {}
        )
        return deepcopy(
            dict(
                version=VERSION,
                campaign=True,
                edition="long-2.3",
                community=False,
                full=True,
                **frozen,
                content=[lib.stamp(n) for n in range(1, self.chapter + 1)],
                world=self.k.checkpoint(),
                chapter=self.chapter,
                history=self.history,
                inputs=self.inputs,
                nodes=self.nodes,
                links=self.links,
                evidence=self.evidence,
                recap=self.recap,
                effects=self.effects,
                beats=self.beats,
                last=self.last,
                audit=self.k.records,
                notice=self.notice,
                interventions=[],
            )
        )

    @classmethod
    def resume(cls, archive):
        if (
            archive.get("version") != VERSION
            or archive.get("edition") != "long-2.3"
            or type(archive.get("chapter")) is not int
            or not 1 <= archive["chapter"] <= 8
            or archive.get("content")
            != [lib.stamp(i) for i in range(1, archive["chapter"] + 1)]
        ):
            raise ValueError("请使用与当前剧本一致的长篇版本读档")
        data = deepcopy(archive)
        g = cls()
        if "pack" in data or "pack_digest" in data:
            if not data.get("pack") or digest(data["pack"]) != data.get("pack_digest"):
                raise ValueError("长卷社区故事与存档不一致")
            g._bind_supplement(data["pack"])
        g.k = ManorKernel.restore_checkpoint(data["world"], data["audit"], True)
        g.interventions = []
        g.active = {}
        for name in (
            "history",
            "inputs",
            "nodes",
            "links",
            "evidence",
            "recap",
            "effects",
            "beats",
            "last",
            "notice",
        ):
            setattr(g, name, data[name])
        if g.chapter != data["chapter"] or len(g.history) != len(g.inputs) + 1:
            raise ValueError("章节进度不完整")
        return g

    def view(self):
        n = self.chapter
        data = self.data
        scenes = self.ch["scenes"]
        task = self.task
        intro = []
        if task and not data["pending"].startswith("@"):
            sc = self.scenes[data["pending"]]
            intro = self._scene_lines(sc, "before")
        artifacts = [
            dict(
                id=e["id"].split(":", 1)[1],
                name=e["title"],
                source=e["source"],
                text=e["text"],
            )
            for e in self.evidence
            if e["chapter"] == n
        ]
        ending = self.k.facts["ending"]
        leadkeys = ("id", "name", "room", "target", "hint", "optional")
        leads = [
            {**{k: s[k] for k in leadkeys}, "done": s["id"] in data["done"]}
            for s in self._visible()
        ]
        total = sum(not s["optional"] for s in scenes)
        done = sum(not s["optional"] and s["done"] for s in leads)
        role_ids = [
            a
            for a in PEOPLE
            if a != "detective"
            and self.k.world.cell_of(a) == self.room
            and (a == "host" or self.k.person(a)["alive"])
        ]
        projection = dict(
            title=self.ch["title"],
            teaser=self.ch["teaser"],
            objective=self.ch["objective"],
            phase=self.phase,
            leads=leads,
            done=done,
            total=total,
            optionalDone=len(artifacts) - done,
            optionalTotal=len(scenes) - total,
            artifacts=artifacts,
            recap=self.recap,
            effects=self.effects,
            task=lib.public_task(
                task, self.cid + data["pending"], artifacts, intro, data["attempts"]
            ),
            final=verdict.project(self) if self.phase == "final" else None,
            beats=self.beats,
            notice=self.notice,
        )
        counts = {"generated": 0, "offline": 0, "fallback": 0}
        for row in self.inputs:
            for rule in row["plans"]:
                counts[
                    "generated" if rule["source"] == "online" else rule["source"]
                ] += 1
        extension = (
            {
                "pack": {
                    key: self.pack[key] for key in ("id", "title", "author", "version")
                }
            }
            if self.pack is not None
            else {}
        )
        return deepcopy(
            dict(
                campaign=True,
                full=True,
                community=False,
                revision=self.revision,
                **extension,
                chronicle=projection,
                time=self.moment,
                chapter=n,
                room=self.room,
                actors=role_ids,
                busy={},
                lights=self.k.facts["lights"],
                fuel=max(0, self.k.facts["until"] - self.moment),
                lamp="hall",
                sealed=self.k.facts["sealed"],
                storm_clear=self.k.facts["cleared"],
                merchant_dead=self.room == "M"
                and not self.k.person("merchant")["alive"],
                ledger_rescued=data["original"],
                refueled=self.k.facts["until"] > 120,
                fuel_fetched=False,
                assignment=self.k.facts["assignment"],
                speaking="",
                can_transfer=False,
                epilogue_choice="",
                evidence=self.evidence,
                history=self.history,
                last=self.last,
                links=self.links,
                nodes=self.nodes,
                stats=counts,
                ending=data.get("outcome") if ending else None,
                actions=[a.offer(code) for code, a in self._menu().items()],
            )
        )
