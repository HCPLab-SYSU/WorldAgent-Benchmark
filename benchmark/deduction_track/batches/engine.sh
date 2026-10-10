#!/usr/bin/env bash
# Mode-B batch engine: invoked by paos-run.sh / dsh-run.sh after they inject
# WORLDAGENT_BATCH_HARNESS; can also run directly (default dsh).
# The task file carries every default (output_root/api_config/concurrency/episode/tasks
# + the matching harness section {image,version}; paths resolve relative to the file's
# directory); CLI flags override for this run only. Model and limits come from the
# matching harness section of the file api_config points to.
# Task entry {case, mode, protocol?}: mode = information regime open/naming; protocol
# = m1 (pure deduction, no feedback) / m2 (closed loop, default). Each episode =
# harness_prepare generates the container files -> m{1,2}_mcp_server starts the
# episode -> the container finishes -> the server stops; batch artifacts land in
# output_root/batch_<stamp>/fold_<i>/<case>_<mode>_<protocol>[_host]/, and the
# summary (per-task [= case x regime x protocol] mean/variance + overall) is written
# to summary.json. A new batch also freezes batch.json (task table/concurrency/limits/
# image and model) for --resume verification.
# Optional top-level experiment_arm (default empty = legacy): sanitized into batch.json
# and into each episode's run-id and log name, so baseline and prediction legs sharing
# case/mode/fold never collide on compose project names; --resume requires the current
# experiment_arm to match the batch's frozen value, otherwise it refuses (no arm mixing).
# --resume <batch dir>: fill-in mode — rerun only episodes missing report.json (old
# episode and host dirs are renamed *.stale-<stamp> as evidence, since transcript.jsonl
# is append-only); config and task scope follow the batch's frozen api_config.json /
# batch.json, and summary.json is recomputed over all episodes when done; concurrency
# follows the task file (--concurrency can override).
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
exec "${WORLDAGENT_PYTHON:-python}" -B - "$here" "$@" <<'PY'
from __future__ import annotations

import argparse
import concurrent.futures
import json
import os
import re
import secrets
import signal
import socket
import statistics
import subprocess
import sys
import threading
import time
from collections import Counter, deque
from pathlib import Path
from urllib import request, error

HERE = Path(sys.argv[1]).resolve()          # benchmark/deduction_track/batches
REPO = HERE.parents[2]                    # repository root
DEDUCTION_ROOT = REPO / "benchmark" / "deduction_track"
HARNESS = os.environ.get("WORLDAGENT_BATCH_HARNESS", "dsh")
STOP = threading.Event()


class Interrupted(Exception):
    pass
VALID_CASES = {"maplebrook", "ashspring", "orbit", "manor", "siege", "spy"}
M2_METRICS = ("interval.field_f1", "interval.fired_f1", "interval.coverage",
              "lookahead.field_f1", "counterfactual.field_f1")
M1_METRICS = ("field_f1", "fired_f1", "outcome_id_match", "outcome_time_match")
TASK_KEYS = {"output_root", "api_config", "concurrency", "episode", "tasks"}
TASK_OPTIONAL_KEYS = {"experiment_arm"}       # optional, default empty = legacy
HARNESS_KEYS = {"dsh", "paos"}
MAX_ARM_LENGTH = 24       # arm cap after sanitizing: headroom within the 63-char compose project-name limit


def sanitize_arm(value):
    """Normalize experiment_arm into a compose/filename-safe lowercase identifier; empty means legacy."""
    return re.sub(r"[^A-Za-z0-9_-]+", "-", value).strip("-_").lower()


def load_settings(path):
    """Load the Mode-B task file; paths resolve relative to the file, field checks follow the Mode-A style."""
    path = Path(path).resolve()
    value = read_json(path)
    require(HARNESS in HARNESS_KEYS, "unknown harness (choose dsh/paos)")
    require(isinstance(value, dict)
            and TASK_KEYS <= set(value) <= TASK_KEYS | HARNESS_KEYS | TASK_OPTIONAL_KEYS,
            "task file top-level fields are incorrect")
    raw_arm = value.get("experiment_arm", "")
    require(isinstance(raw_arm, str), "experiment_arm must be a string")
    arm = sanitize_arm(raw_arm)
    require(not (raw_arm.strip() and not arm),
            "experiment_arm is empty after sanitizing; use only letters/digits/_/-")
    require(len(arm) <= MAX_ARM_LENGTH,
            "experiment_arm too long (at most %d characters after sanitizing)" % MAX_ARM_LENGTH)
    value["experiment_arm"] = arm
    block = value.get(HARNESS)
    require(isinstance(block, dict) and set(block) == {"image", "version"},
            "task file missing the %s section (needs image, version)" % HARNESS)
    for key in ("output_root", "api_config"):
        require(isinstance(value[key], str) and value[key].strip(), "%s must not be empty" % key)
        value[key] = str((path.parent / value[key]).resolve())
    concurrency = value["concurrency"]
    require(set(concurrency) == {"max_active", "port_start"}, "concurrency must contain max_active and port_start")
    require(type(concurrency["max_active"]) is int and 1 <= concurrency["max_active"] <= 10,
            "concurrency.max_active takes 1-10")
    port_start = concurrency["port_start"]
    require(type(port_start) is int and 1024 <= port_start <= 65535 - concurrency["max_active"],
            "concurrency.port_start must leave room for the concurrent ports")
    episode = value["episode"]
    require(set(episode) == {"folds", "max_steps", "server_startup_timeout_seconds"},
            "episode must contain folds, max_steps and server_startup_timeout_seconds")
    for key in ("folds", "max_steps", "server_startup_timeout_seconds"):
        require(type(episode[key]) is int and episode[key] > 0, "episode.%s must be a positive integer" % key)
    require(isinstance(value["tasks"], list) and bool(value["tasks"]), "tasks must not be empty")
    seen = set()
    for task in value["tasks"]:
        require(isinstance(task, dict)
                and set(task) in ({"case", "mode"}, {"case", "mode", "protocol"}),
                "each task sets only case and mode (optional protocol=m1/m2, default m2)")
        require(task["case"] in VALID_CASES,
                "unknown case %s (choose from %s)" % (task["case"], ", ".join(sorted(VALID_CASES))))
        require(task["mode"] in {"open", "naming"}, "mode accepts only open/naming")
        task.setdefault("protocol", "m2")
        require(task["protocol"] in {"m1", "m2"}, "protocol accepts only m1/m2")
        name = task_name(task)
        require(name not in seen, "duplicate task: %s" % name)
        seen.add(name)
    return value


def task_name(task):
    return "%s_%s_%s" % (task["case"], task["mode"], task["protocol"])


def run_identity(index, task, arm):
    """Per-episode run-id: fold/mode/protocol plus experiment_arm, used as the compose
    project-name suffix. Different arms of one case/mode/fold get different project
    names, so containers never evict each other."""
    label = "f%d-%s-%s" % (index, task["mode"], task["protocol"])
    return "%s-%s" % (label, arm) if arm else label


def log_stem(task, arm, index):
    """Episode log name (without .log): with an arm it separates the two legs so logs never mix."""
    name = task_name(task)
    return "%s_%s_f%d" % (name, arm, index) if arm else "%s_f%d" % (name, index)


def task_from_name(name):
    """Recover a task entry from an episode dir name <case>_<mode>_<protocol>; None for invalid/legacy dirs."""
    parts = name.split("_")
    if len(parts) != 3:
        return None
    case, mode, protocol = parts
    if case not in VALID_CASES or mode not in {"open", "naming"} or protocol not in {"m1", "m2"}:
        return None
    return {"case": case, "mode": mode, "protocol": protocol}


def scan_batch(batch_root):
    """Scan a batch dir and rebuild {fold: {episode: {task, run_dir, host_dir, report}}} for fill-in."""
    folds = {}
    for fold_dir in sorted(batch_root.glob("fold_*")):
        suffix = fold_dir.name[len("fold_"):]
        require(suffix.isdigit(), "batch dir contains an invalid fold dir: %s" % fold_dir.name)
        entries = {}
        for child in sorted(fold_dir.iterdir()):
            if not child.is_dir() or child.name.endswith("_host"):
                continue
            task = task_from_name(child.name)
            if task is None:
                continue                      # evidence dirs like *.stale-* stay out of the fill-in scope
            host_dir = fold_dir / (child.name + "_host")
            report = None
            report_path = host_dir / "report.json"
            if report_path.is_file():
                try:
                    report = read_json(report_path)
                except (OSError, json.JSONDecodeError):
                    report = None             # a broken report counts as missing
            entries[child.name] = {"task": task, "run_dir": child,
                                   "host_dir": host_dir, "report": report}
        folds[int(suffix)] = entries
    return folds


def require(ok, message):
    if not ok:
        raise SystemExit("batch rejected: %s" % message)


def read_json(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def stop_process(process):
    if process is None:
        return
    try:
        os.killpg(process.pid, signal.SIGTERM)
    except ProcessLookupError:
        return
    try:
        process.wait(timeout=8)
    except subprocess.TimeoutExpired:
        pass
    try:
        os.killpg(process.pid, signal.SIGKILL)
    except ProcessLookupError:
        pass
    process.wait()


def wait_server(process, port, token, timeout=60):
    deadline = time.monotonic() + timeout
    opener = request.build_opener(request.ProxyHandler({}))
    while time.monotonic() < deadline:
        if STOP.is_set():
            raise Interrupted("interrupted")
        require(process.poll() is None, "m2_mcp_server failed to start; check the service log")
        probe = request.Request("http://127.0.0.1:%d/mcp" % port,
                                headers={"Authorization": "Bearer " + token,
                                         "Accept": "application/json"})
        try:
            with opener.open(probe, timeout=1) as response:
                code = response.status
        except error.HTTPError as exc:
            code = exc.code
            exc.close()
        except (error.URLError, TimeoutError, OSError):
            time.sleep(0.25)
            continue
        if code in {200, 400, 405, 406}:
            return
        if code == 401:
            raise SystemExit("port %d is taken by another authenticated service" % port)
        time.sleep(0.25)
    raise SystemExit("timed out waiting for m2_mcp_server (port %d)" % port)


def metric(report, dotted):
    node = report
    for part in dotted.split("."):
        node = node.get(part) if isinstance(node, dict) else None
        if node is None:
            return None
    return float(node)


def metrics_of(protocol):
    return M1_METRICS if protocol == "m1" else M2_METRICS


def outcome_of(report):
    b1 = report.get("b1") or {}
    if b1:
        return b1.get("outcome")
    return (report.get("actual_outcome") or {}).get("id")


def run_one(task, fold_dir, args, harness_cfg, env_base, log_dir, index, port):
    case, mode, protocol = task["case"], task["mode"], task["protocol"]
    name = task_name(task)
    arm = args.experiment_arm
    run_dir = fold_dir / name
    host_dir = fold_dir / (name + "_host")
    token = secrets.token_hex(32)
    env = dict(env_base)
    env["CASE"] = case
    env["WORLDAGENT_RUNNER_TOKEN"] = token
    log = log_dir / (log_stem(task, arm, index) + ".log")
    with log.open("a", encoding="utf-8") as stream:
        stream.write("\n=== fold %d %s/%s/%s arm=%s port=%d ===\n"
                     % (index, case, mode, protocol, arm or "(legacy)", port))
        stream.flush()
        prepare = subprocess.run(
            [sys.executable, "-B", "agents/harness_prepare.py", str(run_dir),
             "--harness", HARNESS, "--config", harness_cfg["config_path"],
             "--mode", mode, "--protocol", protocol, "--port", str(port),
             "--image", harness_cfg["image"],
             # run-id must contain mode+protocol: compose project name =
             # deduction-<case>-<run-id>, and the legs of one case/fold would fight over
             # the same container name. A non-empty arm adds one more segment so the
             # baseline and prediction legs can also run in parallel without colliding.
             "--run-id", run_identity(index, task, arm)],
            cwd=DEDUCTION_ROOT, env=env, stdout=stream, stderr=subprocess.STDOUT)
        require(prepare.returncode == 0, "prepare failed: %s (log %s)" % (run_dir, log))
        server_script = ("drivers/m1_mcp_server.py" if protocol == "m1"
                         else "drivers/m2_mcp_server.py")
        server_args = [sys.executable, "-B", server_script, str(host_dir),
                       "--mode", mode, "--port", str(port),
                       "--harness", HARNESS, "--harness-version", harness_cfg["version"],
                       "--model", harness_cfg["model"], "--provider", harness_cfg["provider"]]
        if protocol == "m2":
            server_args += ["--max-steps", str(args.max_steps)]
        server = subprocess.Popen(
            server_args,
            cwd=DEDUCTION_ROOT, env=env, stdout=stream, stderr=subprocess.STDOUT,
            start_new_session=True)
        container = None
        was_interrupted = False
        try:
            wait_server(server, port, token, timeout=args.server_timeout)
            stream.write("--- container up (port %d) ---\n" % port)
            stream.flush()
            container = subprocess.Popen(
                ["docker", "compose", "-f", str(run_dir / "compose.yaml"),
                 "up", "--abort-on-container-exit", "--exit-code-from",
                 "dsh-agent" if HARNESS == "dsh" else "paos"],
                cwd=run_dir, env=env, stdout=stream, stderr=subprocess.STDOUT)
            while container.poll() is None:
                if STOP.wait(0.5):
                    was_interrupted = True
                    break
        except Interrupted:
            was_interrupted = True
        finally:
            stop_process(server)
            down = subprocess.run(
                ["docker", "compose", "-f", str(run_dir / "compose.yaml"),
                 "down", "--timeout", "10"],
                cwd=run_dir, env=env, stdout=stream, stderr=subprocess.STDOUT)
    report_path = host_dir / "report.json"
    return {
        "case": case, "mode": mode, "protocol": protocol,
        "fold": index, "port": port,
        "container_exit": container.returncode if container else None,
        "report": read_json(report_path) if report_path.is_file() else None,
        "interrupted": was_interrupted,
        "log": str(log),
    }


def summarize(values):
    entry = {"n": len(values)}
    if values:
        entry["mean"] = round(statistics.mean(values), 4)
    if len(values) >= 2:
        entry["variance"] = round(statistics.pvariance(values), 4)
        entry["stdev"] = round(statistics.pstdev(values), 4)
    return entry


def aggregate(results, folds):
    def build(rows, names):
        outcomes = Counter()
        per_metric = {name: [] for name in names}
        detail = []
        for row in rows:
            if row["report"] is None:
                detail.append({"fold": row["fold"], "ok": False,
                               "container_exit": row["container_exit"]})
                continue
            report = row["report"]
            outcomes[outcome_of(report)] += 1
            values = {}
            for name in names:
                value = metric(report, name)
                values[name] = value
                if value is not None:
                    per_metric[name].append(value)
            detail.append({"fold": row["fold"], "ok": True,
                           "outcome": outcome_of(report),
                           **{k: v for k, v in values.items() if v is not None}})
        return {"episodes": len(rows), "ok": sum(1 for r in rows if r["report"]),
                "outcomes": dict(outcomes),
                "metrics": {n: summarize(v) for n, v in per_metric.items() if v},
                "rows": detail}

    grouped = {}
    for result in results:
        key = (result["case"], result["mode"], result["protocol"])
        grouped.setdefault(key, []).append(result)
    return {
        "folds": folds,
        "per_task": {"%s_%s_%s" % key: build(rows, metrics_of(key[2]))
                     for key, rows in sorted(grouped.items())},
        "overall": build(results, M1_METRICS + M2_METRICS),
    }


def preflight(args, harness_cfg):
    """Shared preflight before starting (or filling) a batch: keys, deps, Docker, ports."""
    key_env = harness_cfg.get("api_key_env", "API_KEY")
    require(os.environ.get(key_env), "export %s first" % key_env)
    import importlib.util
    for dependency in ("mcp", "uvicorn"):
        require(importlib.util.find_spec(dependency) is not None,
                "missing %s; install requirements-runner.txt" % dependency)
    for command in (["docker", "info", "--format", "{{.ServerVersion}}"],
                    ["docker", "compose", "version"]):
        probe = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=30)
        require(probe.returncode == 0, "Docker/Compose not ready; start Docker first")
    for port in range(args.port_start, args.port_start + args.concurrency):
        with socket.socket() as probe_sock:
            probe_sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
            try:
                probe_sock.bind(("0.0.0.0", port))
            except OSError:
                raise SystemExit("batch rejected: port %d already in use" % port)


def main():
    parser = argparse.ArgumentParser(
        description="Deduction-track batch (dsh/paos): tasks x n folds concurrent + per-task mean/variance summary")
    parser.add_argument("task_file", nargs="?", type=Path, default=HERE / "task_full.json")
    parser.add_argument("--folds", type=int, help="override episode.folds")
    parser.add_argument("--concurrency", type=int, help="override concurrency.max_active")
    parser.add_argument("--port-start", type=int, help="override concurrency.port_start")
    parser.add_argument("--max-steps", type=int, help="override episode.max_steps")
    parser.add_argument("--dry-run", action="store_true", help="list the plan and validate config without starting anything")
    parser.add_argument("--resume", type=Path, metavar="BATCH_DIR",
                        help="fill in a batch: rerun only episodes missing report.json "
                             "and recompute summary.json; config and scope follow the "
                             "batch's frozen content")
    args = parser.parse_args(sys.argv[2:])

    require(sys.version_info >= (3, 11), "conda activate worldagent first (Python 3.11+), or set WORLDAGENT_PYTHON")
    settings = load_settings(args.task_file)
    if args.folds is not None:
        require(args.folds >= 1, "--folds must be at least 1")
        settings["episode"]["folds"] = args.folds
    if args.max_steps is not None:
        settings["episode"]["max_steps"] = args.max_steps
    if args.concurrency is not None:
        require(1 <= args.concurrency <= 10, "--concurrency takes 1-10")
        settings["concurrency"]["max_active"] = args.concurrency
    if args.port_start is not None:
        settings["concurrency"]["port_start"] = args.port_start
    require(1024 <= settings["concurrency"]["port_start"]
            <= 65535 - settings["concurrency"]["max_active"],
            "port_start must leave room for the concurrent ports")
    args.max_steps = settings["episode"]["max_steps"]
    args.concurrency = settings["concurrency"]["max_active"]
    args.port_start = settings["concurrency"]["port_start"]
    args.server_timeout = settings["episode"]["server_startup_timeout_seconds"]
    args.folds = settings["episode"]["folds"]
    tasks = settings["tasks"]
    resume_root = args.resume.resolve() if args.resume is not None else None
    if resume_root is not None:
        require(resume_root.is_dir(), "--resume dir does not exist: %s" % resume_root)
        frozen_config = resume_root / "api_config.json"
        require(frozen_config.is_file(),
                "--resume dir is missing the frozen api_config.json: %s" % resume_root)
        config_path = frozen_config
    else:
        config_path = Path(settings["api_config"])
    config = read_json(config_path)
    harness_cfg = config.get(HARNESS)
    require(isinstance(harness_cfg, dict) and harness_cfg.get("model"),
            "benchmark/common/config/api_request.json lacks a complete %s section" % HARNESS)
    harness_cfg = {**harness_cfg, **settings[HARNESS]}  # the task file's image/version win
    harness_cfg["config_path"] = str(config_path)
    print("harness=%s@%s model=%s" % (HARNESS, harness_cfg["version"], harness_cfg["model"]))
    print("experiment_arm=%s" % (settings["experiment_arm"] or "(legacy)"))

    stamp = time.strftime("%Y%m%dT%H%M%S")
    arm = settings["experiment_arm"]             # new batches use the task file value; fill-in uses the frozen one
    skipped_rows, to_fill, stale = [], [], []
    if resume_root is None:
        batch_root = Path(settings["output_root"]) / ("batch_%s_%s"
                                                      % (stamp, secrets.token_hex(3)))
        print("%d tasks x %d folds = %d episodes; concurrency %d; ports %d-%d"
              % (len(tasks), args.folds, len(tasks) * args.folds,
                 args.concurrency, args.port_start, args.port_start + args.concurrency - 1))
        for task in tasks:
            print("  %s / %s / %s" % (task["case"], task["mode"], task["protocol"]))
        if args.dry_run:
            print("dry-run complete: no Docker/service started, no API called.")
            return 0
        preflight(args, harness_cfg)
        log_dir = batch_root / "Logs"
        log_dir.mkdir(parents=True)
        # Freeze the credential-free config: every later prepare uses this copy;
        # mid-run edits to the repo's benchmark/common/config/api_request.json affect
        # new batches only (same discipline as the Mode-A engine).
        frozen_config = batch_root / "api_config.json"
        frozen_config.write_text(json.dumps(config, ensure_ascii=False, indent=2) + "\n",
                                 encoding="utf-8")
        harness_cfg["config_path"] = str(frozen_config)
        # Freeze the plan (task table/concurrency/limits/image and model) for fill-in verification.
        (batch_root / "batch.json").write_text(
            json.dumps({
                "format": "batch_plan/1",
                "created_at": time.strftime("%Y-%m-%dT%H:%M:%S%z"),
                "output_root": str(Path(settings["output_root"])),
                "api_config": str(frozen_config),
                "harness": HARNESS,
                "experiment_arm": settings["experiment_arm"],
                "image": harness_cfg["image"],
                "harness_version": harness_cfg["version"],
                "model": harness_cfg["model"],
                "provider": harness_cfg["provider"],
                "concurrency": settings["concurrency"],
                "episode": settings["episode"],
                "tasks": tasks,
            }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        episodes = []
        for index in range(1, args.folds + 1):
            fold_dir = batch_root / ("fold_%d" % index)
            fold_dir.mkdir()
            for task in tasks:
                episodes.append((index, task, fold_dir))
    else:
        # Fill-in mode: scope and config follow the batch dir; the task file only supplies defaults like limits/image.
        batch_root = resume_root
        scanned = scan_batch(batch_root)
        require(bool(scanned),
                "no fold_*/<case>_<mode>_<protocol> episode dirs under --resume: %s" % batch_root)
        require(sorted(scanned) == list(range(1, max(scanned) + 1)),
                "batch fold numbers are not contiguous: %s" % sorted(scanned))
        args.folds = max(scanned)
        order = []
        for index in sorted(scanned):
            for name in scanned[index]:
                if name not in order:
                    order.append(name)          # keep the batch's original fold/episode order
        plan_path = batch_root / "batch.json"
        if plan_path.is_file():
            plan = read_json(plan_path)
            require(plan.get("harness") == HARNESS,
                    "batch frozen harness=%s, this run is %s" % (plan.get("harness"), HARNESS))
            require(plan.get("model") == harness_cfg["model"],
                    "batch frozen model %s disagrees with the frozen config %s"
                    % (plan.get("model"), harness_cfg["model"]))
            # Fill-in must stay on the same arm: otherwise refilled episodes leak into another arm's batch (names/logs/metrics would cross).
            frozen_arm = sanitize_arm(str(plan.get("experiment_arm") or ""))
            require(frozen_arm == settings["experiment_arm"],
                    "batch frozen experiment_arm=%r, this run is %r; "
                    "fill in with that arm's task file"
                    % (frozen_arm, settings["experiment_arm"]))
            arm = frozen_arm                   # naming/logs always use the frozen arm
            # Image/version follow the frozen batch so a drifted task file cannot rewrite the refilled episodes' under-test environment.
            harness_cfg["image"] = plan.get("image", harness_cfg["image"])
            harness_cfg["version"] = plan.get("harness_version", harness_cfg["version"])
            for task in plan.get("tasks", []):
                name = task_name(task)
                if name not in order:
                    order.append(name)          # planned in this batch but the dir was never created
        extra = [task_name(task) for task in tasks if task_name(task) not in order]
        if extra:
            print("note: %s from the task file is outside this batch's scope; fill-in adds nothing (start a new batch to add)"
                  % ", ".join(extra))
        for index in range(1, args.folds + 1):
            fold_dir = batch_root / ("fold_%d" % index)
            entries = scanned.get(index, {})
            for name in order:
                entry = entries.get(name)
                if entry is not None and entry["report"] is not None:
                    skipped_rows.append({
                        "case": entry["task"]["case"], "mode": entry["task"]["mode"],
                        "protocol": entry["task"]["protocol"], "fold": index, "port": None,
                        "container_exit": None, "report": entry["report"],
                        "interrupted": False,
                        "log": str(batch_root / "Logs" /
                                   (log_stem(entry["task"], arm, index) + ".log")),
                    })
                    continue
                to_fill.append((index, task_from_name(name), fold_dir))
                if entry is not None:
                    stale.append(entry)         # dir exists but artifacts incomplete: rename as evidence, then rerun
        print("fill-in: %d episodes done (kept as-is); %d to fill; folds 1-%d; concurrency %d; ports %d-%d"
              % (len(skipped_rows), len(to_fill), args.folds, args.concurrency,
                 args.port_start, args.port_start + args.concurrency - 1))
        for index, task, _ in to_fill:
            print("  -> fill fold %d %s" % (index, task_name(task)))
        for entry in stale:
            print("   (old artifacts kept as evidence: %s*.stale-%s)" % (entry["run_dir"].name, stamp))
        if args.dry_run:
            print("dry-run complete: nothing renamed, no Docker/service started, no API called.")
            return 0
        preflight(args, harness_cfg)
        log_dir = batch_root / "Logs"
        log_dir.mkdir(exist_ok=True)
        for entry in stale:
            # transcript.jsonl is append-only; the old episode dirs must be moved aside so two episodes never mix.
            for path in (entry["run_dir"], entry["host_dir"]):
                if path.exists():
                    path.rename(path.with_name(path.name + ".stale-" + stamp))
        for index in range(1, args.folds + 1):
            (batch_root / ("fold_%d" % index)).mkdir(exist_ok=True)
        (batch_root / ("resume_%s.json" % stamp)).write_text(
            json.dumps({
                "format": "batch_resume/1",
                "at": time.strftime("%Y-%m-%dT%H:%M:%S%z"),
                "harness": HARNESS,
                "experiment_arm": arm,
                "model": harness_cfg["model"],
                "image": harness_cfg["image"],
                "concurrency": args.concurrency,
                "reused_episodes": len(skipped_rows),
                "refilled": ["fold_%d/%s" % (index, task_name(task))
                             for index, task, _ in to_fill],
                "stale_renamed": [entry["run_dir"].name for entry in stale],
            }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        episodes = to_fill
    args.experiment_arm = arm                  # run_one takes naming/logs from here
    env_base = os.environ.copy()
    env_base["PYTHONUNBUFFERED"] = "1"

    def interrupted(signum, frame):
        if not STOP.is_set():
            print("\nstop signal received: no new episodes will start; finishing running ones (containers and services will be cleaned up)...", flush=True)
        STOP.set()

    signal.signal(signal.SIGINT, interrupted)
    signal.signal(signal.SIGTERM, interrupted)

    results, ports = list(skipped_rows), deque(range(args.port_start,
                                                     args.port_start + args.concurrency))
    lock = threading.Lock()

    def episode(index, task, fold_dir):
        if STOP.is_set():
            return None
        with lock:
            port = ports.popleft()
        try:
            print("  -> fold %d %s/%s/%s (port %d)"
                  % (index, task["case"], task["mode"], task["protocol"], port), flush=True)
            return run_one(task, fold_dir, args, harness_cfg, env_base, log_dir, index, port)
        finally:
            with lock:
                ports.append(port)

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.concurrency) as pool:
        futures = [pool.submit(episode, *episode_args) for episode_args in episodes]
        for future in concurrent.futures.as_completed(futures):
            result = future.result()
            if result is not None:
                results.append(result)

    summary = aggregate(results, args.folds)
    (batch_root / "summary.json").write_text(
        json.dumps(summary, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print("\n===== summary (overall %d/%d episodes ok) =====" % (summary["overall"]["ok"],
                                                   summary["overall"]["episodes"]))
    print("outcomes:", json.dumps(summary["overall"]["outcomes"], ensure_ascii=False))
    for name, entry in summary["overall"]["metrics"].items():
        print("%-28s mean=%-8s var=%-8s n=%d" % (
            name, entry["mean"], entry.get("variance", "-"), entry["n"]))
    print("\n-- per task --")
    for name, block in summary["per_task"].items():
        key = "field_f1" if name.endswith("_m1") else "interval.field_f1"
        print("%-24s ok=%d/%d  %s mean=%s var=%s" % (
            name, block["ok"], block["episodes"], key,
            block["metrics"].get(key, {}).get("mean", "-"),
            block["metrics"].get(key, {}).get("variance", "-")))
    if STOP.is_set():
        print("batch interrupted: the %d finished episodes are kept in summary.json; unfinished ones are not refilled." % len(results), flush=True)
    print("summary: %s" % (batch_root / "summary.json"))
    if STOP.is_set():
        return 130
    return 0 if summary["overall"]["ok"] == summary["overall"]["episodes"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
PY
