"""Open action language: a bounded compositional grammar (generic).

Verb surface is case data: case.VERBS is a list of (template, builder).
Template items are literals ("move") or typed slots:
  ("coord", key) | ("actor", key) | ("actor_self", key) |
  ("item", key) | ("int", key) | ("mode", key)
Builder is a dict merged with the slot values, or a callable(values).

Failures split into two ledgers (DESIGN §2.5): syntax (malformed text)
and grounding (well-formed but does not hold against the world —
engine legal_check codes plus references to unknown identifiers).
"""
import re

SYNTAX_CODES = {"unknown_verb", "bad_syntax", "bad_arity", "bad_number"}

_COORD = re.compile(r"^\((\d+),(\d+)\)$")


def classify(code):
    if code in SYNTAX_CODES:
        return "syntax"
    return "grounding"


def _match_slot(kind, token, case):
    if kind == "coord":
        m = _COORD.match(token)
        if not m:
            return ("error", "bad_syntax", "bad coordinate")
        return ("ok", [int(m.group(1)), int(m.group(2))])
    if kind == "actor":
        if token not in case.ACTOR_NAMES:
            return ("error", "unknown_actor", token)
        return ("ok", token)
    if kind == "actor_self":
        if token == "self":
            return ("ok", case.build()["agent"])
        if token not in case.ACTOR_NAMES:
            return ("error", "unknown_actor", token)
        return ("ok", token)
    if kind == "item":
        if token not in case.ITEMS:
            return ("error", "unknown_item", token)
        return ("ok", token)
    if kind == "int":
        if not token.isdigit() or int(token) < 1:
            return ("error", "bad_number", token)
        return ("ok", int(token))
    if kind == "mode":
        if token not in ("direct", "step"):
            return ("error", "bad_syntax", "mode must be direct|step")
        return ("ok", token)
    return ("error", "bad_syntax", "unknown slot kind")


def parse(text, case=None):
    """parse(text) -> ("ok", action_dict) | ("error", code, detail)."""
    if case is None:
        from cases.modules import maplebrook as case
    tokens = text.strip().lower().split()
    if not tokens:
        return ("error", "bad_syntax", "empty command")
    first_literal = tokens[0]
    any_prefix = False
    any_arity = False
    first_type_error = None
    for template, builder in case.VERBS:
        literals = [t for t in template if isinstance(t, str)]
        if literals and literals[0] == first_literal:
            any_prefix = True
        if len(tokens) != len(template):
            prefix_ok = all(
                not isinstance(want, str) or i >= len(tokens)
                or tokens[i] == want
                for i, want in enumerate(template))
            if literals and literals[0] == first_literal and prefix_ok:
                any_arity = True
            continue
        values = {}
        failed = None
        for want, got in zip(template, tokens):
            if isinstance(want, str):
                if want != got:
                    failed = ("literal", None, None)
                    break
            else:
                kind, key = want
                status, *rest = _match_slot(kind, got, case)
                if status == "error":
                    failed = ("type", rest[0], rest[1])
                    break
                values[key] = rest[0]
        if failed is None:
            action = builder(values) if callable(builder) else \
                dict(builder, **values)
            return ("ok", action)
        if failed[0] == "type" and first_type_error is None:
            first_type_error = (failed[1], failed[2])
    if first_type_error is not None:
        code, detail = first_type_error
        return ("error", code, detail)
    if any_arity:
        return ("error", "bad_arity", "wrong number of arguments")
    if any_prefix:
        return ("error", "bad_syntax", "malformed command")
    return ("error", "unknown_verb", first_literal)


def submit_text(engine, text, case=None):
    """Grammar + engine in one call. Syntax failures are rejections too:
    the world advances by wait_default (submitting garbage is never a
    free pause, same rule as grounding rejections)."""
    result = parse(text, case or engine.case)
    if result[0] == "error":
        _, code, detail = result
        engine.emit("rejected", {"text": text, "code": code,
                                 "reason": detail})
        start = engine.clock
        engine._run_until(start + engine.p["wait_default"])
        return {"accepted": False, "code": code, "reason": detail,
                "clock": engine.clock,
                "events": [e for e in engine.log if e[0] > start],
                "interrupted": False, "outcome": engine.outcome}
    return engine.submit(result[1])
