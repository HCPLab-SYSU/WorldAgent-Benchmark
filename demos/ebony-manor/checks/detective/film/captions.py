"""Exercise all chapter captions via native Godot in a temporary local profile.

From the root, with GODOT pointing at the Godot 4.5.1 console binary:
    python -X utf8 checks/detective/film/captions.py
    python -X utf8 checks/detective/film/captions.py --stills ./scratch/inquiry-stills

No model, browser, original save or fixed answer material is passed to Godot.
The default checks layout and playback with no renderer. Request --stills
for representative off-screen Forward+ shots of the same public dialogue.
"""

from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[3]
RUNTIME = ROOT / "runtime"
sys.path.insert(0, str(RUNTIME))
from manor.game import Game
from manor.checks.long_qa import final_input, next_command, task_input


# Chapter and actual event in the played route -> relative scene offset and seconds.
SELECTION = {
    (1, "open"): [(0, .93), (2, 1.25), (5, 1.23)],
    (1, "visit:clock"): [(1, 1.15), (2, 1.12)],
    (1, "visit:desk"): [(0, 1.15), (1, 1.15), (2, 1.32), (5, 1.25)],
    (1, "visit:saucer"): [(1, 1.05)],
    (2, "visit:bill"): [(0, 1.41)],
    (3, "visit:pump/solve"): [(3, 1.25)],
    (3, "visit:gard/solve"): [(4, 1.12)],
    (4, "visit:score"): [(8, .92)],
    (4, "visit:pause"): [(6, 1.06)],
    (4, "visit:quill/solve"): [(1, 1.18)],
    (5, "visit:vow"): [(1, 1.21)],
    (5, "strategy/solve"): [(1, 1.21), (2, 1.3)],
    (6, "visit:drop/solve"): [(3, 1.35)],
    (6, "visit:sale/solve"): [(2, 1.3)],
    (7, "visit:pairs"): [(1, 1.22)],
    (7, "visit:loan"): [(3, 1.21)],
    (7, "visit:script"): [(1, 1.16)],
    (7, "visit:reply/solve"): [(1, 1.15)],
    (8, "visit:cloth"): [(0, 1.05)],
    (8, "visit:plate"): [(1, 1.18)],
    (8, "visit:music"): [(11, 1.37)],
    (8, "summation"): [(2, 1.11), (-1, 1.78)],
}


def samples(pages):
    items = []
    for position, view in enumerate(pages):
        history = view["history"]
        cmd = history[-1]["action"]
        if cmd == "solve":
            cmd = history[-2]["action"] + "/solve"
        for offset, age in SELECTION.get((view["chapter"], cmd), ()):
            if offset < 0:
                offset += len(view["chronicle"]["beats"])
            name = f"{position:03d}-{offset:02d}"
            items.append(dict(frame=view, index=offset, age=age, slug=name))
    if len(items) != sum(map(len, SELECTION.values())):
        raise AssertionError("Missing public scenes")
    return items


def collect():
    path = RUNTIME / "manor" / "packs" / "borrowed-light.json"
    case = Game.new(campaign=True, pack=json.loads(path.read_text("utf-8-sig")))
    pages = []
    for _ in range(500):
        frame = case.view()
        chapter = frame["chronicle"]
        if chapter["beats"]:
            fields = ("time", "chapter", "revision", "actors", "room")
            page = {k: frame[k] for k in fields}
            page["last"] = {"title": frame["last"]["title"]}
            page["chronicle"] = {k: chapter[k] for k in ("title", "teaser", "phase", "beats")}
            page.update({k: frame[k] for k in (
                "actions", "lights", "campaign", "busy", "lamp", "merchant_dead",
                "ledger_rescued", "storm_clear", "fuel", "fuel_fetched", "refueled", "ending",
            )})
            page["history"] = [{"action": row["action"]} for row in frame["history"][-3:]]
            page["run_id"] = "screen-sample"
            pages.append(page)
        if frame.get("ending"):
            if case.chapter != 8 or frame["ending"]["id"] != "X1":
                raise AssertionError("Expected the supplemental closing scene")
            return pages
        cmd = next_command(frame, optional=True)
        args = {}
        if cmd == "solve":
            task_id = chapter["task"]["id"]
            if task_id.endswith(":@strategy"):
                answer = 2
            elif ":x_" in task_id:
                answer = list(case.task["answer"])
            else:
                answer = task_input(frame)
            args["answer"] = answer
        elif cmd == "summation":
            args = final_input(frame)
        case.act(cmd, args)
    raise AssertionError("No terminal scene reached")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--stills", type=Path, help="Create a new folder of off-screen captures")
    target = parser.parse_args().stills
    engine = Path(os.environ["GODOT"]).resolve(strict=True)
    script = Path(__file__).with_name("stills.gd" if target else "reel.gd").resolve(strict=True)
    pages = collect()
    with tempfile.TemporaryDirectory(prefix="manor-captions-") as folder:
        work = Path(folder)
        source = work / "captions.json"
        source.write_text(json.dumps(samples(pages) if target else pages, ensure_ascii=False), encoding="utf-8")
        env = dict(os.environ, APPDATA=folder, LOCALAPPDATA=folder, EBONY_CAPTION_CORPUS=str(source))
        args = [
            str(engine), "--headless", "--audio-driver", "Dummy", "--path", str(ROOT / "game"),
            "--quit-after", "900", "--log-file", str(work / "reel.log"), "--script", str(script),
        ]
        marker = "CAPTIONS passed"
        if target:
            marker = "STILLS passed"
            target = target.resolve()
            target.mkdir(parents=True, exist_ok=False)
            env.update(EBONY_WORK=str(target), EBONY_VIEWPORT="1600x900")
            args.remove("--headless")
            args.extend(["--fixed-fps", "30", "--windowed", "--single-window", "--position",
                         "-4200,-3000", "--resolution", "1280x720", "--disable-render-loop",
                         "--", "--observe"])
        startup = None
        if os.name == "nt":
            startup = subprocess.STARTUPINFO()
            startup.dwFlags |= subprocess.STARTF_USESHOWWINDOW
            startup.wShowWindow = subprocess.SW_HIDE
        proc = subprocess.run(args, cwd=ROOT, env=env, capture_output=True, encoding="utf-8",
                              errors="replace", timeout=300, startupinfo=startup)
        log = (work / "reel.log").read_text("utf-8", errors="replace")
        print(log)
        if proc.returncode or "ERROR:" in log or marker not in log:
            raise SystemExit(proc.stderr or "Caption verification failed")


if __name__ == "__main__":
    main()
