"""Consequences carried from earlier acts, including the two-room crisis."""

from __future__ import annotations
from ..kernel import held_by, here, state, change, Write
from .verdict import OUTCOMES
from .curtain import curtain
from .reactions import recall

STRATEGY = {
    "kind": "choice",
    "title": "九点的安排",
    "prompt": "你和管家各有一处可以赶到。只有管家有箱钥匙。未向医生转达求助时，不应指望有人自行补位。主灯熄灭时独守有生命危险。先核实本章记录和供电。",
    "options": [
        "保住人。管家去守门，我在大厅接应，放弃原账。",
        "两处都去。管家开箱，我亲自在商人房独守。停电时有生命危险。",
        "让管家取账，我去机房见证。商人房的安全取决于先前的求助。",
    ],
    "hints": [],
}


class TurningPoint:
    def flag(self, n):
        return self.data.get("decisions", {}).get(str(n), {}).get("delta", 0)

    def _choose(self, task, i, cause):
        entry = {
            "flag": task["flag"],
            "delta": task["delta"][i],
            "answer": i,
            "source": cause,
            "text": task["options"][i],
        }
        decisions = {**self.data["decisions"], str(self.chapter): entry}
        self._commit("decision", [cause], decisions=decisions, details=entry)
        self.effects.append(f"第{self.chapter}章 · " + entry["text"])
        self._append(task["replies"][i])
        self._node("turn", entry["text"])

    def _echo(self, n):
        prior = {
            2: (
                "护士把签过字的原话交给我。给女儿的信上，我们只留下了半句话。",
                "给女儿的信照录了两句问答。护士写完又读了一遍，每个字都读得很慢。",
            ),
            3: (
                "管家在誊好的口供下面端正地签了字。他终于不用再护着那只托盘了。",
                "我替管家留下几分体面。他答应亲自告诉巡官，托盘离过他的手。",
            ),
            4: (
                "发电机的闷响透过地毯。三号罐的封纸已经撕毁。",
                "三号油罐连同封纸留在了机房。应急灯不太亮，辨认刻字得凑近些。",
            ),
            5: (
                "女仆不必在众人面前指认一件袖子。有人却要为转述这句话担责。",
                "被问及袖口的人都听到了那件事。现在，要分清谁亲眼见过，谁只是听人说过。",
            ),
            7: (
                "今晚的账已经分成两叠。一叠是钱，另一叠是人。",
                "票上的数字都誊到卷里了，有几个姓名仍用代号代替。",
            ),
            8: (
                "天一亮，署名和追偿的消息就会传出去。今晚不能再冤枉一个人。",
                "我把那份代号簿压在最里面。要是没有证据，名单上的人一个也不该被推出去。",
            ),
        }
        if n in prior:
            self._append(
                [
                    (
                        "detective",
                        prior[n][int(self.flag(n - 1) <= 0)],
                        "soft",
                        "think",
                        "close",
                    )
                ]
            )
        if n == 6:
            self._append(
                [
                    (
                        "detective",
                        "我还记得九点钟声里的那几秒钟。" + self.effects[-1],
                        "sad",
                        "think",
                        "close",
                    )
                ]
            )

    def _after_conclusion(self, n, proof):
        if n == 3:
            power = self.flag(3) > 0
            self._current["echo"] = [
                dict(
                    actor="机房",
                    label="启封送油，主灯续亮"
                    if power
                    else "整罐留证，余油只够用到八点",
                )
            ]
            self._commit(
                "generator_choice",
                [proof, self.data["decisions"]["3"]["source"]],
                writes=[
                    change("until", 360 if power else 120),
                    change("spare", not power),
                ],
            )
        if n == 4:
            self._sleeve_circulation(proof)
        if n == 5:
            self._append(
                [
                    (
                        "narrator",
                        "指针正往九点走。去机房的人看不到商人房的门。今夜还剩谁能替你看那扇门？",
                        "urgent",
                        "none",
                        "wide",
                    )
                ]
            )
        if n == 8:
            sealed = self.flag(8) > 0
            self._current["echo"] = [
                dict(
                    actor="园丁",
                    label="落闩候询，旅客可能误车"
                    if sealed
                    else "准许放行，夜车仍可出庄",
                )
            ]
            self._route(
                {
                    "detective": "H",
                    "writer": "H",
                    "doctor": "H",
                    "butler": "H",
                    "pianist": "H",
                },
                [proof],
            )
            self._commit(
                "storm_ended",
                [proof],
                moment=300,
                writes=[change("cleared", True), change("sealed", sealed)],
            )
            self._append(
                [
                    (
                        "narrator",
                        "风声断了。你取出校过的怀表，长针指向十二，短针指向十一。大厅的钟仍旧走在前面。",
                        "neutral",
                        "none",
                        "wide",
                    ),
                    (
                        "detective",
                        "副联和样纸先放在桌上。今晚我们把每一件东西都叫来作过证，现在轮到我了。",
                        "guarded",
                        "turn",
                        "over",
                    ),
                    (
                        "doctor",
                        "先说你要指认谁，再说手和杯子之间缺的那几分钟。",
                        "neutral",
                        "nod",
                        "two",
                    ),
                    (
                        "detective",
                        "我会把亲见、转述和推断分开。谁也不必替另一双眼睛宣誓。",
                        "neutral",
                        "read",
                        "close",
                    ),
                ]
            )
            self.effects.append(
                "大门已锁，午夜前还有复核时间。"
                if sealed
                else "大门仍能通车，必须赶在离庄前完成指认。"
            )

    def _finish_npc(self, choice, cause):
        self._npc_receipt = cause

    def _decision(
        self, actor, choices, source, what, known, partner, dest=None, contact=None
    ):
        start = self.minute
        self._npc_receipt = None
        choice, decision = self._decide(
            actor,
            choices,
            choices[0],
            sources=source,
            goal=what,
            known=known,
            partner=partner,
            deadline=start + 30,
        )
        plan = self._plans[-1]
        actors = [actor, partner]
        if plan["source"] == "fallback" or self._current["source"] == "local":
            self._current["source"] = plan["source"]
        if choice in {"withdraw", "return"} or (dest and choice == choices[0]):
            target = plan["target"]
            if choice == choices[0] and dest != target:
                raise ValueError("人物所选路线与事件规则不一致")
            self._route({actor: target}, [decision])
            if self.minute != start + plan["duration"]:
                raise ValueError("行程未在预定时间到达")
        elif contact and choice in contact:
            self._reserve(
                "consult" if actor == "merchant" else choice,
                actors,
                start + plan["duration"],
                [decision],
                room=self.k.world.cell_of(actor),
                actor=actor,
            )
        self.k.advance(start + plan["duration"], self._dispatch)
        receipt = self._npc_receipt
        if not receipt:
            raise ValueError("角色决策未封存")
        if contact and choice in contact:
            receipt = self._release(
                actors, "consult" if actor == "merchant" else choice, receipt
            )
        elif choice in {"withdraw", "return"} or (dest and choice == choices[0]):
            receipt = self.k.emit(
                "met_destination",
                actor,
                parents=[receipt, self._fact("arrival", actor)],
                requires=[here(actor, plan["target"])],
            )
        return choice, receipt

    def _sleeve_circulation(self, proof):
        """Only the anonymous drawing can circulate. No actor receives an
        unobserved step and the player learns the result at the later visit."""
        k = self.k
        authority = self.data["decisions"]["4"]["source"]
        parent = authority
        if self.flag(4) <= 0:
            self._route({"maid": "A", "nurse": "I", "doctor": "H"}, [proof, authority])
            posted = k.emit(
                "sleeve_notice",
                "maid",
                parents=[authority, proof],
                requires=[here("maid", "A")],
                writes=[self._know("maid", "anonymous_inquiry", authority)],
            )
            step, parent = self._decision(
                "maid",
                ["seek_nurse", "stay"],
                {"sleeve": posted},
                "决定要不要请护士帮忙分开原先的记录和看图后的回忆",
                ["无名袖图已张贴。我答应不谈目击位置。护士通常在医生房。"],
                "nurse",
                "I",
            )
            if step == "seek_nurse":
                step, parent = self._decision(
                    "maid",
                    ["tell_nurse", "withdraw"],
                    {"sleeve": posted, "arrival": parent},
                    "只传公示的征询，不交原图，不说谁作证",
                    ["我在医生房见到护士。她能请经手过衣服的人先写下记忆。"],
                    "nurse",
                    contact={"tell_nurse"},
                )
                if step == "tell_nurse":
                    received = k.emit(
                        "sleeve_request",
                        "maid",
                        parents=[posted, parent],
                        requires=[here("maid", "I"), here("nurse", "I")],
                        writes=[self._know("nurse", "request", parent)],
                    )
                    step, parent = self._decision(
                        "nurse",
                        ["seek_physician", "stay"],
                        {"maid_note": received},
                        "保管归还记录，考虑请借过衣裳的人在看公示前另写一份",
                        ["有人托我收看图前的衣物描述。医生今天借过衣服，通常在大厅。"],
                        "doctor",
                        "H",
                    )
                    if step == "seek_physician":
                        step, parent = self._decision(
                            "nurse",
                            ["tell_doctor", "withdraw"],
                            {"maid_note": received, "arrival": parent},
                            "是否当面征询独立的借衣描述",
                            ["医生在大厅。我手里有归还卡，不应先念给他听。"],
                            "doctor",
                            contact={"tell_doctor"},
                        )
                        if step == "tell_doctor":
                            told = k.emit(
                                "sleeve_forward",
                                "nurse",
                                parents=[parent, received],
                                requires=[here("nurse", "H"), here("doctor", "H")],
                                writes=[self._know("doctor", "blind_request", parent)],
                            )
                            parent = k.emit(
                                "independent_note",
                                "doctor",
                                parents=[told],
                                requires=[here("doctor", "H")],
                                writes=[self._know("doctor", "note", told)],
                                details={"without_drawing": True},
                            )
        k.emit("sleeve_result", "world", parents=[proof, authority, parent])

    def _scene_opening(self, scene):
        memory = recall(self, scene)
        if memory:
            return [memory[1], *scene["before"]]
        if self.chapter != 7 or scene["id"] != "loan":
            return scene["before"]
        if self.flag(4) > 0:
            intro = [
                (
                    "narrator",
                    "桌面放了三支削好的铅笔。护士把其中两支分给你和医生，拿走一支，在远处的柜台上趴下来。",
                    "neutral",
                    "none",
                    "wide",
                ),
                (
                    "nurse",
                    "听说您把那份证词封了。那我们也别碰头。您记他说的，我默写我的，写好了一起翻。",
                    "soft",
                    "write",
                    "over",
                ),
                (
                    "detective",
                    "我把自己的也翻过去。谁要见图，等三支铅笔全撂下再说。",
                    "soft",
                    "nod",
                    "close",
                ),
            ]
        elif "note" in self.k.person("doctor")["known"]:
            intro = [
                (
                    "narrator",
                    "医生先递给你一张写在旧处方背面的字条。护士在药柜前拆开一只折了三折的纸角。两张纸的折痕刚好对上。",
                    "neutral",
                    "none",
                    "wide",
                ),
                (
                    "nurse",
                    "女仆请我保管看图前写下的东西。我赶到大厅，医生还没看过门外那张小图，归还卡也在我口袋里。",
                    "neutral",
                    "offer",
                    "two",
                ),
                (
                    "doctor",
                    "她一字不念，只叫我写衣摆到哪儿。请看，画里没有我的膝盖吧。",
                    "guarded",
                    "read",
                    "close",
                ),
                (
                    "detective",
                    "这个折角我留下。它能说明您先写了什么，不能替我认出另一只袖子。",
                    "neutral",
                    "inspect",
                    "detail",
                ),
            ]
        else:
            intro = [
                (
                    "narrator",
                    "医生给你看一张照着公示描下来的袖图。和女仆那张比，连钉孔的位置都差不多。",
                    "neutral",
                    "none",
                    "wide",
                ),
                (
                    "nurse",
                    "这张没有收条。没人能证明他是先记起这件衣服，还是先看了门上的画。",
                    "guarded",
                    "refuse",
                    "over",
                ),
                (
                    "detective",
                    "那就把它单放。还有下午当时写下来的东西吗？",
                    "neutral",
                    "turn",
                    "close",
                ),
            ]
        return [*intro, *scene["before"]]

    def _midnight_plan(self, answer, proof):
        k = self.k
        self._node("nine", STRATEGY["options"][answer])
        self._route(
            {
                "butler": "B",
                "merchant": "M",
                "doctor": "H",
                "writer": "H",
                "detective": "B",
            },
            [proof],
        )
        duty = "guard" if answer == 0 else "ledger"
        assigned = self._commit(
            "assignment", [proof], writes=[change("assignment", duty)], moment=166
        )
        guard = None
        message = "你选择让管家保护商人。"
        if self.flag(5) > 0 and duty == "ledger":
            # The instruction can be heard without the speaker commanding a reply.
            heard = k.emit(
                "concern",
                "butler",
                parents=[assigned, self.data["decisions"]["5"]["source"]],
                requires=[here("butler", "B")],
                writes=[self._know("butler", "concern", proof)],
            )
            message = "管家没有带回确定的回信。"
            duty_sources = {"duty": assigned, "concern": heard}
            observations = ["我有钥匙。便笺只写着九点、商人房、请来陪坐。"]
            checked = k.person("butler")["known"].get("review:c5:tag")
            if checked:
                duty_sources["corroboration"] = checked["origin"]
                observations.append("我亲自核过签牌与帘口的视线，无法同时看见两边。")
            step, link = self._decision(
                "butler",
                ["seek_doctor", "stay"],
                duty_sources,
                "在开箱前替商人求助",
                observations,
                "doctor",
                "H",
            )
            if step == "seek_doctor":
                choice, link = self._decision(
                    "butler",
                    ["relay", "return"],
                    {"concern": heard, "arrival": link},
                    "当面转述求助",
                    "我看见医生在大厅。".splitlines(),
                    "doctor",
                    contact={"relay"},
                )
                if choice == "relay":
                    relay = k.emit(
                        "relay",
                        "butler",
                        parents=[link],
                        requires=[here("doctor", "H"), here("butler", "H")],
                        writes=[self._know("doctor", "report", link)],
                    )
                    visit, link = self._decision(
                        "doctor",
                        ["visit", "stay"],
                        {"report": relay},
                        "确认是否需要陪伴",
                        ["管家转告，九点请到商人房陪坐。"],
                        "merchant",
                        "M",
                    )
                    message = "医生听完了求助，但没有前往商人房。"
                    if visit == "visit":
                        offer = k.emit(
                            "offer",
                            "doctor",
                            parents=[link],
                            requires=[here("doctor", "M"), here("merchant", "M")],
                        )
                        reply, link = self._decision(
                            "merchant",
                            ["accept", "decline"],
                            {"offer": offer},
                            "保护自己的身份与安全",
                            ["担心独处，医生提出陪同。"],
                            "doctor",
                            contact={"accept", "decline"},
                        )
                        if reply == "accept":
                            guard = k.emit(
                                "escort",
                                "merchant",
                                parents=[offer, link],
                                requires=[here("doctor", "M"), here("merchant", "M")],
                                writes=[
                                    change("duty", "guard", "doctor"),
                                    change("merchant_consent", True),
                                ],
                            )
                            message = "医生应了管家的请求，亲自陪商人等到九点。"
                        else:
                            message = "商人谢绝了陪同，医生已返回大厅。"
                            refusal = k.emit(
                                "decline",
                                "merchant",
                                parents=[offer, link],
                                requires=[here("doctor", "M"), here("merchant", "M")],
                            )
                            self._route({"doctor": "H"}, [refusal])
        elif duty == "ledger":
            message = "求助没有传给医生。"
        destinations = {
            "detective": ("H", "M", "R")[answer],
            "butler": "M" if duty == "guard" else "R",
            "writer": "M",
        }
        self._route(destinations, [assigned])
        protected = (
            guard is not None
            and k.facts["merchant_consent"]
            and k.world.cell_of("doctor") == "M"
            and k.person("doctor")["duty"] == "guard"
        )
        protected = protected or (
            k.world.cell_of("butler") == "M" and k.facts["assignment"] == "guard"
        )
        present = self.room == "M"
        failed = not protected and present and not k.facts["lights"]
        alive = bool(protected or present)
        saved = k.world.cell_of("butler") == "R" and k.world.contains("key", "butler")
        writes = [
            change("alive", alive, "merchant"),
            change("alive", not failed, "detective"),
            change("ledger", "rescued" if saved else "burned"),
            change("attack", "prevented" if alive else "murder"),
        ]
        if saved:
            writes.append(Write("ledger", "holder", held_by("butler")))
        bell = self._commit(
            "bell",
            [
                assigned,
                guard,
                self._fact("arrival", "butler"),
                self._fact("arrival", "writer"),
                self._fact("arrival", "detective"),
                self._fact("generator_choice"),
                self._fact("choice", "merchant"),
                self._fact("decline"),
                self._fact("choice", "butler"),
                self._fact("choice", "doctor"),
                self._fact("power_loss"),
            ],
            guards=[
                here("writer", "M"),
                here("merchant", "M"),
                state("assignment", duty),
            ],
            writes=writes,
            moment=180,
            original=saved,
            phase="interval",
            pending="",
            details={
                "merchant_alive": alive,
                "ledger_saved": saved,
                "detective_alive": not failed,
            },
        )
        if failed:
            self._current["echo"] = [
                dict(actor="管家", label="带钥匙赶到机房，救出原账"),
                dict(actor="侦探", label="在断电的走廊独守，未能脱险"),
            ]
            return self._finish_story("F6", bell)
        # A visit after the strike lets the doctor testify to the result.
        # It cannot retroactively protect someone left alone at the bell.
        trip = self._route({"doctor": "M"}, [bell])
        check = k.emit(
            "after_bell_exam",
            "doctor",
            parents=[bell, *trip],
            requires=[
                here("doctor", "M"),
                here("merchant", "M"),
                state("alive", alive, "merchant"),
            ],
            writes=[
                self._know("doctor", "exam_after_bell", bell),
                change("duty", "idle", "doctor"),
            ],
        )
        self._route(
            {"detective": "H", "doctor": "H", "butler": "H", "writer": "H"}, [check]
        )
        self._append(
            [
                (
                    "narrator",
                    "最后一下钟声在玻璃上打了个颤。你在大厅等到第一双鞋从走廊那头出现。",
                    "urgent",
                    "none",
                    "wide",
                ),
                (
                    "butler",
                    "箱子开了。我把红账抱了出来。您听见那声铁响了吗？我抽走了那本账，炉子还在吞别的纸。"
                    if saved
                    else "我赶去守门了。只听见炉子那边砰的一声。等我下楼，连纸边也没剩下。",
                    "guarded",
                    "hold",
                    "close",
                ),
                (
                    "doctor",
                    "他还活着。我看过了。他说门外有脚步，停了一会儿，听见人声就走了。"
                    if alive
                    else "你暂时别去叫他了。我去迟了一步。",
                    "relieved" if alive else "sad",
                    "turn",
                    "two",
                ),
                (
                    "detective",
                    "等一等。谁看见了门外的人？我要的是原话。"
                    if alive
                    else "把他那份副联收好。今晚他托我们做的事，还有一件来得及做。",
                    "urgent" if alive else "sad",
                    "point" if alive else "read",
                    "over",
                ),
                (
                    "narrator",
                    message
                    + " 这份回答能解释九点的行踪，不能替下午那只药杯指认任何人。",
                    "neutral",
                    "none",
                    "wide",
                ),
            ]
        )
        self.effects.append(
            ("商人平安。" if alive else "商人遇害。")
            + ("原账取回。" if saved else "原账入炉。")
            + message
        )
        self._current["echo"] = [
            dict(
                actor="管家",
                label="打开焚纸箱，原账取回" if saved else "守在商人房，原账入炉",
            ),
            dict(actor="看护", label=message),
            dict(
                actor="医生",
                label="钟响后确认商人平安" if alive else "钟响后确认商人遇害",
            ),
        ]
        self.links.append(
            dict(
                id="bell",
                time=180,
                learned=180,
                label=self.effects[-1],
                cause=[
                    s
                    for s in ("c3:reserve", "c5:key", "c5:vow", "c5:message")
                    if s in self.provenance
                ],
            )
        )

    def _finish_story(self, ending, parent):
        title, text = OUTCOMES[ending]
        if (
            ending == "F3"
            and self.k.facts["deposition"]["suspect"] == "merchant"
            and not self.k.person("merchant")["alive"]
        ):
            text = "你把罪名留给了九点死去的人。第二天，新的物证推翻了指控。替商人请律师的人坐在空椅旁，等你重写那一页。"
        outcome = {"title": title, "text": text, "id": ending}
        extra = self.supplement["closing"] if self.pack else None
        if (
            extra
            and ending in extra["on"]
            and set(extra["requires"]) <= self.provenance.keys()
        ):
            refs = self.provenance
            parent = self._commit(
                "supplement_fulfilled",
                [parent, *(refs[a] for a in extra["requires"])],
                details={"base": ending, "pack_id": self.pack["id"]},
            )
            outcome = dict(
                id="X1",
                title=extra["title"],
                text=extra["text"],
                base=ending,
                base_title=title,
            )
        self._commit(
            "terminal",
            [parent, self._fact("bell")],
            guards=[state("ending", "")],
            writes=[change("ending", outcome["id"])],
            phase="terminal",
            pending="",
            outcome=outcome,
            details={"ending": outcome["id"]},
        )
        self._node(outcome["id"], outcome["title"])
        self.beats.extend(curtain(self, ending))
        self._append(
            [
                (
                    "narrator",
                    text,
                    "sad" if ending in {"F2", "F3", "F4", "F5", "F6"} else "soft",
                    "none",
                    "wide",
                )
            ]
        )
        if outcome.get("base"):
            self._append(extra["beats"])
            self._append([("narrator", outcome["text"], "soft", "none", "wide")])
        self.beats[-1]["exterior"] = "departure"
