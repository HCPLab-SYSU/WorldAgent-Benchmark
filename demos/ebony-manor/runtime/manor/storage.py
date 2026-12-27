"""Local save log. Only Game.view() is returned to the native renderer.

Each request uses its own SQLite connection. BEGIN IMMEDIATE serializes action
admission across game instances sharing a save directory.
WAL readers can still see the last committed state during a provider call.
"""

from __future__ import annotations

from contextlib import contextmanager
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sqlite3
from typing import Any, Callable, Iterator
from uuid import uuid4
import zlib

from . import timing


class RequestError(Exception):
    """A deliberately public message. Never include an untrusted request body."""

    def __init__(self, status: int, message: str):
        super().__init__(message)
        self.status = status


SCHEMA = """
CREATE TABLE IF NOT EXISTS run (
    id TEXT PRIMARY KEY,
    parent_id TEXT REFERENCES run(id),
    fork_revision INTEGER,
    mode TEXT NOT NULL CHECK (mode IN ('offline', 'api')),
    revision INTEGER NOT NULL,
    updated TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS checkpoint (
    id INTEGER PRIMARY KEY,
    revision INTEGER NOT NULL,
    mode TEXT NOT NULL,
    summary TEXT NOT NULL,
    contents BLOB NOT NULL,
    digest BLOB NOT NULL
);
CREATE TABLE IF NOT EXISTS frame (
    run_id TEXT NOT NULL REFERENCES run(id),
    revision INTEGER NOT NULL,
    checkpoint_id INTEGER NOT NULL REFERENCES checkpoint(id),
    PRIMARY KEY (run_id, revision)
);
-- Only new campaign frames use the append-only suffix store. Quick cases
-- and their archived snapshots keep the v2.2 format verbatim.
CREATE TABLE IF NOT EXISTS chapter_events (
    checkpoint_id INTEGER PRIMARY KEY REFERENCES checkpoint(id),
    body BLOB NOT NULL,
    chain BLOB NOT NULL
);
CREATE TABLE IF NOT EXISTS receipt (
    scope TEXT NOT NULL,
    request_id TEXT NOT NULL,
    fingerprint BLOB NOT NULL,
    result_id TEXT NOT NULL,
    result_revision INTEGER NOT NULL,
    mode TEXT NOT NULL,
    PRIMARY KEY (scope, request_id),
    FOREIGN KEY (result_id, result_revision) REFERENCES frame(run_id, revision)
);
CREATE TABLE IF NOT EXISTS active (
    singleton INTEGER PRIMARY KEY CHECK (singleton=1),
    run_id TEXT NOT NULL REFERENCES run(id)
);
-- Private hypotheses belong only to the player, never to a model or the kernel.
CREATE TABLE IF NOT EXISTS notebook (
    id INTEGER PRIMARY KEY,
    run_id TEXT NOT NULL,
    revision INTEGER NOT NULL,
    entries TEXT NOT NULL,
    FOREIGN KEY (run_id, revision) REFERENCES frame(run_id, revision)
);
CREATE INDEX IF NOT EXISTS notebook_by_run ON notebook(run_id, revision, id);
CREATE TABLE IF NOT EXISTS receipt_notes (
    scope TEXT NOT NULL,
    request_id TEXT NOT NULL,
    notebook_id INTEGER NOT NULL REFERENCES notebook(id),
    PRIMARY KEY (scope, request_id),
    FOREIGN KEY (scope, request_id) REFERENCES receipt(scope, request_id)
);
PRAGMA user_version=1;
"""


def _now() -> str:
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def _json(data: Any) -> str:
    return json.dumps(data, ensure_ascii=False, allow_nan=False, separators=(",", ":"))


_APPEND_ONLY = {
    "game": ("history", "nodes", "links", "inputs", "audit", "evidence"),
    "view": ("history", "nodes", "links", "evidence"),
}


def _pack_campaign(db, run_id, payload, previous):
    """Keep bounded state in the checkpoint and the new log entries only once.

    Chain digests bind the ordered immutable prefixes even after a fork.
    Replacing a field that changed its historical prefix is supported for
    displays that reveal a newly observed detail about an earlier event.
    """
    chain = b""
    if previous:
        chain_row = db.execute(
            "SELECT c.chain FROM frame f JOIN chapter_events c ON c.checkpoint_id=f.checkpoint_id "
            "WHERE f.run_id=? AND f.revision=?",
            (run_id, previous["view"]["revision"]),
        ).fetchone()
        if chain_row is None:
            raise RequestError(409, "长篇记录不完整，无法继续写入。")
        chain = chain_row[0]
    changes = {}
    for scope, fields in _APPEND_ONLY.items():
        for name in fields:
            values = payload[scope].get(name)
            if not isinstance(values, list):
                continue
            old = previous[scope].get(name) if previous else None
            size = len(old) if isinstance(old, list) and values[:len(old)] == old else 0
            if not size or len(values) != size:
                changes[f"{scope}.{name}"] = [size, values[size:]]
            del payload[scope][name]
    body = zlib.compress(_json(changes).encode("utf-8"), 3)
    digest = hashlib.sha256(chain + body).digest()
    payload["series"] = digest.hex()
    return body, digest


def _unpack_campaign(db, run_id, revision, payload):
    seq = db.execute(
        "SELECT f.revision,c.body,c.chain FROM frame f JOIN chapter_events c ON c.checkpoint_id=f.checkpoint_id "
        "WHERE f.run_id=? AND f.revision<=? ORDER BY f.revision", (run_id, revision)
    )
    chain = b""
    expected = 0
    for number, body, digest in seq:
        if number != expected:
            raise ValueError("nonconsecutive record")
        chain = hashlib.sha256(chain + body).digest()
        if digest != chain:
            raise ValueError("invalid event chain")
        expected += 1
        for path, (offset, entries) in json.loads(zlib.decompress(body)).items():
            scope, name = path.split(".")
            if name not in _APPEND_ONLY[scope]:
                raise ValueError("invalid record")
            if offset == 0:
                payload[scope][name] = entries
            elif len(payload[scope][name]) == offset:
                payload[scope][name].extend(entries)
            else:
                raise ValueError("invalid history offset")
    if expected != revision + 1 or chain.hex() != payload["series"]:
        raise ValueError("mismatched prefix")


class SaveStore:
    def __init__(self, data_dir: Path, game_cls: Any):
        self.game_cls = game_cls
        self.path = Path(data_dir) / "manor.sqlite3"
        self.path.parent.mkdir(parents=True, exist_ok=True)
        with self._db(setup=True) as db:
            if db.execute("PRAGMA user_version").fetchone()[0] not in (0, 1):
                raise RequestError(409, "此存档由其他版本创建，已保留原文件。")
            db.execute("PRAGMA journal_mode=WAL")
            db.executescript(SCHEMA + timing.SCHEMA)

    @contextmanager
    def _db(self, *, write: bool = False, setup: bool = False) -> Iterator[sqlite3.Connection]:
        db = sqlite3.connect(self.path, isolation_level=None, timeout=15)
        db.row_factory = sqlite3.Row
        try:
            db.execute("PRAGMA foreign_keys=ON")
            db.execute("PRAGMA synchronous=FULL")
            # A read spans several tables. Keep run, cursor and optional
            # counters in one snapshot even while another session switches saves.
            if not setup:
                db.execute("BEGIN IMMEDIATE" if write else "BEGIN")
            with db:
                yield db
        finally:
            db.close()

    @staticmethod
    def _run(db, run_id):
        row = db.execute("SELECT * FROM run WHERE id=?", (run_id,)).fetchone()
        if not row:
            raise RequestError(404, "没有找到这份存档。")
        return row

    @staticmethod
    def _frame(db, run_id, revision):
        row = db.execute(
            "SELECT c.* FROM frame AS f JOIN checkpoint AS c ON c.id=f.checkpoint_id "
            "WHERE f.run_id=? AND f.revision=?",
            (run_id, revision),
        ).fetchone()
        if not row:
            raise RequestError(404, "没有找到这一刻的存档。")
        if row["revision"] != revision or hashlib.sha256(row["contents"]).digest() != row["digest"]:
            raise RequestError(409, "这条记录未通过完整性检查，原档已保留。请从更早的节点重查。")
        try:
            data = json.loads(zlib.decompress(row["contents"]))
            if "series" in data:
                _unpack_campaign(db, run_id, revision, data)
            if data["view"]["revision"] != revision or not isinstance(data["game"], dict):
                raise ValueError
        except (ValueError, KeyError, TypeError, zlib.error) as exc:
            raise RequestError(409, "存档内容不可读，已保留原档。") from exc
        return data["game"], data["view"], row["mode"]

    def _restore(self, data, revision):
        try:
            game = self.game_cls.restore(data)
            if game.revision != revision:
                raise ValueError
        except (ValueError, KeyError, TypeError) as exc:
            raise RequestError(409, "存档与游戏版本不兼容，已保留原档。") from exc
        return game

    @staticmethod
    def _attach(view, run, notebook, mode=None):
        return {
            **view,
            "notes": json.loads(notebook["entries"]) if notebook else [],
            "run_id": run["id"],
            "parent_id": run["parent_id"],
            "fork_revision": run["fork_revision"],
            "mode": mode or run["mode"],
        }

    @staticmethod
    def _notes(db, run_id, revision):
        return db.execute(
            "SELECT id,entries FROM notebook WHERE run_id=? AND revision<=? "
            "ORDER BY revision DESC,id DESC LIMIT 1", (run_id, revision)
        ).fetchone()

    def _change_notes(self, db, run_id, revision, view, notes):
        if view["ending"]:
            raise RequestError(409, "结案后只能回看记录。")
        row = self._notes(db, run_id, revision)
        current = json.loads(row["entries"]) if row else []
        if notes == current:
            return
        # A single addition or removal against the same list; no retroactive
        # edits, invented evidence, or lost notes from another session.
        if len(notes) == len(current) + 1 and notes[1:] == current:
            new = notes[0]
            ids = {item["id"] for item in view.get("evidence", [])}
            if (new["at"] != revision or new["from"] == new["to"]
                    or not {new["from"], new["to"]} <= ids):
                raise RequestError(422, "只能关联本局已经取得的两份不同材料。")
        elif not (len(current) == len(notes) + 1 and any(
            current[:i] + current[i + 1:] == notes for i in range(len(current))
        )):
            raise RequestError(409, "手记已有变化，请重新读取存档。")
        db.execute("INSERT INTO notebook(run_id,revision,entries) VALUES(?,?,?)",
                   (run_id, revision, _json(notes)))
        db.execute("UPDATE run SET updated=? WHERE id=?", (_now(), run_id))

    def _save(self, db, run_id, game, mode, previous=None, opt_in=False):
        view = game.view()
        if view["revision"] != game.revision:
            raise RuntimeError("Unexpected projection revision")
        summary = {k: view[k] for k in ("time", "room", "ending", "community")}
        summary["full"] = view.get("full", False)
        summary["campaign"] = view.get("campaign", False)
        summary["chapter"] = view.get("chapter", 1)
        if summary["campaign"] and view.get("pack"):
            summary["pack"]=view["pack"]
        payload = {"game": dict(game.dump()), "view": dict(view)}
        suffix = None
        if summary["campaign"]:
            suffix = _pack_campaign(db, run_id, payload, previous)
        data = zlib.compress(_json(payload).encode("utf-8"), 3)
        snapshot = db.execute(
            "INSERT INTO checkpoint(revision,mode,summary,contents,digest) VALUES(?,?,?,?,?)",
            (game.revision, mode, _json(summary), data, hashlib.sha256(data).digest()),
        ).lastrowid
        if suffix:
            db.execute("INSERT INTO chapter_events VALUES(?,?,?)", (snapshot, *suffix))
        db.execute("INSERT INTO frame VALUES(?,?,?)", (run_id, game.revision, snapshot))
        timing.register(db, run_id, view, opt_in)
        db.execute("UPDATE run SET revision=?,updated=? WHERE id=?", (game.revision, _now(), run_id))
        return view

    def state(self):
        with self._db() as db:
            run = db.execute("SELECT r.* FROM run r JOIN active a ON r.id=a.run_id").fetchone()
            if not run:
                return {"run_id": None}
            _, view, _ = self._frame(db, run["id"], run["revision"])
            return timing.decorate(db, self._attach(view, run, self._notes(db, run["id"], run["revision"])))

    def saves(self):
        with self._db() as db:
            rows = db.execute(
                "SELECT r.id AS run_id,r.parent_id,r.fork_revision,r.mode,r.revision,r.updated,c.summary, "
                "p.cursor AS reading_index,t.run_id IS NOT NULL AS timing_enabled "
                "FROM run r JOIN frame f ON f.run_id=r.id AND f.revision=r.revision "
                "JOIN checkpoint c ON c.id=f.checkpoint_id "
                "LEFT JOIN reading_position p ON p.run_id=r.id AND p.revision=r.revision "
                "LEFT JOIN playtime t ON t.run_id=r.id ORDER BY r.updated DESC, r.id"
            )
            return {"saves": [
                {"full": False, "campaign": False, "chapter": 1,
                 **{k: row[k] for k in row.keys() if k != "summary"},
                 **json.loads(row["summary"]), "timing_enabled": bool(row["timing_enabled"])}
                for row in rows
            ]}

    def review(self, run_id, revision):
        with self._db() as db:
            run = self._run(db, run_id)
            _, view, mode = self._frame(db, run_id, revision)
            notes = self._notes(db, run_id, revision)
            return timing.decorate(
                db, {**self._attach(view, run, notes, mode), "reviewing": True, "actions": []}
            )

    def timing_request(self, command, payload):
        with self._db(write=command != "summary") as db:
            return timing.request(db, command, payload)

    def change(self, command: str, payload: dict, provider: Callable[[str], Any]) -> dict:
        """Mutate only on a fresh, admitted request. No provider/config data in receipts."""
        scope = payload.get("run_id", "")
        request_id = payload.get("request_id")
        fingerprint = hashlib.sha256(
            json.dumps([command, payload], sort_keys=True, allow_nan=False).encode()
        ).digest()
        with self._db(write=True) as db:
            if request_id:
                receipt = db.execute("SELECT * FROM receipt WHERE scope=? AND request_id=?",
                                     (scope, request_id)).fetchone()
                if receipt:
                    if receipt["fingerprint"] != fingerprint:
                        raise RequestError(409, "重复请求的内容不一致，请重新读取存档。")
                    run = self._run(db, receipt["result_id"])
                    _, view, _ = self._frame(db, run["id"], receipt["result_revision"])
                    notes = db.execute(
                        "SELECT entries FROM receipt_notes AS r JOIN notebook AS n ON n.id=r.notebook_id "
                        "WHERE r.scope=? AND r.request_id=?", (scope, request_id)
                    ).fetchone()
                    return timing.decorate(db, self._attach(view, run, notes, receipt["mode"]))

            if command == "new":
                if payload.get("campaign"):
                    if payload.get("community") or ("pack" in payload and not isinstance(payload["pack"], dict)):
                        raise RequestError(400, "雪夜长卷请使用长篇社区故事包。")
                    options = {"campaign": True}
                    if "pack" in payload:
                        options["pack"] = payload["pack"]
                else:
                    options = {"community": payload.get("community", False)}
                    if payload.get("full"):
                        options["full"] = True
                    if "pack" in payload:
                        options["pack"] = payload["pack"]
                try:
                    game = self.game_cls.new(**options)
                except ValueError as exc:
                    raise RequestError(422, str(exc)) from exc
                run_id = uuid4().hex
                mode = payload.get("mode", "offline")
                db.execute("INSERT INTO run VALUES(?,NULL,NULL,?,?,?)",
                           (run_id, mode, game.revision, _now()))
                view = self._save(db, run_id, game, mode, opt_in=payload.get("timing") is True)
            else:
                run_id = scope
                run = self._run(db, run_id)
                if command in ("act", "mode", "notes") and not db.execute(
                    "SELECT 1 FROM active WHERE run_id=?", (run_id,)
                ).fetchone():
                    raise RequestError(409, "已经切换案卷，请先重新载入这份存档。")
                rev = payload.get("revision", run["revision"])
                if command != "fork" and rev != run["revision"]:
                    raise RequestError(409, "当前进度已有变化，请重新读取存档。")
                data, view, _ = self._frame(db, run_id, rev)
                game = self._restore(data, rev)
                if command == "act":
                    if view["ending"]:
                        raise RequestError(409, "本局已经结案，请从结案前的节点重查。")
                    try:
                        game.act(payload["action"], payload.get("params", {}), provider(run["mode"]))
                    except ValueError as exc:
                        raise RequestError(422, str(exc)) from exc
                    if game.revision != rev + 1:
                        raise RuntimeError("Action did not produce one revision")
                    view = self._save(db, run_id, game, run["mode"],
                                      {"game": data, "view": view})
                elif command == "fork":
                    if view["ending"]:
                        raise RequestError(409, "请从结案前的节点重查。")
                    run_id = uuid4().hex
                    db.execute("INSERT INTO run VALUES(?,?,?,?,?,?)",
                               (run_id, scope, rev, run["mode"], rev, _now()))
                    # Share immutable prefix, never copy subsequent actions or request IDs.
                    db.execute("INSERT INTO frame SELECT ?,revision,checkpoint_id FROM frame "
                               "WHERE run_id=? AND revision<=?", (run_id, scope, rev))
                    timing.fork(db, scope, run_id, rev)
                    db.execute(
                        "INSERT INTO notebook(run_id,revision,entries) SELECT ?,revision,entries "
                        "FROM notebook WHERE id IN (SELECT MAX(id) FROM notebook "
                        "WHERE run_id=? AND revision<=? GROUP BY revision)", (run_id, scope, rev)
                    )
                elif command == "notes":
                    self._change_notes(db, run_id, rev, view, payload["notes"])
                elif command == "mode":
                    db.execute("UPDATE run SET mode=?,updated=? WHERE id=?",
                               (payload["mode"], _now(), run_id))
                elif command == "load":
                    db.execute("UPDATE run SET updated=? WHERE id=?", (_now(), run_id))
                else:
                    raise RequestError(404, "未知存档操作。")

            run = self._run(db, run_id)
            notes = self._notes(db, run_id, run["revision"])
            db.execute("INSERT INTO active VALUES(1,?) ON CONFLICT(singleton) "
                       "DO UPDATE SET run_id=excluded.run_id", (run_id,))
            if request_id:
                db.execute("INSERT INTO receipt VALUES(?,?,?,?,?,?)",
                           (scope, request_id, fingerprint, run_id, run["revision"], run["mode"]))
                if notes:
                    db.execute("INSERT INTO receipt_notes VALUES(?,?,?)", (scope, request_id, notes["id"]))
            return timing.decorate(db, self._attach(view, run, notes))
