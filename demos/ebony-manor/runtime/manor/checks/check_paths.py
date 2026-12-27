"""Black-box software checks against the actual game, never a model endpoint.

From runtime/:
    python -m unittest manor.checks.check_paths manor.checks.check_cascade

The v2.2 input witnesses and expected terminal times are in routes.py. Negative
controls perturb one input (timing, evidence, power, assignment or disclosure)
while retaining the rest of the path. A passing ending alone is insufficient.
"""

import json
import unittest

from manor.checks.routes import (
    EXPECTED, F8_REQUEST, G_LEDGER, L, P, Q, ROUTES, STUDY, accuse, play,
    seq, step, trial, wait,
)
from manor.event_rules import RuleSource
from manor.game import Game
from manor.kernel import ManorKernel


def saved(game):
    """Use only state actually serializable in an external save."""
    return json.loads(json.dumps(game.dump(), ensure_ascii=False, allow_nan=False))


def evidence(game):
    return {item["id"] for item in game.view()["evidence"]}


def options(game):
    return {item["id"] for item in game.view()["actions"]}


def records(game, kind):
    return [event for event in game.audit() if event["kind"] == kind]


class Paths(unittest.TestCase):
    def assert_rejected(self, game, bad):
        before = saved(game)
        with self.assertRaises(ValueError, msg=bad.action):
            game.act(bad.action, bad.params, self.provider)
        self.assertEqual(saved(game), before, f"Rejected {bad.action} mutated save")

    def setUp(self):
        self.provider = RuleSource()
        self.assertFalse(self.provider.ready)

    def test_all_published_action_paths(self):
        self.assertEqual(set(ROUTES), set(EXPECTED))
        self.assertEqual({e for e, _ in EXPECTED.values()}, {f"F{i}" for i in range(1, 9)})
        for name, (ending, minute) in EXPECTED.items():
            with self.subTest(route=name):
                game = trial(name)
                view = game.view()
                self.assertEqual((view["ending"]["id"], view["time"]), (ending, minute))
                self.assertEqual(game.revision, len(ROUTES[name]))
                self.assertFalse(options(game))
                self.assertEqual(view["stats"]["generated"], 0)
                self.assertEqual(view["stats"]["fallback"], 0)
                self.assertEqual(len({e["id"] for e in view["evidence"]}), len(view["evidence"]))
                self.assertTrue(all(e["time"] <= minute for e in view["evidence"]))
                self.assertEqual([(r["at"], r["details"]["ending"])
                                  for r in records(game, "terminal")], [(minute, ending)])
                self.assertEqual([r["at"] for r in records(game, "bell")],
                                 [180] if minute >= 180 else [])
                self.assertFalse(any(e["at"] > minute for e in game.audit()))
                self.assert_rejected(game, wait(minute + 1))
                self.assertEqual(Game.restore(saved(game)).view(), view)

    def test_power_changed_alone_breaks_rescue(self):
        unpowered = tuple(wait(105) if s.action == "refuel" else s for s in Q)
        bright = play(Game.new(), Q)
        dark = play(Game.new(), unpowered)
        for game in bright, dark:
            self.assertEqual((game.view()["time"], game.view()["room"]), (130, "H"))
            self.assertEqual(evidence(game), {"E1", "E2", "E4"})
            self.assertEqual(game.view()["assignment"], "ledger")
            play(game, seq("M", wait(190)))
        self.assertEqual((bright.view()["time"], bright.view()["ending"]), (190, None))
        self.assertEqual((dark.view()["time"], dark.view()["ending"]["id"]), (180, "F6"))
        self.assertFalse(records(dark, "bell")[0]["details"]["detective_alive"])
        self.assertTrue(records(dark, "bell")[0]["details"]["ledger_saved"])

    def test_lamp_only_illuminates_the_correct_door(self):
        state = saved(play(Game.new(), L))
        self.assertEqual(state, saved(Game.restore(state)))
        local = play(Game.restore(state), ROUTES["L1"][len(L):])
        grid = play(Game.restore(state), ROUTES["L2"][len(L):])
        self.assertEqual(local.view()["ending"]["id"], grid.view()["ending"]["id"])
        self.assertEqual((local.view()["lamp"], local.view()["lights"]), ("M", False))
        self.assertEqual((grid.view()["lamp"], grid.view()["lights"]), ("held", True))
        wrong = play(Game.new(), L[:-1] + seq("G", "hang_lamp", "H", "M", wait(180)))
        self.assertEqual(wrong.view()["lamp"], "G")
        self.assertEqual(wrong.view()["ending"]["id"], "F6")

    def test_search_at_power_boundary(self):
        for finish in (119, 120, 121):
            with self.subTest(finish=finish):
                game = play(Game.new(), seq("S", wait(finish - 20), "search"))
                self.assertEqual(game.view()["time"], finish)
                self.assertEqual("E1" in evidence(game), finish < 120)
                if finish < 120:
                    continue
                self.assert_rejected(game, step("search"))
                play(game, seq("H", "R", "refuel"))
                self.assertEqual(game.view()["fuel"], 240)
                self.assert_rejected(game, step("refuel"))
                play(game, seq("H", "S", "search"))
                self.assertIn("E1", evidence(game))

    def test_handover_cancels_interviews_and_reassignment(self):
        for finish in (149, 150, 151):
            for prefix, cost, action in ((P[:-1], 15, "show:E1"),
                                         (P + seq("assign:guard"), 10, "assign:ledger")):
                with self.subTest(finish=finish, action=action):
                    game = play(Game.new(), prefix + seq(wait(finish - cost), action))
                    self.assertEqual(game.view()["time"], min(150, finish))
                    if action == "show:E1":
                        self.assertEqual("E2" in evidence(game), finish < 150)
                    else:
                        self.assertEqual(game.view()["assignment"],
                                         "ledger" if finish < 150 else "guard")
                    if finish >= 150:
                        self.assertTrue(records(game, "cancelled"))
                        self.assertNotIn("assign:ledger", options(game))

    def test_attack_beats_late_arrival_and_late_lamp(self):
        for finish in (179, 180, 181):
            with self.subTest(finish=finish, action="move"):
                game = play(Game.new(), Q + seq(wait(finish - 10), "M"))
                if finish < 180:
                    play(game, seq(wait(180)))
                bell, = records(game, "bell")
                self.assertEqual(bell["details"]["merchant_alive"], finish < 180)
                self.assertEqual(bell["details"]["support"], "detective" if finish < 180 else "none")
            with self.subTest(finish=finish, action="hang_lamp"):
                game = play(Game.new(), L + seq(wait(finish - 10), "hang_lamp"))
                if finish < 180:
                    play(game, seq(wait(180)))
                    self.assertIsNone(game.view()["ending"])
                else:
                    self.assertEqual(game.view()["lamp"], "held")
                    self.assertEqual((game.view()["time"], game.view()["ending"]["id"]), (180, "F6"))

    def test_departure_in_transit_is_not_a_guard(self):
        # Exiting from M must not appear as being in M at the exact arrival
        # boundary just because the queued move has not updated its holder yet.
        for finish in (179, 180, 181):
            with self.subTest(finish=finish):
                game = play(Game.new(), Q + seq("M", wait(finish - 10), "H"))
                if finish < 180:
                    play(game, seq(wait(180)))
                bell, = records(game, "bell")
                self.assertEqual(bell["details"]["support"], "none")
                self.assertFalse(bell["details"]["merchant_alive"])
                self.assertFalse(game.view().get("merchant_dead", False))

    def test_bell_interrupts_unfinished_testimony_but_not_received_evidence(self):
        for finish in (179, 180, 181):
            with self.subTest(finish=finish):
                game = play(Game.new(), Q + seq("M", wait(finish - 15), "ask:merchant"))
                if finish < 180:
                    play(game, seq(wait(180)))
                self.assertEqual("E3" in evidence(game), finish < 180)
                self.assertEqual(game.view()["time"], 180)
                self.assertTrue(records(game, "bell")[0]["details"]["merchant_alive"])
                play(game, seq(wait(195)))
                self.assertEqual("E3" in evidence(game), finish < 180)

    def test_gate_closure_and_statement_at_last_minute(self):
        proof = ROUTES["A"][:-1]
        for finish in (329, 330, 331):
            with self.subTest(finish=finish, action="gate"):
                game = play(Game.new(), seq("G", wait(finish - 20), "secure_gate"))
                if finish < 330:
                    play(game, seq(wait(360)))
                self.assertEqual(game.view()["ending"]["id"], "F5" if finish < 330 else "F4")
                self.assertEqual(game.view()["sealed"], finish < 330)
            with self.subTest(finish=finish, action="accuse"):
                game = play(Game.new(), proof + seq(wait(finish - 10), accuse()))
                self.assertEqual(game.view()["time"], min(finish, 330))
                self.assertEqual(game.view()["ending"]["id"], "F2" if finish < 330 else "F4")
        for finish in (359, 360, 361):
            with self.subTest(finish=finish, action="deadline"):
                game = play(Game.new(), proof + seq("G", "secure_gate", "H",
                                                    wait(finish - 10), accuse()))
                self.assertEqual(game.view()["time"], min(finish, 360))
                self.assertEqual(game.view()["ending"]["id"], "F2" if finish < 360 else "F5")

    def test_terminal_during_walk_never_commits_a_phantom_arrival(self):
        from manor.replay import replay

        for prefix, stop, ending, destination in (
            ((), 330, "F4", "S"), (seq("G", "secure_gate"), 360, "F5", "H")
        ):
            for remaining in (10, 5, 1):
                with self.subTest(ending=ending, remaining=remaining):
                    start = stop - remaining
                    game = play(Game.new(), prefix + seq(wait(start)))
                    origin = game.view()["room"]
                    play(game, seq(destination))
                    view = game.view()
                    self.assertEqual((view["time"], view["ending"]["id"]), (stop, ending))
                    self.assertEqual(view["room"], origin)
                    self.assertFalse(view["actions"])
                    self.assertFalse(any(e["actor"] == "detective" and e["at"] > start
                                         for e in records(game, "arrival")))
                    self.assertEqual(game.audit()[-1]["kind"], "terminal")
                    self.assertEqual(replay(saved(game)).view(), view)
                    self.assert_rejected(game, step("move:" + destination))

    def test_repeat_interviews_preserve_sources_and_superseded_statements(self):
        game = play(Game.new(), P[:-1] + seq("ask:butler", "ask:butler", "show:E1",
                                            "ask:butler", "H", "ask:doctor", "ask:doctor"))
        self.assertEqual([(e["details"]["key"], e["at"]) for e in records(game, "evidence")],
                         [("E1", 30), ("B0", 65), ("E2", 95), ("E4", 135)])
        self.assertEqual(game.view()["time"], 150)
        self.assertEqual(evidence(game), {"E1", "B0", "E2", "E4"})
        self.assertNotIn("show:E1", options(game))
        self.assertEqual(len(records(game, "open")), 1)
        play(game, seq(accuse()))
        self.assertEqual(game.view()["ending"]["id"], "F1")

    def test_repeat_appointments_keep_only_final_dispatch(self):
        game = play(Game.new(), P + seq("assign:guard", "assign:ledger", "assign:guard"))
        self.assertEqual([r["details"]["duty"] for r in records(game, "assignment")],
                         ["guard", "ledger", "guard"])
        self.assert_rejected(game, step("assign:guard"))
        play(game, seq(wait(200)))
        self.assertEqual([r["details"]["assignment"] for r in records(game, "handover")], ["guard"])
        bell, = records(game, "bell")
        self.assertFalse(bell["details"]["ledger_saved"])
        self.assertEqual(bell["details"]["support"], "butler")
        self.assertNotIn("N06", {r["id"] for r in game.view()["nodes"]})

    def test_correct_suspect_does_not_replace_proof_and_explanation(self):
        checkpoint = saved(play(Game.new(), ROUTES["A"][:-1]))
        for wrong in ({"motive": "inheritance"}, {"method": "fall"}, {"window": "1600"},
                      {"evidence": ["E1", "E2"]}, {"evidence": ["E1", "E4"]},
                      {"evidence": ["E2", "E4"]}):
            with self.subTest(wrong=wrong):
                game = play(Game.restore(checkpoint), seq(accuse(**wrong)))
                self.assertIsNone(game.view()["ending"])
                self.assertEqual(game.view()["time"], 100)
                play(game, seq(accuse()))
                self.assertEqual(game.view()["ending"]["id"], "F1")

    def test_invalid_requests_or_unknown_evidence_never_write(self):
        game = Game.new()
        for bad in (step("move:Z"), step("search"), step("assign:ledger"), step("show:E3"),
                    step("custom_rule"), wait(0), wait(-1), accuse(),
                    step("compare_copy"), step("request_witness")):
            with self.subTest(action=bad):
                self.assert_rejected(game, bad)
        play(game, seq("S"))
        self.assert_rejected(game, step("move:M"))
        play(game, seq("search", "H"))
        self.assert_rejected(game, accuse(evidence=["E1", "E2", "E4"]))
        self.assert_rejected(game, accuse(evidence=["E1"], disposition="sealed"))

    def test_accusation_does_not_select_a_suspect_on_behalf_of_the_player(self):
        for game in (Game.new(), play(Game.new(), ROUTES["A"][:-1])):
            option, = [a for a in game.view()["actions"] if a["id"] == "accuse"]
            self.assertNotIn(option["target"], {"merchant", "doctor", "writer", "butler"})
            self.assertFalse({"culprit", "truth", "queue", "audit", "plans", "secret"}
                             & set(game.view()))

    def test_moving_twice_as_one_kernel_batch_restores_both_destinations(self):
        kernel = ManorKernel()
        kernel.walk({"butler": "H", "doctor": "M"})
        kernel.advance(4, lambda *a, **kw: None)
        self.assertIsNone(kernel.world.cell_of("butler"))
        self.assertIsNone(kernel.world.cell_of("doctor"))
        snapshot = json.loads(json.dumps([kernel.checkpoint(), kernel.records]))
        copy = ManorKernel.restore_checkpoint(*snapshot)
        for k in (kernel, copy):
            k.advance(10, lambda *a, **kw: None)
            self.assertEqual(k.world.cell_of("butler"), "H")
            self.assertEqual(k.world.cell_of("doctor"), "M")
            self.assertFalse(k.world.transit)
        self.assertEqual(kernel.records, copy.records)
        self.assertEqual(kernel.checkpoint(), copy.checkpoint())

    def test_invalid_joint_move_cannot_leave_a_half_committed_departure(self):
        for invalid in ({"butler": "R"}, {"host": "H"}, {"writer": "unknown_room"}):
            with self.subTest(invalid=invalid):
                kernel = ManorKernel()
                before = json.loads(json.dumps(kernel.checkpoint()))
                with self.assertRaises(ValueError):
                    kernel.walk({"doctor": "M", **invalid})
                self.assertEqual(kernel.records, [])
                self.assertEqual(kernel.checkpoint(), before)

    def test_public_protocol_requires_the_three_sources_and_a_live_witness(self):
        missing = play(Game.new(), STUDY + seq("B", "assign:guard", "H", wait(190)))
        self.assertNotIn("verify", options(missing))
        self.assert_rejected(missing, step("verify"))
        arrived = play(Game.new(), ROUTES["late"][:-1])
        self.assertEqual(evidence(arrived), {"E1", "E2", "E3", "E4"})
        self.assertEqual([e["time"] for e in arrived.view()["evidence"]
                          if e["id"] == "E2"], [240])

    def test_community_verification_is_interruptible_and_exclusive(self):
        game = play(Game.new(community=True), F8_REQUEST)
        self.assertFalse(game.view()["can_transfer"])
        self.assertNotIn("ask:doctor", options(game))
        play(game, seq(wait(274)))
        self.assertFalse(game.view()["can_transfer"])
        snapshot = saved(game)
        for disposition, expected in (("private", "F1"), ("public", "F7"), ("sealed", "F8")):
            with self.subTest(disposition=disposition):
                uninterrupted = play(Game.restore(snapshot), seq(wait(275)))
                self.assertTrue(uninterrupted.view()["can_transfer"])
                play(uninterrupted, seq(accuse(disposition=disposition)))
                self.assertEqual(uninterrupted.view()["ending"]["id"], expected)
        play(game, seq("B", "H"))
        self.assertFalse(game.view()["can_transfer"])
        self.assert_rejected(game, accuse(disposition="sealed"))
        play(game, seq("request_witness", wait(309), accuse(disposition="sealed")))
        self.assertEqual(game.view()["ending"]["id"], "F8")

    def test_unused_expansion_preserves_original_routes(self):
        for name in "ABCDEFG":
            with self.subTest(name=name):
                base = trial(name)
                extra = play(Game.new(community=True), ROUTES[name])
                for field in ("room", "time", "evidence", "lamp", "assignment", "ending"):
                    self.assertEqual(base.view()[field], extra.view()[field])
        game = play(Game.new(), G_LEDGER + seq("M", "ask:merchant"))
        self.assertNotIn("compare_copy", options(game))
        self.assert_rejected(game, step("compare_copy"))

    def test_fork_and_restore_preserve_the_origin(self):
        game = play(Game.new(), Q)
        checkpoint = saved(game)
        stays = play(Game.restore(checkpoint), ROUTES["B"][len(Q):-1])
        guards = play(Game.restore(checkpoint), ROUTES["G"][len(Q):-1])
        for field in ("room", "time", "evidence", "lights", "fuel"):
            self.assertEqual(stays.view()[field], guards.view()[field])
        self.assertEqual(records(stays, "bell")[0]["details"]["merchant_alive"], False)
        self.assertEqual(records(guards, "bell")[0]["details"]["merchant_alive"], True)
        self.assertFalse(stays.view().get("merchant_dead", False))
        self.assertFalse({"N12", "N25"} & {n["id"] for n in stays.view()["nodes"]})
        for branch, ending in ((stays, "F2"), (guards, "F7")):
            play(branch, seq(accuse("E4", "public")))
            self.assertEqual(branch.view()["ending"]["id"], ending)
        self.assertEqual(saved(game), checkpoint)
        self.assertEqual(game.view()["time"], 130)


if __name__ == "__main__":
    unittest.main()
