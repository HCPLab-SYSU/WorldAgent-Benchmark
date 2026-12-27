"""Real long-case prefixes, cross-examination, causality and replay boundaries.

No credentials, external services, scripted world patches or pre-baked saves.
"""

from __future__ import annotations
import json
from unittest import TestCase
from unittest.mock import patch
from pathlib import Path

from manor.game import Game
from manor.replay import ReplayError, ancestry, audit_invariants, replay
from .check_rules import mock_source
from .campaign_routes import play_to
from .long_qa import task_input, validate_public


def new():
    return Game.new(campaign=True)


def solved(g, alt=False, provider=None):
    g.act("solve", {"answer": task_input(g.view(), alt)}, provider)
    assert not g.notice


class ActOne(TestCase):
    def test_exported_projection_and_rejected_commands(self):
        g = new()
        opening = g.dump()
        state = g.view()
        self.assertEqual(
            [b.get("exterior") for b in state["chronicle"]["beats"][:2]],
            [True, "approach"],
        )
        self.assertIn(
            "弹了两遍", next(b["text"] for b in g.beats if b.get("piano") == "double")
        )
        for cmd, params in [
            ("summation", {}),
            ("solve", {"answer": False}),
            ("visit:line", {}),
            ("visit:clock", {"result": True}),
        ]:
            with self.assertRaises(ValueError):
                g.act(cmd, params)
        self.assertEqual(g.dump(), opening)
        g.act("visit:clock", {})
        validate_public(g.view())
        task = g.dump()
        with self.assertRaises(ValueError):
            g.act("solve", {"answer": [True]})
        self.assertEqual(g.dump(), task)
        with self.assertRaises(ValueError):
            g.act("advance", {})
        self.assertEqual(g.dump(), task)
        for field, wrong in [
            ("version", "unrecognized"),
            ("chapter", True),
            ("chapter", 9),
            ("content", []),
        ]:
            with self.assertRaises(ValueError):
                Game.restore({**task, field: wrong})
        g.view()["chronicle"]["task"]["title"] = "外部更改"
        self.assertEqual(Game.restore(task).view(), g.view())

    def test_order_changes_recollection_and_no_premature_citation(self):
        # Keep the same public action and differ only in rule timing.
        replies = set()
        for at, order in [(1, "before"), (2, "simultaneous"), (4, "after")]:

            def adjust(plan):
                step = next(x for x in plan["steps"] if x["op"] == "compare_scope")
                step.update(at=at, batch=f"g{at}")

            g = new()
            with mock_source(extras=True, mutate=adjust) as peer:
                g.act("visit:clock", {}, peer)
            self.assertEqual(g.last["source"], "online")
            memory = g.k.person("pianist")["known"]["review:c1:clock"]
            self.assertEqual(memory["order"], order)
            self.assertNotIn("review:c1:clock", g.k.person("butler")["known"])
            self.assertFalse(g.provenance)
            batches = g.history[-1]["procedures"][0]["steps"]
            self.assertEqual(len(batches), 3 if order == "simultaneous" else 4)
            solved(g)
            g = Game.restore(g.dump())
            g.act("visit:line", {})
            self.assertEqual(len(g.history[-1]["echo"]), 1)
            self.assertEqual(g.history[-1]["echo"][0]["actor"], "钢琴家")
            replies.add(g.beats[0]["text"])
            self.assertEqual(g.beats[1].get("piano"), "signal")
            self.assertEqual(g.beats, g.view()["chronicle"]["task"]["intro"])
            self.assertIn(
                memory["origin"], g.inputs[-1]["plans"][0]["claim_refs"].values()
            )
            with patch(
                "socket.create_connection",
                side_effect=AssertionError("replay unexpectedly opened a socket"),
            ):
                self.assertEqual(replay(g.dump(), g.view()).view(), g.view())
        self.assertEqual(len(replies), 3)
        off = new()
        off.act("visit:clock", {})
        solved(off)
        off.act("visit:line", {})
        self.assertEqual(off.beats[0]["piano"], "signal")
        self.assertNotIn("echo", off.history[-1])

    def test_invalid_rule_falls_back_without_extending_the_game(self):
        def bad(plan):
            plan["steps"][0]["effects"] = ["set_ending"]

        g = new()
        with mock_source(mutate=bad) as peer:
            g.act("visit:clock", {}, peer)
        self.assertEqual(g.last["source"], "fallback")
        self.assertEqual(g.view()["stats"]["fallback"], 1)
        self.assertFalse(g.view()["ending"])
        self.assertFalse(g.provenance)
        self.assertNotIn("set_ending", json.dumps(g.dump()))
        self.assertEqual(g.history[-1]["procedures"][0]["source"], "fallback")
        solved(g)
        self.assertEqual(list(g.provenance), ["c1:clock"])

    def test_serialized_evidence_and_script_cannot_be_substituted(self):
        g = new()
        g.act("visit:clock", {})
        solved(g)
        tampered = g.dump()
        tampered["evidence"][0]["source"] = "一条尚未获准引用的证词"
        with self.assertRaises(ReplayError):
            replay(tampered)
        tampered = g.dump()
        tampered["audit"][-1]["details"]["case_minute"] = 400
        with self.assertRaises(ReplayError):
            audit_invariants(tampered["audit"])
        with self.assertRaises(ReplayError):
            replay(tampered)

    def test_optional_pack_is_frozen_and_cannot_become_a_solver(self):
        raw = json.loads(
            (
                Path(__file__).resolve().parents[1] / "packs" / "borrowed-light.json"
            ).read_text(encoding="utf-8-sig")
        )
        game = Game.new(campaign=True, pack=raw)
        raw["title"] = "原文件改动"
        self.assertNotEqual(game.view()["pack"]["title"], raw["title"])
        with mock_source(extras=True) as peer:
            game.act("visit:x_lens", {}, peer)
        wire = json.dumps(peer.calls, ensure_ascii=False)
        self.assertNotIn(game.pack["title"], wire)
        self.assertNotIn(game.pack["nodes"][0]["name"], wire)
        self.assertNotIn("closing", game.view()["pack"])
        validate_public(game.view())
        saved = game.dump()
        saved["pack"]["nodes"][0]["name"] = "偷换"
        with self.assertRaises(ValueError):
            Game.restore(saved)
        with self.assertRaises(ReplayError):
            replay(saved)
        self.assertEqual(game.view()["chronicle"]["done"], 0)
        game.act("solve", {"answer": list(game.task["answer"])})
        self.assertEqual(game.view()["chronicle"]["optionalDone"], 1)
        self.assertEqual(game.view()["chronicle"]["done"], 0)
        self.assertEqual(Game.restore(game.dump()).view(), game.view())


class TestimonyAndGuard(TestCase):
    """Only change one response at a time from the same legal checkpoints."""

    @classmethod
    def setUpClass(cls):
        game = play_to(new(), (4, "word"))
        cls.consent = game.dump()
        solved(game, True)
        play_to(game, (4, "@board"))
        cls.board = game.dump()
        solved(game)
        play_to(game, (5, "@strategy"))
        cls.assignment = game.dump()

    def test_no_disclosure_no_chain(self):
        g = Game.restore(self.consent)
        solved(g, False)
        play_to(g, (4, "@board"))
        with mock_source(extras=True) as p:
            solved(g, provider=p)
        self.assertEqual(len(p.calls), 0)
        self.assertFalse(g._fact("sleeve_notice"))
        self.assertFalse(g._fact("independent_note"))
        self.assertNotIn("blind_request", g.k.person("doctor")["known"])

    def test_one_interrupted_link_prevents_all_subsequent_observations(self):
        for choice, expected in [
            ({"maid": "stay"}, 1),
            ({"maid": "withdraw"}, 2),
            ({"nurse": "stay"}, 3),
            ({"nurse": "withdraw"}, 4),
            ({}, 4),
        ]:
            g = Game.restore(self.board)
            with mock_source(extras=True, choices=choice) as p:
                solved(g, provider=p)
            self.assertEqual(len(p.calls), expected, choice)
            self.assertEqual(bool(g._fact("independent_note")), not choice)
            self.assertEqual(
                "blind_request" in g.k.person("doctor")["known"], not choice
            )
            self.assertEqual(g.k.world.cell_of("maid"), "A" if expected <= 2 else "I")
            self.assertEqual(g.k.world.cell_of("nurse"), "I" if choice else "H")
            self.assertFalse(g.active or g.k._queue)
            # Private decisions do not appear in the detective's history.
            self.assertNotIn("procedures", g.history[-1])
            self.assertNotIn("独立笔录", json.dumps(g.view(), ensure_ascii=False))
            for request in p.calls:
                self.assertTrue(request["context"]["sources"])
                self.assertNotIn("evidence", request["context"])
                self.assertNotIn("ev-", json.dumps(request))
            audit_invariants(g.k.records)

    def test_at_bell_a_late_exam_never_becomes_an_escort(self):
        for choices, n in [
            ({"butler": "stay"}, 1),
            ({"butler": "return"}, 2),
            ({"doctor": "stay"}, 3),
            ({"merchant": "decline"}, 4),
            ({}, 4),
        ]:
            g = Game.restore(self.assignment)
            with mock_source(extras=True, choices=choices) as p:
                g.act("solve", {"answer": 2}, p)
            self.assertEqual(len(p.calls), n + 1)
            self.assertEqual(g.moment, 180)
            self.assertTrue(g.data["original"])
            self.assertEqual(g.k.person("merchant")["alive"], not choices)
            self.assertEqual(g.k.facts["merchant_consent"], not choices)
            self.assertEqual(g.k.person("doctor")["duty"], "idle")
            self.assertEqual(g.k.world.cell_of("doctor"), "H")
            self.assertEqual(
                g.k.person("doctor")["known"]["exam_after_bell"], g._fact("bell")
            )
            self.assertEqual(bool(g._fact("escort")), not choices)
            self.assertEqual(
                bool(g._fact("decline")), choices == {"merchant": "decline"}
            )
            parents = {row["id"] for row in ancestry(g.k.records, g._fact("bell"))}
            self.assertNotIn(g._fact("after_bell_exam"), parents)
            self.assertIn(g._fact("choice", "butler"), parents)
            self.assertFalse(g.active or g.k._queue)
            self.assertEqual(Game.restore(g.dump()).view(), g.view())
            if not choices:
                self.assertIn(g._fact("offer"), parents)
                self.assertIn(g._fact("relay"), parents)
                self.assertIn(g._fact("escort"), parents)

    def test_local_short_case_semantics_remain_separate(self):
        g = Game.new(full=True)
        self.assertNotIn("chronicle", g.view())
        self.assertIn("move:S", [v["id"] for v in g.view()["actions"]])
        self.assertNotIn("campaign", g.dump())
        self.assertEqual(Game.restore(g.dump()).view(), g.view())
        with self.assertRaises(ValueError):
            Game.new(community=True, campaign=True)
