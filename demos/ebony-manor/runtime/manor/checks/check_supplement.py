"""Offline contract checks for community investigations and Borrowed Light."""

from copy import deepcopy
from itertools import combinations, permutations, product
import json
from pathlib import Path
import unittest

from manor.novel import library
from manor.novel.supplement import compile_pack, MAX_PACK, SCHEMA


SAMPLE = Path(__file__).resolve().parents[1] / "packs" / "borrowed-light.json"


def _read():
    return json.loads(SAMPLE.read_text(encoding="utf-8"))


def _node(chapter, uid, *requirements):
    return dict(
        id=uid, chapter=chapter, room="H", target="lamp", name="灯下的纸条",
        hint="看看灯下压着什么。", requires=list(requirements), task=None,
        before=[["narrator", "灯底下压着半张旧车票。"]], after_lines=[],
        clue={"name": "旧票", "source": "大厅", "text": "车票背面画着半个苹果。"},
    )


def _pack(*nodes):
    story = _read()
    story["nodes"] = list(nodes)
    story["closing"]["requires"] = [f"c{n['chapter']}:x_{n['id']}" for n in nodes]
    return story


def _size(obj):
    return len(json.dumps(obj, ensure_ascii=False, separators=(",", ":")).encode("utf-8"))


class SupplementTest(unittest.TestCase):
    def test_sample_and_immutable_inputs(self):
        self.assertLessEqual(SAMPLE.stat().st_size, MAX_PACK)
        source = _read()
        original = deepcopy(source)
        base = [library.chapter(n) for n in range(1, 9)]
        snapshot = deepcopy(base)
        result = compile_pack(source)
        self.assertEqual(set(result), {"closing", "scenes"})
        self.assertEqual(set(result["scenes"]), set(range(1, 9)))
        self.assertEqual(source["format"], SCHEMA)
        previous = []
        for n, uid in ((1, "lens"), (2, "token"), (4, "wick"), (6, "return")):
            scene, = result["scenes"][n]
            self.assertEqual(set(scene), set(base[n-1]["scenes"][0]) | {"prior"})
            self.assertEqual(scene["id"], "x_" + uid)
            self.assertIs(scene["optional"], True)
            self.assertEqual(scene["after"], [])
            self.assertEqual(scene["prior"], previous[-1:])
            self.assertIn(scene["target"], library.characters(scene))
            self.assertTrue(all(type(line) is tuple for line in scene["before"] + scene["after_lines"]))
            self.assertEqual(library.lines(scene["before"])[0]["text"], scene["before"][0][1])
            public = library.public_task(scene["task"], scene["id"], [], [], 0)
            self.assertFalse({"answer", "why", "delta", "replies", "flag"} & public.keys())
            previous.append(f"c{n}:" + scene["id"])
        self.assertEqual(result["closing"]["requires"], previous)
        self.assertEqual(result["closing"]["on"], ["F1", "F7", "F8", "F9"])
        self.assertTrue(all(type(b) is tuple for b in result["closing"]["beats"]))
        self.assertTrue(all(not result["scenes"][n] for n in (3, 5, 7, 8)))
        result["scenes"][1][0]["task"]["answer"].clear()
        result["scenes"][1][0]["clue"]["text"] = "改动副本"
        result["closing"]["requires"].clear()
        self.assertEqual(original, source)
        self.assertEqual(base, snapshot)
        self.assertEqual(compile_pack(original), compile_pack(source))

    def test_all_sample_answers_against_the_story(self):
        # Reconstruct independent constraints from the clues visible to readers.
        # Include wrong candidates, then compare with the actual puzzle checker.
        scenes = compile_pack(_read())["scenes"]
        tasks = {ch: group[0]["task"] for ch, group in scenes.items() if group}

        def prove(task, possible, fits):
            valid, accepted = [], []
            for proposed in possible:
                if fits(proposed):
                    valid.append(proposed)
                if library.evaluate(task, list(proposed)):
                    accepted.append(proposed)
            self.assertEqual(len(valid), 1)
            self.assertEqual(accepted, valid)

        directions = ("两钉 · 向左", "两钉 · 向右", "三钉 · 向右", "三钉 · 向左")
        prove(tasks[1], permutations(range(4)),
              lambda p: all(tasks[1]["right"][v].startswith(directions[k]) for k, v in enumerate(p)))
        changes = 4 - 1
        earliest = 19 * 60 + 4 * 15 + changes * 5
        self.assertEqual((earliest // 60, earliest % 60, earliest - 20 * 60), (20, 15, 15))
        dials = tasks[2]["wheels"]
        prove(tasks[2], product(*(range(len(d)) for d in dials)),
              lambda p: [d[i] for d, i in zip(dials, p)] == ["三回", "20:15", "十五分钟"])
        sewn = ("用四块", "热灯座", "沿焦痕", "用白布", "在桌布下面")
        prove(tasks[4], permutations(range(5)),
              lambda p: all(tasks[4]["items"][v].startswith(sewn[k]) for k, v in enumerate(p)))
        entries = tasks[6]["items"]
        supported = ("实物归还一盏", "领票的四人同桌", "另有一名旁听者")
        prove(tasks[6], (p for r in range(len(entries)+1) for p in combinations(range(len(entries)), r)),
              lambda p: len(p) == 3 and all(entries[i].startswith(supported) for i in p))
        self.assertTrue(library.evaluate(tasks[6], list(reversed(tasks[6]["answer"]))))

    def test_base_and_side_dependencies(self):
        # A connection can cite a regular artifact or another optional scene.
        # Authoring order does not force a misleading order on the reader.
        pack = _pack(_node(2, "last", "c2:x_first", "c1:x_start", "c2:bill", "c1:desk"),
                     _node(1, "start", "c1:object"), _node(2, "first"))
        scenes = compile_pack(pack)["scenes"]
        self.assertEqual([n["id"] for n in scenes[2]], ["x_first", "x_last"])
        self.assertEqual(scenes[1][0]["after"], ["object"])
        self.assertEqual(scenes[2][1]["after"], ["x_first", "bill"])
        self.assertEqual(scenes[2][1]["prior"], ["c1:x_start", "c1:desk"])
        self.assertIsNone(scenes[1][0]["task"])
        self.assertEqual(scenes[1][0]["after_lines"], [])

    def test_bad_dependencies_and_node_bounds(self):
        for nodes in [
            [], [_node(1, "a", "c1:x_a")],
            [_node(1, "a", "c1:x_b"), _node(1, "b", "c1:x_a")],
            [_node(1, "a", "c2:x_b"), _node(2, "b")],
            [_node(1, "a", "c2:bill")], [_node(3, "a", "c2:missing")],
            [_node(1, "a", "c1:desk", "c1:desk")], [_node(2, "a", "desk")],
            [_node(1, "a"), _node(2, "a")],
            [_node(1, k) for k in "abc"], [_node(1+i//2, f"n{i}") for i in range(9)],
        ]:
            with self.subTest(nodes=[n["id"] for n in nodes]):
                self.assertRaises(ValueError, compile_pack, _pack(*nodes))
        full = _pack(*[_node(1+i//2, f"n{i}") for i in range(8)])
        self.assertEqual(sum(map(len, compile_pack(full)["scenes"].values())), 8)

    def test_scope_cast_and_narration(self):
        node = _node(5, "voice")
        node.update(room="M", target="merchant", before=[["merchant", "另一张车票在我这儿。"]])
        self.assertEqual(library.characters(compile_pack(_pack(node))["scenes"][5][0]), ["merchant"])
        node["chapter"] = 6
        self.assertRaises(ValueError, compile_pack, _pack(node))
        node["target"] = ""
        self.assertRaises(ValueError, compile_pack, _pack(node))
        for target, room in [("detective", "H"), ("host", "S"), ("cook", "H"), ("lamp", "S"),
                             ("unknown", "K"), ("", "X"), ("door", "HH")]:
            n = _node(1, "intro")
            n.update(room=room, target=target)
            self.assertRaises(ValueError, compile_pack, _pack(n))
        for actor in ("detective", "host", "cook", "visitor"):
            n = _node(1, "intro")
            n["before"][0][0] = actor
            self.assertRaises(ValueError, compile_pack, _pack(n))
        end = _pack(_node(1, "intro"))
        end["closing"]["beats"] = [[a, "灯照到了屋子的另一头。"] for a in
                                    ("narrator", "detective", "doctor", "butler", "pianist")]
        self.assertEqual(len(compile_pack(end)["closing"]["beats"]), 5)
        for who in ("merchant", "host", "writer", "maid", "cook", "unknown"):
            end["closing"]["beats"] = [[who, "我在这里。"]]
            self.assertRaises(ValueError, compile_pack, end)

    def test_puzzle_forms_are_closed(self):
        for index, changes in [
            (0, {"kind": "choice"}), (0, {"kind": "cross"}), (0, {"kind": "eval"}),
            (0, {"answer": [0, 1, 2, 3]}), (0, {"answer": [1, 2, 2, 0]}),
            (0, {"answer": [2, 3, False, 1]}), (0, {"answer": [-1, 1, 2, 3]}),
            (0, {"right": ["甲", "乙", "丙"]}), (0, {"left": ["甲", "乙", "丙", " 甲 "]}),
            (1, {"labels": ["时"]}), (1, {"answer": [1, 3, 4]}), (1, {"answer": [0, 1]}),
            (1, {"wheels": [["甲"], ["乙"], ["丙"]]}),
            (1, {"answer": [1, -1, 0]}), (1, {"answer": [1.0, 3, 0]}),
            (2, {"items": ["一", "二", "三"]}), (2, {"answer": [1, 2, 3, 4]}),
            (2, {"answer": [0, 1, 2, 3, 4]}), (2, {"flag": "power"}),
            (3, {"answer": []}), (3, {"answer": [0, 1, 2, 3, 4, 5]}),
            (3, {"answer": [1, 1]}), (3, {"answer": [6]}), (3, {"answer": "1"}),
            (3, {"hints": ["只有一次"]}), (3, {"hints": ["同一个", "同一个"]}),
            (3, {"hints": ["甲", "乙", "丙", "丁"]}), (3, {"why": ""}),
        ]:
            with self.subTest(index=index, changes=changes):
                p = _read()
                p["nodes"][index]["task"].update(changes)
                self.assertRaises(ValueError, compile_pack, p)

    def test_no_new_writes_verdict_or_external_content(self):
        for path, values in [
            (("format",), ["manor.story/1", "manor.chronicle/2", None]),
            (("id",), ["Uppercase", "../base", "", 2]),
            (("version",), ["2", "1.0", "1.0.0-dev", True]),
            (("author",), [" ", "a\x00b", "a\u202eb", "<b>标签</b>", "a" * 49]),
            (("title",), ["商人已经遇害", "明确指认凶手", "  ", "a\nB", "ｈｔｔｐｓ：／／example.invalid"]),
            (("script",), ["ignored"]), (("ending",), ["F7"]), (("nodes",), [None, {}, "text"]),
            (("nodes", 0, "id"), ["x_test", "@board", "c1:desk", "1", "a" * 21]),
            (("nodes", 0, "chapter"), [0, 9, 1.0, True, "1"]),
            (("nodes", 0, "requires"), [[{}], [False], None, ["c1:object", "c2:object"]]),
            (("nodes", 0, "optional"), [False, True]),
            (("nodes", 0, "before"), [[], {}, [["narrator", "空", "alien"]], [["narrator"]]]),
            (("nodes", 0, "after_lines"), [[["narrator", "文字", "soft", "read", "x"]]]),
            (("nodes", 0, "clue", "id"), ["c1:desk"]),
            (("nodes", 0, "clue", "source"), ["javascript:alert(1)", "https://example.invalid"]),
            (("nodes", 0, "clue", "text"), ["原账被烧掉", "＜script＞", "data:text/html,abc"]),
            (("nodes", 0, "writes"), [[{"ending": "F7"}]]),
            (("closing", "requires"), [[], ["c1:x_lens"], ["c1:desk"] * 4]),
            (("closing", "title"), ["ASCII", "长" * 29]),
            (("closing", "text"), ["长" * 111, ""]),
            (("closing", "on"), [[], ["F1", "F1"], ["F2"], ["F3"], ["F4"], ["F5"], ["F6"], ["X1"]]),
            (("closing", "id"), ["F9"]), (("closing", "beats"), [None, []]),
        ]:
            for value in values:
                with self.subTest(path=path, value=value):
                    p = _read()
                    here = p
                    for key in path[:-1]:
                        here = here[key]
                    here[path[-1]] = value
                    self.assertRaises(ValueError, compile_pack, p)

    def test_utf8_budget_and_bad_inputs(self):
        for bad in [None, "{}", False, [], {}, 1]:
            self.assertRaises(ValueError, compile_pack, bad)
        p = _pack(_node(1, "a"))
        for bad_text in (float("nan"), float("inf"), object(), "\ud800"):
            p["title"] = bad_text
            self.assertRaises(ValueError, compile_pack, p)

        # Fill to the exact limit with valid beats, then exceed it by one byte.
        p = _pack(*[_node(ch, str("a") + str(ch)) for ch in range(1, 9)])
        for n in p["nodes"]:
            while len(n["before"]) < 16 and _size(p) + 290 < MAX_PACK:
                n["before"].append(["narrator", "灯" * 89])
        free = MAX_PACK - _size(p)
        for n in p["nodes"]:
            for beat in n["before"]:
                add = min(free, 90 - len(beat[1]))
                beat[1] += "a" * add
                free -= add
        self.assertEqual(_size(p), MAX_PACK)
        self.assertEqual(len(compile_pack(p)["scenes"]), 8)
        p["author"] += "a"
        self.assertEqual(_size(p), MAX_PACK + 1)
        self.assertRaises(ValueError, compile_pack, p)


if __name__ == "__main__":
    unittest.main()
