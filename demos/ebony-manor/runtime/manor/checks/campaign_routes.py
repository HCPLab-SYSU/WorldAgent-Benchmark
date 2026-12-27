"""End-to-end witnesses for the long campaign. Never imported by the player.

Every prefix is played from Game.new or restored from a real prior action.
Branch guards are exercised by the published actions, never patched flags.
The HTTP option uses only an ephemeral loopback protocol peer.
"""

from __future__ import annotations
import argparse
from collections import Counter
import json
from pathlib import Path
from unittest.mock import patch
from manor.game import Game
from manor.replay import ancestry, audit_invariants, replay
from .check_rules import mock_source
from .long_qa import next_command, task_input, final_input, validate_public


def play_to(game, stop="final", *, lower=(), strategy=2, optional=False, provider=None):
    """Only choose among reachable actions and never set the world directly."""
    for _ in range(500):
        if (
            game.phase in (stop, "terminal")
            or (game.chapter, game.data["pending"]) == stop
        ):
            return game
        view = game.view()
        cmd = next_command(view, optional)
        params = {}
        if cmd == "solve":
            if game.data["pending"] == "@strategy":
                value = strategy
            elif game.data["pending"].startswith("x_"):
                value = list(game.task["answer"])
            else:
                value = task_input(view, game.chapter in lower)
            params = {"answer": value}
        elif cmd == "summation":
            raise AssertionError(stop)
        game.act(cmd, params, provider)
        if game.notice:
            raise AssertionError((cmd, game.notice))
    raise AssertionError("调查未能收束")


def hear(game, method, provider=None):
    if game.phase == "terminal":
        return game
    assert game.phase == "final"
    data = final_input(game.view(), method == "number")
    if method == "private":
        data["answers"][-1] = 0
    if method == "wrong":
        data["answers"][0] = 0
    if method == "weak":
        data["proof"][0] = "c1:pipe"
    game.act("summation", data, provider)
    if method == "weak":
        assert game.phase == "final" and game.notice and game.moment == 310
        game.act("summation", data, provider)
    return game


def examine(game, expected, *, recompute):
    view = game.view()
    ending = view["ending"]
    assert ending["id"] == expected, (expected, ending)
    assert game.phase == "terminal" and not game._menu() and not view["actions"]
    validate_public(view)
    trace = game.k.records
    assert trace[-1]["kind"] == "terminal"
    assert not game.active and not game.k._queue
    assert not game.k.facts["private_steps"] and not game.k.facts["steps"]
    assert len({e["id"] for e in game.evidence}) == len(game.evidence)
    causes = ancestry(trace, trace[-1]["id"])
    sent = next(r for r in trace if r["kind"] == "bell")
    assert sent in causes
    assert bool(game._fact("after_bell_exam")) == (expected != "F6")
    if expected == "F4":
        assert not view["sealed"] and game.k.world.cell_of("writer") == "G"
        assert game.k.person("writer")["duty"] == "gone"
        assert game._fact("escape") in trace[-1]["parents"]
    if expected == "F5":
        assert view["sealed"] and view["time"] == 360 and not game._fact("escape")
    if expected != "F6":
        filing = next(e for e in reversed(trace) if e["kind"] == "hearing")
        required = {game.provenance[k] for k in filing["details"]["citations"]}
        assert len(required) == 5 and required <= set(filing["parents"])
        assert game._fact("accusation_recorded") in {r["id"] for r in causes}
    if recompute:
        with (
            patch(
                "socket.create_connection",
                side_effect=AssertionError("replay used a network connection"),
            ),
            patch(
                "manor.event_rules.RuleSource._issue",
                side_effect=AssertionError("replay regenerated a rule"),
            ),
        ):
            result = replay(game.dump(), view)
            assert result.view() == view
    return dict(
        id=expected,
        heading=ending["title"],
        revision=game.revision,
        materials=len(game.evidence),
        chapter=game.chapter,
        logical_clock=game.minute,
        story_clock=game.moment,
        originals=game.data["original"],
        merchant_alive=game.k.person("merchant")["alive"],
        sealed=view["sealed"],
        ending_parents=len(causes) - 1,
        records=len(trace),
        base=ending.get("base"),
        recomputed=recompute,
        choices={int(k): item["answer"] for k, item in game.data["decisions"].items()},
        strategy=next(
            x["details"]["answer"]
            for x in trace
            if x["kind"] == "deduction" and x["details"]["task"] == "@strategy"
        ),
        decisions=[
            (e["actor"], e["details"]["choice"]) for e in trace if e["kind"] == "choice"
        ],
        rules=dict(Counter(p["source"] for r in game.inputs for p in r["plans"])),
    )


def witnesses(recompute=True):
    # Two investigations, then true forks from the appointment and the hearing.
    goal = []
    for down, strategy, variants in [
        ((), 2, [("F9", "public"), ("F8", "number"), ("F3", "wrong"), ("F5", "weak")]),
        ((), 0, [("F1", "public")]),
        ((3, 4, 5, 8), 2, [("F2", "public"), ("F4", "weak")]),
        ((3, 4, 5, 8), 1, [("F6", "private")]),
        ((4,), 2, [("F7", "public")]),
    ]:
        game = play_to(Game.new(campaign=True), lower=down, strategy=strategy)
        snapshot = game.dump()
        for code, method in variants:
            sample = hear(Game.restore(snapshot), method)
            record = examine(sample, code, recompute=recompute)
            goal.append(record)
            print(
                code,
                record["heading"],
                "steps",
                record["revision"],
                "events",
                record["records"],
                flush=True,
            )
        assert game.dump() == snapshot
    assert {r["id"] for r in goal} == {"F" + str(n) for n in range(1, 10)}
    return sorted(goal, key=lambda r: r["id"])


def wire(recompute=True):
    """Validate the public HTTP contract at every ordinary investigation node."""
    with mock_source(extras=True) as peer:
        g = Game.new(campaign=True)
        play_to(g, lower=(4,), strategy=2, optional=True, provider=peer)
        hear(g, "public", peer)
        calls = peer.calls
    summary = examine(g, "F7", recompute=recompute)
    plans = [p for x in g.inputs for p in x["plans"]]
    assert len(plans) == len(calls) and all(p["source"] == "online" for p in plans), (
        Counter((p["source"], p.get("reason")) for p in plans)
    )
    assert all(x["plans"] for x in g.inputs if x["action"].startswith("visit:"))
    assert all(not x["plans"] for x in g.inputs if x["action"].startswith("move:"))
    people = Counter(c["context"]["actor"] for c in calls)
    assert set(people) == {"detective", "doctor", "merchant", "butler", "nurse", "maid"}
    assert all(
        not {
            "answer",
            "proof",
            "notes",
            "secrets",
            "ending",
            "run_id",
            "evidence",
            "chapter_scripts",
        }
        & c["context"].keys()
        for c in calls
        if c["context"]["actor"] != "detective"
    )
    assert all(
        "case_minute" in c["context"] and c["context"]["sources"]
        for c in calls
        if c["context"]["actor"] != "detective"
    )
    assert all(
        all(
            s not in json.dumps(c, ensure_ascii=False)
            for s in ("ev-", "verdict_tries", "c8:signal", "F9", "F2", "api_key")
        )
        for c in calls
    )
    groups = Counter(
        c["action"].split(":")[1] for c in calls if c["action"].startswith("folio:")
    )
    assert set(groups) == {
        "examine",
        "interview",
        "verify",
        "confront",
        "choice",
        "exhibit",
        "arrange",
        "closing",
    }
    assert g._fact("independent_note") and g._fact("escort")
    summary.update(
        calls=len(calls),
        actors=dict(people),
        groups=dict(groups),
        schedules_with_extra_operation=sum(
            any(s["op"] in ("compare_scope", "review_duty") for s in p["steps"])
            for p in plans
        ),
    )
    print("Loopback only", summary, flush=True)
    return summary


def story(recompute=True):
    raw = json.loads(
        (
            Path(__file__).resolve().parents[1] / "packs" / "borrowed-light.json"
        ).read_text(encoding="utf-8-sig")
    )
    with mock_source(extras=True) as peer:
        g = Game.new(campaign=True, pack=raw)
        assert "nodes" not in g.view()["pack"]
        play_to(g, optional=True, provider=peer)
        hear(g, "public", peer)
        calls = json.dumps(peer.calls, ensure_ascii=False)
        for scene in raw["nodes"]:
            assert scene["name"] not in calls and scene["clue"]["name"] not in calls
        assert raw["title"] not in calls and raw["closing"]["title"] not in calls
    result = examine(g, "X1", recompute=recompute)
    assert result["base"] == "F9"
    assert sum(":x_" in item["id"] for item in g.evidence) == len(raw["nodes"])
    assert g._fact("supplement_fulfilled") in g.k.records[-1]["parents"]
    off = play_to(Game.new(pack=raw, campaign=True), optional=False)
    hear(off, "public")
    assert off.k.facts["ending"] == "F9"
    assert not off._fact("supplement_fulfilled")
    audit_invariants(off.k.records)
    print("Supplement", result, flush=True)
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--only", choices=("offline", "wire", "story", "all"), default="offline"
    )
    parser.add_argument("--out", type=Path)
    parser.add_argument("--no-replay", action="store_true")
    opt = parser.parse_args()
    report = {}
    for key, fn in [("offline", witnesses), ("wire", wire), ("story", story)]:
        if opt.only in ("all", key):
            report[key] = fn(not opt.no_replay)
            if opt.out:
                opt.out.parent.mkdir(exist_ok=True, parents=True)
                opt.out.write_text(
                    json.dumps(report, ensure_ascii=False, indent=2) + "\n",
                    encoding="utf-8",
                )


if __name__ == "__main__":
    main()
