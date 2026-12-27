"""The native game owns this process and exchanges one UTF-8 JSON line per call.

The private archive never travels down the pipe. The parent receives a projection
or a public error. Provider credentials exist only in this process's session.
"""
from __future__ import annotations

import argparse
from decimal import Decimal, DecimalException
import json
from pathlib import Path
import sqlite3
import sys
from typing import BinaryIO

from manor.commands import ManorApp
from manor.storage import RequestError

# Allows 128 personal notes, even when their Unicode characters are escaped.
MAX_LINE = 1024 * 1024
MAX_ID = 2**53 - 1


def _integers(value):
    """Convert Godot numbers such as 4.0 or 4e0 only when they are exact."""
    if isinstance(value, dict):
        return {k: _integers(v) for k, v in value.items()}
    if isinstance(value, list):
        return [_integers(v) for v in value]
    if isinstance(value, Decimal):
        if not value.is_finite() or value.copy_abs() > MAX_ID or value != value.to_integral_value():
            raise ValueError("Expected a safe integer")
        return int(value)
    if type(value) is int and abs(value) > MAX_ID:
        raise ValueError("Expected a safe integer")
    return value


def _object(pairs):
    result = dict(pairs)
    if len(result) != len(pairs):
        raise ValueError("Ambiguous request")
    return result


def _serialize(data: dict) -> bytes:
    return json.dumps(data, ensure_ascii=False, allow_nan=False, separators=(",", ":")).encode("utf-8")


def receive(line: bytes) -> dict:
    payload = json.loads(
        line.decode("utf-8"),
        object_pairs_hook=_object,
        parse_float=Decimal,
        parse_constant=Decimal,
    )
    if type(payload) is not dict:
        raise ValueError("Expected an object")
    return payload


def run(folder: Path, reader: BinaryIO, writer: BinaryIO) -> None:
    session = None
    while True:
        line = reader.readline(MAX_LINE + 1)
        if not line:
            return
        rid, stop = 0, False
        try:
            if len(line) > MAX_LINE:
                while line and not line.endswith(b"\n"):
                    line = reader.readline(MAX_LINE + 1)
                raise RequestError(413, "请求过大，请缩小导入内容。")
            # Do not accept a command cut short by termination of the parent.
            if not line.endswith(b"\n"):
                return
            message = receive(line)
            number = _integers(message.get("id"))
            if type(number) is not int or not 0 <= number <= MAX_ID:
                raise RequestError(400, "请求编号无效。")
            rid = number
            cmd = message.get("cmd")
            # A bad community import must not lose the request ID: the client
            # correlates errors and can continue to play with the same session.
            body = _integers(message.get("body", {}))
            _serialize(body)  # Reject escaped, unpaired surrogates before saving.
            if (message.keys() - {"id", "cmd", "body"} or type(cmd) is not str
                    or type(body) is not dict):
                raise RequestError(400, "请求格式无效。")
            if cmd == "quit" and not body:
                result, stop = {}, True
            else:
                if session is None:
                    session = ManorApp(folder)
                result = session.handle(cmd, body)
            response = _serialize({"id": rid, "ok": True, "data": result})
        except RequestError as exc:
            response = _serialize({"id": rid, "ok": False, "error": str(exc)})
        except (OSError, sqlite3.Error):
            response = _serialize({"id": rid, "ok": False, "error": "无法读写案卷，请检查权限、空间和其它游戏进程。"})
        except (ValueError, DecimalException, RecursionError):
            response = _serialize({"id": rid, "ok": False, "error": "无法解析请求，请检查输入格式。"})
        except Exception:
            # Never put request bodies or exception strings on stdout/stderr.
            response = _serialize({"id": rid, "ok": False, "error": "本次操作未能确认，请重新读取案卷。"})
        writer.write(response + b"\n")
        writer.flush()
        if stop:
            return


def main() -> int:
    parser = argparse.ArgumentParser(description="乌木庄园原生游戏内核")
    parser.add_argument("--data-dir", type=Path, required=True, help="本机侦探案卷目录")
    args = parser.parse_args()
    try:
        run(args.data_dir, sys.stdin.buffer, sys.stdout.buffer)
    except (BrokenPipeError, OSError):
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
