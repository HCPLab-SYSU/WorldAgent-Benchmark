"""The published vocabulary of *local* operations. No case outcomes live here.

Each clause describes a scheduling range and dependency lower bound. A model
can order independent checks, add allowed corroborations, or batch them together.
The library can also produce a valid graph using only in-process bindings.
"""

from __future__ import annotations

from dataclasses import dataclass, field


@dataclass(frozen=True)
class Clause:
    label: str
    start: int
    end: int
    parents: tuple[str, ...]
    sources: tuple[str, ...]
    optional: bool


@dataclass
class Recipe:
    action: str
    minutes: int
    reserve: list[str]
    requires: list[str]
    cancel: list[str]
    choice: str | None = None
    target: str | None = None
    clauses: dict[str, Clause] = field(default_factory=dict)

    def add(self, op, label, *, after=(), sources=(), at=None, optional=False):
        early = 1 if after else 0
        late = self.minutes - 1
        if at is not None:
            early = late = at
        self.clauses[op] = Clause(
            label, early, late, tuple(after), tuple(sources), optional
        )

    def close(self, label, *, sources=()):
        self.add(
            "resolve",
            label,
            at=self.minutes,
            after=[op for op, c in self.clauses.items() if not c.optional],
            sources=sources,
        )
        return self

    def effect(self, op):
        if op != "resolve":
            return f"mark:{op}"
        return f"resolve:{self.action}" + (f":{self.choice}" if self.choice else "")

    def offer(self):
        return {
            "duration": self.minutes,
            "requires": self.requires,
            "cancel_when": self.cancel,
            "reserve": self.reserve,
            **({"choice": self.choice, "target": self.target} if self.choice else {}),
            "operations": {
                op: {
                    "intent": clause.label,
                    "range": [clause.start, clause.end],
                    "must_follow": list(clause.parents),
                    "checked": list(clause.sources),
                    "effect": self.effect(op),
                    "optional": clause.optional,
                }
                for op, clause in self.clauses.items()
            },
        }


# Expansion bindings are neutral observations. Only the case adjudicator may
# decide whether an inspected object or a witness constitutes proof.
_INSPECT = {
    "K": ("查阅厨房出餐簿", "对照托盘的领取次序", "检查日期栏的改动"),
    "D": ("查看钢琴旁的乐谱", "核对乐句中断的位置", "留意谱页上的记号"),
    "Y": ("沿后庭的雪地观察", "辨认脚印的去向", "核对积雪覆盖的先后"),
    "W": ("查看柴房燃料簿", "比对领取和归还记录", "辨认签收人的笔迹"),
    "C": ("检查长廊的铃阵", "核对铃线对应的房间", "对照门牌和铃牌"),
    "I": ("查阅医生房的处方簿", "核对医嘱登记时间", "查找领用记录"),
    "A": ("检查衣物的袖口", "辨认羽笔刺绣的针脚", "观察袖口纤维与污迹"),
    "T": ("检查手稿和收据", "逐项核对收据金额", "对照纸张的压痕"),
}

_INTERVIEWS = {
    "butler": ("询问管家当时的行踪", "核对托盘的交接", "查问当时在场的人"),
    "doctor": ("询问医生的现场所见", "核对发作时间", "查问杯底检查经过"),
    "merchant": ("询问商人的付款记录", "核实副联的出处", "查问当时的通话"),
    "cook": ("询问厨师送餐的次序", "核对托盘出门时的情形", "查问谁曾经手"),
    "pianist": ("询问钢琴家当时弹奏的曲目", "核对乐声中断的时刻", "询问听见的钟声"),
    "gardener": ("询问园丁清扫的范围", "核对后庭积雪的时间", "追问雪地留下的脚印"),
    "hunter": ("询问猎人领取燃料的经过", "核对往返柴房的时间", "追问当时的路况"),
    "old_lady": ("询问老妇人当时的见闻", "核对她观察的位置", "追问她认人的依据"),
    "nurse": ("询问护士当日的值班情况", "核对医嘱和领药记录", "追问交接对象"),
    "maid": ("询问女仆收取衣物的经过", "核对衣物送洗的次序", "追问辨认衣物的依据"),
}

EXTRA_ROOMS = frozenset(_INSPECT)
WITNESSES = frozenset(_INTERVIEWS)

# Actual activity costs. Base rules still re-check availability and witnesses.
_COST = {
    "search": 20,
    **{f"ask:{who}": 15 for who in _INTERVIEWS},
    **{f"inspect:{room}": 10 for room in _INSPECT},
    "show:sleeve": 15,
    "show:E1": 15,
    "show:E3": 15,
    "assign:ledger": 10,
    "assign:guard": 10,
    "hang_lamp": 10,
    "secure_gate": 20,
    "collect": 10,
    "verify": 15,
    "accuse": 10,
    "compare_copy": 15,
    "request_witness": 5,
}
EVIDENCE = (
    "B0",
    "E1",
    "E2",
    "E3",
    "E4",
    "E5",
    *("P" + room for room in _INSPECT),
    "TC",
    "TP",
    "TG",
    "TH",
    "TL",
    "TN",
    "TM",
    "TX",
)


def player_recipe(action: str, minutes: int, view: dict) -> Recipe:
    if action.startswith("folio:"):
        # Campaign: semantic action vocabulary, no future line or answer sheet.
        fields = action.split(":")
        if len(fields) < 2 or minutes != 5 or fields[1] not in {
            "examine","interview","verify","confront","choice","exhibit","arrange","closing"
        }:
            raise ValueError("未发布的长篇交互")
        roles=fields[2:]
        if len(roles)>4 or len(set(roles))!=len(roles) or any(
            role not in WITNESSES|{"writer"} for role in roles
        ):
            raise ValueError("该场次不能调动这些角色")
        prompt, test, extra = {
           "examine": ("停在物件前","检查表面与来历","对照现场位置"),
           "interview": ("倾听证人本人所见","分辨记忆与转述","核对视角"),
           "verify": ("整理本章的已知材料","交叉核实来源与时序","排除重复的转述"),
           "confront": ("复述矛盾句","将原话与物证当面对照","追问能看见的范围"),
           "choice": ("确认当事人愿望","核对所作选择的责任","听取在场反应"),
           "exhibit": ("将物件置于检查灯下","定位可见痕迹","复查物件另一面"),
           "arrange": ("核实委托人与钥匙","分派九点行动","复查路线和照明"),
           "closing": ("复述正式指认","逐件核对案件证据","审核证人来源"),
        }[fields[1]]
        r=Recipe(action,minutes,["detective",*roles],["actor_free"],["terminal"])
        if roles:
            r.requires+=["together","target_free"]
            r.cancel.append("target_lost")
        r.add("establish",prompt,at=0,sources=tuple(view["sources"]))
        r.add("compare_scope",extra,optional=True)
        r.add("verify_claim",test,after=["establish"])
        return r.close("封存本次调查事实")
    if action.startswith("side:"):
        participant = action[5:]
        study = participant == "examine"
        if (not study and participant not in WITNESSES | {"writer"}) or minutes != (
            10 if study else 15
        ):
            raise ValueError("无效的社区交互")
        r = Recipe(action, minutes, ["detective"], ["actor_free"], ["terminal"])
        if not study:
            r.reserve.append(participant)
            r.requires.extend(["together", "target_free"])
            r.cancel.extend(["target_lost", "duty_interrupt"])
        r.add("locate", "确认补充材料的来源", at=0)
        r.add("compare", "对照原件" if study else "请在场证人核对", after=["locate"])
        r.add("check_note", "复核手记", after=["locate"], optional=True)
        return r.close("登记这段调查的结果")
    if action not in _COST or type(minutes) is not int or _COST[action] != minutes:
        raise ValueError("未发布的交互或行动时间不匹配。")
    r = Recipe(action, minutes, ["detective"], ["actor_free"], ["terminal"])
    refs = set(view["sources"])

    def bind(*names):
        return tuple(t for t in names if t in refs)

    def talk(*persons):
        r.reserve.extend(persons)
        r.requires.extend(["together", "target_free"])
        r.cancel.extend(["target_lost", "duty_interrupt"])

    if action == "search":
        r.requires.extend(["lit_at_start", "study", "readable_at_completion"])
        r.add("survey_desk", "检查书桌与墨垫", at=0)
        r.add("read_imprint", "辨认纸背的压痕", after=["survey_desk"])
        r.add("trace_ink", "沿墨迹核对笔画", after=["survey_desk"], optional=True)
        return r.close("检查照明并核实搜索结果")

    if action.startswith("inspect:"):
        where = action.partition(":")[2]
        survey, check, extra = _INSPECT[where]
        r.requires.extend(["at:" + where, "object_accessible"])
        if where in {"K", "D", "A", "I", "T"}:
            r.requires.extend(["lit_at_start", "readable_at_completion"])
        r.add("survey_site", survey, at=0)
        r.add("verify_detail", check, after=["survey_site"])
        r.add("trace_origin", extra, after=["survey_site"], optional=True)
        return r.close("检查现场条件，登记物证出处")

    if action.startswith("ask:"):
        who = action.partition(":")[2]
        talk(who)
        topic, follow, extra = _INTERVIEWS[who]
        r.add("open_question", topic, at=0)
        r.add("check_account", follow, after=["open_question"])
        r.add("ask_detail", extra, after=["open_question"], optional=True)
        return r.close("结束询问，登记可核实的陈述")

    if action == "show:E1":
        talk("butler")
        r.requires.append("own:E1")
        r.add("present_exhibit", "向管家出示账页", at=0, sources=bind("E1"))
        if view.get("prior_quote"):
            if "B0" not in refs:
                raise ValueError("缺少本局原话记录。")
            r.add("cite_statement", "引用管家的原话", at=0, sources=["B0"])
            r.add(
                "question_transfer",
                "追问托盘交接的矛盾",
                after=["present_exhibit", "cite_statement"],
            )
            r.add(
                "match_margin",
                "核实账页上的批注",
                after=["present_exhibit"],
                optional=True,
            )
        else:
            r.add("read_margin", "读出账页上的批注", after=["present_exhibit"])
            r.add("question_transfer", "追问托盘交给了谁", after=["read_margin"])
            r.add("check_time", "追问送药时间", after=["read_margin"], optional=True)
        return r.close("结束对质，核实交接证言")

    if action == "show:E3":
        talk("butler")
        r.requires.append("own:E3")
        r.add("present_copy", "向管家出示副联", at=0, sources=bind("E3"))
        r.add("read_concern", "读出商人对独处的担心", after=["present_copy"])
        r.add(
            "repeat_time",
            "核对商人写下的约见时刻",
            after=["present_copy"],
            optional=True,
        )
        return r.close("核实管家是否听完")

    if action == "show:sleeve":
        if "PA" not in refs or "PA" not in view.get("evidence", ()):
            raise ValueError("缺少本局袖口的物证记录。")
        talk("maid")
        r.requires.append("own:PA")
        r.add("present_sleeve", "向女仆出示袖口", at=0, sources=bind("PA"))
        r.add("inspect_quill", "请女仆辨认羽笔刺绣", after=["present_sleeve"])
        r.add(
            "ask_laundry",
            "复核送洗时的细节",
            after=["present_sleeve"],
            sources=bind("TM"),
            optional=True,
        )
        return r.close("核实女仆实际看到的内容")

    if action.startswith("assign:"):
        talk("butler")
        r.requires.append("before_handover")
        if action == "assign:ledger":
            r.requires.append("own:E2")
            r.add("name_duty", "说明原账与废纸箱的位置", at=0, sources=bind("E2"))
            r.add("check_key", "确认管家仍能使用钥匙", optional=True)
        else:
            r.add("name_duty", "说明商人需要保护", at=0)
            r.add("check_meeting", "重申约见时间", optional=True)
        r.add("read_back", "请管家复述交班后的去向", after=["name_duty"])
        return r.close("确认委托是否生效")

    if action == "hang_lamp":
        r.reserve.append("hook")
        r.requires.extend(["lamp_held", "hook_free", "mount_compatible"])
        r.add("test_hook", "检查挂点承重", at=0)
        r.add("fit_ring", "将灯环对准挂钩", after=["test_hook"])
        r.add("check_clearance", "确认门扇能够通过", optional=True)
        return r.close("检查挂点与检修灯的归属")

    if action == "secure_gate":
        r.reserve.append("gate")
        r.requires.extend(["at_gate", "unsealed"])
        r.add("inspect_gate", "检查大门两扇门板", at=0)
        r.add("fit_bolt", "对齐内闩与闩孔", after=["inspect_gate"])
        r.add("check_hinge", "核对门铰松紧", optional=True)
        return r.close("确认内闩是否落稳")

    if action == "collect":
        talk("butler")
        r.requires.append("ledger_with_butler")
        r.add("request_book", "向管家索取原账", at=0)
        r.add("check_binding", "核实原账装订与签章", after=["request_book"])
        r.add("check_cover", "核对封皮特征", after=["request_book"], optional=True)
        return r.close("办理原账交接")

    if action == "verify":
        talk("butler", "doctor")
        r.requires.extend(["after_bell", "own:E1", "own:E3", "own:E4"])
        r.add("check_page", "核对原始账页批注", at=0, sources=bind("E1"))
        r.add("check_note", "核对通话笔记", sources=bind("E3"))
        r.add("check_report", "核对医生的报告", sources=bind("E4"))
        r.add(
            "compare_time",
            "请两位证人核对时间",
            after=["check_page", "check_note", "check_report"],
        )
        r.add("read_back", "重申交接经过", after=["compare_time"], optional=True)
        return r.close("核实当面对质结果")

    if action == "compare_copy":
        talk("merchant")
        r.requires.extend(["branch_enabled", "own:E3", "own:E5"])
        r.add("check_original", "请商人查看原账", at=0, sources=bind("E5"))
        r.add("check_copy", "并排核对商人的副联", sources=bind("E3"))
        r.add(
            "request_consent",
            "询问商人是否授权",
            after=["check_original", "check_copy"],
        )
        r.add("trace_stamp", "确认印章所在位置", after=["check_copy"], optional=True)
        return r.close("核实本次授权")

    if action == "request_witness":
        talk("doctor")
        r.requires.extend(["branch_enabled", "own:E5", "consent_recorded"])
        r.add("present_consent", "出示本次保密请求", at=0, sources=bind("consent"))
        r.add("show_stamp", "指出原账签章", sources=bind("E5"))
        r.add("check_scope", "说明见证范围", after=["present_consent"], optional=True)
        return r.close("交付核验申请")

    # The model chooses an order of presentation. It cannot choose an answer,
    # fill missing evidence or substitute a different suspect.
    r.requires.append("in_hall")
    r.add("name_subject", "陈述指认对象", at=0)
    r.add("explain_method", "说明时间和手段", after=["name_subject"])
    r.add("explain_motive", "说明指认动机", after=["name_subject"])
    r.add(
        "review_basis",
        "逐项核验陈述依据",
        after=["name_subject"],
        sources=bind(*view.get("cited", [])),
    )
    r.add(
        "summarize",
        "归纳关键矛盾",
        after=["explain_method", "explain_motive"],
        optional=True,
    )
    return r.close("提交陈述，交由案件规则审查")


# Decision horizons terminate at the next observation boundary. Neither a
# consent nor another agent's choices are part of an NPC's proposed outcome.
_CHOICES = {
    ("butler", "seek_doctor"): (
        10,
        "H",
        "确认交班前的往返时间",
        "从管家房前往大厅",
        "到厅后查找医生",
    ),
    ("butler", "relay"): (
        5,
        "doctor",
        "当面请求私下交谈",
        "转述商人的顾虑",
        "确认医生听到的内容",
    ),
    ("butler", "return"): (10, "B", "核对返程", "返回管家房交班", "核实抵达位置"),
    ("doctor", "visit"): (
        10,
        "M",
        "检查值班安排",
        "前往商人房",
        "到门前确认商人是否在场",
    ),
    ("merchant", "accept"): (
        5,
        "doctor",
        "核实来意",
        "向医生说明陪同请求",
        "核实双方意愿与占用",
    ),
    ("merchant", "decline"): (
        5,
        "doctor",
        "核实来意",
        "向医生说明独处意愿",
        "结束交谈",
    ),
    ("maid", "seek_nurse"): (
        20,
        "I",
        "查看前往医生房的路线",
        "经东翼长廊寻找护士",
        "抵达后查看护士是否在场",
    ),
    ("maid", "tell_nurse"): (
        5,
        "nurse",
        "请求与护士私下交谈",
        "向护士说明衣袖线索",
        "核实护士听到的内容",
    ),
    ("maid", "withdraw"): (
        20,
        "A",
        "确认返程路线",
        "经过长廊返回女仆房",
        "核实女仆已经回房",
    ),
    ("nurse", "seek_physician"): (
        20,
        "H",
        "检查手头的值班事务",
        "经东翼长廊寻找医生",
        "抵达后查看医生是否在场",
    ),
    ("nurse", "tell_doctor"): (
        5,
        "doctor",
        "请求与医生私下交谈",
        "转达女仆提供的线索",
        "核实医生实际听到的内容",
    ),
    ("nurse", "withdraw"): (
        20,
        "I",
        "检查返回医生房的路线",
        "经过长廊返回医生房",
        "核实护士已经回房",
    ),
}


def npc_recipe(actor, choice, view):
    action = "npc:" + actor
    refs = tuple(view["sources"])
    if choice == "stay" and actor in {"butler", "doctor", "maid", "nurse"}:
        return Recipe(
            action, 0, [actor], ["actor_free"], ["terminal"], choice, view["room"]
        ).close("保持当前职责", sources=refs)
    if (actor, choice) not in _CHOICES:
        raise ValueError("角色没有此项行动。")
    minutes, target, start, middle, end = _CHOICES[actor, choice]
    r = Recipe(action, minutes, [actor], ["actor_free"], ["terminal"], choice, target)
    if target in WITNESSES:
        r.reserve.append(target)
        r.requires.extend(["together", "target_free"])
        r.cancel.append("target_lost")
    else:
        r.requires.append("route_available")
    r.add("check_context", start, at=0, sources=refs)
    if minutes == 20:
        # A two-leg trip must carry an auditable minute-10 corridor boundary.
        # Movement itself is committed by the engine's arrival handler.
        r.add("corridor", "经过东翼长廊，复核下一段路", at=10, after=["check_context"])
        r.add(choice, middle, after=["corridor"])
    else:
        r.add(choice, middle, after=["check_context"])
    r.add("review_duty", "复核当前约定", optional=True)
    return r.close(end)
