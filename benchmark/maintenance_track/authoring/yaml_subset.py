"""Parser and writer for the benchmark's intentionally small YAML profile.

The profile supports nested mappings, inline arrays/objects, block lists of
scalar/inline values and JSON-like scalars. It is used for the prefilled DSH
worksheet, not as an authored GT source. Keeping it tiny avoids turning case or evaluation files into a code
execution surface and keeps the benchmark dependency-free.
"""

from __future__ import annotations

import json
import re
from pathlib import Path
from typing import Any, Dict, List, Sequence, Tuple

from ..common import BenchmarkError, write_text


_NUMBER = re.compile(r"^-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?$")


def _split_flow(value: str) -> List[str]:
    parts: List[str] = []
    start = 0
    depth = 0
    quote = ""
    escaped = False
    for index, char in enumerate(value):
        if escaped:
            escaped = False
            continue
        if char == "\\" and quote == '"':
            escaped = True
            continue
        if quote:
            if char == quote:
                quote = ""
            continue
        if char in ('"', "'"):
            quote = char
        elif char in "[{":
            depth += 1
        elif char in "]}":
            depth -= 1
        elif char == "," and depth == 0:
            parts.append(value[start:index].strip())
            start = index + 1
    if quote or depth:
        raise BenchmarkError("unclosed inline YAML value")
    parts.append(value[start:].strip())
    return parts


def _scalar(value: str) -> Any:
    value = value.strip()
    if value == "{}":
        return {}
    if value == "[]":
        return []
    if value.startswith("[") and value.endswith("]"):
        inner = value[1:-1].strip()
        return [] if not inner else [_scalar(part) for part in _split_flow(inner)]
    if value.startswith("{") and value.endswith("}"):
        inner = value[1:-1].strip()
        result: Dict[str, Any] = {}
        if not inner:
            return result
        for part in _split_flow(inner):
            if ":" not in part:
                raise BenchmarkError("invalid inline YAML object")
            key, item = part.split(":", 1)
            key = str(_scalar(key.strip()))
            if key in result:
                raise BenchmarkError("duplicate YAML key: %s" % key)
            result[key] = _scalar(item)
        return result
    if value.startswith('"') or value.startswith("'"):
        if value.startswith('"'):
            try:
                parsed = json.loads(value)
            except ValueError as exc:
                raise BenchmarkError("invalid quoted YAML scalar: %s" % exc)
            if not isinstance(parsed, str):
                raise BenchmarkError("quoted YAML scalar must be a string")
            return parsed
        if len(value) < 2 or not value.endswith("'"):
            raise BenchmarkError("unclosed quoted YAML scalar")
        return value[1:-1].replace("''", "'")
    if value in ("null", "~"):
        return None
    if value == "true":
        return True
    if value == "false":
        return False
    if _NUMBER.match(value):
        return float(value) if "." in value else int(value)
    if not value:
        raise BenchmarkError("empty YAML scalar")
    if value.startswith(("&", "*", "!", "|", ">")):
        raise BenchmarkError("unsupported worksheet YAML scalar feature")
    return value


def _is_list_item(text: str) -> bool:
    return text == "-" or text.startswith("- ")


def _parse_list(lines: Sequence[Tuple[int, str, int]], position: int, indent: int) -> Tuple[List[Any], int]:
    result: List[Any] = []
    while position < len(lines):
        line_indent, text, line_number = lines[position]
        if line_indent < indent:
            break
        if line_indent > indent:
            raise BenchmarkError("unexpected indentation at YAML line %d" % line_number)
        if not _is_list_item(text):
            break
        raw = text[1:].strip()
        # Worksheet arrays contain references, not nested block mappings/lists.
        # Colons inside references (e.g. logic:move or 12:0) remain plain text.
        if not raw or _is_list_item(raw) or (
            raw[0] not in "\"'[{" and re.search(r":(?:\s|$)", raw)
        ):
            raise BenchmarkError("expected scalar or inline list value at YAML line %d" % line_number)
        result.append(_scalar(raw))
        position += 1
    return result, position


def _parse_block(lines: Sequence[Tuple[int, str, int]], position: int, indent: int) -> Tuple[Dict[str, Any], int]:
    result: Dict[str, Any] = {}
    while position < len(lines):
        line_indent, text, line_number = lines[position]
        if line_indent < indent:
            break
        if line_indent > indent:
            raise BenchmarkError("unexpected indentation at YAML line %d" % line_number)
        if _is_list_item(text) or ":" not in text:
            raise BenchmarkError("expected mapping entry at YAML line %d" % line_number)
        key, raw = text.split(":", 1)
        key = key.strip()
        if not key:
            raise BenchmarkError("empty YAML key at line %d" % line_number)
        if key in result:
            raise BenchmarkError("duplicate YAML key %s at line %d" % (key, line_number))
        raw = raw.strip()
        position += 1
        if raw:
            result[key] = _scalar(raw)
        else:
            if position < len(lines) and _is_list_item(lines[position][1]):
                list_indent = lines[position][0]
                # YAML permits lists indented one level or aligned with their key.
                if list_indent not in (indent, indent + 2):
                    raise BenchmarkError("unexpected list indentation at YAML line %d" % lines[position][2])
                result[key], position = _parse_list(lines, position, list_indent)
                continue
            if position >= len(lines) or lines[position][0] <= indent:
                raise BenchmarkError("empty YAML mapping %s must use {}" % key)
            child, position = _parse_block(lines, position, indent + 2)
            result[key] = child
    return result, position


def loads_yaml(text: str) -> Dict[str, Any]:
    lines: List[Tuple[int, str, int]] = []
    for line_number, raw in enumerate(text.splitlines(), 1):
        if not raw.strip() or raw.lstrip().startswith("#"):
            continue
        if "\t" in raw:
            raise BenchmarkError("tabs are forbidden in worksheet YAML")
        indent = len(raw) - len(raw.lstrip(" "))
        if indent % 2:
            raise BenchmarkError("worksheet YAML indentation must use two spaces")
        text_value = raw[indent:].rstrip()
        if text_value.startswith(("&", "*", "!")) or text_value.startswith("<<:"):
            raise BenchmarkError("unsupported worksheet YAML feature at line %d" % line_number)
        lines.append((indent, text_value, line_number))
    if not lines:
        raise BenchmarkError("worksheet YAML is empty")
    if lines[0][0] != 0:
        raise BenchmarkError("worksheet YAML must start at indentation zero")
    document, position = _parse_block(lines, 0, 0)
    if position != len(lines):
        raise BenchmarkError("could not parse complete worksheet YAML")
    return document


def read_yaml(path: Path) -> Dict[str, Any]:
    try:
        text = path.read_text(encoding="utf-8")
    except (OSError, UnicodeError) as exc:
        raise BenchmarkError("cannot read YAML %s: %s" % (path, exc))
    return loads_yaml(text)


def _dump_scalar(value: Any) -> str:
    if value is None:
        return "null"
    if value is True:
        return "true"
    if value is False:
        return "false"
    if isinstance(value, (int, float)) and not isinstance(value, bool):
        return str(value)
    if isinstance(value, str):
        return json.dumps(value, ensure_ascii=False)
    if isinstance(value, list):
        return "[" + ", ".join(_dump_scalar(item) for item in value) + "]"
    if isinstance(value, dict) and not value:
        return "{}"
    raise BenchmarkError("unsupported YAML scalar type: %s" % type(value).__name__)


def dumps_yaml(value: Dict[str, Any]) -> str:
    """Serialize a mapping in the same conservative profile ``loads_yaml`` reads."""
    if not isinstance(value, dict) or not value:
        raise BenchmarkError("YAML document must be a non-empty mapping")
    lines: List[str] = []

    def emit(mapping: Dict[str, Any], indent: int) -> None:
        for key, item in mapping.items():
            if not isinstance(key, str) or not key or ":" in key or "\n" in key:
                raise BenchmarkError("unsupported YAML mapping key: %r" % key)
            prefix = " " * indent + key + ":"
            if isinstance(item, dict) and item:
                lines.append(prefix)
                emit(item, indent + 2)
            else:
                lines.append(prefix + " " + _dump_scalar(item))

    emit(value, 0)
    return "\n".join(lines) + "\n"


def write_yaml(path: Path, value: Dict[str, Any]) -> None:
    write_text(path, dumps_yaml(value))
