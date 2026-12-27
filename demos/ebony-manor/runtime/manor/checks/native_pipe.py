"""Pipe-level acceptance for the source companion and the frozen executable.

From runtime/: python -m manor.checks.native_pipe [--exe PATH] [--full]
Temporary archives only. All model-like requests target an in-process fixture.
"""
from __future__ import annotations

import argparse
from collections import Counter
from contextlib import contextmanager
import json
from pathlib import Path
from queue import Empty, Queue
import subprocess
import sys
import tempfile
from threading import Thread

from manor.checks.check_rules import mock_source
from manor.checks.long_qa import final_input, next_command, task_input, validate_public
from manor.checks.routes import EXPECTED, ROUTES
from manor.replay import read_frame, replay

SOURCE = Path(__file__).resolve().parents[2] / "companion.py"
DUMMY = "local-test-only-marker"
PRIVATE = {"audit", "world", "inputs", "series", "plans", "claim_refs", "bound_view", "api_key"}


class Pipe:
    """Send exactly one command at a time and fail loudly on framing errors."""

    def __init__(self, proc):
        self.proc = proc
        self.inbox = Queue()
        self.seq = 0
        self.peak = 0

        def listen():
            while True:
                data = proc.stdout.readline()
                self.inbox.put(data)
                if not data:
                    return

        self.worker = Thread(target=listen, daemon=True)
        self.worker.start()

    def exchange(self, raw):
        self.proc.stdin.write(raw + b"\n")
        self.proc.stdin.flush()
        try:
            line = self.inbox.get(timeout=35)
        except Empty:
            raise AssertionError("Companion pipe stalled") from None
        self.peak = max(self.peak, len(line))
        assert line.endswith(b"\n") and DUMMY.encode() not in line
        reply = json.loads(line.decode("utf-8"))
        assert type(reply.get("ok")) is bool
        if reply["ok"]:
            assert set(reply) == {"id", "ok", "data"}
            assert not (reply["data"].keys() & PRIVATE)
        else:
            assert set(reply) == {"id", "ok", "error"}
        return reply

    def call(self, cmd, *, expect_error=False, **body):
        self.seq += 1
        request = {"id": self.seq, "cmd": cmd, "body": body}
        reply = self.exchange(json.dumps(request, ensure_ascii=False, allow_nan=False).encode("utf-8"))
        assert self.seq == reply["id"]
        assert reply["ok"] != expect_error, (cmd, self.seq, reply.get("error"))
        return reply.get("data")

    def act(self, frame, action, **params):
        assert action in {a["id"] for a in frame["actions"]}
        result = self.call(
            "act", action=action, params=params, request_id=f"a{frame['revision']}",
            run_id=frame["run_id"], revision=frame["revision"],
        )
        assert result["revision"] == frame["revision"] + 1
        if result.get("campaign"):
            validate_public(result)
        return result


@contextmanager
def launch(folder: Path, exe: Path | None):
    command = [str(exe)] if exe else [sys.executable, "-B", "-X", "utf8", str(SOURCE)]
    with subprocess.Popen(
        [*command, "--data-dir", str(folder)], cwd=folder.parent,
        stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
        creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
    ) as proc:
        try:
            pipe = Pipe(proc)
            yield pipe
            pipe.call("quit")
            assert proc.wait(timeout=8) == 0
            pipe.worker.join(timeout=2)
            assert not pipe.worker.is_alive() and pipe.inbox.get_nowait() == b""
            assert not proc.stderr.read()
        finally:
            if proc.poll() is None:
                proc.kill()
                proc.wait(timeout=5)


def inspect_protocol(folder: Path, exe: Path | None) -> None:
    def review(reply):
        reply["guard"] = {"when": {"witness": True}, "then": "compare_scope"}

    with mock_source(extras=True, mutate=review) as peer, launch(folder, exe) as p:
        for raw in (
            b'{"id":1,"cmd":"new","body":{"campaign":true},"cmd":"state"}',
            b'{"id":false,"cmd":"new"}', b'{"id":1.2,"cmd":"new"}', b'{"id":NaN,"cmd":"new"}',
            b'{"id":1,"cmd":"config","body":{"key":"\\ud800"}}', b"\xff", b"x" * 1_050_000,
        ):
            assert not p.exchange(raw)["ok"]
        p.call("new", campaign=True, pack={"format": "manor.chronicle/1", "bad": 1.5}, expect_error=True)
        assert p.call("state")["run_id"] is None
        assert p.call("saves")["saves"] == []
        p.call("config", base_url=peer.base_url, model=peer.model, key=DUMMY, max_calls=1.0, timeout=5.0)
        case = p.call("new", campaign=True, mode="api", timing=True)
        assert case["api_remaining"] == 1 and not peer.calls
        rid = case["run_id"]
        p.call("timing", run_id=rid, revision=0.0, reading_index=1.0,
               client="0123456789abcdef", seq=1.0, durations={"reading": 145.0})
        assert p.call("summary", run_id=rid)["timing_summary"]["total_ms"] == 145
        clock = p.act(case, "visit:clock")
        procedure, = clock["history"][-1]["procedures"]
        assert procedure["source"] == "online" and procedure["review"]["applied"]
        assert clock["api_remaining"] == 0
        status = clock["api_last"]
        assert status["source"] == "online" and status["tokens"] == 744
        assert set(status) == {"source", "tokens", "elapsed_ms", "reason"}
        assert "api_last" not in p.call("review", run_id=rid, revision=0)
        assert clock == p.act(case, "visit:clock")
        assert len(peer.calls) == 1
        p.call("act", run_id=rid, revision=0, action="visit:clock", request_id="late", expect_error=True)
        view = p.act(clock, "solve", answer=task_input(clock))
        resumed = p.act(view, "visit:line")
        assert resumed["history"][-1]["echo"][0]["actor"] == "钢琴家"
        assert resumed["stats"]["fallback"] == 1 and len(peer.calls) == 1
        status = resumed["api_last"]
        assert status["source"] == "fallback" and status["tokens"] is None
        assert "额度" in status["reason"]
        p.call("timing", run_id=rid, revision=resumed["revision"], reading_index=1)
    with launch(folder, exe) as p:
        current = p.call("state")
        assert not current["api_ready"] and current["reading_index"] == 1
        assert "api_last" not in current
        assert current["history"] == resumed["history"]
        original = p.call("review", run_id=rid, revision=0)
        assert not original["actions"] and not original["timing_enabled"]
        child = p.call("fork", run_id=rid, revision=0, request_id="fork")
        assert child["parent_id"] == rid and not child["timing_enabled"]
        assert p.call("load", run_id=rid)["history"] == resumed["history"]
        assert len(p.call("saves")["saves"]) == 2
    data, view = read_frame(folder / "manor.sqlite3", rid)
    assert DUMMY not in json.dumps(data) and replay(data, view).view() == view
    assert "api_last" not in json.dumps([data, view])
    print("PASS: input framing, conditional execution, witness recall, budget fallback, resume, fork, replay.")


def quick(folder: Path, exe: Path | None, pack_dir: Path):
    with launch(folder, exe) as p:
        for name in ("A", "D1", "F8"):
            frame = p.call("new", campaign=False, full=name != "A", community=name == "F8")
            for step in ROUTES[name]:
                frame = p.act(frame, step.action, **step.params)
            assert (frame["ending"]["id"], frame["time"]) == EXPECTED[name]
            replay(*read_frame(folder / "manor.sqlite3", frame["run_id"]))
        pack = json.loads((pack_dir / "snow-letter.json").read_text(encoding="utf-8-sig"))
        frame = p.call("new", full=True, pack=pack)
        frame = p.act(p.act(frame, "move:S"), "search")
        assert any("watermark" in row["id"] for row in frame["actions"])
    print("PASS: compact, estate and community quick cases, accusations, clock, replay, imported pack.")


def complete_campaign(folder: Path, exe: Path | None):
    # Give every folio a precondition. Observe both outcomes during normal play.
    def review(reply):
        if reply["action"].startswith("folio:"):
            reply["guard"] = {"when": {"lights": True, "witness": True}, "then": "compare_scope"}

    reviews = Counter()
    with mock_source(extras=True, mutate=review) as peer, launch(folder, exe) as p:
        p.call("config", base_url=peer.base_url, model=peer.model, key=DUMMY, max_calls=180, timeout=10)
        frame = p.call("new", campaign=True, mode="api")
        for _ in range(450):
            if frame["ending"]:
                break
            cmd = next_command(frame, optional=True)
            params = {}
            if cmd == "solve":
                task = frame["chronicle"]["task"]
                answer = 2 if "@strategy" in task["id"] else task_input(frame, frame["chapter"] == 4)
                params = {"answer": answer}
            elif cmd == "summation":
                params = final_input(frame)
            frame = p.act(frame, cmd, **params)
            assert not frame["chronicle"]["notice"], (cmd, frame["revision"])
            for procedure in frame["history"][-1].get("procedures", []):
                check = procedure["review"]
                assert check["applied"] == all(check["actual"].values())
                reviews["applied" if check["applied"] else "skipped"] += 1
            if cmd == "advance":
                print("chapter", frame["chapter"], "at", frame["revision"], flush=True)
        assert frame["ending"]["id"] == "F7" and len(frame["evidence"]) == 105
        assert frame["stats"]["generated"] == len(peer.calls) == 132
        assert frame["stats"]["fallback"] == 0
        assert reviews["applied"] and reviews["skipped"]
        assert frame["api_remaining"] == 180 - len(peer.calls)
        assert p.call("state") == frame
        peak = p.peak
    with launch(folder, exe) as p:
        result = p.call("state")
        assert not result["api_ready"] and result["ending"] == frame["ending"]
    archived, public = read_frame(folder / "manor.sqlite3", result["run_id"])
    assert replay(archived, public).view() == public
    print("PASS: 8 chapters / 105 clues / 132 loopback calls / final archive re-executed.",
          "reviews", reviews, "peak line bytes", peak)


def main():
    parser = argparse.ArgumentParser(description="Isolated native transport verification. No external API.")
    parser.add_argument("--exe", type=Path, help="Path to packaged ManorKernel.exe")
    parser.add_argument("--full", action="store_true", help="Also complete all eight chapters")
    args = parser.parse_args()
    if not __debug__:
        parser.error("Run without Python optimization so assertions remain active.")
    exe = args.exe.resolve(strict=True) if args.exe else None
    packs = exe.parent / "packs" if exe else SOURCE.parent / "manor/packs"
    with tempfile.TemporaryDirectory(prefix="native-kernel-") as tmp:
        folder = Path(tmp)
        inspect_protocol(folder / "管道 案卷", exe)
        quick(folder / "快案 数据", exe, packs)
        if args.full:
            complete_campaign(folder / "八章 连跑", exe)


if __name__ == "__main__":
    main()
