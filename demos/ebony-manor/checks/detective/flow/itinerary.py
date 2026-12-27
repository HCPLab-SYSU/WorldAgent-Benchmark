"""Derive a private control itinerary from an independent, offline game.

The release never imports these fixtures. Godot's external test script receives
button tags and the small public observations needed to detect divergence.
The tests never write world state or load a prepared player save.
"""

from __future__ import annotations

from collections import Counter
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
RUNTIME = ROOT / "runtime"
sys.path.insert(0, str(RUNTIME))

from manor.game import Game
from manor.checks.long_qa import (
    check_projection,
    final_input,
    next_command,
    task_input,
    validate_public,
)
from manor.replay import read_frame, replay


def expect(ok, message):
    if not ok:
        raise AssertionError(message)


def observation(view: dict) -> dict:
    ch = view["chronicle"]
    task = ch["task"] or {}
    return dict(
        revision=view["revision"],
        chapter=view["chapter"],
        room=view["room"],
        time=view["time"],
        phase=ch["phase"],
        task=task.get("id", ""),
        kind=task.get("kind", ""),
        attempts=task.get("attempts", 0),
        notice=ch["notice"],
        evidence=[e["id"] for e in view["evidence"]],
        actions=sorted(a["id"] for a in view["actions"]),
        beats=len(ch["beats"]),
        ending=(view.get("ending") or {}).get("id", ""),
    )


def puzzle_tags(task: dict, answer):
    """Describe actual selection steps. Each entry is one GUI click."""
    kind = task["kind"]
    if kind == "artifact":
        for face in ("back", "top", "left", "bottom", "right", "front"):
            yield f"artifact:face:{face}"
        for index, selected in enumerate(answer):
            yield f"artifact:answer:{index}:{selected}"
        yield "artifact:submit"
        return
    if task["attempts"]:
        yield "lab:reset"
    if kind == "dial":
        for wheel, value in enumerate(answer):
            for _ in range(value):
                yield f"lab:next:{wheel}"
    elif kind == "route":
        for node in answer:
            yield f"lab:place:{node}"
    elif kind == "select":
        for selected in answer:
            yield f"lab:item:{selected}"
    elif kind == "choice":
        yield f"lab:option:{answer}"
    elif kind == "pair":
        for left, right in enumerate(answer):
            yield f"lab:left:{left}"
            yield f"lab:right:{right}"
    elif kind == "order":
        positions = list(range(len(answer)))
        for index, value in enumerate(answer):
            previous = positions.index(value)
            for _ in range(previous - index):
                yield f"lab:up:{value}"
            positions.insert(index, positions.pop(previous))
        expect(positions == answer, "Ordering fixture is not a permutation")
    elif kind == "cross":
        yield f"lab:line:{answer[0]}"
        yield f"lab:proof:{answer[1]}"
    elif kind == "board":
        yield f"lab:option:{answer['option']}"
        for proof in answer["proof"]:
            yield f"lab:proof:{proof}"
    else:
        raise AssertionError(f"No driver for {kind}")
    yield "lab:submit"


def hearing_tags(params: dict):
    for number, index in enumerate(params["answers"]):
        yield f"trial:q:{number}"
        yield f"trial:answer:{index}"
    for number, proof in enumerate(params["proof"]):
        yield f"trial:g:{number}"
        yield f"trial:proof:{proof}"
    yield "trial:review"
    yield "trial:submit"


def _wrong_dial(task, right):
    # Move one real wheel to another valid position without inventing a clue.
    wrong = list(right)
    wrong[0] = (wrong[0] + 1) % len(task["wheels"][0])
    expect(wrong != right, "No alternative dial position")
    return wrong


def branch_inputs(ending, alternate):
    # Same player decisions as manor.checks.campaign_routes.witnesses.
    # The expected ending is never passed to the game.
    lower = set(range(1, 9)) if alternate else set()
    if ending in {"F2", "F4", "F6"}:
        lower = {3, 4, 5, 8}
    elif ending == "F7":
        lower = {4}
    strategy = 0 if alternate or ending == "F1" else 1 if ending == "F6" else 2
    return lower, strategy


def _hearing(front, expected, alternate, revise, attempt):
    params = final_input(front, alternate=alternate or expected == "F8")
    if expected == "F3":
        params["answers"][0] = 0
    weak = expected in {"F4", "F5"}
    if weak or (revise and not attempt):
        params["proof"][0] = "c1:pipe"
    if not attempt:
        buttons = list(hearing_tags(params))
    else:
        # The previous draft is still available. Re-enter through the review
        # sheet, amend just the incorrect citation, and verify the rest stayed.
        buttons = ["trial:review"]
        if not weak:
            buttons += ["trial:edit:5", "trial:proof:" + params["proof"][0], "trial:review"]
        buttons.append("trial:submit")
    return params, buttons


def compile_route(through=8, *, optional=False, alternate=False, story=False,
                  navigation=False, ending=None, revise=False):
    """Select only exposed actions. Record expected input and state in memory."""
    pack = None
    if story:
        optional = True
        pack = json.loads((RUNTIME / "manor/packs/borrowed-light.json").read_text("utf-8-sig"))
    case = Game.new(campaign=True, pack=pack)
    route = dict(story=story, steps=[], initial=observation(case.view()))
    inputs = []
    mistakes = 0
    hearings = 0
    expected = ending or ("X1" if story else "F1" if alternate else "F9")
    lower, strategy = branch_inputs(ending, alternate)
    kinds = Counter()
    rooms = set()
    for _ in range(500):
        front = case.view()
        ch = front["chronicle"]
        if pack:
            validate_public(front)
            expect(front["pack"]["id"] == pack["id"], "Missing community story")
        else:
            check_projection(front, optional)
        rooms.add(front["room"])
        if front["ending"] or (front["chapter"] == through and ch["phase"] == "interval"):
            break
        command = next_command(front, optional)
        params = {}
        task = ch["task"]
        wrong = bool(task and task["kind"] == "dial" and not mistakes)
        if command == "solve":
            if task["id"].endswith(":@strategy"):
                value = strategy
            elif ":x_" in task["id"]:
                value = list(case.task["answer"])
            else:
                value = task_input(front, alternate=front["chapter"] in lower)
            if wrong:
                value = _wrong_dial(task, value)
                mistakes += 1
            else:
                kinds[task["kind"]] += 1
            params = {"answer": value}
            buttons = list(puzzle_tags(task, value))
        elif command == "summation":
            params, buttons = _hearing(front, expected, alternate, revise, hearings)
            hearings += 1
        elif command == "advance":
            buttons = ["interval:advance"]
        elif command == "strategy":
            buttons = ["confirm:go"]
        elif navigation and command.startswith("move:"):
            buttons = ["field:map", f"map:{command[5:]}", "map:go", "confirm:go"]
        elif navigation and command.startswith("visit:"):
            clue = command[6:]
            if command == "visit:clock" and front["chapter"] == 1:
                buttons = ["pin:visit:clock", "confirm:go"]
            elif len(front["evidence"]) % 2:
                buttons = ["field:leads", "lead:" + clue, "confirm:go"]
            else:
                buttons = ["field:map", "map:lead:" + clue, "confirm:go"]
        elif navigation and command == "board":
            buttons = ["field:board", "confirm:go"]
        else:
            buttons = ["field:actions", f"action:{command}", "confirm:go"]
        case.act(command, params)
        after = case.view()
        expect(after["revision"] == front["revision"] + 1, "Action did not advance exactly once")
        if wrong:
            expect(after["chronicle"]["notice"], "Missing retry feedback")
            expect(after["chronicle"]["task"]["attempts"] == 1, "Dial did not reject")
            expect(after["time"] == front["time"], "Retry consumed story time")
            expect(after["evidence"] == front["evidence"], "Retry granted evidence")
        elif command == "summation" and hearings == 1 and (revise or expected in {"F4", "F5"}):
            expect(not after["ending"] and after["chronicle"]["notice"], "Missing hearing review")
            expect(after["time"] == 310, "Unexpected time after weak evidence")
            expect(ch["final"] == after["chronicle"]["final"], "A revised hearing lost choices")
        else:
            expect(not after["chronicle"]["notice"], f"Unexpected rejection at {command}")
        row = dict(command=command, buttons=buttons, expect=observation(after))
        route["steps"].append(row)
        inputs.append((command, params, (task or {}).get("kind", "")))
    else:
        raise AssertionError("Investigation did not terminate")
    expect(mistakes == 1, "Retry fixture missing")
    if ending == "F6":
        expect(front["chapter"] == 5 and front["ending"]["id"] == "F6", "Missed early ending")
        expect(not hearings and not front["actions"], "Terminal case exposed further actions")
    elif through == 8:
        expect(front["chapter"] == through, "Campaign ended before requested chapter")
        expect(hearings == (2 if revise or expected in {"F4", "F5"} else 1), "Wrong hearing count")
        expect(front["ending"]["id"] == expected, f"Expected {expected}")
        expect(len(rooms) == 14, f"Missed rooms; visited {sorted(rooms)}")
        expect(kinds["artifact"] == 8 and kinds["board"] == 8, "Chapter activity omitted")
        expect(kinds["cross"] == 16, "Missed a confrontation")
        target = (105 if optional else 89) + (len(pack["nodes"]) if pack else 0)
        expect(len(front["evidence"]) == target, f"Expected {target} pieces of evidence")
    else:
        expect(front["chapter"] == through, "Campaign ended before requested chapter")
    route["summary"] = dict(
        actions=len(inputs),
        rooms=sorted(rooms),
        puzzles=dict(kinds),
        chapter=front["chapter"],
        hearings=hearings,
        retry=mistakes,
        materials=len(front["evidence"]),
        ending=(front["ending"] or {}).get("id"),
        optional=optional,
        alternate=alternate,
        story=story,
        navigation=navigation,
    )
    return route, inputs


def _comparable(kind, params):
    # Only set-valued tasks allow a renderer to reorder the player's picks.
    if kind == "select":
        return {"answer": sorted(params["answer"])}
    if kind == "board":
        answer = params["answer"]
        return {"answer": dict(answer, proof=sorted(answer["proof"]))}
    return params


def audit(folder: Path, run_id: str, route: dict, inputs: list):
    """Read the actual game's database after close; never write to it."""
    frozen, stored = read_frame(folder / "manor.sqlite3", run_id)
    expect(len(frozen["inputs"]) == len(inputs), "Input count changed")
    for revision, (entry, planned) in enumerate(zip(frozen["inputs"], inputs, strict=True), 1):
        command, wanted, kind = planned
        expect(entry["action"] == command, f"Unexpected action at revision {revision}")
        expect(_comparable(kind, entry["params"]) == _comparable(kind, wanted),
               f"Player selection mismatch at revision {revision}")
        expect(all(p["source"] == "offline" for p in entry["plans"]),
               f"Non-local plan at revision {revision}")
    expect(observation(stored) == route["steps"][-1]["expect"], "Saved final observation mismatch")
    result = replay(frozen, stored)
    expect(result.revision == len(inputs), "Replay did not consume all inputs")
    return {"replayed": True, "events": len(frozen["audit"]), "inputs": len(inputs)}
