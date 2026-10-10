#!/usr/bin/env python3
"""Long-running MCP boundary between an external Agent and the Engine.

The controller in this module is dependency-free and can be tested with the
benchmark's host Python.  The MCP/HTTP adapter is imported only when the
service is started, because the official MCP SDK requires Python 3.11+.
"""

from __future__ import annotations

import argparse
import hmac
import json
import os
import sys
import threading
from pathlib import Path
from typing import Any, Callable, Dict, List, Mapping, Optional, Sequence

from ..common import (
    BenchmarkError,
    DIFFICULTIES,
    canonical_json,
    clone_json,
    load_case_manifest,
    read_json,
    read_text,
    require,
    write_json,
)
from .engine import (
    CONSTRUCT_PERMISSIONS,
    apply_request,
    finalize_run,
    initialize_next_round,
    initialize_run,
    load_run_state,
    query_data,
    register_interaction,
    simulate_commit_step,
)


def _tool_contract(difficulty: str) -> Dict[str, Any]:
    """Return the public contract; this describes permissions, not MCP schemas."""
    return {
        "help": {"purpose": "return all public tool and Data schemas"},
        "get_context": {},
        "read_data": {
            "scope": "graph | item_type | item | logic | log",
            "mode": "list | get | search",
            "id": "optional",
            "path": "optional",
            "query": "optional",
            "cursor": "optional",
            "limit": "optional; default 20; maximum 50",
        },
        "construct": {
            "permitted_target_kinds": sorted(CONSTRUCT_PERMISSIONS[difficulty]),
            "action": "create | update | delete",
        },
        "commit_step": {"triggers": [{"logic_id": "str", "inputs": {}}]},
        "simulate_step": {"triggers": [{"logic_id": "str", "inputs": {}}]},
        "end_round": {},
    }


def _help_contract(difficulty: str) -> Dict[str, Any]:
    """Return the complete public protocol without case answers or hidden data."""
    field_spec = {
        "value_type": "string | integer | number | boolean | item_ref | second_level_graph_ref | corresponding *_list",
        "nullable": "boolean",
        "description": "string",
    }
    return {
        "status": "ok",
        "effects": {
            "interaction": "help counts as one Runner interaction and is written to Interactions",
            "world": "help is read-only: no Engine request, operation_sequence, Step, or Data/Log change",
        },
        "tools": {
            "help": {"purpose": "return this complete public protocol", "arguments": {}},
            "get_context": {"purpose": "return cumulative Inputs, Run/Round state, budget, and permissions", "arguments": {}},
            "read_data": {
                "purpose": "read current authoritative Data without changing the world",
                "arguments": {
                    "scope": "graph | item_type | item | logic | log",
                    "mode": "list | get | search",
                    "id": "optional string; used by get",
                    "path": "optional dotted field path",
                    "query": "optional string; used by search",
                    "cursor": "optional pagination cursor",
                    "limit": "optional integer; default 20, maximum 50",
                },
                "result": {"observed_operation_sequence": "integer", "items": "array", "next_cursor": "string or null"},
            },
            "construct": {
                "purpose": "create, fully replace, or delete one permitted record without advancing Step",
                "arguments": {
                    "action": "create | update | delete",
                    "target_kind": "item_type | item | logic",
                    "target_id": "non-empty string",
                    "data": "complete record for create/update; null for delete",
                },
                "permitted_target_kinds": sorted(CONSTRUCT_PERMISSIONS[difficulty]),
            },
            "commit_step": {
                "purpose": "atomically trigger one or more world actions and their optional writes; an accepted call advances one Step",
                "arguments": {"triggers": [{"logic_id": "string", "inputs": "object matching trigger_inputs exactly"}]},
            },
            "simulate_step": {
                "purpose": "SIMULATION ONLY: preview what the given triggers would write and fire if committed, without changing the world; use it before commit_step to verify an action's consequences",
                "arguments": {"triggers": [{"logic_id": "string", "inputs": "object matching trigger_inputs exactly"}]},
                "result": {
                    "status": "accepted | rejected",
                    "changes": "array of the before -> after writes the real commit_step would make",
                    "fired": "Logic triggers that would fire",
                    "would_be": "summary of the resulting Step, changed field count, and written values",
                },
                "effects": {
                    "world": "read-only simulation on a throwaway clone; it does not change Data or Log, advance Step, consume an interaction, or enter operation_sequence/request_cache",
                },
            },
            "end_round": {"purpose": "freeze the current Round and advance or finish the Run", "arguments": {}},
        },
        "schemas": {
            "field_spec": field_spec,
            "graph_root": {
                "kind": "graph", "type": "graph_root_meta", "id": "string", "name": "string",
                "description": "string", "first_level_graph_ids": ["first_level_graph id"],
                "asset_path": "required null; reserved display metadata",
            },
            "first_level_graph": {
                "kind": "graph", "type": "first_level_graph_meta", "id": "string", "parent_id": "graph_root id",
                "name": "string", "description": "string", "second_level_graph_ids": ["second_level_graph id"],
                "cell_size": "positive number", "asset_path": "required null; reserved display metadata",
            },
            "second_level_graph": {
                "kind": "graph", "type": "second_level_graph_meta", "id": "string", "parent_id": "first_level_graph id",
                "name": "string", "description": "string", "q": "integer", "r": "integer", "terrain": "string",
                "tags": ["string"], "state": {"visible": "boolean", "enterable": "boolean"},
                "asset_path": "required null or normalized POSIX Assets/**/*.json terrain descriptor",
            },
            "connections_document": {
                "kind": "graph", "type": "graph_connections", "parent_id": "graph_root id",
                "connections": {"<connection_id>": {
                    "id": "same connection id", "a_id": "second_level_graph id", "b_id": "second_level_graph id",
                    "form": "string", "name": "string", "description": "string", "tags": ["string"],
                    "state": {"visible": "boolean", "enterable": "boolean"},
                }},
            },
            "item_type": {
                "kind": "item", "type": "item_type", "id": "string", "name": "string", "description": "string",
                "properties": {"<field_id>": field_spec}, "state": {"<field_id>": field_spec},
                "asset_path": "Case-authored object descriptor or null when read; required null in Agent create and unchanged in Agent update",
                "holder": {
                    "mode": "required | optional | none", "allow_second_level_graph": "boolean",
                    "allowed_item_type_ids": ["existing item_type id"],
                },
            },
            "item": {
                "kind": "item", "type": "item_instance", "id": "string", "item_type_id": "existing item_type id",
                "name": "string", "description": "string",
                "properties": "object with exactly the Type properties fields and valid values",
                "state": "object with exactly the Type state fields and valid values",
                "holder": "null or {kind: second_level_graph | item, id: existing compatible id}",
                "asset_path": "Case-authored object descriptor or null when read; required null in Agent create and unchanged in Agent update",
            },
            "logic": {
                "kind": "logic", "type": "logic_definition", "id": "string", "name": "string", "description": "string",
                "asset_path": "required null; reserved for a future Logic presentation workflow and unused by the current runtime",
                "trigger_inputs": {
                    "<input_id>": {
                        "value_type": "field_spec value types plus first_level_graph_ref or connection_ref and corresponding *_list",
                        "nullable": "boolean", "description": "string",
                    }
                },
                "write": {"one_of": ["null", {
                    "target_kind": "first_level_graph | second_level_graph | connection | item",
                    "target_id": "existing id or $input_id with the matching non-null reference type",
                    "path": "one writable path", "value": "JSON value; declared $input_id placeholders are substituted recursively",
                }]},
            },
            "operation_record": {
                "kind": "log", "type": "operation_record", "operation_sequence": "integer", "round_id": "string or null",
                "step_before": "integer", "step_after": "integer", "operation_type": "round_initialize | construct | commit_step | round_end | run_end",
                "request": "normalized Engine request", "result": "accepted or rejected result",
            },
            "log_meta": {
                "kind": "log", "type": "log_meta", "case_id": "string", "run_id": "string", "difficulty": "easy | hard | extreme",
                "initial": {"ref": "string", "hash": "sha256 string"},
            },
            "round_snapshot": {
                "kind": "snapshot", "type": "round_snapshot", "case_id": "string", "run_id": "string",
                "difficulty": "easy | hard | extreme", "round_id": "string", "step": "integer", "log_position": "integer",
                "end_reason": "agent_declared | budget_exhausted", "initial": {"ref": "string", "hash": "sha256 string"},
                "data": {"ref": "string", "hash": "sha256 string"}, "cumulative_input_refs": ["string"],
            },
        },
        "rules": {
            "world_semantics": [
                "holder pointing to a Graph cell records direct location; holder pointing to an Item records possession, with location resolved through the holder chain",
                "carried Items keep their holder when the carrier's location changes; do not add follow-movement Logic or write carried Items onto Graph cells",
                "one holder write records only that object's new direct location or possession relation; it does not imply another object's movement or any unrecorded intermediate behavior",
                "Engine acceptance checks holder structure but does not prove that a location or possession transition is narratively, spatially, or causally reasonable; infer any necessary process from Input, current Data, and prior events",
            ],
            "construct": [
                "data.id must equal target_id",
                "create and update require a complete record with exactly the schema fields; update is not a partial patch",
                "delete requires data=null and an existing record",
                "create requires a currently unused id in the selected target_kind namespace",
                "Item properties/state keys and values must exactly match its existing Item Type",
                "Item state and holder may only change through Logic after creation",
                "Type, Item, and Logic records always include asset_path; Logic uses null on create and update because the field is reserved and unused by the current runtime",
                "Type and Item Agent creates use null and Agent updates preserve the existing value because presentation assets are selected by the Case",
                "Logic write is null or exactly one write object; Logic has no condition, branch, loop, automatic trigger, or nested Logic call",
                "one Logic trigger describes one independently recognizable behavior or one state transition; do not package several ordered or independent behaviors into one macro action",
                "reuse an atomic Logic for repeated transitions; submit causally dependent stages in different Steps",
            ],
            "logic_writable_paths": {
                "first_level_graph": ["name", "description"],
                "second_level_graph": ["name", "description", "terrain", "tags", "state.<field>"],
                "connection": ["name", "description", "tags", "state.<field>"],
                "item": ["name", "description", "holder", "properties.<field>", "state.<field>"],
            },
            "commit_step": [
                "triggers must be non-empty",
                "each trigger supplies exactly every declared input and no extra input",
                "a transaction containing only null-write Logic triggers is valid and advances Step",
                "two non-null writes to the same target_kind, target_id, and path in one commit_step conflict and reject the whole transaction",
            ],
        },
        "minimal_worked_example": {
            "construct_calls": [
                {
                    "action": "create", "target_kind": "item_type", "target_id": "example_actor_type",
                    "data": {
                        "kind": "item", "type": "item_type", "id": "example_actor_type", "name": "Example Actor Type",
                        "description": "Minimal construct example",
                        "asset_path": None,
                        "properties": {"label": {"value_type": "string", "nullable": False, "description": "Display label"}},
                        "state": {"ready": {"value_type": "boolean", "nullable": False, "description": "Readiness"}},
                        "holder": {"mode": "none", "allow_second_level_graph": False, "allowed_item_type_ids": []},
                    },
                },
                {
                    "action": "create", "target_kind": "item", "target_id": "example_actor",
                    "data": {
                        "kind": "item", "type": "item_instance", "id": "example_actor", "item_type_id": "example_actor_type",
                        "name": "Example Actor", "description": "Minimal construct example",
                        "properties": {"label": "example"}, "state": {"ready": False}, "holder": None,
                        "asset_path": None,
                    },
                },
                {
                    "action": "create", "target_kind": "logic", "target_id": "mark_example_actor_ready",
                    "data": {
                        "kind": "logic", "type": "logic_definition", "id": "mark_example_actor_ready",
                        "name": "Mark example actor ready", "description": "Minimal single-write Logic example",
                        "asset_path": None,
                        "trigger_inputs": {"actor": {"value_type": "item_ref", "nullable": False, "description": "Target actor"}},
                        "write": {"target_kind": "item", "target_id": "$actor", "path": "state.ready", "value": True},
                    },
                },
            ],
            "commit_step_call": {"triggers": [{"logic_id": "mark_example_actor_ready", "inputs": {"actor": "example_actor"}}]},
            "note": "Replace example ids and fields for the story. Only call construct kinds permitted for the current difficulty.",
        },
    }


class RunnerController:
    """Serialize external tool calls onto one Engine-backed Run."""

    def __init__(
        self,
        case_root: Path,
        run_root: Path,
        difficulty: str,
        run_id: Optional[str] = None,
        progress: bool = True,
    ) -> None:
        self.case_root = case_root.resolve()
        self.run_root = run_root.resolve()
        self.difficulty = difficulty
        self.progress = progress
        self._lock = threading.RLock()
        require(difficulty in DIFFICULTIES, "unknown difficulty")
        self.manifest = load_case_manifest(self.case_root)
        state_path = self.run_root / "run_state.json"
        if state_path.exists():
            state = load_run_state(self.run_root)
            require(Path(state["case_root"]).resolve() == self.case_root, "Run belongs to another case")
            require(state["difficulty"] == difficulty, "Run uses another difficulty")
            if run_id is not None:
                require(state["run_id"] == run_id, "Run uses another run_id")
        else:
            initialize_run(self.case_root, self.run_root, difficulty, run_id=run_id)
        state = load_run_state(self.run_root)
        if (
            state["round_open"]
            and state["interaction_count"] >= state["interaction_budget"]
        ):
            self._end_open_round(
                "budget_exhausted",
                "runner_budget_%s" % state["round_id"],
            )
            state = load_run_state(self.run_root)
        self._progress(
            "[Runner] ready case=%s run=%s difficulty=%s round=%s"
            % (state["case_id"], state["run_id"], state["difficulty"], state["round_id"])
        )

    def _progress(self, message: str, value: Optional[Mapping[str, Any]] = None) -> None:
        if not self.progress:
            return
        print(message, file=sys.stderr, flush=True)
        if value is not None:
            print(
                json.dumps(value, ensure_ascii=False, separators=(",", ":")),
                file=sys.stderr,
                flush=True,
            )

    def _inputs(self, state: Mapping[str, Any]) -> List[Dict[str, str]]:
        values: List[Dict[str, str]] = []
        for reference in state["cumulative_input_refs"]:
            path = self.run_root / "Inputs" / (Path(reference).stem + ".md")
            values.append({"ref": reference, "text": read_text(path)})
        return values

    def _context_value(self) -> Dict[str, Any]:
        state = load_run_state(self.run_root)
        remaining = max(0, state["interaction_budget"] - state["interaction_count"])
        return {
            "status": "complete" if state["run_complete"] else "active",
            "run": {
                "case_id": state["case_id"],
                "run_id": state["run_id"],
                "difficulty": state["difficulty"],
                "round": state["round_index"] + 1,
                "round_id": state["round_id"],
                "round_open": state["round_open"],
                "step": state["step"],
                "operation_sequence": state["operation_sequence"],
                "interaction_count": state["interaction_count"],
                "interaction_budget": state["interaction_budget"],
                "remaining_interactions": remaining,
            },
            "inputs": self._inputs(state),
            "tools": _tool_contract(state["difficulty"]),
        }

    def _audit_path(self, round_id: str) -> Path:
        return self.run_root / "Interactions" / (round_id + ".json")

    def _append_audit(
        self,
        round_id: str,
        interaction: int,
        tool: str,
        arguments: Mapping[str, Any],
        result: Mapping[str, Any],
    ) -> None:
        path = self._audit_path(round_id)
        if path.exists():
            document = read_json(path)
            if not isinstance(document, dict) or not isinstance(document.get("interactions"), list):
                raise BenchmarkError("interaction audit is invalid")
        else:
            document = {"round_id": round_id, "interactions": []}
        entry: Dict[str, Any] = {
            "interaction": interaction,
            "tool": tool,
            "arguments": clone_json(dict(arguments)),
            "result": clone_json(dict(result)),
        }
        if tool in ("construct", "commit_step", "end_round") and result.get("request_id"):
            payload = dict(arguments) if tool != "end_round" else {"end_reason": "agent_declared"}
            entry["engine_request"] = {
                "request_id": result["request_id"],
                "round_id": round_id,
                "operation_type": {
                    "construct": "construct",
                    "commit_step": "commit_step",
                    "end_round": "round_end",
                }[tool],
                "payload": clone_json(payload),
            }
        document["interactions"].append(entry)
        write_json(path, document)

    def _engine_request(
        self,
        operation_type: str,
        payload: Mapping[str, Any],
        interaction: int,
    ) -> Dict[str, Any]:
        state = load_run_state(self.run_root)
        return {
            "request_id": "agent_%s_%04d" % (state["round_id"], interaction),
            "round_id": state["round_id"],
            "operation_type": operation_type,
            "payload": clone_json(dict(payload)),
        }

    def _advance_after_round(self) -> Dict[str, Any]:
        state = load_run_state(self.run_root)
        if len(state["completed_rounds"]) < len(self.manifest["rounds"]):
            initialize_next_round(self.run_root)
            next_state = load_run_state(self.run_root)
            self._progress("[Runner] initialized next Round %s" % next_state["round_id"])
            return {"run_complete": False, "next_round_id": next_state["round_id"]}
        final = finalize_run(self.run_root)
        self._progress("[Runner] Run complete step=%s" % final["step"])
        return {"run_complete": True, "next_round_id": None}

    def _end_open_round(self, end_reason: str, request_id: str) -> Dict[str, Any]:
        state = load_run_state(self.run_root)
        response = apply_request(self.run_root, {
            "request_id": request_id,
            "round_id": state["round_id"],
            "operation_type": "round_end",
            "payload": {"end_reason": end_reason},
        })
        if response["status"] == "accepted":
            transition = self._advance_after_round()
            response.update(transition)
        return response

    def _finish_budget_if_needed(self, tool: str) -> Optional[Dict[str, Any]]:
        state = load_run_state(self.run_root)
        if tool == "end_round" or not state["round_open"]:
            return None
        if state["interaction_count"] < state["interaction_budget"]:
            return None
        round_id = state["round_id"]
        self._progress("[%s] interaction budget exhausted; ending Round" % round_id)
        return self._end_open_round("budget_exhausted", "runner_budget_%s" % round_id)

    def _call(
        self,
        tool: str,
        arguments: Mapping[str, Any],
        operation: Callable[[int], Dict[str, Any]],
    ) -> Dict[str, Any]:
        with self._lock:
            state = load_run_state(self.run_root)
            if state["run_complete"]:
                result = self._context_value()
                result["status"] = "complete"
                return result
            require(state["round_open"], "Round is not open")
            round_id = state["round_id"]
            interaction = register_interaction(self.run_root)
            self._progress(
                "[%s interaction=%d] Agent called %s" % (round_id, interaction, tool),
                {"arguments": clone_json(dict(arguments))},
            )
            try:
                result = operation(interaction)
            except BenchmarkError:
                result = {"status": "rejected"}
            transition = self._finish_budget_if_needed(tool)
            if transition is not None:
                result = clone_json(result)
                result["runner_transition"] = transition
            self._append_audit(round_id, interaction, tool, arguments, result)
            if tool == "read_data" and "items" in result:
                self._progress(
                    "[%s interaction=%d] read_data completed; result omitted items=%d next_cursor=%s"
                    % (round_id, interaction, len(result["items"]), result.get("next_cursor"))
                )
            elif "operation_sequence" in result:
                self._progress(
                    "[%s interaction=%d] Engine %s operation_sequence=%s step=%s->%s"
                    % (
                        round_id,
                        interaction,
                        result.get("status"),
                        result.get("operation_sequence"),
                        result.get("step_before"),
                        result.get("step_after"),
                    )
                )
            else:
                self._progress("[%s interaction=%d] Runner returned %s" % (round_id, interaction, result.get("status", "data")))
            return result

    def get_context(self) -> Dict[str, Any]:
        return self._call("get_context", {}, lambda _interaction: self._context_value())

    def help(self) -> Dict[str, Any]:
        return self._call("help", {}, lambda _interaction: _help_contract(self.difficulty))

    def read_data(
        self,
        scope: str,
        mode: str,
        record_id: Optional[str] = None,
        path: Optional[str] = None,
        query: Optional[str] = None,
        cursor: Optional[str] = None,
        limit: int = 20,
    ) -> Dict[str, Any]:
        arguments = {
            "scope": scope,
            "mode": mode,
            "id": record_id,
            "path": path,
            "query": query,
            "cursor": cursor,
            "limit": limit,
        }
        return self._call("read_data", arguments, lambda _interaction: query_data(self.run_root, arguments))

    def construct(
        self,
        action: str,
        target_kind: str,
        target_id: str,
        data: Optional[Mapping[str, Any]],
    ) -> Dict[str, Any]:
        arguments = {
            "action": action,
            "target_kind": target_kind,
            "target_id": target_id,
            "data": clone_json(data),
        }
        return self._call(
            "construct",
            arguments,
            lambda interaction: apply_request(
                self.run_root,
                self._engine_request("construct", arguments, interaction),
            ),
        )

    def commit_step(self, triggers: Sequence[Mapping[str, Any]]) -> Dict[str, Any]:
        arguments = {"triggers": clone_json(list(triggers))}
        return self._call(
            "commit_step",
            arguments,
            lambda interaction: apply_request(
                self.run_root,
                self._engine_request("commit_step", arguments, interaction),
            ),
        )

    def simulate_step(self, triggers: Sequence[Mapping[str, Any]]) -> Dict[str, Any]:
        """Preview one commit_step without applying it.

        Simulation is read-only for the Run: it does not register an
        interaction, append an operation, or touch operation_sequence, Step,
        request_cache, run_state, Data, Log, or the Interactions audit.  The
        live world is cloned to a throwaway directory that is discarded.
        """
        arguments = {"triggers": clone_json(list(triggers))}
        with self._lock:
            state = load_run_state(self.run_root)
            if state["run_complete"] or not state["round_open"]:
                return {"status": "rejected"}
            try:
                preview = simulate_commit_step(self.run_root, arguments)
            except BenchmarkError:
                return {"status": "rejected"}
            changes = clone_json(preview["changes"])
            fired = clone_json(preview["fired"])
            summary = "; ".join(
                "%s:%s.%s %s -> %s" % (
                    change["target_kind"], change["target_id"], change["path"],
                    canonical_json(change["before"]), canonical_json(change["after"]),
                )
                for change in changes
            ) or "no field writes"
            return {
                "status": "accepted",
                "simulated": True,
                "changes": changes,
                "fired": fired,
                "would_be": {
                    "step_after": state["step"] + 1,
                    "change_count": len(changes),
                    "fired_logic_ids": [item["logic_id"] for item in fired],
                    "summary": summary,
                },
            }

    def end_round(self) -> Dict[str, Any]:
        def operation(interaction: int) -> Dict[str, Any]:
            state = load_run_state(self.run_root)
            response = self._end_open_round(
                "agent_declared",
                "agent_%s_%04d" % (state["round_id"], interaction),
            )
            return response

        return self._call("end_round", {}, operation)

    def dispatch(self, tool: str, arguments: Optional[Mapping[str, Any]] = None) -> Dict[str, Any]:
        """Dependency-free dispatcher used by tests and non-MCP adapters."""
        value = dict(arguments or {})
        if tool == "help":
            require(not value, "help does not accept arguments")
            return self.help()
        if tool == "get_context":
            require(not value, "get_context does not accept arguments")
            return self.get_context()
        if tool == "read_data":
            require("scope" in value and "mode" in value, "read_data requires scope and mode")
            unknown = set(value) - {"scope", "mode", "id", "path", "query", "cursor", "limit"}
            require(not unknown, "read_data has unknown fields")
            return self.read_data(
                value["scope"], value["mode"], value.get("id"), value.get("path"),
                value.get("query"), value.get("cursor"), value.get("limit", 20),
            )
        if tool == "construct":
            require(set(value) == {"action", "target_kind", "target_id", "data"}, "invalid construct arguments")
            return self.construct(value["action"], value["target_kind"], value["target_id"], value["data"])
        if tool == "commit_step":
            require(set(value) == {"triggers"}, "invalid commit_step arguments")
            return self.commit_step(value["triggers"])
        if tool == "simulate_step":
            require(set(value) == {"triggers"}, "invalid simulate_step arguments")
            return self.simulate_step(value["triggers"])
        if tool == "end_round":
            require(not value, "end_round does not accept arguments")
            return self.end_round()
        raise BenchmarkError("unknown Runner tool")


class BearerAuthMiddleware:
    """Minimal ASGI bearer-token guard for the MCP HTTP endpoint."""

    def __init__(self, app: Any, token: str) -> None:
        require(bool(token), "Runner bearer token is empty")
        self.app = app
        self.expected = ("Bearer " + token).encode("utf-8")

    async def __call__(self, scope: Mapping[str, Any], receive: Any, send: Any) -> None:
        if scope.get("type") == "http":
            headers = {key.lower(): value for key, value in scope.get("headers", [])}
            provided = headers.get(b"authorization", b"")
            if not hmac.compare_digest(provided, self.expected):
                body = b'{"error":"unauthorized"}'
                await send({
                    "type": "http.response.start",
                    "status": 401,
                    "headers": [
                        (b"content-type", b"application/json"),
                        (b"content-length", str(len(body)).encode("ascii")),
                    ],
                })
                await send({"type": "http.response.body", "body": body})
                return
        await self.app(scope, receive, send)


def create_mcp_server(controller: RunnerController) -> Any:
    """Create the official FastMCP adapter around a RunnerController."""
    try:
        from mcp.server.fastmcp import FastMCP
        from mcp.server.transport_security import TransportSecuritySettings
    except ImportError as exc:  # pragma: no cover - depends on deployment Python
        raise BenchmarkError(
            "MCP server dependencies are missing; use Python 3.11+ and install requirements-runner.txt"
        ) from exc

    transport_security = TransportSecuritySettings(
        enable_dns_rebinding_protection=True,
        allowed_hosts=[
            "127.0.0.1:*",
            "localhost:*",
            "[::1]:*",
            "host.docker.internal:*",
        ],
        allowed_origins=[
            "http://127.0.0.1:*",
            "http://localhost:*",
            "http://[::1]:*",
            "http://host.docker.internal:*",
        ],
    )
    mcp = FastMCP(
        "WorldAgent Runner",
        json_response=True,
        stateless_http=True,
        transport_security=transport_security,
    )

    @mcp.tool()
    def help() -> Dict[str, Any]:
        """Return all public tool contracts, Data schemas, rules, and minimal valid examples."""
        return controller.help()

    @mcp.tool()
    def get_context() -> Dict[str, Any]:
        """Return cumulative Inputs, current Round state, budget, and tool permissions."""
        return controller.get_context()

    @mcp.tool()
    def read_data(
        scope: str,
        mode: str,
        id: Optional[str] = None,
        path: Optional[str] = None,
        query: Optional[str] = None,
        cursor: Optional[str] = None,
        limit: int = 20,
    ) -> Dict[str, Any]:
        """Read current Data with list/get/search and cursor pagination."""
        return controller.read_data(scope, mode, id, path, query, cursor, limit)

    @mcp.tool()
    def construct(
        action: str,
        target_kind: str,
        target_id: str,
        data: Optional[Dict[str, Any]] = None,
    ) -> Dict[str, Any]:
        """Create, replace, or delete a permitted Logic/Item/Item Type record."""
        return controller.construct(action, target_kind, target_id, data)

    @mcp.tool()
    def commit_step(triggers: List[Dict[str, Any]]) -> Dict[str, Any]:
        """Atomically trigger Logic behaviors and optional writes; only acceptance advances Step."""
        return controller.commit_step(triggers)

    @mcp.tool()
    def simulate_step(triggers: List[Dict[str, Any]]) -> Dict[str, Any]:
        """Simulate triggers on a throwaway clone; preview changes without changing the world."""
        return controller.simulate_step(triggers)

    @mcp.tool()
    def end_round() -> Dict[str, Any]:
        """Freeze the current Round snapshot and advance to the next Round or finish."""
        return controller.end_round()

    return mcp


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="Serve one WorldAgent Run over MCP Streamable HTTP")
    parser.add_argument("case_root", type=Path)
    parser.add_argument("run_root", type=Path)
    parser.add_argument("difficulty", choices=DIFFICULTIES)
    parser.add_argument("--run-id")
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8000)
    parser.add_argument("--token-env", default="WORLDAGENT_RUNNER_TOKEN")
    parser.add_argument("--quiet", action="store_true")
    args = parser.parse_args(argv)
    try:
        token = os.environ.get(args.token_env, "")
        require(bool(token), "set %s before starting Runner" % args.token_env)
        controller = RunnerController(
            args.case_root,
            args.run_root,
            args.difficulty,
            run_id=args.run_id,
            progress=not args.quiet,
        )
        mcp = create_mcp_server(controller)
        try:
            import uvicorn
        except ImportError as exc:  # pragma: no cover - depends on deployment Python
            raise BenchmarkError("uvicorn is missing; install requirements-runner.txt") from exc
        app = BearerAuthMiddleware(mcp.streamable_http_app(), token)
        print(
            "[Runner] MCP endpoint http://%s:%d/mcp" % (args.host, args.port),
            file=sys.stderr,
            flush=True,
        )
        uvicorn.run(app, host=args.host, port=args.port)
    except BenchmarkError as exc:
        print(json.dumps({"status": "rejected", "message": str(exc)}, ensure_ascii=False), file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
