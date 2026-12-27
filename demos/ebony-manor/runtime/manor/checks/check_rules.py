"""Loopback-only checks for event synthesis, untrusted inputs and exact replay.

Run from runtime/ with python -m unittest manor.checks.check_rules.
Nothing in this module needs a credential or contacts a real model.
"""
from __future__ import annotations

from contextlib import contextmanager
from copy import deepcopy
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json
import threading
import time
import unittest
from unittest.mock import patch

from manor.er_catalog import EVIDENCE, _COST
from manor.event_rules import RuleSource, validate_npc, validate_player


def scripted_reply(data, choices=None, extras=False):
    """Untrusted provider double: the wire contract is its only input."""
    offers = data["offers"]
    actor = data["context"]["actor"]
    choice = (choices or {}).get(actor)
    option = next((o for o in offers if choice and o.get("choice") == choice), offers[0])
    duration = option["duration"]
    steps, when = [], {}
    for op, info in option["operations"].items():
        if info["optional"] and not extras:
            continue
        lo, hi = info["range"]
        parents = info["must_follow"]
        if op == "resolve":
            parents = list(when)
        t = max(lo, max([when[p] + 1 for p in parents] or [0]))
        # Purposefully choose a different clock than the offline library.
        if t < hi:
            t = min(hi, t + 1)
        when[op] = t
        steps.append({"id": op, "op": op, "at": t, "batch": f"g{t}",
                      "after": list(parents), "checked": info["checked"],
                      "effects": [info["effect"]]})
    reply = {"request_id": data["request_id"], "action": data["action"],
             "duration": duration, "steps": steps}
    if "choice" in option:
        reply["choice"] = option["choice"]
    return reply


def compact(reply):
    """Serialize every field of each operation without repeating object keys."""
    reply["steps"] = [
        [s["id"], s["at"], s["op"], s["after"], s["batch"], s["checked"], s["effects"][0]]
        for s in reply["steps"]
    ]
    return reply


@contextmanager
def mock_source(*, choices=None, mutate=None, timeout=3.0, delay=0, status=200,
                extras=False, content=None, headers=None):
    """Yield a RuleSource using an isolated, ephemeral in-process HTTP peer.

    source.calls is the ordered list of projected request messages. mutate(reply)
    may edit a generated proposal in-place or replace it by returning a dict.
    """
    calls = []
    paths = []

    class Handler(BaseHTTPRequestHandler):
        def log_message(self, *_args):
            pass

        def do_POST(self):
            paths.append(self.path)
            payload = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
            request = json.loads(payload["messages"][-1]["content"])
            calls.append(request)
            reply = scripted_reply(request, choices=choices, extras=extras)
            if mutate is not None:
                changed = mutate(reply)
                if changed is not None:
                    reply = changed
            raw = json.dumps(reply) if content is None else content
            envelope = {"choices": [{"finish_reason": "stop", "message": {"content": raw}}],
                        "usage": {"prompt_tokens": 654, "completion_tokens": 90, "total_tokens": 744}}
            buffer = json.dumps(envelope).encode()
            if delay:
                time.sleep(delay)
            try:
                self.send_response(status)
                self.send_header("Content-Type", "application/json")
                self.send_header("Content-Length", str(len(buffer)))
                for k, v in (headers or {}).items():
                    self.send_header(k, v)
                self.end_headers()
                self.wfile.write(buffer)
            except (BrokenPipeError, ConnectionResetError, ConnectionAbortedError):
                pass

    with ThreadingHTTPServer(("127.0.0.1", 0), Handler) as server:
        thread = threading.Thread(target=server.serve_forever, args=(0.01,), daemon=True)
        thread.start()
        try:
            src = RuleSource(f"http://127.0.0.1:{server.server_port}/v1", "loopback-fixture",
                             timeout=timeout)
            src.calls = calls
            src.paths = paths
            yield src
        finally:
            server.shutdown()
            thread.join(2)


class PlayerRuleTests(unittest.TestCase):
    def setUp(self):
        self.ctx = {
            "time": 65, "room": "B", "lights": True,
            "evidence": list(EVIDENCE),
            "cited": ["E1", "E2", "E4"], "prior_quote": True,
            "sources": {k: f"private-event-{k}" for k in (
                *EVIDENCE, "consent", "verified"
            )},
        }

    def test_all_contracts_compile_offline_and_in_network_protocol(self):
        from manor.case import ACTIONS, DIRECT, TOPIC
        # The six-zone and full estate can use one vocabulary without exposing
        # interactions from disabled packs in the local menu.
        self.assertEqual(_COST, {k: v.minutes for k, v in ACTIONS.items() if k not in DIRECT})
        self.assertEqual(set(EVIDENCE), set(TOPIC.values()) | {"TX"})
        with mock_source(extras=True) as api:
            for action, duration in _COST.items():
                with self.subTest(action=action):
                    offline = RuleSource().player(action, duration, self.ctx)
                    remote = api.player(action, duration, self.ctx)
                    self.assertEqual(offline["source"], "offline")
                    self.assertEqual(remote["source"], "online", remote["reason"])
                    # The wire fixture has no saved plan. It authors an independent
                    # legal DAG with a corroboration operation at each opportunity.
                    self.assertGreater(len(remote["steps"]), len(offline["steps"]))
                    for plan in [offline, remote]:
                        persisted = json.loads(json.dumps(plan))
                        self.assertEqual(validate_player(persisted, action, duration, self.ctx), plan)
                        self.assertEqual(plan["steps"][-1]["at"], duration)
                        self.assertEqual(plan["steps"][-1]["effects"], ["resolve:" + action])
                    self.assertEqual(remote["usage"]["total_tokens"], 744)
                    self.assertNotIn("cached_tokens", remote["usage"])
            self.assertEqual(len(api.calls), len(_COST))
            self.assertEqual(set(api.paths), {"/v1/chat/completions"})

    def test_compact_transport_preserves_dynamic_graph_and_claims(self):
        with mock_source(mutate=compact, extras=True) as condensed, mock_source(extras=True) as legacy:
            for action, duration in _COST.items():
                with self.subTest(action=action):
                    new = condensed.player(action, duration, self.ctx)
                    old = legacy.player(action, duration, self.ctx)
                    self.assertEqual(new["source"], "online", new["reason"])
                    self.assertEqual(new["steps"], old["steps"])
                    self.assertEqual(new["claim_refs"], old["claim_refs"])
                    self.assertEqual(validate_player(new, action, duration, self.ctx), new)

    def test_compact_transport_cannot_drop_or_extend_an_operation(self):
        def missing_edge(reply):
            compact(reply)["steps"][1][3] = []
        def missing_effect(reply):
            compact(reply)["steps"][0].pop()
        def override_effect(reply):
            compact(reply)["steps"][-1][-1] = "give:TX"
        def inject_field(reply):
            compact(reply)["steps"][0].append("grant:PA")
        for mutation in (missing_edge, missing_effect, override_effect, inject_field):
            with self.subTest(case=mutation.__name__), mock_source(mutate=mutation) as api:
                out = api.player("show:sleeve", 15, self.ctx)
                self.assertEqual(out["source"], "fallback")
                self.assertEqual(len(api.calls), 1)

    def test_expanded_room_witness_and_evidence_binding(self):
        from manor.case import NEEDS_LIGHT

        src = RuleSource()
        for code in "KDYWCIAT":
            ctx = {**self.ctx, "room": code}
            rule = src.player("inspect:" + code, 10, ctx)
            self.assertIn("at:" + code, rule["requires"])
            self.assertEqual("readable_at_completion" in rule["requires"], code in NEEDS_LIGHT)
        for who in ("cook", "pianist", "gardener", "hunter", "old_lady", "nurse", "maid"):
            rule = src.player("ask:" + who, 15, self.ctx)
            self.assertEqual(rule["reserve"], ["detective", who])
        with mock_source(mutate=compact, extras=True) as api:
            sleeve = api.player("show:sleeve", 15, {**self.ctx, "room": "A"})
            self.assertEqual(sleeve["claim_refs"], {"PA": "private-event-PA", "TM": "private-event-TM"})
            self.assertEqual(sleeve["reserve"], ["detective", "maid"])
            self.assertEqual(api.calls[0]["context"]["room"], "A")
            full = api.player("accuse", 10, {**self.ctx, "cited": list(EVIDENCE)})
            self.assertEqual(set(full["claim_refs"]), set(EVIDENCE))
            self.assertIn("TX", full["claim_refs"])
            self.assertNotIn("private-event", json.dumps(api.calls))
            with self.assertRaises(ValueError):
                api.player("show:sleeve", 15, {**self.ctx, "sources": {}})
            with self.assertRaises(ValueError):
                api.player("show:sleeve", 15, {**self.ctx, "evidence": []})
            self.assertEqual(len(api.calls), 2)

    def test_citation_is_tied_to_a_real_prior_event_in_this_run(self):
        offline = RuleSource()
        plan = offline.player("show:E1", 15, self.ctx)
        by_op = {s["op"]: s for s in plan["steps"]}
        self.assertEqual(by_op["cite_statement"]["checked"], ["B0"])
        self.assertEqual(by_op["cite_statement"]["batch"], by_op["present_exhibit"]["batch"])
        self.assertEqual(set(by_op["question_transfer"]["after"]), {"cite_statement", "present_exhibit"})
        self.assertEqual(by_op["question_transfer"]["at"], 5)
        self.assertEqual(plan["claim_refs"]["B0"], "private-event-B0")
        missing = deepcopy(self.ctx)
        del missing["sources"]["B0"]
        with self.assertRaises(ValueError):
            offline.player("show:E1", 15, missing)
        missing["prior_quote"] = False
        direct = offline.player("show:E1", 15, missing)
        self.assertNotIn("cite_statement", [s["op"] for s in direct["steps"]])
        self.assertNotIn("B0", direct["claim_refs"])
        self.assertIn("read_margin", [s["op"] for s in direct["steps"]])
        with self.assertRaises(ValueError):
            validate_player(plan, "show:E1", 15, missing)
        changed = deepcopy(self.ctx)
        changed["sources"]["B0"] = "different-branch"
        with self.assertRaises(ValueError):
            validate_player(plan, "show:E1", 15, changed)

    def test_model_can_reorder_independent_checks(self):
        def alternate(reply):
            steps = {s["op"]: s for s in reply["steps"]}
            steps["check_note"].update(at=3, after=["check_report"], batch="earlier")
            steps["compare_time"].update(at=6, batch="endtime")
            reply["steps"].reverse()
        with mock_source(mutate=alternate) as api:
            remote = api.player("verify", 15, self.ctx)
        self.assertEqual(remote["source"], "online", remote["reason"])
        self.assertEqual([s["at"] for s in remote["steps"]], [0, 1, 3, 6, 15])
        self.assertEqual(remote["steps"][2]["after"], ["check_report"])
        self.assertEqual(validate_player(remote, "verify", 15, self.ctx), remote)

    def test_rejects_unpublished_interactions_and_wrong_durations_locally(self):
        with mock_source() as api:
            for action, minutes in (("move:S", 10), ("ask:writer", 15), ("search", 1),
                                    ("wait", 1), ("accuse", 10.0), ("hang_lamp", True)):
                with self.subTest(action=action), self.assertRaises(ValueError):
                    api.player(action, minutes, self.ctx)
            self.assertEqual(api.calls, [])

    def test_malformed_graph_fails_closed_and_only_once(self):
        # All changes are made *after* the fixture authored a legitimate plan.
        def step(obj, name):
            return next(s for s in obj["steps"] if s["op"] == name)
        cases = {
            "missing": lambda obj: obj.update(steps=obj["steps"][:-1]),
            "stale": lambda obj: obj.update(request_id="old"),
            "action": lambda obj: obj.update(action="accuse"),
            "duration": lambda obj: obj.update(duration=10),
            "extra": lambda obj: obj.update(world={"ending": "F7"}),
            "unpublished": lambda obj: step(obj, "resolve").update(op="change_ending"),
            "injected": lambda obj: step(obj, "resolve").update(effects=["give:E5"]),
            "invalid_type": lambda obj: step(obj, "resolve").update(at=True),
            "shorten": lambda obj: step(obj, "resolve").update(at=14),
            "negative": lambda obj: step(obj, "cite_statement").update(at=-1),
            "duplicate": lambda obj: step(obj, "resolve").update(id="cite_statement"),
            "same_prestate": lambda obj: step(obj, "cite_statement").update(after=["present_exhibit"]),
            "split_batch": lambda obj: step(obj, "cite_statement").update(batch="not_shared"),
            "reuse_batch": lambda obj: step(obj, "resolve").update(batch="g0"),
            "missing_cause": lambda obj: step(obj, "question_transfer").update(after=["present_exhibit"]),
            "forged": lambda obj: step(obj, "cite_statement").update(checked=["E4"]),
            "deleted": lambda obj: step(obj, "cite_statement").update(checked=[]),
            "wrong_field": lambda obj: step(obj, "cite_statement").update(title="new text"),
            "cycle": lambda obj: step(obj, "question_transfer").update(after=["resolve"]),
            "missing_parent": lambda obj: step(obj, "resolve").update(after=["old_step"]),
            "dropped_check": lambda obj: step(obj, "resolve").update(after=["question_transfer"]),
            "invalid_id": lambda obj: step(obj, "cite_statement").update(id="../state"),
        }
        local = RuleSource().player("show:E1", 15, self.ctx)
        for name, mutate in cases.items():
            with self.subTest(case=name), mock_source(mutate=mutate, extras=True) as api:
                plan = api.player("show:E1", 15, self.ctx)
                self.assertEqual(plan["source"], "fallback", plan)
                self.assertEqual(plan["steps"], local["steps"])
                self.assertEqual(len(api.calls), 1)
                self.assertEqual(validate_player(plan, "show:E1", 15, self.ctx), plan)

    def test_saved_rules_are_not_reinterpreted_or_silently_repaired(self):
        with mock_source() as api:
            original = api.player("search", 20, self.ctx)
        self.assertEqual(original["source"], "online")
        for bad in (
            {**original, "source": "offline"},
            {**original, "requires": []},
            {**original, "steps": original["steps"][:-1]},
            {**original, "extra": 1},
            {**original, "steps": [{**original["steps"][0], "label": "伪造标签"}, *original["steps"][1:]]},
            {**original, "steps": [{**original["steps"][0], "effects": ["ending"]}, *original["steps"][1:]]},
        ):
            with self.assertRaises(ValueError):
                validate_player(bad, "search", 20, self.ctx)
        with self.assertRaises(ValueError):
            validate_player(original, "search", 20, {**self.ctx, "time": 66})
        with patch("http.client.HTTPConnection.request", side_effect=AssertionError("unexpected network")):
            self.assertEqual(validate_player(original, "search", 20, self.ctx), original)
            self.assertEqual(RuleSource().player("search", 20, self.ctx)["source"], "offline")

    def test_model_only_sees_the_public_projection(self):
        private = {"secret_killer": "xyz", "queue": ["future"], "key": "sensitive-user-value",
                   "run_id": "private-owner", "history": ["not-visible"], "hidden": ["ending"]}
        with mock_source() as api:
            reply = api.player("show:E1", 15, {**self.ctx, **private})
            self.assertEqual(reply["source"], "online")
            data = json.dumps(api.calls)
            self.assertNotIn("private-event", data)
            for item in private.values():
                self.assertNotIn(json.dumps(item), data)
            self.assertIn("B0", api.calls[0]["context"]["sources"])
            self.assertEqual(reply["claim_refs"]["B0"], "private-event-B0")


class NpcRuleTests(unittest.TestCase):
    def test_maid_and_nurse_handover_lifetimes_and_knowledge(self):
        for actor, room, partner, token, choice, target, duration in (
            ("maid", "A", "nurse", "sleeve", "seek_nurse", "I", 20),
            ("maid", "A", "nurse", "sleeve", "stay", "A", 0),
            ("maid", "I", "nurse", "sleeve", "tell_nurse", "nurse", 5),
            ("maid", "I", "nurse", "sleeve", "withdraw", "A", 20),
            ("nurse", "I", "doctor", "maid_note", "seek_physician", "H", 20),
            ("nurse", "I", "doctor", "maid_note", "stay", "I", 0),
            ("nurse", "H", "doctor", "nurse_note", "tell_doctor", "doctor", 5),
            ("nurse", "H", "doctor", "maid_note", "withdraw", "I", 20),
        ):
            with self.subTest(actor=actor, choice=choice), mock_source(mutate=compact) as src:
                ctx = {"time": 65, "room": room, "actor": actor, "partner": partner,
                       "sources": {token: "private-id", "PA": "sealed-evidence"},
                       "evidence": ["PA", "TX"], "deadline": 200}
                plan = src.npc(actor, [choice], ctx, choice)
                self.assertEqual(plan["source"], "online", plan["reason"])
                self.assertEqual(plan["claim_refs"], {token: "private-id"})
                self.assertNotIn("evidence", src.calls[0]["context"])
                self.assertEqual(src.calls[0]["context"]["partner"], partner)
                self.assertEqual(src.calls[0]["context"]["sources"], [token])
                self.assertEqual(plan["duration"], duration)
                self.assertEqual(plan["target"], target)
                self.assertEqual(plan["reserve"], [actor, partner] if duration == 5 else [actor])
                if duration == 20:
                    milestones = {s["op"]: s["at"] for s in plan["steps"]}
                    self.assertEqual(milestones["corridor"], 10)
                    self.assertGreater(milestones[choice], 10)
                self.assertEqual(validate_npc(plan, actor, [choice], ctx), plan)

    def test_intermediate_room_and_second_hop_cannot_be_forged(self):
        def skip_corridor(reply):
            for event in reply["steps"]:
                if event["op"] == "corridor":
                    event.update(at=5, batch="g5")
        with mock_source(mutate=skip_corridor) as src:
            ctx = {"room": "A", "actor": "maid", "sources": {"sleeve": "ev-5"}}
            result = src.npc("maid", ["seek_nurse", "stay"], ctx, "stay")
            self.assertEqual((result["source"], result["choice"]), ("fallback", "stay"))
            with self.assertRaises(ValueError):
                src.npc("maid", ["tell_doctor"], ctx, "tell_doctor")
            self.assertEqual(len(src.calls), 1)

    def test_bounded_independent_npc_options_and_replay(self):
        for actor, location, choices, durations in (
            ("butler", "B", ["seek_doctor", "stay"], [10, 0]),
            ("butler", "H", ["relay", "return"], [5, 10]),
            ("doctor", "H", ["visit", "stay"], [10, 0]),
            ("merchant", "M", ["accept", "decline"], [5, 5]),
        ):
            context = {"time": 130, "room": location, "actor": actor, "sources": {
                "concern": "ev-private-1", "duty": "ev-private-2", "E5": "ev-private-3"},
                "known": ["当事人已提出顾虑"], "other_plans": "hidden_goal",
                "evidence": ["E5"], "goal": "协助", "deadline": 150}
            for choice, expected in zip(choices, durations):
                with self.subTest(choice=choice), mock_source(choices={actor: choice}) as src:
                    live = src.npc(actor, choices, context, choices[0], timeout=1)
                    self.assertEqual(live["source"], "online", live["reason"])
                    self.assertEqual(live["choice"], choice)
                    self.assertEqual(live["duration"], expected)
                    self.assertEqual(live["deadline"], 150)
                    self.assertEqual(live["on_blocked"], "replan")
                    self.assertEqual(live["steps"][-1]["at"], expected)
                    self.assertEqual(validate_npc(live, actor, choices, context), live)
                    with self.assertRaises(ValueError):
                        validate_npc(live, actor, [c for c in choices if c != choice], context)
                    data = json.dumps(src.calls)
                    for token in ("E5", "ev-private", "hidden_goal", "default", "evidence"):
                        self.assertNotIn(token, data)

    def test_agent_cannot_grant_another_actors_consent(self):
        with mock_source(mutate=lambda reply: reply.update(choice="accept")) as src:
            context = {"time": 140, "room": "H", "actor": "doctor", "sources": {"report": "ev-7"}}
            result = src.npc("doctor", ["visit", "stay"], context, "stay")
            self.assertEqual(result["source"], "fallback")
            self.assertEqual(result["choice"], "stay")
            self.assertEqual(result["duration"], 0)
            with self.assertRaises(ValueError):
                src.npc("doctor", ["accept", "stay"], context, "stay")
            with self.assertRaises(ValueError):
                src.npc("merchant", ["accept", "decline"], context, "accept")
            self.assertEqual(len(src.calls), 1)

    def test_budget_fallback_does_not_issue_a_call(self):
        with mock_source() as src:
            context = {"time": 150, "room": "M", "actor": "merchant"}
            result = src.npc("merchant", ["accept", "decline"], context, "decline", 0)
            self.assertEqual((result["choice"], result["reason"]), ("decline", "budget"))
            self.assertEqual(src.calls, [])


class GatewayTests(unittest.TestCase):
    def test_no_implicit_network_and_strict_url(self):
        with patch("http.client.HTTPConnection.request", side_effect=AssertionError("unexpected network")):
            s = RuleSource()
            self.assertFalse(s.ready)
            self.assertEqual(s.player("search", 20, {})["source"], "offline")
            s.requested = True
            self.assertEqual(s.player("search", 20, {})["source"], "fallback")
            self.assertFalse(RuleSource("https://nonexistent.invalid", "test").ready)
            for url in ("http://example.invalid", "file:///disk", "https://host/?secret=x",
                        "http://localhost@example.invalid", "https://bad%20host",
                        "https://host/user/../path", "https://host:65537", "https://x/y#name"):
                with self.subTest(url=url), self.assertRaises(ValueError):
                    RuleSource(url, "mock")
            for timeout in (0, -1, float("inf"), float("nan"), True):
                with self.assertRaises(ValueError):
                    RuleSource(timeout=timeout)
            with self.assertRaises(ValueError):
                RuleSource(key="bad\r\nheader")

    def test_base_url_variants(self):
        with mock_source() as api:
            root = api.base_url.removesuffix("/v1")
            for suffix, expected in (("", "/v1/chat/completions"), ("/v1/", "/v1/chat/completions"),
                                     ("/local/v1/chat/completions", "/local/v1/chat/completions")):
                src = RuleSource(root + suffix, "loopback-test")
                self.assertEqual(src.player("search", 20, {})["source"], "online")
                self.assertEqual(api.paths[-1], expected)
                src.requested = False
                self.assertEqual(src.player("search", 20, {})["source"], "offline")
            self.assertEqual(len(api.calls), 3)

    def test_timeout_late_answer_cannot_change_adopted_fallback(self):
        with mock_source(timeout=0.08, delay=0.4) as source:
            started = time.monotonic()
            plan = source.player("search", 20, {})
            self.assertLess(time.monotonic()-started, 0.35)
            self.assertEqual((plan["source"], plan["reason"]), ("fallback", "timeout"))
            frozen = deepcopy(plan)
            time.sleep(0.45)
            self.assertEqual(plan, frozen)
            self.assertEqual(len(source.calls), 1)

    def test_error_envelopes_are_sanitized_and_redirects_are_not_followed(self):
        with mock_source() as counter:
            for opts in ({"status": 429}, {"status": 401}, {"status": 500},
                         {"content": '{"op":"x","op":"y"}'}, {"content": '{"value":NaN}'},
                         {"content": "untrusted-value-to-redact"}, {"content": "a"*66000},
                         {"status": 307, "headers": {"Location": counter.base_url}}):
                with self.subTest(kind=list(opts)), mock_source(**opts) as peer:
                    out = peer.player("search", 20, {})
                    self.assertEqual(out["source"], "fallback")
                    self.assertNotIn("untrusted-value", json.dumps(out))
                    self.assertEqual(len(peer.calls), 1)
            self.assertEqual(counter.calls, [])


if __name__ == "__main__":
    unittest.main()
