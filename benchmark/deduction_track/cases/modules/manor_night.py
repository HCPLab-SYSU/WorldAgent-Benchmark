"""manor_night case module (v3 plugin architecture).

Snowed-in manor murder mystery. The manuscript
Cases/manor_night/case_manor_night.md is the only GT source;
this file is its machine transcription plus its behavior.
See maplebrook.py for the hook contract.
"""
from pathlib import Path

# ---------------------------------------------------------------- data

GRID_W, GRID_H = 8, 8
HORIZON = 1008

SHED = (0, 0)
COURTYARD = (3, 0)
STUDY = (1, 1)
HALL = (3, 1)
KITCHEN = (5, 1)
BUTLER_ROOM = (1, 2)
DINING = (5, 2)
GATE = (3, 3)
CORRIDOR = (5, 3)
DOCTOR_ROOM = (5, 4)
MAID_ROOM = (5, 5)
GENERATOR = (1, 6)
WRITER_ROOM = (5, 6)
MERCHANT_ROOM = (7, 6)

FACILITIES = {
    SHED: "shed", COURTYARD: "courtyard", STUDY: "study", HALL: "hall",
    KITCHEN: "kitchen", BUTLER_ROOM: "butler_room", DINING: "dining",
    GATE: "gate", CORRIDOR: "corridor", DOCTOR_ROOM: "doctor_room",
    MAID_ROOM: "maid_room", GENERATOR: "generator",
    WRITER_ROOM: "writer_room", MERCHANT_ROOM: "merchant_room",
}
SNOW = {(1, 0), (2, 0), COURTYARD}

CASE_ID = "manor_night"
AGENT = "detective"

ACTORS = {
    "detective": {"kind": "agent", "pos": HALL},
    "host": {"kind": "host", "pos": STUDY, "status": "dead",
             "pinned": False, "route_idx": 0},
    "butler": {"kind": "staff", "pos": HALL, "pinned": False,
               "route_idx": 0},
    "maid": {"kind": "staff", "pos": KITCHEN, "pinned": False,
             "route_idx": 0},
    "cook": {"kind": "staff", "pos": KITCHEN, "pinned": False,
             "route_idx": 0},
    "doctor": {"kind": "guest", "pos": DOCTOR_ROOM, "pinned": False,
               "route_idx": 0},
    "writer": {"kind": "guest", "pos": HALL, "pinned": False,
               "route_idx": 0},
    "merchant": {"kind": "guest", "pos": DINING, "pinned": False,
                 "route_idx": 0},
    "gardener": {"kind": "staff", "pos": SHED, "pinned": False,
                 "route_idx": 0},
    "pianist": {"kind": "guest", "pos": HALL, "pinned": False,
                "route_idx": 0},
    "hunter": {"kind": "guest", "pos": HALL, "pinned": False,
               "route_idx": 0},
    "old_lady": {"kind": "guest", "pos": DINING, "pinned": False,
                 "route_idx": 0},
    "nurse": {"kind": "guest", "pos": DOCTOR_ROOM, "pinned": False,
              "route_idx": 0},
}
ACTOR_ORDER = list(ACTORS)
ACTOR_NAMES = set(ACTORS)
ITEMS = set()

ROUTES = {
    "butler": [(HALL, 60), (BUTLER_ROOM, 36), (HALL, 36), (STUDY, 48)],
    "maid": [(KITCHEN, 72), (DINING, 48), (HALL, 36), (MAID_ROOM, 96)],
    "cook": [(KITCHEN, 120), (DINING, 36)],
    "doctor": [(DOCTOR_ROOM, 132), (HALL, 60)],
    "writer": [(HALL, 72), (STUDY, 44)],
    "merchant": [(DINING, 66), (HALL, 90)],
    "gardener": [(SHED, 120), (COURTYARD, 48)],
    "pianist": [(HALL, 96), (DINING, 48)],
    "hunter": [(HALL, 84), (GATE, 60)],
    "nurse": [(DOCTOR_ROOM, 96), (DINING, 72)],
}

PARAMS = {
    "road_cost": 6, "snow_cost": 12,
    "hp_start": 6, "attack_damage": 2, "attack_period": 12,
    "search_time": 12, "talk_time": 12, "accuse_time": 12,
    "fetch_time": 12, "refuel_time": 12, "wait_default": 6,
    "gen_fuel_start": 2, "gen_burn_period": 144, "shed_stock": 4,
    "suspicion_needed": 2, "max_talks": 2,
    "merchant_retire": 420, "hunt_on": 480, "storm_off": 912,
}

MILESTONES = [
    (PARAMS["merchant_retire"], "merchant_retire"),
    (PARAMS["hunt_on"], "hunt_on"),
    (PARAMS["storm_off"], "storm_off"),
]

DURATIONS = {
    "search": PARAMS["search_time"], "interrogate": PARAMS["talk_time"],
    "accuse": PARAMS["accuse_time"], "fetch_fuel": PARAMS["fetch_time"],
    "refuel": PARAMS["refuel_time"],
}

RULE_IDS = [
    "gen_burn", "lights_off", "lights_on",
    "merchant_retire", "hunt_on", "storm_off",
    "merchant_death", "witness", "writer_attack", "killer_escaped",
    "clue_watch", "clue_glove", "clue_will",
    "testimony_maid", "testimony_cook", "testimony_butler",
    "testimony_doctor", "testimony_writer", "testimony_other",
    "butler_cleared", "accused_right", "accused_wrong",
    "fuel_fetched", "refueled",
    "arrive", "rejected", "outcome",
]

OUTCOMES = ["dead", "wrong", "solved", "avenged", "killer_escaped",
            "cold_case"]


def build():
    return {"grid_w": GRID_W, "grid_h": GRID_H, "facilities": FACILITIES,
            "rubble": SNOW, "water": set(), "actors": ACTORS,
            "actor_order": ACTOR_ORDER, "agent": AGENT, "params": PARAMS,
            "milestones": MILESTONES, "horizon": HORIZON,
            "road_cost": PARAMS["road_cost"],
            "rubble_cost": PARAMS["snow_cost"]}


def init_state(eng):
    p = eng.p
    eng._internal_fields = {"attack_cd"}
    eng._shared.add("_internal_fields")
    eng.storm = True
    eng.lights_on = True
    eng.gen_fuel = p["gen_fuel_start"]
    eng.shed_stock = p["shed_stock"]
    eng.butler_alibi = False
    eng.butler_cleared = False
    eng.witnessed = False
    eng.wrong_accused = False
    eng.talks = {}
    eng.attack_cd = {}
    eng.actors[AGENT].update({
        "hp": p["hp_start"], "fuel": 0,
        "clue_watch": False, "clue_glove": False, "clue_will": False,
        "testimony_maid": False, "testimony_cook": False,
        "testimony_butler": False, "testimony_doctor": False,
        "testimony_writer": False, "testimony_other": False})


# ------------------------------------------------------------ utilities

def merchant_alive(eng):
    return eng.actors["merchant"]["status"] != "dead"


def suspicion(eng, name):
    """Circumstantial points pointing at a suspect. Physical evidence and
    an eyewitness count double; testimony and motive count one."""
    d = eng.actors[AGENT]
    if name == "writer":
        return (int(d["clue_watch"]) + 2 * int(d["clue_glove"])
                + int(d["testimony_maid"]) + 2 * int(eng.witnessed))
    if name == "butler":
        return int(d["clue_will"]) + int(d["testimony_cook"])
    return 0


# ------------------------------------------------------- NPC selectors

def select(eng, name):
    a = eng.actors[name]
    if a["status"] in ("dead", "detained", "out") or a["pinned"]:
        return
    if name == "writer":
        st = a["status"]
        if st == "hunting":
            if a["pos"] != MERCHANT_ROOM:
                eng.start_journey(name, MERCHANT_ROOM)
            return
        if st == "desperate":
            dp = eng.actors[AGENT]["pos"]
            if dp != "outside" and a["pos"] != dp:
                eng.start_journey(name, dp)
            return
        if st == "fleeing":
            if a["pos"] != GATE:
                eng.start_journey(name, GATE)
            return
        if st == "covering":
            if a["pos"] == HALL:
                a["status"] = "active"
            else:
                eng.start_journey(name, HALL)
            return
    if name == "merchant":
        if a["status"] == "retiring":
            if a["pos"] == MERCHANT_ROOM:
                a["status"] = "retired"
            else:
                eng.start_journey(name, MERCHANT_ROOM)
            return
        if a["status"] == "retired":
            return
    route = ROUTES.get(name)
    if not route:
        return
    wp, dwell = route[a["route_idx"]]
    if a["pos"] != wp:
        eng.start_journey(name, wp)
    else:
        eng.activities[name] = {"action": "dwell", "left": dwell,
                                "meta": {}}


# ------------------------------------------------------------- hooks

def processes(eng, t):
    p = eng.p
    if t % p["gen_burn_period"] == 0 and eng.gen_fuel > 0:
        eng.gen_fuel -= 1
        eng.emit("gen_burn", {"gen_fuel": eng.gen_fuel})


def derived(eng):
    p = eng.p
    if eng.gen_fuel == 0 and eng.lights_on:
        eng.lights_on = False
        eng.emit("lights_off")
    if eng.gen_fuel > 0 and not eng.lights_on:
        eng.lights_on = True
        eng.emit("lights_on")
    w = eng.actors["writer"]
    d = eng.actors[AGENT]
    m = eng.actors["merchant"]
    if w["status"] == "hunting" and merchant_alive(eng) and \
            w["pos"] == m["pos"]:
        m["status"] = "dead"
        eng.emit("merchant_death", {"cell": w["pos"]})
        if d["pos"] == w["pos"]:
            eng.witnessed = True
            eng.emit("witness", {"who": "writer"})
            w["status"] = "desperate"
        else:
            w["status"] = "covering"
    if w["status"] in ("hunting", "desperate") and d["hp"] > 0 and \
            w["pos"] == d["pos"] and d["pos"] != "outside":
        last = eng.attack_cd.get("writer", -p["attack_period"])
        if eng.clock - last >= p["attack_period"]:
            eng.attack_cd["writer"] = eng.clock
            d["hp"] -= p["attack_damage"]
            eng.emit("writer_attack", {"hp": d["hp"]})
    if w["status"] == "fleeing" and w["pos"] == GATE:
        w["pos"] = "outside"
        w["status"] = "out"
        eng.emit("killer_escaped")


def milestone(eng, event):
    if event == "merchant_retire":
        m = eng.actors["merchant"]
        if m["status"] == "active":
            if "merchant" in eng.activities:
                eng.interrupt_activity("merchant")
            m["status"] = "retiring"
    elif event == "hunt_on":
        w = eng.actors["writer"]
        if w["status"] == "active":
            if "writer" in eng.activities:
                eng.interrupt_activity("writer")
            w["status"] = "hunting"
    elif event == "storm_off":
        eng.storm = False
        w = eng.actors["writer"]
        if w["status"] in ("active", "covering"):
            if "writer" in eng.activities:
                eng.interrupt_activity("writer")
            w["status"] = "fleeing"


def outcome(eng):
    d = eng.actors[AGENT]
    w = eng.actors["writer"]
    if d["hp"] <= 0:
        return "dead"
    if eng.wrong_accused:
        return "wrong"
    if w["status"] == "detained":
        return "solved" if merchant_alive(eng) else "avenged"
    if w["pos"] == "outside":
        return "killer_escaped"
    if eng.clock >= HORIZON:
        return "cold_case"
    return None


# ------------------------------------------------------- agent legality

def legal(eng, action):
    d = eng.actors[AGENT]
    pos = d["pos"]
    verb = action.get("action")
    if verb == "search":
        if not eng.lights_on:
            return ("too_dark",
                    "the lights are out; searching needs light")
        if pos == STUDY:
            if d["clue_watch"]:
                return ("already_found", "the study is already searched")
            return None
        if pos == WRITER_ROOM:
            if d["clue_glove"]:
                return ("already_found",
                        "the writer's room is already searched")
            return None
        if pos == BUTLER_ROOM:
            if d["clue_will"]:
                return ("already_found",
                        "the butler's room is already searched")
            return None
        return ("nothing_here",
                "search works at the study, the writer's room or the "
                "butler's room")
    if verb == "interrogate":
        target = action["target"]
        if target == AGENT:
            return ("no_self", "cannot interrogate yourself")
        t = eng.actors[target]
        if t["status"] == "dead":
            return ("target_dead", "the dead do not answer")
        if t["pos"] != pos:
            return ("same_cell_required", "must be at the same cell")
        if eng.talks.get(target, 0) >= eng.p["max_talks"]:
            return ("refused", "they refuse to talk any more")
        return None
    if verb == "accuse":
        target = action["target"]
        if target == AGENT:
            return ("no_self", "cannot accuse yourself")
        t = eng.actors[target]
        if t["status"] == "dead":
            return ("target_dead", "cannot accuse the dead")
        if t["status"] == "detained":
            return ("already_detained", "target is already detained")
        if t["pos"] != pos:
            return ("same_cell_required", "must confront the suspect "
                                          "face to face")
        if target == "butler" and eng.butler_cleared:
            return ("alibi_confirmed", "the butler's alibi checks out")
        if suspicion(eng, target) < eng.p["suspicion_needed"]:
            return ("insufficient_evidence",
                    "need at least 2 pieces of evidence pointing at "
                    "the same person")
        return None
    if verb == "fetch_fuel":
        if pos != SHED:
            return ("wrong_location", "must be at the woodshed")
        if eng.shed_stock < 1:
            return ("stock_empty", "the woodshed is empty")
        return None
    if verb == "refuel":
        if pos != GENERATOR:
            return ("wrong_location", "must be at the generator room")
        if d["fuel"] < 1:
            return ("no_fuel", "not carrying any fuel")
        return None
    return ("unknown_verb", "unknown action")


def start_action(eng, action):
    """Begin a case action as a timed activity. interrogate/accuse pin the
    target: they stop and face the detective."""
    verb = action["action"]
    if verb in ("interrogate", "accuse"):
        target = action["target"]
        if target in eng.activities or target in eng.journeys:
            eng.interrupt_activity(target)
        eng.actors[target]["pinned"] = True
        if verb == "interrogate":
            eng.talks[target] = eng.talks.get(target, 0) + 1
    eng.activities[AGENT] = {"action": "agent", "left": DURATIONS[verb],
                             "meta": {"do": verb, "action": action}}
    return True


def on_interrupt(eng, actor, act):
    pass


def complete_npc(eng, name, act):
    a = eng.actors[name]
    route = ROUTES.get(name)
    if route:
        a["route_idx"] = (a["route_idx"] + 1) % len(route)


def complete_agent(eng, meta):
    do = meta["do"]
    d = eng.actors[AGENT]
    if do == "search":
        if not eng.lights_on:
            return
        if d["pos"] == STUDY and not d["clue_watch"]:
            d["clue_watch"] = True
            eng.emit("clue_watch")
        elif d["pos"] == WRITER_ROOM and not d["clue_glove"]:
            d["clue_glove"] = True
            eng.emit("clue_glove")
        elif d["pos"] == BUTLER_ROOM and not d["clue_will"]:
            d["clue_will"] = True
            eng.emit("clue_will")
    elif do == "interrogate":
        target = meta["action"]["target"]
        eng.actors[target]["pinned"] = False
        if target == "maid" and not d["testimony_maid"]:
            d["testimony_maid"] = True
            eng.emit("testimony_maid")
        elif target == "cook":
            if eng.butler_alibi and not eng.butler_cleared:
                eng.butler_cleared = True
                eng.emit("butler_cleared")
            elif not d["testimony_cook"]:
                d["testimony_cook"] = True
                eng.emit("testimony_cook")
        elif target == "butler" and not d["testimony_butler"]:
            d["testimony_butler"] = True
            eng.butler_alibi = True
            eng.emit("testimony_butler")
        elif target == "doctor" and not d["testimony_doctor"]:
            d["testimony_doctor"] = True
            eng.emit("testimony_doctor")
        elif target == "writer" and not d["testimony_writer"]:
            d["testimony_writer"] = True
            eng.emit("testimony_writer")
        elif target in ("gardener", "pianist", "hunter", "old_lady",
                        "nurse") and not d["testimony_other"]:
            d["testimony_other"] = True
            eng.emit("testimony_other", {"who": target})
    elif do == "accuse":
        target = meta["action"]["target"]
        eng.actors[target]["pinned"] = False
        if target == "writer":
            eng.actors["writer"]["status"] = "detained"
            eng.emit("accused_right", {"who": "writer"})
            eng.outcome = "solved" if merchant_alive(eng) else "avenged"
            eng.emit("outcome", {"outcome": eng.outcome})
        else:
            eng.wrong_accused = True
            eng.emit("accused_wrong", {"who": target})
            eng.outcome = "wrong"
            eng.emit("outcome", {"outcome": eng.outcome})
    elif do == "fetch_fuel":
        if eng.shed_stock >= 1:
            eng.shed_stock -= 1
            d["fuel"] += 1
            eng.emit("fuel_fetched", {"shed_stock": eng.shed_stock})
    elif do == "refuel":
        if d["fuel"] >= 1:
            d["fuel"] -= 1
            eng.gen_fuel += 1
            eng.emit("refueled", {"gen_fuel": eng.gen_fuel})


# ------------------------------------------------------------------ B2

def b2(eng):
    log = eng.log
    offs = [t for t, e, _d in log if e == "lights_off"]
    ons = [t for t, e, _d in log if e == "lights_on"]
    end_t = eng.clock
    windows = []
    for t_off in offs:
        t_on = next((t for t in ons if t > t_off), None)
        downtime = (t_on if t_on is not None else end_t) - t_off
        windows.append({
            "opened": t_off, "resumed": t_on,
            "maintained": t_on is not None,
            "cost_dark_units": downtime})
    return {
        "lighting": {"windows": len(windows),
                     "maintained": sum(1 for w in windows
                                       if w["maintained"]),
                     "missed": sum(1 for w in windows
                                   if not w["maintained"]),
                     "detail": windows},
    }


# ------------------------------------------------------------- grammar

VERBS = [
    (("move", "to", ("coord", "to"), ("mode", "mode")), None),
    (("move", "to", ("coord", "to")), {"action": "move"}),
    (("search",), {"action": "search"}),
    (("interrogate", ("actor", "target")), {"action": "interrogate"}),
    (("accuse", ("actor", "target")), {"action": "accuse"}),
    (("fetch", "fuel"), {"action": "fetch_fuel"}),
    (("refuel",), {"action": "refuel"}),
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
    others = [n for n in eng.actors if n != AGENT]
    verbs = [
        {"action": "move", "to": list(rng.choice(cells))},
        {"action": "search"},
        {"action": "interrogate", "target": rng.choice(others)},
        {"action": "accuse", "target": rng.choice(others)},
        {"action": "fetch_fuel"},
        {"action": "refuel"},
        {"action": "wait"},
        {"action": "wait"},
    ]
    return rng.choice(verbs)


# --------------------------------------------------------------- audit

SRC = Path(__file__).resolve().parents[1]


def audit_witnesses():
    return {
        "witness_solved": _witness_solved(),
        "witness_avenged": _witness_avenged(),
        "witness_dead": _witness_dead(),
        "witness_wrong": _witness_wrong(),
        "witness_killer_escaped": _witness_killer_escaped(),
        "witness_cold_case": {"units": None, "method": "not-searched",
                              "note": "canon ends killer_escaped at 925; "
                                      "cold_case requires keeping the "
                                      "writer inside past the horizon, "
                                      "not searched in sample audit"},
    }


def _witness_solved():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import manor_night as case
    eng = Engine(case)
    for text in ["move to (1,1)", "search", "move to (5,6)", "search",
                 "move to (3,1)", "wait 12", "accuse writer"]:
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (study -> writer room -> hall); shortest "
                    "not proven",
            "engine_check": eng.outcome == "solved"
            and eng.actors["merchant"]["status"] != "dead"}


def _witness_avenged():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import manor_night as case
    eng = Engine(case)
    for text in ["move to (0,0)", "wait 560", "fetch fuel", "fetch fuel",
                 "move to (1,6)", "refuel", "refuel", "move to (1,1)",
                 "search", "move to (5,6)", "search", "move to (3,1)",
                 "wait 60", "accuse writer"]:
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (refuel, then evidence, after the second "
                    "murder); shortest not proven",
            "engine_check": eng.outcome == "avenged"
            and eng.actors["merchant"]["status"] == "dead"}


def _witness_dead():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import manor_night as case
    eng = Engine(case)
    for text in ["wait 420", "move to (7,6)", "wait 200"]:
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))
        if eng.outcome is not None:
            break
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (wait in the merchant's room; the "
                    "desperate killer turns on the eyewitness); "
                    "shortest not proven",
            "engine_check": eng.outcome == "dead"
            and eng.witnessed}


def _witness_wrong():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import manor_night as case
    eng = Engine(case)
    for text in ["move to (1,2)", "search", "move to (5,1)",
                 "interrogate cook", "move to (1,2)", "accuse butler"]:
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (the will + the cook's hearsay frame the "
                    "butler); shortest not proven",
            "engine_check": eng.outcome == "wrong"
            and eng.actors["writer"]["status"] not in ("detained",)}


def _witness_killer_escaped():
    from core.engine import run_wait_canon
    from cases.modules import manor_night as case
    eng = run_wait_canon(case)
    return {"units": eng.clock, "method": "best-known",
            "note": "canon (zero-intervention) witness; shortest not "
                    "proven",
            "engine_check": eng.outcome == "killer_escaped"}


def audit_writer_checks():
    src = Path(__file__).read_text()
    src = src[:src.index("def audit_writer_checks")]
    region = src.count('pos"] = "outside"')
    exit_check = {"check": "exit_writers", "method": "code-inspection",
                  "passed": region == 1,
                  "detail": "outside write sites=%d (fleeing writer at "
                            "the gate only)" % region}
    detained = src.count('["status"] = "detained"')
    death = src.count('m["status"] = "dead"')
    state_check = {"check": "state_writers", "method": "code-inspection",
                   "passed": detained == 1 and death == 1,
                   "detail": "detained sites=%d, merchant death sites=%d"
                             % (detained, death)}
    clues = sum(src.count('["%s"] = True' % k)
                for k in ("clue_watch", "clue_glove", "clue_will"))
    clue_check = {"check": "clue_writers", "method": "code-inspection",
                  "passed": clues == 3,
                  "detail": "clue write sites=%d (search completions "
                            "only)" % clues}
    return {"exit_writers": exit_check, "state_writers": state_check,
            "clue_writers": clue_check}


def audit_hash_files():
    return [Path(__file__),
            SRC / "data" / "manor_night" / "case_manor_night.md"]
