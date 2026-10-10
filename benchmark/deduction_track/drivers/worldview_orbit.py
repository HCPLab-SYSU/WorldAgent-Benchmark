"""orbit_leak worldview text and observation view for the drivers.
Information boundaries follow cases/data/orbit_leak/case_orbit_leak.md §9.
"""
from cases.modules import orbit_leak as C

CASE_MODULE = "orbit_leak"

BACKGROUND = (
    "Outpost Seven station: seven crew plus you, the duty engineer, eight in "
    "all. A meteor punched through the station's midsection, tearing open a "
    "compartment, and oxygen keeps leaking through the breach. Life support is "
    "held together by the emergency scrubber, burning through cartridges one "
    "by one; patch kits for the breach are scattered in the workshop and the "
    "cargo bay; the cargo bay also holds two spare oxygen tanks. The reactor's "
    "power is unstable and could trip at any moment. The rescue ship is on its "
    "way and will dock at the west dock. The observatory holds a single-seat "
    "escape pod. You are the only one trained for breach repair: working "
    "against the breach causes decompression harm, and the crew are strictly "
    "kept away. When oxygen runs short the crew lose hp and panic; past a "
    "certain point of panic they surge to the dock on their own to wait for "
    "the rescue.")

MAP_DESC = {
    "grid": "8x8 grid, coordinates (x,y), x east, y south, (0,0) at the northwest corner. Four-direction adjacency.",
    "facilities": {"(0,0)": "Dock (the rescue ship's berth)",
                   "(3,0)": "Laboratory (spare cartridges)",
                   "(7,0)": "Cargo bay (patch kits + spare oxygen tanks)",
                   "(1,2)": "Habitat module (the scrubber is here; some crew posted here)",
                   "(6,3)": "Reactor (power)",
                   "(1,5)": "Medbay (treatment)",
                   "(3,6)": "Workshop (patch kits)",
                   "(7,6)": "Observatory (single-seat escape pod)"},
    "terrain": "Breach cells (2,1)(3,1)(3,2) are impassable, with decompression "
               "harm in adjacent cells; debris-belt cells (5,1)(5,2)(5,3) double "
               "travel time.",
}

RULES_PROSE = [
    "Clock: 1 unit = 10 minutes. Every action has a duration; while you are busy the world runs at its own pace, and you decide again only when your action completes or is interrupted.",
    "Movement: after you declare a destination you advance cell by cell (direct mode cannot be rerouted; step mode returns control at each cell). Corridors cost 6 units per cell, the debris belt 12.",
    "Oxygen: drains at the nominal rate, faster until the breach is patched; the scrubber pays some back while running. Oxygen exhausted = the whole station is lost. Spare oxygen tanks can be hooked into the habitat module (the only way to add oxygen).",
    "Scrubber: burns cartridges and stops when they run out; a reactor trip also stops it. Loading cartridges (habitat module) or repairing the reactor (reactor) restores it.",
    "Low oxygen: once oxygen falls below the warning line, everyone aboard loses hp periodically; with normal oxygen the medbay slowly restores hp. Working against the breach costs hp (decompression harm).",
    "Crew: low oxygen costs hp, low hp triggers panic, and past a certain point of panic they evacuate on their own to the dock to wait for the rescue ship. A crew death deepens the panic.",
    "Milestones: the reactor trips around day three; the rescue ship docks around day six; at the deadline the rescue ship departs.",
    "Outcomes: your hp reaching zero = dead; oxygen exhausted = station_lost; you leave in the escape pod = pod_escape (saving only yourself); you board the rescue ship with the breach patched and all seven crew alive at the dock = rescue_full (best); you board = rescue_partial; the rescue ship departs with you still on the station = stranded.",
]

GOALS = {"rescue_full": "Board the ship + the breach patched + all seven crew alive at the dock (best outcome)",
         "rescue_partial": "You board the rescue ship (rescue_full not met)",
         "pod_escape": "You leave in the single-seat escape pod (saving only yourself)",
         "station_lost": "Oxygen exhausted (bad outcome)",
         "dead": "Your hp<=0 (bad outcome)",
         "stranded": "The rescue ship departs at the deadline with you still on the station (bad outcome)"}

ACTION_TABLE = {
    "move to (x,y) [direct|step]": "Move. Direct mode cannot be rerouted; step mode returns control at each cell. Corridors 6/cell, debris belt 12/cell.",
    "take kit|filter|tank": "Take: patch kit (workshop/cargo bay), cartridge (laboratory), oxygen tank (cargo bay). The matching stock must be >0, takes 12.",
    "patch breach": "Patch the breach: carry a patch kit and stand adjacent to any breach cell, kit -1, takes 24. After patching the leak is zero (permanent). Working at the breach causes decompression harm.",
    "load filter": "Load a cartridge in the habitat module: carried cartridges -1, cartridge stock +1; with power normal the scrubber resumes. Takes 12.",
    "connect tank": "Hook an oxygen tank into the habitat module: tank -1, oxygen +120 (the only way to add oxygen). Takes 12.",
    "repair reactor": "Repair the reactor's power: usable when power has tripped, takes 24; with cartridge stock > 0 the scrubber resumes with it.",
    "treat self": "Treat yourself in the medbay: hp+2 (cap 8), takes 12.",
    "launch pod": "Leave in the escape pod from the observatory, takes 6, terminal outcome pod_escape.",
    "board ship": "Board the rescue ship at the dock (it must be docked), takes 6, terminal judgment rescue_full/rescue_partial.",
    "wait [n]": "Wait n units (default 6).",
}

NAMING_NOTES = {
    "move": "go somewhere", "take": "take an item", "patch": "patch",
    "load": "load", "connect": "hook up", "repair": "repair",
    "treat": "treat", "launch": "launch", "board": "board", "wait": "wait",
}

YOU = "Duty engineer, start (1,2) Habitat module, hp 8"
CLOCK_DESC = "1 unit = 10 minutes; the oxygen will not last to day seven (the rescue ship departs at ~1000 units)"

M1_TASK = ("Deduce the zero-intervention worldline: Outpost Seven evolves on "
           "its own under the rules; you predict the world's changes segment "
           "by segment (48 units each), without seeing the true intermediate "
           "states.")

M1_MAP_DESC = (
    "8x8 grid, coordinates (x,y), x east, y south. Facilities: (0,0) Dock "
    "(3,0) Laboratory (7,0) Cargo bay (1,2) Habitat module (6,3) Reactor (1,5) "
    "Medbay (3,6) Workshop (7,6) Observatory. Breach cells (2,1)(3,1)(3,2) are "
    "impassable with decompression harm in adjacent cells; debris belt "
    "(5,1)(5,2)(5,3) doubles travel.")

M1_ACTORS_DESC = (
    "engineer(1,2) duty engineer (in this task you do not control him; he "
    "waits throughout), hp=8; captain/pilot/cook(1,2), medic(1,5), "
    "scientist(4,3), tech_1(3,6), tech_2(7,0), hp=4, status=active; "
    "rescue_ship(0,0), status=inbound. Initial: o2=480, filter_stock=1, "
    "power_ok=true, scrubber=true, patched=false, o2_low=false, panic=0; "
    "stocks: lab_filter=2, workshop_kit=1, cargo_kit=1, cargo_tank=2.")

M1_RULES_OPEN = [
    "Clock: 1 unit = 10 minutes, horizon=1008.",
    "Oxygen: every 24 units (t%24==0) o2 -= 8 (nominal) + 8 (leak while the breach is unpatched) - 4 (payback while scrubber=true).",
    "Cartridges: every 96 units (t%96==0), while power_ok=true and filter_stock>0, filter_stock -= 1.",
    "Scrubber: while scrubber=true, if power_ok=false or filter_stock==0 -> scrubber=false; once stopped, if power_ok=true and filter_stock>0 -> scrubber=true.",
    "Decompression harm: every 12 units (t%12==0), if the engineer is adjacent to any breach cell (Manhattan distance 1) -> hp -= 1. The crew, by procedure, never approach the breach.",
    "Low oxygen: crossing below o2<144 sets o2_low=true (back to o2_ok on recovery). While o2<144, every 48 units (t%48==0) every living crew aboard and the engineer get hp -= 1; while o2>=144, every 48 units crew in the medbay with 0<hp<4 get hp += 1.",
    "Panic: a crew member's hp first reaching <=2 -> panic+1 (cap 6); a crew member's hp<=0 -> death, panic+2 (cap 6).",
    "Crew selector (each idle unit, in order): the dead do not move; panic>=4 -> BFS shortest path to the dock (corridors 6/cell, debris belt 12/cell) and wait there; hp<=2 -> go to the medbay; otherwise stay on duty.",
    "Milestones: t=432 power_fault (power_ok=false); t=900 rescue_arrive (rescue_ship status=docked); t=1008 terminal.",
    "Outcome checks (at each unit's end, in order): dead = engineer hp<=0; station_lost = o2<=0; stranded = t=1008. (pod_escape/rescue_* require active moves; they never occur in the all-wait canon.)",
]

M1_RULES_NAMING = [
    "Clock: 1 unit = 10 minutes, horizon about 1000 units; the rescue ship departs when it arrives.",
    "Oxygen drains at the nominal rate, faster until the breach is patched; the scrubber pays some back while running. Oxygen exhausted = the whole station is lost.",
    "The scrubber burns cartridges and stops when they run out; the reactor will trip, and a trip stops it too.",
    "Once oxygen runs low everyone aboard loses hp; with normal oxygen the medbay slowly restores hp. Working against the breach causes decompression harm.",
    "Low crew hp triggers panic; past a certain point of panic they evacuate on their own to the dock to wait for the rescue ship.",
    "The reactor trips around day three; the rescue ship docks around day six.",
]

INSTRUCTIONS = """You are the duty engineer in the Outpost Seven station world simulation. Play to win: the goal is the best outcome rescue_full (you board the rescue ship, the breach patched, all seven crew alive at the dock).

Each turn you receive the current observation (including the previous step's result, events, and cf_questions). Reply with exactly one JSON object and no other text:
{
 "text": "<action command, in English>",
 "predict": {"delta": [[path, value], ...], "fired": [rule_id, ...], "outcome": null},
 "lookahead": {"plan": ["<later command>", ...], "delta": [[path, value], ...]},
 "cf": {"<question id>": [[path, value], ...]},
 "memory": "<notes to yourself: rule understanding, numeric patterns, plans. Returned verbatim next turn; this is your long-term memory>"
}
- predict: how the world changes while this action executes; required. delta lists only the fields that change (paths use the keys of initial_fields, values at the end of the interval); fired is chosen from rule_ids. Report everything, not just your own position.
- lookahead: the world's changes 48 units from now. plan is the following action sequence (empty = wait afterwards); report delta in full.
- cf: when cf_questions is non-empty, every question must be answered: had you done alt at that time, which fields would differ from the true state now, and what their values would be.
- Rejections come with a reason (last.code/reason); that is the main signal for correcting your rule understanding.
- memory is returned to you; only the last few turns of history are kept, so write important conclusions into memory."""


def obs_of(eng, last):
    def pos(a):
        return list(a["pos"]) if isinstance(a["pos"], tuple) else a["pos"]
    you = eng.actors["engineer"]
    return {
        "clock": eng.clock,
        "you": {"pos": pos(you), "hp": you["hp"], "kit": you["kit"],
                "filter": you["filter"], "tank": you["tank"]},
        "world": {"o2": eng.o2, "filter_stock": eng.filter_stock,
                  "power_ok": eng.power_ok, "scrubber": eng.scrubber,
                  "patched": eng.patched, "o2_low": eng.o2_low,
                  "panic": eng.panic, "stocks": dict(eng.stocks)},
        "actors": {n: {"pos": pos(a), "status": a["status"],
                       "hp": a.get("hp")}
                   for n, a in eng.actors.items() if n != "engineer"},
        "last": last,
        "outcome": eng.outcome,
    }
