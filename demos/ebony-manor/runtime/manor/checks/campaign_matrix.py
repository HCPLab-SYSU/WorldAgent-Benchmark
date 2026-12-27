"""Enumerate decision paths by driving the released long case offline.

Branch only at reachable choices. A terminal prefix never acquires fictitious
choices from chapters that can no longer be visited. No world patches.
"""

from __future__ import annotations
import argparse
from collections import Counter
from copy import copy
from itertools import product
import json
from pathlib import Path
from manor.game import Game
from .long_qa import path

# Independent example proofs from the physical descriptions in the story.
PROOFS = list(
    product(
        ["c2:handoff"],
        ["c8:grip", "c8:object"],
        ["c8:signal"],
        ["c7:pairs", "c7:receipt"],
        ["c1:exam", "c5:call"],
    )
)
POSITIVE = (
    "chair",
    "record",
    "reserve",
    "word",
    "message",
    "record",
    "disclose",
    "gate",
)


def play():
    primary = Game.new(campaign=True)
    counts = Counter()
    outcomes = Counter()
    terminals = []
    visited = set()

    def act(g, cmd, params=None):
        # Game.act independently stages the next frontier. Prior immutable
        # checkpoints stay shared while exploring children of the same fork.
        assert cmd in g._menu(), (cmd, g.phase, g.chapter)
        parent = (g.revision, g.moment, len(g.k.records))
        child = copy(g)
        child.act(cmd, params or {})
        assert parent == (g.revision, g.moment, len(g.k.records))
        assert child.revision == parent[0] + 1 and parent[1] <= child.moment <= 360
        assert not child.active and not child.k._queue
        counts["executed_actions"] += 1
        return child

    def check_final(g, expected):
        assert g.phase == "terminal" and not g._menu()
        assert g.k.facts["ending"] == expected, (g.k.facts["ending"], expected)
        assert g.data["outcome"]["id"] == expected
        assert g.k.records[-1]["kind"] == "terminal"
        assert g.beats[-1]["exterior"] == "departure"
        outcomes[expected] += 1

    def trial(g, bits, strategy):
        # All baseline conclusions must still be individually supported.
        assert (
            len(bits) == 8
            and len(g.data["conclusions"]) == 8
            and not g.k.facts["ending"]
        )
        assert len(g.evidence) == 89 and g.moment == 300 and g.room == "H"
        assert all(set(row) <= g.provenance.keys() for row in PROOFS)
        assert g.k.facts["sealed"] == (bits[-1] == 0)
        assert g.k.facts["lights"] == (bits[2] == 0)
        assert g.data["original"] == (strategy != 0)
        assert bool(g._fact("power_loss")) == bool(bits[2])
        assert g.k.person("merchant")["alive"] == (strategy != 2 or bits[4] == 0)
        assert bool(g._fact("independent_note")) == bool(bits[3])
        assert bool(g._fact("escort")) == (strategy != 0 and bits[4] == 0)
        counts["reached_hearing"] += 1

        def submit(current, case, proof):
            return act(
                current, "summation", dict(answers=list(case), proof=list(proof))
            )

        endings = []
        publication = "F9" if all(bits[i] == 0 for i in (0, 3, 6)) else "F7"
        for method in range(3):
            expected = (
                "F2"
                if strategy == 2 and bits[4]
                else "F1"
                if strategy == 0
                else ("F1", publication, "F8")[method]
            )
            # Rotate the eight equally legitimate citation combinations.
            proof = PROOFS[(counts["reached_hearing"] + method) % len(PROOFS)]
            child = submit(g, [2, 1, 3, 0, method], proof)
            check_final(child, expected)
            endings.append(expected)
        wrong = submit(g, [0, 1, 3, 0, 1], PROOFS[0])
        check_final(wrong, "F3")
        weakproof = ["c1:pipe", *PROOFS[0][1:]]
        first = submit(g, [2, 1, 3, 0, 1], weakproof)
        assert first.phase == "final" and first.moment == 310 and first.notice
        repaired = submit(first, [2, 1, 3, 0, 1], PROOFS[-1])
        check_final(repaired, endings[1])
        second = submit(first, [2, 1, 3, 0, 1], weakproof)
        check_final(second, "F4" if bits[7] else "F5")
        assert (second.k.world.cell_of("writer") == "G") == bool(bits[7])
        terminals.append(
            [
                bits,
                strategy,
                *endings,
                wrong.k.facts["ending"],
                second.k.facts["ending"],
            ]
        )
        if counts["reached_hearing"] % 100 == 0:
            print(dict(counts), flush=True)

    def walk(g, bits=(), strategy=None):
        for _ in range(120):
            phase = g.phase
            if phase == "terminal":
                assert len(bits) == 5 and bits[2] == bits[4] == 1 and strategy == 1
                check_final(g, "F6")
                counts["early_endings"] += 1
                terminals.append([bits, strategy, "F6"])
                return
            if phase == "final":
                trial(g, bits, strategy)
                return
            if phase in ("interval", "strategy"):
                g = act(g, "advance" if phase == "interval" else "strategy")
            elif phase == "investigate":
                todo = next(
                    (
                        s
                        for s in g._visible()
                        if not s["optional"] and s["id"] not in g.data["done"]
                    ),
                    None,
                )
                if not todo:
                    g = act(g, "board")
                else:
                    for r in path(g.room, todo["room"]):
                        g = act(g, "move:" + r)
                    visited.add(g.cid + todo["id"])
                    g = act(g, "visit:" + todo["id"])
            else:
                task = g.task
                if task["kind"] == "choice":
                    special = g.data["pending"] == "@strategy"
                    if not special:
                        assert g.data["pending"] == POSITIVE[g.chapter - 1]
                    assert len(task["options"]) == (3 if special else 2)
                    for i in range(len(task["options"])):
                        child = act(g, "solve", {"answer": i})
                        walk(
                            child,
                            bits if special else (*bits, i),
                            i if special else strategy,
                        )
                    return
                if task["kind"] == "board":
                    choice = {
                        "option": task["answer"],
                        "proof": task["proof"][sum(bits) % 2],
                    }
                else:
                    choice = list(task["answer"])
                g = act(g, "solve", {"answer": choice})
                assert not g.notice
        raise AssertionError("Investigation did not reach a choice or end")

    walk(primary)
    assert primary.revision == 0 and len(visited) == 89
    unique = {(tuple(x[0]), x[1]) for x in terminals}
    assert len(unique) == len(terminals)
    assert counts["early_endings"] == 8 and counts["reached_hearing"] == 704
    assert set(outcomes) == {"F" + str(i) for i in range(1, 10)}
    return {
        **counts,
        "distinct_decision_prefixes": len(terminals),
        "scenes": len(visited),
        "terminal_assertions": sum(outcomes.values()),
        "outcomes": dict(outcomes),
        "scope": "原版必查路线。每个完整前缀另检三种处置、误指、纠正后成功与复核失效。计数表示检查次数，不代表结局概率。",
        "columns": [
            "chapter_actions",
            "nine",
            "private_or_early",
            "public",
            "number",
            "wrong",
            "insufficient",
        ],
        "routes": terminals,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=Path)
    args = parser.parse_args()
    data = play()
    if args.out:
        args.out.parent.mkdir(exist_ok=True, parents=True)
        args.out.write_text(
            json.dumps(data, ensure_ascii=False) + "\n", encoding="utf-8"
        )
    print({k: v for k, v in data.items() if k != "routes"})
