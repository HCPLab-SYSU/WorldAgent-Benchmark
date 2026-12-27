"""Compile optional, local long-edition investigations from plain JSON data.

Only the ordinary scene reader and built-in puzzle checker consume the result.
No dynamic imports, external assets, rule patches or callbacks are supplied by
the author. Nothing in the returned graph points back into the base scripts.
"""

from __future__ import annotations

import json
import re
import unicodedata

from ..kernel import PEOPLE, ROOMS
from . import library


SCHEMA = "manor.chronicle/1"
MAX_PACK = 24 * 1024
_SUCCESS = {"F1", "F7", "F8", "F9"}
_FINALE_CAST = {"narrator", "detective", "doctor", "butler", "pianist"}
_PROPS = {
    "desk": "S", "lamp": "H", "hook": "MG", "generator": "R",
    "gate": "G", "clue": "KDYWCIAT",
}
_PUZZLES = {
    "select": {"items"}, "order": {"items"},
    "pair": {"left", "right"}, "dial": {"labels", "wheels"},
}
# Editorial guardrails for explicit verdicts. Free-form prose still needs a
# human reading. In particular, these checks are never used to decide a case.
_CLAIM = re.compile(
    r"真凶|凶手|杀人犯|下毒者|投毒者|换杯者|谁杀了|"
    r"(?:调换|偷换|换掉|替换|换)(?:了|过)?(?:那只|这只)?药杯|"
    r"商人(?:已经|早已|终于|仍然|还)?(?:遇害|获救|死亡|丧命|死了|活着|得救)|"
    r"原账(?:已经|早已|终于|被)?(?:烧毁|烧掉|救出|获救|保住|焚毁)"
)


def _check(condition, reason):
    if not condition:
        raise ValueError("长卷支线 · " + reason)


def _fields(obj, keys, where):
    _check(type(obj) is dict and obj.keys() == keys, where + "缺字段或带有不支持的字段。")


def _text(value, length, where):
    _check(type(value) is str and 0 < len(value) <= length and value.strip(),
           f"{where}须为 1 至 {length} 字的纯文本。")
    normalized = unicodedata.normalize("NFKC", value)
    _check(not any(c in "<>" or unicodedata.category(c).startswith("C") for c in normalized),
           where + "不能含标记或控制字符。")
    compact = "".join(normalized.lower().split())
    _check(not re.search(r"://|javascript:|vbscript:|data:|file:", compact),
           where + "不能包含链接或脚本地址。")
    _check(not _CLAIM.search(compact), where + "不能替主案下结论。")
    return compact


def _list(value, lo, hi, where):
    _check(type(value) is list and lo <= len(value) <= hi,
           f"{where}须为含 {lo} 至 {hi} 项的数组。")


def _labels(value, lo, hi, length, where):
    _list(value, lo, hi, where)
    labels = [_text(text, length, where) for text in value]
    _check(len(set(labels)) == len(labels), where + "有重复项。")


def _beats(lines, cast, where, minimum=1):
    _list(lines, minimum, 16, where)
    styles = (library.MOODS, library.GESTURES, library.SHOTS)
    result = []
    for i, line in enumerate(lines, 1):
        pos = f"{where}第 {i} 句"
        _list(line, 2, 5, pos)
        _check(type(line[0]) is str and line[0] in cast, pos + "的说话人不在现场。")
        _text(line[1], 90, pos)
        for value, allowed in zip(line[2:], styles):
            _check(type(value) is str and value in allowed, pos + "的表情、动作或镜头不符。")
        result.append(tuple(line))
    return result


def _task(task, where):
    if task is None:
        return None
    _check(type(task) is dict and type(task.get("kind")) is str and task["kind"] in _PUZZLES,
           where + "只接受 select、order、pair、dial 或 null。")
    kind = task["kind"]
    _fields(task, _PUZZLES[kind] | {"kind", "title", "prompt", "answer", "hints", "why"}, where)
    _text(task["title"], 30, where + "题名")
    _text(task["prompt"], 220, where + "题面")
    _text(task["why"], 150, where + "解答说明")
    _labels(task["hints"], 2, 3, 100, where + "提示")
    answer = task["answer"]
    _check(type(answer) is list and all(type(a) is int for a in answer),
           where + "答案须为从零开始的整数下标数组。")
    if kind == "dial":
        labels, wheels = task["labels"], task["wheels"]
        _labels(labels, 1, 5, 24, where + "转盘名")
        _list(wheels, len(labels), len(labels), where + "转盘")
        _check(len(answer) == len(labels), where + "须给每个转盘各选一项。")
        for wheel, index in zip(wheels, answer):
            _labels(wheel, 3, 12, 40, where + "转盘刻度")
            _check(0 <= index < len(wheel), where + "转盘下标越界。")
        return task

    items = task["left" if kind == "pair" else "items"]
    _labels(items, 5 if kind == "select" else 4, 10, 90, where + "选项")
    n = len(items)
    if kind == "pair":
        _labels(task["right"], n, n, 90, where + "右栏")
    if kind == "select":
        _check(0 < len(set(answer)) == len(answer) < n and all(0 <= a < n for a in answer),
               where + "多选答案须无重复、未越界，且至少留一个干扰项。")
    else:
        order = list(range(n))
        _check(sorted(answer) == order and answer != order, where + "须使用完整且已打乱的排列。")
    return task


def _locations(script):
    positions = dict(PEOPLE)
    for scene in reversed(script["scenes"]):
        for actor in library.characters(scene):
            positions[actor] = scene["room"]
    return positions


def _scene(node, locations, where):
    n, room, target = node["chapter"], node["room"], node["target"]
    _check(type(room) is str and room in ROOMS, where + "没有这个房间。")
    actors = {p for p, location in locations.items() if location == room}
    actors -= {"detective", "host"}
    if n >= 6:
        actors.discard("merchant")
    _check(type(target) is str and (target in ("", "door") or target in actors
                                   or room in _PROPS.get(target, "")),
           where + "目标不属于本章这间房里的物件或人物。")
    _text(node["name"], 30, where + "场名")
    _text(node["hint"], 90, where + "调查引导")
    clue = node["clue"]
    _fields(clue, {"name", "text", "source"}, where + "物证")
    _text(clue["name"], 30, where + "物证名")
    _text(clue["source"], 48, where + "来源")
    _text(clue["text"], 190, where + "物证说明")
    cast = actors | {"narrator"}
    before = _beats(node["before"], cast, where + "调查对白")
    after_lines = _beats(node["after_lines"], cast, where + "后续对白", 0)
    present = ({target} | {b[0] for b in before + after_lines}) & actors
    _check(len(present) <= 2, where + "最多可有两位现场人物。")
    same = f"c{n}:"
    return {
        "id": "x_" + node["id"], "room": room, "target": target,
        "name": node["name"], "hint": node["hint"], "optional": True,
        "after": [ref[len(same):] for ref in node["requires"] if ref.startswith(same)],
        "prior": [ref for ref in node["requires"] if not ref.startswith(same)],
        "before": before, "task": _task(node["task"], where + "谜题"),
        "after_lines": after_lines, "clue": clue,
    }


def _closing(end, ids):
    _fields(end, {"requires", "on", "title", "text", "beats"}, "尾声")
    required, on = end["requires"], end["on"]
    _list(required, len(ids), len(ids), "尾声前置")
    _check(all(type(ref) is str for ref in required) and set(required) == ids,
           "尾声须逐一列出本篇全部支线物证，不能改用主案材料。")
    _list(on, 1, len(_SUCCESS), "尾声触发")
    _check(all(type(key) is str and key in _SUCCESS for key in on) and len(set(on)) == len(on),
           "尾声仅可附在 F1、F7、F8、F9，不能指定或替换主案结局。")
    _text(end["title"], 28, "尾声标题")
    _text(end["text"], 110, "尾声摘要")
    _check(re.search(r"[一-鿿]", end["title"]), "尾声标题须含中文。")
    return {**end, "beats": _beats(end["beats"], _FINALE_CAST, "大厅尾声")}


def compile_pack(raw):
    """Validate a decoded JSON object and return isolated scenes and epilogue.

    Local dependencies use scene IDs. Cross-chapter prerequisites and the
    epilogue use global evidence IDs. Only the host can award those IDs.
    """
    _fields(raw, {"format", "id", "version", "title", "author", "nodes", "closing"}, "故事包")
    _check(raw["format"] == SCHEMA, "请使用 manor.chronicle/1 格式。")
    try:
        encoded = json.dumps(raw, ensure_ascii=False, separators=(",", ":"), allow_nan=False)
        _check(len(encoded.encode("utf-8")) <= MAX_PACK, "故事包不能超过 24 KiB。")
        # Detach even shared lists and dictionaries before adapting them.
        pack = json.loads(encoded)
    except (TypeError, UnicodeError, RecursionError, OverflowError) as exc:
        raise ValueError("长卷支线 · 无效的 UTF-8 JSON 数据。") from exc
    _check(type(pack["id"]) is str and re.fullmatch(r"[a-z][a-z0-9_-]{0,30}", pack["id"]),
           "包名请用小写英文开头，最多 31 位，可带数字、短横线或下划线。")
    _text(pack["version"], 18, "版本号")
    _check(re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", pack["version"]), "请用三段式版本号。")
    _text(pack["title"], 24, "篇名")
    _text(pack["author"], 48, "作者名")
    _list(pack["nodes"], 1, 8, "调查场次")

    chapters = range(1, 9)
    scripts = {n: library.chapter(n) for n in chapters}
    known = {f"c{n}:" + scene["id"] for n in chapters for scene in scripts[n]["scenes"]}
    pending = {n: [] for n in chapters}
    extra, names = set(), set()
    for i, node in enumerate(pack["nodes"], 1):
        where = f"第 {i} 个节点"
        _fields(node, {"id", "chapter", "room", "target", "name", "hint", "requires",
                       "before", "task", "after_lines", "clue"}, where)
        n, uid = node["chapter"], node["id"]
        _check(type(n) is int and n in chapters, where + "章号应为 1 至 8 的整数。")
        _check(len(pending[n]) < 2, f"第 {n} 章最多添加两个可选调查。")
        _check(type(uid) is str and re.fullmatch(r"[a-z][a-z0-9]{0,19}", uid),
               where + "标识符应为小写英文开头的 1 至 20 位字母或数字。")
        ref = f"c{n}:x_{uid}"
        _check(uid not in names and ref not in known, where + "标识符重复或与主案冲突。")
        names.add(uid)
        extra.add(ref)
        _labels(node["requires"], 0, 12, 36, where + "前置物证")
        pending[n].append((ref, node, where))

    # Process by chapter, then by dependency. Never mutate a base scene even
    # when the pack names a built-in material in its prerequisites.
    scenes = {n: [] for n in chapters}
    for n in chapters:
        locations = _locations(scripts[n])
        for _, node, where in pending[n]:
            for dep in node["requires"]:
                _check((dep in known or dep in extra) and int(dep[1]) <= n,
                       where + "引用了不存在或尚未到达的物证。")
        while pending[n]:
            ready = next((i for i, (_, node, _) in enumerate(pending[n])
                          if set(node["requires"]) <= known), None)
            _check(ready is not None, f"第 {n} 章的支线前置构成循环。")
            ref, node, where = pending[n].pop(ready)
            scenes[n].append(_scene(node, locations, where))
            known.add(ref)
    return {"scenes": scenes, "closing": _closing(pack["closing"], extra)}
