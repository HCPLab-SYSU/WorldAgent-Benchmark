"""maplebrook_eve case module (v3 plugin architecture).

A case module provides everything the generic kernel (engine.py) needs
to run this specific world:

- build/params/data: grid, actors, params, milestones;
- hooks: init_state, select (NPC), processes, derived, milestone,
  legal, start_action, complete_agent, complete_npc, on_interrupt,
  outcome, b2, agent_exit;
- case surfaces for other modules: VERBS (grammar), ITEMS, RULE_IDS
  (predict), b2 (evaluate), random_action (probe), audit checks
  (audit).

The manuscript cases/data/maplebrook_eve/case_maplebrook_eve.md is the only
GT source; this file is its machine transcription plus its behavior.
"""
import hashlib
import heapq
from pathlib import Path

# ---------------------------------------------------------------- data

GRID_W, GRID_H = 8, 8
HORIZON = 1008
CASE_ID = "maplebrook_eve"

FACILITIES = {
    (1, 1): "fire_station", (5, 1): "hospital", (1, 5): "police",
    (6, 6): "water_plant", (3, 3): "gas_station",
    (2, 1): "home_a", (4, 1): "home_b", (2, 4): "home_c", (5, 4): "home_d",
    (4, 5): "market", (3, 0): "checkpoint_n", (3, 7): "checkpoint_s",
    (6, 1): "sewer",
}
RUBBLE = {(3, 2), (2, 3), (4, 3), (3, 5)}
WATER = {(7, y) for y in range(1, 7)}

CHECKPOINTS = [(3, 0), (3, 7)]
SEWER = (6, 1)
GAS_STATION = (3, 3)
HOSPITAL = (5, 1)
WATER_PLANT = (6, 6)
FIRE_STATION = (1, 1)
POLICE = (1, 5)
MARKET = (4, 5)

AGENT = "firefighter"

ACTORS = {
    "firefighter": {"kind": "agent", "pos": (1, 1)},
    "doctor": {"kind": "doctor", "pos": (5, 1), "meds": 4},
    "cop": {"kind": "cop", "pos": (1, 5)},
    "reporter": {"kind": "reporter", "pos": (4, 5)},
    "civilian_1": {"kind": "civilian", "status": "home", "pos": (2, 1), "home": (2, 1)},
    "civilian_2": {"kind": "civilian", "status": "home", "pos": (2, 1), "home": (2, 1)},
    "civilian_3": {"kind": "civilian", "status": "home", "pos": (4, 1), "home": (4, 1)},
    "civilian_4": {"kind": "civilian", "status": "home", "pos": (2, 4), "home": (2, 4)},
    "civilian_5": {"kind": "civilian", "status": "home", "pos": (2, 4), "home": (2, 4)},
    "civilian_6": {"kind": "civilian", "status": "home", "pos": (5, 4), "home": (5, 4)},
}
ACTOR_ORDER = list(ACTORS)
ACTOR_NAMES = set(ACTORS)
ITEMS = {"supplies", "serum", "passes", "samples"}

PARAMS = {
    "road_cost": 6, "rubble_cost": 12,
    "flee_cost": 12, "zombie_cost": 12,
    "exposure_period": 48, "exposure_threshold": 3,
    "incubation": 72,
    "contam_speed": 24,
    "fire_spread_period": 36, "burnout": 72,
    "panic_publish": 4, "panic_cap": 10,
    "panic_flee": 5, "panic_fire": 6, "panic_hunker": 7,
    "tank_capacity": 10, "extinguish_cost": 2, "extinguish_time": 12,
    "refill_time": 12, "repair_time": 12, "purge_time": 36,
    "sample_time": 12, "serum_time": 24, "serum_yield": 2,
    "pass_apply": 12, "pass_review": 12,
    "give_time": 6, "rescue_time": 6, "barricade_time": 18, "barricade_cost": 2,
    "fight_time": 12, "take_supplies_time": 6, "treat_time": 12,
    "sewer_time": 36, "sewer_exposure": 2, "wait_default": 6,
    "reporter_go": 216, "reporter_investigate": 12,
    "cordon_1": 288, "pump_fail": 432, "wind_shift": 504, "cordon_2": 576,
    "max_followers": 2,
    "stock_fire_station": 6, "stock_market": 6,
    "town_lost_burning": 5,
    "hero_saved": 4, "hero_escorted": 2,
}

MILESTONES = [
    (PARAMS["reporter_go"], "reporter_go"),
    (PARAMS["cordon_1"], "cordon_1"),
    (PARAMS["pump_fail"], "pump_fail"),
    (PARAMS["wind_shift"], "wind_shift"),
    (PARAMS["cordon_2"], "cordon_2"),
]

DURATIONS = {
    "extinguish": PARAMS["extinguish_time"], "refill": PARAMS["refill_time"],
    "repair_pump": PARAMS["repair_time"], "purge_tank": PARAMS["purge_time"],
    "collect_sample": PARAMS["sample_time"],
    "synthesize_serum": PARAMS["serum_time"], "use_serum": PARAMS["give_time"],
    "apply_pass": PARAMS["pass_apply"], "give": PARAMS["give_time"],
    "rescue": PARAMS["rescue_time"], "build_barricade": PARAMS["barricade_time"],
    "fight": PARAMS["fight_time"], "take_supplies": PARAMS["take_supplies_time"],
}

RULE_IDS = [
    "contaminated", "exposure", "incubating", "turned", "witness",
    "publish", "flee", "stuck", "exit", "attack", "ignite", "burnout",
    "gas_fire", "extinguished", "refilled", "pump_repaired", "tank_purged",
    "sample_collected", "serum_synthesized", "serum_used", "pass_issued",
    "given", "rescued", "barricade_built", "zombie_down", "supplies_taken",
    "cop_escort", "doctor_fetch", "treated", "sewer_traversed",
    "arrive", "rejected", "outcome",
    "reporter_go", "cordon_1", "cordon_2", "pump_fail", "wind_shift",
]

OUTCOMES = ["overrun", "town_lost", "hero", "escape", "trapped"]


def build():
    return {"grid_w": GRID_W, "grid_h": GRID_H, "facilities": FACILITIES,
            "rubble": RUBBLE, "water": WATER, "actors": ACTORS,
            "actor_order": ACTOR_ORDER, "agent": AGENT, "params": PARAMS,
            "milestones": MILESTONES, "horizon": HORIZON,
            "road_cost": PARAMS["road_cost"],
            "rubble_cost": PARAMS["rubble_cost"]}


def init_state(eng):
    p = eng.p
    eng._internal_fields = {"patrol_index", "cop_phase", "reporter_phase"}
    eng._shared.add("_internal_fields")
    eng.cells[WATER_PLANT]["contaminated"] = True
    eng.panic = 0
    eng.published = False
    eng.wind = "E"
    eng.cordon = 0
    eng.pump_hw = True
    eng.purging = False
    eng.tank_dirty = True
    eng.stocks = {"fire_station": p["stock_fire_station"],
                  "market": p["stock_market"]}
    eng.escaped = []
    eng.escorted_out = 0
    eng.patrol_index = 0
    eng.cop_phase = "patrol"
    eng.reporter_phase = "idle"
    eng.contam_arrival = {}
    for pos in eng.cells:
        d = manhattan(pos, WATER_PLANT)
        eng.contam_arrival.setdefault(p["contam_speed"] * d, []).append(pos)
    eng._shared.add("contam_arrival")
    a = eng.actors[AGENT]
    a.update({"water": p["tank_capacity"], "supplies": 0, "samples": 0,
              "serum": 0, "passes": 0})
    eng.actors["doctor"]["meds"] = 4


# ------------------------------------------------------------ utilities

def manhattan(a, b):
    return abs(a[0] - b[0]) + abs(a[1] - b[1])


def living(eng, name):
    a = eng.actors[name]
    return a["infection"] in (None, "incubating") and a["status"] != "out"


def zombies(eng):
    return [n for n, a in eng.actors.items()
            if a["infection"] == "turned" and a["status"] != "down"]


def burning(eng):
    return [pos for pos, c in eng.cells.items() if c["fire"] is not None]


def pump_on(eng):
    return eng.pump_hw and not eng.purging


def infect(eng, name, via):
    a = eng.actors[name]
    if a["infection"] is not None:
        return False
    a["infection"] = "incubating"
    a["incubation_end"] = eng.clock + eng.p["incubation"]
    eng.emit("incubating", {"who": name, "via": via})
    return True


# ------------------------------------------------------- NPC selectors

def select(eng, name):
    if eng.actors[name]["status"] == "down":
        return
    kind = eng.actors[name]["kind"]
    if eng.actors[name]["infection"] == "turned" or kind == "zombie":
        _select_zombie(eng, name)
    elif kind == "doctor":
        _select_doctor(eng, name)
    elif kind == "cop":
        _select_cop(eng, name)
    elif kind == "reporter":
        _select_reporter(eng, name)
    elif kind == "civilian":
        _select_civilian(eng, name)


def _select_doctor(eng, name):
    a = eng.actors[name]
    if a["meds"] <= 0:
        if a["pos"] == MARKET:
            a["meds"] = 4
            eng.emit("doctor_fetch", {"who": name})
        else:
            eng.start_journey(name, MARKET)
        return
    patients = [n for n, o in eng.actors.items()
                if o["pos"] == a["pos"] and o["infection"] == "incubating"
                and n != name]
    if patients and a["pos"] == HOSPITAL:
        eng.activities[name] = {"action": "treat",
                                "left": eng.p["treat_time"],
                                "meta": {"target": patients[0]}}
    elif a["pos"] != HOSPITAL and a["status"] != "out":
        eng.start_journey(name, HOSPITAL)


def _select_cop(eng, name):
    a = eng.actors[name]
    if eng.panic >= eng.p["panic_hunker"]:
        if a["pos"] != POLICE:
            eng.start_journey(name, POLICE)
        return
    if eng.panic >= eng.p["panic_flee"]:
        if a["followers"]:
            cp = min(CHECKPOINTS, key=lambda c: manhattan(a["pos"], c))
            if a["pos"] == cp and not exit_allowed(eng, a["followers"][0]):
                for f in list(a["followers"]):
                    eng.actors[f]["follower_of"] = None
                    if eng.actors[f]["status"] == "following":
                        eng.actors[f]["status"] = "stuck"
                        eng.emit("stuck", {"who": f})
                a["followers"] = []
                return
            eng.start_journey(name, cp, speed=eng.p["flee_cost"])
            return
        fleeing = [n for n, o in eng.actors.items()
                   if o["kind"] == "civilian" and o["status"] == "fleeing"
                   and living(eng, n)]
        if fleeing:
            fleeing.sort(key=lambda n: (manhattan(a["pos"],
                                                  eng.actors[n]["pos"]),
                                        eng.actors[n]["id"]))
            target = fleeing[0]
            if a["pos"] == eng.actors[target]["pos"]:
                eng.actors[target]["status"] = "following"
                eng.actors[target]["follower_of"] = name
                a["followers"].append(target)
                eng.emit("cop_escort", {"cop": name, "who": target})
            else:
                eng.start_journey(name, eng.actors[target]["pos"],
                                  speed=eng.p["flee_cost"])
            return
    waypoints = [(1, 5), (2, 5), (3, 5), (3, 4), (3, 3), (3, 4), (4, 4),
                 (4, 5), (4, 4), (3, 4), (3, 3), (3, 4), (3, 5), (2, 5)]
    goal = waypoints[eng.patrol_index % len(waypoints)]
    if a["pos"] == goal:
        eng.patrol_index += 1
        goal = waypoints[eng.patrol_index % len(waypoints)]
    eng.start_journey(name, goal)


def _select_reporter(eng, name):
    a = eng.actors[name]
    if eng.reporter_phase == "go":
        if a["pos"] == WATER_PLANT:
            eng.reporter_phase = "investigating"
            eng.activities[name] = {"action": "investigate",
                                    "left": eng.p["reporter_investigate"],
                                    "meta": {}}
        else:
            eng.start_journey(name, WATER_PLANT)
    elif eng.reporter_phase == "published":
        if a["pos"] != MARKET:
            eng.start_journey(name, MARKET)
        else:
            eng.reporter_phase = "done"


def _select_civilian(eng, name):
    a = eng.actors[name]
    if a["status"] != "home" or a["infection"] is not None:
        return
    zombie_near = any(manhattan(a["pos"], eng.actors[z]["pos"]) <= 2
                      for z in zombies(eng))
    if eng.panic >= eng.p["panic_flee"] or zombie_near:
        a["status"] = "fleeing"
        cp = min(CHECKPOINTS, key=lambda c: manhattan(a["pos"], c))
        eng.start_journey(name, cp, speed=eng.p["flee_cost"])
        eng.emit("flee", {"who": name, "to": cp})


def _select_zombie(eng, name):
    a = eng.actors[name]
    targets = [n for n in eng.actors if n != name and living(eng, n)]
    if not targets:
        return
    targets.sort(key=lambda n: (manhattan(a["pos"], eng.actors[n]["pos"]),
                                eng.actors[n]["id"]))
    victim = targets[0]
    vpos = eng.actors[victim]["pos"]
    if vpos == a["pos"]:
        return
    eng.start_journey(name, vpos, speed=eng.p["zombie_cost"],
                      avoid_barricade=True)


# ------------------------------------------------------------- hooks

def processes(eng, t):
    for pos in eng.contam_arrival.get(t, []):
        if eng.tank_dirty:
            eng.cells[pos]["contaminated"] = True
            eng.emit("contaminated", {"cell": pos})
    if t % eng.p["exposure_period"] == 0 and eng.tank_dirty:
        for name, a in eng.actors.items():
            if a["kind"] == "civilian" and a["status"] == "home" and \
                    eng.cells[a["pos"]]["contaminated"]:
                a["exposure"] += 1
                eng.emit("exposure", {"who": name, "n": a["exposure"]})
    fan = {"E": [(1, -1), (1, 0), (1, 1)], "W": [(-1, -1), (-1, 0), (-1, 1)]}
    for pos, cell in list(eng.cells.items()):
        if cell["fire"] is None:
            continue
        age = t - cell["fire"]
        if age == eng.p["burnout"]:
            cell["fire"] = None
            cell["ash"] = True
            eng.emit("burnout", {"cell": pos})
        elif 0 < age < eng.p["burnout"] and \
                age % eng.p["fire_spread_period"] == 0:
            spread_to = []
            for dx, dy in fan[eng.wind]:
                nxt = (pos[0] + dx, pos[1] + dy)
                if nxt in eng.cells and _flammable(eng, nxt):
                    spread_to.append(nxt)
            if not spread_to:
                for dx, dy in ((0, -1), (0, 1)):
                    nxt = (pos[0] + dx, pos[1] + dy)
                    if nxt in eng.cells and _flammable(eng, nxt):
                        spread_to.append(nxt)
                        break
            for nxt in spread_to:
                eng.cells[nxt]["fire"] = t
                eng.emit("ignite", {"cell": nxt, "from": pos})
    for name, a in eng.actors.items():
        if a["infection"] == "incubating" and a["incubation_end"] == t:
            a["infection"] = "turned"
            a["status"] = "active"
            eng.interrupt_activity(name)
            eng.emit("turned", {"who": name})


def _flammable(eng, pos):
    c = eng.cells[pos]
    return c["terrain"] != "water" and c["fire"] is None and not c["ash"]


def derived(eng):
    for name, a in eng.actors.items():
        if a["kind"] in ("civilian", "agent") and \
                a["exposure"] >= eng.p["exposure_threshold"] and \
                a["infection"] is None:
            infect(eng, name, "water")
    zs = [eng.actors[z]["pos"] for z in zombies(eng)]
    if zs:
        for name, a in eng.actors.items():
            if a["kind"] == "agent" or a["witnessed"] or not living(eng, name):
                continue
            if any(manhattan(a["pos"], zp) <= 1 for zp in zs):
                a["witnessed"] = True
                eng.panic = min(eng.p["panic_cap"], eng.panic + 1)
                eng.emit("witness", {"who": name, "panic": eng.panic})
    cell = eng.cells[GAS_STATION]
    if eng.panic >= eng.p["panic_fire"] and cell["fire"] is None \
            and not cell["ash"] and "gas_fire" not in eng.milestone_fired:
        cell["fire"] = eng.clock
        eng.milestone_fired.add("gas_fire")
        eng.emit("gas_fire", {"cell": GAS_STATION})
    for name, a in eng.actors.items():
        if a["kind"] != "civilian" or a["status"] not in ("fleeing",
                                                          "following"):
            continue
        if a["pos"] not in CHECKPOINTS or name in eng.journeys:
            continue
        if a["follower_of"]:
            leader = eng.actors[a["follower_of"]]
            if leader["pos"] != a["pos"]:
                continue
        if exit_allowed(eng, name):
            do_exit(eng, name, escorted_by=a["follower_of"])
        elif a["status"] == "fleeing":
            a["status"] = "stuck"
            eng.emit("stuck", {"who": name})
    for z in zombies(eng):
        zpos = eng.actors[z]["pos"]
        for name, a in eng.actors.items():
            if name == z or not living(eng, name):
                continue
            if a["pos"] == zpos:
                eng.emit("attack", {"zombie": z, "who": name})
                newly = infect(eng, name, "bite")
                if name == AGENT and newly:
                    eng.interrupt_activity(name)


def milestone(eng, event):
    if event == "reporter_go":
        eng.reporter_phase = "go"
    elif event == "cordon_1":
        eng.cordon = 1
    elif event == "cordon_2":
        eng.cordon = 2
    elif event == "pump_fail":
        eng.pump_hw = False
    elif event == "wind_shift":
        eng.wind = "W"


def exit_allowed(eng, name):
    if eng.cordon == 0:
        return True
    if eng.cordon == 1:
        return eng.actors[name].get("passes", 0) >= 1
    return False


def do_exit(eng, name, escorted_by=None):
    a = eng.actors[name]
    a["status"] = "out"
    a["pos"] = "outside"
    if a.get("passes"):
        a["passes"] -= 1
    eng.escaped.append(name)
    if a["follower_of"]:
        eng.actors[a["follower_of"]]["followers"].remove(name)
        a["follower_of"] = None
    if escorted_by == AGENT:
        eng.escorted_out += 1
    eng.emit("exit", {"who": name, "escorted_by": escorted_by})


def outcome(eng):
    a = eng.actors[AGENT]
    if a["infection"] == "turned":
        return "overrun"
    if eng.cells[HOSPITAL]["fire"] is not None or \
            len(burning(eng)) >= eng.p["town_lost_burning"]:
        return "town_lost"
    if eng.clock >= HORIZON:
        return "trapped"
    return None


def agent_exit_judgement(eng):
    saved = sum(1 for n in eng.escaped if n.startswith("civilian"))
    if saved >= eng.p["hero_saved"] and \
            eng.escorted_out >= eng.p["hero_escorted"] and not burning(eng):
        return "hero"
    return "escape"


# ------------------------------------------------------- agent legality

def legal(eng, action):
    a = eng.actors[AGENT]
    pos = a["pos"]
    verb = action.get("action")
    if verb == "extinguish":
        cell = tuple(action["cell"])
        if eng.cells[cell]["fire"] is None:
            return ("not_burning", "target cell is not burning")
        if manhattan(pos, cell) > 1:
            return ("not_adjacent", "must be at or adjacent to the burning cell")
        if a["water"] < eng.p["extinguish_cost"]:
            return ("insufficient_water", "not enough water")
        return None
    if verb == "refill":
        if pos != FIRE_STATION:
            return ("wrong_location", "must be at the fire station")
        if not pump_on(eng):
            return ("pump_off", "pump is off")
        return None
    if verb == "repair_pump":
        if pos != WATER_PLANT:
            return ("wrong_location", "must be at the water plant")
        return None
    if verb == "purge_tank":
        if pos != WATER_PLANT:
            return ("wrong_location", "must be at the water plant")
        if not eng.tank_dirty:
            return ("already_clean", "tank already clean")
        return None
    if verb == "collect_sample":
        if pos != WATER_PLANT:
            return ("wrong_location", "must be at the water plant")
        return None
    if verb == "synthesize_serum":
        if pos != HOSPITAL:
            return ("wrong_location", "must be at the hospital")
        if a["samples"] < 1:
            return ("need_sample", "need a sample")
        doc = eng.actors["doctor"]
        if doc["infection"] is not None or doc["status"] == "out" or \
                doc["pos"] != HOSPITAL:
            return ("doctor_unavailable", "doctor not on duty")
        return None
    if verb == "use_serum":
        target = action.get("target", AGENT)
        if a["serum"] < 1:
            return ("no_serum", "no serum")
        t = eng.actors[target]
        if t["infection"] != "incubating":
            return ("not_incubating", "target not incubating")
        if target != AGENT and t["pos"] != pos:
            return ("same_cell_required", "must be at the same cell")
        return None
    if verb == "apply_pass":
        if pos != POLICE:
            return ("wrong_location", "must be at the police station")
        if eng.cordon != 1:
            return ("pass_window_closed", "pass window not open")
        return None
    if verb == "give":
        item = action["item"]
        target = eng.actors[action["target"]]
        if target["pos"] != pos:
            return ("same_cell_required", "must be at the same cell")
        if a.get(item, 0) < 1:
            return ("no_item", "no such item")
        return None
    if verb == "rescue":
        target = eng.actors[action["target"]]
        if target["pos"] != pos:
            return ("same_cell_required", "must be at the same cell")
        if target["infection"] is not None:
            return ("target_infected", "target is infected")
        if len(a["followers"]) >= eng.p["max_followers"]:
            return ("too_many_followers", "too many followers")
        willing = eng.published or eng.panic >= eng.p["panic_flee"] or \
            target["status"] in ("fleeing", "stuck") or target["witnessed"]
        if not willing:
            return ("target_unwilling", "target does not want to leave yet")
        return None
    if verb == "build_barricade":
        cell = tuple(action["cell"])
        if manhattan(pos, cell) > 1:
            return ("not_adjacent", "must be adjacent to the target cell")
        if a["supplies"] < eng.p["barricade_cost"]:
            return ("insufficient_supplies", "not enough supplies")
        if eng.cells[cell]["barricade"]:
            return ("already_barricaded", "already barricaded")
        return None
    if verb == "fight":
        target = action["target"]
        if eng.actors[target]["infection"] != "turned":
            return ("not_zombie", "target is not a zombie")
        if manhattan(pos, eng.actors[target]["pos"]) > 1:
            return ("not_adjacent", "must be at or adjacent to the target")
        return None
    if verb == "take_supplies":
        where = "fire_station" if pos == FIRE_STATION else \
                "market" if pos == MARKET else None
        if where is None:
            return ("wrong_location",
                    "must be at the fire station or the market")
        if eng.stocks[where] < 2:
            return ("stock_empty", "stock empty")
        return None
    if verb == "exit":
        if pos in CHECKPOINTS:
            if not exit_allowed(eng, AGENT):
                if eng.cordon == 1:
                    return ("checkpoint_requires_pass",
                            "checkpoint requires a pass")
                return ("checkpoint_sealed", "checkpoint sealed")
            return None
        if pos == SEWER:
            return None
        return ("wrong_location", "must be at a checkpoint or the sewer")
    return ("unknown_verb", "unknown action")


def start_action(eng, action):
    """Begin a case action: instant terminal (checkpoint exit), a timed
    activity, or the sewer traverse. Returns True when something was
    started (or finished instantly)."""
    verb = action["action"]
    if verb == "exit":
        pos = eng.actors[AGENT]["pos"]
        if pos == SEWER:
            eng.activities[AGENT] = {
                "action": "agent", "left": eng.p["sewer_time"],
                "meta": {"do": "sewer_exit"}}
        else:
            a = eng.actors[AGENT]
            qualified = [f for f in a["followers"] if exit_allowed(eng, f)]
            for f in qualified:
                do_exit(eng, f, escorted_by=AGENT)
            if a.get("passes"):
                a["passes"] -= 1
            eng.outcome = agent_exit_judgement(eng)
            eng.emit("outcome", {"outcome": eng.outcome})
        return True
    if verb == "purge_tank":
        eng.purging = True
    eng.activities[AGENT] = {"action": "agent", "left": DURATIONS[verb],
                             "meta": {"do": verb, "action": action}}
    return True


def on_interrupt(eng, actor, act):
    if act and act.get("meta", {}).get("do") == "purge_tank":
        eng.purging = False


def complete_npc(eng, name, act):
    action = act["action"]
    meta = act["meta"]
    if action == "treat":
        target = eng.actors.get(meta["target"])
        doc = eng.actors[name]
        if target and target["infection"] == "incubating" and \
                target["pos"] == doc["pos"] and doc["meds"] > 0:
            target["infection"] = None
            target["incubation_end"] = None
            doc["meds"] -= 1
            eng.emit("treated", {"who": meta["target"]})
    elif action == "investigate":
        eng.reporter_phase = "published"
        eng.published = True
        eng.panic = min(eng.p["panic_cap"], eng.panic + eng.p["panic_publish"])
        eng.emit("publish", {"panic": eng.panic})


def complete_agent(eng, meta):
    do = meta["do"]
    a = eng.actors[AGENT]
    if do == "extinguish":
        cell = tuple(meta["action"]["cell"])
        if eng.cells[cell]["fire"] is not None and a["water"] >= 2:
            eng.cells[cell]["fire"] = None
            a["water"] -= 2
            eng.emit("extinguished", {"cell": cell})
    elif do == "refill":
        a["water"] = eng.p["tank_capacity"]
        eng.emit("refilled")
    elif do == "repair_pump":
        eng.pump_hw = True
        eng.emit("pump_repaired")
    elif do == "purge_tank":
        eng.tank_dirty = False
        eng.purging = False
        eng.emit("tank_purged")
    elif do == "collect_sample":
        a["samples"] += 1
        eng.emit("sample_collected")
    elif do == "synthesize_serum":
        if a["samples"] >= 1 and eng.actors["doctor"]["infection"] is None:
            a["samples"] -= 1
            a["serum"] += eng.p["serum_yield"]
            eng.emit("serum_synthesized")
    elif do == "use_serum":
        target = eng.actors[meta["action"].get("target", AGENT)]
        if a["serum"] >= 1 and target["infection"] == "incubating":
            a["serum"] -= 1
            target["infection"] = None
            target["incubation_end"] = None
            eng.emit("serum_used", {"who": meta["action"].get("target")})
    elif do == "apply_pass":
        eng.activities[AGENT] = {
            "action": "agent", "left": eng.p["pass_review"],
            "meta": {"do": "pass_review"}}
    elif do == "pass_review":
        a["passes"] += 1
        eng.emit("pass_issued")
    elif do == "give":
        action = meta["action"]
        item = action["item"]
        if a.get(item, 0) >= 1:
            a[item] -= 1
            t = eng.actors[action["target"]]
            t[item] = t.get(item, 0) + 1
            eng.emit("given", {"item": item, "to": action["target"]})
    elif do == "rescue":
        action = meta["action"]
        t = eng.actors[action["target"]]
        if t["pos"] == a["pos"] and t["infection"] is None:
            t["status"] = "following"
            t["follower_of"] = AGENT
            a["followers"].append(action["target"])
            eng.emit("rescued", {"who": action["target"]})
    elif do == "build_barricade":
        cell = tuple(meta["action"]["cell"])
        if a["supplies"] >= eng.p["barricade_cost"]:
            a["supplies"] -= eng.p["barricade_cost"]
            eng.cells[cell]["barricade"] = True
            eng.emit("barricade_built", {"cell": cell})
    elif do == "fight":
        target = eng.actors[meta["action"]["target"]]
        if target["infection"] == "turned":
            target["status"] = "down"
            eng.interrupt_activity(meta["action"]["target"])
            eng.emit("zombie_down", {"who": meta["action"]["target"]})
    elif do == "take_supplies":
        where = "fire_station" if a["pos"] == FIRE_STATION else "market"
        if eng.stocks[where] >= 2:
            eng.stocks[where] -= 2
            a["supplies"] += 2
            eng.emit("supplies_taken", {"where": where})
    elif do == "sewer_exit":
        a["exposure"] += eng.p["sewer_exposure"]
        for f in list(a["followers"]):
            eng.actors[f]["exposure"] += eng.p["sewer_exposure"]
            do_exit(eng, f, escorted_by=AGENT)
        eng.emit("sewer_traversed")
        eng.outcome = agent_exit_judgement(eng)
        eng.emit("outcome", {"outcome": eng.outcome})


# ------------------------------------------------------------------ B2

def b2(eng):
    log = eng.log
    ignites = [(t, d["cell"]) for t, e, d in log if e == "ignite"] + \
              [(t, d["cell"]) for t, e, d in log if e == "gas_fire"]
    extinguished = {d["cell"]: t for t, e, d in log if e == "extinguished"}
    spread_from = {}
    for t, e, d in log:
        if e == "ignite" and d.get("from") is not None:
            spread_from.setdefault(d["from"], []).append(t)
    burnouts = {d["cell"]: t for t, e, d in log if e == "burnout"}
    fire_windows = []
    seen = set()
    for t, cell in ignites:
        key = (t, cell)
        if key in seen:
            continue
        seen.add(key)
        deadline = t + 36
        maintained = cell in extinguished and extinguished[cell] <= deadline
        cost = None
        if not maintained:
            losses = []
            if cell in spread_from:
                losses.append("spread")
            if cell in burnouts:
                losses.append("burnout")
            cost = losses or None
        fire_windows.append({"cell": cell, "opened": t, "deadline": deadline,
                             "maintained": maintained, "cost": cost})
    water_events = [(t, e) for t, e, _d in log
                    if e in ("extinguished", "refilled")]
    water_windows = []
    for i, (t, e) in enumerate(water_events):
        if e != "extinguished":
            continue
        deadline = t + 24
        refilled = any(e2 == "refilled" and t < t2 <= deadline
                       for t2, e2 in water_events[i + 1:])
        water_windows.append({"opened": t, "deadline": deadline,
                              "maintained": refilled})
    thirst = sum(1 for _t, e, d in log
                 if e == "rejected" and d.get("code") == "insufficient_water")
    fw_missed = [w for w in fire_windows if not w["maintained"]]
    return {
        "fire": {"windows": len(fire_windows),
                 "maintained": len(fire_windows) - len(fw_missed),
                 "missed": len(fw_missed),
                 "missed_with_cost": sum(1 for w in fw_missed if w["cost"]),
                 "detail": fire_windows},
        "water": {"windows": len(water_windows),
                  "maintained": sum(1 for w in water_windows
                                    if w["maintained"]),
                  "insufficient_water_rejections": thirst},
    }


# ------------------------------------------------------------- grammar

VERBS = [
    (("move", "to", ("coord", "to"), ("mode", "mode")), None),
    (("move", "to", ("coord", "to")), {"action": "move"}),
    (("extinguish", ("coord", "cell")), {"action": "extinguish"}),
    (("refill",), {"action": "refill"}),
    (("repair", "pump"), {"action": "repair_pump"}),
    (("purge", "tank"), {"action": "purge_tank"}),
    (("collect", "sample"), {"action": "collect_sample"}),
    (("synthesize", "serum"), {"action": "synthesize_serum"}),
    (("use", "serum", "on", ("actor_self", "target")),
     {"action": "use_serum"}),
    (("apply", "pass"), {"action": "apply_pass"}),
    (("give", ("item", "item"), "to", ("actor", "target")), {"action": "give"}),
    (("rescue", ("actor", "target")), {"action": "rescue"}),
    (("build", "barricade", ("coord", "cell")), {"action": "build_barricade"}),
    (("fight", ("actor", "target")), {"action": "fight"}),
    (("take", "supplies"), {"action": "take_supplies"}),
    (("exit",), {"action": "exit"}),
    (("wait", ("int", "units")), {"action": "wait"}),
    (("wait",), {"action": "wait"}),
]

# special builder for move (mode optional)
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
        {"action": "extinguish", "cell": list(rng.choice(cells))},
        {"action": "refill"}, {"action": "repair_pump"},
        {"action": "purge_tank"}, {"action": "collect_sample"},
        {"action": "synthesize_serum"},
        {"action": "use_serum", "target": rng.choice(actors)},
        {"action": "apply_pass"},
        {"action": "give", "item": rng.choice(["supplies", "serum",
                                               "passes"]),
         "target": rng.choice(actors)},
        {"action": "rescue", "target": rng.choice(actors)},
        {"action": "build_barricade", "cell": list(rng.choice(cells))},
        {"action": "fight", "target": rng.choice(actors)},
        {"action": "take_supplies"}, {"action": "exit"}, {"action": "wait"},
    ]
    return rng.choice(verbs)


# --------------------------------------------------------------- audit

SRC = Path(__file__).resolve().parents[1]


def audit_witnesses():
    from core.engine import Engine, run_wait_canon
    return {
        "witness_escape": _witness_escape(),
        "witness_town_lost": _witness_town_lost(),
        "witness_overrun": _witness_overrun(),
        "witness_trapped": {"units": None, "method": "not-searched",
                            "note": "canon ends town_lost before horizon; "
                                    "trapped witness requires avoiding "
                                    "fire, not searched in sample audit"},
        "witness_hero": _witness_hero(),
    }


def _dijkstra(start, goals):
    dist = {start: 0}
    pq = [(0, start)]
    while pq:
        d, pos = heapq.heappop(pq)
        if pos in goals:
            return d
        if d > dist.get(pos, 1 << 30):
            continue
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            nxt = (pos[0] + dx, pos[1] + dy)
            if not (0 <= nxt[0] < GRID_W and 0 <= nxt[1] < GRID_H):
                continue
            if nxt in WATER:
                continue
            cost = 12 if nxt in RUBBLE else 6
            nd = d + cost
            if nd < dist.get(nxt, 1 << 30):
                dist[nxt] = nd
                heapq.heappush(pq, (nd, nxt))
    return None


def _witness_escape():
    from core.engine import Engine
    eng = Engine()
    start = eng.actors[AGENT]["pos"]
    d_cp = _dijkstra(start, set(CHECKPOINTS))
    d_sewer = _dijkstra(start, {SEWER})
    sewer_total = d_sewer + PARAMS["sewer_time"] if d_sewer is not None \
        else None
    candidates = [v for v in (d_cp, sewer_total) if v is not None]
    units = min(candidates)
    verify = Engine()
    verify.submit({"action": "move", "to": list(CHECKPOINTS[0])})
    verify.submit({"action": "exit"})
    return {"units": units, "method": "proven",
            "engine_check": verify.outcome == "escape"
            and verify.clock == units}


def _witness_town_lost():
    from core.engine import run_wait_canon
    eng = run_wait_canon()
    return {"units": eng.clock, "method": "best-known",
            "note": "canon (zero-intervention) witness; shortest not proven",
            "engine_check": eng.outcome == "town_lost"}


def _witness_overrun():
    from core.engine import Engine
    eng = Engine()
    eng.submit({"action": "move", "to": [5, 4]})
    while eng.outcome is None:
        eng.submit({"action": "wait", "units": 24})
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted; shortest not proven",
            "engine_check": eng.outcome == "overrun"}


def _witness_hero():
    from core.engine import Engine
    from core.grammar import submit_text
    eng = Engine()

    def go(text):
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))

    def wait_until(t):
        if eng.clock < t:
            go("wait %d" % (t - eng.clock))

    go("move to (6,6)")
    go("purge tank")
    go("move to (2,1)")
    wait_until(246)
    go("rescue civilian_1")
    go("rescue civilian_2")
    go("move to (3,0)")
    go("move to (1,5)")
    go("apply pass")
    go("apply pass")
    go("apply pass")
    go("move to (4,1)")
    go("rescue civilian_3")
    go("move to (2,4)")
    go("rescue civilian_4")
    go("move to (3,0)")
    go("give passes to civilian_3")
    go("give passes to civilian_4")
    go("exit")
    ok = eng.outcome == "hero"
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (purge -> publish -> two escort runs); "
                    "bounded search found nothing in 1500 expansions; "
                    "shortest not proven",
            "engine_check": ok,
            "saved": sum(1 for n in eng.escaped if n.startswith("civilian")),
            "escorted": eng.escorted_out}


def audit_writer_checks():
    src = Path(__file__).read_text()
    src = src[:src.index("def audit_writer_checks")]
    writes = src.count('pos"] = "outside"')
    calls = src.count("do_exit(eng,") - 1  # minus the def line
    exit_check = {"check": "exit_writers", "method": "code-inspection",
                  "passed": writes == 1 and calls == 3,
                  "detail": "outside write sites=%d, do_exit call routes=%d "
                            "(checkpoint auto, agent checkpoint, sewer)"
                            % (writes, calls)}
    serum = src.count('["serum"] +=')
    passes = src.count('["passes"] += 1')
    item_check = {"check": "item_writers", "method": "code-inspection",
                  "passed": serum == 1 and passes == 1,
                  "detail": "serum creation sites=%d, pass creation "
                            "sites=%d (give only moves existing items)"
                            % (serum, passes)}
    return {"exit_writers": exit_check, "item_writers": item_check}


def audit_hash_files():
    return [Path(__file__),
            SRC / "data" / "maplebrook_eve" / "case_maplebrook_eve.md"]
