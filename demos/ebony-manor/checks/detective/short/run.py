"""Play short cases through the Godot UI, then replay the actual SQLite records.

From the repository root:
  python -B checks/detective/short/run.py --godot <godot-console> --routes G
  python -B checks/detective/short/run.py --distribution <game-folder>

Runs default to temporary profiles, offline rules, a headless viewport and dummy sound.
A Python reference playthrough uses actions only. No world or expected ending
is forwarded to the playable process. Only the external driver reads route.json.
"""
from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "runtime"))
sys.dont_write_bytecode = True

from manor.checks.routes import EXPECTED, ROUTES, accuse, seq, wait
from manor.game import Game
from manor.replay import read_frame, replay

CASES = {
    **{key: (ROUTES[key], *EXPECTED[key]) for key in ("A", "B", "C", "D", "E", "F", "G", "F8", "D1", "late", "L1")},
    "letter": (seq("S", "search", "extra:watermark", "H", "B", "show:E1", "H",
                   "ask:doctor", "extra:confirm", accuse(disposition="archive")), "F9", 125),
    "sleeve": (seq("C", "A", "inspect:A", "show:sleeve", "C", "T", "inspect:T",
                   "C", "H", "ask:doctor", accuse(evidence=["PT", "PA", "TX", "E4"])), "F1", 120),
    "retry": (seq("S", "search", "H", "B", "show:E1", "H", accuse(evidence=[]),
                  "ask:doctor", accuse()), "F1", 110),
    "wings": (seq("B", "ask:butler", "K", "ask:cook", "inspect:K", "D", "inspect:D",
                  "ask:pianist", "H", "R", "refuel", "H", "C", "inspect:C", "I", "inspect:I",
                  "ask:nurse", "C", "A", "ask:maid", "C", "H",
                  accuse(suspect="nurse", evidence=["B0", "TM", "TN"])), "F3", 255),
    "yard": (seq("R", "refuel", "Y", "inspect:Y", "ask:gardener", "W", "inspect:W",
                 "ask:hunter", "ask:old_lady", "fetch_fuel", "Y", "R", "refuel", "H",
                 wait(360)), "F4", 330),
    "midnight": (seq("G", "secure_gate", "H", wait(359), wait(360)), "F5", 360),
}


def require(state, reason):
    if not state:
        raise AssertionError(reason)


def choose_when(now, until):
    """Select deadlines with real buttons, then adjust the remaining minutes."""
    targets = {min(now + 10, 360): []}
    targets.update({t: [f"short:at:{t}"] for t in (150, 180, 360) if t > now})
    targets.update({now + d: [f"short:plus:{d}"] for d in (5, 10, 30, 60) if now + d <= 360})
    start = min(targets, key=lambda t: abs(until - t) + len(targets[t]))
    direction = 1 if until > start else -1
    return targets[start] + [f"short:minute:{direction}"] * abs(until - start)


def choices(view, action, params):
    yield "field:actions"
    yield "action:" + action
    if action == "wait":
        yield from choose_when(view["time"], params["until"])
    if action == "accuse":
        for key in ("suspect", "motive", "method", "window", "disposition"):
            yield f"short:{key}:{params[key]}"
        for item in params["evidence"]:
            yield "short:evidence:" + item
        # A draft survives the review page. The final act must still match it.
        yield "short:journal"
        yield "notebook:back"
        yield "short:review"
        yield "short:back"
        yield "short:review"
    yield "short:commit"


def prepare(name, unconfigured=False):
    inputs, ending, minute = CASES[name]
    full = name not in {"A", "C", "D", "letter", "retry"}
    pack = None
    start = ["home:new", "setup:full" if full else "setup:six",
             "setup:api" if unconfigured else "setup:offline"]
    if name == "letter":
        pack = json.loads((ROOT / "runtime/manor/packs/snow-letter.json").read_text("utf-8"))
        start.append("setup:sample")
    if name == "F8":
        start.append("setup:community")
    start.append("setup:begin")
    game = Game.new(full=full, community=name == "F8", pack=pack)
    steps = []
    for command, params in inputs:
        controls = list(choices(game.view(), command, params))
        game.act(command, params)
        view = game.view()
        expect = {
            "command": command, "revision": game.revision, "time": game.minute,
            "room": view["room"], "ending": (view["ending"] or {}).get("id", ""),
            "materials": [item["id"] for item in view["evidence"]],
            "success": view["last"]["success"], "source": view["last"]["source"],
        }
        if unconfigured and expect["source"] == "offline":
            expect["source"] = "fallback"
        steps.append(dict(command=command, controls=controls, expect=expect))
    require((view["ending"]["id"], game.minute) == (ending, minute),
            f"Reference route changed: {name}, {view['ending']}, {game.minute}")
    return dict(name=name, full=full, start=start, steps=steps, ending=ending)


def run(options, work):
    base = options.distribution or ROOT / "game"
    exe = options.godot or base / "EbonyManor.exe"
    cmd = [str(exe.resolve(strict=True))]
    if options.godot:
        cmd += ["--path", str(base)]
    plan = {
        "unconfigured": options.unconfigured,
        "routes": [prepare(name, options.unconfigured) for name in options.routes],
    }
    (work / "route.json").write_text(json.dumps(plan, ensure_ascii=False), encoding="utf-8")
    env = {k: v for k, v in os.environ.items()
           if not k.startswith("EBONY_") and k not in ("PYTHONPATH", "PYTHONHOME")}
    for folder in ("Local", "User", "save"):
        (work / folder).mkdir()
    env.update(APPDATA=str(work / "User"), LOCALAPPDATA=str(work / "Local"),
               EBONY_FLOW_WORK=work.as_posix(), EBONY_PYTHON=sys.executable,
               PYTHONDONTWRITEBYTECODE="1", EBONY_TEST_PROFILE="0")
    log = work / "game.log"
    startup = None
    if options.frames:
        if os.name != "nt":
            raise RuntimeError("Offscreen capture is supported by the Windows runner")
        startup = subprocess.STARTUPINFO()
        startup.dwFlags |= subprocess.STARTF_USESHOWWINDOW
        startup.wShowWindow = subprocess.SW_HIDE
        env.update(EBONY_VIEWPORT="1600x900", EBONY_TEST_PROFILE="1")
        cmd += ["--windowed", "--resolution", "1600x900", "--position", "-4200,-3000",
                "--single-window", "--disable-render-loop"]
    else:
        cmd += ["--headless"]
    runner = Path(__file__).resolve().with_name("capture.gd" if options.frames else "run.gd")
    cmd += ["--audio-driver", "Dummy", "--fixed-fps", "30", "--log-file", str(log),
            "--script", str(runner), "--", "--detective",
            "--detective-data=" + (work / "save").as_posix()]
    with (work / "console.log").open("wb") as console:
        game = subprocess.run(cmd, cwd=base, timeout=options.timeout, env=env, stdin=subprocess.DEVNULL,
                              stdout=console, stderr=subprocess.STDOUT,
                              startupinfo=startup, creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0))
    text = log.read_text("utf-8-sig", errors="replace") if log.is_file() else ""
    failures = re.findall(r"^(?:SCRIPT ERROR|ERROR:|WARNING:|FAIL ).*", text, re.M)
    receipt = work / "received.json"
    require(receipt.is_file(), f"Missing game receipt. {text[-500:]}")
    observed = json.loads(receipt.read_text("utf-8-sig"))
    require(observed["ok"], observed)
    require(game.returncode == 0 and text and not failures, (game.returncode, failures[:6]))
    result = {"clicks": observed["pressed"], "scrolls": observed["scrolled"], "campaigns": {}}
    if options.unconfigured:
        result["unconfigured"] = True
        result["fallbacks"] = sum(step["expect"]["source"] == "fallback"
                                  for row in plan["routes"] for step in row["steps"])
    if options.frames:
        result["stills"] = sorted(p.name for p in work.glob("*.png"))
        require("06-ending.png" in result["stills"], "Missing final still")
    for name in options.routes:
        run_id = observed["seen"][name]
        raw, view = read_frame(work / "save/manor.sqlite3", run_id)
        verified = replay(raw, view)
        inputs, outcome, minute = CASES[name]
        require([(row["action"], row["params"]) for row in raw["inputs"]] == list(inputs),
                f"UI submitted unexpected actions: {name}")
        require((verified.minute, view["ending"]["id"]) == (minute, outcome), name)
        result["campaigns"][name] = dict(actions=verified.revision, ending=outcome, minute=minute)
    if set(options.routes) == set(CASES):
        from manor.case import ACTIONS
        from manor.kernel import ROOMS
        actions = {step["command"] for path in plan["routes"] for step in path["steps"]}
        places = {step["expect"]["room"] for path in plan["routes"] for step in path["steps"]}
        require(not set(ACTIONS) - actions, f"Missing interactions: {set(ACTIONS)-actions}")
        require(not set(ROOMS) - places, f"Missing places: {set(ROOMS)-places}")
        result.update(visited=len(places), offered_actions=len(ACTIONS))
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    build = parser.add_mutually_exclusive_group(required=True)
    build.add_argument("--godot", type=Path)
    build.add_argument("--distribution", type=Path)
    parser.add_argument("--routes", nargs="+", choices=CASES.keys(), default=list(CASES))
    parser.add_argument("--unconfigured", action="store_true", help="API mode without a configured service")
    parser.add_argument("--frames", action="store_true", help="Optional offscreen Windows stills")
    parser.add_argument("--timeout", type=int, default=600)
    parser.add_argument("--output", type=Path, default=Path(tempfile.gettempdir()))
    args = parser.parse_args()
    args.output.mkdir(exist_ok=True, parents=True)
    folder = Path(tempfile.mkdtemp(prefix="native-short-", dir=args.output.resolve()))
    print("Artifacts:", folder, flush=True)
    summary = json.dumps(run(args, folder), ensure_ascii=False, indent=2)
    (folder / "report.json").write_text(summary, encoding="utf-8")
    print(summary)
