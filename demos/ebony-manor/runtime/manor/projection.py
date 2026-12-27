"""Detective-only projection. No serialized agenda, global cast state, plan ids or hidden counts."""

from __future__ import annotations

import copy

from .case import LABELS, menu
from .kernel import PEOPLE
from .story import EVIDENCE, ENDINGS, narration


class Projection:
    def _mark(self, key, at=None):
        if not any(n["id"] == key for n in self.nodes):
            self.nodes.append(
                {
                    "id": key,
                    "label": LABELS[key],
                    "revision": self.revision,
                    "time": self.minute if at is None else at,
                }
            )

    def _hear_doctor(self, c, parent):
        k = self.k
        known = k.person("doctor")["known"]
        if "report" not in known:
            return
        result = (
            "escorted"
            if "escort" in known and self.minute >= 180
            else "declined"
            if "decline" in known
            else "heard"
        )
        c["relay"] = result
        k.emit(
            "statement",
            "doctor",
            parents=[
                parent,
                known["report"],
                self._fact("escort"),
                self._fact("decline"),
            ],
            details={"report": result},
            writes=[self._know("detective", "doctor_statement", parent)],
        )
        self._link("relay", "医生说，管家向他转达了商人的担忧。", ["concern"])
        if result == "escorted":
            self._link("escort", "商人接受了医生的陪同。", ["relay"])
            self._link("bell", "九点，医生确实守在商人门前。", ["escort"])
            self._mark("N08", 180)
        elif result == "declined":
            self._link("decline", "商人谢绝了陪同，医生独自返回。", ["relay"])

    def _link(self, key, label, causes=()):
        if any(link["id"] == key for link in self.links):
            return
        fact = next((ev for ev in reversed(self.k.records) if ev["kind"] == key), None)
        if fact:
            visible = {link["id"] for link in self.links}
            self.links.append(
                dict(
                    id=key,
                    label=label,
                    time=fact["at"],
                    learned=self.minute,
                    cause=[name for name in causes if name in visible],
                )
            )

    def _record(self, label):
        c = self._current
        f = self.k.facts
        ending = f["ending"]
        if "E3" in f["evidence"] and self._fact("concern"):
            self._link("concern", "你把商人不愿九点独处的请求转达给管家。")
        if (self.room == "M" or ending) and not self.k.person("merchant")["alive"]:
            self._mark("N12", 180)
        if self.room == "H" and self.minute >= 180:
            self._mark("N13")
        if self.room == "H" and self.k.person("butler")["activity"] == "relay":
            self._notes.append("管家凑近医生低声说着什么，你没听清。")
        context = {
            "time": self.minute,
            "room": self.room,
            "lights": f["lights"],
            "lamp": self.lamp,
            "nurse_report": c.get("nurse_report", False),
            "assignment": f["assignment"],
            "prior_quote": c.get("prior_quote", False),
            "evidence": list(f["evidence"]),
            "sealed": f["sealed"],
            "ending": ending,
            "merchant_seen_dead": self.room == "M"
            and not self.k.person("merchant")["alive"],
            "relay": c.get("relay"),
            "success": c["success"],
            "reason": c.get("reason", ""),
            "can_transfer": self.can_transfer,
            "was_transferable": c.get("was_transferable", False),
        }
        if ending == "F9":
            last = self._side_ending()
            last["speaker"] = ""
        elif c["action"] in self.cards and c["success"] and not ending:
            card = self.cards[c["action"]]
            last = {
                "title": card["label"],
                "text": card["text"],
                "speaker": card["speaker"],
            }
        else:
            last = narration(c["action"], context)
        if self._notes and not ending:
            last["text"] += "\n" + " ".join(self._notes)
        last.update(source=c["source"], steps=c["steps"], success=c["success"])
        self.last = last
        choices = [a for a in menu(self) if not a.startswith("move:") and a != "wait"]
        self.history.append(
            {
                "revision": self.revision,
                "time": self.minute,
                "room": self._visible_room(),
                "action": c["action"],
                "decision": len(choices) > 1,
                "label": label,
                "text": last["text"],
                "source": c["source"],
                "nodes": [
                    n["id"] for n in self.nodes if n["revision"] == self.revision
                ],
            }
        )

    def _visible_room(self):
        return self.room or self.k.person("detective")["origin"]

    def _side_ending(self):
        closing = self.pack["closing"]
        return {"title": closing["title"], "text": closing["text"]}

    def view(self):
        k = self.k
        f = k.facts
        room = self._visible_room()
        t = self.minute
        code = f["ending"]
        ending = (
            {"id": code, **(self._side_ending() if code == "F9" else ENDINGS[code])}
            if code
            else None
        )
        actors = [
            who
            for who in PEOPLE
            if who in k.world.items
            and who != "detective"
            and k.world.cell_of(who) == self.room
            and self.room is not None
            and k.person(who)["activity"] not in {"threshold", "move"}
            and k.person(who)["duty"] != "gone"
        ]
        busy = {}
        for who in actors:
            activity = k.person(who)["activity"]
            busy[who] = {
                "guard": "guard",
                "verify_sign": "verify",
                "relay": "talk",
                "consult": "talk",
                "tell_nurse": "talk",
                "tell_doctor": "talk",
            }.get(activity, "idle")
        counts = {"generated": 0, "fallback": 0, "offline": 0}
        # Never disclose other rooms through aggregated hidden model-call counts.
        for entry in self.history:
            src = entry["source"]
            if src != "local":
                counts["generated" if src == "online" else src] += 1
        ev = [
            {"id": eid, **EVIDENCE[eid], "time": stamp}
            for eid, stamp in sorted(
                f["evidence"].items(), key=lambda item: (item[1], item[0])
            )
        ]
        return copy.deepcopy(
            dict(
                community=self.community,
                full=self.full,
                revision=self.revision,
                time=t,
                room=room,
                pack_title=self.pack["title"] if self.pack else "",
                epilogue_choice=self.epilogue_choice,
                chapter=4
                if t >= 180
                else 3
                if t >= 150
                else 2
                if "E1" in f["evidence"]
                else 1,
                lights=f["lights"],
                fuel=max(0, f["until"] - t),
                lamp=self.lamp,
                sealed=f["sealed"],
                assignment=f["assignment"],
                actors=actors,
                busy=busy,
                speaking=self.last.get("speaker", ""),
                merchant_dead=(room == "M" and not k.person("merchant")["alive"]),
                ledger_rescued=any(n["id"] == "N09" for n in self.nodes),
                storm_clear=f["cleared"],
                refueled=bool(self._fact("refuel")),
                fuel_fetched=f["fetched"],
                can_transfer=self.can_transfer,
                evidence=ev,
                actions=[v.offer(key) for key, v in menu(self).items()],
                history=self.history,
                last=self.last,
                ending=ending,
                stats=counts,
                nodes=self.nodes,
                links=self.links,
            )
        )
