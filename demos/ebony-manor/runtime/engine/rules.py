from __future__ import annotations

from dataclasses import dataclass, field
from typing import Any, Callable

from .model import Condition, Write

_REGISTRY: dict[str, "Rule"] = {}


@dataclass
class Rule:
    id: str
    action: str
    description: str = ""
    inputs: dict[str, dict[str, Any]] = field(default_factory=dict)
    requires: list[Condition] = field(default_factory=list)
    effects: list[Write] = field(default_factory=list)
    duration: int = 0
    fn: Callable[..., None] | None = None
    priority: int = 0
    name: str = ""
    stage: str = "instant"
    duration_source: str = ""
    observables: list[str] = field(default_factory=list)
    operation_record: bool = False
    movement_mode: str | None = None

    def to_dict(self) -> dict[str, Any]:
        return {
            "id": self.id,
            "action": self.action,
            "description": self.description,
            "inputs": self.inputs,
            "requires": [c.to_dict() for c in self.requires],
            "effects": [w.to_dict() for w in self.effects],
            "duration": self.duration,
            "priority": self.priority,
            "stage": self.stage,
            "duration_source": self.duration_source,
            "observables": self.observables,
            "operation_record": self.operation_record,
            "movement_mode": self.movement_mode,
        }


def rule(
    action: str,
    duration: int = 0,
    requires: list[Condition] | None = None,
    effects: list[Write] | None = None,
    inputs: dict[str, dict[str, Any]] | None = None,
    priority: int = 0,
):
    def decorate(fn: Callable[..., None]) -> Callable[..., None]:
        r = Rule(
            id=fn.__name__,
            action=action,
            description=fn.__doc__ or "",
            inputs=dict(inputs or {}),
            requires=list(requires or []),
            effects=list(effects or []),
            duration=duration,
            fn=fn,
            priority=priority,
        )
        _REGISTRY[r.id] = r
        return fn

    return decorate


def registered() -> dict[str, Rule]:
    return dict(_REGISTRY)


def clear_registry() -> None:
    _REGISTRY.clear()
