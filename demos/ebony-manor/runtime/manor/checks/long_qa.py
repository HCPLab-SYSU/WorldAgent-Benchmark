"""Local acceptance checks for the eight-chapter campaign, outside the game.

    python -X utf8 -m manor.checks.long_qa --partial
    python -X utf8 -m manor.checks.long_qa --out scratch/long/static.json

No model access. A private fixture enumerates the public controls, then compares
accepted combinations with a separate reading of the presented evidence.
Neither projected text nor automatic playthroughs are human play time.
"""

from __future__ import annotations

import argparse
from collections import Counter, defaultdict, deque
from dataclasses import dataclass, field
from functools import lru_cache
import importlib
from itertools import combinations, product
import json
from pathlib import Path
import re

NOVEL = Path(__file__).resolve().parents[1] / "novel"
TITLES = (
    "余温",
    "两只杯子",
    "无人回来的路",
    "被截断的长音",
    "两个约定",
    "灰烬的证词",
    "第十三个名字",
    "黎明之前",
)
ROOMS = ("HSIB", "KIBS", "GYWR", "DCAH", "MBHR", "RYHC", "TDAI", "SBGH")
ACTORS = set(
    "detective host butler doctor writer merchant cook pianist nurse maid gardener hunter old_lady".split()
)
TARGETS = {
    "desk": "S",
    "lamp": "H",
    "hook": "MG",
    "generator": "R",
    "gate": "G",
    "clue": "KDYWCIAT",
}
FLAGS = {3: "power", 4: "mercy", 5: "watch", 7: "truth", 8: "watch"}
MOODS = set("neutral urgent soft sad guarded angry relieved".split())
GESTURES = set(
    "none point read offer refuse think nod turn inspect write hold startle".split()
)
SHOTS = set("wide two close detail over".split())
HAN = re.compile(r"[\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff\U00020000-\U0002fa1f]")
SPOILERS = {
    "直指换杯者": r"作家(?:就是|正是|亲手|本人|在.{0,8})?(?:凶手|换了药杯|调换了药杯|换杯的人)",
    "声称看清换杯者": r"(?:我看清了|我亲眼看见了?|我看见)(?:作家|.{0,4}换杯.{0,4}脸)",
    "提前给出选择索引": r"正确答案|标准答案|请选择第[一二三四1234]项|答案(?:是|为)[A-E一二三四1234]",
    "最终署名过早明示": r"第十三(?:个|位)名字|第十三位署名",
    "预设商人生死或原账存毁": r"商人(?:活着|死了|已死|得救|还活|遇害|丧命)|原账(?:已被|被烧|烧掉|烧成|已毁|保住|救出|得救)",
}


def compact(value: str) -> str:
    return re.sub(r"\s+", "", value)


def han(value: str) -> int:
    return len(HAN.findall(value))


def sensitivity(chars: int, decisions: int) -> list[dict]:
    """Illustrative variables only. Thinking here means time excluding reading."""
    return [
        {
            "han_per_min": speed,
            "extra_seconds_per_decision": seconds,
            "illustrative_minutes": round(chars / speed + decisions * seconds / 60, 1),
        }
        for speed in (200, 300, 450)
        for seconds in (0, 30, 60)
    ]


@dataclass
class Exposure:
    """Ordered text actually shown or trace-delivered; do not mix the two scopes."""

    seen: set[str] = field(default_factory=set)
    chars: Counter = field(default_factory=Counter)
    decisions: set[tuple] = field(default_factory=set)

    def show(self, chapter: int, block: str, text: str):
        # Retain numerals and letters in the comparison key ("16:55" matters)
        # while counting only Han. An evidence extract may reuse one sentence
        # from the middle of a line and add another of its own.
        for sentence in re.split(r"[。！？!?…]+", text):
            item = re.sub(r"[^\w]", "", sentence)
            if item not in self.seen and han(item):
                self.seen.add(item)
                self.chars[chapter, block] += han(item)

    def decision(self, chapter: int, entry: str, kind: str):
        self.decisions.add((chapter, entry, kind))

    def report(self, scope: str):
        n = sum(self.chars.values())
        k = len(self.decisions)
        chapters = sorted({ch for ch, _ in self.chars})
        return {
            "scope": scope,
            "unique_han": n,
            "distinct_decisions": k,
            "decision_kinds": dict(
                sorted(Counter(item[2] for item in self.decisions).items())
            ),
            "chapter_unique_han": {
                ch: sum(count for (ix, _), count in self.chars.items() if ix == ch)
                for ch in chapters
            },
            "chapters": {
                ch: {
                    name: count for (ix, name), count in self.chars.items() if ix == ch
                }
                for ch in chapters
            },
            "sensitivity_only": sensitivity(n, k),
            "limits": "一条路线按整句去标点、空白后精确去重，只统计汉字。同义复述可能保留。额外思考为情景参数。未计操作、加载、错误重试或等待，未测真人时长。",
        }


def _strings(sequence):
    return isinstance(sequence, (list, tuple)) and all(
        isinstance(item, str) and item.strip() for item in sequence
    )


def _index(index, n):
    return type(index) is int and 0 <= index < n


def _permutation(data, n):
    return (
        isinstance(data, (tuple, list))
        and len(data) == n
        and all(_index(i, n) for i in data)
        and len(set(data)) == n
    )


def routes(size, edges, start, end, cap=20000):
    adj = [set() for _ in range(size)]
    for a, b in edges:
        adj[a].add(b)
        adj[b].add(a)
    pending = [(start,)]
    results = []
    while pending and len(results) < cap:
        path = pending.pop()
        if path[-1] == end:
            results.append(path)
        else:
            pending.extend(path + (j,) for j in adj[path[-1]] if j not in path)
    return results, bool(pending)


# Independently transcribed from the *player's prompt*. Do not derive these
# constraints from the stored answer or from a success-only explanation.
PATH_RULES = {
    (1, "pipe"): ("回水口", "杯座", {"帘钩"}, [("窗台", "笔架")], []),
    (3, "track"): ("喷泉", "柴门", {"花坛", "推车道"}, [], ["杉树", "木桥", "水槽"]),
    (4, "line"): ("窗龛外环", "廊尾铜铃", {"书房内环", "红绳死结", "电话线"}, [], []),
    (5, "grate"): ("木台", "棉帘口", {"油槽"}, [], ["量尺架", "镜匣"]),
    (8, "course"): (
        "窗龛",
        "门廊电话",
        {"琴前", "书房", "衣架中缝"},
        [("浅柜", "门廊电话")],
        [],
    ),
}

# Reviewed independently from the matching public clue texts. Each pair is
# a contradiction in that scene, not an answer index. Changes to the relevant
# words lead to a new review even if both files still use the same indices.
CROSS_RULES = {
    (1, "voice"): ("还是我从这里拨的内线", "16:55外线接入"),
    (1, "saucer"): ("杯座根本接不到它的热", "回水口经窗台和桌脚连到杯座"),
    (2, "pour"): ("根本没盖在书房单的验底格里", "厨师的缺角砧板私印盖在验底格"),
    (2, "handoff"): ("单用一只手就把窗扣到了第二齿", "徒手扣紧必须同时用两只手"),
    (3, "gard"): ("一刻也没离开过喷泉", "园丁在16:47领牌、16:52还牌"),
    (3, "loan"): ("没领过第三只", "空罐有二、三、四号"),
    (4, "pause"): ("在门外绝对叫不响它", "实拉外环也能叫响"),
    (4, "quill"): ("再怎么挪也看不见银把", "能看清窄几上银把"),
    (5, "call"): ("书房向夜校拨的电话", "发话端在庄园外的夜校值房"),
    (5, "key"): ("领匙签上没有我的字", "管家亲领。斜跨五签的签名连贯"),
    (6, "shout"): ("手柄扳过了第一齿", "手柄封线只容半寸"),
    (6, "witness"): (
        "从来没有签准过撤下夜校各人的名字",
        "改样令写明撤下夜校所列各人姓名",
    ),
    (7, "receipt"): ("正文只实际支过一个袋子", "甲一九、甲二一各有独立的足额实付齿印"),
    (7, "lining"): ("中午医生借的那一件就是甲号礼服", "只借了乙号紫色长外套"),
    (8, "hand"): ("上半片玻璃里看清了接盘人的整张脸", "均不能反照接盘人的脸"),
    (8, "voice"): ("手边用的就是作家房墙上那部话机", "五号作家房未发出这通校字内线"),
}

# The player must substantiate the *particular* claim on each chapter board.
# Keep the two reviewed readings in terms of visible records. Avoid relying
# on scene filenames, order in the menu or choice numbers.
BOARD_READINGS = {
    1: (
        "至迟17:02。杯底能由回水管加热",
        (
            ("与主人面对面问答", "17:02验毕", "窗台和桌脚连到杯座"),
            ("与主人面对面问答", "17:02验毕", "冷银扣放五分钟即转暖"),
        ),
    ),
    2: (
        "窄足杯已换成宽足杯",
        (
            (
                "书房只领一只蓝点白杯",
                "五格宽圈横过主人收杯时撕下的纸角",
                "把托盘交给身后的人",
            ),
            (
                "亲见圈足四格、底有蓝点",
                "五格宽圈横过主人收杯时撕下的纸角",
                "把托盘交给身后的人",
            ),
        ),
    ),
    3: (
        "交接时无法由那里回到主楼",
        (
            ("在柴房亲签领空罐16:46", "向内推必碰她的腿"),
            (
                "在柴房亲签领空罐16:46",
                "其余横纹完好",
                "沿途无反向脚印",
                "拱洞在16:30至17:20封闭",
            ),
        ),
    ),
    4: (
        "紫袖的线结还不足以认人",
        (
            ("两只杯耳曾同时出现", "强和弦“开山”始于16:50", "实际碰杯和根本没动杯"),
            ("两只杯耳曾同时出现", "16:50只弹了一次开山", "足够完成接、搁、换、还"),
        ),
    ),
    5: (
        "管家须赶在那以前开箱",
        (
            ("21:00有人在商人房陪他", "账在九号箱", "九号箱须由管家携上门匙开启"),
            ("21:00有人在商人房陪他", "账在九号箱", "管家承认保管唯一的九号上门匙"),
        ),
    ),
    6: (
        "主人曾批准撤名，今天拟恢复署名",
        (
            ("初版扉页改样令写明撤下", "主人拟恢复署名", "应结一次共八十元"),
            ("他下令撤去夜校众人姓名", "主人拟恢复署名", "应结一次共八十元"),
        ),
    ),
    7: (
        "尚须另证接盘与换杯",
        (
            ("向冬六正文重领人追回多付的一笔", "在房内签领甲二一，各实收八十元"),
            (
                "向冬六正文重领人追回多付的一笔",
                "各有独立的足额实付齿印",
                "甲一九及甲二一由本人亲领",
            ),
        ),
    ),
    8: (
        "拨号来自门廊，与他自称的地点冲突",
        (
            (
                "那次空响由他亲手拨出",
                "两次各需41秒、48秒",
                "由大门内门廊六号发往餐厅七号",
            ),
            (
                "那次空响由他亲手拨出",
                "两次各需41秒、48秒",
                "单孔、收七、来六",
                "六号大门内侧门廊",
            ),
        ),
    ),
}


def infer_board(index, choices, scenes):
    claim, readings = BOARD_READINGS[index]
    matches = [i for i, label in enumerate(choices) if claim in compact(label)]
    if len(matches) != 1:
        raise ValueError("复核过的章末结论已发生变化")
    result = set()
    for reading in readings:
        used = set()
        for fact in reading:
            found = [
                key
                for key, scene in scenes.items()
                if fact in compact(scene["clue"]["text"])
            ]
            if len(found) != 1:
                raise ValueError(
                    f"章末依据需重新核对，匹配到 {len(found)} 份材料，关键词 {fact}"
                )
            used.add(found[0])
        result.add((matches[0], frozenset(used)))
    return result


def matching_pairs(task, scenes, criteria):
    assertion, rebuttal = criteria
    return [
        [i, uid]
        for i, line in enumerate(task["lines"])
        for uid in task["proof"]
        if assertion in compact(line)
        and rebuttal in compact(scenes[uid]["clue"]["text"])
    ]


def constrained_routes(task, rules):
    source, destination, exclude, block, via = rules
    places = task["places"]
    assert set(places) >= {source, destination, *exclude, *via}
    forbidden = {frozenset(pair) for pair in block}
    allowed = [
        [a, b]
        for a, b in task["edges"]
        if not {places[a], places[b]} & exclude
        and frozenset((places[a], places[b])) not in forbidden
    ]
    found, capped = routes(
        len(places), allowed, places.index(source), places.index(destination)
    )
    assert not capped, "路线枚举超限"
    return [r for r in found if [places[i] for i in r if places[i] in via] == via]


class Audit:
    def __init__(self, index, data):
        self.index = index
        self.data = data
        self.errors = []
        self.review = []
        self.roles = defaultdict(set)
        self.dialogue = []
        self.flags = set()
        self.route_info = {}
        self.cross_info = {}
        self.board_info = {}
        self.kinds = Counter()
        self.unique_tasks = set()
        self.scenes = {}
        self.ancestors = {}
        self.core = set()
        self.where = "chapter"

    def require(self, ok, reason):
        if not ok:
            self.errors.append(f"{self.where} · {reason}")
        return bool(ok)

    def warn(self, ok, reason):
        if not ok:
            self.review.append(f"{self.where} · {reason}")

    def scan(self, text):
        if not isinstance(text, str):
            return
        for key, pattern in SPOILERS.items():
            if key.startswith("最终") and self.index >= 6:
                continue
            if key.startswith("预设") and self.index < 6:
                continue
            if re.search(pattern, compact(text)):
                self.warn(False, key)

    def options(self, seq, label, n, upper=100):
        if not self.require(_strings(seq), f"{label} 非文本列表"):
            return False
        self.require(n <= len(seq) <= upper, f"{label} 项数不符")
        self.require(len(seq) == len({compact(v) for v in seq}), f"{label} 重复选项")
        for text in seq:
            self.scan(text)
        return True

    def script(self, lines, room=None):
        cast = set()
        if not self.require(isinstance(lines, (list, tuple)), "台词需为列表"):
            return cast
        for beat in lines:
            if not self.require(
                isinstance(beat, (list, tuple)) and 2 <= len(beat) <= 5,
                "台词元组长度错误",
            ):
                continue
            who, text, *style = beat
            self.require(who in ACTORS | {"narrator"}, f"未知说话人 {who}")
            if who not in {"narrator", "detective"}:
                self.require(room is not None, "开闭幕只允许旁白与侦探")
                self.require(
                    not (self.index >= 6 and who == "merchant"),
                    "九点后不得无条件由商人发言",
                )
                if who != "host":
                    cast.add(who)
                    self.roles[who].add(room)
                else:
                    self.warn(False, "核实主人仅作遗留文字")
            if self.require(isinstance(text, str) and text.strip(), "空台词"):
                self.scan(text)
                self.dialogue.append((self.where, compact(text)))
            for actual, allowed in zip(style, (MOODS, GESTURES, SHOTS)):
                self.require(actual in allowed, f"未知台词标签 {actual}")
        return cast

    def puzzle(self, task, prev, room):
        kind = task["kind"]
        self.kinds[kind] += 1
        for key in ("title", "prompt"):
            self.require(_strings([task[key]]), f"{key} 为空")
            self.scan(task[key])
        self.scan(task.get("why"))
        if kind != "choice":
            self.require(_strings([task["why"]]), "未解释结论")
            self.options(task["hints"], "hints", 2, 3)
        fingerprint = compact(task["prompt"])
        self.warn(fingerprint not in self.unique_tasks, "相同题干")
        self.unique_tasks.add(fingerprint)
        answer = task.get("answer")
        cast = set()
        if kind in ("order", "pair"):
            seq = task["items" if kind == "order" else "left"]
            self.options(seq, "排序或对应", 4)
            n = len(seq)
            if kind == "pair":
                self.options(task["right"], "配对另一侧", n, n)
            if self.require(_permutation(answer, n), "答案不是一一排列"):
                self.require(list(answer) != list(range(n)), "答案原样排序，未打乱")
        elif kind == "select":
            self.options(task["items"], "多选", 5)
            n = len(task["items"])
            self.require(
                isinstance(answer, (list, tuple))
                and 0 < len(answer) < n
                and all(_index(a, n) for a in answer)
                and len(set(answer)) == len(answer),
                "多选索引错误、重复或无鉴别性",
            )
        elif kind == "dial":
            n = len(task["labels"])
            self.options(task["labels"], "转盘标题", 1)
            self.require(n == len(task["wheels"]) == len(answer), "转盘数量不一致")
            for options, position in zip(task["wheels"], answer):
                self.options(options, "转盘", 3, 12)
                self.require(_index(position, len(options)), "转盘答案越界")
        elif kind == "cross":
            n = len(task["lines"])
            self.options(task["lines"], "证词", 3, 6)
            self.options(task["press"], "追问", n, n)
            self.options(task["proof"], "质证材料", 3)
            self.require(set(task["proof"]) <= prev, "质证材料不是已取得的祖先")
            self.require(
                len(answer) == 2
                and _index(answer[0], n)
                and answer[1] in task["proof"],
                "质证答案无法提交",
            )
            from manor.novel.library import evaluate

            pairs = [
                [i, uid]
                for i, uid in product(range(n), task["proof"])
                if evaluate(task, [i, uid])
            ]
            self.require(len(pairs) == 1, "存在零个或多个能提交成功的质证组合")
            criteria = CROSS_RULES.get((self.index, self.where))
            if criteria:
                independently_found = matching_pairs(task, self.scenes, criteria)
                self.require(
                    pairs == independently_found, "复核过的证词或反证已变化，请重新审阅"
                )
            else:
                self.warn(False, "待核实自然语言质证反例")
            self.cross_info[self.where] = dict(
                tested=n * len(task["proof"]),
                accepted=len(pairs),
                reviewed=bool(criteria),
            )
        elif kind == "route":
            n = len(task["places"])
            self.options(task["places"], "路径地点", 2)
            if not self.require(
                2 <= len(answer) <= n
                and len(set(answer)) == len(answer)
                and all(_index(i, n) for i in answer),
                "路径答案非法",
            ):
                return cast
            edges = task["edges"]
            if not self.require(
                all(
                    len(edge) == 2
                    and edge[0] != edge[1]
                    and all(_index(i, n) for i in edge)
                    for edge in edges
                ),
                "路径边非法",
            ):
                return cast
            self.require(
                len(edges) == len({tuple(sorted(edge)) for edge in edges}), "路径边重复"
            )
            possible, capped = routes(n, edges, answer[0], answer[-1])
            self.require(tuple(answer) in possible, "答案不能沿实际连线行走")
            same = sum(len(r) == len(answer) for r in possible)
            self.route_info[self.where] = dict(
                simple_paths=len(possible), same_length=same, truncated=capped
            )
            criteria = PATH_RULES.get((self.index, self.where))
            if criteria:
                solutions = constrained_routes(task, criteria)
                self.route_info[self.where]["legal"] = len(solutions)
                self.require(
                    solutions == [tuple(answer)], "按玩家可见限制不能唯一得到所存路线"
                )
            else:
                self.warn(
                    len(possible) == 1 and not capped,
                    f"图中有 {same} 条等长路线，须独立核验题面限制",
                )
        elif kind == "artifact":
            self.require(_strings([task["model"]]), "物证模型标识为空")
            self.require(
                len(task["questions"]) == len(answer), "物证问题与回答数量不符"
            )
            for q, ind in zip(task["questions"], answer):
                self.options(q["options"], "物证辨认项", 2)
                self.require(_index(ind, len(q["options"])), "物证辨认索引越界")
        elif kind == "choice":
            self.options(task["options"], "抉择", 2, 3)
            self.require(answer is None, "抉择不应预设正解")
            self.require(
                task["flag"] in {"mercy", "truth", "watch", "power"}, "抉择影响范围非法"
            )
            self.flags.add(task["flag"])
            delta = task["delta"]
            self.require(
                len(delta) == len(task["options"]) == len(task["replies"]),
                "选项、影响与反馈数量不匹配",
            )
            self.require(
                all(type(v) is int and -1 <= v <= 1 for v in delta)
                and len(set(delta)) > 1,
                "抉择无差异或效果越界",
            )
            if self.index in (3, 8) and task["flag"] == FLAGS[self.index]:
                self.require({1, -1} <= set(delta), "缺少正、负两条路线")
            replies = set()
            for script in task["replies"]:
                cast.update(self.script(script, room))
                replies.add("".join(beat[1] for beat in script))
            self.require(
                "" not in replies and len(replies) == len(delta), "抉择反馈为空或相同"
            )
        else:
            self.require(False, f"未知任务类型 {kind}")
        return cast

    def scene(self, scene):
        uid, room = scene["id"], scene["room"]
        self.where = uid
        if not self.require(
            isinstance(uid, str)
            and re.fullmatch(r"[a-z0-9]+", uid)
            and uid not in self.scenes,
            "场次 ID 非法或重复",
        ):
            return
        self.require(room in ROOMS[self.index - 1] and len(room) == 1, "不属于本章房间")
        self.require(
            isinstance(scene.get("optional", False), bool), "optional 类型错误"
        )
        target = scene.get("target", "")
        self.require(
            target in ACTORS
            or target in {"door", ""}
            or room in TARGETS.get(target, ""),
            "目标与房间不匹配",
        )
        need = scene["after"]
        if not self.require(
            _strings(need) and set(need) <= self.scenes.keys(),
            "依赖有不存在或尚未定义的场次",
        ):
            return
        earlier = set(need).union(*(self.ancestors[i] for i in need))
        if not scene.get("optional"):
            self.require(earlier <= self.core, "必做场次依赖选做")
            self.core.add(uid)
        self.scenes[uid] = scene
        self.ancestors[uid] = earlier
        clue = scene["clue"]
        for field_name, value in (
            ("场名", scene["name"]),
            ("调查提示", scene["hint"]),
            ("材料名", clue["name"]),
            ("材料原文", clue["text"]),
            ("来源", clue["source"]),
        ):
            self.require(_strings([value]), f"{field_name} 为空")
            self.scan(value)
        cast = self.script(scene["before"], room) | self.script(
            scene["after_lines"], room
        )
        if target in ACTORS and target not in {"detective", "host"}:
            self.roles[target].add(room)
            cast.add(target)
            self.require(
                not (self.index >= 6 and target == "merchant"), "九点之后固定要求商人"
            )
        if scene.get("task"):
            cast.update(self.puzzle(scene["task"], earlier, room))
        self.require(len(cast) <= 2, "同场额外人物超过两人")

    def board(self):
        self.where = "board"
        data = self.data["caseboard"]
        choices = data["options"]
        self.options(choices, "结论", 4, 4)
        self.require(_index(data["answer"], len(choices)), "结论下标越界")
        self.require(
            _strings([data[k] for k in ("why", "hint", "question")]),
            "缺少题面、说明或提示",
        )
        self.scan(data["hint"])
        self.scan(data["question"])
        self.scan(data["why"])
        proofs = data["proof"]
        self.require(len(proofs) >= 2, "结论少于两组证据")
        unique = set()
        for proof in proofs:
            self.require(
                _strings(proof) and len(proof) >= 2 and len(proof) == len(set(proof)),
                "章末材料数量或引用不符",
            )
            self.require(set(proof) <= self.scenes.keys(), "章末引用未知证据")
            ids = frozenset(proof)
            self.require(ids not in unique, "两套证据仅顺序不同")
            self.warn(
                not any(ids < x or x < ids for x in unique),
                "一组证明完全包含另一组，核实额外证物必要性",
            )
            unique.add(ids)
        self.require(
            any(group <= self.core for group in unique), "放弃所有支线后无法完成章末"
        )
        from manor.novel.library import board, evaluate

        puzzle = board(self.data)
        accepted = set()
        tested = 0
        for size in sorted({len(p) for p in proofs}):
            for proof in combinations(self.scenes, size):
                for option in range(len(choices)):
                    tested += 1
                    if evaluate(puzzle, {"option": option, "proof": list(proof)}):
                        accepted.add((option, frozenset(proof)))
        self.require(
            accepted == {(data["answer"], ids) for ids in unique},
            "章末允许提交的证据与作者组合不符",
        )
        if self.index in BOARD_READINGS:
            self.require(
                accepted == infer_board(self.index, choices, self.scenes),
                "章末能提交成功的组合与逐条核实的材料不符",
            )
        else:
            self.warn(False, "待独立核对章末理由")
        self.board_info = dict(
            tested=tested,
            accepted=len(accepted),
            reviewed=self.index in BOARD_READINGS,
            without_side_cases=sum(ids <= self.core for _, ids in accepted),
        )
        for role, rooms in self.roles.items():
            self.warn(len(rooms) == 1, f"{role} 出现在 {sorted(rooms)}，需要行程依据")
        flag = FLAGS.get(self.index)
        self.require(flag is None or flag in self.flags, f"缺少 {flag} 抉择")
        self.warn(self.kinds["choice"] > 0, "缺少两难抉择")
        self.warn(self.kinds["cross"] >= 2, "质证不足两次")
        self.warn(
            len(set(self.kinds) - {"choice", "cross"}) >= 3, "非质证谜题种类不足三种"
        )
        self.warn(len(self.scenes) - len(self.core) >= 2, "可选调查不足两场")
        self.warn(
            10 <= len(self.scenes.keys() - {"object"}) <= 13,
            "剧本场次不在 10–13 建议范围",
        )
        self.require(
            {s["room"] for s in self.scenes.values()} == set(ROOMS[self.index - 1]),
            "本章房间未全部投入调查",
        )

    def graph(self):
        """Enumerate distinct reachable scene-completion sets, not action orders."""
        states = {frozenset()}
        seen = set()
        stack = list(states)
        max_ready = 0
        while stack and len(states) <= 40000:
            known = stack.pop()
            ready = [
                k
                for k, prev in self.ancestors.items()
                if k not in known and prev <= known
            ]
            max_ready = max(max_ready, len(ready))
            seen.update(ready)
            if not ready:
                self.require(self.core <= known, "必做未完成就无合法调查")
            for uid in ready:
                nxt = known | {uid}
                if nxt not in states:
                    states.add(nxt)
                    stack.append(nxt)
        self.require(
            not stack and self.core in states and seen == self.scenes.keys(),
            "场次覆盖不完整或图状态超限",
        )
        self.warn(max_ready >= 2, "没有并行开放的调查")
        return {
            "states": len(states),
            "max_ready": max_ready,
            "board_ready_sets": sum(self.core <= known for known in states),
        }

    def run(self):
        d = self.data
        self.require(d["title"] == TITLES[self.index - 1], "章节标题不匹配")
        for key in ("teaser", "objective"):
            self.require(_strings([d[key]]), f"{key} 为空")
            self.scan(d[key])
        self.script(d["opening"])
        for scene in d["scenes"]:
            self.scene(scene)
        self.where = "closing"
        self.script(d["closing"])
        self.board()
        graph = self.graph()
        sizes = [han(t) for _, t in self.dialogue]
        for where, text in self.dialogue:
            if han(text) > 75:
                self.review.append(f"{where} · 台词 {han(text)} 汉字，建议分镜")
        return dict(
            chapter=self.index,
            title=d["title"],
            scenes=len(self.scenes),
            mandatory=len(self.core),
            graph=graph,
            tasks=dict(self.kinds),
            distinct_prompts=len(self.unique_tasks),
            avg_line_han=round(sum(sizes) / max(1, len(sizes)), 1),
            routes=self.route_info,
            crosses=self.cross_info,
            board=self.board_info,
            errors=self.errors,
            review=sorted(set(self.review)),
        )


@lru_cache(maxsize=8)
def load(index):
    return importlib.import_module(f"manor.novel.ch{index:02}").CHAPTER


def validate_public(view: dict):
    """No private task solutions in a projected, still unsolved puzzle."""

    def inspect(value):
        if isinstance(value, dict):
            forbidden = {
                "answer",
                "solution",
                "correct",
                "expected",
                "why",
                "delta",
                "replies",
                "flag",
            } & value.keys()
            if forbidden:
                raise AssertionError(f"未解题投影暴露隐藏字段 {sorted(forbidden)}")
            for v in value.values():
                inspect(v)
        elif isinstance(value, list):
            for v in value:
                inspect(v)

    ch = view["chronicle"]
    inspect(ch.get("final"))
    task = ch["task"]
    if not task:
        return
    inspect(task)
    if task["kind"] == "board" and "proof" in task:
        raise AssertionError("章末公开了证据组合")
    if task["kind"] == "cross":
        assert set(task["proof"]) <= {c["id"] for c in task["artifacts"]}


# Only published navigation links, never the renderer coordinates.
LINKS = "HS HB HR HM HG HD HC BK KD RY YW WG CI CA CT CM".split()


def path(source, target):
    queue = deque([(source,)])
    found = {source}
    while queue:
        route = queue.popleft()
        if route[-1] == target:
            return route[1:]
        for a, b in LINKS:
            nxt = b if a == route[-1] else a if b == route[-1] else None
            if nxt and nxt not in found:
                queue.append(route + (nxt,))
                found.add(nxt)
    raise AssertionError(f"Unreachable room {source} → {target}")


def next_command(view, optional):
    """Choose a lead using only what the UI publishes. Do not bypass the map."""
    ch = view["chronicle"]
    available = {row["id"] for row in view["actions"]}
    if ch.get("task"):
        assert available == {"solve"}, available
        return "solve"
    for special in ("advance", "strategy", "summation"):
        if special in available:
            return special
    leads = [
        x for x in ch["leads"] if not x["done"] and (optional or not x["optional"])
    ]
    if leads:
        # Clear optional objectives early if instructed to seek them on this path.
        lead = min(
            leads,
            key=lambda x: (
                not x["optional"],
                len(path(view["room"], x["room"])),
                x["id"],
            ),
        )
        walk = path(view["room"], lead["room"])
        cmd = "move:" + walk[0] if walk else "visit:" + lead["id"]
    elif "board" in available:
        cmd = "board"
    else:
        if ch.get("final") and view["room"] != "H":
            cmd = "move:" + path(view["room"], "H")[0]
        else:
            raise AssertionError(
                f"No published lead for {view['chapter']}: {available}"
            )
    assert cmd in available, (cmd, available)
    return cmd


def task_input(frame, alternate=False):
    """Private fixture answers; the client never receives a copied answer key."""
    chapter = frame["chapter"]
    task = frame["chronicle"]["task"]
    kind = task["kind"]
    if kind == "artifact":
        from manor.novel.artifacts import ARTIFACTS

        return list(ARTIFACTS[chapter]["task"]["answer"])
    if kind == "board":
        board = load(chapter)["caseboard"]
        available = {artifact["id"] for artifact in task["artifacts"]}
        proofs = [p for p in board["proof"] if set(p) <= available]
        assert proofs, "No available proof set"
        return {"option": board["answer"], "proof": proofs[-1 if alternate else 0]}
    task_id = task.get("id", "").rsplit(":", 1)[-1]
    if task_id in {"strategy", "@strategy"}:
        return 0
    raw = next(
        s["task"]
        for s in load(chapter)["scenes"]
        if s.get("task") and s["id"] == task_id
    )
    if kind == "choice":
        delta = raw["delta"]
        return delta.index((min if alternate else max)(delta))
    return list(raw["answer"])


def final_input(frame, alternate=False):
    """One coherent theory from the public hearing. Never put it into the displayed state."""
    trial = frame["chronicle"]["final"]
    wanted = (
        "作家",
        "托盘交接",
        "重复签领",
        "16:50",
        "编号追偿" if alternate else "隐去后人",
    )
    answers = []
    for question, fragment in zip(trial["questions"], wanted, strict=True):
        matches = [i for i, text in enumerate(question["options"]) if fragment in text]
        assert len(matches) == 1, (question["title"], matches)
        answers.append(matches[0])
    proof = [
        "c2:handoff",
        "c8:grip" if alternate else "c8:object",
        "c8:signal",
        "c7:receipt" if alternate else "c7:pairs",
        "c5:call" if alternate else "c1:exam",
    ]
    for group, chosen in zip(trial["groups"], proof, strict=True):
        ids = {e["id"] for e in group["entries"]}
        assert chosen in ids and len(ids) > 1, (group["title"], ids)
    return {"answers": answers, "proof": proof}


def projection_text(view, alternate=False):
    """Subset explicitly presented by dialogue and puzzle controls, exactly once.

    Do not assume that a player reads hints, opens files, presses statements,
    reads old records, or listens to alternative branches.
    """
    ch = view["chronicle"]
    if view["revision"] == 0 or view["history"][-1]["action"] == "advance":
        yield "teaser", ch["teaser"]
        yield "goals", ch["objective"]
    for beat in ch.get("beats", ()):
        yield "beats", beat["text"]
    task = ch.get("task")
    if task:
        yield "prompt", task["prompt"]
        for group in ("items", "left", "right", "lines", "options", "places", "labels"):
            for label in task.get(group, ()):
                if isinstance(label, str):
                    yield "options", label
        for question in task.get("questions", ()):
            yield "prompt", question["label"]
            for option in question["options"]:
                yield "options", option
    if view.get("ending"):
        yield "ending", view["ending"]["text"]
    trial = ch.get("final")
    if trial:
        for group in trial["groups"]:
            yield "prompt", group["title"]
        picked = final_input(view, alternate)["answers"]
        for question, idx in zip(trial["questions"], picked, strict=True):
            yield "prompt", question["title"]
            yield "options", question["options"][idx]


def check_projection(frame, optional, *, loopback_fixture=False):
    """Compare visibility to authored prerequisites, with no lookahead in navigation."""
    validate_public(frame)
    n = frame["chapter"]
    data = load(n)
    ch = frame["chronicle"]
    done = {item["id"] for item in ch["artifacts"]}
    if ch["task"]:
        task = ch["task"]
        assert task["artifacts"] == ch["artifacts"]
        if task["attempts"] == 0 and frame["history"][-1]["action"].startswith(
            "visit:"
        ):
            assert task["intro"] == ch["beats"], "重读与初次调查的发言不同"
    evidence = frame["evidence"]
    assert len(evidence) == len({item["id"] for item in evidence})
    assert done == {e["id"].split(":", 1)[1] for e in evidence if e["chapter"] == n}
    assert all(e["chapter"] <= n for e in evidence)
    assert all(
        h["chapter"] <= n and h["revision"] <= frame["revision"]
        for h in frame["history"]
    )
    allowed = {"local", "online"} if loopback_fixture else {"local", "offline"}
    assert all(h["source"] in allowed for h in frame["history"])
    for beat in ch["beats"]:
        who = beat["speaker"]
        assert who in {"host", "detective", "narrator", *frame["actors"]}, (
            n,
            who,
            frame["room"],
        )
    unlocked = {s["id"] for s in data["scenes"] if set(s["after"]) <= done}
    assert unlocked | {"object"} == {lead["id"] for lead in ch["leads"]}
    assert done == {lead["id"] for lead in ch["leads"] if lead["done"]}
    if frame.get("reviewing"):
        assert not frame["actions"], "回看中不得改变案件"
    elif ch["phase"] == "investigate":
        visitable = {
            "visit:" + lead["id"]
            for lead in ch["leads"]
            if not lead["done"] and lead["room"] == frame["room"]
        }
        actions = {a["id"] for a in frame["actions"]}
        assert visitable == {a for a in actions if a.startswith("visit:")}
        assert ("board" in actions) == (ch["done"] == ch["total"])
    if ch["phase"] in {"interval", "final", "strategy"}:
        wanted = {s["id"] for s in data["scenes"] if optional or not s["optional"]}
        assert wanted | {"object"} == done, (n, wanted ^ done)


def probe_nine(run, alternate):
    """Play all published plans on private save copies, outside the text sample."""
    from manor.game import Game

    before = run.view()
    saved = run.dump()
    assert len(before["chronicle"]["task"]["options"]) == 3
    results = []
    for choice in range(3):
        trial = Game.restore(saved)
        trial.act("solve", {"answer": choice})
        view = trial.view()
        validate_public(view)
        assert view["time"] == 180
        assert view["ledger_rescued"] == (choice != 0)
        fatal = alternate and choice == 1
        if fatal:
            assert view["ending"]["id"] == "F6" and not view["actions"]
        else:
            assert not view["ending"] and view["chronicle"]["phase"] == "interval"
            outcome = view["chronicle"]["effects"][-1]
            assert ("商人遇害" in outcome) == (alternate and choice == 2)
            assert ("商人平安" in outcome) != (alternate and choice == 2)
        results.append(
            {
                "option": choice,
                "ledger": view["ledger_rescued"],
                "ended": (view["ending"] or {}).get("id"),
                "merchant": None if fatal else ("商人平安" in outcome),
            }
        )
    assert run.view() == before
    return results


def probe_hearing(run, alternate):
    """Verify false accusation and revision paths without altering the main run."""
    from manor.game import Game

    before = run.view()
    saved = run.dump()
    wrong = final_input(before, alternate)
    wrong["answers"][0] = 0
    trial = Game.restore(saved)
    trial.act("summation", wrong)
    assert trial.view()["ending"]["id"] == "F3"
    weak = final_input(before, alternate)
    weak["proof"][0] = "c1:pipe"
    assert weak["proof"][0] in {
        item["id"] for item in before["chronicle"]["final"]["groups"][0]["entries"]
    }
    trial = Game.restore(saved)
    trial.act("summation", weak)
    review = trial.view()
    validate_public(review)
    assert not review["ending"] and review["chronicle"]["notice"]
    assert review["chronicle"]["final"] == before["chronicle"]["final"]
    recovered = Game.restore(trial.dump())
    recovered.act("summation", final_input(review, alternate))
    assert recovered.view()["ending"]["id"] == "F1"
    trial.act("summation", weak)
    missed = trial.view()["ending"]["id"]
    assert missed == ("F4" if alternate else "F5")
    assert run.view() == before
    return {"wrong_suspect": "F3", "after_revision": "F1", "twice_insufficient": missed}


def route_report(*, optional=False, alternate=False, through=8):
    """Run a fresh offline game by published actions alone. Never enable timing."""
    from manor.game import Game
    from manor.event_rules import RuleSource

    run = Game.new(campaign=True)
    local = RuleSource()
    assert not local.ready and not local.requested
    words = Exposure()
    movements = Counter()
    completed = []
    branches = []
    probes = {}
    visible_lines = 0
    visited_rooms = set()
    prior = 0
    for _ in range(800):
        frame = run.view()
        n = frame["chapter"]
        ch = frame["chronicle"]
        check_projection(frame, optional)
        visited_rooms.add(frame["room"])
        visible_lines += len(ch["beats"])
        for name, text in projection_text(frame, alternate):
            words.show(n, name, text)
        for item in frame["evidence"][prior:]:
            words.show(n, "material", item["text"])
        prior = len(frame["evidence"])
        if frame["ending"] or (n >= through and ch["phase"] == "interval"):
            break
        command = next_command(frame, optional)
        params = {}
        if command == "solve":
            task = ch["task"]
            if task["id"].endswith(":@strategy"):
                probes["nine"] = probe_nine(run, alternate)
            answer = task_input(frame, alternate)
            params = {"answer": answer}
            words.decision(n, task.get("id") or task["title"], task["kind"])
            if task["kind"] == "choice":
                branches.append([n, task.get("id"), answer])
        elif command.startswith("visit:"):
            completed.append((n, command.split(":")[1]))
            action = next(a for a in frame["actions"] if a["id"] == command)
            words.show(n, "lead", action["description"])
        elif command.startswith("move:"):
            movements[n] += 1
        elif command == "summation":
            probes["hearing"] = probe_hearing(run, alternate)
            params = final_input(frame, alternate)
            words.decision(n, "summation", "summation")
        run.act(command, params, local)
        assert run.revision == frame["revision"] + 1
        if command.startswith("move:"):
            assert run.moment == frame["time"] and run.room == command[5:]
        if command == "solve":
            post = run.view()["chronicle"]["task"]
            assert not post or not post.get("attempts"), (n, task["title"])
        if command == "summation":
            assert run.view()["ending"]["id"] in {"F1", "F2", "F7", "F8", "F9"}
    else:
        raise AssertionError("No decision boundary after 800 actions")
    report = words.report(
        "离线流程投影的对白、必经调查说明、题面、选项与自动弹出的材料。未累计转盘未选刻度、提示、重看、可选追问。投影不等于读完。"
    )
    expected = sum(
        1 + sum(optional or not scene["optional"] for scene in load(i)["scenes"])
        for i in range(1, n + 1)
    )
    assert len(completed) == len(set(completed)) == expected
    if through == 8:
        assert n == 8 and len(visited_rooms) == 14
    report.update(
        optional=optional,
        alternate=alternate,
        distinct_scenes=len(set(completed)),
        visited_rooms=sorted(visited_rooms),
        movements=dict(movements),
        presented_beats=visible_lines,
        choices=branches,
        private_probes_excluded_from_counts=probes,
        last_chapter=n,
        ending=(frame["ending"] or {}).get("id"),
        phase=ch["phase"],
    )
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--partial",
        action="store_true",
        help="Inspect available completed chapters while writing",
    )
    parser.add_argument("--out", type=Path)
    parser.add_argument(
        "--routes", action="store_true", help="Exercise fresh offline campaigns only"
    )
    parser.add_argument("--chapter", nargs="*", type=int, choices=range(1, 9))
    args = parser.parse_args()
    result = []
    missing = []
    phrases = defaultdict(list)
    for index in args.chapter or range(1, 9):
        if not (NOVEL / f"ch{index:02}.py").exists():
            missing.append(index)
            continue
        try:
            from manor.novel.artifacts import ARTIFACTS

            raw = load(index)
            if args.partial and not raw.get("caseboard"):
                missing.append(index)
                continue
            obj = ARTIFACTS[index]
            scenes = raw["scenes"]
            if any(s["id"] == obj["id"] for s in scenes):
                raise ValueError("物证台 ID 与作者场次冲突")
            scenes = [*scenes, obj]
            audit = Audit(index, dict(raw, scenes=scenes))
            report = audit.run()
            for scene, text in audit.dialogue:
                if han(text) >= 18:
                    phrases[text].append(f"{index}/{scene}")
        except SyntaxError as e:
            if args.partial and ("not closed" in str(e) or "never closed" in str(e)):
                missing.append(index)
                continue
            report = dict(chapter=index, errors=[f"{type(e).__name__} · {e}"])
        except Exception as e:
            report = dict(chapter=index, errors=[f"{type(e).__name__} · {e}"])
        print(json.dumps(report, ensure_ascii=False))
        result.append(report)
    duplicates = [ids for ids in phrases.values() if len(ids) > 1]
    notes = dict(
        missing=missing,
        exact_repeated_lines=duplicates,
        scope="章节数据结构、依赖图和提交组合。质证按逐题复核的直接矛盾登记，路线按玩家题面复算。程序不能自动证明自然语言唯一解，也不测真人时长。",
    )
    if result and not any(r["errors"] for r in result):
        crosses = [c for r in result for c in r["crosses"].values()]
        paths = [p for r in result for p in r["routes"].values()]
        notes["totals"] = {
            "scenes": sum(r["scenes"] for r in result),
            "mandatory": sum(r["mandatory"] for r in result),
            "chapter_states": sum(r["graph"]["states"] for r in result),
            "board_combinations": sum(r["board"]["tested"] for r in result),
            "accepted_board_combinations": sum(r["board"]["accepted"] for r in result),
            "cross_pairs": sum(c["tested"] for c in crosses),
            "accepted_cross_pairs": sum(c["accepted"] for c in crosses),
            "simple_paths": sum(p["simple_paths"] for p in paths),
            "legal_paths": sum(p.get("legal", 0) for p in paths),
        }
    print(json.dumps(notes, ensure_ascii=False))
    if args.routes and not missing and not any(r["errors"] for r in result):
        reports = []
        for option in (False, True):
            for choice in (False, True):
                report = route_report(optional=option, alternate=choice)
                reports.append(report)
                print(json.dumps(report, ensure_ascii=False))
        notes["routes"] = reports
    if args.out:
        args.out.parent.mkdir(parents=True, exist_ok=True)
        args.out.write_text(
            json.dumps(dict(**notes, results=result), ensure_ascii=False, indent=2),
            encoding="utf-8",
        )
    if (missing and not args.partial) or any(report["errors"] for report in result):
        raise SystemExit(1)


if __name__ == "__main__":
    main()
