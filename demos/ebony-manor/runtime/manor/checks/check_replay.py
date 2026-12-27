"""Offline tests. Expected original and rebuilt histories match step for step.

Unlike restoring a cached checkpoint, any omitted cause, spurious rule, or
changed write below must fail, even if the displayed ending stays unchanged.
"""
from __future__ import annotations

from contextlib import redirect_stdout
from copy import deepcopy
from io import StringIO
import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from manor.replay import (
    RecordedSource, ReplayError, _report_case, _sleeve_trial, ancestry, audit_invariants,
    compare_histories, first_difference, main, read_frame, replay,
)


def serialized(data):
    """Exercise the actual persistence boundary, not references shared in memory."""
    return json.loads(json.dumps(data, ensure_ascii=False, allow_nan=False))


class AuditTest(unittest.TestCase):
    def setUp(self):
        self.events = [
            dict(id="a", at=0, parents=[], changes=[], operation_sequence=1),
            dict(id="b", at=5, parents=["a"], changes=[], operation_sequence=2),
            dict(id="c", at=5, parents=[], changes=[], operation_sequence=3),
            dict(id="d", at=7, parents=["b"], changes=[], operation_sequence=4),
        ]

    def test_ancestry_not_a_time_slice(self):
        self.assertEqual([e["id"] for e in ancestry(self.events, "d")], ["a", "b", "d"])
        with self.assertRaises(ReplayError):
            ancestry(self.events, "unknown")

    def test_reject_duplicate_missing_future_self_and_reversed_time(self):
        for key, value in [
            ("parents", ["unknown"]), ("parents", ["c"]), ("parents", ["b"]),
            ("id", "a"), ("at", -1), ("at", True), ("at", float("nan")),
            ("operation_sequence", 1),
        ]:
            with self.subTest(key=key, value=value):
                events = deepcopy(self.events)
                events[1][key] = value
                with self.assertRaises(ReplayError) as caught:
                    audit_invariants(events)
                self.assertTrue(caught.exception.path.startswith("$.audit[1]." + key))
        self.events[2]["at"] = 4
        with self.assertRaises(ReplayError):
            audit_invariants(self.events)

    def test_write_continuity(self):
        self.events[0]["changes"] = [dict(target_id="door", path="state.open", before=False, after=True)]
        self.events[2]["changes"] = [dict(target_id="door", path="state.open", before=True, after=False)]
        audit_invariants(self.events)
        self.events[2]["changes"][0]["before"] = False
        with self.assertRaises(ReplayError) as caught:
            audit_invariants(self.events)
        self.assertEqual(caught.exception.path, "$.audit[2].changes[0].before")

    def test_first_difference_keeps_types_and_order(self):
        self.assertIsNone(first_difference({"a": 1, "b": 2}, {"b": 2, "a": 1}))
        self.assertEqual(first_difference([False], [0]).path, "$[0]")
        self.assertEqual(first_difference({"a": None}, {}).path, "$.a")
        self.assertEqual(first_difference({"b": [1]}, {"b": [1, 2]}).path, "$.b.length")
        self.assertEqual(first_difference([1, 2], [2, 1]).path, "$[0]")

    def test_compare_histories_ignores_transport_only(self):
        self.events[2]["details"] = {"choice": "accept", "source": "online", "digest": "abc"}
        other = deepcopy(self.events)
        other[2]["details"].update(source="offline", digest="def", request_id="other")
        self.assertIsNone(compare_histories(self.events, other))
        self.assertIsNotNone(first_difference(self.events, other))
        other[2]["details"]["choice"] = "decline"
        diff = compare_histories(self.events, other)
        self.assertEqual(diff.path, "$.audit[2].details.choice")
        self.assertEqual(diff.expected["id"], "c")
        prefix = compare_histories(self.events, self.events[:-1])
        self.assertIsNone(prefix.actual)
        self.assertEqual(prefix.expected["id"], "d")

    def test_recorded_source_exactly_once(self):
        plans = [
            {"action": "search", "duration": 20, "steps": [{"op": "test"}]},
            {"action": "npc:merchant", "choice": "decline"},
        ]
        s = RecordedSource(plans, step=6)
        self.assertTrue(s.replay)
        s.player("search", 20, {})["steps"].clear()
        self.assertEqual(plans[0]["steps"][0]["op"], "test")
        with self.assertRaises(ReplayError) as caught:
            s.finish()
        self.assertEqual(caught.exception.path, "$.inputs[5].plans[1]")
        self.assertEqual(s.npc("merchant", ["accept", "decline"], {}, "accept")["choice"], "decline")
        s.finish()
        with self.assertRaises(ReplayError):
            s.player("search", 20, {})
        with self.assertRaises(ReplayError):
            RecordedSource(plans).npc("merchant", ["decline"], {}, "decline")
        with self.assertRaises(ReplayError):
            RecordedSource(plans).player("search", 21, {})
        with self.assertRaises(ReplayError):
            RecordedSource(plans[1:]).npc("merchant", ["accept"], {}, "accept")


class GameReplayTest(unittest.TestCase):
    def test_imported_pack_is_frozen_and_checked_before_replay(self):
        from manor.game import Game
        from manor.checks.routes import play, seq, accuse

        file = Path(__file__).resolve().parents[1] / "packs" / "snow-letter.json"
        pack = json.loads(file.read_text(encoding="utf-8"))
        game = Game.new(full=True, pack=pack)
        play(game, seq("S", "search", "extra:watermark", "H", "ask:doctor", "extra:confirm",
                       "B", "show:E1", "H", accuse(disposition="archive")))
        data = serialized(game.dump())
        with patch.object(Path, "read_text", side_effect=AssertionError("reread external pack")):
            self.assertEqual(replay(data, game.view()).view()["ending"]["id"], "F9")
        data["pack"]["title"] = "篡改"
        with self.assertRaises(ReplayError) as caught:
            replay(data)
        self.assertEqual(caught.exception.path, "$.pack_digest")

    def test_room_binding_overlap_and_partial_batch_are_rejected_independently(self):
        from manor.checks.routes import trial

        trace = trial("D1").audit()
        audit_invariants(trace)
        journey = next(i for i, e in enumerate(trace) if e["kind"] == "depart" and e["actor"] == "doctor")
        interview = next(i for i, e in enumerate(trace) if e["kind"] == "reserve"
                         and e["details"]["action"] == "relay")
        batch = next(i for i, e in enumerate(trace) if e["kind"] == "move_batch" and e["at"] == 150)
        for i, field in [(journey, "state.destination"), (interview, "state.target"), (batch, "holder")]:
            with self.subTest(i=i):
                # Inspect the frozen prefix only. There is no later 'before'
                # value at which continuity checking could catch this omission.
                events = deepcopy(trace[:i + 1])
                e = events[-1]
                e["changes"] = [c for c in e["changes"] if c["path"] != field]
                with self.assertRaises(ReplayError) as caught:
                    audit_invariants(events)
                self.assertEqual(caught.exception.record_id, e["id"])

        overlapping = deepcopy(trace[:interview + 1])
        duplicate = deepcopy(overlapping[-1])
        duplicate["id"] = "second-task"
        duplicate["operation_sequence"] += 1
        for write in duplicate["changes"]:
            write["before"] = write["after"]
        with self.assertRaisesRegex(ReplayError, "互斥"):
            audit_invariants([*overlapping, duplicate])

    def test_sleeve_chain_obtains_distinct_sources_and_real_arrivals(self):
        for blocked in (False, True):
            with self.subTest(blocked=blocked):
                original = _sleeve_trial(blocked=blocked)
                game = replay(serialized(original.dump()), original.view())
                report = _report_case(game, "S", "袖口", False)
                self.assertTrue(report["east"])
                self.assertEqual(report["end_at"], 185 if blocked else 120)
                self.assertEqual(report["testimony"], not blocked)
                chain = ancestry(game.audit(), game.audit()[-1]["id"])
                proof = {e["details"]["key"] for e in chain if e["kind"] == "evidence"}
                self.assertEqual(proof, {"PT", "PA", "E4", "TM" if blocked else "TX"})
                handoffs = [e["at"] for e in chain if e["kind"] in
                            ("sleeve", "maid_note", "nurse_note", "indirect_testimony")]
                self.assertEqual(handoffs, [] if blocked else [45, 70, 95, 110])

    def test_old_six_rooms_and_full_estate_are_distinguished(self):
        from manor.checks.routes import play, seq
        from manor.game import Game

        original = Game.new()
        old_data, old_view = original.dump(), original.view()
        old_data.pop("full")
        old_view.pop("full")
        self.assertFalse(replay(old_data, old_view).full)
        wing = play(Game.new(full=True), seq("C", "A", "inspect:A", "show:sleeve"))
        self.assertTrue(replay(serialized(wing.dump()), wing.view()).full)
        bad = wing.dump()
        bad["full"] = False
        with self.assertRaises(ReplayError):
            replay(bad)

    def test_rebuild_witnesses_json_without_restoring_target_or_regenerating(self):
        from manor.checks.routes import ROUTES, trial
        from manor.game import Game

        for name in ROUTES:
            with self.subTest(route=name):
                original = trial(name)
                dump = serialized(original.dump())
                before = deepcopy(dump)
                # Game.act stages a copy of the freshly rebuilt pre-state. It
                # must never jump ahead by restoring the frozen final state.
                restore = Game.restore

                def stage(data):
                    self.assertLess(len(data["inputs"]), len(dump["inputs"]))
                    return restore(data)

                with patch.object(Game, "restore", side_effect=stage), \
                        patch("manor.event_rules.RuleSource._issue", side_effect=AssertionError("generated a plan")), \
                        patch("socket.create_connection", side_effect=AssertionError("network called")):
                    rebuilt = replay(dump, serialized(original.view()))
                self.assertIsNone(first_difference(dump, rebuilt.dump()))
                self.assertEqual(dump, before)

    def test_recorded_online_plan_replays_after_fixture_has_stopped(self):
        from manor.checks.check_rules import mock_source
        from manor.checks.routes import trial

        with mock_source(choices={"merchant": "decline"}, extras=True) as provider:
            original = trial("D4", provider)
            self.assertTrue(provider.calls)
        data = serialized(original.dump())
        plans = [p for x in data["inputs"] for p in x["plans"]]
        self.assertTrue(any(p["action"] == "npc:merchant" and p["source"] == "online" for p in plans))
        with patch("socket.create_connection", side_effect=AssertionError("network called")):
            rebuilt = replay(data)
        self.assertEqual(rebuilt.view()["ending"]["id"], "F2")
        self.assertEqual(rebuilt.view(), original.view())
        item = _report_case(rebuilt, "M1", "本机协议替身", True)
        self.assertEqual(item["mock_calls"], len(provider.calls))
        self.assertEqual(item["npc"], 4)
        ids = {e["id"] for e in item["events"] if e["k"] == "event_batch"}
        for rule in item["rules"]:
            for step in rule["steps"]:
                self.assertIn(step["event"], ids)
        for forbidden in ("request_id", "bound_view", "claim_refs", "api_key", "digest"):
            self.assertNotIn(forbidden, json.dumps(item))

    def test_pending_movements_and_fallback_plans_survive_replay(self):
        from manor.checks.routes import RELAY, OFFSTAGE, play
        from manor.event_rules import RuleSource
        from manor.game import Game

        source = RuleSource()
        source.requested = True  # Explicitly unconfigured, no key or remote address.
        with patch("socket.create_connection", side_effect=AssertionError("network called")):
            original = play(Game.new(), RELAY, source)
            data = serialized(original.dump())
            self.assertTrue(data["world"]["pending"])
            self.assertTrue(any(p["source"] == "fallback" for x in data["inputs"] for p in x["plans"]))
            rebuilt = replay(data, original.view())
            self.assertEqual(rebuilt.view()["time"], 145)
            play(rebuilt, OFFSTAGE)
            play(original, OFFSTAGE)
            self.assertIsNone(first_difference(rebuilt.dump(), original.dump()))
            data["world"]["pending"].pop()
            with self.assertRaises(ReplayError) as caught:
                replay(data)
            self.assertIn("$.world.pending", caught.exception.path)

    def test_alternate_actor_decision_is_not_lost_in_comparison(self):
        from manor.checks.routes import trial

        a, b = trial("D1"), trial("D4")
        diff = compare_histories(a.audit(), b.audit())
        self.assertEqual(diff.expected["kind"], "choice")
        self.assertEqual(diff.expected["actor"], "merchant")
        self.assertEqual(diff.expected["details"]["choice"], "accept")
        self.assertEqual(diff.actual["details"]["choice"], "decline")

    def test_physical_book_transfer_and_refusal_are_terminal_ancestors(self):
        from manor.checks.routes import trial

        for name, choice in (("D1", "escort"), ("D4", "decline")):
            with self.subTest(route=name):
                events = trial(name).audit()
                terminal = next(e for e in events if e["kind"] == "terminal")
                chain = ancestry(events, terminal["id"])
                self.assertEqual([e["at"] for e in chain if e["kind"] == choice], [155])
                self.assertEqual([e["at"] for e in chain if e["kind"] == "transfer"], [220])
                self.assertEqual([e["at"] for e in chain if e["kind"] == "evidence"
                                  and e["details"]["key"] == "E5"], [220])

    def test_reject_final_checkpoint_and_observation_changes(self):
        from manor.checks.routes import trial

        game = trial("A")
        dump = serialized(game.dump())
        with self.assertRaises(ReplayError) as caught:
            replay({**dump, "version": "different"})
        self.assertEqual(caught.exception.path, "$.version")
        forged = deepcopy(dump)
        forged["world"]["clock"] += 60
        with self.assertRaises(ReplayError) as caught:
            replay(forged)
        self.assertEqual(caught.exception.path, "$.world.clock")
        view = serialized(game.view())
        view["ending"]["title"] = "different"
        with self.assertRaises(ReplayError) as caught:
            replay(dump, view)
        self.assertEqual(caught.exception.path, "$.view.ending.title")

    def test_developer_cli_causal_trace_and_invalid_json(self):
        from manor.checks.routes import trial

        with TemporaryDirectory() as tmp:
            file = Path(tmp) / "episode.json"
            file.write_text(json.dumps(trial("D1").dump()), encoding="utf-8")
            out = StringIO()
            with redirect_stdout(out):
                self.assertEqual(main([str(file), "--why", "bell"]), 0)
            self.assertIn("relay", out.getvalue())
            self.assertIn("escort", out.getvalue())
            self.assertIn("bell", out.getvalue())
            file.write_text("{", encoding="utf-8")
            with redirect_stdout(StringIO()):
                self.assertEqual(main([str(file)]), 1)

    def test_reject_first_divergent_write_and_missing_or_spurious_parents(self):
        from manor.checks.routes import trial

        original = serialized(trial("D1").dump())
        records = original["audit"]
        i = next(i for i, e in enumerate(records) if e["changes"] and e["at"] > 0)
        forged = deepcopy(original)
        forged["audit"][i]["changes"][0]["after"] = "forged"
        with self.assertRaises(ReplayError) as caught:
            replay(forged)
        self.assertEqual(caught.exception.path, f"$.audit[{i}].changes[0].after")
        self.assertEqual(caught.exception.record_id, records[i]["id"])
        self.assertGreater(caught.exception.step, 0)
        self.assertNotIn("forged", str(caught.exception))

        j = next(i for i, e in enumerate(records) if e["kind"] == "relay" and e["parents"])
        # A false but chronological parent must also be caught by re-execution.
        alternate = next(e["id"] for e in records[:j] if e["id"] not in records[j]["parents"])
        for parents in ([], ["not-an-event"], [alternate]):
            with self.subTest(parents=parents):
                forged = deepcopy(original)
                forged["audit"][j]["parents"] = parents
                with self.assertRaises(ReplayError) as caught:
                    replay(forged)
                self.assertEqual(caught.exception.record_id, records[j]["id"])
                self.assertIn(".parents", caught.exception.path)

    def test_reject_missing_excess_and_invalid_plans(self):
        from manor.checks.routes import trial

        data = serialized(trial("A").dump())
        index = next(i for i, entry in enumerate(data["inputs"]) if entry["plans"])
        for fault in ("missing", "extra", "bad_step", "bad_digest"):
            with self.subTest(fault=fault):
                forged = deepcopy(data)
                plans = forged["inputs"][index]["plans"]
                if fault == "missing":
                    plans.clear()
                elif fault == "extra":
                    plans.append(deepcopy(plans[0]))
                elif fault == "bad_step":
                    plans[0]["steps"][0]["op"] = "invented_action"
                else:
                    plans[0]["digest"] = "untrusted"
                with self.assertRaises(ReplayError) as caught:
                    replay(forged)
                self.assertEqual(caught.exception.step, index + 1)

    def test_sqlite_review_of_prior_fork_preserves_active_run(self):
        from manor.event_rules import RuleSource
        from manor.game import Game
        from manor.storage import SaveStore

        with TemporaryDirectory() as tmp:
            store = SaveStore(Path(tmp), Game)
            def make(mode):
                return RuleSource()

            uid = store.change("new", {}, make)["run_id"]
            store.change("act", {"run_id": uid, "action": "move:S", "revision": 0}, make)
            store.change("act", {"run_id": uid, "action": "search", "revision": 1}, make)
            fork = store.change("fork", {"run_id": uid, "revision": 1}, make)
            active = store.state()
            path = Path(tmp) / "manor.sqlite3"
            self.assertEqual(replay(*read_frame(path, uid)).revision, 2)
            self.assertEqual(replay(*read_frame(path, fork["run_id"])).revision, 1)
            self.assertEqual(replay(*read_frame(path, uid, 0)).revision, 0)
            with self.assertRaises(ReplayError):
                read_frame(path, uid, 3)
            self.assertEqual(store.state(), active)
            out = StringIO()
            with redirect_stdout(out):
                result = main(["--db", str(path), "--run", uid, "--compare", fork["run_id"]])
            self.assertEqual(result, 0)
            self.assertIn("首次事件差异", out.getvalue())
            self.assertIn("0 次模型请求", out.getvalue())


if __name__ == "__main__":
    unittest.main()
