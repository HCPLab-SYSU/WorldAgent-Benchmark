"""Acquire and validate the exact published inputs for a local Blender fitting.

No client, engine or in-game data are involved. Existing files are verified and
never overwritten. Only the names, sizes, URLs and SHA256s in sources.json are
permitted. An internet connection is only used with the explicit --fetch option.
"""

from __future__ import annotations

from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
import argparse
import json
from pathlib import Path
import subprocess
import sys

from materials import CACHE

INDEX = json.loads(Path(__file__).with_name("sources.json").read_text(encoding="utf-8"))
ROLES = ("writer", "merchant", "host", "old_lady", "maid", "cook", "nurse", "doctor", "hunter", "gardener")


def retrieve(url: str) -> bytes:
    cmd = [
        "curl.exe" if sys.platform == "win32" else "curl",
        "--fail",
        "--silent",
        "--show-error",
        "--location",
        "--proto",
        "=https",
        "--connect-timeout",
        "12",
        "--max-time",
        "150",
        "--retry",
        "2",
    ]
    if sys.platform == "win32":
        cmd.append("--ssl-revoke-best-effort")
    return subprocess.check_output([*cmd, url])


def source_bytes(key: str, record: dict) -> bytes:
    src = record["src"]
    if record["license"] == "CC0-1.0":
        stem = Path(key).stem
        origin = "https://mint.gg/free-3d-models"
        if src != f"{origin}/{stem}":
            raise ValueError(f"{key}: expected a Mint asset page")
        listing = retrieve(src).decode()
        file = f"{origin}/download/{stem}.glb"
        if not all(term in listing for term in ("CC0", "creativecommons.org/publicdomain/zero/1.0/", file)):
            raise ValueError(f"{key}: could not confirm a public CC0 model at {src}")
        data = retrieve(file)
        if data[:4] != b"glTF":
            data = retrieve(file + "?direct=1")
        return data
    origin = "https://raw.githubusercontent.com/microsoft/Microsoft-Rocketbox/" + INDEX["rocketbox"]
    if record["license"] != "MIT" or not src.startswith(origin + "/Assets/Avatars/"):
        raise ValueError(f"{key}: unknown source")
    return retrieve(src)


def check(key: str, fetch=False) -> int:
    record = INDEX["source"][key]
    target = (CACHE / key).resolve()
    if not target.is_relative_to(CACHE) or target == CACHE:
        raise ValueError(f"{key}: invalid source path")
    downloaded = not target.is_file()
    if downloaded and not fetch:
        raise FileNotFoundError(
            f"Missing input {key}. Verify the source listing or run sources.py --fetch."
        )
    raw = source_bytes(key, record) if downloaded else target.read_bytes()
    if len(raw) != record["bytes"] or sha256(raw).hexdigest() != record["sha256"]:
        raise ValueError(f"{key}: source has changed. Review upstream license and bytes before rebuilding.")
    if downloaded:
        target.parent.mkdir(parents=True, exist_ok=True)
        with target.open("xb") as handle:
            handle.write(raw)
    return len(raw)


def verify(roles=ROLES, fetch=False) -> None:
    names = sorted({key for role in roles for key in INDEX["roles"][role]})
    with ThreadPoolExecutor(max_workers=3) as pool:
        total = sum(pool.map(lambda key: check(key, fetch), names))
    print(f"Verified {len(names)} source assets ({total} bytes) for {len(roles)} roles.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--fetch", action="store_true", help="Download missing files from verified public sources"
    )
    parser.add_argument(
        "--all",
        action="store_true",
        help="Also include the original three study characters and the superseded host coat",
    )
    parser.add_argument("roles", nargs="*")
    args = parser.parse_args()
    names = list(INDEX["roles"]) if args.all else args.roles or ROLES
    if any(role not in INDEX["roles"] for role in names):
        parser.error("Unknown role. Available names: " + ", ".join(INDEX["roles"]))
    verify(names, args.fetch)
