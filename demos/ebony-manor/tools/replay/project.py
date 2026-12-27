"""Reduce an existing observer recording to the fixed fields used by the native game.

This reader has no engine entry points. It never invokes rules or inspects YAML
content. It checks the source bytes against the identifier supplied at capture.
"""

from __future__ import annotations

import argparse
import gzip
from hashlib import sha256
import json
from pathlib import Path
import re

TAPE = Path(__file__).resolve().parents[2] / "game" / "data" / "story.json"
MILESTONES = {
    "gen_burn", "lights_off", "merchant_retire", "merchant_retire_go",
    "merchant_retired", "hunt_on", "writer_attack", "writer_hunt",
    "merchant_death_unseen", "writer_covering", "writer_covering_arrived",
    "storm_off", "writer_flee_on_storm", "writer_flee", "killer_escaped",
    "outcome_killer_escaped",
}
ARRIVALS = {"writer_covering", "writer_hunt", "writer_flee", "merchant_retire_go"}
EDGE = re.compile(r"e_(c\d+_\d+)_(c\d+_\d+)")


def whole(n):
    if n != int(n):
        raise ValueError(f"Unexpected fractional time in manor_night: {n}")
    return int(n)


def read(path: Path):
    with gzip.open(path, "rt", encoding="utf-8-sig") as stream:
        return json.load(stream)


def project(case: Path, capture: dict, operations: list):
    if sha256(case.read_bytes()).hexdigest() != capture["source"]:
        raise ValueError("Case version changed. Do not mix recordings.")
    frames = capture["frames"]
    initial = frames[0]
    people = {
        key: item["holder"]["id"] for key, item in initial["items"].items()
        if item["type"] in {"person", "agent"}
    }
    order = sorted(people)
    if initial["now"] != 0 or "detective" not in people:
        raise ValueError("Expected an initial manor_night observer frame.")
    tracks = {key: set() for key in order}
    states = []
    for index, frame in enumerate(frames):
        t = whole(frame["now"])
        if t != index * capture["tick"]:
            raise ValueError(f"Missing sample before {t}.")
        items = frame["items"]
        house = items["manor"]["state"]
        actors = [
            [items[who]["state"].get("status", "active"), items[who]["state"]["hp"]]
            for who in order
        ]
        summary = [house["gen_fuel"], house["lights_on"], house["storm"], house["outcome"], actors]
        if not states or states[-1][1:] != summary:
            states.append([t] + summary)
        # Pending journeys need not have a completed operation at the final tick.
        for who, transit in frame["transit"].items():
            for leg in transit["remaining"]:
                tracks[who].add((
                    whole(leg["start"]), whole(leg["end"]), leg["from"], leg["to"],
                    transit["event_seq"],
                ))
    events = []
    completed = 0
    for row in operations:
        if row["status"] != "applied":
            continue
        for movement in row["movements"]:
            who = movement["target_id"]
            for segment in movement["segments"]:
                leg = (whole(segment["start"]), whole(segment["end"]), segment["from"],
                       segment["to"], row["event_seq"])
                if leg not in tracks[who]:
                    raise ValueError(f"Movement {leg} not represented in observer recording")
                completed += 1
        logic = row["logic_id"]
        if logic not in MILESTONES:
            continue
        # At a destination the engine can also apply a zero-length movement
        # bookkeeping update. Retain only the arrival that carried a journey.
        if logic in ARRIVALS and not row["movements"]:
            continue
        events.append([whole(row["time"]), row["operation_sequence"], logic])
    edges = []
    for key in initial["edges"]:
        match = EDGE.fullmatch(key)
        if not match:
            raise ValueError("Unknown edge layout")
        edges.append(list(match.groups()))
    print(f"{len(frames)} samples, {len(order)} people, {completed} completed legs, "
          f"{sum(map(len, tracks.values()))} visible legs, {len(events)} indexed events.")
    return {
        "case": "manor_night", "source": capture["source"],
        "duration": whole(frames[-1]["now"]), "tick": capture["tick"],
        "horizon": capture["horizon"], "people": people, "order": order,
        "tracks": {k: [list(leg) for leg in sorted(v)] for k, v in tracks.items()},
        "states": states, "events": sorted(events),
        "rooms": {k: v["state"].get("facility") for k, v in initial["cells"].items()},
        "edges": edges,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", type=Path, required=True)
    parser.add_argument("--recording", type=Path, required=True)
    parser.add_argument("--out", type=Path, help="Optional new projection in a scratch directory")
    args = parser.parse_args()
    folder = args.recording
    tape = project(args.case, read(folder / "capture.json.gz"), read(folder / "operation_record.json.gz"))
    if args.out:
        with args.out.open("x", encoding="utf-8", newline="\n") as stream:
            json.dump(tape, stream, indent=1, ensure_ascii=False)
            stream.write("\n")
    frozen = json.loads(TAPE.read_text(encoding="utf-8-sig"))
    differences = [key for key in tape.keys() | frozen.keys() if tape.get(key) != frozen.get(key)]
    if differences:
        raise SystemExit(f"Review differing fields: {sorted(differences)}")
    print("All fields agree with the shipped observation data.")


if __name__ == "__main__":
    main()
