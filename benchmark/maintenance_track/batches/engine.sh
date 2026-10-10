#!/usr/bin/env bash
# Mode-A batch engine: called by paos-run.sh / dsh-run.sh after they inject WORLDAGENT_BATCH_HARNESS,
# or run directly: WORLDAGENT_BATCH_HARNESS=dsh ./engine.sh [task.json] [flags...]
# Default task set task_quickeval27.json; model and limits come from the matching harness section of
# benchmark/common/config/api_request.json.
# conda activate worldagent
# ./engine.sh --dry-run                  # validate config and list tasks only; no model is started
# ./engine.sh task_full.json             # explicit task file (paths resolve relative to that task.json's directory)
# ./engine.sh --resume /path/to/batch    # skip completed items; completed Runs retry evaluation only
# ./engine.sh --resume /path/to/batch --agent-concurrency 5 --evaluator-concurrency 5
# ./engine.sh --resume /path/to/batch --evaluator-round-workers 3 --evaluator-timeout 3600
# Model and request limits come from benchmark/common/config/api_request.json; ports, concurrency and
# per-stage timeouts come from task.json.
# API keys and each Run's random Runner token are passed via the environment only, never written into config.
# Ctrl+C stops this script's processes and containers and keeps all files; other Docker projects are not touched.
# An unfinished Agent opens a new attempt on resume; old Runs are never overwritten or disguised.
# The concurrency limits cover only work managed by this script; do not start extra Agents or DSH audits while it runs.
set -euo pipefail
umask 077
batch_script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
exec "${WORLDAGENT_PYTHON:-python}" -B - "$batch_script_dir" "$@" <<'PY'
from __future__ import annotations

import argparse
import concurrent.futures
import datetime
import fcntl
import hashlib
import importlib.util
import json
import math
import os
from pathlib import Path
import re
import secrets
import signal
import socket
import subprocess
import sys
import threading
import time
from collections import deque
from urllib import request, error


class BatchError(Exception):
    pass


class Stopped(BatchError):
    pass


# Injected by the wrapper scripts (paos-run.sh / dsh-run.sh); defaults to paos when run directly.
HARNESS = os.environ.get("WORLDAGENT_BATCH_HARNESS", "paos")
if HARNESS not in {"paos", "dsh"}:
    raise SystemExit("batch rejected: unknown harness: %s (expected paos/dsh)" % HARNESS)


def require(ok, message):
    if not ok:
        raise BatchError(message)


def read_json(path):
    return json.loads(Path(path).read_text(encoding="utf-8"))


def save_json(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + ".tmp")
    temporary.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    temporary.replace(path)


def now():
    return datetime.datetime.now().astimezone().isoformat(timespec="seconds")


def announce(message):
    print(f"[{now()}] {message}", flush=True)


def positive(value, label, maximum=None):
    require(type(value) is int and value > 0, f"{label} must be a positive integer")
    require(maximum is None or value <= maximum, f"{label} must not exceed {maximum}")
    return value


def validate_concurrency(value):
    require(set(value) == {"max_active", "max_agents", "max_evaluators", "evaluator_round_workers"},
            "concurrency must contain max_active, max_agents, max_evaluators and evaluator_round_workers; "
            "when restoring an old schedule record, pass --agent-concurrency 5 --evaluator-concurrency 5 explicitly")
    positive(value["max_active"], "concurrency.max_active", 10)
    positive(value["max_agents"], "concurrency.max_agents", 10)
    positive(value["max_evaluators"], "concurrency.max_evaluators", 10)
    positive(value["evaluator_round_workers"], "concurrency.evaluator_round_workers", 10)
    require(value["max_active"] >= max(value["max_agents"], value["max_evaluators"]),
            "concurrency.max_active must accommodate both independent ceilings")
    # Slots count top-level Agent/Evaluator jobs, NOT individual DSH processes.
    # At these ceilings that is ten Agent jobs plus ten Evaluator jobs, each
    # fanning out up to ten Round DSHs (bounded by the Case's Round count).


def override_concurrency(value, *, total=None, agents=None, evaluators=None, round_workers=None):
    result = dict(value)
    if agents is not None:
        result["max_agents"] = agents
    if evaluators is not None:
        result["max_evaluators"] = evaluators
    if round_workers is not None:
        result["evaluator_round_workers"] = round_workers
    if total is not None:
        result["max_active"] = total
    elif agents is not None or evaluators is not None:
        require("max_agents" in result, "pass --agent-concurrency as well")
        result["max_active"] = result["max_agents"] + result["max_evaluators"]
    validate_concurrency(result)
    return result


def evaluator_timeout_seconds(config, status, override=None):
    value = override if override is not None else status.get(
        "evaluator_timeout_seconds", config["evaluator"]["timeout_seconds"]
    )
    require(isinstance(value, (int, float)) and not isinstance(value, bool)
            and math.isfinite(value) and value > 0, "the Evaluator per-Round timeout must be a positive finite number of seconds")
    return float(value)


def load_settings(path):
    path = Path(path).resolve()
    value = read_json(path)
    base_keys = {"cases_root", "output_root", "api_config", "runner", "concurrency", "timeouts", "tasks"}
    require(base_keys <= set(value) <= base_keys | {"paos", "dsh"}, "task.json top-level fields are incorrect")
    require(HARNESS in value, f"task.json is missing the {HARNESS} section")
    for key in ["cases_root", "output_root", "api_config"]:
        value[key] = str((path.parent / value[key]).resolve())
    for key in (["image", "version", "commit"] if HARNESS == "paos" else ["image", "version"]):
        require(isinstance(value[HARNESS].get(key), str) and value[HARNESS][key].strip(), f"{HARNESS}.{key} must not be empty")
    concurrency = value["concurrency"]
    validate_concurrency(concurrency)
    runner = value["runner"]
    positive(runner["port_start"], "runner.port_start", 65535 - concurrency["max_agents"] + 1)
    positive(runner["startup_timeout_seconds"], "runner.startup_timeout_seconds")
    require(runner["host"] in {"0.0.0.0", "127.0.0.1"}, "runner.host only accepts 0.0.0.0 or 127.0.0.1")
    require(bool(re.fullmatch(r"[A-Za-z0-9.-]+", runner["container_host"])), "runner.container_host must be a hostname or IPv4 address")
    for key in ["prepare_seconds", "agent_seconds", "verify_seconds", "evaluator_overhead_seconds"]:
        positive(value["timeouts"][key], f"timeouts.{key}")
    require(isinstance(value["tasks"], list) and bool(value["tasks"]), "tasks must not be empty")
    seen = set()
    for task in value["tasks"]:
        require(set(task) == {"case", "difficulty"}, "each task sets only case and difficulty")
        require(bool(re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", task["case"])), "case is not a valid case directory name")
        require(task["difficulty"] in {"easy", "hard", "extreme"}, "unknown difficulty")
        name = task_id(task)
        require(name not in seen, f"duplicate task: {name}")
        seen.add(name)
    return value


def task_id(task):
    return task["case"].lower() + "_" + task["difficulty"]


def case_fingerprint(root):
    digest = hashlib.sha256()
    for path in sorted(Path(root).rglob("*")):
        if path.is_file():
            digest.update(str(path.relative_to(root)).encode())
            digest.update(b"\0")
            digest.update(path.read_bytes())
    return digest.hexdigest()


def stop_process(process):
    if process is None:
        return
    # Kill the process group, including any DSH child, even if its leader exited.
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


class Batch:
    def __init__(self, project, root, settings, config, metadata, status):
        self.project, self.root = Path(project), Path(root)
        self.settings, self.config, self.metadata, self.status = settings, config, metadata, status
        self.stop = threading.Event()
        self.lock = threading.RLock()
        self.capacity = settings["concurrency"]["max_active"]
        self.evaluator_timeout = evaluator_timeout_seconds(config, status)
        self.config_path = self.root / "api_config.json"
        self.task_map = {task_id(t): t for t in settings["tasks"]}

    def update(self, name, **fields):
        with self.lock:
            self.status["tasks"][name].update(fields, updated_at=now())
            self.status["updated_at"] = now()
            save_json(self.root / "status.json", self.status)

    def stage(self, name, stage):
        self.update(name, stage=stage, status="running")
        announce(f"{name}: {stage}")

    def contained(self, ref):
        path = (self.root / ref).resolve()
        require(self.root.resolve() in path.parents, "a path in status.json escapes this batch directory")
        return path

    def run_root(self, name):
        ref = self.status["tasks"][name].get("run_root")
        return self.contained(ref) if ref else None

    def case_root(self, name):
        return Path(self.settings["cases_root"]) / self.task_map[name]["case"]

    def check_case_unchanged(self, name):
        case = self.task_map[name]["case"]
        require(case_fingerprint(self.case_root(name)) == self.metadata["case_fingerprints"][case],
                f"{case} was modified after the batch was created; start a new batch so old Runs do not use new GT")

    def child_env(self, token=None, port=None):
        env = os.environ.copy()
        env["PYTHONUNBUFFERED"] = "1"
        env["PYTHONDONTWRITEBYTECODE"] = "1"
        if token is not None:
            env["WORLDAGENT_RUNNER_TOKEN"] = token
            env["AGENT_RUNNER_URL"] = f"http://{self.settings['runner']['container_host']}:{port}/mcp"
            if HARNESS == "paos":
                env["PAOS_RUNNER_URL"] = env["AGENT_RUNNER_URL"]
                env["PAOS_API_BASE"] = self.config["paos"]["api_base"]
                env["PAOS_MAX_TURNS"] = str(self.config["paos"]["limits"]["max_outer_turns"])
        return env

    def command(self, name, stage, args, timeout, env=None, guard=None):
        self.stage(name, stage)
        log = self.root / "Logs" / name / (stage + ".log")
        log.parent.mkdir(parents=True, exist_ok=True)
        process = None
        with log.open("a", encoding="utf-8") as stream:
            stream.write(f"\n=== {now()} ===\n")
            stream.flush()
            try:
                if self.stop.is_set():
                    raise Stopped("interrupted")
                process = subprocess.Popen(args, cwd=self.project, env=env or self.child_env(),
                                           stdout=stream, stderr=subprocess.STDOUT, start_new_session=True)
                deadline = time.monotonic() + timeout
                while process.poll() is None:
                    if self.stop.wait(0.25):
                        raise Stopped("interrupted")
                    if guard is not None and guard.poll() is not None:
                        raise BatchError("the Runner exited early; check runner.log")
                    if time.monotonic() > deadline:
                        raise BatchError(f"{stage} exceeded {timeout:g} seconds; details: {log}")
                require(process.returncode == 0, f"{stage} exit code {process.returncode}; details: {log}")
            finally:
                stop_process(process)

    def compose_file(self, run):
        return run / ("PAOS/compose.yaml" if HARNESS == "paos" else "Harness/compose.yaml")

    def compose_service(self):
        return "paos" if HARNESS == "paos" else "dsh-agent"

    def compose_down(self, name, run, env):
        compose = self.compose_file(run)
        if not compose.is_file():
            return
        log = self.root / "Logs" / name / "cleanup.log"
        log.parent.mkdir(parents=True, exist_ok=True)
        with log.open("a", encoding="utf-8") as stream:
            process = subprocess.Popen(["docker", "compose", "-f", str(compose), "down", "--timeout", "10"],
                                       cwd=self.project, env=env, stdout=stream, stderr=subprocess.STDOUT,
                                       start_new_session=True)
            try:
                code = process.wait(timeout=45)
                require(code == 0, f"failed to clean up this task's containers; check {log} before continuing")
            except subprocess.TimeoutExpired:
                raise BatchError(f"timed out cleaning up this task's containers; check {log}") from None
            finally:
                stop_process(process)

    def wait_runner(self, process, port, token):
        deadline = time.monotonic() + self.settings["runner"]["startup_timeout_seconds"]
        # No proxy and no query_data/get_context call: readiness must not consume the Run budget.
        opener = request.build_opener(request.ProxyHandler({}))
        while time.monotonic() < deadline:
            if self.stop.is_set():
                raise Stopped("interrupted")
            require(process.poll() is None, "the Runner failed to start; check runner.log")
            probe = request.Request(f"http://127.0.0.1:{port}/mcp",
                                    headers={"Authorization": "Bearer " + token, "Accept": "application/json"})
            try:
                with opener.open(probe, timeout=1) as response:
                    code = response.status
            except error.HTTPError as exc:
                code = exc.code
                exc.close()
            except (error.URLError, TimeoutError, OSError):
                self.stop.wait(0.25)
                continue
            if code in {200, 400, 405, 406}:
                return
            if code == 401:
                raise BatchError(f"port {port} is taken by another authenticated service")
            self.stop.wait(0.25)
        raise BatchError("timed out waiting for the Runner to become ready; check runner.log")

    def agent(self, name, port):
        self.check_case_unchanged(name)
        task = self.task_map[name]
        env = self.child_env(secrets.token_hex(32), port)
        old_run = self.run_root(name)
        if old_run is not None:
            # A killed launcher may have left its Docker container running.
            try:
                self.compose_down(name, old_run, env)
            except Exception:
                self.stop.set()
                raise
        attempt = self.status["tasks"][name].get("attempt", 0) + 1
        ref = f"Runs/{name}_a{attempt}"
        run = self.contained(ref)
        require(not run.exists(), f"refusing to overwrite an existing Run: {run}")
        self.update(name, run_root=ref, attempt=attempt, runner_port=port, error=None)
        section = self.settings[HARNESS]
        runner = None
        runner_log = self.root / "Logs" / name / "runner.log"
        runner_log.parent.mkdir(parents=True, exist_ok=True)
        try:
            prepare_args = [sys.executable, "-B", "-m", "benchmark.maintenance_track.runtime.harness_runtime",
                         str(self.case_root(name)), str(run), task["difficulty"],
                         "--harness", HARNESS,
                         "--config", str(self.config_path), "--runner-url", env["AGENT_RUNNER_URL"],
                         "--image", section["image"], "--run-id", f"{self.root.name}_{name}_a{attempt}"]
            prepare_args += (["--paos-version", section["version"], "--paos-commit", section["commit"]]
                             if HARNESS == "paos" else ["--dsh-version", section["version"]])
            self.command(name, "prepare", prepare_args,
                         self.settings["timeouts"]["prepare_seconds"], env)
            self.stage(name, "runner_start")
            with runner_log.open("a", encoding="utf-8") as stream:
                runner = subprocess.Popen([sys.executable, "-B", "-m", "benchmark.maintenance_track.runtime.runner_service",
                         str(self.case_root(name)), str(run), task["difficulty"],
                         "--host", self.settings["runner"]["host"], "--port", str(port)],
                         cwd=self.project, env=env, stdout=stream, stderr=subprocess.STDOUT, start_new_session=True)
                self.wait_runner(runner, port, env["WORLDAGENT_RUNNER_TOKEN"])
                self.command(name, "agent", ["docker", "compose", "-f", str(self.compose_file(run)),
                             "up", "--abort-on-container-exit", "--exit-code-from", self.compose_service()],
                             self.settings["timeouts"]["agent_seconds"], env, guard=runner)
            require(read_json(run / "run_state.json").get("run_complete") is True,
                    "the container exited but the Run is incomplete; a container exit code of 0 cannot stand in for finishing every Round")
        finally:
            try:
                self.compose_down(name, run, env)
            except Exception:
                self.stop.set()  # Do not oversubscribe RAM if a container could still be alive.
                raise
            finally:
                stop_process(runner)
        self.update(name, status="waiting_evaluation", stage="agent_complete")

    def evaluate(self, name):
        self.check_case_unchanged(name)
        run = self.run_root(name)
        require(run is not None and read_json(run / "run_state.json").get("run_complete") is True,
                "only completed Runs can be evaluated")
        # Also clean a completed container left behind by an interrupted launcher.
        env = self.child_env(secrets.token_hex(32), self.status["tasks"][name].get("runner_port", 8100))
        try:
            self.compose_down(name, run, env)
        except Exception:
            self.stop.set()
            raise
        self.command(name, "verify", [sys.executable, "-B", "-m", "benchmark.maintenance_track.world.log_player", "verify", str(run)],
                     self.settings["timeouts"]["verify_seconds"])
        rounds = self.metadata["round_counts"][self.task_map[name]["case"]]
        workers = self.settings["concurrency"]["evaluator_round_workers"]
        timeout = math.ceil(rounds / workers) * self.evaluator_timeout + self.settings["timeouts"]["evaluator_overhead_seconds"]
        self.command(name, "evaluator", [sys.executable, "-B", "-m", "benchmark.maintenance_track.evaluation.evaluator", str(run),
                     "--config", str(self.config_path), "--round-workers", str(workers),
                     "--timeout", f"{self.evaluator_timeout:g}"], timeout)
        require((run / "score.json").is_file(), "the Evaluator produced no score.json")
        self.update(name, status="complete", stage="complete", error=None)
        announce(f"{name}: complete, results at {run / 'score.json'}")

    def schedule(self):
        waiting, judging = deque(), deque()
        for name in self.task_map:
            row = self.status["tasks"][name]
            run = self.run_root(name)
            if row["status"] == "complete" and run is not None and (run / "score.json").is_file():
                continue
            if run is not None and (run / "run_state.json").is_file() and read_json(run / "run_state.json").get("run_complete"):
                judging.append(name)
            else:
                waiting.append(name)
        port_start = self.settings["runner"]["port_start"]
        ports = deque(range(port_start, port_start + self.settings["concurrency"]["max_agents"]))
        active = {}
        with concurrent.futures.ThreadPoolExecutor(max_workers=self.capacity) as pool:
            while waiting or judging or active:
                while not self.stop.is_set() and len(active) < self.capacity:
                    judge_active = sum(stage == "evaluate" for _, stage, _ in active.values())
                    agent_active = sum(stage == "agent" for _, stage, _ in active.values())
                    if judging and judge_active < self.settings["concurrency"]["max_evaluators"]:
                        name = judging.popleft()
                        active[pool.submit(self.evaluate, name)] = (name, "evaluate", None)
                    elif waiting and agent_active < self.settings["concurrency"]["max_agents"]:
                        name, port = waiting.popleft(), ports.popleft()
                        active[pool.submit(self.agent, name, port)] = (name, "agent", port)
                    else:
                        break
                if not active:
                    break
                done, _ = concurrent.futures.wait(active, timeout=0.5, return_when=concurrent.futures.FIRST_COMPLETED)
                for future in done:
                    name, stage, port = active.pop(future)
                    if port is not None:
                        ports.append(port)
                    try:
                        future.result()
                        if stage == "agent":
                            judging.append(name)
                    except Exception as exc:
                        self.update(name, status="interrupted" if isinstance(exc, Stopped) else "failed", error=str(exc))
                        announce(f"{name}: {exc}")
        unfinished = sum(row["status"] != "complete" for row in self.status["tasks"].values())
        self.status["status"] = "interrupted" if self.stop.is_set() else ("failed" if unfinished else "complete")
        save_json(self.root / "status.json", self.status)
        announce(f"batch finished: {len(self.task_map) - unfinished}/{len(self.task_map)} complete; status at {self.root / 'status.json'}")
        return 130 if self.stop.is_set() else (1 if unfinished else 0)


def main():
    require(sys.version_info >= (3, 11), "run conda activate worldagent first and use Python 3.11+; or set WORLDAGENT_PYTHON")
    script_dir = Path(sys.argv[1]).resolve()
    project = script_dir.parents[2]
    sys.path.insert(0, str(project))
    from benchmark.maintenance_track.runtime.runtime_config import load_runtime_config, require_credential_environment
    from benchmark.maintenance_track.authoring.case_validator import validate_case
    from benchmark.maintenance_track.evaluation import dsh_adapter

    parser = argparse.ArgumentParser(description="batch case testing: up to 10 Agents + 10 Evaluators; each Evaluator runs 1-10 DSHs concurrently")
    parser.add_argument("task_file", nargs="?", type=Path, default=script_dir / "task_quickeval27.json")
    parser.add_argument("--dry-run", action="store_true", help="validate and list the plan; no keys, Docker or DSH needed")
    parser.add_argument("--resume", type=Path, help="resume an existing batch using its frozen config; completed Agents are not rerun")
    parser.add_argument("--concurrency", type=int,
                        help="override the shared concurrency ceiling (1-10) without changing the two independent ceilings; it must accommodate both")
    parser.add_argument("--agent-concurrency", type=int,
                        help="override the Agent concurrency ceiling (1-10); without --concurrency the total ceiling is the sum of both")
    parser.add_argument("--evaluator-concurrency", type=int,
                        help="override the Evaluator process ceiling (1-10); DSHs per process are set by Round workers")
    parser.add_argument("--evaluator-round-workers", type=int,
                        help="override one Evaluator's Round concurrency (1-10); times the process count this bounds total DSH concurrency")
    parser.add_argument("--evaluator-timeout", type=float,
                        help="override the per-Round DSH session timeout in seconds; stored in status, never changes the frozen model config")
    args = parser.parse_args(sys.argv[2:])
    if args.resume:
        root = args.resume.resolve()
        metadata = read_json(root / "batch.json")
        settings = json.loads(json.dumps(metadata["settings"]))
        require(root.parent == Path(settings["output_root"]), "the resume directory is not under that batch's output root")
        config = load_runtime_config(root / "api_config.json")
        status = read_json(root / "status.json")
        if "scheduler" in status:
            settings["concurrency"] = dict(status["scheduler"])
    else:
        settings = load_settings(args.task_file)
        config = load_runtime_config(Path(settings["api_config"]))
        stamp = datetime.datetime.now().strftime("%Y%m%dT%H%M%S")
        root = Path(settings["output_root"]) / f"{HARNESS}_{stamp}_{secrets.token_hex(3)}"
        metadata, status = {}, {}
    settings["concurrency"] = override_concurrency(
        settings["concurrency"], total=args.concurrency,
        agents=args.agent_concurrency, evaluators=args.evaluator_concurrency,
        round_workers=args.evaluator_round_workers,
    )
    round_timeout = evaluator_timeout_seconds(config, status, args.evaluator_timeout)
    positive(settings["runner"]["port_start"], "runner.port_start",
             65535 - settings["concurrency"]["max_agents"] + 1)
    output = Path(settings["output_root"])
    require(output != project and output not in project.parents, "output_root must not be the repository root or above it")
    fingerprints, round_counts = {}, {}
    for task in settings["tasks"]:
        case = task["case"]
        path = Path(settings["cases_root"]) / case
        if case not in fingerprints:
            announce(f"validating case: {case}")
            result = validate_case(path)
            round_counts[case] = result["rounds"]
            fingerprints[case] = case_fingerprint(path)
        require(task["difficulty"] in read_json(path / "case.json")["initials"], f"{case} does not offer this difficulty")
    if args.resume:
        require(fingerprints == metadata["case_fingerprints"], "cases changed; the old batch cannot be resumed with new cases; create a new batch")
    announce(f"Harness={HARNESS}, Agent={config[HARNESS]['model']}, Evaluator={config['evaluator']['model']}")
    announce(f"{len(settings['tasks'])} tasks; shared ceiling {settings['concurrency']['max_active']}; "
             f"Agent ceiling {settings['concurrency']['max_agents']}; "
             f"Evaluator ceiling {settings['concurrency']['max_evaluators']}; "
             f"Round workers per Run {settings['concurrency']['evaluator_round_workers']}; "
             f"at most {settings['concurrency']['max_evaluators'] * settings['concurrency']['evaluator_round_workers']} DSHs; "
             f"per-Round timeout {round_timeout:g} seconds")
    for task in settings["tasks"]:
        print(f"  {task['case']} / {task['difficulty']}")
    announce(f"{'resuming' if args.resume else 'saving to'}: {root}")
    if args.dry_run:
        print("dry-run complete: no batch created, no Docker/Runner/DSH started, no API called.")
        return 0
    require_credential_environment(config[HARNESS], "agent")
    require_credential_environment(config["evaluator"], "evaluator")
    for dependency in ["mcp", "uvicorn"]:
        require(importlib.util.find_spec(dependency) is not None, f"missing {dependency}; install requirements-runner.txt")
    dsh_adapter.resolve_executable(config["evaluator"]["executable"])
    for command in [["docker", "info", "--format", "{{.ServerVersion}}"], ["docker", "compose", "version"]]:
        probe = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=30)
        require(probe.returncode == 0, "Docker/Compose is not ready; start Docker Desktop first")

    # One launcher for this project, even when task files use different output roots.
    with (script_dir / ".run.lock").open("a") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            raise BatchError("a batch script is already running; do not start a second scheduler") from None
        for port in range(settings["runner"]["port_start"], settings["runner"]["port_start"] + settings["concurrency"]["max_agents"]):
            with socket.socket() as sock:
                try:
                    sock.bind((settings["runner"]["host"], port))
                except OSError:
                    raise BatchError(f"Runner port {port} is already in use; stop the old service before resuming, or change task.json's port_start for a new batch") from None
        if not args.resume:
            root.mkdir(parents=True, exist_ok=False)
            metadata = {"created_at": now(), "settings": settings, "case_fingerprints": fingerprints, "round_counts": round_counts}
            status = {"status": "running", "tasks": {task_id(t): {"status": "pending", "stage": "pending", "attempt": 0} for t in settings["tasks"]}}
            save_json(root / "batch.json", metadata)
            save_json(root / "api_config.json", config)  # Validated keyless config only; never serialize child_env().
        status["status"] = "running"
        status["scheduler"] = dict(settings["concurrency"])
        status["evaluator_timeout_seconds"] = round_timeout
        save_json(root / "status.json", status)
        batch = Batch(project, root, settings, config, metadata, status)
        def interrupted(signum, frame):
            announce("stop signal received; shutting down this batch's processes and containers, keeping all Runs and logs...")
            batch.stop.set()
        signal.signal(signal.SIGINT, interrupted)
        signal.signal(signal.SIGTERM, interrupted)
        return batch.schedule()


if __name__ == "__main__":
    sys.path.insert(0, str(Path(sys.argv[1]).resolve().parent.parent))
    from benchmark.maintenance_track.common import BenchmarkError
    try:
        raise SystemExit(main())
    except (BatchError, BenchmarkError, OSError, ValueError, KeyError, TypeError, ImportError, subprocess.SubprocessError) as exc:
        print(f"batch rejected: {exc}", file=sys.stderr)
        raise SystemExit(1)
PY
