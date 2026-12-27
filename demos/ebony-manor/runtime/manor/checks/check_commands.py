"""Local commands and SQLite checks with isolated fixture worlds."""

from concurrent.futures import ThreadPoolExecutor
from contextlib import closing
from copy import deepcopy
import json
from pathlib import Path
import sqlite3
import tempfile
import time
import unittest

from manor.er_gateway import Gateway
from manor.commands import ManorApp
from manor.event_rules import RuleSource
from manor.game import Game
from manor.storage import RequestError


class _FixtureGame:
    """Small in-memory world with secrets intentionally excluded by view()."""

    calls = 0
    seen_modes: list[tuple[bool, bool]] = []

    def __init__(self, data):
        self.data = data
        self.revision = data["revision"]

    @classmethod
    def new(cls, community=False, full=False):
        return cls({"community": community, "full": full, "revision": 0, "room": "H", "ending": None,
                    "secret": "UNSEEN_EVENT", "history": []})

    @classmethod
    def restore(cls, data):
        return cls(data)

    def dump(self):
        return deepcopy(self.data)

    def view(self):
        return {**{k: v for k, v in self.data.items() if k != "secret"},
                "time": self.revision * 10, "actions": [{"id": "move:S"}]}

    def act(self, action, params, source):
        type(self).calls += 1
        type(self).seen_modes.append((source.requested, source.ready))
        if action == "slow":
            time.sleep(.04)
        if action == "fail":
            self.data["room"] = "B"
            raise ValueError("行动不可用。")
        if action == "finish":
            self.data["ending"] = {"id": "F1", "title": "结案"}
        if action.startswith("move:"):
            self.data["room"] = action.split(":")[1]
        self.revision += 1
        self.data["revision"] = self.revision
        self.data["history"].append(action)


class NativeSession(unittest.TestCase):
    game_cls: type | None = _FixtureGame
    source_cls: type | None = Gateway

    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.data = Path(self.tmp.name) / "我的存档"
        _FixtureGame.calls = 0
        _FixtureGame.seen_modes = []
        self.start()

    def start(self):
        self.app = ManorApp(self.data, self.game_cls or Game, self.source_cls or RuleSource)

    def close(self):
        self.app = None

    def request(self, path, data=None, *, code=200):
        body = json.loads(json.dumps(data or {}))
        try:
            result = self.app.handle(path, body)
        except RequestError as exc:
            self.assertEqual(exc.status, code, str(exc))
            return {"error": str(exc)}
        self.assertEqual(200, code)
        wire = json.dumps(result)
        self.assertNotIn("UNSEEN_EVENT", wire)
        self.assertNotIn("fixture-only-key", wire)
        return json.loads(wire)

    @staticmethod
    def action(state, action="move:S", token="r1", **params):
        return {"run_id": state["run_id"], "revision": state["revision"], "request_id": token,
                "action": action, "params": params}


class TestTransactions(NativeSession):
    def test_full_estate_is_a_per_run_setting(self):
        self.request("new", {"full": "false"}, code=400)
        basic = self.request("new", {})
        estate = self.request("new", {"community": True, "full": True})
        branch = self.request("fork", {"run_id": estate["run_id"], "revision": 0})
        self.assertTrue(branch["full"] and branch["community"])
        flags = {s["run_id"]: s["full"] for s in self.request("saves")["saves"]}
        self.assertEqual(flags, {basic["run_id"]: False, estate["run_id"]: True, branch["run_id"]: True})

    def test_restore_fork_and_frozen_review(self):
        self.assertIsNone(self.request("state")["run_id"])
        initial = self.request("new", {"community": True, "request_id": "start"})
        self.assertEqual(initial, self.request("new", {"community": True, "request_id": "start"}))
        moved = self.request("act", self.action(initial))
        self.assertEqual(moved["room"], "S")
        end = self.request("act", self.action(moved, "finish", "r2"))
        self.assertEqual(end["ending"]["id"], "F1")
        root = {"run_id": initial["run_id"]}
        self.request("act", self.action(end, "move:H", "r3"), code=409)
        self.request("fork", {**root, "revision": 2}, code=409)
        child = self.request("fork", {**root, "revision": 1})
        self.assertEqual(child["parent_id"], root["run_id"])
        self.assertEqual(child["fork_revision"], 1)
        self.assertIsNone(child["ending"])
        alternative = self.request("act", self.action(child, "move:B", "r2"))
        self.assertEqual(alternative["room"], "B")
        history = self.request("review", {**root, "revision": 0})
        self.assertTrue(history["reviewing"])
        self.assertEqual(history["actions"], [])
        self.assertEqual(history["room"], "H")
        self.assertEqual(history["history"], [])
        self.assertEqual(self.request("state"), alternative)
        self.assertEqual(self.request("load", root), end)
        self.assertEqual(len(self.request("saves")["saves"]), 2)
        self.close()
        self.start()
        self.assertEqual(self.request("state"), end)
        child_id = {"run_id": child["run_id"]}
        self.assertEqual(self.request("load", child_id), alternative)
        # Retry of the original movement must not switch the current save back.
        self.assertEqual(self.request("act", self.action(initial)), moved)
        self.assertEqual(self.request("state"), alternative)
        grandchild = self.request("fork", {**child_id, "revision": 0})
        self.assertEqual(grandchild["history"], [])
        self.assertEqual(grandchild["room"], "H")
        self.assertFalse(grandchild["ending"])
        self.assertEqual(_FixtureGame.calls, 3)
        with closing(sqlite3.connect(self.app.store.path)) as db:
            self.assertEqual(db.execute("SELECT COUNT(*) FROM checkpoint").fetchone()[0], 4)
            self.assertEqual(db.execute("PRAGMA integrity_check").fetchone()[0], "ok")

    def test_atomic_retries_and_revision_checks(self):
        state = self.request("new", {})
        body = self.action(state, "slow")
        with ThreadPoolExecutor(max_workers=6) as executor:
            copies = list(executor.map(lambda _: self.request("act", body), range(6)))
        self.assertEqual(_FixtureGame.calls, 1)
        self.assertTrue(all(x == copies[0] for x in copies))
        self.assertEqual(copies[0]["revision"], 1)
        self.request("act", self.action(state, "move:H"), code=409)
        self.request("act", self.action(state, "move:H", "other"), code=409)
        self.assertEqual(_FixtureGame.calls, 1)
        self.request("act", self.action(copies[0], "fail", "reject"), code=422)
        self.assertEqual(self.request("state"), copies[0])
        self.request("act", self.action(state, "wait", until=True), code=400)
        self.request("act", {**body, "revision": False}, code=400)
        self.request("act", {**body, "request_id": ""}, code=400)
        self.request("act", {**body, "params": {"extra": 1}}, code=400)
        self.request("mode", {"run_id": state["run_id"], "mode": "debug"}, code=400)
        self.request("review", {"run_id": state["run_id"], "revision": 88}, code=404)
        self.request("load", {"run_id": "f" * 32}, code=404)

    def test_config_memory_only_and_disabled_when_offline(self):
        settings = {"base_url": "http://127.0.0.1:1/v1", "model": "fixture", "key": "fixture-only-key"}
        for bad in ("http://example.invalid", "https://example.invalid?key=x", "file:///c:/users",
                    "https://host:password@localhost", "https://example.invalid/#fragment"):
            self.request("config", {**settings, "base_url": bad}, code=400)
        state = self.request("new", {"mode": "api"})
        self.assertFalse(state["api_ready"])
        before = self.request("act", self.action(state))
        public = self.request("config", settings)
        self.assertEqual(public, {"model": "fixture", "api_ready": True})
        after = self.request("act", self.action(before, "move:H", "r2"))
        self.assertTrue(after["api_ready"])
        self.request("mode", {"run_id": state["run_id"], "mode": "offline"})
        offline = self.request("act", self.action(after, "move:G", "r3"))
        self.assertEqual(offline["mode"], "offline")
        self.assertEqual(_FixtureGame.seen_modes, [(True, False), (True, True), (False, False)])
        self.close()
        self.start()
        self.assertFalse(self.request("state")["api_ready"])
        self.assertEqual(self.request("state")["model"], "")
        for path in self.data.iterdir():
            self.assertNotIn(b"fixture-only-key", path.read_bytes())
        self.request("config", settings)
        self.assertFalse(self.request("config", {})["api_ready"])

    def test_bad_checkpoint_kept_for_recovery(self):
        root = self.request("new", {})
        self.request("act", self.action(root))
        with closing(sqlite3.connect(self.app.store.path)) as db:
            db.execute("UPDATE checkpoint SET contents=? WHERE revision=1", (b"bad",))
            db.commit()
        self.request("state", code=409)
        child = self.request("fork", {"run_id": root["run_id"], "revision": 0})
        self.assertEqual(child["revision"], 0)
        self.assertEqual(len(self.request("saves")["saves"]), 2)

    def test_inactive_save_cannot_change_another_branch(self):
        original = self.request("new", {"mode": "api"})
        sent = self.action(original)
        moved = self.request("act", sent)
        branch = self.request("fork", {"run_id": original["run_id"], "revision": 0})
        self.request("act", self.action(moved, "move:H", "late"), code=409)
        self.request("mode", {"run_id": moved["run_id"], "mode": "offline"}, code=409)
        self.assertEqual(self.request("act", sent), moved)
        self.assertEqual(self.request("state"), branch)
        self.assertEqual(_FixtureGame.calls, 1)
        self.request("load", {"run_id": original["run_id"]})
        self.assertEqual(self.request("act", self.action(moved, "move:H", "late"))["revision"], 2)
