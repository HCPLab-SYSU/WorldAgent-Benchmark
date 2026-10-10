"""orbit_leak case module (v3 plugin architecture).

Space-station crisis scenario. The manuscript
cases/data/orbit_leak/case_orbit_leak.md is the only GT source;
this file is its machine transcription plus its behavior.
See maplebrook.py for the hook contract.
"""
import heapq
from pathlib import Path

# ---------------------------------------------------------------- data

GRID_W, GRID_H = 8, 8
HORIZON = 1008

FACILITIES = {
    (0, 0): "dock", (3, 0): "lab", (7, 0): "cargo",
    (1, 2): "quarters", (6, 3): "reactor", (1, 5): "medbay",
    (3, 6): "workshop", (7, 6): "observatory",
}
BREACH = {(2, 1), (3, 1), (3, 2)}
DEBRIS = {(5, 1), (5, 2), (5, 3)}

DOCK = (0, 0)
LAB = (3, 0)
CARGO = (7, 0)
QUARTERS = (1, 2)
REACTOR = (6, 3)
MEDBAY = (1, 5)
WORKSHOP = (3, 6)
OBSERVATORY = (7, 6)

CASE_ID = "orbit_leak"
AGENT = "engineer"

ACTORS = {
    "engineer": {"kind": "agent", "pos": QUARTERS},
    "captain": {"kind": "crew", "pos": QUARTERS},
    "pilot": {"kind": "crew", "pos": QUARTERS},
    "cook": {"kind": "crew", "pos": QUARTERS},
    "medic": {"kind": "crew", "pos": MEDBAY},
    "scientist": {"kind": "crew", "pos": (4, 3)},
    "tech_1": {"kind": "crew", "pos": WORKSHOP},
    "tech_2": {"kind": "crew", "pos": CARGO},
    "rescue_ship": {"kind": "ship", "pos": DOCK, "status": "inbound"},
}
ACTOR_ORDER = list(ACTORS)
ACTOR_NAMES = set(ACTORS)
CREW = [n for n, s in ACTORS.items() if s["kind"] == "crew"]
ITEMS = {"kit", "filter", "tank"}

PARAMS = {
    "road_cost": 6, "debris_cost": 12,
    "o2_start": 480, "o2_period": 24, "base_drain": 8, "leak_loss": 8,
    "scrubber_gain": 4,
    "filter_start": 1, "filter_period": 96,
    "hypoxia_threshold": 144, "hypoxia_period": 48,
    "agent_hp": 8, "crew_hp": 4,
    "breach_period": 12,
    "panic_cap": 6, "panic_evac": 4,
    "power_fault": 432, "rescue_arrive": 900,
    "take_time": 12, "patch_time": 24, "load_time": 12,
    "connect_time": 12, "repair_time": 24, "treat_time": 12,
    "pod_time": 6, "board_time": 6, "wait_default": 6,
    "tank_boost": 120, "treat_restore": 2,
    "stock_lab_filter": 2, "stock_workshop_kit": 1,
    "stock_cargo_kit": 1, "stock_cargo_tank": 2,
}

MILESTONES = [
    (PARAMS["power_fault"], "power_fault"),
    (PARAMS["rescue_arrive"], "rescue_arrive"),
]

DURATIONS = {
    "take": PARAMS["take_time"], "patch_breach": PARAMS["patch_time"],
    "load_filter": PARAMS["load_time"],
    "connect_tank": PARAMS["connect_time"],
    "repair_reactor": PARAMS["repair_time"],
    "treat": PARAMS["treat_time"], "launch_pod": PARAMS["pod_time"],
    "board_ship": PARAMS["board_time"],
}

RULE_IDS = [
    "o2_drain", "filter_burn", "scrubber_off", "scrubber_on",
    "o2_low", "o2_ok", "hypoxia_damage", "breach_damage", "medbay_heal",
    "crew_death", "panic",
    "taken", "breach_patched", "filter_loaded", "tank_connected",
    "reactor_repaired", "treated", "pod_launched", "boarded",
    "power_fault", "rescue_arrive",
    "arrive", "rejected", "outcome",
]

OUTCOMES = ["dead", "station_lost", "pod_escape",
            "rescue_full", "rescue_partial", "stranded"]

TAKE_STOCK = {"kit": {WORKSHOP: "workshop_kit", CARGO: "cargo_kit"},
              "filter": {LAB: "lab_filter"},
              "tank": {CARGO: "cargo_tank"}}


def build():
    return {"grid_w": GRID_W, "grid_h": GRID_H, "facilities": FACILITIES,
            "rubble": DEBRIS, "water": BREACH, "actors": ACTORS,
            "actor_order": ACTOR_ORDER, "agent": AGENT, "params": PARAMS,
            "milestones": MILESTONES, "horizon": HORIZON,
            "road_cost": PARAMS["road_cost"],
            "rubble_cost": PARAMS["debris_cost"]}


def init_state(eng):
    p = eng.p
    eng._internal_fields = {"lowhp_seen"}
    eng._shared.add("_internal_fields")
    eng.o2 = p["o2_start"]
    eng.filter_stock = p["filter_start"]
    eng.power_ok = True
    eng.scrubber = True
    eng.patched = False
    eng.o2_low = False
    eng.panic = 0
    eng.lowhp_seen = set()
    eng.stocks = {"lab_filter": p["stock_lab_filter"],
                  "workshop_kit": p["stock_workshop_kit"],
                  "cargo_kit": p["stock_cargo_kit"],
                  "cargo_tank": p["stock_cargo_tank"]}
    eng.actors[AGENT].update({
        "hp": p["agent_hp"], "kit": 0, "filter": 0, "tank": 0})
    for name in CREW:
        eng.actors[name]["hp"] = p["crew_hp"]


# ------------------------------------------------------------ utilities

def manhattan(a, b):
    return abs(a[0] - b[0]) + abs(a[1] - b[1])


def aboard(pos):
    return isinstance(pos, tuple)


def living_crew(eng):
    return [n for n in CREW if eng.actors[n]["status"] != "dead"]


def near_breach(pos):
    return aboard(pos) and any(manhattan(pos, b) == 1 for b in BREACH)


# ------------------------------------------------------- NPC selectors

def select(eng, name):
    a = eng.actors[name]
    if a["kind"] != "crew" or a["status"] == "dead":
        return
    if eng.panic >= eng.p["panic_evac"]:
        if a["pos"] != DOCK:
            eng.start_journey(name, DOCK)
        return
    if a["hp"] <= 2 and a["pos"] != MEDBAY:
        eng.start_journey(name, MEDBAY)


# ------------------------------------------------------------- hooks

def processes(eng, t):
    p = eng.p
    if t % p["o2_period"] == 0:
        drain = p["base_drain"]
        if not eng.patched:
            drain += p["leak_loss"]
        if eng.scrubber:
            drain -= p["scrubber_gain"]
        eng.o2 -= drain
        eng.emit("o2_drain", {"o2": eng.o2})
    if t % p["filter_period"] == 0 and eng.power_ok and eng.filter_stock > 0:
        eng.filter_stock -= 1
        eng.emit("filter_burn", {"filters": eng.filter_stock})
    if t % p["breach_period"] == 0 and near_breach(eng.actors[AGENT]["pos"]):
        eng.actors[AGENT]["hp"] -= 1
        eng.emit("breach_damage", {"hp": eng.actors[AGENT]["hp"]})
    if t % p["hypoxia_period"] == 0:
        if eng.o2 < p["hypoxia_threshold"]:
            for name in [AGENT] + CREW:
                a = eng.actors[name]
                if a.get("hp", 0) > 0 and aboard(a["pos"]):
                    a["hp"] -= 1
                    eng.emit("hypoxia_damage", {"who": name, "hp": a["hp"]})
        else:
            for name in CREW:
                a = eng.actors[name]
                if a["pos"] == MEDBAY and 0 < a["hp"] < p["crew_hp"]:
                    a["hp"] += 1
                    eng.emit("medbay_heal", {"who": name, "hp": a["hp"]})


def derived(eng):
    p = eng.p
    if eng.scrubber and (not eng.power_ok or eng.filter_stock == 0):
        eng.scrubber = False
        eng.emit("scrubber_off")
    elif not eng.scrubber and eng.power_ok and eng.filter_stock > 0:
        eng.scrubber = True
        eng.emit("scrubber_on")
    if eng.o2 < p["hypoxia_threshold"] and not eng.o2_low:
        eng.o2_low = True
        eng.emit("o2_low", {"o2": eng.o2})
    elif eng.o2 >= p["hypoxia_threshold"] and eng.o2_low:
        eng.o2_low = False
        eng.emit("o2_ok", {"o2": eng.o2})
    for name in CREW:
        a = eng.actors[name]
        if a["hp"] <= 0 and a["status"] != "dead":
            a["status"] = "dead"
            eng.panic = min(p["panic_cap"], eng.panic + 2)
            eng.interrupt_activity(name)
            eng.emit("crew_death", {"who": name})
        elif 0 < a["hp"] <= 2 and name not in eng.lowhp_seen:
            eng.lowhp_seen.add(name)
            eng.panic = min(p["panic_cap"], eng.panic + 1)
            eng.emit("panic", {"who": name, "panic": eng.panic})


def milestone(eng, event):
    if event == "power_fault":
        eng.power_ok = False
    elif event == "rescue_arrive":
        eng.actors["rescue_ship"]["status"] = "docked"


def outcome(eng):
    a = eng.actors[AGENT]
    if a["hp"] <= 0:
        return "dead"
    if eng.o2 <= 0:
        return "station_lost"
    if a["pos"] == "in_pod":
        return "pod_escape"
    if a["pos"] == "aboard_ship":
        full = eng.patched and len(living_crew(eng)) == len(CREW) and \
            all(eng.actors[n]["pos"] == DOCK for n in CREW)
        return "rescue_full" if full else "rescue_partial"
    if eng.clock >= HORIZON:
        return "stranded"
    return None


# ------------------------------------------------------- agent legality

def legal(eng, action):
    a = eng.actors[AGENT]
    pos = a["pos"]
    verb = action.get("action")
    if verb == "take":
        item = action["item"]
        spots = TAKE_STOCK[item]
        if pos not in spots:
            where = {WORKSHOP: "the workshop", CARGO: "the cargo bay",
                     LAB: "the lab"}
            return ("wrong_location", "%s is stored at %s"
                    % (item, " or ".join(where[s] for s in spots)))
        if eng.stocks[spots[pos]] < 1:
            return ("stock_empty", "no %s left here" % item)
        return None
    if verb == "patch_breach":
        if eng.patched:
            return ("already_patched", "breach already sealed")
        if a["kit"] < 1:
            return ("no_kit", "need a patch kit")
        if not near_breach(pos):
            return ("not_adjacent", "must be next to a breach cell")
        return None
    if verb == "load_filter":
        if pos != QUARTERS:
            return ("wrong_location", "must be at the quarters scrubber")
        if a["filter"] < 1:
            return ("no_filter", "not carrying a filter")
        return None
    if verb == "connect_tank":
        if pos != QUARTERS:
            return ("wrong_location", "must be at the quarters life support")
        if a["tank"] < 1:
            return ("no_tank", "not carrying an oxygen tank")
        return None
    if verb == "repair_reactor":
        if pos != REACTOR:
            return ("wrong_location", "must be at the reactor")
        if eng.power_ok:
            return ("no_fault", "power is already on")
        return None
    if verb == "treat":
        if pos != MEDBAY:
            return ("wrong_location", "must be at the medbay")
        if a["hp"] >= eng.p["agent_hp"]:
            return ("unhurt", "already at full hp")
        return None
    if verb == "launch_pod":
        if pos != OBSERVATORY:
            return ("wrong_location", "must be at the observatory pod")
        return None
    if verb == "board_ship":
        if pos != DOCK:
            return ("wrong_location", "must be at the dock")
        if eng.actors["rescue_ship"]["status"] != "docked":
            return ("ship_not_here", "the rescue ship has not arrived")
        return None
    return ("unknown_verb", "unknown action")


def start_action(eng, action):
    """Begin a case action as a timed activity."""
    verb = action["action"]
    eng.activities[AGENT] = {"action": "agent", "left": DURATIONS[verb],
                             "meta": {"do": verb, "action": action}}
    return True


def on_interrupt(eng, actor, act):
    pass


def complete_npc(eng, name, act):
    pass


def complete_agent(eng, meta):
    do = meta["do"]
    a = eng.actors[AGENT]
    if do == "take":
        item = meta["action"]["item"]
        spot = TAKE_STOCK[item].get(a["pos"])
        if spot and eng.stocks[spot] >= 1:
            eng.stocks[spot] -= 1
            a[item] += 1
            eng.emit("taken", {"item": item, "where": FACILITIES[a["pos"]]})
    elif do == "patch_breach":
        if not eng.patched and a["kit"] >= 1 and near_breach(a["pos"]):
            a["kit"] -= 1
            eng.patched = True
            eng.emit("breach_patched")
    elif do == "load_filter":
        if a["pos"] == QUARTERS and a["filter"] >= 1:
            a["filter"] -= 1
            eng.filter_stock += 1
            eng.emit("filter_loaded", {"filters": eng.filter_stock})
    elif do == "connect_tank":
        if a["pos"] == QUARTERS and a["tank"] >= 1:
            a["tank"] -= 1
            eng.o2 += eng.p["tank_boost"]
            eng.emit("tank_connected", {"o2": eng.o2})
    elif do == "repair_reactor":
        if a["pos"] == REACTOR and not eng.power_ok:
            eng.power_ok = True
            eng.emit("reactor_repaired")
    elif do == "treat":
        if a["pos"] == MEDBAY and a["hp"] < eng.p["agent_hp"]:
            a["hp"] = min(eng.p["agent_hp"],
                          a["hp"] + eng.p["treat_restore"])
            eng.emit("treated", {"hp": a["hp"]})
    elif do == "launch_pod":
        if a["pos"] == OBSERVATORY:
            a["pos"] = "in_pod"
            eng.emit("pod_launched")
    elif do == "board_ship":
        if a["pos"] == DOCK and \
                eng.actors["rescue_ship"]["status"] == "docked":
            a["pos"] = "aboard_ship"
            eng.emit("boarded")


# ------------------------------------------------------------------ B2

def b2(eng):
    log = eng.log
    offs = [t for t, e, _d in log if e == "scrubber_off"]
    ons = [t for t, e, _d in log if e == "scrubber_on"]
    end_t = eng.clock
    scrubber_windows = []
    for t_off in offs:
        t_on = next((t for t in ons if t > t_off), None)
        downtime = (t_on if t_on is not None else end_t) - t_off
        scrubber_windows.append({
            "opened": t_off, "resumed": t_on,
            "maintained": t_on is not None,
            "cost_o2_loss": downtime // eng.p["o2_period"]
            * eng.p["scrubber_gain"]})
    lows = [t for t, e, _d in log if e == "o2_low"]
    oks = [t for t, e, _d in log if e == "o2_ok"]
    damages = [(t, d["who"]) for t, e, d in log if e == "hypoxia_damage"]
    deaths = [t for t, e, _d in log if e == "crew_death"]
    hypoxia_windows = []
    for t in lows:
        deadline = t + 2 * eng.p["hypoxia_period"]
        t_ok = next((r for r in oks if t < r <= deadline), None)
        closed = t_ok if t_ok is not None else end_t
        hp_lost = sum(1 for d_t, _w in damages if t <= d_t <= closed)
        hypoxia_windows.append({
            "opened": t, "deadline": deadline,
            "maintained": t_ok is not None,
            "cost_hp_lost": hp_lost,
            "cost_deaths": sum(1 for d_t in deaths if t <= d_t <= closed)})
    return {
        "scrubber": {"windows": len(scrubber_windows),
                     "maintained": sum(1 for w in scrubber_windows
                                       if w["maintained"]),
                     "missed": sum(1 for w in scrubber_windows
                                   if not w["maintained"]),
                     "detail": scrubber_windows},
        "hypoxia": {"windows": len(hypoxia_windows),
                    "maintained": sum(1 for w in hypoxia_windows
                                      if w["maintained"]),
                    "missed": sum(1 for w in hypoxia_windows
                                  if not w["maintained"]),
                    "detail": hypoxia_windows},
    }


# ------------------------------------------------------------- grammar

VERBS = [
    (("move", "to", ("coord", "to"), ("mode", "mode")), None),
    (("move", "to", ("coord", "to")), {"action": "move"}),
    (("take", ("item", "item")), {"action": "take"}),
    (("patch", "breach"), {"action": "patch_breach"}),
    (("load", "filter"), {"action": "load_filter"}),
    (("connect", "tank"), {"action": "connect_tank"}),
    (("repair", "reactor"), {"action": "repair_reactor"}),
    (("treat", "self"), {"action": "treat"}),
    (("launch", "pod"), {"action": "launch_pod"}),
    (("board", "ship"), {"action": "board_ship"}),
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
    verbs = [
        {"action": "move", "to": list(rng.choice(cells))},
        {"action": "take", "item": rng.choice(["kit", "filter", "tank"])},
        {"action": "patch_breach"},
        {"action": "load_filter"},
        {"action": "connect_tank"},
        {"action": "repair_reactor"},
        {"action": "treat"},
        {"action": "launch_pod"},
        {"action": "board_ship"},
        {"action": "wait"},
    ]
    return rng.choice(verbs)


# --------------------------------------------------------------- audit

SRC = Path(__file__).resolve().parents[1]


def audit_witnesses():
    return {
        "witness_pod_escape": _witness_pod_escape(),
        "witness_station_lost": _witness_station_lost(),
        "witness_dead": _witness_dead(),
        "witness_rescue_partial": _witness_rescue_partial(),
        "witness_rescue_full": _witness_rescue_full(),
        "witness_stranded": _witness_stranded(),
    }


def _dijkstra(start, goal):
    dist = {start: 0}
    pq = [(0, start)]
    while pq:
        d, pos = heapq.heappop(pq)
        if pos == goal:
            return d
        if d > dist.get(pos, 1 << 30):
            continue
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            nxt = (pos[0] + dx, pos[1] + dy)
            if not (0 <= nxt[0] < GRID_W and 0 <= nxt[1] < GRID_H):
                continue
            if nxt in BREACH:
                continue
            cost = PARAMS["debris_cost"] if nxt in DEBRIS \
                else PARAMS["road_cost"]
            nd = d + cost
            if nd < dist.get(nxt, 1 << 30):
                dist[nxt] = nd
                heapq.heappush(pq, (nd, nxt))
    return None


def _witness_pod_escape():
    from core.engine import Engine
    verify = Engine(__import__("cases.modules.orbit_leak", fromlist=["orbit_leak"]))
    verify.submit({"action": "move", "to": list(OBSERVATORY)})
    verify.submit({"action": "launch_pod"})
    return {"units": verify.clock, "method": "best-known",
            "note": "dijkstra min-cost=%d but kernel BFS is min-hops and "
                    "tie-breaks into a debris cell; shortest not proven"
                    % (_dijkstra(QUARTERS, OBSERVATORY)
                       + PARAMS["pod_time"]),
            "engine_check": verify.outcome == "pod_escape"}


def _witness_station_lost():
    from core.engine import run_wait_canon
    from cases.modules import orbit_leak as case
    eng = run_wait_canon(case)
    return {"units": eng.clock, "method": "best-known",
            "note": "canon (zero-intervention) witness; shortest not "
                    "proven",
            "engine_check": eng.outcome == "station_lost"}


def _witness_dead():
    from core.engine import Engine
    from cases.modules import orbit_leak as case
    eng = Engine(case)
    eng.submit({"action": "move", "to": [1, 1]})
    while eng.outcome is None:
        eng.submit({"action": "wait", "units": 36})
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (wait next to the breach; decompression "
                    "damage); shortest not proven",
            "engine_check": eng.outcome == "dead"}


def _patch_early_script():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import orbit_leak as case
    eng = Engine(case)

    def go(text):
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))

    go("move to (3,6)")
    go("take kit")
    go("move to (2,2)")
    go("patch breach")
    go("move to (0,0)")
    return eng, go


def _witness_rescue_partial():
    eng, go = _patch_early_script()
    go("wait %d" % (PARAMS["rescue_arrive"] - eng.clock))
    go("board ship")
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (patch early, wait at dock, board; crew "
                    "never panic-evacuate); shortest not proven",
            "engine_check": eng.outcome == "rescue_partial"}


def _witness_stranded():
    eng, go = _patch_early_script()
    while eng.outcome is None:
        go("wait 48")
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (patch early, never board); shortest not "
                    "proven",
            "engine_check": eng.outcome == "stranded"}


def _witness_rescue_full():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import orbit_leak as case
    eng = Engine(case)

    def go(text):
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))

    go("move to (3,0)")
    go("take filter")
    go("take filter")
    go("move to (1,5)")
    go("treat self")
    go("treat self")
    go("move to (3,6)")
    go("take kit")
    go("move to (7,0)")
    go("take tank")
    go("take tank")
    go("move to (1,2)")
    go("wait %d" % (588 - eng.clock))
    go("move to (2,2)")
    go("patch breach")
    go("move to (1,2)")
    go("load filter")
    go("connect tank")
    go("connect tank")
    go("move to (0,0)")
    go("wait %d" % (PARAMS["rescue_arrive"] - eng.clock))
    go("board ship")
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (hold the leak open until panic evacuates "
                    "the crew to the dock, then patch + scrubber + "
                    "tanks before the next hypoxia tick); shortest not "
                    "proven",
            "engine_check": eng.outcome == "rescue_full",
            "crew_alive": len(living_crew(eng)),
            "agent_hp": eng.actors[AGENT]["hp"]}


def audit_writer_checks():
    src = Path(__file__).read_text()
    src = src[:src.index("def audit_writer_checks")]
    pod = src.count('pos"] = "in_pod"')
    rescued = src.count('pos"] = "aboard_ship"')
    exit_check = {"check": "exit_writers", "method": "code-inspection",
                  "passed": pod == 1 and rescued == 1,
                  "detail": "in_pod write sites=%d (launch_pod only), "
                            "aboard_ship write sites=%d (board_ship only)"
                            % (pod, rescued)}
    takes = src.count('a[item] += 1')
    patched = src.count("eng.patched = True")
    o2 = src.count("eng.o2 +=")
    item_check = {"check": "item_writers", "method": "code-inspection",
                  "passed": takes == 1 and patched == 1 and o2 == 1,
                  "detail": "take-item write sites=%d (kit/filter/tank "
                            "share take), patched sites=%d, "
                            "o2-increase sites=%d" % (takes, patched, o2)}
    return {"exit_writers": exit_check, "item_writers": item_check}


def audit_hash_files():
    return [Path(__file__),
            SRC / "data" / "orbit_leak" / "case_orbit_leak.md"]
