"""Run the unchanged first-stage checks in isolated, silent Godot processes.

From the repository root, run:
    python checks/detective/legacy/check.py --engine PATH --out TEMP_DIR --full
Pass --engine PATH_TO_RELEASE_EXE and --pack ITS_PCK to include its companion.
Use --prior-pack with --only cross
to create real baseline saves first. No player profile is read.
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
import time

ROOT = Path(__file__).resolve().parents[3]
CHECKS = ROOT / "checks"
# Each tuple describes an existing check and its explicit success receipt.
# Phases in a group deliberately reuse that group's otherwise private profile.
SINGLE = {
    "settings": ("settings/check", r"EBONY_SETTINGS checks=\d+ failures=0"),
    "camera": ("camera/controls", r"EBONY_WATCH_INPUT checks=\d+ failures=0"),
    "overlay": ("cinema/overlay_input/check", r"EBONY_OVERLAY_INPUT PASS errors=0"),
    "links": ("cinema/links/check", r"EBONY_LINKS PASS"),
    "acting": ("cinema/reconstruction/check", r"EBONY_RECONSTRUCTION samples=\d+ failures=0"),
    "film": ("film", r'EBONY_FILM .*"failures": \[\]'),
    "roam": ("roam", r"EBONY_ROAM frames=\d+ failures=0"),
    "crossings": ("explore/crossings", r"Promenade .* 0 failures"),
    "salon": ("salon/check", r"EBONY_SALON checks=\d+ failures=0"),
    "walk": ("walk/test_walk", r"Failed checks 0"),
}
SEQUENCES = {
    "reading": ("reading/check", ["save", "load", "verify"], r"Reading OK "),
    "observation": ("observation_save/check",
                    ["prepare", "interrupted", "committed", "reload", "recover", "verify"],
                    r"Observation save OK "),
    "session": ("locale/session/check", ["cold", "resume", "invalid"], r"EBONY_SESSION PASS "),
}
STARTS = {
    "menu": [],
    "fresh": ["--new-profile"],
    "restart": ["--story"],
    "resume": ["--continue-story"],
    "replay": ["--continue-story", "--new-profile"],
}
GROUPS = [*STARTS, *SEQUENCES, "journey", *SINGLE, "feature", "cross"]
BAD = re.compile(r"^(?:SCRIPT ERROR|ERROR:|FAIL |WARNING:)", re.MULTILINE)


def run_group(args, group: str, base: Path) -> None:
    prefix = {"reading": "EbonyReading", "observation": "EbonyObservation",
              "session": "EbonySession", "feature": "EbonyFeature"}.get(group, group)
    work = Path(tempfile.mkdtemp(dir=base, prefix=prefix + "-"))
    user, local = work / "User", work / "Local"
    if group in ("reading", "observation"):
        user = local = work
    for folder in {user, local}:
        folder.mkdir(exist_ok=True)
    env = {k: v for k, v in os.environ.items()
           if not k.startswith("EBONY_") and k not in ("PYTHONPATH", "PYTHONHOME")}
    env.update(APPDATA=str(user), LOCALAPPDATA=str(local), EBONY_WORK=str(work),
               EBONY_PYTHON=sys.executable, PYTHONDONTWRITEBYTECODE="1")
    game = ["--main-pack", str(args.pack)] if args.pack else ["--path", str(ROOT / "game")]

    def verify(name, script, pattern, flags=(), baseline=False):
        log = work / (name + ".log")
        target = ["--main-pack", str(args.prior_pack)] if baseline and args.prior_pack else game
        command = [
            str(args.engine), "--headless", "--audio-driver", "Dummy", "--no-header",
            "--log-file", str(log), *target, "--script", str(CHECKS / (script + ".gd")),
        ]
        if group == "cross":
            command.extend(["--quit-after", "15000"])
        if group in ("journey", "film"):
            command.extend(["--fixed-fps", "60" if group == "film" else "30"])
        if flags:
            command.extend(["--", *flags])
        start = time.monotonic()
        result = subprocess.run(
            command, cwd=ROOT, env=env, capture_output=True, stdin=subprocess.DEVNULL,
            timeout=3600 if group == "feature" and args.full else 480,
            creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
        )
        streams = (result.stdout + result.stderr).decode("utf-8", "replace")
        content = log.read_text("utf-8-sig", errors="replace") if log.is_file() else streams
        receipt = re.search(r"^" + pattern + r".*$", content, re.MULTILINE)
        if result.returncode or not receipt or BAD.search(content) or BAD.search(streams):
            (work / (name + ".out")).write_text(streams, encoding="utf-8")
            raise RuntimeError(f"{name} failed, exit {result.returncode}: {log}")
        text = receipt.group()
        if group == "feature" and args.full:
            data = json.loads(text[text.index("{"):])
            if data["played_frames"] != 59181 or data["space_frames"] != 5181 or data["failures"]:
                raise RuntimeError(f"Incomplete screening: {log}")
        print(f"PASS {name} ({time.monotonic()-start:.1f}s) {text}", flush=True)

    if group == "cross":
        for phase in ("seed", "play", "reopen", "verify"):
            verify(group + "-" + phase, "detective/legacy/cross_mode", "EBONY_CROSS PASS " + phase,
                   [phase, "--detective-data=" + (work / "investigations").as_posix()],
                   baseline=phase in ("seed", "verify"))
    elif group in STARTS:
        verify(group, "cinema/startup/check", r"EBONY_STARTUP PASS", STARTS[group])
    elif group in SEQUENCES:
        script, phases, marker = SEQUENCES[group]
        for phase in phases:
            verify(group + "-" + phase, script, marker + phase, [phase])
    elif group == "feature":
        verify(group, "cinema/feature", r"EBONY_FEATURE PASS", ["--full"] if args.full else [])
    elif group == "journey":
        verify(group, group, r'EBONY_JOURNEY .*"failures": \[\]')
        verify(group + "-reopen", group, r'EBONY_REOPEN .*"failures": \[\]', ["--reopen"])
    else:
        verify(group, *SINGLE[group], ["--fine"] if group == "walk" else [])


def main():
    parser = argparse.ArgumentParser(description="Native first-stage regressions. Headless and silent.")
    parser.add_argument("--engine", type=Path, required=True, help="Godot 4.5.1 executable")
    parser.add_argument("--out", type=Path, required=True, help="External temporary directory")
    parser.add_argument("--pack", type=Path)
    parser.add_argument("--prior-pack", type=Path, help="Optional first-stage PCK for cross-mode saves")
    parser.add_argument("--full", action="store_true", help="Also step through all 59,181 story frames")
    parser.add_argument("--only", nargs="+", choices=GROUPS)
    args = parser.parse_args()
    args.engine = args.engine.resolve(strict=True)
    if args.pack:
        args.pack = args.pack.resolve(strict=True)
    if args.prior_pack:
        args.prior_pack = args.prior_pack.resolve(strict=True)
    args.out = args.out.resolve()
    if args.out.is_relative_to(ROOT):
        parser.error("--out must be outside the source tree")
    args.out.mkdir(parents=True, exist_ok=True)
    base = Path(tempfile.mkdtemp(dir=args.out, prefix="legacy-"))
    print("Isolated logs:", base, flush=True)
    failed = []
    for group in args.only or GROUPS:
        try:
            run_group(args, group, base)
        except (RuntimeError, subprocess.TimeoutExpired) as exc:
            print("FAIL", exc, flush=True)
            failed.append(group)
    if failed:
        raise SystemExit("Failed groups: " + ", ".join(failed))


if __name__ == "__main__":
    main()
