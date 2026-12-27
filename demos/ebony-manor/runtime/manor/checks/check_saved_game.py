"""Prove the real offline world's causal branches survive the command/save boundary."""

import json
from unittest.mock import patch

from manor.checks.check_rules import mock_source
from manor.checks.check_commands import NativeSession
from manor.checks.routes import D0, ROUTES
from manor.er_gateway import Gateway
from manor.replay import read_frame, replay


class TestSavedGame(NativeSession):
    game_cls = source_cls = None  # Actual runtime classes, never configured for a remote provider.

    @patch.object(Gateway, "_send", side_effect=AssertionError("No external calls"))
    def test_full_estate_reopens_in_an_added_room(self, transport):
        compact = self.request("new", {"full": False})
        self.assertNotIn("move:D", {x["id"] for x in compact["actions"]})
        initial = self.request("new", {"full": True, "community": True})
        entered = self.play(initial, [("move:D", {})])
        self.assertEqual(entered["room"], "D")
        self.close()
        self.start()
        self.assertEqual(self.request("state"), entered)
        child = self.request("fork", {"run_id": entered["run_id"], "revision": 1})
        self.assertTrue(child["community"] and child["full"])
        self.assertEqual(child["room"], "D")
        self.assertIn("move:H", {x["id"] for x in child["actions"]})
        self.assertTrue(self.request("saves")["saves"][0]["full"])
        transport.assert_not_called()

    def play(self, state, steps):
        for action, params in steps:
            self.assertIn(action, [x["id"] for x in state["actions"]])
            previous = state["revision"]
            body = self.action(state, action, f"click-{previous}", **params)
            state = self.request("act", body)
            self.assertEqual(state["revision"], previous + 1)
            self.assertFalse({"world", "audit", "active", "inputs"} & state.keys())
        return state

    @patch.object(Gateway, "_send", side_effect=AssertionError("No external calls"))
    def test_cascade_restart_and_alternative_timeline(self, transport):
        start = self.request("new", {"mode": "offline"})
        prefix = self.play(start, D0)
        self.assertEqual(prefix["time"], 110)
        location = {"run_id": start["run_id"], "revision": prefix["revision"]}
        intervened = self.play(prefix, ROUTES["D1"][len(D0):])
        self.assertEqual(intervened["ending"]["id"], "F7")
        # Simulate exiting the game, starting again and observing an earlier moment.
        self.close()
        self.start()
        self.assertEqual(self.request("state"), intervened)
        view = self.request("review", location)
        self.assertEqual(view["history"], prefix["history"])
        self.assertIsNone(view["ending"])
        self.assertEqual(self.request("state"), intervened)
        fork = self.request("fork", location)
        self.assertEqual(fork["parent_id"], start["run_id"])
        self.assertEqual(fork["evidence"], prefix["evidence"])
        unassisted = self.play(fork, ROUTES["D2"][len(D0):])
        self.assertEqual(unassisted["ending"]["id"], "F2")
        self.assertEqual(unassisted["time"], intervened["time"])
        # Independent reconstruction uses accepted rules only, without touching the live run.
        for result in [intervened, unassisted]:
            game = replay(*read_frame(self.app.store.path, result["run_id"]))
            self.assertEqual(game.view()["ending"], result["ending"])
        self.assertEqual(self.request("state"), unassisted)
        transport.assert_not_called()

    @patch.object(Gateway, "_send", side_effect=AssertionError("No external calls"))
    def test_no_key_fallback_and_community(self, transport):
        start = self.request("new", {"mode": "api", "community": True})
        self.assertFalse(start["api_ready"])
        finish = self.play(start, ROUTES["F8"])
        self.assertEqual(finish["ending"]["id"], "F8")
        self.assertGreater(finish["stats"]["fallback"], 0)
        self.assertEqual(finish["stats"]["generated"], 0)
        transport.assert_not_called()

    @patch.object(Gateway, "_send", side_effect=AssertionError("No external calls"))
    def test_notes_are_local_revision_scoped_and_branch_safe(self, transport):
        initial = self.request("new", {})
        prefix = self.play(initial, D0)
        source = {"run_id": initial["run_id"], "revision": prefix["revision"]}
        note = {"at": prefix["revision"], "from": "E1", "to": "E3",
                "relation": "相互支持", "text": "PRIVATE-HYPOTHESIS"}
        body = {**source, "notes": [note], "request_id": "add"}
        for i, (alter, code) in enumerate([
            ({"from": "E5"}, 422), ({"from": "E3"}, 422),
            ({"at": 0}, 422), ({"text": "a" * 321}, 400), ({"text": "x\x00"}, 400),
            ({"state": "display-only"}, 400),
        ]):
            self.request("notes", {**body, "notes": [{**note, **alter}], "request_id": f"bad-{i}"},
                         code=code)
        with_note = self.request("notes", body)
        self.assertEqual(with_note, {**prefix, "notes": [note]})
        self.assertEqual(self.request("notes", body), with_note)
        self.request("notes", {**body, "request_id": "stale",
                               "notes": [{**note, "text": "lost edit"}]}, code=409)
        # Deleting one step later must not alter earlier history.
        onward = self.play(with_note, ROUTES["D1"][len(D0):len(D0) + 1])
        self.assertEqual(onward["notes"], [note])
        cleared = self.request("notes", {**source, "revision": onward["revision"],
                                         "notes": [], "request_id": "remove"})
        self.assertEqual(cleared["notes"], [])
        self.assertEqual(self.request("review", source)["notes"], [note])
        self.assertEqual(self.request("review", {**source, "revision": 0})["notes"], [])
        fork = self.request("fork", source)
        self.assertEqual(fork["notes"], [note])
        self.close()
        self.start()
        self.assertEqual(self.request("state"), fork)
        for uid in (initial["run_id"], fork["run_id"]):
            data, view = read_frame(self.app.store.path, uid)
            self.assertNotIn("PRIVATE-HYPOTHESIS", json.dumps([data, view]))
        transport.assert_not_called()

    def test_local_protocol_double_survives_disconnect_and_replay(self):
        """The only provider in this test is our own in-process 127.0.0.1 server."""
        with mock_source(extras=True) as local:
            self.request("config", {"base_url": local.base_url, "model": local.model,
                                    "key": "fixture-only-key"})
            self.assertEqual(local.calls, [])  # Configuring alone consumes no calls.
            initial = self.request("new", {"mode": "api"})
            self.assertTrue(initial["api_ready"])
            moved = self.play(initial, ROUTES["D1"][:1])
            body = self.action(moved, "search", "same-click")
            searched = self.request("act", body)
            self.assertEqual(self.request("act", body), searched)
            self.assertEqual(len(local.calls), 1)
            before = self.play(searched, ROUTES["D1"][2:-1])
            self.assertGreater(before["stats"]["generated"], 0)
            self.assertEqual(before["stats"]["fallback"], 0)
            actors = {request["context"]["actor"] for request in local.calls}
            self.assertTrue({"butler", "doctor", "merchant"} <= actors)
        self.close()
        self.start()
        with patch.object(Gateway, "_send", side_effect=AssertionError("Unexpected call")) as transport:
            continued = self.request("state")
            self.assertFalse(continued["api_ready"])
            self.assertEqual(continued["revision"], before["revision"])
            finish = self.play(continued, ROUTES["D1"][-1:])
            self.assertEqual(finish["ending"]["id"], "F7")
            self.assertEqual(finish["stats"]["fallback"], 1)
            data, view = read_frame(self.app.store.path, initial["run_id"])
            self.assertNotIn("fixture-only-key", json.dumps(data))
            self.assertEqual(replay(data, view).view(), view)
            transport.assert_not_called()

    def test_last_provider_status_only_belongs_to_this_session(self):
        for settings, expected in (
            ({"status": 401}, "凭据"),
            ({"status": 429}, "限流"),
            ({"content": "malformed-provider-content"}, "响应格式"),
            ({"mutate": lambda reply: reply.update(extra="private-overreach")}, "规则未通过校验"),
            ({"extras": True}, "已采用联网规则"),
        ):
            with self.subTest(expected=expected), mock_source(**settings) as peer:
                config = {"base_url": peer.base_url, "model": peer.model, "key": "fixture-only-key"}
                self.assertNotIn("api_last", self.request("config", config))
                view = self.request("new", {"campaign": True, "mode": "api"})
                self.assertNotIn("api_last", view)
                result = self.request("act", self.action(view, "visit:clock"))
                latest = result["api_last"]
                self.assertEqual(set(latest), {"source", "elapsed_ms", "tokens", "reason"})
                self.assertIn(expected, latest["reason"])
                self.assertEqual(latest["source"], "online" if "extras" in settings else "fallback")
                self.assertGreaterEqual(latest["elapsed_ms"], 0)
                self.assertEqual(latest["tokens"], 744 if "mutate" in settings or "extras" in settings else None)
                self.assertEqual(self.request("state")["api_last"], latest)
                self.assertNotIn("api_last", self.request("review", {"run_id": view["run_id"], "revision": 0}))
                self.assertNotIn("api_last", self.request("config", {}))
                self.assertNotIn("api_last", self.request("state"))
                self.assertEqual(len(peer.calls), 1)
                private, public = read_frame(self.app.store.path, view["run_id"])
                archive = json.dumps([private, public], ensure_ascii=False)
                for val in ("api_last", "fixture-only-key", "malformed-provider-content", "private-overreach"):
                    self.assertNotIn(val, archive)
