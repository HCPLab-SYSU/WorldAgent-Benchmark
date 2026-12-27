"""Isolated offline native playthrough, using Godot's real viewport buttons.

Examples (from the repository root):
  python -X utf8 checks/detective/flow/run.py --godot <engine> --through 1
  python -X utf8 checks/detective/flow/run.py --distribution <extract> --optional
"""

from __future__ import annotations

from argparse import ArgumentParser
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import time

sys.dont_write_bytecode = True
from itinerary import ROOT, audit, compile_route, expect


def write(path, obj):
    path.write_text(json.dumps(obj, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def run(options, folder):
    source = options.distribution is None
    if source:
        exe = options.godot.resolve(strict=True)
        base = ROOT / "game"
        cmd = [str(exe), "--path", str(base)]
    else:
        base = options.distribution.resolve(strict=True)
        for asset in ("EbonyManor.exe", "EbonyManor.pck", "runtime/ManorKernel.exe"):
            expect((base / asset).is_file(), f"Missing {base / asset}")
        cmd = [str(base / "EbonyManor.exe")]
    route, inputs = compile_route(
        options.through, optional=options.optional,
        alternate=options.alternate, story=options.story,
        navigation=options.navigation, ending=options.ending, revise=options.revise,
    )
    route["all_lines"] = options.all_lines
    write(folder / "route.json", route)
    for name in ("User", "Local", "save"):
        (folder / name).mkdir()
    env = {
        k: v for k, v in os.environ.items()
        if not k.startswith("EBONY_") and k not in {"PYTHONPATH", "PYTHONHOME"}
    }
    env.update(
        APPDATA=str(folder / "User"), LOCALAPPDATA=str(folder / "Local"),
        EBONY_FLOW_WORK=folder.as_posix(), EBONY_TEST_PROFILE="0",
        EBONY_PYTHON=sys.executable, PYTHONDONTWRITEBYTECODE="1",
    )
    cmd.extend([
        "--headless", "--audio-driver", "Dummy", "--fixed-fps", "30",
        "--script", str(Path(__file__).with_suffix(".gd").resolve()),
        "--", "--detective", "--detective-data=" + (folder / "save").as_posix(),
    ])
    start = time.monotonic()
    result = invoke(options, folder, base, cmd, env)
    if options.restart:
        reopened = invoke(options, folder, base, cmd, {**env, "EBONY_FLOW_RESUME": result["run_id"]})
        expect(reopened["page"] == result["page"], "Restart restored a different page")
    seconds = round(time.monotonic() - start, 2)
    expect(result["revision"] == len(inputs), "Incomplete route")
    expect(result["pressed"] >= sum(len(row["buttons"]) for row in route["steps"]),
           "Fewer viewport presses than scripted actions")
    if options.all_lines:
        count = route["initial"]["beats"] + sum(r["expect"]["beats"] for r in route["steps"])
        expect(result["seen"].get("subtitles") == count, "Some subtitles were not shown")
    actual = audit(folder / "save", result["run_id"], route, inputs)
    return {
        "build": "source" if source else "packaged", "restart": options.restart,
        "mode": result["mode"], "viewport": result["viewport"], "wall_seconds": seconds,
        "observed": result["seen"], "pressed": result["pressed"],
        "auto_scrolled": result["scrolled"], **route["summary"], **actual,
    }


def invoke(options, folder, base, cmd, env):
    resume = "EBONY_FLOW_RESUME" in env
    log = folder / ("resume.log" if resume else "game.log")
    with (folder / ("resume-console.log" if resume else "console.log")).open("wb") as console:
        player = subprocess.run(
            [cmd[0], "--log-file", str(log), *cmd[1:]], cwd=base, env=env, timeout=options.timeout,
            stdin=subprocess.DEVNULL, stdout=console, stderr=subprocess.STDOUT,
            creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
        )
    text = log.read_text("utf-8-sig", errors="replace") if log.exists() else ""
    errors = re.findall(r"^(?:SCRIPT ERROR|ERROR:|WARNING:|FAIL ).*", text, re.M)
    receipt = folder / ("reopened.json" if resume else "received.json")
    if not receipt.is_file():
        raise RuntimeError(f"Missing game receipt (exit {player.returncode}). {text[-1200:]}")
    result = json.loads(receipt.read_text("utf-8"))
    expect(result["ok"], f"{result['error']} in {result['page']} at {result['revision']}. "
                         f"Buttons: {result['available']}")
    expect(player.returncode == 0 and text and not errors, (player.returncode, errors[:6]))
    return result


def main():
    parser = ArgumentParser(description=__doc__)
    build = parser.add_mutually_exclusive_group(required=True)
    build.add_argument("--godot", type=Path, help="Godot 4.5.1 executable for the source version")
    build.add_argument("--distribution", type=Path, help="Extracted Windows distribution directory")
    parser.add_argument("--through", type=int, choices=range(1, 9), default=8)
    parser.add_argument("--optional", action="store_true", help="Investigate all optional leads")
    parser.add_argument("--alternate", action="store_true", help="Use the alternate evidence choices")
    parser.add_argument("--story", action="store_true", help="Include the built-in community sample")
    parser.add_argument("--all-lines", action="store_true", help="Read every subtitle through Next")
    parser.add_argument("--restart", action="store_true", help="Exit and reopen the same saved game")
    parser.add_argument("--navigation", action="store_true", help="Use map, clue list and scene marker")
    parser.add_argument("--ending", choices=[f"F{n}" for n in range(1, 10)],
                        help="Follow a published base-campaign acceptance route")
    parser.add_argument("--revise", action="store_true",
                        help="Offer insufficient evidence once, then correct that citation")
    parser.add_argument("--timeout", type=int, default=1800)
    parser.add_argument("--output", type=Path, default=Path(tempfile.gettempdir()))
    options = parser.parse_args()
    if options.story and options.alternate:
        parser.error("Run the community and alternate routes separately")
    if options.ending and (options.through != 8 or options.alternate or options.story):
        parser.error("An ending route is a separate, complete base campaign")
    if options.revise and (options.through != 8 or options.ending in {"F3", "F4", "F5", "F6"}):
        parser.error("Choose a complete route that permits a successful hearing")
    output = options.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    folder = Path(tempfile.mkdtemp(prefix="native-flow-", dir=output))
    print(f"Artifacts: {folder}", flush=True)
    result = run(options, folder)
    write(folder / "report.json", result)
    print(json.dumps(result, ensure_ascii=False, indent=2), flush=True)


if __name__ == "__main__":
    main()
