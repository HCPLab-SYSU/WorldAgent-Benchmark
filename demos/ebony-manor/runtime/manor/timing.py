"""Optional local playtime aggregates, separate from bookmarks and the game.

No input events, URLs, identifiers of evidence, private notes, narrative, wall
timestamps, model payloads or remote services are involved in these counters.
"""

from __future__ import annotations

from hashlib import sha256
import json
import re


CATEGORIES = ("scene", "reading", "puzzle", "exploration")
CHAPTER_COUNT = 8
MAX_FRAGMENT_MS = 30_000
SCHEMA = """
CREATE TABLE IF NOT EXISTS reading_position (
    run_id TEXT NOT NULL,
    revision INTEGER NOT NULL,
    chapter INTEGER NOT NULL,
    beat_count INTEGER NOT NULL,
    cursor INTEGER,
    PRIMARY KEY(run_id,revision),
    FOREIGN KEY (run_id,revision) REFERENCES frame(run_id,revision)
);
CREATE TABLE IF NOT EXISTS playtime (
    run_id TEXT PRIMARY KEY REFERENCES run(id),
    -- Eight rows of four counters in milliseconds.
    counters TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS playtime_delivery (
    run_id TEXT NOT NULL REFERENCES playtime(run_id) ON DELETE CASCADE,
    client_hash BLOB NOT NULL,
    seq INTEGER NOT NULL,
    PRIMARY KEY(run_id,client_hash)
);
"""


def register(db, run_id, view, opt_in=False):
    """Every campaign can resume a sentence. Only an opted-in new root has a clock."""
    if not view.get("campaign"):
        return
    db.execute(
        "INSERT INTO reading_position VALUES(?,?,?,?,NULL)",
        (
            run_id,
            view["revision"],
            view["chapter"],
            len(view["chronicle"].get("beats", [])),
        ),
    )
    if opt_in and view["revision"] == 0:
        counters = [[0] * len(CATEGORIES) for _ in range(CHAPTER_COUNT)]
        db.execute("INSERT INTO playtime VALUES(?,?)", (run_id, json.dumps(counters)))


def fork(db, source, child, revision):
    """Branching copies sentence bookmarks, never consent or accumulated time."""
    db.execute(
        "INSERT INTO reading_position SELECT ?,revision,chapter,beat_count,cursor "
        "FROM reading_position WHERE run_id=? AND revision<=?",
        (child, source, revision),
    )


def _totals(db, run_id):
    row = db.execute("SELECT counters FROM playtime WHERE run_id=?", (run_id,)).fetchone()
    return json.loads(row[0]) if row else None


def summary(totals):
    if totals is None:
        return None
    chapters = [
        {"chapter": i, "total_ms": sum(values), **dict(zip(CATEGORIES, values))}
        for i, values in enumerate(totals, 1)
    ]
    return {
        "format": "manor.playtime/1",
        "unit": "ms",
        "total_ms": sum(row["total_ms"] for row in chapters),
        "chapters": chapters,
    }


def decorate(db, projection):
    if projection.get("campaign"):
        run_id = projection["run_id"]
        position = db.execute(
            "SELECT p.cursor, a.run_id IS NOT NULL AS current FROM reading_position p "
            "JOIN run r ON r.id=p.run_id "
            "LEFT JOIN active a ON a.run_id=p.run_id AND p.revision=r.revision "
            "WHERE p.run_id=? AND p.revision=?",
            (run_id, projection["revision"]),
        ).fetchone()
        # A retry of a historical receipt must not expose later chapter activity.
        current = position and position[1] and not projection.get("reviewing")
        totals = _totals(db, run_id) if current else None
        projection.update(
            reading_index=position[0] if position else None,
            timing_enabled=totals is not None,
            timing_summary=summary(totals),
        )
    return projection


def request(db, command, body):
    # Import here so the schema can be installed together with the save store.
    from .storage import RequestError

    run_id = body["run_id"]
    if not db.execute("SELECT 1 FROM active WHERE run_id=?", (run_id,)).fetchone():
        raise RequestError(409, "案卷已经切换，请重新读取存档。")
    if command == "summary":
        return {"timing_summary": summary(_totals(db, run_id))}
    if command == "forget":
        db.execute("DELETE FROM playtime WHERE run_id=?", (run_id,))
        return {"timing_enabled": False, "timing_summary": None}

    revision = body["revision"]
    position = db.execute(
        "SELECT p.chapter,p.beat_count,p.cursor FROM reading_position p "
        "JOIN run r ON r.id=p.run_id AND p.revision=r.revision "
        "WHERE p.run_id=? AND p.revision=?",
        (run_id, revision),
    ).fetchone()
    if not position:
        raise RequestError(409, "案卷或进度已经改变。")
    chapter, count, cursor = position
    index = body.get("reading_index")
    if "reading_index" in body:
        # -1 is the chapter card, 0 the first line, count the completed reel.
        if type(index) is not int or not -1 <= index <= count:
            raise RequestError(400, "阅读位置无效。")
    totals = _totals(db, run_id)
    accepted = True
    if "durations" in body:
        if totals is None:
            raise RequestError(409, "此案卷未启用本地计时。")
        client, seq, values = body.get("client"), body.get("seq"), body["durations"]
        if (not isinstance(client, str) or not re.fullmatch(r"[0-9a-f-]{16,64}", client)
                or type(seq) is not int or not 1 <= seq < 2**53
                or not isinstance(values, dict) or not values
                or values.keys() - set(CATEGORIES)
                or any(type(v) is not int or v < 0 for v in values.values())
                or not 0 < sum(values.values()) <= MAX_FRAGMENT_MS):
            raise RequestError(400, "本地计时片段无效。")
        accepted = db.execute(
            "INSERT INTO playtime_delivery VALUES(?,?,?) ON CONFLICT(run_id,client_hash) "
            "DO UPDATE SET seq=excluded.seq WHERE seq<excluded.seq",
            (run_id, sha256(client.encode("ascii")).digest(), seq),
        ).rowcount
        if accepted:
            for i, kind in enumerate(CATEGORIES):
                totals[chapter - 1][i] += values.get(kind, 0)
            db.execute("UPDATE playtime SET counters=? WHERE run_id=?",
                       (json.dumps(totals), run_id))
    # A stale or duplicated delivery has no effect, including on its bookmark.
    if accepted and index is not None and (cursor is None or index > cursor):
        db.execute("UPDATE reading_position SET cursor=? WHERE run_id=? AND revision=?",
                   (index, run_id, revision))
    return {"timing_enabled": totals is not None, "timing_summary": summary(totals)}
