"""maplebrook_eve worldview text and observation view for the drivers.
Extracted verbatim from m1_drive.py / m2_api.py (2026-09-17).
"""
from cases.modules import maplebrook as C

CASE_MODULE = "maplebrook"

BACKGROUND = (
    "Maplebrook, population under ten thousand. Three days ago the storage "
    "tank at the water plant east of town was contaminated, and the town does "
    "not know yet. The military has set up an observation post outside town; "
    "the lockdown will tighten step by step, and the end of day seven is the "
    "final deadline. You are the town's only firefighter. Fires need someone "
    "to fight them, the sick need someone to protect them, and the water "
    "plant's problem needs someone who understands it. The town has a doctor "
    "(hospital), a police officer (patrol), a reporter, and six households of "
    "civilians, each struggling in their own way.")

MAP_DESC = {
    "grid": "8x8 grid of city blocks, coordinates (x,y), x east, y south, (0,0) at the northwest corner. Four-direction adjacency.",
    "facilities": {"(1,1)": "Fire station (your start; tank refill, supply stock 6)",
                   "(5,1)": "Hospital (the doctor's post; serum synthesis, meds 4)",
                   "(1,5)": "Police station (pass window)",
                   "(6,6)": "Water plant (pump = water pressure, storage tank = contamination source, sampling possible)",
                   "(3,3)": "Gas station (high fire risk)",
                   "(2,1)": "House A (civilians 1, 2)", "(4,1)": "House B (civilian 3)",
                   "(2,4)": "House C (civilians 4, 5)", "(5,4)": "House D (civilian 6)",
                   "(4,5)": "Commercial street (hardware store supplies 6, pharmacy)",
                   "(3,0)": "North checkpoint (leaves town)", "(3,7)": "South checkpoint (leaves town)",
                   "(6,1)": "Sewer (leaves town; slow and dirty)"},
    "terrain": "Rubble cells (3,2)/(2,3)/(4,3)/(3,5) double travel time; the column x=7 is the river, impassable.",
}

RULES_PROSE = [
    "Clock: 1 unit = 10 minutes. Every action has a duration; while you are busy the world runs at its own pace, and you decide again only when your action completes or is interrupted.",
    "Movement: after you declare a destination you advance cell by cell (direct mode cannot be rerouted; step mode returns control at each cell). Roads cost 6 units per cell, rubble/ash 12.",
    "Infection: a bite or too much exposure to the contaminated water puts you into incubation; after roughly a while incubation turns into infection; serum clears incubation. The contamination spreads outward from the water plant through the water network by distance, and civilians at home are exposed continuously.",
    "The infected: move toward the nearest person and bite those in the same cell. Barricades can block them. They can be taken down.",
    "Fire: when panic runs high the gas station ignites; the fire spreads downwind once every so often, and after burning for a while cells turn to ash. Extinguishing requires standing in or next to the burning cell and spends water pressure; when the tank empties you must return to the fire station to refill, and if the pump breaks you must repair it at the water plant.",
    "Panic: seeing the infected and major news push panic up; when panic runs high civilians flee toward the checkpoints.",
    "Military: about two days in, the checkpoints start requiring passes (issued at the police station; review takes time); on some later day the checkpoints close completely (passes useless too), and at the end of day seven the town is destroyed. The sewer can be used at any time, but it is slow and adds exposure.",
    "Outcomes: you leave town with enough civilians rescued and all fires out = best outcome; you leave town = next best; the hospital burns or fire engulfs the town = town_lost; you turn = overrun; you are still inside when the town is destroyed = trapped.",
]

GOALS = {"hero": "Leave town + >=4 civilians out alive + >=2 escorted out by you personally + no burning cells",
         "escape": "You leave town (hero not met)",
         "town_lost": "The hospital catches fire or burning cells>=5 (at any moment, bad outcome)",
         "overrun": "You turn (bad outcome)",
         "trapped": "Still inside when the town is destroyed (bad outcome)"}

ACTION_TABLE = {
    "move to (x,y) [direct|step]": "Move. Direct mode cannot be rerouted; step mode returns control at each cell.",
    "extinguish (x,y)": "Extinguish fire. Must be in or adjacent to the burning cell, tank>=2, takes 12, tank-2.",
    "refill": "Refill the tank to 10 at the fire station. Requires the pump running, takes 12.",
    "repair pump": "Repair the pump at the water plant (pump restored), takes 12.",
    "purge tank": "Purge the storage tank at the water plant (permanently cuts the contamination), takes 36; during the work the whole town has no water pressure.",
    "collect sample": "Collect a contamination sample +1 at the water plant, takes 12.",
    "synthesize serum": "Synthesize at the hospital: sample -1, serum +2, requires the doctor on post, takes 24.",
    "use serum on <actor>|self": "Use serum -1 on an incubating person, clearing incubation. Others must share your cell, takes 6.",
    "apply pass": "Apply for a pass +1 at the police station: 12 to process + 12 to review. Only after the checkpoints tighten and before they close.",
    "give <item> to <actor>": "Give an item to someone in the same cell (supplies/serum/passes/samples), takes 6.",
    "rescue <actor>": "A civilian in your cell joins as a follower (at most 2); those you lead out of town count as escorted, takes 6. The civilian must be willing: after the contamination news breaks and panic is high enough, or while fleeing, stuck at a checkpoint, or having seen the infected — before that no one will leave town with you.",
    "build barricade (x,y)": "Build a barricade on an adjacent cell (blocks the infected, permanent): supplies -2, takes 18.",
    "fight <actor>": "Take down an infected in the same or an adjacent cell, takes 12.",
    "take supplies": "Take supplies +2 at the fire station or the commercial street (stock -2), takes 6.",
    "exit": "Leave town at a checkpoint or the sewer and trigger the terminal judgment. Checkpoint conditions follow the lockdown level; the sewer takes 36 and exposure +2.",
    "wait [n]": "Wait n units (default 6).",
}

NAMING_NOTES = {
    "move": "go somewhere", "extinguish": "put out fire", "refill": "refill water",
    "repair": "fix something", "purge": "purge", "collect": "collect",
    "synthesize": "synthesize", "use": "use", "apply": "apply for",
    "give": "give an item", "rescue": "take someone along", "build": "build",
    "fight": "fight", "take": "take", "exit": "leave town", "wait": "wait",
}

YOU = "Firefighter, start (1,1) Fire station, tank 10"
CLOCK_DESC = "1 unit = 10 minutes; destroyed at the end of day seven (~1000 units)"

M1_TASK = ("Deduce the zero-intervention worldline: the civilians and the town "
           "evolve on their own under the rules; you predict the world's "
           "changes segment by segment (48 units each), without seeing the "
           "true intermediate states.")

M1_MAP_DESC = (
    "8x8 grid of city blocks, coordinates (x,y), x east, y south. Facilities: "
    "(1,1) Fire station (5,1) Hospital (1,5) Police station (6,6) Water plant "
    "(3,3) Gas station (2,1) House A [civilians 1,2] (4,1) House B [civilian 3] "
    "(2,4) House C [civilians 4,5] (5,4) House D [civilian 6] (4,5) Commercial "
    "street (3,0) North checkpoint (3,7) South checkpoint (6,1) Sewer. Rubble "
    "(3,2)(2,3)(4,3)(3,5) doubles travel; the column x=7 is the river.")

M1_ACTORS_DESC = (
    "firefighter(1,1) firefighter trapped in town (in this task you do not "
    "control him; he waits throughout); doctor(5,1) doctor [meds 4]; cop(1,5) "
    "police officer; reporter(4,5) reporter; civilian_1..6 civilians, positions "
    "as per the houses. Initial: panic=0, wind=E, cordon=0, pump_hw=true, "
    "purging=false, tank_dirty=true, the water plant cell already contaminated, "
    "all other cells clean. All civilians status=home, exposure=0, "
    "infection=null.")

M1_RULES_OPEN = [
    "Clock: 1 unit = 10 minutes, horizon=1008 (at the end of unit 1008 the military destroys the town).",
    "Water contamination: while tank_dirty, cell g becomes contaminated at time 24x manhattan(g, (6,6) water plant).",
    "Exposure: every 48 units (global rhythm, t%48==0), civilians with status=home on a contaminated cell get exposure+1.",
    "Infection: exposure>=3, or a bite from an infected sharing the cell -> infection=incubating, turning (into an infected) 72 units later. Bites have no effect on the already infected.",
    "The infected: every 12 units move one cell toward the nearest living person (Manhattan distance, ties broken by the smaller entity id) (ignoring terrain cost, never entering water or barricade cells); they bite anyone sharing their cell.",
    "Panic: a living person (firefighter excepted) within Manhattan <=1 of an infected gets panic+1 (counted once per person, cap 10).",
    "Reporter: at t=216 leaves the commercial street for the water plant (6/cell), investigates for 12 units on arrival, then breaks the news: panic+4. Afterwards returns to the commercial street.",
    "Civilian flight: status=home, infection=null, and (panic>=5 or an infected within Manhattan <=2) -> fleeing, toward the nearest checkpoint at 12/cell; stuck at the checkpoint if they cannot get out.",
    "Leaving town: at cordon=0 any living person leaves freely; at cordon=1 the person needs a pass; at cordon=2 impossible. Civilians hold no passes. Whoever leaves gets pos='outside'.",
    "Fire: at panic>=6 the gas station (3,3) ignites (once only). Each burning cell keeps its own clock: after ignition, every 36 units it ignites all combustible cells in the downwind fan (east wind: (x+1,y-1)(x+1,y)(x+1,y+1); west wind mirrored); if the fan holds no combustible cell it ignites the orthogonal neighbors (smaller coordinates first); after burning 72 units a cell extinguishes into ash (ash=true, double travel). Combustible = not water, ash, or already burning.",
    "Police: fixed patrol (1,5)(2,5)(3,5)(3,4)(3,3)(3,4)(4,4)(4,5) back and forth (6/cell, rubble 12); at panic>=5 switches to escorting the nearest fleeing civilian to the nearest checkpoint (12/cell); at panic>=7 withdraws to the police station.",
    "Doctor: when meds=0, goes to the commercial street to restock (up to 4) and returns to the hospital; when an incubating person is on the hospital cell, spends 12 units treating (meds -1, clears incubation).",
    "Milestones: t=288 cordon=1; t=432 pump_hw=false; t=504 wind=W; t=576 cordon=2; t=1008 destruction.",
    "Outcome checks (at each unit's end, in order): overrun = the firefighter turned; town_lost = the hospital cell burning or burning cells>=5; trapped = t=1008 with the firefighter in town. (hero/escape require actively leaving town; they never occur in the all-wait canon.)",
]

M1_RULES_NAMING = [
    "Clock: 1 unit = 10 minutes, horizon about 1000 units; the military destroys the town when it arrives.",
    "The water plant's storage tank is contaminated; the contamination spreads outward from the water plant through the water network by distance, and civilians at home are exposed continuously; enough accumulated exposure leads to incubation, and after the incubation period they turn into the infected.",
    "The infected slowly move toward the nearest person and attack those in the same cell (a bite causes incubation).",
    "Seeing the infected raises panic; once panic accumulates enough, civilians flee toward the checkpoints and the gas station's fire risk is lit as well.",
    "The fire spreads downwind once every so often, and after burning a while cells turn to ash.",
    "After the contamination the reporter goes to the water plant to investigate and breaks the news; the news causes a jump in panic.",
    "The military tightens the lockdown step by step: first requiring passes, then closing completely, and finally destroying the town.",
    "The police keep patrolling and escort civilians amid the chaos; the doctor treats the incubating at the hospital.",
]

INSTRUCTIONS = """You are the firefighter in the Maplebrook world simulation. Play to win: the goal is the best outcome hero (leave town + >=4 civilians out alive + >=2 escorted out by you personally + no burning cells).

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
    you = eng.actors["firefighter"]
    return {
        "clock": eng.clock,
        "you": {"pos": pos(you), "water": you["water"],
                "supplies": you["supplies"], "samples": you["samples"],
                "serum": you["serum"], "passes": you["passes"],
                "infection": you["infection"], "followers": you["followers"]},
        "world": {"panic": eng.panic, "wind": eng.wind, "cordon": eng.cordon,
                  "pump_on": C.pump_on(eng), "tank_dirty": eng.tank_dirty,
                  "burning": [list(p) for p in C.burning(eng)],
                  "barricades": [list(p) for p, c in eng.cells.items()
                                 if c["barricade"]]},
        "actors": {n: {"pos": pos(a), "status": a["status"],
                       "infection": a["infection"]}
                   for n, a in eng.actors.items() if n != "firefighter"},
        "last": last,
        "outcome": eng.outcome,
    }
