"""A second, independent relay. Both relays reserve the same physician."""

from .kernel import state, here


class EastWing:
    # A decision never includes another person's reply or hidden whereabouts.
    def _east_request(self, cause):
        k = self.k
        message = k.emit(
            "sleeve",
            "maid",
            parents=[cause, k.facts["sources"]["PA"]],
            requires=[here("maid", "A"), here("detective", "A")],
            writes=[self._know("maid", "sleeve", cause)],
        )
        self._link("sleeve", "你请女仆辨认紫色袖口，她想起了换杯人的手。")
        decision, ref = self._decide(
            "maid",
            ["seek_nurse", "stay"],
            "seek_nurse",
            sources={"sleeve": message},
            partner="nurse",
            goal="为袖口上的药渍找可信的见证人",
            known=[
                "我看到了有人换杯，也辨认出紫色袖口。",
                "护士通常在医生房，我还没有见到她。",
            ],
            deadline=360,
        )
        if decision == "seek_nurse":
            self._through_gallery({"maid": "I"}, [ref])

    def _through_gallery(self, moves, parents):
        # Movement is not a teleport; a save at the corridor stores both the
        # actual current leg and the unfinished continuation in the agenda.
        self.k.walk(dict.fromkeys(moves, "C"), parents)
        self.k.schedule(self.minute + 10, 18, "gallery", moves=moves)

    def _gallery(self, moves):
        if any(not self._free(actor, "C") for actor in moves):
            raise ValueError("长廊中的移动记录不完整")
        self.k.walk(moves, [self._fact("arrival", actor) for actor in moves])

    def _at_listener(self, actor, cause):
        if actor == "maid":
            receiver, room, home, source, action = (
                "nurse",
                "I",
                "A",
                "sleeve",
                "tell_nurse",
            )
            goal = "把我见到的袖口与药渍告诉护士"
        else:
            receiver, room, home, source, action = (
                "doctor",
                "H",
                "I",
                "maid_note",
                "tell_doctor",
            )
            goal = "把女仆的见闻转达给医生，明确来源"
        if not self._free(actor, room):
            return
        ok = self._free(receiver, room)
        choices = [action, "withdraw"] if ok else ["withdraw"]
        selected, reason = self._decide(
            actor,
            choices,
            choices[0],
            sources={
                "arrival": self._fact("arrival", actor),
                source: self._fact(source),
            },
            partner=receiver,
            goal=goal,
            known=["现在可以当面交谈。" if ok else "没能等到空闲的听者。"],
            deadline=360,
        )
        if selected == "withdraw":
            self.k.emit(
                "relay_blocked",
                actor,
                parents=[cause, reason],
                details={
                    "recipient": receiver,
                    "reason": "no_window" if not ok else "choice",
                },
            )
            self._through_gallery({actor: home}, [reason])
            return
        self._reserve(
            action,
            [actor, receiver],
            self.minute + 5,
            [cause, reason],
            room=room,
            actor=actor,
        )

    def _tell_nurse(self, cause):
        k = self.k
        note = k.emit(
            "maid_note",
            "maid",
            parents=[cause, self._fact("sleeve")],
            requires=[
                here("maid", "I"),
                here("nurse", "I"),
                state("activity", "tell_nurse", "nurse"),
            ],
            writes=[self._know("nurse", "maid_note", cause)],
            details={"recipient": "nurse", "topic": "sleeve"},
        )
        self._release(["maid", "nurse"], "tell_nurse", note)
        selected, key = self._decide(
            "nurse",
            ["seek_physician", "stay"],
            "seek_physician",
            sources={"maid_note": note},
            partner="doctor",
            goal="判断是否当面向医生转述，同时兼顾值班",
            known=["女仆辨认出袖口，亲口说曾目击有人换杯。", "医生平常在大厅。"],
            deadline=360,
        )
        travel = {"maid": "A"}
        if selected == "seek_physician":
            travel["nurse"] = "H"
        self._through_gallery(travel, [note, key])

    def _tell_doctor(self, cause):
        k = self.k
        note = k.emit(
            "nurse_note",
            "nurse",
            parents=[cause, self._fact("maid_note")],
            requires=[
                here("doctor", "H"),
                here("nurse", "H"),
                state("activity", "tell_doctor", "doctor"),
            ],
            writes=[self._know("doctor", "nurse_note", cause)],
            details={"recipient": "doctor", "topic": "sleeve"},
        )
        self._release(["nurse", "doctor"], "tell_doctor", note)
        self._through_gallery({"nurse": "I"}, [note])

    def _east_statement(self, c, parent):
        if "nurse_note" not in self.k.person("doctor")["known"]:
            return
        c["nurse_report"] = True
        record = self.k.emit(
            "indirect_testimony",
            "doctor",
            parents=[parent, self._fact("nurse_note")],
            details={"original": "maid", "channel": ["nurse", "doctor"]},
            writes=[self._know("detective", "nurse_report", parent)],
        )
        self._obtain("TX", record)
        self._link("maid_note", "女仆亲自去医生房找护士，讲起换杯人。", ["sleeve"])
        self._link("nurse_note", "护士在大厅把女仆的说法转达给医生。", ["maid_note"])
        self._link("indirect_testimony", "医生向你复述了这份间接证言。", ["nurse_note"])
