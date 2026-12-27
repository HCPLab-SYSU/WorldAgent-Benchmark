"""Integration checks for the optional full estate and the sleeve evidence trail.

    python -m unittest manor.checks.check_estate
    python -m manor.checks.routes --full

The test oracle checks action-only play, observed availability, real role
transfers and trace provenance. All provider fixtures are local to the process.
"""

from __future__ import annotations

import unittest

from manor.checks.check_cascade import ancestry
from manor.checks.check_paths import evidence, options, records, saved
from manor.checks.check_rules import mock_source
from manor.checks.routes import EXPECTED, RELAY, accuse, play, seq, trial, wait
from manor.event_rules import RuleSource
from manor.game import Game
from manor.replay import replay


# Independent physical map. Routes below deliberately cross the extra links
# instead of assuming every wing is reachable from the lobby in one action.
EDGES = ("HS", "HB", "HM", "HR", "HG", "HD", "HC", "BK", "KD", "RY", "YW",
         "WG", "CI", "CA", "CT", "CM")
PATHS = {"H": "", "S": "S", "B": "B", "M": "M", "R": "R", "G": "G", "D": "D",
         "C": "C", "K": "BK", "Y": "RY", "W": "GW", "I": "CI", "A": "CA", "T": "CT"}
WITNESSES = {
    "K": {"cook": "TC"}, "D": {"pianist": "TP"}, "Y": {"gardener": "TG"},
    "W": {"hunter": "TH", "old_lady": "TL"}, "I": {"nurse": "TN"},
    "A": {"maid": "TM"}, "C": {}, "T": {},
}
SLEEVE = seq("C", "A", "inspect:A", "show:sleeve")  # t=45
SLEEVE_TO_HALL = SLEEVE + seq("C", "T", "inspect:T", "C", "H")  # t=95
DOCTOR_PROOF = ["PT", "PA", "TX", "E4"]


def estate(*steps, provider=None, community=False):
    return play(Game.new(full=True, community=community), seq(*steps), provider)


class Estate(unittest.TestCase):
    def test_legacy_witnesses_still_execute_with_the_wings_loaded(self):
        for path, (ending, minute) in EXPECTED.items():
            with self.subTest(path=path):
                view = trial(path, full=True).view()
                self.assertTrue(view["full"])
                self.assertEqual((view["ending"]["id"], view["time"]), (ending, minute))

    def test_room_connections_and_cast_are_observed_in_place(self):
        seen = {"detective"}
        for room, route in PATHS.items():
            with self.subTest(room=room):
                game = estate(*route)
                view = game.view()
                self.assertEqual((view["room"], view["time"]), (room, len(route) * 10))
                exits = {x[5:] for x in options(game) if x.startswith("move:")}
                self.assertEqual(exits, {pair.replace(room, "") for pair in EDGES if room in pair})
                here = set(view["actors"])
                self.assertFalse(here & seen)
                seen.update(here)
                if room in WITNESSES:
                    self.assertEqual(here, set(WITNESSES[room]))
        self.assertEqual(seen, {"detective", "writer", "doctor", "butler", "merchant", "host",
                                "cook", "pianist", "gardener", "hunter", "old_lady", "nurse", "maid"})

    def test_world_version_separates_old_and_full_manor(self):
        original = Game.new(full=False)
        before = saved(original)
        for invalid in ("move:C", "move:D", "ask:maid", "show:sleeve", "inspect:A"):
            self.assertNotIn(invalid, options(original))
            with self.assertRaises(ValueError):
                original.act(invalid, {}, RuleSource())
        self.assertEqual(saved(original), before)
        for full in (False, True):
            game = Game.new(full=full, community=True)
            restored = Game.restore(saved(game))
            self.assertEqual(restored.view()["full"], full)
            self.assertEqual("move:C" in options(restored), full)
            self.assertTrue(restored.view()["community"])

    def test_room_evidence_and_witnesses_need_real_interactions(self):
        for room, witnesses in WITNESSES.items():
            with self.subTest(room=room):
                game = estate(*PATHS[room])
                self.assertFalse(evidence(game))
                if room == "A":
                    self.assertNotIn("show:sleeve", options(game))
                play(game, seq("inspect:" + room))
                expected = {"P" + room}
                self.assertEqual(evidence(game), expected)
                if room == "A":
                    self.assertIn("show:sleeve", options(game))
                for name, item in witnesses.items():
                    play(game, seq("ask:" + name))
                    expected.add(item)
                    self.assertEqual(evidence(game), expected)
                self.assertEqual(game.view()["time"], len(PATHS[room]) * 10 + 10 + len(witnesses) * 15)

    def test_lighting_is_rechecked_for_the_actual_object(self):
        for room in WITNESSES:
            with self.subTest(room=room):
                game = estate(*PATHS[room], wait(110), "inspect:" + room)
                self.assertFalse(game.view()["lights"])
                self.assertEqual("P" + room in evidence(game), room in "CYW")
                if room in "KDAIT":
                    dark = estate(*PATHS[room], wait(120))
                    self.assertNotIn("inspect:" + room, options(dark))

    def test_three_alternate_time_pairs_and_one_missing_item_at_a_time(self):
        # Each route bypasses all E1–E4; each supplied item is independently necessary.
        cases = [
            (seq("C", "T", "inspect:T", "C", "A", "inspect:A", "ask:maid",
                 "C", "I", "inspect:I", "ask:nurse", "C", "H"), ("PI", "TN")),
            (seq("D", "inspect:D", "ask:pianist", "H", "C", "T", "inspect:T",
                 "C", "A", "inspect:A", "ask:maid", "C", "H"), ("PD", "TP")),
            (seq("D", "ask:pianist", "H", "C", "inspect:C", "T", "inspect:T",
                 "C", "A", "inspect:A", "ask:maid", "C", "H"), ("PC", "TP")),
        ]
        for route, pair in cases:
            proof = ["PT", "PA", "TM", *pair]
            before = play(Game.new(full=True), route)
            self.assertEqual(evidence(before), set(proof))
            self.assertEqual(before.view()["time"], 140)
            game = play(Game.restore(saved(before)), seq(accuse(evidence=proof)))
            self.assertEqual(game.view()["ending"]["id"], "F1")
            self.assertEqual(game.view()["time"], 150)
            for item in proof:
                with self.subTest(pair=pair, omit=item):
                    bad = accuse(evidence=[e for e in proof if e != item])
                    partial = play(Game.restore(saved(before)), [bad])
                    self.assertIsNone(partial.view()["ending"])
                    self.assertEqual(partial.view()["time"], 150)


class SleeveRelay(unittest.TestCase):
    def test_doctor_information_only_after_physical_report(self):
        game = estate(*SLEEVE_TO_HALL)
        self.assertEqual(game.view()["time"], 95)
        self.assertEqual(evidence(game), {"PA", "PT"})
        self.assertNotIn("TX", evidence(game))
        self.assertEqual([(r["at"], r["kind"]) for r in game.audit()
                          if r["kind"] in {"sleeve", "maid_note", "nurse_note"}],
                         [(45, "sleeve"), (70, "maid_note"), (95, "nurse_note")])
        arrivals = {(r["actor"], r["at"], r["details"]["room"]) for r in records(game, "arrival")}
        expected = {("maid", 55, "C"), ("maid", 65, "I"), ("nurse", 80, "C"), ("nurse", 90, "H")}
        self.assertFalse(expected - arrivals, expected - arrivals)
        play(game, seq("ask:doctor"))
        self.assertEqual(evidence(game), set(DOCTOR_PROOF))
        tx, = [e for e in game.view()["evidence"] if e["id"] == "TX"]
        self.assertEqual(tx["time"], 110)
        self.assertNotIn("E2", evidence(game))
        self.assertEqual([(e["time"], e["learned"]) for e in game.view()["links"]],
                         [(45, 45), (70, 110), (95, 110), (110, 110)])
        snapshot = saved(game)
        for removed in DOCTOR_PROOF:
            with self.subTest(removed=removed):
                proof = [k for k in DOCTOR_PROOF if k != removed]
                partial = play(Game.restore(snapshot), seq(accuse(evidence=proof)))
                self.assertIsNone(partial.view()["ending"])
        play(game, seq(accuse(evidence=DOCTOR_PROOF)))
        self.assertEqual((game.view()["ending"]["id"], game.view()["time"]), ("F1", 120))
        audit = game.audit()
        by_id = {r["id"]: r for r in audit}
        obtained = {e["details"]["key"]: e for e in records(game, "evidence")}
        chain = [obtained["PA"], *(records(game, kind)[0] for kind in
                 ("sleeve", "maid_note", "nurse_note")), obtained["TX"], records(game, "terminal")[0]]
        for parent, child in zip(chain, chain[1:]):
            self.assertIn(parent["id"], ancestry(child, by_id))

    def test_disjoint_npc_handoffs_produce_separate_sources(self):
        # An earlier protection chain and a later identification cannot substitute
        # for one another, even though both involve the same doctor and detective.
        game = estate(*RELAY, "refuel", "H", "C", "A", "inspect:A", "show:sleeve",
                      "C", "H", wait(260), "ask:doctor")
        for event, expected in (("relay", 140), ("escort", 155), ("sleeve", 210),
                                ("maid_note", 235), ("nurse_note", 260)):
            self.assertEqual([item["at"] for item in records(game, event)], [expected])
        self.assertEqual(records(game, "bell")[0]["details"]["support"], "doctor")
        self.assertIn("TX", evidence(game))
        play(game, seq("collect", accuse("E3", "public")))
        self.assertEqual((game.view()["ending"]["id"], game.view()["time"]), ("F7", 295))

    def test_legacy_interactions_cannot_invent_a_report(self):
        game = estate("C", "A", "inspect:A", "ask:maid", "C", "H", wait(95), "ask:doctor")
        self.assertTrue({"PA", "TM", "E4"} <= evidence(game))
        self.assertNotIn("TX", evidence(game))
        self.assertFalse(records(game, "sleeve"))
        self.assertFalse(records(game, "nurse_note"))

    def test_doctor_already_conducting_an_interview_gets_no_hidden_update(self):
        game = estate(*SLEEVE, "C", "H", wait(80), "ask:doctor")
        self.assertEqual(game.view()["time"], 95)
        self.assertTrue(records(game, "maid_note"))
        self.assertTrue(records(game, "relay_blocked"))
        self.assertFalse(records(game, "nurse_note"))
        play(game, seq(wait(115), "ask:doctor"))
        self.assertEqual(evidence(game), {"PA", "E4"})

    def test_occupied_doctor_before_at_and_after_nurse_arrival(self):
        for end in (89, 90, 91):
            with self.subTest(end=end):
                game = estate(*SLEEVE, "C", "H", wait(end - 15), "ask:doctor")
                self.assertNotIn("TX", evidence(game))
                play(game, seq(wait(96), "ask:doctor"))
                self.assertEqual("TX" in evidence(game), end < 90)
                self.assertEqual([r["at"] for r in records(game, "nurse_note")],
                                 [95] if end < 90 else [])
                self.assertEqual([r["at"] for r in records(game, "relay_blocked")],
                                 [] if end < 90 else [90])

    def test_both_speakers_are_busy_and_bystanders_cannot_read_private_words(self):
        for approach, room, start, participants in (
            (seq("C", "I"), "I", 65, ("maid", "nurse")),
            (seq("C", "H", wait(90)), "H", 90, ("nurse", "doctor")),
        ):
            with self.subTest(room=room):
                game = estate(*SLEEVE, *approach)
                view = game.view()
                self.assertEqual((view["room"], view["time"]), (room, start))
                for actor in participants:
                    self.assertIn(actor, view["actors"])
                    self.assertEqual(view["busy"][actor], "talk")
                    self.assertNotIn("ask:" + actor, options(game))
                play(game, seq(wait(start + 5)))
                self.assertNotIn("TX", evidence(game))
                self.assertEqual([e["id"] for e in game.view()["links"]], ["sleeve"])

    def test_one_wait_drives_both_relay_legs_over_the_local_test_wire(self):
        with mock_source(extras=True) as source:
            game = estate(*SLEEVE, wait(115), provider=source)
            self.assertEqual(game.view()["room"], "A")
            self.assertNotIn("TX", evidence(game))
            self.assertEqual([r["at"] for r in records(game, "nurse_note")], [95])
            self.assertEqual([r["context"]["time"] for r in source.calls
                              if r["action"].startswith("npc:")], [45, 65, 70, 90])
            self.assertEqual([r["details"]["source"] for r in records(game, "choice")],
                             ["online"] * 4)
            call_count = len(source.calls)
        resumed = Game.restore(saved(game))
        play(resumed, seq("C", "H", "ask:doctor"))
        self.assertEqual(len(source.calls), call_count)
        self.assertEqual(evidence(resumed), {"PA", "TX", "E4"})
        replay(saved(resumed), resumed.view())

    def test_save_during_corridor_travel_and_partial_conversation(self):
        stop_times = (54, 55, 64, 67, 70, 79, 83, 90, 94, 96)
        route = SLEEVE + seq(*(wait(m) for m in stop_times), "C", "H", "ask:doctor")
        game = Game.new(full=True)
        for action in route:
            play(game, [action])
            game = Game.restore(saved(game))
        clean = estate(*route)
        self.assertEqual(game.audit(), clean.audit())
        self.assertEqual(game.view(), clean.view())
        self.assertIn("TX", evidence(game))
        replay(saved(game), game.view())

    def test_private_local_protocol_rejects_forced_success_on_refusal(self):
        for blocker, choice, delivered in ((None, "", True), ("maid", "stay", False),
                                           ("maid", "withdraw", False), ("nurse", "stay", False),
                                           ("nurse", "withdraw", False)):
            overrides = {blocker: choice} if blocker else {}
            with self.subTest(actor=blocker, choice=choice), mock_source(choices=overrides) as source:
                game = estate(*SLEEVE_TO_HALL, "ask:doctor", provider=source)
                self.assertEqual("TX" in evidence(game), delivered)
                self.assertEqual(bool(records(game, "nurse_note")), delivered)
                self.assertEqual(bool(records(game, "maid_note")), blocker != "maid")
                self.assertEqual(game.view()["stats"]["fallback"], 0)
                npcs = [call["context"] for call in source.calls if call["action"].startswith("npc:")]
                if delivered:
                    self.assertEqual([(n["actor"], n["time"]) for n in npcs],
                                     [("maid", 45), ("maid", 65), ("nurse", 70), ("nurse", 90)])
                for ctx in npcs:
                    self.assertNotIn("evidence", ctx)
                    self.assertNotIn("cited", ctx)
                if blocker == "maid":
                    self.assertNotIn("nurse", {n["actor"] for n in npcs})


if __name__ == "__main__":
    unittest.main()
