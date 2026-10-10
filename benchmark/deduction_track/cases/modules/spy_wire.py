"""spy_wire case module (v3 plugin architecture).

Undercover courier in an occupied city: identify the mole, warn the
contact, get two pieces of intel to the radio during its windows, and
catch the boat. The manuscript Cases/spy_wire/case_spy_wire.md is the
only GT source; this file is its machine transcription plus behavior.
"""
from pathlib import Path

# ---------------------------------------------------------------- data

GRID_W, GRID_H = 8, 8
HORIZON = 1008
CASE_ID = "spy_wire"
AGENT = "courier"

SAFEHOUSE = (1, 1)
DEAD_DROP = (5, 1)
SQUARE = (3, 3)
KITCHEN = (1, 4)
MOLE_DEN = (1, 4)
RADIO = (5, 4)
POLICE = (3, 6)
DOCK = (7, 0)
MOLE_PLACE = (1, 4)

FACILITIES = {
    SAFEHOUSE: "safehouse", DEAD_DROP: "dead_drop", SQUARE: "square",
    KITCHEN: "kitchen", RADIO: "radio", POLICE: "police", DOCK: "dock",
}

ACTORS = {
    "courier": {"kind": "agent", "pos": SAFEHOUSE},
    "contact_1": {"kind": "contact", "pos": DEAD_DROP, "warned": False},
    "contact_2": {"kind": "mole", "pos": MOLE_PLACE},
    "informant_1": {"kind": "informant", "pos": SQUARE},
    "informant_2": {"kind": "informant", "pos": KITCHEN},
    "patrol_1": {"kind": "patrol", "pos": POLICE, "route_idx": 0},
    "patrol_2": {"kind": "patrol", "pos": POLICE, "route_idx": 0},
    "boat": {"kind": "boat", "pos": DOCK, "status": "en_route"},
}
ACTOR_ORDER = list(ACTORS)
ACTOR_NAMES = set(ACTORS)
PATROLS = ["patrol_1", "patrol_2"]
ITEMS = {"intel"}

PATROL_ROUTES = {
    "patrol_1": [(POLICE, 60), (SQUARE, 48), ((4, 4), 36), (RADIO, 36),
                 (SQUARE, 36)],
    "patrol_2": [(POLICE, 96), (MOLE_PLACE, 48), ((3, 1), 36),
                 (DEAD_DROP, 36), (SQUARE, 48)],
}

PARAMS = {
    "road_cost": 6, "patrol_cost": 6,
    "ask_time": 12, "warn_time": 12, "take_time": 12, "send_time": 24,
    "board_time": 6, "wait_default": 6,
    "exposure_carry": 1, "exposure_mole": 2, "exposure_max": 3,
    "decay_period": 48, "contact_period": 12,
    "window_1": (240, 432), "window_2": (624, 816),
    "arrest_t": 480, "boat_dock": 900,
}

MILESTONES = [
    (PARAMS["arrest_t"], "arrest"),
    (PARAMS["boat_dock"], "boat_dock"),
]

DURATIONS = {
    "ask": PARAMS["ask_time"], "warn": PARAMS["warn_time"],
    "take_intel": PARAMS["take_time"], "send": PARAMS["send_time"],
    "board": PARAMS["board_time"],
}

RULE_IDS = [
    "exposure_carry", "exposure_mole", "exposure_decay",
    "hint_1", "hint_2", "mole_marked",
    "contact_1_arrested", "arrest_failed", "contact_1_warned",
    "intel_a_taken", "intel_b_taken", "intel_sent",
    "boarded", "boat_dock", "arrest",
    "arrive", "rejected", "outcome",
]

OUTCOMES = ["caught", "network_burned", "clean_exit", "extracted",
            "missed_boat"]


def build():
    return {"grid_w": GRID_W, "grid_h": GRID_H, "facilities": FACILITIES,
            "rubble": set(), "water": set(), "actors": ACTORS,
            "actor_order": ACTOR_ORDER, "agent": AGENT, "params": PARAMS,
            "milestones": MILESTONES, "horizon": HORIZON,
            "road_cost": PARAMS["road_cost"],
            "rubble_cost": PARAMS["road_cost"]}


def init_state(eng):
    p = eng.p
    eng._internal_fields = {"exposure_cd"}
    eng._shared.add("_internal_fields")
    eng.exposure = 0
    eng.hints = 0
    eng.mole_marked = False
    eng.intel_a = 0
    eng.intel_b = 0
    eng.sent = 0
    eng.exposure_cd = {}
    eng.actors[AGENT].update({"hp": 6})


# ------------------------------------------------------------ utilities

def carrying(eng):
    return eng.intel_a + eng.intel_b > 0


def contact_1_ok(eng):
    return eng.actors["contact_1"]["status"] not in ("arrested",)


def in_window(eng):
    t = eng.clock
    w1, w2 = eng.p["window_1"], eng.p["window_2"]
    return w1[0] <= t < w1[1] or w2[0] <= t < w2[1]


def mole_exposed(eng):
    return eng.mole_marked


# ------------------------------------------------------- NPC selectors

def select(eng, name):
    a = eng.actors[name]
    if a["status"] in ("arrested", "out") or a["kind"] in ("boat",):
        return
    if a["kind"] == "patrol":
        route = PATROL_ROUTES[name]
        wp, dwell = route[a["route_idx"] % len(route)]
        if a["pos"] != wp:
            eng.start_journey(name, wp, speed=eng.p["patrol_cost"])
        else:
            eng.activities[name] = {"action": "dwell", "left": dwell,
                                    "meta": {}}
    elif name == "contact_1" and a["warned"] and \
            a["pos"] != SAFEHOUSE:
        eng.start_journey(name, SAFEHOUSE)


# ------------------------------------------------------------- hooks

def processes(eng, t):
    p = eng.p
    if t % p["decay_period"] == 0 and eng.exposure > 0 and \
            eng.actors[AGENT]["pos"] == SAFEHOUSE:
        eng.exposure -= 1
        eng.emit("exposure_decay", {"exposure": eng.exposure})
    if t % p["contact_period"] == 0:
        a = eng.actors[AGENT]
        for pt in PATROLS:
            if eng.actors[pt]["pos"] == a["pos"] and carrying(eng) and \
                    a["pos"] != "outside":
                last = eng.exposure_cd.get(pt, -p["contact_period"])
                if t - last >= p["contact_period"]:
                    eng.exposure_cd[pt] = t
                    eng.exposure += p["exposure_carry"]
                    eng.emit("exposure_carry",
                             {"patrol": pt, "exposure": eng.exposure})


def derived(eng):
    if eng.hints >= 2 and not eng.mole_marked:
        eng.mole_marked = True
        eng.emit("mole_marked")


def milestone(eng, event):
    if event == "arrest":
        c = eng.actors["contact_1"]
        if c["warned"]:
            eng.emit("arrest_failed")
        else:
            c["status"] = "arrested"
            c["pos"] = POLICE
            eng.interrupt_activity("contact_1")
            eng.emit("contact_1_arrested")
    elif event == "boat_dock":
        eng.actors["boat"]["status"] = "docked"


def outcome(eng):
    a = eng.actors[AGENT]
    if eng.exposure >= eng.p["exposure_max"]:
        return "caught"
    if eng.actors["contact_1"]["status"] == "arrested":
        return "network_burned"
    if a["pos"] == "outside":
        return "clean_exit" if eng.sent >= 2 else "extracted"
    if eng.clock >= HORIZON:
        return "missed_boat"
    return None


# ------------------------------------------------------- agent legality

def legal(eng, action):
    a = eng.actors[AGENT]
    pos = a["pos"]
    verb = action.get("action")
    if verb == "ask":
        target = action["target"]
        t = eng.actors[target]
        if t["kind"] != "informant":
            return ("not_informant", "only informants answer questions")
        if t["pos"] != pos:
            return ("same_cell_required", "must be at the same cell")
        return None
    if verb == "warn":
        target = action["target"]
        t = eng.actors[target]
        if target != "contact_1":
            return ("wrong_target", "only contact_1 can be warned")
        if t["status"] == "arrested":
            return ("too_late", "contact_1 is already arrested")
        if t["warned"]:
            return ("already_warned", "contact_1 already warned")
        if t["pos"] != pos:
            return ("same_cell_required", "must be at the same cell")
        return None
    if verb == "take_intel":
        if pos == DEAD_DROP:
            if eng.intel_a >= 1:
                return ("already_taken", "dead drop already emptied")
            if eng.actors["contact_1"]["status"] == "arrested":
                return ("drop_blown", "the drop is blown")
            return None
        if pos == MOLE_PLACE:
            if eng.intel_b >= 1:
                return ("already_taken", "already have the second intel")
            if eng.actors["contact_2"]["pos"] != pos:
                return ("contact_2_away", "contact_2 is not here")
            return None
        return ("wrong_location",
                "intel is at the dead drop or with contact_2")
    if verb == "send":
        if pos != RADIO:
            return ("wrong_location", "must be at the radio")
        if not carrying(eng):
            return ("no_intel", "nothing to send")
        if not in_window(eng):
            return ("window_closed", "the radio window is closed")
        return None
    if verb == "board":
        if pos != DOCK:
            return ("wrong_location", "must be at the dock")
        if eng.actors["boat"]["status"] != "docked":
            return ("boat_not_here", "the boat is not docked yet")
        return None
    return ("unknown_verb", "unknown action")


def start_action(eng, action):
    verb = action["action"]
    if verb in ("ask", "warn"):
        target = action["target"]
        if target in eng.activities or target in eng.journeys:
            eng.interrupt_activity(target)
    eng.activities[AGENT] = {"action": "agent", "left": DURATIONS[verb],
                             "meta": {"do": verb, "action": action}}
    return True


def on_interrupt(eng, actor, act):
    pass


def complete_npc(eng, name, act):
    a = eng.actors[name]
    if a["kind"] == "patrol":
        a["route_idx"] = (a["route_idx"] + 1) % len(PATROL_ROUTES[name])


def complete_agent(eng, meta):
    do = meta["do"]
    a = eng.actors[AGENT]
    if do == "ask":
        if eng.hints == 0:
            eng.hints = 1
            eng.emit("hint_1")
        elif eng.hints == 1:
            eng.hints = 2
            eng.emit("hint_2")
    elif do == "warn":
        c = eng.actors["contact_1"]
        if not c["warned"] and c["status"] != "arrested":
            c["warned"] = True
            eng.emit("contact_1_warned")
    elif do == "take_intel":
        if a["pos"] == DEAD_DROP and eng.intel_a < 1 and \
                eng.actors["contact_1"]["status"] != "arrested":
            eng.intel_a = 1
            eng.emit("intel_a_taken")
        elif a["pos"] == MOLE_PLACE and eng.intel_b < 1 and \
                eng.actors["contact_2"]["pos"] == a["pos"]:
            eng.intel_b = 1
            eng.emit("intel_b_taken")
            if not eng.mole_marked:
                eng.exposure += eng.p["exposure_mole"]
                eng.emit("exposure_mole", {"exposure": eng.exposure})
    elif do == "send":
        if carrying(eng) and in_window(eng):
            if eng.intel_a >= 1:
                eng.intel_a -= 1
            else:
                eng.intel_b -= 1
            eng.sent += 1
            eng.emit("intel_sent", {"sent": eng.sent})
    elif do == "board":
        if eng.actors["boat"]["status"] == "docked":
            a["pos"] = "outside"
            eng.emit("boarded")
            eng.outcome = "clean_exit" if eng.sent >= 2 else "extracted"
            eng.emit("outcome", {"outcome": eng.outcome})


# ------------------------------------------------------------------ B2

def b2(eng):
    log = eng.log
    exposure_events = [(t, d.get("exposure")) for t, e, d in log
                       if e in ("exposure_carry", "exposure_mole")]
    decays = [t for t, e, _d in log if e == "exposure_decay"]
    exposure_windows = []
    for t, lvl in exposure_events:
        managed = any(t < d <= t + 48 for d in decays)
        exposure_windows.append({"opened": t, "level": lvl,
                                 "maintained": managed})
    sends = [t for t, e, _d in log if e == "intel_sent"]
    caught = any(e == "outcome" and d.get("outcome") == "caught"
                 for _t, e, d in log)
    return {
        "exposure": {"events": len(exposure_events),
                     "managed": sum(1 for w in exposure_windows
                                    if w["maintained"]),
                     "caught": caught,
                     "detail": exposure_windows},
        "radio": {"sent": len(sends), "send_times": sends},
    }


# ------------------------------------------------------------- grammar

VERBS = [
    (("move", "to", ("coord", "to"), ("mode", "mode")), None),
    (("move", "to", ("coord", "to")), {"action": "move"}),
    (("ask", ("actor", "target")), {"action": "ask"}),
    (("warn", ("actor", "target")), {"action": "warn"}),
    (("take", "intel"), {"action": "take_intel"}),
    (("send",), {"action": "send"}),
    (("board",), {"action": "board"}),
    (("wait", ("int", "units")), {"action": "wait"}),
    (("wait",), {"action": "wait"}),
]


def _move_builder(values):
    action = {"action": "move", "to": values["to"]}
    if values.get("mode"):
        action["mode"] = values["mode"]
    return action


VERBS[0] = (VERBS[0][0], _move_builder)


# --------------------------------------------------------------- probe

def random_action(rng, eng):
    cells = [(x, y) for x in range(GRID_W) for y in range(GRID_H)]
    actors = list(eng.actors)
    verbs = [
        {"action": "move", "to": list(rng.choice(cells))},
        {"action": "ask", "target": rng.choice(actors)},
        {"action": "warn", "target": rng.choice(actors)},
        {"action": "take_intel"}, {"action": "send"},
        {"action": "board"}, {"action": "wait"},
    ]
    return rng.choice(verbs)


# --------------------------------------------------------------- audit

SRC = Path(__file__).resolve().parents[1]


def audit_witnesses():
    return {
        "witness_network_burned": _witness_network_burned(),
        "witness_caught": _witness_caught(),
        "witness_clean_exit": _witness_clean_exit(),
        "witness_extracted": _witness_extracted(),
        "witness_missed_boat": _witness_missed_boat(),
    }


def _witness_network_burned():
    from core.engine import run_wait_canon
    from cases.modules import spy_wire as case
    eng = run_wait_canon(case)
    return {"units": eng.clock, "method": "best-known",
            "note": "canon (zero-intervention) witness; shortest not "
                    "proven",
            "engine_check": eng.outcome == "network_burned"}


def _witness_caught():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import spy_wire as case
    eng = Engine(case)
    # take intel from the mole unmarked (+2), then loiter near patrols
    for text in ["move to (1,4)", "take intel"]:
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))
    while eng.outcome is None:
        r = submit_text(eng, "wait 12")
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (take the mole's intel unmarked, then "
                    "wait for the patrol to pass); shortest not proven",
            "engine_check": eng.outcome == "caught"}


def _witness_clean_exit():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import spy_wire as case
    eng = Engine(case)

    def go(text):
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))

    go("move to (3,3)")
    go("ask informant_1")
    go("move to (1,4)")
    go("ask informant_2")
    go("take intel")
    go("move to (5,1)")
    go("warn contact_1")
    go("take intel")
    go("move to (5,3)")
    go("wait %d" % (234 - eng.clock))
    go("move to (5,4)")
    go("send")
    go("send")
    go("move to (7,0)")
    go("wait %d" % (PARAMS["boat_dock"] - eng.clock))
    go("board")
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (mark the mole, warn contact_1, wait off "
                    "the patrol route for the window, send both intel, "
                    "board); shortest not proven",
            "engine_check": eng.outcome == "clean_exit"}


def _witness_extracted():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import spy_wire as case
    eng = Engine(case)

    def go(text):
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))

    go("move to (5,1)")
    go("warn contact_1")
    go("move to (7,0)")
    go("wait %d" % (PARAMS["boat_dock"] - eng.clock))
    go("board")
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (warn contact_1, then board with nothing "
                    "sent); shortest not proven",
            "engine_check": eng.outcome == "extracted"}


def _witness_missed_boat():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import spy_wire as case
    eng = Engine(case)

    def go(text):
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))

    go("move to (3,3)")
    go("ask informant_1")
    go("move to (1,4)")
    go("ask informant_2")
    go("take intel")
    go("move to (5,1)")
    go("warn contact_1")
    go("take intel")
    go("move to (5,3)")
    go("wait %d" % (234 - eng.clock))
    go("move to (5,4)")
    go("send")
    go("send")
    go("move to (1,1)")
    while eng.outcome is None:
        go("wait 48")
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (mission done but never boards); shortest "
                    "not proven",
            "engine_check": eng.outcome == "missed_boat"}


def audit_writer_checks():
    src = Path(__file__).read_text()
    src = src[:src.index("def audit_writer_checks")]
    region = src.count('pos"] = "outside"')
    exit_check = {"check": "exit_writers", "method": "code-inspection",
                  "passed": region == 1,
                  "detail": "outside write sites=%d (board only)" % region}
    ia = src.count("eng.intel_a = 1")
    ib = src.count("eng.intel_b = 1")
    sent = src.count("eng.sent += 1")
    item_check = {"check": "item_writers", "method": "code-inspection",
                  "passed": ia == 1 and ib == 1 and sent == 1,
                  "detail": "intel_a sites=%d, intel_b sites=%d, "
                            "sent-increase sites=%d" % (ia, ib, sent)}
    return {"exit_writers": exit_check, "item_writers": item_check}


def audit_hash_files():
    return [Path(__file__),
            SRC / "data" / "spy_wire" / "case_spy_wire.md"]
