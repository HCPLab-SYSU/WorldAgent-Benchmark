from __future__ import annotations

import json
from pathlib import Path
from typing import Any


class OperationLog:
    def __init__(self, root: str | Path | None = None) -> None:
        self.root = Path(root) if root is not None else None
        self.sequence = 0
        if self.root is not None:
            self.root.mkdir(parents=True, exist_ok=True)

    def record(self, operation_type: str, logic_id: str | None, request: dict[str, Any], result: dict[str, Any]) -> dict[str, Any]:
        self.sequence += 1
        entry = {
            "kind": "log",
            "operation_sequence": self.sequence,
            "operation_type": operation_type,
            "logic_id": logic_id,
            "request": request,
            "result": result,
        }
        if self.root is not None:
            path = self.root / f"{self.sequence:09d}.json"
            path.write_text(json.dumps(entry, ensure_ascii=False, indent=2), encoding="utf-8")
        return entry
