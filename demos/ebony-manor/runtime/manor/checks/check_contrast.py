"""Local software attribution. This is not a benchmark or an LLM quality run."""

from __future__ import annotations

import json
import unittest

from .check_rules import mock_source
from .routes import ROUTES, play, seq
from manor.event_rules import RuleSource
from manor.game import Game
from manor.replay import replay


class PlayerOnly:
    """B: the same model-authored player steps as C, but local NPC decisions."""

    def __init__(self, peer):
        self.player = peer.player
        self.npc = RuleSource().npc


def contrast():
    # A/B/C use identical user inputs. The peer has no game object. Its merchant
    # may choose either permitted reply but cannot determine the world outcome.
    a = play(Game.new(), ROUTES["D1"])
    with mock_source(choices={"merchant": "decline"}, extras=True) as peer:
        b = play(Game.new(), ROUTES["D1"], PlayerOnly(peer))
        c = play(Game.new(), ROUTES["D1"], peer)
    return a, b, c


def summary(game):
    events = game.audit()
    plans = [plan for x in game.inputs for plan in x["plans"]]
    return dict(
        ending=game.view()["ending"]["id"],
        time=game.minute,
        player_http=sum(p["source"] == "online" and "choice" not in p for p in plans),
        npc_http=sum(p["source"] == "online" and "choice" in p for p in plans),
        choices=[
            (e["at"], e["actor"], e["details"]["choice"])
            for e in events
            if e["kind"] == "choice"
        ],
        support=next(e["details"]["support"] for e in events if e["kind"] == "bell"),
    )


class Contrast(unittest.TestCase):
    def test_acceptance_boundary(self):
        a, b, c = contrast()
        for g in (a, b, c):
            self.assertEqual(g.minute, 230)
            self.assertEqual(
                tuple((d["action"], d["params"]) for d in g.inputs), ROUTES["D1"]
            )
            self.assertEqual(g.view()["evidence"], a.view()["evidence"])
            self.assertEqual(g.view(), replay(g.dump()).view())

        def player_parts(g):
            return [
                p["steps"]
                for step in g.inputs
                for p in step["plans"]
                if "choice" not in p
            ]

        self.assertNotEqual(player_parts(a), player_parts(b))
        self.assertEqual(player_parts(b), player_parts(c))
        values = list(map(summary, (a, b, c)))
        self.assertEqual(
            [(v["player_http"], v["npc_http"]) for v in values],
            [(0, 0), (7, 0), (7, 4)],
        )
        self.assertEqual([v["ending"] for v in values], ["F7", "F7", "F2"])
        self.assertEqual([v["support"] for v in values], ["doctor", "doctor", "none"])
        self.assertEqual(values[1]["choices"][:-1], values[2]["choices"][:-1])
        self.assertEqual(values[2]["choices"][-1], (150, "merchant", "decline"))

    def test_permitted_time_choice_changes_observation_not_verdict(self):
        # The clue itself is unreadable at completion in either case. An
        # earlier read can leave a partial observation before the lights go.
        for offset in (1, 19):

            def retime(reply):
                for s in reply["steps"]:
                    if s["op"] == "read_imprint":
                        s.update(at=offset, batch=f"g{offset}")

            with mock_source(mutate=retime) as peer:
                g = play(Game.new(), seq("S", "H", "S"), peer)
                g.act("wait", {"until": 110}, peer)
                g.act("search", {}, peer)
            self.assertFalse(g.view()["lights"])
            self.assertEqual(g.minute, 130)
            self.assertFalse(g.view()["evidence"])
            self.assertEqual(g.view()["stats"]["generated"], 1)
            self.assertEqual(
                "read_imprint" in g.k.person("detective")["known"], offset == 1
            )
            replay(g.dump())


if __name__ == "__main__":
    print("Loopback protocol doubles only. External model calls: 0")
    print(
        json.dumps(
            dict(zip("ABC", map(summary, contrast()))), ensure_ascii=False, indent=2
        )
    )
    unittest.main()
