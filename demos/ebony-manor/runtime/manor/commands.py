"""Native game commands. Only public projections may leave this process."""
from __future__ import annotations

from pathlib import Path
import re
from threading import Lock

from .event_rules import RuleSource
from .game import Game
from .storage import RequestError, SaveStore


FIELDS = {
    "new": {"mode", "community", "full", "campaign", "timing", "request_id", "pack"},
    "act": {"run_id", "revision", "request_id", "action", "params"},
    "fork": {"run_id", "revision", "request_id"},
    "notes": {"run_id", "revision", "request_id", "notes"},
    "mode": {"run_id", "revision", "mode", "request_id"},
    "load": {"run_id", "request_id"},
    "review": {"run_id", "revision"},
    "config": {"base_url", "model", "key", "max_calls", "timeout"},
    "timing": {"run_id", "revision", "client", "seq", "reading_index", "durations"},
    "summary": {"run_id"},
    "forget": {"run_id"},
}


def _index(value) -> bool:
    return type(value) is int and 0 <= value < 1024


def _clue(value) -> bool:
    return isinstance(value, str) and bool(re.fullmatch(r"[a-zA-Z0-9_:.\-]{1,80}", value))


def _proof(items) -> bool:
    return isinstance(items, list) and len(items) <= 128 and all(map(_clue, items))


def _answer(value) -> bool:
    if isinstance(value, dict):
        return (
            set(value) == {"option", "proof"}
            and _index(value["option"])
            and _proof(value["proof"])
        )
    if isinstance(value, list):
        return len(value) <= 128 and all(_index(x) or _clue(x) for x in value)
    return _index(value) or _clue(value)


def _check_payload(command: str, body: dict) -> None:
    if body.keys() - FIELDS[command]:
        raise RequestError(400, "请求含未知字段，请检查游戏版本。")
    if command == "config":
        if any(
            type(body[k]) is not str for k in ("base_url", "model", "key") if k in body
        ):
            raise RequestError(400, "模型配置需要使用文字。")
        for key, limit in (("max_calls", 1000), ("timeout", 60)):
            if key in body and (
                type(body[key]) is not int or not 1 <= body[key] <= limit
            ):
                raise RequestError(400, "请检查次数上限与超时设置。")
        return
    if command != "new" and (
        not isinstance(body.get("run_id"), str)
        or not re.fullmatch("[0-9a-f]{32}", body["run_id"])
    ):
        raise RequestError(400, "请选择有效的存档。")
    if command in {"act", "fork", "review", "notes", "timing"} or "revision" in body:
        if type(body.get("revision")) is not int or not 0 <= body["revision"] < 2**53:
            raise RequestError(400, "无效的存档进度。")
    if command == "timing":
        fragment = {"durations", "client", "seq"}
        supplied = body.keys() & fragment
        if supplied != fragment and (supplied or "reading_index" not in body):
            raise RequestError(400, "请提供阅读位置或完整的本地计时片段。")
        return
    if command == "mode" or "mode" in body:
        if body.get("mode") not in ("offline", "api"):
            raise RequestError(400, "未知的游戏模式。")
    if "community" in body and not isinstance(body["community"], bool):
        raise RequestError(400, "请确认是否启用社区支线。")
    if "full" in body and not isinstance(body["full"], bool):
        raise RequestError(400, "请确认是否启用完整庄园。")
    if any(type(body[k]) is not bool for k in ("campaign", "timing") if k in body):
        raise RequestError(400, "请确认是否开启长篇与本地计时。")
    if body.get("campaign") and (body.get("community") or (
            "pack" in body and (not isinstance(body["pack"], dict)
                                or body["pack"].get("format") != "manor.chronicle/1"))):
        raise RequestError(400, "雪夜长卷请使用长篇社区故事包。")
    if body.get("timing") and not body.get("campaign"):
        raise RequestError(400, "仅新建长篇时可选择本地计时。")
    if command in {"act", "notes"} or "request_id" in body:
        token = body.get("request_id")
        if not isinstance(token, str) or not re.fullmatch(
            r"[a-zA-Z0-9_.:-]{1,128}", token
        ):
            raise RequestError(400, "缺少或无法识别本次请求编号。")
    if command == "notes":
        notes = body.get("notes")
        if not isinstance(notes, list) or len(notes) > 128:
            raise RequestError(400, "每局可保存至多 128 条个人假设。")
        fields = {"from": 40, "to": 40, "relation": 32, "text": 320}
        for note in notes:
            if (
                type(note) is not dict
                or set(note) != {*fields, "at"}
                or type(note["at"]) is not int
                or not 0 <= note["at"] <= body["revision"]
            ):
                raise RequestError(400, "请检查假设的材料与时间。")
            for key, limit in fields.items():
                value = note[key]
                if (
                    not isinstance(value, str)
                    or len(value) > limit
                    or any(ord(c) < 32 and c not in "\r\n\t" for c in value)
                    or (key != "text" and not value.strip())
                ):
                    raise RequestError(400, "请检查假设内容，个人判断限 320 字。")
    if command != "act":
        return
    action = body.get("action")
    if not isinstance(action, str) or not re.fullmatch(
        r"[a-zA-Z0-9_.:-]{1,80}", action
    ):
        raise RequestError(400, "请选择可用的行动。")
    params = body.setdefault("params", {})
    if type(params) is not dict:
        raise RequestError(400, "行动参数格式有误。")
    if action == "solve":
        if set(params) != {"answer"} or not _answer(params["answer"]):
            raise RequestError(400, "解谜答案格式不正确。")
    elif action == "summation":
        if not (
            set(params) == {"answers", "proof"}
            and isinstance(params["answers"], list)
            and len(params["answers"]) <= 128
            and all(map(_index, params["answers"]))
            and _proof(params["proof"])
        ):
            raise RequestError(400, "请复核最终陈述和引用材料。")
    elif action == "wait":
        if set(params) != {"until"} or type(params["until"]) is not int:
            raise RequestError(400, "请指定等待到哪一分钟。")
    elif action == "accuse":
        if params.keys() - {
            "suspect",
            "motive",
            "method",
            "window",
            "evidence",
            "disposition",
        }:
            raise RequestError(400, "陈述中出现了未知项目。")
        evidence = params.get("evidence", [])
        if not isinstance(evidence, list) or len(evidence) > 32:
            raise RequestError(400, "请选择已取得的物证。")
        values = [v for k, v in params.items() if k != "evidence"] + evidence
        if not all(isinstance(x, str) and len(x) <= 100 for x in values):
            raise RequestError(400, "陈述内容格式有误。")
    elif params:
        raise RequestError(400, "此行动不接受额外参数。")


# Only these labels, never provider text, can be shown in the settings page.
_PROBLEMS = {
    "timeout": "响应超时，已回退",
    "network": "连接失败，已回退",
    "busy": "连接繁忙，已回退",
    "budget": "请求额度已尽，已回退",
    "unconfigured": "未配置连接，已回退",
    "incomplete": "响应不完整，已回退",
    "response_too_large": "响应过长，已回退",
    "invalid_response": "响应格式无效，已回退",
    "unsupported_response": "响应类型不符，已回退",
    "http_400": "请求不兼容，已回退",
    "http_401": "凭据未通过，已回退",
    "http_403": "访问被拒绝，已回退",
    "http_404": "地址或模型无效，已回退",
    "http_429": "服务限流，已回退",
}


def _status(source, reason, elapsed_ms, usage):
    if source == "online":
        summary = "已采用联网规则"
    elif reason in _PROBLEMS:
        summary = _PROBLEMS[reason]
    elif reason.startswith("http_"):
        summary = "服务未受理，已回退"
    else:
        summary = "规则未通过校验，已回退"
    tokens = usage.get("total_tokens")
    if tokens is None and {"prompt_tokens", "completion_tokens"} <= usage.keys():
        tokens = usage["prompt_tokens"] + usage["completion_tokens"]
    return {"source": source, "reason": summary, "elapsed_ms": elapsed_ms, "tokens": tokens}


class ManorApp:
    """The only owner of provider credentials. Settings expire with this process."""

    def __init__(self, data_dir: Path, game_cls=Game, source_cls=RuleSource):
        self.store = SaveStore(data_dir, game_cls)
        self._source_cls = source_cls
        self._config_lock = Lock()
        self._credentials: dict[str, str] = {}
        self._limit = self._remaining = 0
        self._timeout = 20
        self._last: dict = {}

    def _source(self, mode):
        with self._config_lock:
            settings = self._credentials if mode == "api" else {}
            timeout = self._timeout
        source = self._source_cls(**settings)
        source.requested = mode == "api"
        if settings:
            # Replacing the configuration also revokes outstanding proposals
            # from this provider. Never renew budget on a fork, load or retry.
            def admit():
                with self._config_lock:
                    if self._credentials is not settings or self._remaining <= 0:
                        return False
                    self._remaining -= 1
                    return True

            def report_status(origin, reason, elapsed_ms, usage):
                with self._config_lock:
                    if self._credentials is settings:
                        self._last = _status(origin, reason, elapsed_ms, usage)

            source.report_status = report_status
            source.admit = admit
            source.timeout = timeout
        return source

    def _public_config(self, budget=True, *, history=False):
        with self._config_lock:
            return {
                "api_ready": bool(self._credentials),
                "model": self._credentials.get("model", ""),
                **({"api_last": self._last.copy()} if self._last and not history else {}),
                **(
                    {
                        "api_limit": self._limit,
                        "api_remaining": self._remaining,
                        "api_timeout": self._timeout,
                    }
                    if budget and self._credentials
                    else {}
                ),
            }

    def _configure(self, body):
        values = {k: body.get(k, "").strip() for k in ("base_url", "model", "key")}
        if any(values.values()):
            try:
                provider = self._source_cls(**values)
                if not provider.ready:
                    raise ValueError
            except ValueError:
                raise RequestError(
                    400, "请检查模型名、密钥和 HTTPS 地址。本机回环服务可使用 HTTP。"
                ) from None
        else:
            values = {}
        with self._config_lock:
            self._credentials = values
            self._last = {}
            self._limit = self._remaining = body.get("max_calls", 30) if values else 0
            self._timeout = body.get("timeout", 20)
        return self._public_config(budget="max_calls" in body or "timeout" in body)

    def handle(self, command: str, body: dict) -> dict:
        if command in ("state", "saves") and not body:
            if command == "saves":
                return self.store.saves()
            return {**self.store.state(), **self._public_config()}
        if command not in FIELDS:
            raise RequestError(404, "无法识别请求，请检查程序与内核是否同一版本。")
        _check_payload(command, body)
        if command == "config":
            return self._configure(body)
        if command in {"timing", "summary", "forget"}:
            return self.store.timing_request(command, body)
        if command == "review":
            view = self.store.review(body["run_id"], body["revision"])
        else:
            view = self.store.change(command, body, self._source)
        return {**view, **self._public_config(history=command == "review")}
