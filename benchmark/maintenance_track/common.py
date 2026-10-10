"""Small shared primitives for the benchmark runtime.

This module deliberately contains no case-specific compilation logic. Authored
case files are authoritative; runtime code only reads, validates and executes
them.
"""

from __future__ import annotations

import copy
import hashlib
import json
import os
import tempfile
from pathlib import Path
from typing import Any, Dict, Iterable, List, Mapping, MutableMapping, Optional, Sequence


DIFFICULTIES = ("easy", "hard", "extreme")


class BenchmarkError(Exception):
    """A public, non-sensitive benchmark error."""


def require(condition: bool, message: str) -> None:
    if not condition:
        raise BenchmarkError(message)


def require_mapping(value: Any, label: str) -> Mapping[str, Any]:
    require(isinstance(value, dict), "%s must be an object" % label)
    return value


def require_list(value: Any, label: str) -> List[Any]:
    require(isinstance(value, list), "%s must be an array" % label)
    return value


def require_exact_keys(value: Mapping[str, Any], expected: Iterable[str], label: str) -> None:
    expected_set = set(expected)
    actual = set(value)
    require(actual == expected_set, "%s fields must be %s" % (label, sorted(expected_set)))


def require_allowed_keys(
    value: Mapping[str, Any], required: Iterable[str], optional: Iterable[str], label: str
) -> None:
    required_set = set(required)
    allowed = required_set | set(optional)
    actual = set(value)
    require(required_set <= actual, "%s is missing %s" % (label, sorted(required_set - actual)))
    require(actual <= allowed, "%s has unknown fields %s" % (label, sorted(actual - allowed)))


def require_id(value: Any, label: str) -> str:
    require(isinstance(value, str) and bool(value.strip()), "%s must be a non-empty string" % label)
    require("/" not in value and "\\" not in value and value not in (".", ".."), "%s is not a safe id" % label)
    return value


def clone_json(value: Any) -> Any:
    return copy.deepcopy(value)


def canonical_json(value: Any) -> str:
    return json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(",", ":"))


def sha256_json(value: Any) -> str:
    return hashlib.sha256(canonical_json(value).encode("utf-8")).hexdigest()


def sha256_text(value: str) -> str:
    return hashlib.sha256(value.encode("utf-8")).hexdigest()


def _reject_duplicate_keys(pairs: Sequence[Any]) -> Dict[str, Any]:
    result: Dict[str, Any] = {}
    for key, value in pairs:
        if key in result:
            raise BenchmarkError("duplicate JSON key: %s" % key)
        result[key] = value
    return result


def read_json(path: Path) -> Any:
    try:
        return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=_reject_duplicate_keys)
    except BenchmarkError:
        raise
    except (OSError, UnicodeError, ValueError) as exc:
        raise BenchmarkError("cannot read JSON %s: %s" % (path, exc))


def read_text(path: Path) -> str:
    try:
        return path.read_text(encoding="utf-8")
    except (OSError, UnicodeError) as exc:
        raise BenchmarkError("cannot read text %s: %s" % (path, exc))


def _atomic_text_write(path: Path, value: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    handle = None
    temporary = None
    try:
        handle = tempfile.NamedTemporaryFile("w", encoding="utf-8", dir=str(path.parent), delete=False)
        temporary = Path(handle.name)
        handle.write(value)
        handle.flush()
        os.fsync(handle.fileno())
        handle.close()
        handle = None
        os.replace(str(temporary), str(path))
    finally:
        if handle is not None:
            handle.close()
        if temporary is not None and temporary.exists():
            temporary.unlink()


def write_json(path: Path, value: Any) -> None:
    _atomic_text_write(path, json.dumps(value, ensure_ascii=False, indent=2, sort_keys=True) + "\n")


def write_text(path: Path, value: str) -> None:
    _atomic_text_write(path, value)


def nested_get(value: Mapping[str, Any], path: Optional[str]) -> Any:
    current: Any = value
    if not path:
        return current
    for part in path.split("."):
        if not isinstance(current, dict) or part not in current:
            raise BenchmarkError("field path does not exist: %s" % path)
        current = current[part]
    return current


def nested_set(value: MutableMapping[str, Any], path: str, replacement: Any) -> Any:
    parts = path.split(".")
    require(all(parts), "field path is empty")
    current: MutableMapping[str, Any] = value
    for part in parts[:-1]:
        child = current.get(part)
        require(isinstance(child, dict), "field path does not exist: %s" % path)
        current = child
    require(parts[-1] in current, "field path does not exist: %s" % path)
    previous = clone_json(current[parts[-1]])
    current[parts[-1]] = clone_json(replacement)
    return previous


def safe_case_path(case_root: Path, relative: str, label: str = "case path") -> Path:
    require(isinstance(relative, str) and bool(relative), "%s must be a relative path" % label)
    root = case_root.resolve()
    path = (root / relative).resolve()
    require(path != root and root in path.parents, "%s escapes the case directory" % label)
    return path


def hash_directory(root: Path) -> str:
    require(root.is_dir(), "directory does not exist: %s" % root)
    digest = hashlib.sha256()
    for path in sorted(p for p in root.rglob("*") if p.is_file()):
        relative = path.relative_to(root).as_posix()
        digest.update(relative.encode("utf-8"))
        digest.update(b"\0")
        digest.update(path.read_bytes())
        digest.update(b"\0")
    return digest.hexdigest()


def load_case_manifest(case_root: Path) -> Dict[str, Any]:
    case_root = case_root.resolve()
    document = dict(require_mapping(read_json(case_root / "case.json"), "case.json"))
    require_allowed_keys(
        document,
        (
            "format_version", "id", "title", "gt_directory",
            "presentation", "interaction_budget", "initials", "rounds",
        ),
        ("language",),
        "case.json",
    )
    require(
        document.get("language", "zh") in ("zh", "en"),
        "case.json language must be \"zh\" or \"en\" when present",
    )
    require(
        isinstance(document["format_version"], int)
        and not isinstance(document["format_version"], bool)
        and document["format_version"] == 3,
        "unsupported case format_version",
    )
    require_id(document["id"], "case id")
    require(isinstance(document["title"], str) and bool(document["title"]), "case title is empty")
    gt_directory = safe_case_path(case_root, document["gt_directory"], "GT directory")
    require(
        document["gt_directory"] == "GT"
        and gt_directory == (case_root / "GT").resolve()
        and gt_directory.is_dir(),
        "gt_directory must reference GT",
    )
    presentation = safe_case_path(case_root, document["presentation"], "presentation")
    require(
        presentation == (case_root / "Presentation" / "scene.json").resolve()
        and presentation.is_file(),
        "presentation must reference Presentation/scene.json",
    )
    require(isinstance(document["interaction_budget"], int) and document["interaction_budget"] > 0, "interaction_budget must be positive")
    initials = require_mapping(document["initials"], "initials")
    require_exact_keys(initials, DIFFICULTIES, "initials")
    for difficulty in DIFFICULTIES:
        require(safe_case_path(case_root, initials[difficulty], "initial path").is_dir(), "initial directory is missing")
    rounds = require_list(document["rounds"], "rounds")
    require(bool(rounds), "case must contain at least one Round")
    for index, value in enumerate(rounds, 1):
        round_value = require_mapping(value, "round %d" % index)
        require_exact_keys(round_value, ("id", "input", "graph", "presets"), "round %d" % index)
        require(round_value["id"] == "round_%03d" % index, "Round ids must be contiguous")
        for field in ("input", "graph"):
            require(safe_case_path(case_root, round_value[field], "round %s" % field).exists(), "round %s is missing" % field)
        presets = require_mapping(round_value["presets"], "round presets")
        require_exact_keys(presets, DIFFICULTIES, "round presets")
        for difficulty in DIFFICULTIES:
            require(safe_case_path(case_root, presets[difficulty], "preset path").is_dir(), "preset directory is missing")

    expected_gt_files = {
        "case_%s.md" % document["id"],
        "graph.md",
        *("%s.md" % value["id"] for value in rounds),
    }
    gt_entries = list(gt_directory.iterdir())
    require(
        all(path.is_file() and path.suffix == ".md" for path in gt_entries),
        "GT may contain only its canonical top-level Markdown documents",
    )
    actual_gt_files = set()
    for path in gt_entries:
        resolved = path.resolve()
        require(
            gt_directory in resolved.parents,
            "GT document escapes the GT directory: %s" % path,
        )
        actual_gt_files.add(path.name)
    require(
        actual_gt_files == expected_gt_files,
        "GT Markdown files must be exactly %s; got %s"
        % (sorted(expected_gt_files), sorted(actual_gt_files)),
    )
    return document
