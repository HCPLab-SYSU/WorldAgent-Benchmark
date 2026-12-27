"""Freeze the pipe-only native companion into a fresh Windows x64 directory."""
from __future__ import annotations

import argparse
import importlib.metadata
import json
import os
from pathlib import Path
import platform
import shutil
import sqlite3
import ssl
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
NAME = "ManorKernel"
EXCLUDED = (
    "manor.checks", "manor.replay", "manor.server", "manor.web",
    "tkinter", "_tkinter", "webbrowser", "http.server",
    "unittest", "pytest", "numpy", "matplotlib", "PIL",
    "IPython", "setuptools", "pkg_resources",
)
SHIPPED = {
    "engine.engine", "engine.navigation", "manor.game", "manor.commands",
    "manor.er_gateway", "manor.event_rules", "manor.storage", "manor.timing",
    "manor.novel.campaign", "manor.novel.artifacts", "manor.novel.supplement",
    "manor.novel.verdict", *[f"manor.novel.ch{i:02d}" for i in range(1, 9)],
}


def require(test, message):
    if not test:
        raise RuntimeError(message)


def freeze(work: Path) -> Path:
    # A console build gives the process binary stdin/out even when the owning
    # Windows GUI creates it with CREATE_NO_WINDOW. A windowed build loses them.
    command = [
        sys.executable, "-X", "utf8", "-m", "PyInstaller", "--onedir",
        "--console", "--hide-console", "hide-early", "--noconfirm", "--noupx",
        "--name", NAME, "--icon", str(ROOT.parent / "game/art/seal.png"),
        "--version-file", str(ROOT / "version.txt"),
        "--log-level", "WARN", "--workpath", str(work / "obj"),
        "--specpath", str(work), "--distpath", str(work / "release"),
        "--paths", str(ROOT),
    ]
    for module in EXCLUDED:
        command.extend(("--exclude-module", module))
    subprocess.run(
        [*command, str(ROOT / "companion.py")], cwd=ROOT, check=True,
        env={**os.environ, "PYINSTALLER_CONFIG_DIR": str(work / "cache")},
    )
    stage = work / "release" / NAME
    from PyInstaller.archive.readers import CArchiveReader
    exe = CArchiveReader(str(stage / f"{NAME}.exe"))
    modules = set(exe.open_embedded_archive("PYZ.pyz").toc)
    require(not SHIPPED - modules, f"Missing runtime modules: {sorted(SHIPPED - modules)}")
    unwanted = {m for m in modules if m.startswith(EXCLUDED)}
    require(not unwanted, f"Unexpected runtime modules: {sorted(unwanted)}")
    return stage


def extras(stage: Path) -> None:
    notices = stage / "licenses"
    notices.mkdir()
    package = importlib.metadata.distribution("pyinstaller")
    copying = next(f for f in package.files if f.as_posix().endswith("licenses/COPYING.txt"))
    shutil.copyfile(package.locate_file(copying), notices / "PyInstaller.txt")
    shutil.copyfile(Path(sys.base_prefix) / "LICENSE.txt", notices / "Python-and-components.txt")
    (notices / "NOTICE.txt").write_text(
        f"Ebony Manor | Native game companion | Windows x64\n"
        f"CPython {platform.python_version()} | PyInstaller {package.version}\n"
        f"{ssl.OPENSSL_VERSION} | SQLite {sqlite3.sqlite_version}\n"
        "CPython and bundled components including OpenSSL, libffi and compression libraries: "
        "see Python-and-components.txt. https://www.python.org/psf/license/\n"
        "PyInstaller bootloader: see PyInstaller.txt. https://pyinstaller.org/\n"
        "SQLite is in the public domain. https://sqlite.org/copyright.html\n",
        encoding="utf-8-sig",
    )
    packs = ROOT / "manor/packs"
    dest = stage / "packs"
    dest.mkdir()
    for name in ("snow-letter.json", "borrowed-light.json", "长卷创作.md"):
        path = packs / name
        require(not path.is_symlink() and path.resolve().parent == packs, f"Unexpected pack: {name}")
        shutil.copyfile(path, dest / name)


def smoke(stage: Path, scratch: Path) -> None:
    exe = stage / f"{NAME}.exe"
    profile = scratch / "临时 案卷"

    def run(*requests):
        payload = b"".join(
            (json.dumps({"id": i, "cmd": cmd, "body": body}, ensure_ascii=False) + "\n").encode("utf-8")
            for i, (cmd, body) in enumerate(requests, 1)
        )
        check = subprocess.run(
            [str(exe), "--data-dir", str(profile)], input=payload, capture_output=True,
            creationflags=subprocess.CREATE_NO_WINDOW, cwd=scratch, timeout=40, check=True,
        )
        replies = [json.loads(line) for line in check.stdout.splitlines()]
        require(not check.stderr and len(replies) == len(requests), "Unexpected process output")
        require(all(r["id"] == i and r["ok"] for i, r in enumerate(replies, 1)), "Protocol failed")
        return [r["data"] for r in replies]

    pack = json.loads((stage / "packs/borrowed-light.json").read_text("utf-8-sig"))
    blank, opening = run(("state", {}), ("new", {"campaign": True, "pack": pack, "mode": "offline"}))
    require(blank["run_id"] is None and not blank["api_ready"], "Unexpected initial session")
    require(opening["chapter"] == 1 and opening["pack"]["id"] == pack["id"], "Campaign missing")
    act = {"run_id": opening["run_id"], "request_id": "clock", "action": "visit:clock", "revision": 0}
    started, duplicate = run(("act", act), ("act", act))
    require(duplicate == started and started["revision"] == 1, "Duplicate transaction")
    task = started["chronicle"]["task"]
    require(task["kind"] == "dial" and "answer" not in task, "Invalid player puzzle")
    reloaded, quick, _ = run(("state", {}), ("new", {"campaign": False, "full": True}), ("quit", {}))
    require(reloaded == started and quick["full"], "Resume or quick game failed")
    print("PASS: frozen kernel, UTF-8 pipe, community import, clock, replay-safe retries, restart, quick game.")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--destination", required=True, type=Path, help="New or empty runtime directory")
    args = parser.parse_args()
    require(sys.platform == "win32" and platform.machine() == "AMD64" and sys.maxsize > 2**32,
            "Use Windows x64 CPython to build the companion.")
    dest = args.destination.resolve()
    require(not dest.exists() or (dest.is_dir() and not any(dest.iterdir())),
            "Choose a fresh runtime directory. Existing files are never replaced.")
    dest.parent.mkdir(exist_ok=True, parents=True)
    with tempfile.TemporaryDirectory(prefix="kernel-", dir=dest.parent) as tmp:
        work = Path(tmp).resolve()
        stage = freeze(work)
        extras(stage)
        smoke(stage, work)
        if dest.exists():
            dest.rmdir()  # Empty only. Never remove a populated destination.
        stage.rename(dest)
    print(dest / f"{NAME}.exe")


if __name__ == "__main__":
    main()
