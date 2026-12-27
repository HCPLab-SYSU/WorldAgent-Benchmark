from __future__ import annotations

import heapq
import json
from pathlib import Path
from typing import Any

FORM_MODES = {"road": "walk", "door": "walk", "detail": "walk", "border": "water"}


class Navigation:
    def __init__(
        self,
        edges: dict[str, dict[str, Any]],
        regions: dict[str, dict[str, Any]],
        config: dict[str, Any] | None = None,
        cells: dict[str, dict[str, Any]] | None = None,
    ) -> None:
        self.edges = edges
        self.regions = regions
        self.config = config or {}
        self.cells = cells or dict(self.config.get("cells", {}))
        self.edge_modes: dict[str, str] = dict(self.config.get("edge_modes", {}))
        self.gate_edges: dict[str, dict[str, Any]] = dict(self.config.get("gate_edges", {}))
        self.edge_lengths: dict[str, float] = {k: float(v) for k, v in self.config.get("edge_lengths", {}).items()}
        self.default_edge_length = None if self.config.get("default_edge_length") is None else float(self.config["default_edge_length"])
        self.speeds: dict[str, float] = {k: float(v) for k, v in self.config.get("speeds", {"walk": 1.4, "water": 2.0, "hoist": 0.0}).items()}
        self.form_modes: dict[str, str] = dict(self.config.get("form_modes", FORM_MODES))
        self.type_modes: dict[str, str] = dict(self.config.get("type_modes", {"boat": "water"}))

    @classmethod
    def load(cls, path: str | Path, edges: dict[str, dict[str, Any]], regions: dict[str, dict[str, Any]], cells: dict[str, dict[str, Any]] | None = None) -> "Navigation":
        config_path = Path(path)
        data = json.loads(config_path.read_text(encoding="utf-8"))
        if cells is None:
            graph_path = config_path.with_name("graph.json")
            if graph_path.exists():
                graph = json.loads(graph_path.read_text(encoding="utf-8"))
                cells = {cell["id"]: cell for cell in graph.get("cells", [])}
        return cls(edges, regions, data, cells)

    def mode_of(self, edge_id: str) -> str:
        if edge_id in self.edge_modes:
            return self.edge_modes[edge_id]
        edge = self.edges[edge_id]
        return self.form_modes.get(edge.get("form", ""), "walk")

    def length_of(self, edge_id: str) -> float:
        if edge_id in self.edge_lengths:
            return self.edge_lengths[edge_id]
        edge = self.edges[edge_id]
        form = edge.get("form")
        region = self._region_of(edge.get("a")) or self._region_of(edge.get("b"))
        cell_size = self.regions.get(region, {}).get("cell_size") if region else None
        if cell_size is not None:
            return float(cell_size) * 2 if form == "detail" else float(cell_size)
        if self.default_edge_length is not None:
            return self.default_edge_length
        raise ValueError(f"no length source for edge: {edge_id}")

    def _region_of(self, cell: str | None) -> str | None:
        if cell is None:
            return None
        record = self.cells.get(cell)
        if record and record.get("region"):
            return record["region"]
        for region_id, region in self.regions.items():
            if cell in (region.get("cells") or []):
                return region_id
        return None

    def mode_for_type(self, type_id: str | None) -> str:
        return self.type_modes.get(type_id or "", "walk")

    def speed_of(self, mode: str) -> float:
        return self.speeds.get(mode, 0.0)

    def gate_open(self, world: Any, edge_id: str) -> bool:
        gate = self.gate_edges.get(edge_id)
        if not gate:
            return True
        expected = gate.get("open_when", True)
        return world.get(gate["gate"], gate.get("path", "state.open")) == expected

    def adjacency(self, world: Any, mode: str) -> dict[str, list[tuple[str, str, float]]]:
        graph: dict[str, list[tuple[str, str, float]]] = {}
        for edge_id, edge in self.edges.items():
            if self.mode_of(edge_id) != mode:
                continue
            state = edge.get("state") or {}
            if state.get("enterable") is False:
                continue
            if not self.gate_open(world, edge_id):
                continue
            a, b = edge.get("a"), edge.get("b")
            length = self.length_of(edge_id)
            graph.setdefault(a, []).append((b, edge_id, length))
            graph.setdefault(b, []).append((a, edge_id, length))
        return graph

    def shortest(self, world: Any, mode: str, start: str, goal: str) -> dict[str, Any] | None:
        if mode == "walk" and (world.locations.get(goal, {}).get("state", {}) or {}).get("enterable") is False:
            return None
        if start == goal:
            return {"edges": [], "cells": [start], "length": 0.0}
        graph = self.adjacency(world, mode)
        heap: list[tuple[float, tuple[str, ...], str]] = [(0.0, (), start)]
        best: dict[str, tuple[float, tuple[str, ...]]] = {start: (0.0, ())}
        while heap:
            distance, path, node = heapq.heappop(heap)
            if node == goal:
                cells = [start]
                for edge_id in path:
                    edge = self.edges[edge_id]
                    cells.append(edge["b"] if edge["a"] == cells[-1] else edge["a"])
                return {"edges": list(path), "cells": cells, "length": distance}
            if node in best and (distance, path) > best[node]:
                continue
            for nxt, edge_id, length in graph.get(node, []):
                candidate = (distance + length, path + (edge_id,))
                if nxt not in best or candidate < best[nxt]:
                    best[nxt] = candidate
                    heapq.heappush(heap, (candidate[0], candidate[1], nxt))
        return None

    def duration(self, mode: str, length: float) -> float:
        speed = self.speed_of(mode)
        if speed <= 0:
            return 0.0
        return length / speed
