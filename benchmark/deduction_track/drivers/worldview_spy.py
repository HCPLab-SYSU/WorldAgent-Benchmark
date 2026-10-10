"""spy_wire worldview text and observation view for the drivers.
Information boundaries follow Cases/spy_wire/case_spy_wire.md §9.
"""
from cases.modules import spy_wire as C

CASE_MODULE = "spy_wire"

BACKGROUND = (
    "Haibo City, enemy-occupied territory. The underground line is down to a "
    "few people: Old Zhou the contact keeps the dead drop east of town; Old "
    "Wu the cook runs the handover of the second intelligence item; the "
    "newsboy in the square and the kitchen hand are its ears. The bad news: "
    "there is a mole on the line, and the police are closing in — Old Zhou "
    "could be taken at any moment. Your job: find out who the mole is, warn "
    "Old Zhou to move, get both intelligence items to the radio (it only "
    "dares power up in fixed windows), then catch the last ferry. The "
    "constables patrol fixed routes; carrying intelligence while a constable "
    "is in your face gets marked; too much exposure is when the net closes.")

MAP_DESC = {
    "grid": "8x8 grid, coordinates (x,y), x east, y south, (0,0) at the northwest corner. Four-direction adjacency.",
    "facilities": {"(1,1)": "Safe house (your start; exposure fades here)",
                   "(5,1)": "Dead drop (contact Old Zhou; intelligence A)",
                   "(1,4)": "Kitchen (cook Old Wu + informant 2; intelligence B)",
                   "(3,3)": "Square (informant 1)",
                   "(5,4)": "Radio (transmission windows)",
                   "(3,6)": "Police station (the constables' start)",
                   "(7,0)": "Dock (the ferry)"},
    "terrain": "The whole map costs 6 units/cell.",
}

RULES_PROSE = [
    "Clock: 1 unit = 10 minutes. Every action has a duration; while you are busy the world runs at its own pace, and you decide again only when your action completes or is interrupted.",
    "Exposure: carrying intelligence with a constable in your face (same cell) gets marked; exposure fades slowly in the safe house; exposure filled up is when the net closes (caught).",
    "The mole: each of the two informants knows something (ask); asked of both, you can confirm who the mole is. Touch the second intelligence item before confirming, and you walk into the trap yourself.",
    "Old Zhou: sooner or later the police sweep reaches him; warning him face to face in advance (warn) saves him. If he is taken, intelligence A can never be sent.",
    "Radio: it only dares power up in fixed windows (send); transmitting outside a window is impossible. The radio lies on the constables' patrol route — do not idle nearby.",
    "Ferry: docks around day six (board).",
    "Outcomes: exposure filled = caught; Old Zhou taken = network_burned; both items sent and you board = clean_exit (best); you board with items unsent = extracted; the ferry leaves with you still here = missed_boat.",
]

GOALS = {"clean_exit": "Both intelligence items sent + you board the ferry (best outcome)",
         "extracted": "You board the ferry (items not all sent)",
         "caught": "Exposure filled, you are taken (bad outcome)",
         "network_burned": "Old Zhou is taken; intelligence A can never be sent (bad outcome)",
         "missed_boat": "The ferry leaves with you still here (bad outcome)"}

ACTION_TABLE = {
    "move to (x,y) [direct|step]": "Move. Direct mode cannot be rerouted; step mode returns control at each cell. 6/cell.",
    "ask <actor>": "Ask an informant (same cell), takes 12. Asked of both, the mole is confirmed.",
    "warn contact_1": "Warn Old Zhou face to face (same cell), takes 12. After the warning he moves to the safe house.",
    "take intel": "Take intelligence: the dead drop for item A (Old Zhou not taken); the kitchen with Old Wu for item B (exposure +2 while the mole is unconfirmed). Takes 12.",
    "send": "Transmit at the radio: must carry intelligence and be inside a window, intelligence -1, sent +1, takes 24.",
    "board": "Board the ferry at the dock (it must be docked), takes 6, terminal judgment.",
    "wait [n]": "Wait n units (default 6).",
}

NAMING_NOTES = {
    "move": "go somewhere", "ask": "ask someone", "warn": "warn someone",
    "take": "take an item", "send": "transmit", "board": "board", "wait": "wait",
}

YOU = "Courier, start (1,1) Safe house"
CLOCK_DESC = "1 unit = 10 minutes; the ferry arrives around day six (~900 units)"

M1_TASK = ("Deduce the zero-intervention worldline: Haibo City evolves on its "
           "own under the rules; you predict the world's changes segment by "
           "segment (48 units each), without seeing the true intermediate "
           "states.")

M1_MAP_DESC = (
    "8x8 grid, coordinates (x,y), x east, y south. Facilities: (1,1) Safe "
    "house (5,1) Dead drop (1,4) Kitchen (3,3) Square (5,4) Radio (3,6) Police "
    "station (7,0) Dock. The whole map 6/cell.")

M1_ACTORS_DESC = (
    "courier(1,1) courier (in this task you do not control him; he waits "
    "throughout); contact_1(5,1) contact Old Zhou, warned=false; contact_2(1,4) "
    "cook Old Wu; informant_1(3,3) informant 1; informant_2(1,4) informant 2; "
    "patrol_1/patrol_2(3,6) constables; boat(7,0) ferry, status=en_route. "
    "Initial: exposure=0, hints=0, mole_marked=false, intel_a=0, intel_b=0, "
    "sent=0.")

M1_RULES_OPEN = [
    "Clock: 1 unit = 10 minutes, horizon=1008.",
    "Constable routes (6/cell, looping): patrol_1 police station 60/square 48/(4,4) 36/radio 36/square 36; patrol_2 police station 96/kitchen 48/(3,1) 36/dead drop 36/square 48.",
    "Exposure: while the courier carries intelligence and shares a cell with a constable, every 12 units exposure += 1 (independent cooldown per constable). While the courier is in the safe house, every 48 units exposure -= 1 (floor 0).",
    "Milestones: t=480 arrest — contact_1 not warned is taken (status=arrested, pos=police station); if warned, arrest_failed; t=900 boat=docked.",
    "Radio windows: [240,432) and [624,816); send is legal only inside a window.",
    "Outcome checks (at each unit's end, in order): caught = exposure>=3; network_burned = contact_1 taken; missed_boat = t=1008. (clean_exit/extracted require actively boarding; they never occur in the canon.)",
]

M1_RULES_NAMING = [
    "Clock: 1 unit = 10 minutes, horizon about 1000 units.",
    "The constables patrol fixed routes around the city.",
    "Carrying intelligence with a constable in your face gets exposure marked; exposure fades in the safe house.",
    "Old Zhou runs into trouble around day three; warning him in advance saves him.",
    "The radio only dares power up in fixed windows.",
    "The ferry arrives around day six.",
]

INSTRUCTIONS = """You are the courier in the Haibo City espionage world simulation. Play to win: the goal is the best outcome clean_exit (both intelligence items sent, and you aboard the ferry).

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
    you = eng.actors["courier"]
    return {
        "clock": eng.clock,
        "you": {"pos": pos(you),
                "carrying": {"intel_a": eng.intel_a,
                             "intel_b": eng.intel_b},
                "sent": eng.sent, "hints": eng.hints},
        "world": {"exposure": eng.exposure,
                  "boat": eng.actors["boat"]["status"]},
        "actors": {n: {"pos": pos(a), "status": a["status"]}
                   for n, a in eng.actors.items()
                   if n not in ("courier", "boat")},
        "last": last,
        "outcome": eng.outcome,
    }
