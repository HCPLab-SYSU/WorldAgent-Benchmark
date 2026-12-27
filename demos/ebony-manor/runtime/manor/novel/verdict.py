"""The independent hearing. All answers and admissible citations stay local."""

from __future__ import annotations
from .library import index
from ..kernel import change, NAMES, here, state

SUSPECTS = [
    "butler",
    "doctor",
    "writer",
    "nurse",
    "maid",
    "pianist",
    "merchant",
    "cook",
    "hunter",
    "gardener",
    "old_lady",
]
QUESTIONS = [
    ("你指认谁调换了药杯？", [NAMES[s] for s in SUSPECTS], 2),
    (
        "调换最可能发生在哪一步？",
        [
            "厨房揭开瓶封之前",
            "托盘交接的短暂空当",
            "主人接完夜校来电后",
            "医生赶到书房时",
        ],
        1,
    ),
    (
        "哪件事会让此人急于阻止主人明早当着律师的面核账？",
        [
            "猎场失窃",
            "隐瞒夜校捐款的去向",
            "暴露值班失误",
            "同一笔版税重复签领将被追偿",
        ],
        3,
    ),
    (
        "按实刻，哪条叙述与证据相容？",
        [
            "16:50 交盘，16:55 夜校来电，17:02 验明已死亡",
            "16:45 前已身亡，来电由他人接听",
            "17:02 后才发生换杯",
            "晚八点交班后主人还能应答",
        ],
        0,
    ),
    (
        "指认后，原稿和追偿材料最终怎样交办？",
        [
            "先立案，不公开名单",
            "公开追偿抄件，隐去后人姓名和身份",
            "由见证人封存原件，按编号追偿",
        ],
        None,
    ),
]
# Distinct alternatives: identity is not proved by a colour or hearsay alone.
GROUPS = [
    (
        "调换窗口 · 找出管家亲口确认放开托盘的依据",
        ["c2:pour", "c1:pipe", "c2:handoff", "c3:heel"],
        {"c2:handoff"},
    ),
    (
        "接触痕迹 · 哪份记录检出了把手夹缝中的双色织线？",
        ["c7:loan", "c8:grip", "c4:line", "c6:sale", "c8:object"],
        {"c8:grip", "c8:object"},
    ),
    (
        "位置 · 哪份记录能反驳 16:51 的校字电话来自作家房？",
        ["c8:signal", "c4:quill", "c5:call", "c7:lining"],
        {"c8:signal"},
    ),
    (
        "动机 · 哪份材料能直接证明冬六正文实际付出了两笔足额款项？",
        ["c3:carbon", "c6:order", "c7:pairs", "c7:receipt", "c1:blue"],
        {"c7:pairs", "c7:receipt"},
    ),
    (
        "死亡时段 · 选 16:55 亲耳听见主人说话的证词，或 17:02 验明死亡的签字记录",
        ["c1:exam", "c4:bell", "c5:call", "c1:object", "c3:tea"],
        {"c1:exam", "c5:call"},
    ),
]
OUTCOMES = {
    "F1": (
        "灯下归人",
        "商人亲手拨亮了走廊的油灯。他站在那一小块光里，等管家收起最后一张椅子。明早他们要见律师。今晚，没有谁需要再独自等候。",
    ),
    "F2": (
        "空椅",
        "书房里的案子有了答案。你照原来的名册分发笔录，发到靠门那张椅子，手里还剩一份。你把它压在了商人的副联底下。",
    ),
    "F3": (
        "错指",
        "你说出了那个名字。有人松了口气，有人举起手又把它放下。第二天，新的物证推翻了指控。被带走的人已在镇上过了一夜。",
    ),
    "F4": (
        "雪地车辙",
        "雪停半个钟头后，通往镇上的夜车越过大门。你回头数了一遍，作家已经不在大厅里。手里还握着那份没能让众人信服的陈述。",
    ),
    "F5": (
        "午夜封卷",
        "大门关着，夜车没能出庄。到了午夜，最后一段推断仍然缺少足以立案的证据。你将卷宗系好，给下一位调查者留了一页空白。",
    ),
    "F6": (
        "暗廊",
        "商人隔着门板喊你的名字，没有人应声。翌日，女仆把门边捡到的铅笔和你的半本手记交给了镇上的巡官。",
    ),
    "F7": (
        "账上有名",
        "红皮原账与收据一同摊开。商人请在场的人挨个核对被扣走的款项。有人第一次在铅字旁看见自己的名字。",
    ),
    "F8": (
        "无名回执",
        "医生替见证人封上纸袋，商人给每一位当事人开了编号回执。报纸没有登出最后一位后人的姓名，追偿簿上一分钱也没少。",
    ),
    "F9": (
        "雪线之北",
        "开春后，夜校收到第一箱新印的书。女教师的名字回到了扉页。商人把匿名人的回执递进窗口，钢琴家把那段总被打断的乐曲从头弹到了末尾。",
    ),
}


def project(g):
    index_map = {e["id"]: e for e in g.evidence}
    groups = [
        dict(title=t, entries=[index_map[k] for k in pool if k in index_map])
        for t, pool, _ in GROUPS
    ]
    questions = [dict(title=q, options=opts) for q, opts, _ in QUESTIONS]
    return dict(groups=groups, questions=questions)


def execute(g, params):
    answers = params.get("answers")
    proof = params.get("proof")
    if (
        set(params) != {"answers", "proof"}
        or not isinstance(answers, list)
        or len(answers) != len(QUESTIONS)
    ):
        raise ValueError("还缺少需要陈述的结论")
    if (
        not isinstance(proof, list)
        or len(proof) != len(GROUPS)
        or not all(isinstance(v, str) for v in proof)
        or len(set(proof)) != len(proof)
    ):
        raise ValueError("请给每一部分选一份不同的材料")
    for a, (_, opts, _) in zip(answers, QUESTIONS):
        index(a, len(opts))
    for item, group in zip(proof, project(g)["groups"]):
        if item not in {e["id"] for e in group["entries"]}:
            raise ValueError("无法引用这份材料")
    tries = g.data["verdict_tries"]
    g._current["chosen"] = (
        "指认" + NAMES[SUSPECTS[answers[0]]] + " · " + QUESTIONS[-1][1][answers[-1]]
    )
    g._current["proof"] = list(proof)
    origin = g._run_rule(
        "closing",
        "核实调包、时刻、在场与追偿",
        parents=list(g.data["conclusions"].values()),
    )
    selected = [g.provenance[eid] for eid in proof]
    record = g._commit(
        "hearing",
        [origin, *selected],
        details={"answers": answers, "citations": proof},
        moment=310 + 20 * tries,
        verdict_tries=tries + 1,
    )
    filed = g._commit(
        "accusation_recorded",
        [record],
        writes=[
            change(
                "deposition",
                {
                    "suspect": SUSPECTS[answers[0]],
                    "citations": list(proof),
                    "disposition": answers[-1],
                },
            )
        ],
    )
    if answers[0] != QUESTIONS[0][2]:
        return g._finish_story("F3", filed)
    correct = all(
        answers[i] == q[2] for i, q in enumerate(QUESTIONS) if q[2] is not None
    )
    gaps = [i for i, (_, _, valid) in enumerate(GROUPS) if proof[i] not in valid]
    if not correct or gaps:
        if tries:
            if not g.k.facts["sealed"]:
                walk = g._route({"writer": "G"}, [filed, g._fact("storm_ended")])
                escaped = g.k.emit(
                    "escape",
                    "writer",
                    parents=[filed, *walk],
                    requires=[
                        here("writer", "G"),
                        state("cleared", True),
                        state("sealed", False),
                    ],
                    writes=[change("duty", "gone", "writer")],
                )
                return g._finish_story("F4", escaped)
            deadline = g._commit(
                "deadline",
                [filed, g._fact("storm_ended")],
                guards=[state("sealed", True)],
                moment=360,
            )
            return g._finish_story("F5", deadline)
        g.notice = "有材料和陈述相抵触。你还有一次复核的机会。"
        g._append(
            [
                (
                    "narrator",
                    "怀表上的分针向前挪了十格。门外有人开始往马车上装行李。",
                    "urgent",
                    "none",
                    "wide",
                ),
                (
                    "detective",
                    "请先别签字。有一个地方连我自己也还没能说服。",
                    "guarded",
                    "refuse",
                    "close",
                ),
                (
                    "detective",
                    ("重新看看“" + GROUPS[gaps[0]][0] + "”。原件真的说了这一点吗？")
                    if gaps
                    else "先把死亡、通话和交接的顺序重新排好。一个人的过失未必就是他的动机。",
                    "neutral",
                    "read",
                    "detail",
                ),
                (
                    "narrator",
                    "这一次复核将赶上发车。"
                    + (
                        "门闩已落。若再不能成案，你只能把卷宗留给接班人。"
                        if g.k.facts["sealed"]
                        else "大门仍然开着。若再耽搁，你担心的人可能已经离开。"
                    ),
                    "urgent",
                    "none",
                    "wide",
                ),
            ]
        )
        return
    live = g.k.person("merchant")["alive"]
    if not live:
        ending = "F2"
    elif not g.data["original"] or answers[-1] == 0:
        ending = "F1"
    elif answers[-1] == 2:
        ending = "F8"
    else:
        ending = "F9" if g.flag(7) > 0 and g.flag(1) > 0 and g.flag(4) > 0 else "F7"
    g._finish_story(ending, filed)
