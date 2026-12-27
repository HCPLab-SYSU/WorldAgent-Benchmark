"""Authored narrative assets. Only the stage currently being played is projected."""

from __future__ import annotations

import hashlib
import json
from functools import lru_cache
from .artifacts import ARTIFACTS

STARTS = (0, 40, 80, 120, 150, 180, 230, 280)
ENTRIES = ("H", "K", "G", "D", "M", "R", "T", "S")
MOODS = ("neutral", "urgent", "soft", "sad", "guarded", "angry", "relieved")
GESTURES = (
    "none",
    "point",
    "read",
    "offer",
    "refuse",
    "think",
    "nod",
    "turn",
    "inspect",
    "write",
    "hold",
    "startle",
)
SHOTS = ("wide", "two", "close", "detail", "over")


@lru_cache(maxsize=8)
def chapter(number):
    # Explicit imports make PyInstaller include only approved, versioned scripts.
    if number == 1:
        from .ch01 import CHAPTER
    elif number == 2:
        from .ch02 import CHAPTER
    elif number == 3:
        from .ch03 import CHAPTER
    elif number == 4:
        from .ch04 import CHAPTER
    elif number == 5:
        from .ch05 import CHAPTER
    elif number == 6:
        from .ch06 import CHAPTER
    elif number == 7:
        from .ch07 import CHAPTER
    elif number == 8:
        from .ch08 import CHAPTER
    else:
        raise ValueError("无效章节")
    if any(s["id"] == "object" for s in CHAPTER["scenes"]):
        raise ValueError("保留的物证台编号已被使用")
    return {**CHAPTER, "scenes": [*CHAPTER["scenes"], ARTIFACTS[number]]}


@lru_cache(maxsize=8)
def stamp(number):
    return hashlib.sha256(
        json.dumps(chapter(number), sort_keys=True, ensure_ascii=False).encode()
    ).hexdigest()


def beat(line, idx=0, target=""):
    speaker, text, *rest = line
    mood = rest[0] if rest else "neutral"
    gesture = rest[1] if len(rest) > 1 else "none"
    shot = (
        rest[2]
        if len(rest) > 2
        else (
            "wide"
            if idx == 0
            else "detail"
            if speaker == "narrator" and target
            else ("two", "close", "over", "two")[idx % 4]
        )
    )
    return dict(
        speaker=speaker, text=text, mood=mood, gesture=gesture, shot=shot, target=target
    )


def lines(seq, target=""):
    return [beat(line, i, target) for i, line in enumerate(seq)]


def board(data):
    b = data["caseboard"]
    return {
        **b,
        "kind": "board",
        "title": "提交本章推论 · " + data["title"],
        "prompt": b["question"],
        "hints": [
            b["hint"],
            "只选择一条完整论证需要的材料。选择数量为："
            + " 或 ".join(map(str, sorted({len(p) for p in b["proof"]})))
            + "。",
        ],
    }


def characters(scene):
    """Participants seen in this scene, including reactions following a choice."""
    speaking = [*scene["before"], *scene["after_lines"]]
    for reply in (scene.get("task") or {}).get("replies", []):
        speaking.extend(reply)
    names = {b[0] for b in speaking}
    from ..kernel import PEOPLE

    if scene.get("target") in PEOPLE:
        names.add(scene["target"])
    return sorted(names - {"narrator", "detective", "host"})


def public_task(raw, task_id, evidence, intro, attempts):
    if not raw:
        return None
    allowed = (
        "kind",
        "title",
        "prompt",
        "hints",
        "options",
        "labels",
        "wheels",
        "left",
        "right",
        "items",
        "edges",
        "places",
        "press",
        "lines",
        "questions",
        "model",
    )
    public = {k: raw[k] for k in allowed if k in raw}
    if raw["kind"] == "cross":
        public["proof"] = raw["proof"]
    if raw["kind"] == "board":
        public["proofSizes"] = sorted({len(p) for p in raw["proof"]})
    if raw["kind"] == "route":
        public["start"], public["end"] = raw["answer"][0], raw["answer"][-1]
    public.update(id=task_id, artifacts=evidence, intro=intro, attempts=attempts)
    return public


def index(value, count):
    if type(value) is not int or not (0 <= value < count):
        raise ValueError("选项超出本次调查的范围")


def evaluate(task, answer):
    """Validate answer shape before judging. Never infer missing choices."""
    kind = task["kind"]
    if kind == "choice":
        index(answer, len(task["options"]))
        return True
    if kind == "board":
        if not isinstance(answer, dict) or set(answer) != {"option", "proof"}:
            raise ValueError("请同时提交推论与证据")
        index(answer["option"], len(task["options"]))
        proof = answer["proof"]
        if (
            type(proof) is not list
            or not all(type(k) is str for k in proof)
            or len(proof) != len(set(proof))
        ):
            raise ValueError("请核对举证材料")
        return answer["option"] == task["answer"] and any(
            set(p) == set(proof) for p in task["proof"]
        )
    if not isinstance(answer, list) or len(answer) > 64:
        raise ValueError("需要完整的现场推演")
    if kind == "cross":
        if len(answer) != 2 or answer[1] not in task["proof"]:
            raise ValueError("请标出有疑点的一句，并选择相应材料")
        index(answer[0], len(task["lines"]))
    else:
        if not all(type(n) is int for n in answer):
            raise ValueError("请检查所选项目")
        if kind in ("select", "order", "route", "pair"):
            key = {
                "select": "items",
                "order": "items",
                "route": "places",
                "pair": "right",
            }[kind]
            for n in answer:
                index(n, len(task[key]))
            if len(answer) != len(set(answer)):
                raise ValueError("同一项不能重复使用")
        elif kind in ("dial", "artifact"):
            dims = task.get("wheels") or [q["options"] for q in task["questions"]]
            if len(answer) != len(dims):
                raise ValueError("仍有未核实的部分")
            for n, values in zip(answer, dims):
                index(n, len(values))
        else:
            raise ValueError("未发布的推理类型")
    if kind == "select":
        return set(answer) == set(task["answer"])
    return answer == list(task["answer"])


def advice(task, answer):
    kind = task["kind"]
    if kind == "board":
        if len(answer["proof"]) not in {len(x) for x in task["proof"]}:
            return "这组材料的数量与证明要求不符。剔除不能直接支持推论的旁证。"
        return "推论和依据还未互相印证。看看每项材料究竟证明了什么，有没有缺失的一环。"
    if kind == "cross":
        return "这份记录不能直接推翻选中的话。试着先追问那句证词，再对照原话。"
    if kind == "order":
        return "核对先后次序。先确定一件有绝对时间的事，再从它的前后寻找矛盾。"
    if kind == "route":
        return "重查起点、路口与禁行条件。看上去相邻的两处不一定直接连通。"
    if kind == "artifact":
        return "还有观察与实物不符。把物证翻过来，别把推测当成肉眼所见。"
    if kind == "pair":
        return "这几组对应关系不能同时成立。先从仅有一种解释的那项入手。"
    if kind == "dial":
        return "刻度没有对上。再检查一次方向、单位和读数的起点。"
    return "还有材料被遗漏，或所选内容包含推测。可以查看下一层提示。"
