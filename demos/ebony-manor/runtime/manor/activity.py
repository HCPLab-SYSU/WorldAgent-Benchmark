"""Load a validated, one-use event DAG into the real engine's ranked queue."""

from __future__ import annotations

from itertools import groupby
from time import monotonic

from .event_rules import RuleSource, validate_npc, validate_player
from .kernel import change, here, state, PEOPLE


class Activities:
    def _fact(self, kind, who=None):
        return next(
            (
                e["id"]
                for e in reversed(self.k.records)
                if e["kind"] == kind and (not who or e["actor"] == who)
            ),
            None,
        )

    def _know(self, who, key, source):
        known = self.k.person(who)["known"]
        return change("known", {**known, key: source}, who)

    def _player_plan(self, action, duration, params):
        f = self.k.facts
        ctx = dict(
            room=self.room,
            time=self.minute,
            lights=f["lights"],
            assignment=f["assignment"],
            evidence=list(f["evidence"]),
            sources=f["sources"].copy(),
            cited=params.get("evidence", []),
            prior_quote="B0" in f["evidence"],
        )
        raw = self._provider.player(action, duration, ctx)
        return validate_player(raw, action, duration, ctx)

    def _decide(
        self, actor, choices, default, *, sources, partner, goal, known, deadline
    ):
        # Compile a private request containing this actor's observations only.
        room = self.k.world.cell_of(actor)
        ctx = dict(
            time=self.minute,
            room=room,
            actor=actor,
            partner=partner,
            goal=goal,
            known=known,
            deadline=deadline,
            available=self._free(actor, room),
            sources=sources,
        )
        if getattr(self, "campaign", False):
            # Time and deadline bound this rule on the kernel's operation
            # clock. The separate case calendar never advances on free travel.
            ctx.update(chapter=self.chapter, case_minute=self.moment)
        provider = self._provider
        remaining = self._remaining
        if not getattr(provider, "replay", False) and (
            self._calls >= 4 or remaining <= 0
        ):
            provider = RuleSource()
            provider.requested = bool(getattr(self._provider, "requested", False))
        start = monotonic()
        raw = provider.npc(actor, choices, ctx, default, timeout=max(0.01, remaining))
        self._remaining -= monotonic() - start
        self._calls += 1
        plan = validate_npc(raw, actor, choices, ctx)
        key = self.k.emit(
            "choice",
            actor,
            parents=list(sources.values()),
            details={
                "choice": plan["choice"],
                "source": plan["source"],
                "goal": goal,
                "digest": plan["digest"],
                "deadline": deadline,
            },
            writes=[change("goal", goal, actor)],
            requires=[here(actor, room), state("alive", True, actor)],
        )
        self._install(plan, key, actor)
        return plan["choice"], key

    def _install(self, plan, cause, actor="detective"):
        self._plans.append(plan)
        key = cause
        self.active[key] = {
            "plan": plan,
            "actor": actor,
            "commits": {},
            "started": self.minute,
            "cause": cause,
        }
        for offset, group in groupby(plan["steps"], key=lambda step: step["at"]):
            # Same-tick siblings are one transaction and share the same prestate.
            members = list(group)
            if offset:
                self.k.schedule(
                    self.minute + offset,
                    40 if actor == "detective" else 16,
                    "batch",
                    keyref=key,
                    members=members,
                )
            else:
                self._batch(key, members)

    def _batch(self, keyref, members):
        active = self.active.get(keyref)
        if active is None:
            return  # closing or interrupting an activity invalidates its suffix
        plan, actor, commits = active["plan"], active["actor"], active["commits"]
        parents = [active["cause"]]
        for step in members:
            parents.extend(commits[dep] for dep in step["after"])
            parents.extend(plan["claim_refs"][s] for s in step["checked"])
        code = plan["action"]
        resolve = any(step["op"] == "resolve" for step in members)
        field = "steps" if actor == "detective" else "private_steps"
        entries = self.k.facts[field]
        done = list(entries.get(keyref, []))
        expected_steps = [
            s for s in plan["steps"] if s["at"] == self.minute - active["started"]
        ]
        if members != expected_steps or any(s["id"] in commits for s in members):
            raise ValueError("事件批次与已冻结的排程不一致")
        executed = members
        decision = None
        if "guard" in plan and any(s["op"] == plan["guard"]["then"] for s in members):
            decision = self.k.evaluate_review(plan["guard"], plan, keyref)
            if not decision["applied"]:
                executed = [s for s in members if s["op"] != decision["then"]]
            self._current["review"] = decision
        effects = [effect for step in executed for effect in step["effects"]]
        # Only the approved typed marks may be installed. An operation's phase
        # and its predecessors are never inferred from the translated label.
        for step in members:
            expected = "mark:" + step["op"]
            if step["op"] == "resolve":
                expected = (
                    "resolve:"
                    + code
                    + (":" + plan["choice"] if "choice" in plan else "")
                )
            if step["effects"] != [expected]:
                raise ValueError("非法事件效果")
        # Bound transient progress to live activities. Completed traces and
        # intermediate observations remain in the immutable audit history.
        progress = dict(entries)
        if resolve:
            progress.pop(keyref, None)
        else:
            progress[keyref] = done + effects
        writes = [change(field, progress)]
        guards = [state("ending", "")]
        if actor == "detective":
            if self._current["cause"] != keyref:
                raise ValueError("操作已过期")
            bound_action = self._current["action"]
            guards += [
                state("activity", bound_action, actor),
                state("alive", True, actor),
            ]
            for who in plan["reserve"]:
                if who in PEOPLE and who != actor:
                    guards += [
                        here(who, self.room),
                        state("activity", bound_action, who),
                        state("alive", True, who),
                    ]
            writes.extend(
                self._intermediate_facts(code, executed, plan["claim_refs"], keyref)
            )
        elif (
            plan["choice"]
            in {"relay", "accept", "decline", "tell_nurse", "tell_doctor"}
            and self.minute > active["started"]
        ):
            for who in plan["reserve"]:
                guards += [
                    here(who, self.k.world.cell_of(actor)),
                    state("alive", True, who),
                    state(
                        "activity",
                        "consult"
                        if plan["choice"] in {"accept", "decline"}
                        else plan["choice"],
                        who,
                    ),
                ]
        record = self.k.emit(
            "event_batch",
            actor,
            parents=parents,
            requires=guards,
            writes=writes,
            details={
                "action": code,
                "batch": members[0]["batch"],
                "ops": [step["op"] for step in executed],
                **({"review": decision} if decision else {}),
                "steps": [step["id"] for step in members],
                "source": plan["source"],
                "digest": plan["digest"],
            },
        )
        for step in members:
            commits[step["id"]] = record
            if actor == "detective" and step in executed:
                absolute = self.minute + 18 * 60
                self._current["steps"].append(
                    f"{absolute // 60:02d}:{absolute % 60:02d}　{step['label']}"
                )
        if resolve:
            del self.active[keyref]
            if actor == "detective":
                self._finish_player(record)
            else:
                self._finish_npc(plan["choice"], record)

    def _intermediate_facts(self, code, steps, refs, origin):
        """Only witnesses of already executed presentation steps can remember them.

        The target may have seen the paper even if the interview is cut short.
        Seeing the paper is not a complete deposition. Simultaneous citations
        are merged from one prestate, never by order of fields in model JSON.
        """
        by_witness = {}
        for step in steps:
            op = step["op"]
            bindings = {
                "present_exhibit": ("butler", "shown_page", "E1"),
                "cite_statement": ("butler", "quoted_original", "B0"),
                "present_copy": ("butler", "shown_copy", "E3"),
                "present_sleeve": ("maid", "shown_sleeve", "PA"),
                "check_original": ("merchant", "saw_original", "E5"),
                "present_consent": ("doctor", "saw_consent", "consent"),
            }
            if op in bindings:
                role, fact, token = bindings[op]
                if token not in refs or self.k.person(role)["activity"] != code:
                    raise ValueError("物证与现场出示的来源不匹配")
                known = by_witness.setdefault(role, dict(self.k.person(role)["known"]))
                known[fact] = {
                    "evidence": refs[token],
                    "time": self.minute,
                    "activity": origin,
                }
            if op in ("read_imprint", "trace_ink", "match_margin", "ask_laundry"):
                # Optional cross-checks are real intermediate observations.
                # They never change the proof threshold or manufacture evidence.
                if self.k.facts["lights"]:
                    seen = by_witness.setdefault(
                        "detective", dict(self.k.person("detective")["known"])
                    )
                    seen[op] = {"time": self.minute, "activity": origin}
        return [change("known", known, person) for person, known in by_witness.items()]

    def _free(self, who, room):
        person = self.k.person(who)
        return (
            room is not None
            and person["alive"]
            and not person["activity"]
            and self.k.world.cell_of(who) == room
        )

    def _reserve(self, code, roles, end, parents, *, room, actor):
        writes, guards = [], []
        for role in roles:
            if not self._free(role, room):
                raise ValueError("交互对象已离开或正忙")
            guards.extend(
                [
                    here(role, room),
                    state("alive", True, role),
                    state("activity", "", role),
                ]
            )
            target = ",".join(r for r in roles if r != role)
            writes.extend(
                [
                    change("activity", code, role),
                    change("target", target, role),
                    change("origin", room, role),
                    change("destination", room, role),
                    change("at_start", self.minute, role),
                    change("due", end, role),
                ]
            )
        return self.k.emit(
            "reserve",
            actor,
            parents=parents,
            requires=guards,
            writes=writes,
            details={"action": code, "roles": roles, "room": room, "until": end},
        )

    def _release(self, roles, code, cause=None, *, cancelled=False):
        writes = []
        for role in roles:
            if self.k.person(role)["activity"] == code:
                writes.extend(
                    [
                        change("activity", "", role),
                        change("target", "", role),
                        change("due", 0, role),
                    ]
                )
        if writes:
            return self.k.emit(
                "cancelled" if cancelled else "release",
                roles[0],
                parents=[cause],
                writes=writes,
                details={"action": code, "roles": roles},
            )

    def _cancel_player(self, reason):
        cur = self._current
        if cur["closed"]:
            return
        cause = cur["cause"]
        past = self.active.pop(cause, None)
        if past and past["commits"]:
            cause = list(past["commits"].values())[-1]
        if past:
            remaining = dict(self.k.facts["steps"])
            remaining.pop(cur["cause"], None)
            cause = self.k.emit(
                "interrupt",
                "detective",
                parents=[cause],
                writes=[change("steps", remaining)],
                details={"reason": reason},
            )
        if cur["action"].startswith("move:"):
            self.k.emit(
                "interrupted_transit",
                "detective",
                parents=[self._fact("depart", "detective")],
                details={"reason": reason, "destination": cur["action"][-1]},
            )
        else:
            self._release(cur["roles"], cur["action"], cause, cancelled=True)
        cur.update(closed=True, success=False, reason=reason)
        self.stop_at_boundary = True
