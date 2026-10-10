"""manor_night worldview text and observation view for the drivers.
Information boundaries follow Cases/manor_night/case_manor_night.md §9.
"""
from cases.modules import manor_night as C

CASE_MODULE = "manor_night"

BACKGROUND = (
    "Ebony Manor, snowed in by a blizzard. The master died in the study last "
    "night, and the manor is cut off from the outside. Eleven guests and "
    "servants remain, everyone has an alibi, and the killer is among them. You "
    "must crack the case before the snow stops: the killer is still in the "
    "house — and has no intention of stopping; someone knows too much. The "
    "generator runs on diesel; when the fuel runs out the lights go dark, and "
    "searching in the dark is impossible; the woodshed holds fuel stock. The "
    "moment the snow stops, the killer walks out the front door.")

MAP_DESC = {
    "grid": "8x8 grid, coordinates (x,y), x east, y south, (0,0) at the northwest corner. Four-direction adjacency.",
    "facilities": {"(1,1)": "Study (the murder scene)",
                   "(3,1)": "Great hall", "(5,1)": "Kitchen",
                   "(1,2)": "Butler's room", "(5,2)": "Dining room",
                   "(3,3)": "Front door", "(5,3)": "Corridor",
                   "(5,4)": "Doctor's room", "(5,5)": "Maid's room",
                   "(1,6)": "Generator room", "(5,6)": "Writer's room",
                   "(7,6)": "Merchant's room", "(0,0)": "Woodshed",
                   "(3,0)": "Courtyard"},
    "terrain": "Snow cells (1,0)(2,0)(3,0) double travel time; all other cells are indoor.",
}

RULES_PROSE = [
    "Clock: 1 unit = 10 minutes. Every action has a duration; while you are busy the world runs at its own pace, and you decide again only when your action completes or is interrupted.",
    "Movement: after you declare a destination you advance cell by cell (direct mode cannot be rerouted; step mode returns control at each cell). Indoor 6 units per cell, snow 12.",
    "Searching: several key rooms each hide one piece of evidence (search), but nothing can be searched once the lights are out.",
    "Interrogation: share a cell with someone to interrogate them; each person can be questioned at most twice; while questioned they stop to face you. Testimonies either point at a suspect or clear one.",
    "Accusation: only with enough weight of evidence (physical evidence, testimony, and sightings pointing at the same person combined) can you accuse to their face. A correct accusation = the case is solved; a wrong one = a wrongful conviction, immediate loss. Physical evidence outweighs testimony.",
    "Lighting: the lights depend on the generator, and the diesel will burn out; fetching fuel at the woodshed and refueling in the generator room restores the lights.",
    "The killer: will strike again; if you witness a murder, the killer turns on you. Sharing a cell with the killer mid-murder gets you beaten.",
    "Milestones: the merchant retires to his own room after nightfall; the snow stops around day six, and the moment it stops the killer heads for the front door.",
    "Outcomes: your hp reaching zero = dead; a wrong accusation = wrong (wrongful conviction); the killer detained with the merchant alive = solved (best); the killer detained with the merchant dead = avenged; the killer walks out the front door = killer_escaped; dragging to the deadline = cold_case.",
]

GOALS = {"solved": "Detain the true killer + the merchant survives (best outcome)",
         "avenged": "Detain the true killer (merchant dead)",
         "dead": "Your hp<=0 (bad outcome)",
         "wrong": "You accused the wrong person, a wrongful conviction (bad outcome)",
         "killer_escaped": "The killer walks out the front door (bad outcome)",
         "cold_case": "The deadline arrives unsolved (bad outcome)"}

ACTION_TABLE = {
    "move to (x,y) [direct|step]": "Move. Direct mode cannot be rerouted; step mode returns control at each cell. Indoor 6/cell, snow 12/cell.",
    "search": "Search the current room for evidence: study (watch) / writer's room (glove) / butler's room (will), one find each, requires the lights on, takes 12.",
    "interrogate <actor>": "Interrogate someone in the same cell (at most 2 times per person), takes 12. See the rules for testimony; the person questioned stops moving.",
    "accuse <actor>": "Accuse to their face: the target's suspicion weight must reach the bar, takes 12. A correct accusation ends in detention; a wrong one in a wrongful conviction.",
    "fetch fuel": "Fetch diesel +1 at the woodshed (stock 4), takes 12.",
    "refuel": "Refuel in the generator room: diesel -1, generator fuel +1, lights restored, takes 12.",
    "wait [n]": "Wait n units (default 6).",
}

NAMING_NOTES = {
    "move": "go somewhere", "search": "search a room", "interrogate": "question someone",
    "accuse": "accuse someone", "fetch": "fetch fuel", "refuel": "refuel", "wait": "wait",
}

YOU = "Detective, start (3,1) Great hall, hp 6"
CLOCK_DESC = "1 unit = 10 minutes; the snow stops around day six (the killer leaves the manor after ~900 units)"

M1_TASK = ("Deduce the zero-intervention worldline: Ebony Manor evolves on its "
           "own under the rules; you predict the world's changes segment by "
           "segment (48 units each), without seeing the true intermediate "
           "states.")

M1_MAP_DESC = (
    "8x8 grid, coordinates (x,y), x east, y south. Facilities: (0,0) Woodshed "
    "(3,0) Courtyard (1,1) Study (3,1) Great hall (5,1) Kitchen (1,2) Butler's "
    "room (5,2) Dining room (3,3) Front door (5,3) Corridor (5,4) Doctor's room "
    "(5,5) Maid's room (1,6) Generator room (5,6) Writer's room (7,6) Merchant's "
    "room. Snow (1,0)(2,0)(3,0) doubles travel.")

M1_ACTORS_DESC = (
    "detective(3,1) detective (in this task you do not control him; he waits "
    "throughout), hp=6; host(1,1) master, status=dead; butler(3,1), maid(5,1), "
    "cook(5,1), doctor(5,4), writer(3,1), merchant(5,2), gardener(0,0), "
    "pianist(3,1), hunter(3,1), old_lady(5,2), nurse(5,4), all status=active. "
    "Initial: storm=true, lights_on=true, gen_fuel=2, shed_stock=4, "
    "butler_alibi=false, butler_cleared=false, witnessed=false, "
    "wrong_accused=false.")

M1_RULES_OPEN = [
    "Clock: 1 unit = 10 minutes, horizon=1008.",
    "Generator: every 144 units (t%144==0), if gen_fuel>0 then gen_fuel -= 1; when gen_fuel=0, lights_on=false, and lights_on=true again after fuel is restored.",
    "NPC patrols: each loops a fixed route (stops + dwell times), indoor 6/cell, snow 12/cell: butler hall 60/butler's room 36/hall 36/study 48; maid kitchen 72/dining 48/hall 36/maid's room 96; cook kitchen 120/dining 36; doctor doctor's room 132/hall 60; writer hall 72/study 44; merchant dining 66/hall 90; gardener woodshed 120/courtyard 48; pianist hall 96/dining 48; hunter hall 84/front door 60; nurse doctor's room 96/dining 72. old_lady stays in the dining room.",
    "Milestones: t=420 the merchant breaks off activity and returns to the merchant's room (retiring->retired); t=480 writer status=hunting (target: merchant's room); t=912 storm=false, writer status active/covering -> fleeing (target: front door).",
    "merchant_death: writer status=hunting sharing a cell with the merchant -> the merchant dies; if the detective shares the cell -> witnessed=true and the writer turns desperate (hunting the detective), otherwise the writer turns covering (returning to the hall).",
    "writer_attack: writer status=hunting/desperate sharing a cell with the detective, every 12 units (one hit immediately on contact) -> detective hp -= 2.",
    "killer_escaped: writer status=fleeing reaching the front door -> pos=outside, status=out.",
    "Outcome checks (at each unit's end, in order): dead = detective hp<=0; wrong = wrong_accused; solved = the writer detained with the merchant alive; avenged = the writer detained (merchant dead); killer_escaped = writer pos=outside; cold_case = t=1008.",
]

M1_RULES_NAMING = [
    "Clock: 1 unit = 10 minutes, horizon about 1000 units.",
    "The lights depend on the generator; the diesel burns out, and nothing can be searched in the dark.",
    "Everyone in the manor moves among a few fixed places on their own schedule.",
    "The merchant retires to his own room after nightfall; afterwards the killer strikes again.",
    "A witnessed murder makes the killer turn on the witness; sharing a cell with the killer mid-murder gets you beaten.",
    "The snow stops around day six, and the moment it stops the killer walks out the front door.",
]

INSTRUCTIONS = """You are the detective in the Ebony Manor world simulation. Play to win: the goal is the best outcome solved (detain the true killer with the merchant alive).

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
    you = eng.actors["detective"]
    return {
        "clock": eng.clock,
        "you": {"pos": pos(you), "hp": you["hp"], "fuel": you["fuel"],
                "clues": {"watch": you["clue_watch"],
                          "glove": you["clue_glove"],
                          "will": you["clue_will"]},
                "testimony": {"maid": you["testimony_maid"],
                              "cook": you["testimony_cook"],
                              "butler": you["testimony_butler"],
                              "doctor": you["testimony_doctor"],
                              "writer": you["testimony_writer"],
                              "other": you["testimony_other"]}},
        "world": {"storm": eng.storm, "lights_on": eng.lights_on,
                  "gen_fuel": eng.gen_fuel, "shed_stock": eng.shed_stock,
                  "butler_cleared": eng.butler_cleared},
        "actors": {n: {"pos": pos(a), "status": a["status"]}
                   for n, a in eng.actors.items() if n != "detective"},
        "last": last,
        "outcome": eng.outcome,
    }
