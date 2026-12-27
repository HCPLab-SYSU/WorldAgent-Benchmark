"""Optional pre-session story cards; no scripts, patches or privileged writes.

Pack text is data for the local viewer. The model receives only a built-in
interaction type and a finite set of case tokens, never imported text or paths.
"""

from __future__ import annotations

from copy import deepcopy
import hashlib
import json
import re
import unicodedata

from .kernel import ROOMS, CORE_ROOMS, PEOPLE, CORE_PEOPLE, change, here, state
from .case import TOPIC, Action

MAX_PACK = 24 * 1024
SCHEMA = "manor.story/1"


def _expect(valid, why):
    if not valid:
        raise ValueError("社区故事：" + why)


def _text(value, limit, paragraph=False):
    _expect(
        isinstance(value, str)
        and 0 < len(value) <= limit
        and value.strip()
        and not any(
            c in "<>"
            or (
                unicodedata.category(c).startswith("C")
                and not (paragraph and c == "\n")
            )
            for c in value
        ),
        "内容过长、为空或含有不支持的标记。",
    )


def _id(value):
    _expect(
        isinstance(value, str) and re.fullmatch(r"[a-z][a-z0-9_-]{0,30}", value),
        "标识符不符合规范。",
    )


def _refs(values, known):
    _expect(
        isinstance(values, list)
        and all(isinstance(s, str) and s in known for s in values)
        and len(values) == len(set(values)),
        "存在未知、重复或循环的前置引用。",
    )


def digest(pack):
    return hashlib.sha256(
        json.dumps(
            pack, ensure_ascii=False, sort_keys=True, separators=(",", ":")
        ).encode()
    ).hexdigest()


def validate_pack(pack, full=False):
    _expect(
        isinstance(pack, dict)
        and set(pack)
        == {"format", "id", "version", "title", "author", "nodes", "closing"}
        and pack.get("format") == SCHEMA,
        "无法识别故事格式，检查是否多了未授权字段。",
    )
    _expect(
        len(json.dumps(pack, ensure_ascii=False, separators=(",", ":")).encode())
        <= MAX_PACK,
        "文件不能大于 24 KiB。",
    )
    _id(pack["id"])
    _text(pack["title"], 24)
    _text(pack["author"], 48)
    _text(pack["version"], 18)
    _expect(
        re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", pack["version"]), "请使用三段版本号。"
    )
    nodes = pack["nodes"]
    _expect(type(nodes) is list and 1 <= len(nodes) <= 8, "需要 1 至 8 个节点。")
    known = set()
    for n in nodes:
        _expect(
            isinstance(n, dict)
            and set(n)
            == {"id", "room", "speaker", "requires", "after", "label", "hint", "text"},
            "节点字段不完整或含有未授权字段。",
        )
        _id(n["id"])
        _expect(n["id"] not in known, "重复节点。")
        _text(n["label"], 22)
        _text(n["hint"], 80)
        _text(n["text"], 360, True)
        _refs(n["after"], known)
        _refs(
            n["requires"],
            set(TOPIC.values()) | {"TX"}
            if full
            else {"E1", "E2", "E3", "E4", "E5", "B0"},
        )
        room = n["room"]
        role = n["speaker"]
        _expect(
            isinstance(room, str) and room in (ROOMS if full else CORE_ROOMS),
            "地点不符，请检查地图版本。",
        )
        _expect(
            isinstance(role, str)
            and (
                not role
                or role in (PEOPLE if full else CORE_PEOPLE)
                and role not in {"host", "detective"}
                and PEOPLE[role] == room
            ),
            "人物不在此常驻地点。",
        )
        known.add(n["id"])
    end = pack["closing"]
    _expect(
        isinstance(end, dict) and set(end) == {"requires", "label", "title", "text"},
        "结案段落格式无效。",
    )
    _refs(end["requires"], known)
    _expect(end["requires"], "额外处置必须来自至少一个调查节点。")
    _text(end["label"], 26)
    _text(end["title"], 28)
    _text(end["text"], 420, True)
    return deepcopy(pack)


class Community:
    def _load_pack(self, pack):
        self.pack = validate_pack(pack, self.full) if pack is not None else None
        self.cards = (
            {"extra:" + n["id"]: n for n in self.pack["nodes"]} if self.pack else {}
        )

    @property
    def epilogue_choice(self):
        if (
            self.pack
            and set(self.pack["closing"]["requires"]) <= self.k.facts["side"].keys()
            and not self.k.facts["ending"]
        ):
            return self.pack["closing"]["label"]
        return ""

    def _side_actions(self, available):
        for code, n in self.cards.items():
            marks = self.k.facts["side"]
            if n["room"] != self.room or n["id"] in marks:
                continue
            if not (
                set(n["after"]) <= marks.keys()
                and set(n["requires"]) <= self.k.facts["evidence"].keys()
            ):
                continue
            role = n["speaker"]
            if role and not self._free(role, self.room):
                continue
            target = role or ("desk" if self.room == "S" else "")
            available[code] = Action(n["label"], 15 if role else 10, target, n["hint"])

    def _side_finish(self, code, parent):
        n = self.cards[code]
        fact = self.k.facts
        marks = fact["side"]
        speaker = n["speaker"]
        pre = [here("detective", n["room"])]
        if speaker:
            pre.extend([here(speaker, n["room"]), state("alive", True, speaker)])
        causes = (
            [parent]
            + [fact["sources"][p] for p in n["requires"]]
            + [marks[p] for p in n["after"]]
        )
        record = self.k.emit(
            "community_node",
            speaker or "detective",
            parents=causes,
            requires=pre,
            details={"id": n["id"], "pack": self.pack["id"]},
        )
        self.k.emit(
            "community_record",
            parents=[record],
            writes=[change("side", {**marks, n["id"]: record})],
        )
        self.nodes.append(
            dict(id=code, label=n["label"], revision=self.revision, time=self.minute)
        )
        self.links.append(
            dict(
                id=code,
                label=n["label"],
                time=self.minute,
                learned=self.minute,
                cause=["extra:" + s for s in n["after"]],
            )
        )
