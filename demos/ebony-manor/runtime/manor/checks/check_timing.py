"""Offline command checks for campaign saves. Milliseconds here are synthetic."""

from concurrent.futures import ThreadPoolExecutor
from contextlib import closing
import json
import sqlite3
import unittest
from unittest.mock import patch

from manor.checks.check_rules import mock_source
from manor.checks.check_commands import NativeSession
from manor.checks.long_qa import next_command, task_input
from manor.er_gateway import Gateway
from manor.novel.library import chapter
from manor.replay import read_frame


def location(view):
    return {k: view[k] for k in ("run_id", "revision")}


CLIENT = "29f244ae-0154-47cf-b30c-f968da42f482"
TICK = {"client": CLIENT, "seq": 1, "durations": {"scene": 1200, "reading": 430}}


class CampaignCommands(NativeSession):
    game_cls = source_cls = None

    def setUp(self):
        transport = patch.object(Gateway, "_send", side_effect=AssertionError("No remote calls"))
        self.transport = transport.start()
        self.addCleanup(transport.stop)
        self.addCleanup(self.transport.assert_not_called)
        super().setUp()

    def step(self, state, action, **params):
        self.assertIn(action, [row["id"] for row in state["actions"]])
        result = self.request("act", self.action(state, action, f"r{state['revision']}", **params))
        self.assertEqual(result["revision"], state["revision"] + 1)
        self.assertFalse({"world", "audit", "inputs", "plans", "content", "series"} & result.keys())
        return result

    def test_consent_independent_from_bookmarks(self):
        for bad in ({"campaign": "yes"}, {"timing": True},
                    {"campaign": True, "timing": 1}, {"campaign": True, "community": True},
                    {"campaign": True, "pack": None}):
            self.request("new", bad, code=400)
        short = self.request("new", {})
        self.assertNotIn("timing_summary", short)
        self.request("timing", dict(location(short), reading_index=0), code=409)
        view = self.request("new", {"campaign": True, "full": False})
        self.assertTrue(view["full"] and not view["community"] and view["campaign"])
        self.assertFalse(view["timing_enabled"])
        self.assertIsNone(view["timing_summary"])
        where = location(view)
        count = len(view["chronicle"]["beats"])
        for bad in (-2, True, None, count + 1):
            self.request("timing", {**where, "reading_index": bad}, code=400)
        for value in (-1, 0, count):
            self.request("timing", {**where, "reading_index": value})
            self.assertEqual(self.request("state")["reading_index"], value)
        # A delayed tab must never rewind the next resume point.
        self.request("timing", {**where, "reading_index": 0})
        self.request("timing", {**where, **TICK}, code=409)
        self.close()
        self.start()
        self.assertEqual(self.request("state"), dict(view, reading_index=count))
        self.assertEqual(self.request("saves")["saves"][0]["reading_index"], count)
        with closing(sqlite3.connect(self.app.store.path)) as db:
            self.assertEqual(db.execute("SELECT COUNT(*) FROM playtime").fetchone()[0], 0)
            self.assertEqual(db.execute("SELECT COUNT(*) FROM playtime_delivery").fetchone()[0], 0)

    def test_time_fragments_private_retry_safe_and_reversible(self):
        opening = self.request("new", {"campaign": True, "timing": True, "request_id": "opening"})
        where, root = location(opening), {"run_id": opening["run_id"]}
        self.assertEqual(opening["timing_summary"]["total_ms"], 0)
        self.request("timing", where, code=400)
        self.request("timing", {**where, "reading_index": 1, "client": CLIENT}, code=400)
        for invalid in ({"client": "my name"}, {"seq": True}, {"seq": 0}, {"seq": 2**53},
                        {"durations": {}}, {"durations": {"scene": -1}}, {"durations": {"reading": False}},
                        {"durations": {"notes": "PRIVATE"}}, {"durations": {"scene": 1, "puzzle": 30000}},
                        {"durations": {"reading": 3.5}}, {"durations": {"puzzle": 0}}, {"answer": 42}):
            self.request("timing", {**where, "reading_index": 1, **TICK, **invalid}, code=400)
        self.assertEqual(self.request("state"), opening)
        tick = {**where, "reading_index": 1, **TICK}
        with ThreadPoolExecutor(max_workers=4) as pool:
            result = list(pool.map(lambda _: self.request("timing", tick), range(4)))
        self.assertTrue(all(v["timing_summary"]["total_ms"] == 1630 for v in result))
        self.request("timing", {**tick, "seq": 2, "durations": {"puzzle": 50, "exploration": 2000}})
        self.request("timing", {**tick, "reading_index": 2, "durations": {"reading": 29755}})
        self.close()
        self.start()
        loaded = self.request("state")
        self.assertEqual(loaded["reading_index"], 1)
        self.assertEqual(loaded["time"], opening["time"])
        self.assertEqual(loaded["revision"], opening["revision"])
        self.assertEqual(loaded["history"], opening["history"])
        summary = self.request("summary", root)["timing_summary"]
        self.assertEqual(summary, loaded["timing_summary"])
        self.assertEqual(set(summary), {"format", "unit", "total_ms", "chapters"})
        self.assertEqual(len(summary["chapters"]), 8)
        self.assertEqual(summary["total_ms"], 3680)
        self.assertEqual(summary["chapters"][0], {
            "chapter": 1, "scene": 1200, "reading": 430, "puzzle": 50, "exploration": 2000, "total_ms": 3680,
        })
        self.assertTrue(all(c["total_ms"] == 0 for c in summary["chapters"][1:]))
        data, projection = read_frame(self.app.store.path, root["run_id"])
        self.assertFalse({"timing_summary", "timing_enabled", "reading_index"} & projection.keys())
        self.assertNotIn(CLIENT, json.dumps([data, projection, loaded]))
        with closing(sqlite3.connect(self.app.store.path)) as db:
            value = db.execute("SELECT client_hash FROM playtime_delivery").fetchone()[0]
            self.assertEqual(len(value), 32)
            self.assertNotIn(CLIENT.encode(), value)
        self.request("forget", root)
        self.request("forget", root)
        self.assertIsNone(self.request("summary", root)["timing_summary"])
        self.request("timing", {**tick, "seq": 3, "reading_index": 2}, code=409)
        self.assertEqual(self.request("state")["reading_index"], 1)
        self.request("timing", {**where, "reading_index": 2})
        self.assertEqual(self.request("state")["reading_index"], 2)
        with closing(sqlite3.connect(self.app.store.path)) as db:
            self.assertEqual(db.execute("SELECT COUNT(*) FROM playtime_delivery").fetchone()[0], 0)
            self.assertEqual(db.execute("SELECT COUNT(*) FROM playtime").fetchone()[0], 0)
            self.assertEqual(db.execute("PRAGMA foreign_key_check").fetchall(), [])
        # A retry of new must not opt a player back in after erasure.
        self.assertFalse(self.request("new", {"campaign": True, "timing": True,
                                              "request_id": "opening"})["timing_enabled"])

    def test_real_task_notes_restart_review_and_branch(self):
        source = self.request("new", {"campaign": True, "timing": True, "request_id": "opening"})
        root = {"run_id": source["run_id"]}
        self.request("timing", {**location(source), "reading_index": 1})
        clock = self.step(source, "visit:clock")
        task = clock["chronicle"]["task"]
        self.assertEqual(task["kind"], "dial")
        self.assertFalse({"answer", "why", "replies", "delta"} & task.keys())
        self.request("timing", {**location(source), **TICK}, code=409)
        for invalid in (True, [False], {"option": 1, "proof": ["bad id"]}):
            self.request("act", self.action(clock, "solve", "invalid", answer=invalid), code=400)
        self.request("act", self.action(clock, "summation", "invalid", answers=[True], proof=[]), code=400)
        self.request("act", self.action(clock, "wait", "wait", until=180), code=422)
        tasks = {scene["id"]: scene["task"] for scene in chapter(1)["scenes"]}
        answer = list(tasks["clock"]["answer"])
        wrong = [(answer[0] + 1) % len(task["wheels"][0]), *answer[1:]]
        retry = self.step(clock, "solve", answer=wrong)
        self.assertEqual(retry["time"], clock["time"])
        self.assertEqual(retry["chronicle"]["task"]["attempts"], 1)
        self.assertFalse(retry["evidence"])
        first = self.step(retry, "solve", answer=answer)
        study = self.step(first, "move:S")
        desk = self.step(study, "visit:desk")
        second = self.step(desk, "solve", answer=tasks["desk"]["answer"])
        first_id, second_id = [e["id"] for e in second["evidence"]]
        note = {"from": first_id, "to": second_id, "relation": "待核对", "at": second["revision"],
                "text": "PRIVATE-CAMPAIGN-NOTE"}
        self.request("notes", {**location(second), "notes": [{**note, "from": "c8:unseen"}],
                               "request_id": "bad-note"}, code=422)
        self.request("notes", {**location(second), "notes": [note], "request_id": "add"})
        self.request("timing", {**location(second), **TICK})
        saved = self.request("state")
        self.close()
        self.start()
        self.assertEqual(self.request("state"), saved)
        self.assertEqual(saved["notes"], [note])
        for frame in read_frame(self.app.store.path, source["run_id"]):
            self.assertNotIn(note["text"], json.dumps(frame))
        earlier = self.request("review", location(clock))
        self.assertFalse(earlier["actions"] or earlier["notes"] or earlier["evidence"])
        self.assertIsNone(earlier["timing_summary"])
        self.assertEqual(earlier["chronicle"]["task"], task)
        self.assertEqual(self.request("state"), saved)
        self.assertIsNone(self.request("new", {"campaign": True, "timing": True,
                                               "request_id": "opening"})["timing_summary"])
        branch = self.request("fork", location(first))
        self.assertEqual(branch["evidence"], first["evidence"])
        self.assertFalse(branch["notes"] or branch["timing_enabled"])
        self.assertEqual(self.request("review", {"run_id": branch["run_id"], "revision": 0})["reading_index"], 1)
        self.request("timing", {**location(branch), **TICK}, code=409)
        self.request("timing", {**location(branch), "reading_index": 1})
        self.assertEqual(self.request("state")["reading_index"], 1)
        self.assertEqual(self.request("review", location(first))["reading_index"], first["reading_index"])
        self.request("forget", root, code=409)
        self.request("summary", root, code=409)
        self.request("timing", {**location(second), **TICK}, code=409)
        other = self.step(branch, "visit:line")
        self.assertFalse(other["notes"] or other["timing_enabled"])
        self.assertNotIn(second["evidence"][1]["text"], json.dumps(other, ensure_ascii=False))
        self.assertEqual(self.request("load", root), saved)
        for snapshot in (clock, retry, first, study, desk, saved):
            expected = dict(snapshot, reviewing=True, actions=[], timing_summary=None, timing_enabled=False)
            self.assertEqual(self.request("review", location(snapshot)), expected)
        branch_with_note = self.request("fork", location(saved))
        self.assertEqual(branch_with_note["notes"], [note])
        self.assertFalse(branch_with_note["timing_enabled"])
        self.request("notes", {**location(branch_with_note), "notes": [], "request_id": "remove"})
        self.assertEqual(self.request("load", root), saved)
        with closing(sqlite3.connect(self.app.store.path)) as db:
            self.assertEqual(db.execute("PRAGMA integrity_check").fetchone()[0], "ok")
            self.assertEqual(db.execute("PRAGMA foreign_key_check").fetchall(), [])
            # Neither fork replicated the large immutable prefix.
            self.assertEqual(db.execute("SELECT COUNT(*) FROM chapter_events").fetchone()[0],
                             saved["revision"] + 2)

    def test_broken_suffix_preserves_earlier_frames(self):
        opening = self.request("new", {"campaign": True})
        later = self.step(opening, "move:S")
        with closing(sqlite3.connect(self.app.store.path)) as db:
            db.execute("UPDATE chapter_events SET chain=? WHERE checkpoint_id IN "
                       "(SELECT checkpoint_id FROM frame WHERE revision=?)", (b"corrupt", later["revision"]))
            db.commit()
        self.request("state", code=409)
        self.request("act", self.action(later, "move:H", "stop"), code=409)
        fork = self.request("fork", location(opening))
        self.assertEqual(self.step(fork, "move:S")["room"], "S")

    def test_two_chapters_share_no_clock_with_a_fork(self):
        state = self.request("new", {"campaign": True, "timing": True, "mode": "api"})
        self.assertFalse(state["api_ready"])  # Explicitly unconfigured, offline fallback only.
        self.request("timing", {**location(state), **TICK})
        for _ in range(80):
            command = next_command(state, optional=False)
            if command == "advance":
                break
            params = {"answer": task_input(state)} if command == "solve" else {}
            state = self.step(state, command, **params)
        self.assertEqual(state["chronicle"]["phase"], "interval")
        self.assertGreater(state["stats"]["fallback"], 0)
        self.assertEqual(state["timing_summary"]["total_ms"], 1630)
        next_chapter = self.step(state, "advance")
        self.assertEqual(next_chapter["chapter"], 2)
        self.request("timing", {**location(next_chapter), **TICK, "seq": 2,
                                "reading_index": 0, "durations": {"reading": 29876}})
        chapter_two = self.request("state")
        rows = chapter_two["timing_summary"]["chapters"]
        self.assertEqual([r["total_ms"] for r in rows], [1630, 29876] + [0] * 6)
        self.assertEqual(chapter_two["time"], next_chapter["time"])
        review = self.request("review", location(state))
        self.assertFalse(review["timing_summary"])
        self.assertNotIn(next_chapter["chronicle"]["beats"][0]["text"],
                         json.dumps(review, ensure_ascii=False))
        branch = self.request("fork", location(state))
        self.assertFalse(branch["timing_summary"] or branch["timing_enabled"])
        alternate = self.step(branch, "advance")
        self.assertIsNone(alternate["reading_index"])
        self.assertFalse(alternate["timing_enabled"])
        self.assertEqual(self.request("load", {"run_id": state["run_id"]}), chapter_two)


class CampaignPeerCommands(NativeSession):
    """Only the temporary 127.0.0.1 protocol double can receive these actions."""

    game_cls = source_cls = None

    def test_model_boundary_omits_bookmarks_counters_and_notes(self):
        with mock_source(extras=True) as peer:
            self.request("config", {"base_url": peer.base_url, "model": peer.model,
                                    "key": "fixture-only-key", "max_calls": 3})
            view = self.request("new", {"campaign": True, "timing": True, "mode": "api"})
            self.request("timing", {**location(view), **TICK, "reading_index": 1})
            self.assertEqual(peer.calls, [])
            for action in ("visit:clock", "solve", "visit:line", "solve"):
                params = {"answer": task_input(view)} if action == "solve" else {}
                view = self.request("act", self.action(view, action, f"step-{view['revision']}", **params))
            first, second = view["evidence"]
            note = {"from": first["id"], "to": second["id"], "relation": "待查",
                    "at": view["revision"], "text": "PRIVATE-NOTE-NOT-FOR-PROVIDER"}
            view = self.request("notes", {**location(view), "notes": [note], "request_id": "write"})
            view = self.request("act", self.action(view, "move:S", "enter"))
            desk = self.action(view, "visit:desk", "inspect")
            received = self.request("act", desk)
            self.assertEqual(self.request("act", desk), received)
            self.assertEqual(received["notes"], [note])
            self.assertEqual(received["stats"]["generated"], 3)
            self.assertEqual(received["api_remaining"], 0)
            self.assertEqual(len(peer.calls), 3)
            sent = json.dumps(peer.calls, ensure_ascii=False)
            for private in (note["text"], first["text"], CLIENT, view["run_id"], "fixture-only-key",
                            "reading_index", "timing_summary", "durations", "timing_enabled",
                            "answer", chapter(1)["caseboard"]["why"]):
                self.assertNotIn(private, sent)
            self.request("forget", {"run_id": view["run_id"]})
            self.assertEqual(len(peer.calls), 3)


if __name__ == "__main__":
    unittest.main()
