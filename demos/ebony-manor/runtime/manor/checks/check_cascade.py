"""Audit the evidence behind D1–D4 without prescribing an NPC's hidden state.

The same three player actions (walk via H to R, then wait) leave the room
where the crucial intervention takes place. Verify provenance, occupied time,
knowledge, results and independent fallback, not just the ending label.
"""

import json
import unittest

from manor.checks.check_paths import evidence, options, records, saved
from manor.checks.check_rules import mock_source
from manor.checks.routes import D0, OFFSTAGE, P, RELAY, ROUTES, Decline, accuse, play, seq, step, trial, wait
from manor.event_rules import RuleSource
from manor.game import Game


def ancestry(entry, by_id):
    """Return transitive provenance. Missing parent ids are audit failures."""
    ids = set()
    todo = list(entry["parents"])
    while todo:
        key = todo.pop()
        if key not in ids:
            ids.add(key)
            todo.extend(by_id[key]["parents"])
    return ids


def message(view):
    return (view.get("last") or {}).get("text", "")


def node_ids(view):
    return {n["id"] for n in view["nodes"]}


class Cascade(unittest.TestCase):
    def test_same_player_inputs_diverge_only_at_the_intended_point(self):
        games = {name: trial(name) for name in ("D1", "D2", "D3", "D4")}
        self.assertEqual(ROUTES["D1"], ROUTES["D3"])
        self.assertEqual(ROUTES["D1"], ROUTES["D4"])
        self.assertEqual(ROUTES["D1"][len(D0)], step("show:E3"))
        self.assertEqual(ROUTES["D2"][len(D0)], wait(125))
        self.assertEqual(ROUTES["D1"][len(D0) + 1:], ROUTES["D2"][len(D0) + 1:])
        for name, game in games.items():
            with self.subTest(route=name):
                view = game.view()
                self.assertEqual((view["time"], view["room"]), (230, "H"))
                self.assertEqual(evidence(game), {"E1", "E2", "E3", "E5"})
                self.assertFalse(view["lights"])
                self.assertEqual(view["ending"]["id"], "F7" if name == "D1" else "F2")
                bell, = records(game, "bell")
                self.assertEqual(bell["at"], 180)
                self.assertTrue(bell["details"]["ledger_saved"])
                self.assertEqual(bell["details"]["support"], "doctor" if name == "D1" else "none")
                self.assertEqual(bell["details"]["merchant_alive"], name == "D1")
                writes = {(c["target_id"], c["path"]): c["after"] for c in bell["changes"]}
                self.assertEqual(writes["ledger", "holder"], {"kind": "item", "id": "butler"})
                self.assertEqual(writes["case", "state.ledger"], "rescued")
                self.assertEqual(writes.get(("merchant", "state.alive"), True), name == "D1")
                self.assertEqual([e["at"] for e in records(game, "concern")],
                                 [] if name == "D2" else [125])
                self.assertEqual([e["at"] for e in records(game, "relay")],
                                 [140] if name in ("D1", "D4") else [])
                self.assertEqual([e["at"] for e in records(game, "escort")],
                                 [155] if name == "D1" else [])
                self.assertEqual([e["at"] for e in records(game, "decline")],
                                 [155] if name == "D4" else [])

    def test_causal_predecessors_are_real_committed_events(self):
        game = trial("D1")
        by_id = {}
        minute = 0
        for event in game.audit():
            self.assertNotIn(event["id"], by_id)
            self.assertGreaterEqual(event["at"], minute)
            self.assertLessEqual(event["at"], 230)
            minute = event["at"]
            for parent in event["parents"]:
                self.assertIn(parent, by_id, f"missing or future cause of {event['kind']}")
            by_id[event["id"]] = event
        proof, = [r for r in records(game, "evidence") if r["details"]["key"] == "E3"]
        chain = [proof]
        for kind in ("concern", "relay", "escort", "bell", "terminal"):
            record, = records(game, kind)
            chain.append(record)
        for parent, child in zip(chain, chain[1:]):
            with self.subTest(cause=parent["kind"], effect=child["kind"]):
                self.assertLess(parent["at"], child["at"])
                self.assertIn(parent["id"], ancestry(child, by_id))
        ledger, = [r for r in records(game, "evidence") if r["details"]["key"] == "E5"]
        self.assertIn(ledger["id"], ancestry(chain[-1], by_id))

    def test_sealed_ending_requires_a_distinct_consent_and_verified_chain(self):
        for name in ("F8", "F8-D1"):
            with self.subTest(route=name):
                game = trial(name)
                by_id = {r["id"]: r for r in game.audit()}
                chain = []
                for kind in ("consent", "application", "verified", "sealed_transfer", "terminal"):
                    one, = records(game, kind)
                    chain.append(one)
                for earlier, later in zip(chain, chain[1:]):
                    self.assertIn(earlier["id"], ancestry(later, by_id))
                self.assertEqual(chain[2]["at"] - chain[1]["at"], 10)
                self.assertEqual(chain[3]["at"], chain[4]["at"])
                self.assertTrue({"X1", "X2", "X3", "X4"} <= node_ids(game.view()))
                transfers = [c for c in chain[3]["changes"] if c["target_id"] == "ledger"
                             and c["path"] == "holder"]
                self.assertEqual(len(transfers), 1)
                self.assertEqual(transfers[0]["before"], {"kind": "item", "id": "detective"})
                self.assertNotEqual(transfers[0]["before"], transfers[0]["after"])
                self.assertEqual(bool(records(game, "escort")), name == "F8-D1")

    def test_concurrent_returns_and_physical_presence(self):
        game = trial("D1")
        journeys = {(r["actor"], r["at"], r["details"]["origin"],
                     r["details"]["destination"], r["details"]["end"])
                    for r in records(game, "depart")}
        must_move = {
            ("butler", 125, "B", "H", 135),
            ("butler", 140, "H", "B", 150),
            ("doctor", 140, "H", "M", 150),
            ("butler", 150, "B", "H", 160),
            ("butler", 160, "H", "R", 170),
            ("doctor", 180, "M", "H", 190),
            ("butler", 180, "R", "H", 190),
        }
        self.assertFalse(must_move - journeys, must_move - journeys)
        all_arrivals = {(r["actor"], r["at"], r["details"]["room"])
                        for r in records(game, "arrival")}
        for actor, _, _, target, end in must_move:
            self.assertIn((actor, end, target), all_arrivals)
        co_arrivals = [r for r in records(game, "move_batch") if r["at"] == 150]
        joint, = co_arrivals
        self.assertEqual(joint["details"]["destinations"], {"doctor": "M", "butler": "B"})
        self.assertEqual({c["target_id"]: c["after"]["id"] for c in joint["changes"]
                          if c["path"] == "holder"}, {"doctor": "M", "butler": "B"})
        for actor in ("doctor", "butler"):
            arrivals = [r for r in game.audit() if r["actor"] == actor
                        and r["at"] == 150 and r["kind"] in ("arrival", "depart")]
            self.assertEqual(arrivals[0]["kind"], "arrival")
        self.assertNotIn(("doctor", 165, "H"), all_arrivals)
        declined = trial("D4")
        self.assertIn(("doctor", 165, "H"), {
            (e["actor"], e["at"], e["details"]["room"])
            for e in records(declined, "arrival")
        })

    def test_offscreen_during_one_long_wait(self):
        # Stay in R for the entire arrival, check-in, return and attack window.
        game = play(Game.new(), RELAY)
        self.assertEqual((game.view()["time"], game.view()["room"]), (145, "R"))
        self.assertFalse(records(game, "escort"))
        minute_by_minute = Game.restore(saved(game))
        play(game, seq(wait(200)))
        play(minute_by_minute, seq(*(wait(m) for m in range(146, 201))))
        for obj in (game, minute_by_minute):
            self.assertEqual([r["at"] for r in records(obj, "escort")], [155])
            self.assertEqual([r["at"] for r in records(obj, "relay")], [140])
            self.assertEqual(records(obj, "bell")[0]["details"]["support"], "doctor")
        for key in ("time", "room", "fuel", "lights", "assignment", "actors", "evidence"):
            self.assertEqual(game.view()[key], minute_by_minute.view()[key])

    def test_conversation_occupancy_excludes_another_interview(self):
        game = play(Game.new(), D0 + seq("show:E3", "H"))
        self.assertEqual(game.view()["time"], 135)
        self.assertNotIn("ask:doctor", options(game))
        self.assertFalse(records(game, "relay"))
        relay, = [r for r in records(game, "reserve") if r["details"]["action"] == "relay"]
        self.assertEqual(set(relay["details"]["roles"]), {"butler", "doctor"})
        self.assertEqual((relay["details"]["room"], relay["details"]["until"]), ("H", 140))
        play(game, seq(wait(140), "M"))
        self.assertEqual(game.view()["time"], 150)
        self.assertNotIn("ask:merchant", options(game))
        self.assertFalse(records(game, "escort"))
        play(game, seq(wait(155)))
        self.assertEqual(len(records(game, "escort")), 1)
        self.assertIn("ask:merchant", options(game))

    def test_unseen_does_not_become_known_until_a_report(self):
        unrevealed = []
        for provider, expect_escort in ((RuleSource(), True), (Decline(), False)):
            with self.subTest(accepted=expect_escort):
                game = play(Game.new(), RELAY + seq(wait(200)), provider)
                view = game.view()
                self.assertEqual(view["room"], "R")
                self.assertNotIn("doctor", view["actors"])
                self.assertNotIn("merchant", view["actors"])
                self.assertFalse(view.get("merchant_dead", False))
                self.assertTrue(view.get("ledger_rescued"))
                self.assertNotIn("E5", evidence(game))  # Seeing the bag is not collection.
                self.assertFalse({"N08", "N12"} & node_ids(view))
                unrevealed.append(view)
                self.assertNotRegex(json.dumps(view, ensure_ascii=False),
                                    r"商人遇害|商人已死|医生留下|医生.*?已经答应陪同")
                play(game, seq("H", "ask:doctor"), provider)
                report = game.view()
                self.assertEqual(report["time"], 225)
                self.assertIn("E4", evidence(game))
                self.assertIn("管家", message(report))
                follow = [("relay", 140), ("escort", 155), ("bell", 180)] if expect_escort else [
                    ("relay", 140), ("decline", 155)
                ]
                self.assertEqual([(link["id"], link["time"]) for link in report["links"]
                                  if link["learned"] == 225], follow)
        # Even call counts, available actions and journal labels must not reveal
        # the outcome when only the unobserved merchant decision is different.
        self.assertEqual(unrevealed[0], unrevealed[1])

    def test_same_ending_does_not_conflate_different_doctor_knowledge(self):
        answers = {}
        for name in ("D2", "D4"):
            provider = Decline() if name == "D4" else RuleSource()
            game = play(Game.new(), ROUTES[name][:-2], provider)
            self.assertEqual((game.view()["time"], game.view()["room"]), (210, "H"))
            play(game, seq("ask:doctor"), provider)
            answers[name] = message(game.view())
            play(game, ROUTES[name][-2:], provider)
            self.assertEqual(game.view()["ending"]["id"], "F2")
        self.assertNotEqual(answers["D2"], answers["D4"])
        self.assertNotIn("管家", answers["D2"])
        self.assertIn("管家", answers["D4"])

    def test_too_late_by_one_minute_preserves_assigned_duty(self):
        game = play(Game.new(), D0 + seq(wait(111), "show:E3", "H", "R") + OFFSTAGE)
        self.assertEqual([r["at"] for r in records(game, "concern")], [126])
        self.assertFalse(records(game, "relay"))
        self.assertTrue(records(game, "bell")[0]["details"]["ledger_saved"])
        self.assertFalse(records(game, "bell")[0]["details"]["merchant_alive"])
        self.assertIn("E5", evidence(game))

    def test_reordering_information_and_duty_checks_actual_knowledge(self):
        # The published witness assigns the ledger job first. Reverse these
        # actions: early knowledge alone must not be treated as a duty.
        game = play(Game.new(), D0[:-1] + seq("show:E3"))
        self.assertEqual(game.view()["time"], 115)
        self.assertFalse(records(game, "choice"))
        play(game, seq("assign:ledger", "H", "R") + OFFSTAGE)
        self.assertEqual(records(game, "choice")[0]["at"], 125)
        self.assertEqual([r["at"] for r in records(game, "relay")], [140])
        self.assertEqual(records(game, "bell")[0]["details"]["support"], "doctor")
        play(game, seq(accuse("E3", "public")))
        self.assertEqual(game.view()["ending"]["id"], "F7")

        changed = play(Game.new(), D0[:-1] + seq("assign:guard", "show:E3", "H", "R", wait(200)))
        self.assertTrue(records(changed, "concern"))
        self.assertFalse(records(changed, "relay"))
        bell, = records(changed, "bell")
        self.assertEqual(bell["details"]["support"], "butler")
        self.assertFalse(bell["details"]["ledger_saved"])

    def test_override_when_relay_fails(self):
        game = Game.new()
        game.block_doctor(130, 145)
        play(game, RELAY + seq("refuel", "H", "M"))
        self.assertEqual((game.view()["time"], game.view()["room"]), (175, "M"))
        self.assertFalse(records(game, "relay"))
        play(game, seq(wait(190), "H", "collect", accuse("E3", "public")))
        self.assertEqual(records(game, "bell")[0]["details"]["support"], "detective")
        self.assertEqual(game.view()["ending"]["id"], "F7")

    def test_dead_signatory_cannot_grant_consent(self):
        game = play(Game.new(community=True), RELAY + OFFSTAGE + seq("M"), Decline())
        self.assertTrue({"E3", "E5"} <= evidence(game))
        self.assertTrue(game.view()["merchant_dead"])
        self.assertNotIn("compare_copy", options(game))
        before = saved(game)
        with self.assertRaises(ValueError):
            game.act("compare_copy", {}, RuleSource())
        self.assertEqual(saved(game), before)
        self.assertFalse(game.view()["can_transfer"])

    def test_checkpoint_preserves_travel_relay_and_private_knowledge(self):
        game = Game.new()
        prefix = D0 + seq("show:E3", wait(129), wait(137), wait(142),
                          wait(150), wait(153), wait(155), wait(179), wait(180))
        continuation = seq(wait(190), "H", "collect", accuse("E3", "public"))
        for item in prefix:
            play(game, [item])
            checkpoint = saved(game)
            resumed = Game.restore(checkpoint)
            self.assertEqual(resumed.view(), game.view())
            self.assertEqual(resumed.audit(), game.audit())
            game = resumed
        play(game, continuation)
        original = play(Game.new(), prefix + continuation)
        self.assertEqual(game.view(), original.view())
        self.assertEqual(game.audit(), original.audit())
        self.assertEqual(game.view()["ending"]["id"], "F7")

    def test_citing_previous_statement_changes_the_interrogation_graph(self):
        direct = play(Game.new(), P)
        quote = play(Game.new(), P[:-1] + seq("ask:butler", "show:E1"))
        self.assertEqual(direct.view()["time"], 65)
        self.assertEqual(quote.view()["time"], 80)
        self.assertEqual(evidence(quote) - evidence(direct), {"B0"})

        def batches(game):
            return [r for r in records(game, "event_batch") if r["details"]["action"] == "show:E1"]

        self.assertNotIn("cite_statement", {op for r in batches(direct) for op in r["details"]["ops"]})
        by_id = {r["id"]: r for r in quote.audit()}
        original, = [r for r in records(quote, "evidence") if r["details"]["key"] == "B0"]
        initial, = [r for r in batches(quote) if "cite_statement" in r["details"]["ops"]]
        follow, = [r for r in batches(quote) if "question_transfer" in r["details"]["ops"]]
        self.assertEqual(initial["at"], 65)
        self.assertIn("present_exhibit", initial["details"]["ops"])
        self.assertIn(original["id"], initial["parents"])
        self.assertIn(initial["id"], ancestry(follow, by_id))
        self.assertGreater(follow["at"], initial["at"])
        reserve, = [r for r in records(quote, "reserve") if r["details"]["action"] == "show:E1"]
        self.assertEqual(set(reserve["details"]["roles"]), {"detective", "butler"})
        self.assertEqual((reserve["details"]["room"], reserve["details"]["until"]), ("B", 80))
        destinations = {c["target_id"]: c["after"] for c in reserve["changes"]
                        if c["path"] == "state.destination"}
        self.assertEqual(destinations, {"detective": "B", "butler": "B"})


class LoopbackProtocol(unittest.TestCase):
    """Local wire fixtures prove the integration, never real-model quality."""

    def test_normal_route_g_requires_six_distinct_local_peer_requests(self):
        with mock_source(extras=True) as provider:
            game = trial("G", provider)
        player = [req for req in provider.calls if req["context"]["actor"] == "detective"]
        self.assertEqual([r["action"] for r in player], [
            "search", "show:E1", "assign:ledger", "ask:doctor", "collect", "accuse",
        ])
        self.assertEqual(len({r["request_id"] for r in player}), 6)
        self.assertEqual(game.view()["ending"]["id"], "F7")
        self.assertEqual(game.view()["stats"]["fallback"], 0)
        self.assertGreaterEqual(game.view()["stats"]["generated"], 6)
        plans = [plan for entry in saved(game)["inputs"] for plan in entry["plans"]]
        for req in player:
            plan, = [p for p in plans if p["request_id"] == req["request_id"]]
            self.assertEqual(plan["source"], "online")
            self.assertEqual(plan["action"], req["action"])
            self.assertEqual(plan["steps"][-1]["op"], "resolve")

    def test_rule_schedule_changes_commit_time_without_moving_evidence_time(self):
        for offset in (1, 19):
            with self.subTest(offset=offset):
                def reschedule(reply):
                    mark, = [s for s in reply["steps"] if s["op"] == "read_imprint"]
                    mark.update(at=offset, batch=f"g{offset}")

                with mock_source(mutate=reschedule) as source:
                    game = play(Game.new(), seq("S", "search"), source)
                self.assertEqual(game.view()["stats"]["generated"], 1)
                self.assertEqual(game.view()["stats"]["fallback"], 0)
                self.assertEqual([(e["id"], e["time"]) for e in game.view()["evidence"]],
                                 [("E1", 30)])
                # Check the action transcript, not only the returned proposal.
                mark, = [r for r in records(game, "event_batch")
                         if "read_imprint" in r["details"]["ops"]]
                self.assertEqual(mark["at"], 10 + offset)
                self.assertIn("mark:read_imprint", json.dumps(mark["changes"]))

    def test_same_player_requests_different_independent_npc_outcomes(self):
        for choice, ending in (("accept", "F7"), ("decline", "F2")):
            with self.subTest(choice=choice), mock_source(choices={"merchant": choice}) as source:
                game = trial("D1", source)
                npc = [r for r in source.calls if r["action"].startswith("npc:")]
                self.assertEqual([(r["context"]["actor"], r["context"]["time"]) for r in npc],
                                 [("butler", 125), ("butler", 135), ("doctor", 140),
                                  ("merchant", 150)])
                self.assertEqual(game.view()["ending"]["id"], ending)
                self.assertEqual(game.view()["stats"]["fallback"], 0)
                self.assertTrue(all(e["details"]["source"] == "online"
                                    for e in records(game, "choice")))
                for request in source.calls:
                    ctx = request["context"]
                    self.assertFalse({"ending", "culprit", "dump", "plans", "truth", "facts",
                                      "pending", "history", "expected", "world", "audit"} & ctx.keys())
                    if request in npc:
                        self.assertNotIn("evidence", ctx)
                        self.assertNotIn("cited", ctx)
                    else:
                        self.assertFalse(set(ctx["sources"]) & {"concern", "report", "offer"})

    def test_local_peer_can_decline_each_hop_without_skipping_scheduled_duty(self):
        for actor, cutoff, has_relay in (("butler", 125, False), ("doctor", 140, True)):
            with self.subTest(actor=actor), mock_source(choices={actor: "stay"}) as source:
                game = trial("D1", source)
                last = records(game, "choice")[-1]
                self.assertEqual((last["actor"], last["at"]), (actor, cutoff))
                self.assertEqual(last["details"]["choice"], "stay")
                self.assertTrue(all(req["context"]["actor"] != "merchant" for req in source.calls))
                self.assertEqual(bool(records(game, "relay")), has_relay)
                self.assertFalse(records(game, "escort"))
                self.assertIn("E5", evidence(game))
                self.assertEqual(game.view()["ending"]["id"], "F2")
                self.assertEqual(game.view()["stats"]["fallback"], 0)

    def test_disconnected_after_first_npc_decision_uses_local_policy(self):
        with mock_source() as source:
            game = play(Game.new(), D0 + seq("show:E3"), source)
        first = records(game, "choice")
        self.assertEqual(len(first), 1)
        self.assertEqual(first[0]["details"]["source"], "online")
        resumed = play(Game.restore(saved(game)), ROUTES["D1"][len(D0) + 1:])
        self.assertEqual([r["details"]["source"] for r in records(resumed, "choice")],
                         ["online", "offline", "offline", "offline"])
        self.assertEqual(resumed.view()["ending"]["id"], "F7")
        self.assertEqual(len(records(resumed, "concern")), 1)

    def test_illegal_model_write_rejected_once_then_offline(self):
        def invalid(reply):
            reply["steps"][-1]["effects"] = ["set:ending:F7"]

        with mock_source(mutate=invalid) as source:
            game = play(Game.new(), seq("S", "search"), source)
        view = game.view()
        self.assertEqual((view["time"], game.revision, len(source.calls)), (30, 2, 1))
        self.assertIsNone(view["ending"])
        self.assertEqual(evidence(game), {"E1"})
        self.assertEqual(view["stats"]["fallback"], 1)
        self.assertEqual(view["stats"]["generated"], 0)
        self.assertEqual(len(records(game, "evidence")), 1)
        self.assertNotIn("set:ending:F7", json.dumps(saved(game)))


if __name__ == "__main__":
    unittest.main()
