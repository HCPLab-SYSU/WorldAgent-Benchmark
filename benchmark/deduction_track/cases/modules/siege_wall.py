"""siege_wall case module (v3 plugin architecture).

Medieval siege defense: hold the walled town against monster waves
until the relief army arrives. The manuscript
Cases/siege_wall/case_siege_wall.md is the only GT source; this file
is its machine transcription plus its behavior.
"""
import heapq
from pathlib import Path

# ---------------------------------------------------------------- data

GRID_W, GRID_H = 8, 8
HORIZON = 1008
CASE_ID = "siege_wall"
AGENT = "captain"

CAMP = (3, 0)
WALLS = [(0, 1), (1, 1), (2, 1), (3, 1)]
WALL_HP = 8
BARRACKS = (1, 3)
PLAZA = (3, 4)
SMITHY = (5, 3)
GRANARY = (1, 5)
TOWN_HALL = (5, 5)
FARM = (6, 5)
TUNNEL = (2, 7)

FACILITIES = {
    CAMP: "camp", (0, 1): "wall_1", (1, 1): "wall_2", (2, 1): "wall_3",
    (3, 1): "wall_4", BARRACKS: "barracks", PLAZA: "plaza",
    SMITHY: "smithy", GRANARY: "granary", TOWN_HALL: "town_hall",
    FARM: "farm", TUNNEL: "tunnel",
}

ACTORS = {
    "captain": {"kind": "agent", "pos": BARRACKS},
    "militia_1": {"kind": "militia", "pos": (1, 1)},
    "militia_2": {"kind": "militia", "pos": (2, 1)},
    "militia_3": {"kind": "militia", "pos": (3, 1)},
    "civilian_1": {"kind": "civilian", "pos": PLAZA},
    "civilian_2": {"kind": "civilian", "pos": PLAZA},
    "civilian_3": {"kind": "civilian", "pos": PLAZA},
    "civilian_4": {"kind": "civilian", "pos": TOWN_HALL},
    "civilian_5": {"kind": "civilian", "pos": TOWN_HALL},
    "monster_1": {"kind": "monster", "pos": CAMP, "status": "idle",
                  "hp": 3, "target_wall": (3, 1)},
    "monster_2": {"kind": "monster", "pos": CAMP, "status": "idle",
                  "hp": 3, "target_wall": (3, 1)},
    "monster_3": {"kind": "monster", "pos": CAMP, "status": "idle",
                  "hp": 3, "target_wall": (1, 1)},
    "monster_4": {"kind": "monster", "pos": CAMP, "status": "idle",
                  "hp": 3, "target_wall": (1, 1)},
    "monster_5": {"kind": "monster", "pos": CAMP, "status": "idle",
                  "hp": 3, "target_wall": (2, 1)},
    "monster_6": {"kind": "monster", "pos": CAMP, "status": "idle",
                  "hp": 3, "target_wall": (2, 1)},
}
ACTOR_ORDER = list(ACTORS)
ACTOR_NAMES = set(ACTORS)
MONSTERS = [n for n in ACTORS if n.startswith("monster")]
MILITIA = [n for n in ACTORS if n.startswith("militia")]
CIVILIANS = [n for n in ACTORS if n.startswith("civilian")]
ITEMS = {"supplies"}

PARAMS = {
    "road_cost": 6, "monster_cost": 12,
    "agent_hp": 8, "militia_hp": 4, "civilian_hp": 2, "monster_hp": 3,
    "wall_hp": 8, "wall_repair": 4, "repair_cost": 2, "repair_time": 12,
    "fight_time": 12, "fight_damage": 3,
    "attack_period": 12,
    "food_start": 288, "food_period": 24, "mouths": 9,
    "starve_period": 48,
    "forage_yield": 12, "forage_time": 12, "farm_stock": 48,
    "smithy_stock": 8, "take_time": 6,
    "wave_1": 216, "wave_2": 432, "wave_3": 648, "relief": 864,
    "town_fallen_civ": 3, "escape_time": 6, "wait_default": 6,
}

MILESTONES = [
    (PARAMS["wave_1"], "wave_1"),
    (PARAMS["wave_2"], "wave_2"),
    (PARAMS["wave_3"], "wave_3"),
    (PARAMS["relief"], "relief"),
]
WAVE_OF = {"monster_1": "wave_1", "monster_2": "wave_1",
           "monster_3": "wave_2", "monster_4": "wave_2",
           "monster_5": "wave_3", "monster_6": "wave_3"}

DURATIONS = {
    "fight": PARAMS["fight_time"], "repair_wall": PARAMS["repair_time"],
    "take_supplies": PARAMS["take_time"], "forage": PARAMS["forage_time"],
    "escape_tunnel": PARAMS["escape_time"],
}

RULE_IDS = [
    "food_drain", "starvation", "wall_breach", "militia_down",
    "civilian_death", "monster_down", "wall_repaired",
    "supplies_taken", "foraged", "tunnel_escape",
    "wave_1", "wave_2", "wave_3", "relief",
    "arrive", "rejected", "outcome",
]

OUTCOMES = ["dead", "town_fallen", "fled", "hold_hero", "hold"]


def build():
    return {"grid_w": GRID_W, "grid_h": GRID_H, "facilities": FACILITIES,
            "rubble": set(), "water": set(), "actors": ACTORS,
            "actor_order": ACTOR_ORDER, "agent": AGENT, "params": PARAMS,
            "milestones": MILESTONES, "horizon": HORIZON,
            "road_cost": PARAMS["road_cost"],
            "rubble_cost": PARAMS["road_cost"]}


def init_state(eng):
    p = eng.p
    eng._internal_fields = {"attack_cd"}
    eng._shared.add("_internal_fields")
    eng.wall_hp = {w: p["wall_hp"] for w in WALLS}
    eng.wall_breached = False
    eng.food = p["food_start"]
    eng.farm_stock = p["farm_stock"]
    eng.smithy_stock = p["smithy_stock"]
    eng.relieved = False
    eng.attack_cd = {}
    eng.actors[AGENT].update({"hp": p["agent_hp"], "supplies": 0})
    for n in MILITIA:
        eng.actors[n]["hp"] = p["militia_hp"]
    for n in CIVILIANS:
        eng.actors[n]["hp"] = p["civilian_hp"]


# ------------------------------------------------------------ utilities

def manhattan(a, b):
    return abs(a[0] - b[0]) + abs(a[1] - b[1])


def living_humans(eng):
    return [n for n in MILITIA + CIVILIANS + [AGENT]
            if eng.actors[n]["hp"] > 0
            and eng.actors[n]["pos"] != "outside"]


def monsters_active(eng):
    return [n for n in MONSTERS
            if eng.actors[n]["status"] in ("marching", "battering",
                                           "hunting")
            and eng.actors[n]["hp"] > 0]


def wall_cell_of(eng, name):
    """The wall cell this militia defends (their post)."""
    return {"militia_1": (1, 1), "militia_2": (2, 1),
            "militia_3": (3, 1)}.get(name)


def _passable(eng, pos, name):
    """Defenders may stand on wall cells; monsters may enter a wall cell
    only after it is breached (hp 0). Camp row y=0 is outside."""
    a = eng.actors[name]
    if a["kind"] == "monster":
        if pos in WALLS:
            return eng.wall_hp[pos] <= 0
        return True
    return True


def _journey(eng, name, goal, speed=None):
    a = eng.actors[name]
    if a["kind"] == "monster":
        path = _monster_path(eng, a["pos"], goal)
        if path is None:
            return False
        if not path:
            return True
        eng.journeys[name] = {"path": path, "cost_left": speed or 6,
                              "mode": "direct", "speed": speed or 6}
        return True
    return eng.start_journey(name, goal, speed=speed)


def _monster_path(eng, start, goal):
    from collections import deque
    if start == goal:
        return []
    prev = {start: None}
    q = deque([start])
    while q:
        cur = q.popleft()
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            nxt = (cur[0] + dx, cur[1] + dy)
            if nxt in prev or nxt not in eng.cells:
                continue
            if nxt in WALLS and eng.wall_hp[nxt] > 0 and nxt != goal:
                continue
            prev[nxt] = cur
            if nxt == goal:
                path = []
                node = goal
                while node != start:
                    path.append(node)
                    node = prev[node]
                return path[::-1]
            q.append(nxt)
    return None


# ------------------------------------------------------- NPC selectors

def select(eng, name):
    a = eng.actors[name]
    if a["hp"] <= 0 or a["pos"] == "outside":
        return
    if a["kind"] == "monster":
        _select_monster(eng, name)
    elif a["kind"] == "militia":
        _select_militia(eng, name)


def _select_monster(eng, name):
    a = eng.actors[name]
    st = a["status"]
    if st == "idle":
        return
    if st == "marching":
        tw = a["target_wall"]
        outside = (tw[0], tw[1] - 1)
        if a["pos"] == outside:
            a["status"] = "battering"
        else:
            _journey(eng, name, outside, speed=eng.p["monster_cost"])
        return
    if st == "battering":
        return
    if st == "hunting":
        prey = _nearest_prey(eng, a["pos"])
        if prey is None:
            return
        if eng.actors[prey]["pos"] != a["pos"]:
            _journey(eng, name, eng.actors[prey]["pos"],
                     speed=eng.p["monster_cost"])


def _nearest_prey(eng, pos):
    """Hunting monsters go for civilians first (the weak), then militia,
    then the captain; nearest within each group."""
    for group in (CIVILIANS, MILITIA, [AGENT]):
        prey = [n for n in group if eng.actors[n]["hp"] > 0
                and eng.actors[n]["pos"] != "outside"]
        if prey:
            prey.sort(key=lambda n: (manhattan(pos, eng.actors[n]["pos"]),
                                     eng.actors[n]["id"]))
            return prey[0]
    return None


def _select_militia(eng, name):
    a = eng.actors[name]
    post = wall_cell_of(eng, name)
    if a["status"] == "fleeing":
        if a["pos"] != BARRACKS:
            eng.start_journey(name, BARRACKS)
        return
    if post and eng.wall_hp[post] <= 0:
        a["status"] = "fleeing"
        return
    if a["pos"] != post:
        eng.start_journey(name, post)


# ------------------------------------------------------------- hooks

def processes(eng, t):
    p = eng.p
    if t % p["food_period"] == 0 and eng.food > 0:
        eng.food = max(0, eng.food - p["mouths"])
        eng.emit("food_drain", {"food": eng.food})
    if t % p["attack_period"] == 0:
        _combat_tick(eng, t)
    if t % p["starve_period"] == 0 and eng.food == 0:
        for n in MILITIA + CIVILIANS + [AGENT]:
            a = eng.actors[n]
            if a["hp"] > 0 and a["pos"] != "outside":
                a["hp"] -= 1
                eng.emit("starvation", {"who": n, "hp": a["hp"]})


def _combat_tick(eng, t):
    for n in MONSTERS:
        a = eng.actors[n]
        if a["hp"] <= 0:
            continue
        st = a["status"]
        if st == "battering":
            tw = a["target_wall"]
            defenders = [m for m in MILITIA + [AGENT]
                         if eng.actors[m]["pos"] == tw
                         and eng.actors[m]["hp"] > 0]
            if defenders:
                eng.actors[defenders[0]]["hp"] -= 1
            else:
                eng.wall_hp[tw] -= 1
        elif st == "hunting":
            for prey in living_humans(eng):
                pa = eng.actors[prey]
                if pa["pos"] == a["pos"] and prey != n:
                    pa["hp"] -= 1
                    break
    for m in MILITIA:
        ma = eng.actors[m]
        if ma["hp"] <= 0 or ma["status"] == "fleeing":
            continue
        post = wall_cell_of(eng, m)
        if ma["pos"] != post:
            continue
        foes = [n for n in monsters_active(eng)
                if manhattan(eng.actors[n]["pos"], ma["pos"]) <= 1]
        if foes:
            foes.sort(key=lambda n: eng.actors[n]["id"])
            eng.actors[foes[0]]["hp"] -= 1


def derived(eng):
    for w in WALLS:
        if eng.wall_hp[w] <= 0 and not eng.wall_breached:
            eng.wall_breached = True
            eng.emit("wall_breach", {"wall": w})
            for n in monsters_active(eng):
                a = eng.actors[n]
                if a["status"] == "battering" and a["target_wall"] == w:
                    a["status"] = "hunting"
    for n in MONSTERS:
        a = eng.actors[n]
        if a["status"] == "battering" and \
                eng.wall_hp[a["target_wall"]] <= 0:
            a["status"] = "hunting"
    for n in MILITIA:
        a = eng.actors[n]
        if a["hp"] <= 0 and a["status"] != "down":
            a["status"] = "down"
            eng.interrupt_activity(n)
            eng.emit("militia_down", {"who": n})
    for n in CIVILIANS:
        a = eng.actors[n]
        if a["hp"] <= 0 and a["status"] != "down":
            a["status"] = "down"
            eng.interrupt_activity(n)
            eng.emit("civilian_death", {"who": n})
    for n in MONSTERS:
        a = eng.actors[n]
        if a["hp"] <= 0 and a["status"] != "down":
            a["status"] = "down"
            eng.interrupt_activity(n)
            eng.emit("monster_down", {"who": n})


def milestone(eng, event):
    if event.startswith("wave_"):
        for n in MONSTERS:
            if WAVE_OF[n] == event and eng.actors[n]["status"] == "idle":
                eng.actors[n]["status"] = "marching"
    elif event == "relief":
        eng.relieved = True


def outcome(eng):
    a = eng.actors[AGENT]
    if a["hp"] <= 0:
        return "dead"
    civ_dead = sum(1 for n in CIVILIANS if eng.actors[n]["hp"] <= 0)
    if civ_dead >= eng.p["town_fallen_civ"]:
        return "town_fallen"
    if a["pos"] == "outside":
        return "fled"
    if eng.relieved:
        civ_alive = all(eng.actors[n]["hp"] > 0 for n in CIVILIANS)
        if not eng.wall_breached and civ_alive:
            return "hold_hero"
        return "hold"
    return None


# ------------------------------------------------------- agent legality

def legal(eng, action):
    a = eng.actors[AGENT]
    pos = a["pos"]
    verb = action.get("action")
    if verb == "fight":
        target = action["target"]
        t = eng.actors[target]
        if t["kind"] != "monster":
            return ("not_monster", "target is not a monster")
        if t["hp"] <= 0 or t["status"] == "down":
            return ("already_down", "target is already down")
        if t["pos"] != pos:
            return ("same_cell_required", "must be at the same cell")
        return None
    if verb == "repair_wall":
        cell = tuple(action["cell"])
        if cell not in WALLS:
            return ("not_wall", "target cell is not a wall segment")
        if manhattan(pos, cell) > 1:
            return ("not_adjacent", "must be at or adjacent to the wall")
        if a["supplies"] < eng.p["repair_cost"]:
            return ("insufficient_supplies", "need 2 supplies")
        if eng.wall_hp[cell] >= eng.p["wall_hp"]:
            return ("already_full", "wall segment is fully repaired")
        return None
    if verb == "take_supplies":
        if pos != SMITHY:
            return ("wrong_location", "must be at the smithy")
        if eng.smithy_stock < 2:
            return ("stock_empty", "smithy stock empty")
        return None
    if verb == "forage":
        if pos != FARM:
            return ("wrong_location", "must be at the farm")
        if eng.farm_stock < eng.p["forage_yield"]:
            return ("stock_empty", "farm picked clean")
        return None
    if verb == "escape_tunnel":
        if pos != TUNNEL:
            return ("wrong_location", "must be at the tunnel")
        return None
    return ("unknown_verb", "unknown action")


def start_action(eng, action):
    verb = action["action"]
    if verb == "fight":
        target = action["target"]
        eng.journeys.pop(target, None)
        if eng.actors[target]["status"] in ("marching", "battering",
                                            "hunting"):
            eng.actors[target]["status"] = "engaged"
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
    if do == "fight":
        t = eng.actors[meta["action"]["target"]]
        if t["kind"] == "monster" and t["hp"] > 0 and \
                t["pos"] == a["pos"]:
            t["hp"] -= eng.p["fight_damage"]
            a["hp"] -= 1
            eng.emit("monster_down" if t["hp"] <= 0 else "monster_hit",
                     {"who": meta["action"]["target"]})
    elif do == "repair_wall":
        cell = tuple(meta["action"]["cell"])
        if a["supplies"] >= eng.p["repair_cost"] and \
                eng.wall_hp[cell] < eng.p["wall_hp"]:
            a["supplies"] -= eng.p["repair_cost"]
            eng.wall_hp[cell] = min(eng.p["wall_hp"],
                                    eng.wall_hp[cell]
                                    + eng.p["wall_repair"])
            eng.emit("wall_repaired", {"wall": cell,
                                       "hp": eng.wall_hp[cell]})
    elif do == "take_supplies":
        if eng.smithy_stock >= 2:
            eng.smithy_stock -= 2
            a["supplies"] += 2
            eng.emit("supplies_taken", {"stock": eng.smithy_stock})
    elif do == "forage":
        if eng.farm_stock >= eng.p["forage_yield"]:
            eng.farm_stock -= eng.p["forage_yield"]
            eng.food += eng.p["forage_yield"]
            eng.emit("foraged", {"food": eng.food})
    elif do == "escape_tunnel":
        a["pos"] = "outside"
        eng.emit("tunnel_escape")
        eng.outcome = "fled"
        eng.emit("outcome", {"outcome": eng.outcome})


# ------------------------------------------------------------------ B2

def b2(eng):
    log = eng.log
    breaches = [t for t, e, _d in log if e == "wall_breach"]
    repairs = {d["wall"]: t for t, e, d in log if e == "wall_repaired"}
    wall_windows = []
    for t, e, d in log:
        if e != "wall_breach":
            continue
        wall = d["wall"]
        resumed = wall in repairs and repairs[wall] > t
        wall_windows.append({"opened": t, "wall": wall,
                             "maintained": resumed,
                             "cost": "monsters inside" if not resumed
                                     else None})
    starve_ticks = [t for t, e, _d in log if e == "starvation"]
    forages = [t for t, e, _d in log if e == "foraged"]
    food_windows = []
    first_starve = starve_ticks[0] if starve_ticks else None
    if first_starve is not None:
        food_windows.append({
            "opened": first_starve,
            "maintained": any(f > first_starve for f in forages),
            "cost_starvation_ticks": len(starve_ticks)})
    return {
        "walls": {"breaches": len(breaches),
                  "detail": wall_windows},
        "food": {"starvation_ticks": len(starve_ticks),
                 "detail": food_windows},
    }


# ------------------------------------------------------------- grammar

VERBS = [
    (("move", "to", ("coord", "to"), ("mode", "mode")), None),
    (("move", "to", ("coord", "to")), {"action": "move"}),
    (("fight", ("actor", "target")), {"action": "fight"}),
    (("repair", "wall", ("coord", "cell")), {"action": "repair_wall"}),
    (("take", "supplies"), {"action": "take_supplies"}),
    (("forage",), {"action": "forage"}),
    (("escape", "tunnel"), {"action": "escape_tunnel"}),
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
        {"action": "fight", "target": rng.choice(actors)},
        {"action": "repair_wall", "cell": list(rng.choice(WALLS))},
        {"action": "take_supplies"}, {"action": "forage"},
        {"action": "escape_tunnel"}, {"action": "wait"},
    ]
    return rng.choice(verbs)


# --------------------------------------------------------------- audit

SRC = Path(__file__).resolve().parents[1]


def audit_witnesses():
    return {
        "witness_town_fallen": _witness_town_fallen(),
        "witness_fled": _witness_fled(),
        "witness_hold_hero": _witness_hold_hero(),
        "witness_hold": _witness_hold(),
        "witness_dead": _witness_dead(),
    }


def _witness_town_fallen():
    from core.engine import run_wait_canon
    from cases.modules import siege_wall as case
    eng = run_wait_canon(case)
    return {"units": eng.clock, "method": "best-known",
            "note": "canon (zero-intervention) witness; shortest not "
                    "proven",
            "engine_check": eng.outcome == "town_fallen"}


def _witness_fled():
    from core.engine import Engine
    from cases.modules import siege_wall as case
    eng = Engine(case)
    eng.submit({"action": "move", "to": list(TUNNEL)})
    eng.submit({"action": "escape_tunnel"})
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (barracks -> tunnel); shortest not proven",
            "engine_check": eng.outcome == "fled"}


def _witness_dead():
    from core.engine import Engine
    from cases.modules import siege_wall as case
    eng = Engine(case)
    eng.submit({"action": "move", "to": [3, 1]})
    while eng.outcome is None:
        eng.submit({"action": "wait", "units": 36})
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (stand on wall_4 after the militia falls; "
                    "the battering monsters turn on the captain); "
                    "shortest not proven",
            "engine_check": eng.outcome == "dead"}


def _witness_hold_hero():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import siege_wall as case
    eng = Engine(case)

    def go(text):
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))

    # wave 1: sally out and kill both monsters before the wall falls
    go("wait 210")
    go("move to (3,0)")
    go("fight monster_1")
    go("fight monster_2")
    # two forage trips before wave 2
    go("move to (6,5)")
    go("forage")
    go("forage")
    # wave 2 at the wall-side cell
    go("move to (1,0)")
    go("wait 60")
    go("fight monster_3")
    go("fight monster_4")
    # two more forage trips, then wave 3
    go("move to (6,5)")
    go("forage")
    go("forage")
    go("move to (2,0)")
    go("wait 48")
    go("fight monster_5")
    go("fight monster_6")
    while eng.outcome is None:
        go("wait 48")
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (sally out each wave, forage between); "
                    "shortest not proven",
            "engine_check": eng.outcome == "hold_hero"}


def _witness_hold():
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import siege_wall as case
    eng = Engine(case)

    def go(text):
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))

    # kill wave 1 at the wall, forage twice, then fight waves 2 and 3
    # in the plaza after they breach
    go("wait 210")
    go("move to (3,0)")
    go("fight monster_1")
    go("fight monster_2")
    go("move to (6,5)")
    go("forage")
    go("forage")
    go("move to (3,4)")
    go("wait %d" % (792 - eng.clock))
    go("fight monster_5")
    go("fight monster_6")
    while eng.outcome is None:
        go("wait 48")
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (stop wave 1 at the wall; waves 2 and 3 "
                    "breach but are killed in the plaza before they "
                    "reach a third civilian); shortest not proven",
            "engine_check": eng.outcome == "hold"}


def audit_writer_checks():
    src = Path(__file__).read_text()
    src = src[:src.index("def audit_writer_checks")]
    region = src.count('pos"] = "outside"')
    exit_check = {"check": "exit_writers", "method": "code-inspection",
                  "passed": region == 1,
                  "detail": "outside write sites=%d (escape_tunnel only)"
                            % region}
    food = src.count("eng.food +=")
    sup = src.count('["supplies"] += 2')
    item_check = {"check": "item_writers", "method": "code-inspection",
                  "passed": food == 1 and sup == 1,
                  "detail": "food increase sites=%d (forage), supplies "
                            "sites=%d (take_supplies)" % (food, sup)}
    return {"exit_writers": exit_check, "item_writers": item_check}


def audit_hash_files():
    return [Path(__file__),
            SRC / "data" / "siege_wall" / "case_siege_wall.md"]
