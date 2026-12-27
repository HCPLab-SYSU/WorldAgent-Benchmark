"""Recover and verify just the CC0 source textures required for the manor atlas."""
from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import time
from urllib.parse import urlsplit
from urllib.request import Request, urlopen

WORK = Path(__file__).resolve().parent
CACHE = Path(os.getenv("EBONY_TEXTURES", WORK / ".cache")).resolve()
TRUSTED = {"openaccess-cdn.clevelandart.org", "dl.polyhaven.org"}


def verify(data: bytes, checksum: str) -> bool:
    return bool(data) and hashlib.sha256(data).hexdigest() == checksum


def obtain(record: dict, offline: bool) -> None:
    slug = str(record["id"])
    url = urlsplit(record["image"])
    if not slug.replace("_", "").isalnum() or record["license"] != "CC0":
        raise ValueError(f"Unexpected work in catalog: {slug}")
    if url.scheme != "https" or url.hostname not in TRUSTED:
        raise ValueError(f"Unexpected origin: {url.netloc}")

    dst = CACHE / f"{slug}.jpg"
    digest = record["sha256"]
    if dst.is_file() and verify(dst.read_bytes(), digest):
        return
    if offline:
        raise RuntimeError(f"Missing or outdated cached source: {slug}")
    req = Request(url.geturl(), headers={"User-Agent": "EbonyManor local art review"})
    for n in range(4):
        try:
            with urlopen(req, timeout=35) as response:
                data = response.read()
            break
        except OSError:
            if n == 3:
                raise
            time.sleep(2 ** (n + 1))
    if not verify(data, digest):
        raise RuntimeError(f"Review changed source before updating catalog: {slug}")
    temp = dst.with_suffix(".partial")
    temp.write_bytes(data)
    temp.replace(dst)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--offline", action="store_true", help="Only verify cached files")
    args = parser.parse_args()
    CACHE.mkdir(exist_ok=True)
    count = 0
    for name in ("collection.json", "materials.json"):
        for record in json.loads((WORK / name).read_text(encoding="utf-8-sig")):
            obtain(record, args.offline)
            count += 1
    print(f"Verified {count} CC0 sources.")


if __name__ == "__main__":
    main()

