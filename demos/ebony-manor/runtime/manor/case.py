"""Ninth Bell: capabilities and detective-visible action menu; never the verdict."""

from __future__ import annotations
from dataclasses import dataclass
from .kernel import ROOMS, NAMES, WING_PEOPLE, CORE_PEOPLE

VERSION = "ninth-bell.2.2.0"


@dataclass(frozen=True)
class Action:
    label: str
    minutes: int
    target: str
    description: str

    def offer(self, code):
        return {
            "id": code,
            "label": self.label,
            "minutes": self.minutes,
            "target": self.target,
            "description": self.description,
        }


ACTIONS = {
    "search": Action(
        "搜查书桌",
        20,
        "desk",
        "掀开墨垫，查清那一角蓝纸上的字迹。搜查结束时仍需要照明。",
    ),
    "ask:doctor": Action(
        "询问医生", 15, "doctor", "核实死因和时间，也听听他刚才的见闻。"
    ),
    "ask:merchant": Action(
        "询问商人", 15, "merchant", "核对付款记录，了解他为何写来约见条。"
    ),
    "ask:butler": Action("询问管家", 15, "butler", "问问他，今天下午究竟是谁送的药。"),
    "show:E1": Action(
        "向管家出示账页",
        15,
        "butler",
        "请他解释“送药时再谈”的批注。交班后他将离开这里。",
    ),
    "show:E3": Action(
        "转达商人的顾虑",
        15,
        "butler",
        "读出副联上那句求助。管家若另有差事，或许会去请人帮忙。",
    ),
    "assign:guard": Action(
        "委托管家守门", 10, "butler", "请管家九点守在商人门外。新委托会取代上一项。"
    ),
    "assign:ledger": Action(
        "委托管家取账", 10, "butler", "请管家带钥匙去机房取回原账。他就无法同时守门。"
    ),
    "take_portable": Action(
        "拿取检修灯", 10, "lamp", "提灯能照亮脚下。要腾出双手，还得找个挂钩。"
    ),
    "hang_lamp": Action("把灯挂上门钩", 10, "hook", "灯将留在这里，仅照亮这扇门。"),
    "secure_gate": Action("落下内闩", 20, "gate", "封住对外出口。你仍可以回到大厅。"),
    "refuel": Action("补充燃料", 10, "generator", "加入一罐备用油，可维持四小时照明。"),
    "collect": Action(
        "接收原账", 10, "butler", "当面清点管家捧回的纸袋，确认账目和签章。"
    ),
    "verify": Action(
        "当面核对时间", 15, "butler", "让管家和医生一起对照账页、通话记录与检验报告。"
    ),
    "accuse": Action("正式指认", 10, "", "向众人作最后陈述。错指无辜者将立刻结案。"),
    "wait": Action("等待", 1, "", "其他人会继续行动。选择希望等到的时刻。"),
    "compare_copy": Action(
        "核对第十三个名字", 15, "merchant", "把副联与原账交给商人对照，征求保密授权。"
    ),
    "request_witness": Action(
        "申请封存见证",
        5,
        "doctor",
        "交付申请后，医生需要十分钟核验。请留在大厅，离开将中断核验。",
    ),
}
DIRECT = {"wait", "take_portable", "refuel", "fetch_fuel"}
TOPIC = {
    "ask:butler": "B0",
    "ask:doctor": "E4",
    "ask:merchant": "E3",
    "show:E1": "E2",
    "verify": "E2",
    "search": "E1",
    "collect": "E5",
}
SITES = {
    "K": "出餐簿与托盘",
    "D": "琴架上的乐谱",
    "C": "东翼的铃线",
    "I": "医生的处方簿",
    "A": "绣有羽笔的袖口",
    "T": "手稿与版税收据",
    "Y": "雪地足迹",
    "W": "燃料领用簿",
}
NEEDS_LIGHT = frozenset("KDAIT")
for _room, _label in SITES.items():
    ACTIONS["inspect:" + _room] = Action(
        "查看" + _label, 10, "clue", "仔细核对现场，摘录可引用的细节。"
    )
    TOPIC["inspect:" + _room] = "P" + _room
for _person, _suffix in zip(
    WING_PEOPLE, ("C", "P", "G", "H", "L", "N", "M"), strict=True
):
    ACTIONS["ask:" + _person] = Action(
        "询问" + NAMES[_person], 15, _person, "记录这位证人亲眼见过和亲耳听到的事。"
    )
    TOPIC["ask:" + _person] = "T" + _suffix
ACTIONS["show:sleeve"] = Action(
    "请女仆辨认刺绣", 15, "maid", "让她看看紫袖上的羽笔纹，询问衣物和药渍的来历。"
)
ACTIONS["fetch_fuel"] = Action(
    "领用备用油", 10, "clue", "根据雪印和领用簿，领回柴房剩下的一罐油，再去机房补给。"
)
LABELS = {
    "N00": "信封与约见",
    "N01": "书房账页",
    "N02": "管家原话",
    "N03": "托盘交接",
    "N04": "提前陈述",
    "N05": "委托护人",
    "N06": "委托取账",
    "N07": "交班已过",
    "N08": "有人守门",
    "N09": "原账保全",
    "N10": "灯下守门",
    "N11": "独守暗廊",
    "N12": "空了的座位",
    "N13": "钟响后回厅",
    "N14": "接收原账",
    "N15": "封锁大门",
    "N16": "未守住出口",
    "N17": "午夜",
    "N18": "正式指认",
    "N19": "未获采信",
    "N20": "补给燃料",
    "N21": "庄园断电",
    "N22": "商人副联",
    "N23": "医生报告",
    "N24": "亲眼目击",
    "N25": "还原案件",
    "N26": "公开核证",
    "X1": "匿名请求",
    "X2": "见证申请",
    "X3": "核验中",
    "X4": "见证完成",
}


def menu(game):
    k, f, t, room = game.k, game.k.facts, game.minute, game.room
    available = {}
    if f["ending"]:
        return available
    proof = f["evidence"]

    def free(who):
        p = k.person(who)
        return k.world.cell_of(who) == room and p["alive"] and not p["activity"]

    def allow(code, condition=True):
        if condition:
            available[code] = ACTIONS[code]

    if room == "S":
        allow("search", f["lights"] and "E1" not in proof)
    if room == "B" and t < 150 and free("butler"):
        allow("ask:butler")
        allow("show:E1", "E1" in proof and "E2" not in proof)
        allow("show:E3", "E3" in proof and "concern" not in k.person("butler")["known"])
        allow("assign:guard", f["assignment"] != "guard")
        allow("assign:ledger", "E2" in proof and f["assignment"] != "ledger")
    if room == "M" and free("merchant"):
        allow("ask:merchant")
        allow(
            "compare_copy",
            game.community
            and "E3" in proof
            and "E5" in proof
            and not f["merchant_consent"],
        )
    if room == "H":
        doctor = free("doctor")
        allow("ask:doctor", doctor)
        allow("take_portable", game.lamp == "hall")
        allow("collect", free("butler") and f["ledger"] == "rescued")
        allow(
            "verify",
            doctor
            and free("butler")
            and t > 180
            and "E2" not in proof
            and {"E1", "E3", "E4"} <= proof.keys(),
        )
        allow(
            "request_witness",
            game.community
            and f["merchant_consent"]
            and doctor
            and f["verification"] == "none"
            and k.person("merchant")["alive"],
        )
        allow("accuse")
    if room == "G":
        allow("secure_gate", not f["sealed"])
    if room == "R":
        allow("refuel", f["spare"])
    if game.full:
        if room in SITES:
            allow(
                "inspect:" + room,
                "P" + room not in proof and (f["lights"] or room not in NEEDS_LIGHT),
            )
        for who in WING_PEOPLE:
            allow("ask:" + who, free(who))
        allow(
            "show:sleeve",
            room == "A"
            and free("maid")
            and "PA" in proof
            and not k.person("maid")["known"].get("sleeve"),
        )
        allow(
            "fetch_fuel",
            room == "W"
            and not f["spare"]
            and not f["fetched"]
            and {"PY", "PW", "TG"} <= proof.keys()
            and bool({"TL", "TH"} & proof.keys()),
        )
    if room in ("G", "M"):
        allow("hang_lamp", game.lamp == "held")
    allow("wait")
    game._side_actions(available)
    for dst, name in ROOMS.items():
        if any({room, dst} == {e["a"], e["b"]} for e in k.world.edges.values()):
            available["move:" + dst] = Action(
                "前往" + name, 10, dst, "沿庄园通道步行至" + name + "。"
            )
    return available


def check_params(game, action, params):
    if not isinstance(params, dict):
        raise ValueError("行动参数格式错误")
    if action == "wait":
        if (
            set(params) != {"until"}
            or type(params["until"]) is not int
            or not game.minute < params["until"] <= 360
        ):
            raise ValueError("等待目标应在当前时刻之后、午夜之前或恰好午夜")
    elif action == "accuse":
        if set(params) != {
            "suspect",
            "evidence",
            "motive",
            "method",
            "window",
            "disposition",
        }:
            raise ValueError("请完整填写陈述")
        cast = set(CORE_PEOPLE) | (set(WING_PEOPLE) if game.full else set())
        if not isinstance(params["suspect"], str) or params["suspect"] not in cast - {
            "detective",
            "host",
        }:
            raise ValueError("请选择在案嫌疑人")
        proof = params["evidence"]
        if (
            not isinstance(proof, list)
            or not all(isinstance(x, str) for x in proof)
            or len(set(proof)) != len(proof)
            or not set(proof) <= game.k.facts["evidence"].keys()
        ):
            raise ValueError("只能引用本局取得的材料")
        if not all(
            isinstance(params[k], str) and 0 < len(params[k]) <= 48
            for k in ("motive", "method", "window")
        ):
            raise ValueError("请填写动机、手段与时间")
        dep = params["disposition"]
        if dep not in ("private", "public", "sealed", "archive"):
            raise ValueError("未知的原账处置方式")
        if dep == "archive" and not game.epilogue_choice:
            raise ValueError("尚未完成社区故事所需的调查")
        if dep in {"public", "sealed"} and "E5" not in game.k.facts["evidence"]:
            raise ValueError("尚未取得原账")
        if dep == "sealed" and not game.can_transfer:
            raise ValueError("封存需要授权和见证")
    elif params:
        raise ValueError("该行动无需附加参数")
