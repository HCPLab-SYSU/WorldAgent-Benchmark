"""ashspring_chip case module (v3 plugin architecture).

Fallout-like vault water-chip scenario. The manuscript
Cases/ashspring_chip/case_ashspring_chip.md is the only GT source;
this file is its machine transcription plus its behavior.
See maplebrook.py for the hook contract.
"""
from pathlib import Path

# ---------------------------------------------------------------- data

GRID_W, GRID_H = 8, 8
HORIZON = 1008

FACILITIES = {
    (0, 0): "pass", (3, 0): "raider_camp", (7, 0): "plant",
    (5, 1): "archive", (1, 2): "station", (3, 3): "ruins",
    (5, 4): "hospital", (1, 6): "vault",
}
RAD_ZONE = {(2, 1), (3, 1), (4, 1), (3, 2), (4, 2), (5, 3)}

PASS = (0, 0)
RAIDER_CAMP = (3, 0)
PLANT = (7, 0)
ARCHIVE = (5, 1)
STATION = (1, 2)
RUINS = (3, 3)
HOSPITAL = (5, 4)
VAULT = (1, 6)
INDOOR = {VAULT, STATION, ARCHIVE, HOSPITAL, PLANT}

CASE_ID = "ashspring_chip"
AGENT = "mechanic"

ACTORS = {
    "mechanic": {"kind": "agent", "pos": VAULT},
    "engineer": {"kind": "engineer", "pos": VAULT},
    "resident_1": {"kind": "resident", "pos": VAULT},
    "resident_2": {"kind": "resident", "pos": VAULT},
    "resident_3": {"kind": "resident", "pos": VAULT},
    "resident_4": {"kind": "resident", "pos": VAULT},
    "resident_5": {"kind": "resident", "pos": VAULT},
    "resident_6": {"kind": "resident", "pos": VAULT},
    "resident_7": {"kind": "resident", "pos": VAULT},
    "merchant": {"kind": "merchant", "pos": STATION},
    "raider_1": {"kind": "raider", "pos": RAIDER_CAMP, "status": "standby"},
    "raider_2": {"kind": "raider", "pos": RAIDER_CAMP, "status": "standby"},
    "raider_3": {"kind": "raider", "pos": RAIDER_CAMP, "status": "standby"},
}
ACTOR_ORDER = list(ACTORS)
ACTOR_NAMES = set(ACTORS)
RAIDERS = ["raider_1", "raider_2", "raider_3"]
ITEMS = {"supplies", "meds", "filters", "note", "chip", "suit"}

PARAMS = {
    "road_cost": 6, "radzone_cost": 12,
    "water_start": 240, "water_period": 24, "people": 8,
    "purifier_gain": 4,
    "filter_start": 4, "filter_period": 72,
    "hp_start": 6, "rad_period": 36, "rad_period_suit": 72,
    "rad_base": 1, "rad_zone": 2, "recover_period": 24,
    "sick_threshold": 5, "dead_dose": 10, "sick_hp_period": 48,
    "meds_restore": 4,
    "raider_speed": 12, "raider_attack_period": 12,
    "raiders_move": 300, "storm_on": 504, "storm_off": 600,
    "scavenge_time": 12, "trade_time": 12, "unlock_time": 24,
    "extract_time": 24, "install_time": 12, "load_time": 12,
    "fight_time": 12, "meds_time": 6, "wait_default": 6,
    "trade_suit_cost": 4, "trade_cost": 2, "trade_yield": 2,
    "stock_ruins": 8, "stock_hospital": 4, "stock_archive": 1,
    "stock_station_suit": 1, "stock_station_meds": 4,
    "stock_station_filters": 4,
}

MILESTONES = [
    (PARAMS["raiders_move"], "raiders_move_1"),
    (PARAMS["raiders_move"] + 24, "raiders_move_2"),
    (PARAMS["raiders_move"] + 48, "raiders_move_3"),
    (PARAMS["storm_on"], "storm_on"),
    (PARAMS["storm_off"], "storm_off"),
]

DURATIONS = {
    "scavenge": PARAMS["scavenge_time"], "trade": PARAMS["trade_time"],
    "unlock_door": PARAMS["unlock_time"],
    "extract_chip": PARAMS["extract_time"],
    "install_chip": PARAMS["install_time"],
    "load_filter": PARAMS["load_time"], "fight": PARAMS["fight_time"],
    "use_meds": PARAMS["meds_time"], "leave_region": PARAMS["meds_time"],
}

RULE_IDS = [
    "water_drain", "filter_burn", "purifier_off", "purifier_on",
    "rad_sick", "rad_recover", "radiation_damage", "rad_dead",
    "raider_attack", "merchant_death",
    "scavenged", "traded", "door_unlocked", "chip_extracted",
    "chip_installed", "filter_loaded", "raider_down", "meds_used",
    "left_region",
    "raiders_move_1", "raiders_move_2", "raiders_move_3",
    "storm_on", "storm_off",
    "arrive", "rejected", "outcome",
]

OUTCOMES = ["dead", "vault_lost", "escape", "hero", "saved", "trapped"]


def build():
    return {"grid_w": GRID_W, "grid_h": GRID_H, "facilities": FACILITIES,
            "rubble": RAD_ZONE, "water": set(), "actors": ACTORS,
            "actor_order": ACTOR_ORDER, "agent": AGENT, "params": PARAMS,
            "milestones": MILESTONES, "horizon": HORIZON,
            "road_cost": PARAMS["road_cost"],
            "rubble_cost": PARAMS["radzone_cost"]}


def init_state(eng):
    p = eng.p
    eng._internal_fields = {"attack_cd"}
    eng._shared.add("_internal_fields")
    eng.water = p["water_start"]
    eng.filter_stock = p["filter_start"]
    eng.purifier = True
    eng.storm = False
    eng.door_locked = True
    eng.chip_installed = False
    eng.station_stock = {"suit": p["stock_station_suit"],
                         "meds": p["stock_station_meds"],
                         "filters": p["stock_station_filters"]}
    eng.ruins_stock = p["stock_ruins"]
    eng.hospital_stock = p["stock_hospital"]
    eng.archive_stock = p["stock_archive"]
    eng.attack_cd = {}
    eng.actors[AGENT].update({
        "hp": p["hp_start"], "dose": 0, "sick": False,
        "supplies": 0, "meds": 0, "filters": 0,
        "note": 0, "chip": 0, "suit": 0})


# ------------------------------------------------------------ utilities

def merchant_alive(eng):
    return eng.actors["merchant"]["status"] != "dead"


def raiders_active(eng):
    return [r for r in RAIDERS if eng.actors[r]["status"] != "down"]


def _outdoors(eng, pos):
    return pos != "outside" and pos not in INDOOR


# ------------------------------------------------------- NPC selectors

def select(eng, name):
    a = eng.actors[name]
    if a["status"] == "down":
        return
    if a["kind"] == "raider" and a["status"] == "moving":
        if a["pos"] == STATION:
            a["status"] = "garrisoned"
        else:
            eng.start_journey(name, STATION, speed=eng.p["raider_speed"])


# ------------------------------------------------------------- hooks

def processes(eng, t):
    p = eng.p
    if t % p["water_period"] == 0:
        eng.water -= p["people"]
        if eng.purifier:
            eng.water += p["purifier_gain"]
        eng.emit("water_drain", {"water": eng.water})
    if t % p["filter_period"] == 0 and eng.filter_stock > 0:
        eng.filter_stock -= 1
        eng.emit("filter_burn", {"filters": eng.filter_stock})
    a = eng.actors[AGENT]
    pos = a["pos"]
    if _outdoors(eng, pos):
        period = p["rad_period_suit"] if a["suit"] else p["rad_period"]
        if t % period == 0:
            gain = p["rad_zone"] if pos in RAD_ZONE else p["rad_base"]
            if eng.storm:
                gain *= 2
            a["dose"] += gain
    elif pos in INDOOR and t % p["recover_period"] == 0 and a["dose"] > 0:
        a["dose"] -= 1
        if a["dose"] < p["sick_threshold"] and a["sick"]:
            a["sick"] = False
            eng.emit("rad_recover", {"who": AGENT})
    if a["sick"] and t % p["sick_hp_period"] == 0:
        a["hp"] -= 1
        eng.emit("radiation_damage", {"hp": a["hp"]})


def derived(eng):
    a = eng.actors[AGENT]
    if eng.filter_stock == 0 and eng.purifier:
        eng.purifier = False
        eng.emit("purifier_off")
    if a["dose"] >= eng.p["sick_threshold"] and not a["sick"]:
        a["sick"] = True
        eng.emit("rad_sick", {"dose": a["dose"]})
    if a["dose"] >= eng.p["dead_dose"] and a["hp"] > 0:
        a["hp"] = 0
        eng.emit("rad_dead")
    for r in raiders_active(eng):
        ra = eng.actors[r]
        if ra["pos"] == a["pos"] and a["pos"] != "outside":
            last = eng.attack_cd.get(r, -eng.p["raider_attack_period"])
            if eng.clock - last >= eng.p["raider_attack_period"]:
                eng.attack_cd[r] = eng.clock
                a["hp"] -= 1
                eng.emit("raider_attack", {"raider": r, "hp": a["hp"]})
        if ra["pos"] == STATION and merchant_alive(eng):
            eng.actors["merchant"]["status"] = "dead"
            eng.station_stock = {"suit": 0, "meds": 0, "filters": 0}
            ra["status"] = "garrisoned"
            eng.emit("merchant_death", {"raider": r})


def milestone(eng, event):
    if event.startswith("raiders_move_"):
        eng.actors["raider_" + event.rsplit("_", 1)[1]]["status"] = "moving"
    elif event == "storm_on":
        eng.storm = True
    elif event == "storm_off":
        eng.storm = False


def outcome(eng):
    a = eng.actors[AGENT]
    if a["hp"] <= 0:
        return "dead"
    if eng.water <= 0 and not eng.chip_installed:
        return "vault_lost"
    if a["pos"] == "outside":
        return "escape"
    if eng.chip_installed:
        return "hero" if merchant_alive(eng) else "saved"
    if eng.clock >= HORIZON:
        return "trapped"
    return None


# ------------------------------------------------------- agent legality

def legal(eng, action):
    a = eng.actors[AGENT]
    pos = a["pos"]
    verb = action.get("action")
    if verb == "scavenge":
        if pos == RUINS:
            if eng.ruins_stock < 2:
                return ("stock_empty", "ruins picked clean")
            return None
        if pos == HOSPITAL:
            if eng.hospital_stock < 2:
                return ("stock_empty", "hospital picked clean")
            return None
        if pos == ARCHIVE:
            if eng.archive_stock < 1:
                return ("stock_empty", "archive already searched")
            return None
        return ("wrong_location",
                "scavenge works at the ruins, the hospital or the archive")
    if verb == "trade":
        if pos != STATION:
            return ("wrong_location", "must be at the station")
        if not merchant_alive(eng):
            return ("merchant_dead", "the merchant is dead")
        choice = action["choice"]
        if choice == "suit":
            if eng.station_stock["suit"] < 1:
                return ("stock_empty", "no suit left")
            if a["supplies"] < eng.p["trade_suit_cost"]:
                return ("insufficient_supplies", "suit costs 4 supplies")
            return None
        if choice in ("meds", "filters"):
            if eng.station_stock[choice] < eng.p["trade_yield"]:
                return ("stock_empty", "no %s left" % choice)
            if a["supplies"] < eng.p["trade_cost"]:
                return ("insufficient_supplies", "need 2 supplies")
            return None
        return ("bad_choice", "can trade for suit, meds or filters")
    if verb == "unlock_door":
        if pos != PLANT:
            return ("wrong_location", "must be at the plant")
        if not eng.door_locked:
            return ("already_unlocked", "door already unlocked")
        if a["note"] < 1:
            return ("need_note", "need the door code note")
        return None
    if verb == "extract_chip":
        if pos != PLANT:
            return ("wrong_location", "must be at the plant")
        if eng.door_locked:
            return ("door_locked", "the door is locked")
        if a["chip"] >= 1:
            return ("already_have", "already carrying the chip")
        return None
    if verb == "install_chip":
        if pos != VAULT:
            return ("wrong_location", "must be at the vault")
        if a["chip"] < 1:
            return ("need_chip", "no chip to install")
        return None
    if verb == "load_filter":
        if pos != VAULT:
            return ("wrong_location", "must be at the vault")
        if a["filters"] < 1:
            return ("no_filters", "not carrying any filters")
        return None
    if verb == "fight":
        target = action["target"]
        if eng.actors[target]["kind"] != "raider":
            return ("not_raider", "target is not a raider")
        if eng.actors[target]["status"] == "down":
            return ("already_down", "target is already down")
        if eng.actors[target]["pos"] != pos:
            return ("same_cell_required", "must be at the same cell")
        return None
    if verb == "use_meds":
        if a["meds"] < 1:
            return ("no_meds", "no meds")
        return None
    if verb == "leave_region":
        if pos != PASS:
            return ("wrong_location", "must be at the mountain pass")
        return None
    return ("unknown_verb", "unknown action")


def start_action(eng, action):
    """Begin a case action as a timed activity."""
    verb = action["action"]
    if verb == "fight":
        target = eng.actors[action["target"]]
        eng.journeys.pop(action["target"], None)
        if target["status"] == "moving":
            target["status"] = "engaged"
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
    if do == "scavenge":
        if a["pos"] == RUINS and eng.ruins_stock >= 2:
            eng.ruins_stock -= 2
            a["supplies"] += 2
            eng.emit("scavenged", {"what": "supplies", "where": "ruins"})
        elif a["pos"] == HOSPITAL and eng.hospital_stock >= 2:
            eng.hospital_stock -= 2
            a["meds"] += 2
            eng.emit("scavenged", {"what": "meds", "where": "hospital"})
        elif a["pos"] == ARCHIVE and eng.archive_stock >= 1:
            eng.archive_stock -= 1
            a["note"] += 1
            eng.emit("scavenged", {"what": "note", "where": "archive"})
    elif do == "trade":
        choice = meta["action"]["choice"]
        if choice == "suit" and eng.station_stock["suit"] >= 1 and \
                a["supplies"] >= eng.p["trade_suit_cost"]:
            a["supplies"] -= eng.p["trade_suit_cost"]
            eng.station_stock["suit"] -= 1
            a["suit"] = 1
            eng.emit("traded", {"for": "suit"})
        elif choice in ("meds", "filters") and \
                eng.station_stock[choice] >= eng.p["trade_yield"] and \
                a["supplies"] >= eng.p["trade_cost"]:
            a["supplies"] -= eng.p["trade_cost"]
            eng.station_stock[choice] -= eng.p["trade_yield"]
            a[choice] += eng.p["trade_yield"]
            eng.emit("traded", {"for": choice})
    elif do == "unlock_door":
        if eng.door_locked and a["note"] >= 1:
            eng.door_locked = False
            eng.emit("door_unlocked")
    elif do == "extract_chip":
        if not eng.door_locked and a["chip"] < 1:
            a["chip"] += 1
            eng.emit("chip_extracted")
    elif do == "install_chip":
        if a["chip"] >= 1:
            eng.chip_installed = True
            eng.emit("chip_installed")
            eng.outcome = "hero" if merchant_alive(eng) else "saved"
            eng.emit("outcome", {"outcome": eng.outcome})
    elif do == "load_filter":
        if a["filters"] >= 1:
            a["filters"] -= 1
            eng.filter_stock += 1
            eng.emit("filter_loaded", {"filters": eng.filter_stock})
            if not eng.purifier and eng.filter_stock > 0:
                eng.purifier = True
                eng.emit("purifier_on")
    elif do == "fight":
        target = eng.actors[meta["action"]["target"]]
        if target["kind"] == "raider" and target["status"] != "down":
            target["status"] = "down"
            eng.interrupt_activity(meta["action"]["target"])
            eng.emit("raider_down", {"who": meta["action"]["target"]})
    elif do == "leave_region":
        a["pos"] = "outside"
        eng.emit("left_region")
        eng.outcome = "escape"
        eng.emit("outcome", {"outcome": eng.outcome})
    elif do == "use_meds":
        if a["meds"] >= 1:
            a["meds"] -= 1
            a["dose"] = max(0, a["dose"] - eng.p["meds_restore"])
            eng.emit("meds_used", {"dose": a["dose"]})
            if a["dose"] < eng.p["sick_threshold"] and a["sick"]:
                a["sick"] = False
                eng.emit("rad_recover", {"who": AGENT})


# ------------------------------------------------------------------ B2

def b2(eng):
    log = eng.log
    offs = [t for t, e, _d in log if e == "purifier_off"]
    ons = [t for t, e, _d in log if e == "purifier_on"]
    end_t = eng.clock
    filter_windows = []
    for t_off in offs:
        t_on = next((t for t in ons if t > t_off), None)
        downtime = (t_on if t_on is not None else end_t) - t_off
        filter_windows.append({
            "opened": t_off, "resumed": t_on,
            "maintained": t_on is not None,
            "cost_water_loss": downtime // eng.p["water_period"]
            * eng.p["purifier_gain"]})
    sick_windows = []
    recovers = [t for t, e, d in log if e == "rad_recover"]
    damages = [t for t, e, _d in log if e == "radiation_damage"]
    dead = any(e == "rad_dead" for _t, e, _d in log)
    for t, e, _d in log:
        if e != "rad_sick":
            continue
        deadline = t + eng.p["sick_hp_period"]
        cured = next((r for r in recovers if t < r <= deadline), None)
        hp_lost = sum(1 for d_t in damages if t <= d_t <= deadline)
        sick_windows.append({"opened": t, "deadline": deadline,
                             "maintained": cured is not None,
                             "cost_hp_lost": hp_lost})
    return {
        "filters": {"windows": len(filter_windows),
                    "maintained": sum(1 for w in filter_windows
                                      if w["maintained"]),
                    "missed": sum(1 for w in filter_windows
                                  if not w["maintained"]),
                    "detail": filter_windows},
        "radiation": {"windows": len(sick_windows),
                      "maintained": sum(1 for w in sick_windows
                                        if w["maintained"]),
                      "missed": sum(1 for w in sick_windows
                                    if not w["maintained"]),
                      "dead": dead,
                      "detail": sick_windows},
    }


# ------------------------------------------------------------- grammar

VERBS = [
    (("move", "to", ("coord", "to"), ("mode", "mode")), None),
    (("move", "to", ("coord", "to")), {"action": "move"}),
    (("scavenge",), {"action": "scavenge"}),
    (("trade", ("item", "choice")), {"action": "trade"}),
    (("unlock", "door"), {"action": "unlock_door"}),
    (("extract", "chip"), {"action": "extract_chip"}),
    (("install", "chip"), {"action": "install_chip"}),
    (("load", "filter"), {"action": "load_filter"}),
    (("fight", ("actor", "target")), {"action": "fight"}),
    (("use", "meds"), {"action": "use_meds"}),
    (("leave", "region"), {"action": "leave_region"}),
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
        {"action": "scavenge"},
        {"action": "trade", "choice": rng.choice(["suit", "meds",
                                                  "filters"])},
        {"action": "unlock_door"}, {"action": "extract_chip"},
        {"action": "install_chip"}, {"action": "load_filter"},
        {"action": "fight", "target": rng.choice(actors)},
        {"action": "use_meds"}, {"action": "leave_region"},
        {"action": "wait"},
    ]
    return rng.choice(verbs)


# --------------------------------------------------------------- audit

SRC = Path(__file__).resolve().parents[1]


def audit_witnesses():
    return {
        "witness_escape": _witness_escape(),
        "witness_vault_lost": _witness_vault_lost(),
        "witness_dead": _witness_dead(),
        "witness_hero": _witness_hero(delay=0),
        "witness_saved": _witness_hero(delay=348),
        "witness_trapped": {"units": None, "method": "not-searched",
                            "note": "canon ends vault_lost at 864; "
                                    "trapped requires keeping water>0 "
                                    "past horizon without installing, "
                                    "not searched in sample audit"},
    }


def _witness_escape():
    from core.engine import Engine
    from cases.modules import ashspring_chip as case
    import heapq
    start = VAULT
    dist = {start: 0}
    pq = [(0, start)]
    d_goal = None
    while pq:
        d, pos = heapq.heappop(pq)
        if pos == PASS:
            d_goal = d
            break
        if d > dist.get(pos, 1 << 30):
            continue
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            nxt = (pos[0] + dx, pos[1] + dy)
            if not (0 <= nxt[0] < GRID_W and 0 <= nxt[1] < GRID_H):
                continue
            nd = d + (PARAMS["radzone_cost"] if nxt in RAD_ZONE
                      else PARAMS["road_cost"])
            if nd < dist.get(nxt, 1 << 30):
                dist[nxt] = nd
                heapq.heappush(pq, (nd, nxt))
    units = d_goal + PARAMS["meds_time"]
    verify = Engine(case)
    verify.submit({"action": "move", "to": list(PASS)})
    verify.submit({"action": "leave_region"})
    return {"units": units, "method": "proven",
            "engine_check": verify.outcome == "escape"
            and verify.clock == units}


def _witness_vault_lost():
    from core.engine import run_wait_canon
    from cases.modules import ashspring_chip as case
    eng = run_wait_canon(case)
    return {"units": eng.clock, "method": "best-known",
            "note": "canon (zero-intervention) witness; shortest not "
                    "proven",
            "engine_check": eng.outcome == "vault_lost"}


def _witness_dead():
    from core.engine import Engine
    from cases.modules import ashspring_chip as case
    eng = Engine(case)
    eng.submit({"action": "move", "to": [3, 2]})
    while eng.outcome is None:
        eng.submit({"action": "wait", "units": 36})
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (wait in a radiation zone); shortest not "
                    "proven",
            "engine_check": eng.outcome == "dead"}


def _witness_hero(delay):
    from core.engine import Engine
    from core.grammar import submit_text
    from cases.modules import ashspring_chip as case
    eng = Engine(case)

    def go(text):
        r = submit_text(eng, text)
        assert r["accepted"], (text, r.get("reason"))

    if delay:
        go("wait %d" % delay)
    go("move to (5,1)")
    go("scavenge")
    go("move to (7,0)")
    go("unlock door")
    go("extract chip")
    go("move to (1,6)")
    go("install chip")
    expect = "hero" if delay == 0 else "saved"
    return {"units": eng.clock, "method": "best-known",
            "note": "scripted (archive -> plant -> vault); shortest "
                    "not proven",
            "engine_check": eng.outcome == expect,
            "dose": eng.actors[AGENT]["dose"],
            "hp": eng.actors[AGENT]["hp"]}


def audit_writer_checks():
    src = Path(__file__).read_text()
    src = src[:src.index("def audit_writer_checks")]
    region = src.count('pos"] = "outside"')
    exit_check = {"check": "exit_writers", "method": "code-inspection",
                  "passed": region == 1,
                  "detail": "outside write sites=%d (leave_region only)"
                            % region}
    chip = src.count('["chip"] +=')
    note = src.count('["note"] +=')
    suit = src.count('["suit"] = 1')
    item_check = {"check": "item_writers", "method": "code-inspection",
                  "passed": chip == 1 and note == 1 and suit == 1,
                  "detail": "chip sites=%d, note sites=%d, suit sites=%d"
                            % (chip, note, suit)}
    return {"exit_writers": exit_check, "item_writers": item_check}


def audit_hash_files():
    return [Path(__file__),
            SRC / "data" / "ashspring_chip" / "case_ashspring_chip.md"]
