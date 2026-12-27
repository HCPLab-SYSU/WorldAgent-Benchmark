"""Action-only acceptance witnesses for 《九点钟声》.

Run from runtime/: python -m manor.checks.routes [D1 D2 ...] [--trace]
Use --full to check the same witnesses with the additional wings enabled.
The optional --fixture flag uses a loopback transport double, not an LLM.
These are developer checks, not a source of game data. They never use model keys.
"""

from __future__ import annotations

import argparse
import json
from copy import deepcopy
from typing import Any, NamedTuple

from manor.event_rules import RuleSource
from manor.game import Game


class Step(NamedTuple):
    action: str
    params: dict[str, Any]


def step(action: str, **params) -> Step:
    return Step(action, params)


def wait(until: int) -> Step:
    return step("wait", until=until)


def accuse(proof: str = "E4", disposition: str = "private", **overrides) -> Step:
    params = {
        "suspect": "writer",
        "evidence": ["E1", "E2", proof],
        "motive": "royalties",
        "method": "swap",
        "window": "1650",
        "disposition": disposition,
    }
    params.update(overrides)
    return Step("accuse", params)


def seq(*items: str | Step) -> tuple[Step, ...]:
    """Use single room letters as shorthand for literal one-edge moves."""
    return tuple(
        item if isinstance(item, Step)
        else step("move:" + item if len(item) == 1 and item in "HSBMGRKDYWCIAT" else item)
        for item in items
    )


# Prefixes are player inputs, never checkpoints or expectations fed to the engine.
STUDY = seq("S", "search", "H")
P = STUDY + seq("B", "show:E1")
Q = P + seq("assign:ledger", "H", "R", "refuel", "H", "ask:doctor")
G_LEDGER = Q + seq("M", wait(190), "H", "collect")
L = P + seq("assign:ledger", "H", "ask:doctor", "take_portable", "M")
D0 = STUDY + seq("M", "ask:merchant", "H", "B", "show:E1", "assign:ledger")
RELAY = D0 + seq("show:E3", "H", "R")
OFFSTAGE = seq(wait(200), "H", "collect")
RELAY_CLEAR = RELAY + OFFSTAGE
F8_REQUEST = G_LEDGER + seq("M", "ask:merchant", "compare_copy", "H", "request_witness")

ROUTES = {
    "A": P + seq("H", "ask:doctor", accuse()),
    "B": Q + seq(wait(200), "collect", accuse("E4", "public")),
    "C": P + seq("H", accuse(suspect="butler", evidence=["E2"])),
    "D": seq(wait(360)),
    "E": seq("G", "secure_gate", wait(360)),
    "F": P + seq("assign:ledger", "H", "ask:doctor", "M", wait(190)),
    "G": G_LEDGER + seq(accuse("E4", "public")),
    "guard": P + seq("assign:guard", "H", "ask:doctor", "M", wait(190), "H", accuse()),
    "private": G_LEDGER + seq(accuse()),
    "counterfoil": P + seq("H", "M", "ask:merchant", "H", accuse("E3")),
    "late": STUDY + seq("ask:doctor", "B", "assign:guard", "H", wait(190), "M",
                        "ask:merchant", "H", "verify", accuse()),
    "L0": L + seq(wait(180)),
    "L1": L + seq("hang_lamp", wait(190), "H", "collect", accuse("E4", "public")),
    "L2": L + seq("H", "R", "refuel", "H", "M", wait(190), "H", "collect",
                  accuse("E4", "public")),
    "D1": RELAY_CLEAR + seq(accuse("E3", "public")),
    "D2": D0 + seq(wait(125), "H", "R") + OFFSTAGE + seq(accuse("E3", "public")),
    "D3": RELAY_CLEAR + seq(accuse("E3", "public")),
    "D4": RELAY_CLEAR + seq(accuse("E3", "public")),
    "F8": F8_REQUEST + seq(wait(275), accuse("E4", "sealed")),
    "F8-D1": RELAY_CLEAR + seq("M", "compare_copy", "H", "request_witness", wait(270),
                               accuse("E3", "sealed")),
}

# Separately hand-counted outcomes. No branch names, values or trace ids in input.
EXPECTED = {
    "A": ("F1", 100), "B": ("F2", 220), "C": ("F3", 85), "D": ("F4", 330),
    "E": ("F5", 360), "F": ("F6", 180), "G": ("F7", 220),
    "guard": ("F1", 210), "private": ("F1", 220), "counterfoil": ("F1", 120),
    "late": ("F1", 250), "L0": ("F6", 180), "L1": ("F7", 220), "L2": ("F7", 220),
    "D1": ("F7", 230), "D2": ("F2", 230), "D3": ("F2", 230), "D4": ("F2", 230),
    "F8": ("F8", 285), "F8-D1": ("F8", 280),
}


class Decline(RuleSource):
    """D4 varies one permitted NPC choice only, through the normal provider."""

    def npc(self, actor, choices, context, default, timeout=2.0):
        if actor == "merchant" and "decline" in choices:
            default = "decline"
        return super().npc(actor, choices, context, default, timeout=timeout)


def play(game, steps, provider=None):
    """Play only actions available at the current UI, without synthetic state edits."""
    if provider is None:
        provider = RuleSource()
    for action, params in steps:
        before = game.view()
        options = {item["id"] for item in before["actions"]}
        now, room = before["time"], before["room"]
        if action not in options:
            raise AssertionError(f"t={now} in {room}: missing {action}, choices={sorted(options)}")
        rev = game.revision
        game.act(action, deepcopy(params), provider)
        after = game.view()
        if game.revision != rev + 1 or not now < after["time"] <= 360:
            raise AssertionError(f"Invalid progress after {action}: t={now}->{after['time']}, "
                                 f"revision={rev}->{game.revision}")
    return game


def trial(name: str, provider=None, *, full=False):
    community = name in {"F8", "F8-D1"}
    game = Game.new(community=community, full=True) if full else Game.new(community=community)
    if name == "D3":
        game.block_doctor(130, 145)
    if name == "D4" and provider is None:
        provider = Decline()
    return play(game, ROUTES[name], provider)


def _trace(event: dict) -> str:
    """A developer-only causal trace. Do not print the private model payload."""
    summary = {k: event[k] for k in ("id", "at", "actor", "kind", "parents")}
    fields = ("action", "choice", "source", "ops", "key", "origin", "room", "destination",
              "end", "support", "ledger_saved", "merchant_alive", "detective_alive", "ending")
    summary.update({k: event["details"][k] for k in fields if k in event["details"]})
    summary["writes"] = len(event["changes"])
    return json.dumps(summary, separators=(",", ":"))


def main() -> int:
    parser = argparse.ArgumentParser(description="Game acceptance witnesses; no real model calls")
    parser.add_argument("routes", nargs="*", help="Space-separated route names, default all")
    parser.add_argument("--trace", action="store_true",
                        help="Print compact developer-only causal edges with spoilers, not raw saves")
    parser.add_argument("--fixture", action="store_true",
                        help="Use only a local HTTP test fixture on 127.0.0.1; never a real model")
    parser.add_argument("--full", action="store_true", help="Use the full manor map")
    args = parser.parse_args()
    passed = total = 0
    mode = "Loopback fixture, no LLM" if args.fixture else "Offline"
    print(f"{mode} | {'Full manor' if args.full else 'Six areas'} | NO external requests")
    for name in args.routes or ROUTES:
        if name not in ROUTES:
            parser.error(f"Unknown route {name}. Choose from {', '.join(ROUTES)}")
        total += 1
        try:
            if args.fixture:
                from manor.checks.check_rules import mock_source
                choices = {"merchant": "decline"} if name == "D4" else {}
                with mock_source(choices=choices) as source:
                    game = trial(name, source, full=args.full)
            else:
                game = trial(name, full=args.full)
            view = game.view()
            actual = ((view["ending"] or {}).get("id"), view["time"])
            audit = game.audit()
            plans = [plan for entry in game.dump()["inputs"] for plan in entry["plans"]]
            count_npc = sum(plan["action"].startswith("npc:") for plan in plans)
            expected_source = "online" if args.fixture else "offline"
            unexpected = sum(plan["source"] != expected_source for plan in plans)
            ok = actual == EXPECTED[name] and bool(audit) and not unexpected
            passed += int(ok)
            print(f"{name:12} {'PASS' if ok else 'FAIL'} {str(actual[0]):>4} "
                  f"t={actual[1]:3}  actions={game.revision:2} records={len(audit):3} "
                  f"rules(player/npc)={len(plans)-count_npc}/{count_npc}"
                  + (f" unexpected rule sources={unexpected}" if unexpected else "")
                  + ("" if ok else f" expected={EXPECTED[name]}"))
            if args.trace:
                for entry in audit:
                    print(_trace(entry))
        except Exception as error:
            print(f"{name:12} ERROR {type(error).__name__}: {error}")
    print(f"{mode} route checks: {passed}/{total}")
    return int(passed != total)


if __name__ == "__main__":
    raise SystemExit(main())
