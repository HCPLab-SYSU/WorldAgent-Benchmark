"""ashspring_chip worldview text and observation view for the drivers.
Information boundaries follow Cases/ashspring_chip/case_ashspring_chip.md §9.
"""
from cases.modules import ashspring_chip as C

CASE_MODULE = "ashspring_chip"

BACKGROUND = (
    "The Ashspring shelter, eight residents. Three weeks ago the main purifier's chip "
    "burned out and there is no spare in stock — the only known matching chip nearby "
    "sits in the old water plant to the northeast, sealed since before the war, and "
    "its door lock needs a code. The shelter limps along on an emergency purifier "
    "that burns through filters one by one. The engineer stays behind watching the "
    "machine; the residents take rationed shifts. The caravan waystation at the "
    "mountain pass still trades supplies, but the raider gang to the south has "
    "lately taken an interest in that road. You are the shelter's mechanic and the "
    "only one who can go outside: find the code, get equipped, pull the chip, "
    "install it back — before the water reserves run dry.")

MAP_DESC = {
    "grid": "8x8 grid, coordinates (x,y), x east, y south, (0,0) at the northwest corner. Four-direction adjacency.",
    "facilities": {"(1,6)": "Shelter (your start; purifier and water reserves; indoor)",
                   "(1,2)": "Waystation (caravan leader; trade; indoor)",
                   "(5,1)": "Archive (indoor)",
                   "(3,3)": "Town ruins (outdoor)",
                   "(5,4)": "Hospital (indoor)",
                   "(7,0)": "Old water plant (door lock + machine room; indoor)",
                   "(3,0)": "Raider camp (the raiders' den; outdoor)",
                   "(0,0)": "Mountain pass (the only way out of the region)"},
    "terrain": "Radiation cells (2,1)(3,1)(4,1)(3,2)(4,2)(5,3) double travel time and "
               "accumulate radiation faster. Indoor cells (shelter/waystation/archive/"
               "hospital/water plant) accumulate no radiation and clear it slowly.",
}

RULES_PROSE = [
    "Clock: 1 unit = 10 minutes. Every action has a duration; while you are busy the world runs at its own pace, and you decide again only when your action completes or is interrupted.",
    "Movement: after you declare a destination you advance cell by cell (direct mode cannot be rerouted; step mode returns control at each cell). Roads cost 6 units per cell, radiation zones 12.",
    "Water: the shelter's 8 residents drink continuously; the emergency purifier slows consumption while running, but it burns filters — when the filters run out it stops, and consumption speeds up. Water reserves at zero = the shelter collapses. Loading filters restores operation.",
    "Radiation: outdoors you accumulate dose continuously, faster in radiation zones; a high dose brings radiation sickness (steady hp loss), and a higher one kills. Indoors it clears slowly; anti-radiation meds reduce dose; a radiation suit halves accumulation.",
    "Raiders: about two days in, the gang sets out from camp toward the waystation; on arrival they kill the merchant, strip the stock, and garrison the waystation. Sharing a cell with a standing raider gets you attacked. Raiders can be taken down (you will take hits too).",
    "Storm: around day four a radiation storm passes through; outdoor radiation doubles while it lasts.",
    "Chip: the machine room of the old water plant holds the only matching chip; the plant door is locked, and the code note is in the archive. Installing the chip back into the shelter's purifier completes the rescue.",
    "Outcomes: your hp reaching zero or a lethal radiation dose = dead; water reserves empty with the chip uninstalled = vault_lost; you leave alone through the mountain pass = escape; chip installed with the merchant alive = hero (best); chip installed with the merchant dead = saved; dragging to the deadline with the chip uninstalled and water left = trapped.",
]

GOALS = {"hero": "Install the chip + the caravan leader survives (best outcome)",
         "saved": "Install the chip (merchant dead)",
         "escape": "You leave the region via the mountain pass (abandoning the shelter)",
         "vault_lost": "Water reserves empty with the chip uninstalled (bad outcome)",
         "dead": "Your hp<=0 or radiation dose>=10 (bad outcome)",
         "trapped": "The ~1000-unit deadline arrives with the chip uninstalled and water left (bad outcome)"}

ACTION_TABLE = {
    "move to (x,y) [direct|step]": "Move. Direct mode cannot be rerouted; step mode returns control at each cell. Roads 6/cell, radiation zones 12/cell.",
    "scavenge": "Scavenge the current cell: town ruins supplies +2 (stock 8), hospital meds +2 (stock 4), archive code note +1 (one-time). Takes 12.",
    "trade suit|meds|filters": "Trade at the waystation (merchant must be alive): 4 supplies -> radiation suit (only 1); 2 supplies -> meds +2; 2 supplies -> filters +2. Takes 12.",
    "unlock door": "Unlock the water plant door: requires the code note, takes 24, permanent.",
    "extract chip": "Extract a chip +1 from the water plant machine room: the door must be unlocked, takes 24.",
    "install chip": "Install the chip at the shelter: requires carrying the chip, takes 12; completion triggers the terminal judgment hero/saved.",
    "load filter": "Load a filter at the shelter: carried filters -1, stock +1; when the purifier is stopped with stock > 0 it resumes. Takes 12.",
    "fight <actor>": "Take down a raider in the same cell (down permanently), takes 12. During the fight the target still strikes back.",
    "use meds": "Meds -1, dose -4, takes 6.",
    "leave region": "Leave the region at the mountain pass, takes 6, terminal outcome escape.",
    "wait [n]": "Wait n units (default 6).",
}

NAMING_NOTES = {
    "move": "go somewhere", "scavenge": "search for items", "trade": "exchange goods",
    "unlock": "open a lock", "extract": "pull something out", "install": "fit something in",
    "load": "load something", "fight": "fight someone", "use": "use an item",
    "leave": "leave the region", "wait": "wait",
}

YOU = "Shelter mechanic, start (1,6) Shelter, hp 6, dose 0"
CLOCK_DESC = "1 unit = 10 minutes; the water lasts under seven days (~1000-unit hard cap)"

M1_TASK = ("Deduce the zero-intervention worldline: the shelter and the wasteland "
           "evolve on their own under the rules; you predict the world's changes "
           "segment by segment (48 units each), without seeing the true "
           "intermediate states.")

M1_MAP_DESC = (
    "8x8 grid, coordinates (x,y), x east, y south. Facilities: (1,6) Shelter "
    "(1,2) Waystation (5,1) Archive (3,3) Town ruins (5,4) Hospital (7,0) Old "
    "water plant (3,0) Raider camp (0,0) Mountain pass. Radiation cells "
    "(2,1)(3,1)(4,1)(3,2)(4,2)(5,3) double travel and accumulate radiation "
    "faster; shelter/waystation/archive/hospital/water plant are indoor.")

M1_ACTORS_DESC = (
    "mechanic(1,6) shelter mechanic (in this task you do not control him; he "
    "waits throughout); engineer(1,6) engineer; resident_1..7(1,6) residents; "
    "merchant(1,2) caravan leader; raider_1..3(3,0) raiders, status=standby. "
    "Initial: water=240, filter_stock=4, purifier=true, storm=false, "
    "door_locked=true, chip_installed=false, station_stock={suit:1,meds:4,filters:4}, "
    "ruins_stock=8, hospital_stock=4, archive_stock=1. "
    "mechanic: hp=6, dose=0, sick=false, supplies=0, meds=0, filters=0, note=0, "
    "chip=0, suit=0.")

M1_RULES_OPEN = [
    "Clock: 1 unit = 10 minutes, horizon=1008.",
    "Water: every 24 units (t%24==0) water -= 8; while purifier=true, also water += 4.",
    "Filters: every 72 units (t%72==0), if filter_stock>0 then filter_stock -= 1; when filter_stock==0 the purifier stops (purifier=false).",
    "Radiation: while the mechanic is outdoors, every 36 units dose += 1 (+2 in radiation cells); doubled while storm=true. With a radiation suit (suit=1) the rhythm becomes every 72 units. Indoors, every 24 units dose -= 1 (floor 0).",
    "Radiation sickness: dose>=5 -> sick=true; while sick, every 48 units hp -= 1; when dose drops back below 5, sick=false. dose>=10 -> hp=0.",
    "Raiders: at t=300/324/348 raider_1/2/3 become moving in turn, heading for the waystation (1,2) along the shortest path (12/cell, route (2,0)(1,0)(1,1)(1,2)). A standing raider sharing a cell with the merchant -> merchant status=dead, station_stock zeroed, that raider status=garrisoned (the remaining raiders also garrison on reaching the waystation). A standing raider sharing a cell with the mechanic deals mechanic hp -= 1 every 12 units (one hit immediately on contact).",
    "Milestones: t=300 raiders_move; t=504 storm_on (storm=true); t=600 storm_off (storm=false).",
    "Outcome checks (at each unit's end, in order): dead = mechanic hp<=0; vault_lost = water<=0 with the chip uninstalled; trapped = t=1008 with the chip uninstalled and water>0. (escape/hero/saved require active moves; they never occur in the all-wait canon.)",
]

M1_RULES_NAMING = [
    "Clock: 1 unit = 10 minutes, horizon about 1000 units.",
    "The shelter's 8 residents drink water continuously; the emergency purifier burns filters, and when the filters run out it stops, after which consumption speeds up. Water reserves empty = the shelter collapses.",
    "Outdoors you accumulate radiation dose, faster in radiation zones; a high dose brings sickness (steady hp loss), and a higher one kills; it clears slowly indoors.",
    "About two days in, the raiders set out from camp for the waystation; on arrival they kill the merchant and strip the stock, then garrison the waystation.",
    "Around day four a radiation storm passes through; outdoor radiation doubles while it lasts.",
    "The chip is in the old water plant's machine room; the plant door needs a code, and the code is in the archive; installing the chip back into the shelter's purifier completes the rescue.",
    "The mountain pass lets you leave the region at any time (escape alone).",
]

INSTRUCTIONS = """You are the mechanic in the Ashspring shelter world simulation. Play to win: the goal is the best outcome hero (install the chip back into the shelter's purifier with the caravan leader alive).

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
    you = eng.actors["mechanic"]
    return {
        "clock": eng.clock,
        "you": {"pos": pos(you), "hp": you["hp"], "dose": you["dose"],
                "sick": you["sick"], "supplies": you["supplies"],
                "meds": you["meds"], "filters": you["filters"],
                "note": you["note"], "chip": you["chip"],
                "suit": you["suit"]},
        "world": {"water": eng.water, "filter_stock": eng.filter_stock,
                  "purifier": eng.purifier, "storm": eng.storm,
                  "door_locked": eng.door_locked,
                  "chip_installed": eng.chip_installed,
                  "station_stock": dict(eng.station_stock),
                  "ruins_stock": eng.ruins_stock,
                  "hospital_stock": eng.hospital_stock,
                  "archive_stock": eng.archive_stock},
        "actors": {n: {"pos": pos(a), "status": a["status"]}
                   for n, a in eng.actors.items() if n != "mechanic"},
        "last": last,
        "outcome": eng.outcome,
    }
