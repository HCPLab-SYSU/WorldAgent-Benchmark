from dataclasses import dataclass, field
from typing import Any

NECESSITY = "necessity"
SUFFICIENCY = "sufficiency"
NEW_STATE = "new_state"
CONFLICT = "conflict"

KINDS = (NECESSITY, SUFFICIENCY, NEW_STATE, CONFLICT)


@dataclass
class Unresolved(Exception):
    kind: str
    message: str = ""
    context: dict[str, Any] = field(default_factory=dict)

    def __post_init__(self) -> None:
        if self.kind not in KINDS:
            raise ValueError(f"unknown unresolved kind: {self.kind}")
        Exception.__init__(self, self.kind, self.message)

    def __str__(self) -> str:
        return f"Unresolved({self.kind}): {self.message}"

    def to_dict(self) -> dict[str, Any]:
        return {"kind": self.kind, "message": self.message, "context": self.context}
