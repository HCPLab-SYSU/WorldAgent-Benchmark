"""Explicit, non-streaming Chat Completions transport. No environment discovery."""

from __future__ import annotations

import http.client
import ipaddress
import json
import math
import queue
import ssl
import threading
from time import monotonic
from urllib.parse import urlsplit


_MAX_RESPONSE = 65536
_SLOTS = threading.BoundedSemaphore(4)


class TransportError(Exception):
    """Only stable error codes cross into the game, never provider error bodies."""


def _unique(pairs):
    obj = {}
    for name, value in pairs:
        if name in obj:
            raise ValueError("duplicate JSON key")
        obj[name] = value
    return obj


def _invalid_number(value):
    raise ValueError("nonfinite JSON number")


def parse_object(data: str | bytes) -> dict:
    parsed = json.loads(data, object_pairs_hook=_unique, parse_constant=_invalid_number)
    if type(parsed) is not dict:
        raise ValueError("expected a JSON object")
    return parsed


def _endpoint(base_url: str) -> tuple[str, str, int | None, str, bool]:
    try:
        if not base_url.isascii() or any(ord(c) < 33 or ord(c) > 126 for c in base_url):
            raise ValueError
        target = urlsplit(base_url)
        host = target.hostname
        if (
            not host
            or target.port == 0
            or target.username is not None
            or target.password is not None
            or any(c in base_url for c in ("?", "#", "\\"))
        ):
            raise ValueError
        if "%" in host:
            raise ValueError
        local = host in ("localhost", "127.0.0.1", "::1")
        if target.scheme != "https" and not (local and target.scheme == "http"):
            raise ValueError
        # Avoid sending a player's authorization header to a nonlocal HTTP origin.
        if host == "localhost" and target.scheme == "http":
            host = "127.0.0.1"
        if ":" in host:
            ipaddress.IPv6Address(host)
        path = target.path.rstrip("/") or "/v1"
        if ".." in path.split("/"):
            raise ValueError
        if not path.endswith("/chat/completions"):
            path += "/chat/completions"
        return target.scheme, host, target.port, path, local
    except ValueError:
        raise ValueError(
            "模型地址需要 HTTPS，只有本机回环地址允许 HTTP。请勿附带密钥或查询参数。"
        ) from None


def _budget(value):
    if (
        type(value) not in (int, float)
        or not 0 < value <= 60
        or not math.isfinite(value)
    ):
        raise ValueError("模型超时需要大于 0 且不超过 60 秒。")
    return float(value)


def _usage(data):
    raw = data.get("usage")
    result = {}
    if type(raw) is dict:
        for key in ("prompt_tokens", "completion_tokens", "total_tokens"):
            value = raw.get(key)
            if type(value) is int and 0 <= value <= 10**10:
                result[key] = value
        details = raw.get("prompt_tokens_details")
        if type(details) is dict:
            cached = details.get("cached_tokens")
            if type(cached) is int and 0 <= cached <= 10**10:
                result["cached_tokens"] = cached
        hit = raw.get("prompt_cache_hit_tokens")
        if type(hit) is int and 0 <= hit <= 10**10:
            result.setdefault("cached_tokens", hit)
    return result


class Gateway:
    """One fixed origin, no redirects, proxies, retries or path-controlled tools."""

    def __init__(self, base_url="", model="", key="", timeout=3.0):
        if not all(isinstance(v, str) for v in (base_url, model, key)):
            raise ValueError("请检查模型连接的配置格式。")
        self.base_url = base_url.strip()
        self.model = model.strip()
        self.timeout = _budget(timeout)
        self._key = key.strip()
        if (
            len(self.model) > 180
            or len(self.base_url) > 2048
            or len(self._key) > 4096
            or any(not 33 <= ord(c) <= 126 for c in self._key)
            or any(ord(c) < 32 for c in self.model)
        ):
            raise ValueError("模型连接的配置包含无效字符或超出长度限制。")
        self._target = _endpoint(self.base_url) if self.base_url else None
        self.requested = bool(self.base_url or self.model or self._key)

    @property
    def ready(self):
        return bool(self._target and self.model and (self._key or self._target[-1]))

    def _send(self, payload, timeout):
        if not self._target:
            raise TransportError("unconfigured")
        scheme, host, port, path, _local = self._target
        conn: http.client.HTTPConnection
        if scheme == "https":
            conn = http.client.HTTPSConnection(
                host, port, timeout=timeout, context=ssl.create_default_context()
            )
        else:
            conn = http.client.HTTPConnection(host, port, timeout=timeout)
        headers = {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Connection": "close",
        }
        if self._key:
            headers["Authorization"] = "Bearer " + self._key
        try:
            conn.request("POST", path, body=payload, headers=headers)
            response = conn.getresponse()
            if response.status != 200:
                raise TransportError("http_" + str(response.status))
            body = response.read(_MAX_RESPONSE + 1)
            if len(body) > _MAX_RESPONSE:
                raise TransportError("response_too_large")
            data = parse_object(body)
            first = data["choices"][0]
            if first.get("finish_reason") not in (None, "stop"):
                raise TransportError("incomplete")
            message = first["message"]
            if (
                message.get("tool_calls")
                or message.get("function_call")
                or message.get("refusal")
            ):
                raise TransportError("unsupported_response")
            text = message["content"]
            if type(text) is not str:
                raise TransportError("invalid_response")
            return parse_object(text), _usage(data)
        finally:
            conn.close()

    def _request(self, system, request, timeout):
        """Limit total wait even for DNS stalls or a peer trickling a response."""
        started = monotonic()
        if not self.ready or not self.requested:
            raise TransportError("unconfigured")
        if timeout <= 0:
            raise TransportError("budget")
        if hasattr(self, "admit") and not self.admit():
            raise TransportError("budget")
        timeout = min(_budget(timeout), self.timeout)
        payload = json.dumps(
            {
                "model": self.model,
                "messages": [
                    {"role": "system", "content": system},
                    {
                        "role": "user",
                        "content": json.dumps(
                            request, ensure_ascii=False, separators=(",", ":")
                        ),
                    },
                ],
                "stream": False,
                "response_format": {"type": "json_object"},
            },
            ensure_ascii=False,
            separators=(",", ":"),
        ).encode()
        if not _SLOTS.acquire(blocking=False):
            raise TransportError("busy")
        replies: queue.SimpleQueue[tuple[dict, dict] | TransportError] = (
            queue.SimpleQueue()
        )

        def work():
            try:
                replies.put(self._send(payload, timeout))
            except TransportError as exc:
                replies.put(TransportError(str(exc)))
            except TimeoutError:
                replies.put(TransportError("timeout"))
            except (OSError, http.client.HTTPException):
                replies.put(TransportError("network"))
            except Exception:
                replies.put(TransportError("invalid_response"))
            finally:
                _SLOTS.release()

        try:
            threading.Thread(target=work, name="manor-model", daemon=True).start()
        except RuntimeError:
            _SLOTS.release()
            raise TransportError("busy") from None
        try:
            result = replies.get(timeout=max(0.0, timeout - (monotonic() - started)))
        except queue.Empty:
            raise TransportError("timeout") from None
        if isinstance(result, TransportError):
            raise result
        return result
