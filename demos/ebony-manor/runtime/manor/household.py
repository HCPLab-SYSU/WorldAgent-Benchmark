"""Case actors, appointment guards and derivations. No route or ending witness replay."""

from __future__ import annotations

from .kernel import change, here, state, held_by, Write


class Household:
    def _init_house(self):
        for at, rank, kind in [
            (90, 10, "warning"),
            (120, 10, "exhaust"),
            (150, 20, "handover"),
            (160, 20, "approach"),
            (180, 30, "bell"),
            (300, 10, "thaw"),
            (310, 20, "leave"),
            (330, 30, "exit"),
            (360, 10, "midnight"),
        ]:
            self.k.schedule(at, rank, kind)

    def block_doctor(self, start, end):
        """Explicit counterfactual input for local checks, never exposed as a game action."""
        if self.revision or not 0 < start < end <= 360:
            raise ValueError("干预时段无效")
        self.interventions.append([start, end])
        self.k.schedule(start, 11, "occupy", end=end)
        self.k.schedule(end, 11, "unblock")

    def _dispatch(self, task, **args):
        # All keys are defined locally. The provider cannot submit a callback.
        if task == "batch":
            self._batch(**args)
        elif task == "gallery":
            self._gallery(args["moves"])
        elif task == "arrived":
            self._arrived(args["destinations"])
        elif task == "simple":
            self._finish_player(self._current["cause"])
        elif task == "exhaust":
            if self.k.facts["until"] <= self.minute and self.k.facts["lights"]:
                self.k.emit(
                    "power_loss",
                    writes=[change("lights", False)],
                    parents=[self._fact("refuel") or self._fact("open")],
                )
                self._mark("N21")
                self._notes.append("引擎声停了，室内的灯同时熄灭。")
        elif task == "warning":
            if self.k.facts["until"] - self.minute == 30:
                self.k.emit("power_warning")
                self._notes.append("灯丝不稳。油表只剩半小时余量。")
        elif task == "handover":
            self._handover()
        elif task == "approach":
            if self._free("writer", "H"):
                self.k.walk({"writer": "M"}, [self._fact("open")])
        elif task == "bell":
            self._bell()
        elif task == "thaw":
            self.k.emit("thaw", writes=[change("cleared", True)])
            self._notes.append("风雪消停，通往镇上的路已畅通。")
        elif task == "leave":
            if self._free("writer", "H") and self.k.facts["cleared"]:
                self.k.walk({"writer": "G"}, [self._fact("thaw")])
        elif task == "exit":
            if self._free("writer", "G") and self.k.facts["cleared"]:
                if self.k.facts["sealed"]:
                    self.k.emit(
                        "exit_blocked",
                        "writer",
                        parents=[self._fact("gate")],
                        requires=[state("sealed", True), here("writer", "G")],
                    )
                else:
                    escaped = self.k.emit(
                        "escape",
                        "writer",
                        parents=[self._fact("arrival", "writer"), self._fact("thaw")],
                        requires=[state("sealed", False), here("writer", "G")],
                        writes=[change("duty", "gone", "writer")],
                    )
                    self._mark("N16")
                    self._terminal("F4", escaped)
        elif task == "midnight":
            self._mark("N17")
            self._terminal("F5", self.k.emit("deadline"))
        elif task == "signature":
            self._witness(args["parent"])
        elif task == "occupy":
            if self._free("doctor", "H"):
                self._reserve(
                    "emergency", ["doctor"], args["end"], [], room="H", actor="doctor"
                )
        elif task == "unblock":
            self._release(["doctor"], "emergency")
        else:
            raise ValueError("未注册的世界过程")

    def _seek_help(self, source):
        k = self.k
        # This character knows the doctor's usual station, not actual availability.
        if (
            k.facts["assignment"] != "ledger"
            or not self._free("butler", "B")
            or not k.person("butler")["known"].get("concern")
            or k.person("butler")["known"].get("asked_for_help")
        ):
            return
        if self.minute + 25 > 150:
            k.emit(
                "opportunity_lost",
                "butler",
                parents=[source],
                details={"reason": "round_trip"},
            )
            return
        intent = k.emit(
            "consider_help",
            "butler",
            parents=[source],
            writes=[self._know("butler", "asked_for_help", source)],
        )
        ctx = {"concern": self._fact("concern"), "duty": self._fact("assignment")}
        choice, link = self._decide(
            "butler",
            ["seek_doctor", "stay"],
            "seek_doctor",
            sources=ctx,
            partner="doctor",
            goal="保全原账，同时尽力帮助商人",
            known=[
                "亲眼看见商人的副联，九点不想独处。",
                "我有取账委托，医生通常在大厅，交班前必须回来。",
            ],
            deadline=150,
        )
        if choice == "seek_doctor":
            k.walk({"butler": "H"}, [link, intent])

    def _finish_npc(self, choice, cause):
        k = self.k
        if choice in {"seek_nurse", "seek_physician"}:
            return self._at_listener(
                "maid" if choice == "seek_nurse" else "nurse", cause
            )
        if choice == "tell_nurse":
            return self._tell_nurse(cause)
        if choice == "tell_doctor":
            return self._tell_doctor(cause)
        if choice == "seek_doctor":
            if not (self._free("butler", "H") and self.minute + 15 <= 150):
                return
            room_ok = self._free("doctor", "H")
            opts = ["relay", "return"] if room_ok else ["return"]
            decision, link = self._decide(
                "butler",
                opts,
                opts[0],
                sources={
                    "concern": self._fact("concern"),
                    "arrival": self._fact("arrival", "butler"),
                },
                partner="doctor",
                goal="若医生有空，转达商人的请求，按时返回交班",
                known=[
                    "医生在大厅且空闲。" if room_ok else "现在无法私下交谈。",
                    "转述耗时五分钟，回房十分钟。",
                ],
                deadline=150,
            )
            if decision == "return":
                k.emit(
                    "relay_missed",
                    "butler",
                    parents=[cause, link],
                    details={"reason": "busy" if not room_ok else "choice"},
                )
                k.walk({"butler": "B"}, [link])
            else:
                self._reserve(
                    "relay",
                    ["butler", "doctor"],
                    self.minute + 5,
                    [cause, link],
                    room="H",
                    actor="butler",
                )
        elif choice == "relay":
            if not all(
                k.person(x)["activity"] == "relay" for x in ("butler", "doctor")
            ):
                return
            record = k.emit(
                "relay",
                "butler",
                parents=[self._fact("concern"), cause],
                requires=[
                    here("doctor", "H"),
                    here("butler", "H"),
                    state("activity", "relay", "doctor"),
                ],
                writes=[self._know("doctor", "report", cause)],
                details={"recipient": "doctor", "topic": "concern"},
            )
            self._release(["butler", "doctor"], "relay", record)
            outcome, link = self._decide(
                "doctor",
                ["visit", "stay"],
                "visit",
                sources={"report": record},
                partner="merchant",
                goal="在不违背值班职责时核实商人的处境",
                known=["管家告知，商人怕九点独处。商人通常在自己的房间。"],
                deadline=180,
            )
            moves = {"butler": "B"}
            if outcome == "visit":
                moves["doctor"] = "M"
            k.walk(moves, [record, link])
        elif choice == "visit":
            if (
                self._free("merchant", "M")
                and self._free("doctor", "M")
                and self.minute + 5 < 180
            ):
                offer = k.emit(
                    "offer",
                    "doctor",
                    parents=[
                        cause,
                        self._fact("arrival", "doctor"),
                        self._fact("relay"),
                    ],
                    requires=[here("doctor", "M"), here("merchant", "M")],
                    details={"recipient": "merchant", "topic": "escort"},
                    writes=[self._know("merchant", "offer", cause)],
                )
                response, link = self._decide(
                    "merchant",
                    ["accept", "decline"],
                    "accept",
                    sources={"offer": offer},
                    partner="doctor",
                    goal="权衡自身安全与隐私，决定是否请医生陪同",
                    known=[
                        "我在付款副联上写过不愿独处。",
                        "医生专程来问是否需要陪伴。",
                    ],
                    deadline=180,
                )
                self._reserve(
                    "consult",
                    ["merchant", "doctor"],
                    self.minute + 5,
                    [link, offer],
                    room="M",
                    actor="merchant",
                )
            elif self._free("doctor", "M"):
                k.emit("consult_missed", "doctor", parents=[cause])
                k.walk({"doctor": "H"}, [cause])
        elif choice in {"accept", "decline"}:
            if not all(
                k.person(x)["activity"] == "consult" for x in ("merchant", "doctor")
            ):
                return
            self._release(["merchant", "doctor"], "consult", cause)
            yes = choice == "accept" and self._free("doctor", "M") and self.minute < 180
            kind = "escort" if yes else "decline"
            event = k.emit(
                kind,
                "merchant",
                parents=[cause, self._fact("offer"), self._fact("relay")],
                requires=[here("merchant", "M"), here("doctor", "M")],
                writes=[
                    self._know("doctor", kind, cause),
                    self._know("merchant", kind, cause),
                ],
                details={"recipient": "doctor", "accepted": yes},
            )
            if yes:
                self._reserve(
                    "guard", ["doctor"], 180, [event], room="M", actor="doctor"
                )
            else:
                k.walk({"doctor": "H"}, [event])

    def _arrived(self, destinations):
        k = self.k
        for who, room in destinations.items():
            if who == "detective":
                self._current["closed"] = True
                if room == "H" and self.minute >= 180:
                    self._mark("N13")
            if who == "butler" and self.minute >= 150 and self.minute < 180:
                job = k.facts["assignment"]
                if room == "H" and job in ("ledger", "guard"):
                    k.walk(
                        {"butler": "R" if job == "ledger" else "M"},
                        [self._fact("arrival", "butler"), self._fact("handover")],
                    )
                elif (room, job) in {("R", "ledger"), ("M", "guard")}:
                    self._reserve(
                        job,
                        ["butler"],
                        180,
                        [self._fact("arrival", "butler")],
                        room=room,
                        actor="butler",
                    )
            if who == "writer" and room == "M" and self.minute < 180:
                self._reserve(
                    "threshold",
                    ["writer"],
                    180,
                    [self._fact("arrival", "writer")],
                    room="M",
                    actor="writer",
                )

    def _handover(self):
        k = self.k
        if not self._current["closed"] and "butler" in self._current["roles"]:
            self._cancel_player("handover")
        job = k.facts["assignment"]
        cause = k.emit(
            "handover",
            "butler",
            parents=[self._fact("assignment") or self._fact("open")],
            writes=[change("duty", job, "butler")],
            details={"assignment": job},
        )
        if job == "none":
            self._mark("N07")
        elif self._free("butler", "B"):
            self._mark("N05" if job == "guard" else "N06")
        if self._free("butler", "B"):
            k.walk({"butler": "H"}, [cause])
        self._notes.append("二十点半，交班的钟响了。")

    def _bell(self):
        k = self.k
        at = k.world.cell_of
        if (
            self.room == "M"
            and self._current["action"] not in {"wait"}
            and not self._current["closed"]
        ):
            self._cancel_player("danger")
        actors = ("butler", "doctor")
        guard = next(
            (
                who
                for who in actors
                if at(who) == "M"
                and k.person(who)["activity"] == "guard"
                and k.person(who)["alive"]
            ),
            None,
        )
        attack = (
            at("writer") == "M"
            and k.person("writer")["activity"] == "threshold"
            and at("merchant") == "M"
        )
        active = self.room == "M"
        light = k.facts["lights"] or self.lamp == "M"
        support = guard or ("detective" if active and light else "none")
        victim = bool(attack and not guard and not active)
        fallen = bool(attack and not guard and active and not light)
        saved = (
            at("butler") == "R"
            and k.person("butler")["activity"] == "ledger"
            and k.world.contains("key", "butler")
            and k.facts["ledger"] == "boxed"
        )
        status = (
            "absent"
            if not attack
            else "murder"
            if victim
            else "fatal"
            if fallen
            else "prevented"
        )
        # Both changes are derived from exactly the same pre-state and one Rule.
        writes = [
            change("ledger", "rescued" if saved else "burned"),
            change("attack", status),
            change("witnessed", active and attack),
        ]
        if victim:
            writes.append(change("alive", False, "merchant"))
        if fallen:
            writes.append(change("alive", False, "detective"))
        if saved:
            writes.append(Write("ledger", "holder", held_by("butler")))
        cause = k.emit(
            "bell",
            parents=[
                self._fact("handover"),
                self._fact("arrival", "butler"),
                self._fact("arrival", "writer"),
                self._fact("escort"),
                self._fact("lamp_hung"),
                self._fact("decline"),
                self._fact("arrival", "doctor"),
                self._fact("relay_missed"),
                self._fact("consult_missed"),
                self._fact("choice", "doctor"),
                self._fact("opportunity_lost"),
                self._fact("refuel") or self._fact("power_loss"),
                self._fact("arrival", "detective"),
            ],
            writes=writes,
            requires=[state("attack", "pending"), state("ledger", "boxed")],
            details={
                "support": support,
                "merchant_alive": not victim,
                "detective_alive": not fallen,
                "ledger_saved": saved,
                "door_lit": light,
                "status": status,
            },
        )
        self._notes.append("九声钟响。")
        if self.room == "R":
            if saved:
                self._mark("N09")
            self._notes.append(
                "管家从废纸箱里抢出了红皮账本。"
                if saved
                else "锁住的纸箱被送进了火里。"
            )
        if active and attack:
            self._mark("N24")
            self._mark("N11" if fallen else "N08" if guard else "N10")
            if not fallen:
                self._notes.append(
                    ("医生" if guard == "doctor" else "管家") + "在门口挡住来人。"
                    if guard
                    else "你借着灯光认出来人，挡在商人身前。"
                )
        if fallen:
            self._terminal("F6", cause)
            return
        returning = {}
        for who in ("writer", "butler", "doctor"):
            act = k.person(who)["activity"]
            if act in ("guard", "ledger", "threshold"):
                self._release([who], act, cause)
                returning[who] = "H"
        if returning:
            k.walk(returning, [cause])

    def _cancel_signature(self):
        if self.k.facts["verification"] == "pending":
            prior = self._fact("application")
            self._release(["doctor"], "verify_sign", prior, cancelled=True)
            self.k.emit(
                "signature_cancelled",
                "doctor",
                parents=[prior],
                writes=[change("verification", "none")],
            )
            self._notes.append("你离开大厅，医生停笔。见证未完成。")

    def _witness(self, parent):
        k = self.k
        if self._fact("application") != parent or k.facts["verification"] != "pending":
            return
        if self.room != "H" or k.world.cell_of("doctor") != "H":
            self._cancel_signature()
            return
        self._release(["doctor"], "verify_sign", parent)
        event = k.emit(
            "verified",
            "doctor",
            parents=[parent, self._fact("consent")],
            requires=[
                state("merchant_consent", True),
                here("doctor", "H"),
                here("detective", "H"),
            ],
            writes=[change("verification", "done")],
        )
        self._mark("X4")
        self._source("verified", event)
