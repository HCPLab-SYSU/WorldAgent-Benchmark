"""Export public artifact prompts only for the native inspection smoke check."""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "runtime"))

from manor.novel.artifacts import ARTIFACTS
from manor.novel.library import lines, public_task


def main() -> None:
    cli = argparse.ArgumentParser()
    cli.add_argument("output", type=Path, help="Temporary, outside the source tree")
    path = cli.parse_args().output.resolve()
    if path.is_relative_to(ROOT):
        cli.error("Store the transient projections outside the source tree.")
    rows = []
    for chapter, item in sorted(ARTIFACTS.items()):
        task = public_task(item["task"], f"c{chapter}:object", [],
                           lines(item["before"], item["target"]), 0)
        if set(task) & {"answer", "why", "solution"}:
            raise ValueError("Private result leaked to an inspection view")
        rows.append(dict(chapter=chapter, revision=chapter, run_id="native-inspection",
                         chronicle={"task": task, "notice": ""}))
    if len({row["chronicle"]["task"]["model"] for row in rows}) != 8:
        raise ValueError("Expected eight distinct artifacts")
    path.parent.mkdir(exist_ok=True, parents=True)
    path.write_text(json.dumps(rows, ensure_ascii=False), encoding="utf-8")


if __name__ == "__main__":
    main()

