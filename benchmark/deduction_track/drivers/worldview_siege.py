"""siege_wall worldview text and observation view for the drivers.
Information boundaries follow Cases/siege_wall/case_siege_wall.md §9.
"""
from cases.modules import siege_wall as C

CASE_MODULE = "siege_wall"

BACKGROUND = (
    "Greyridge town: the beasts' old forest lies just outside the north wall. "
    "The scouts bring word: the beasts come in three bands, wave after wave. "
    "Three militia guard the four wall sections while five civilians shelter "
    "in the square and the town hall. The granary's stores, at nine mouths, "
    "will not last seven days — though the farm inside the walls can still be "
    "harvested in a hurry. You are the garrison commander, the only "
    "professional soldier: hunting outside the walls, repairing the walls, "
    "gathering food — all of it falls to you. If the town cannot hold, a "
    "tunnel south of town leads out to the mountains — it fits people, not "
    "the town. Relief arrives at dusk on day six.")

MAP_DESC = {
    "grid": "8x8 grid, coordinates (x,y), x east, y south, (0,0) at the northwest corner. Four-direction adjacency.",
    "facilities": {"(0,1)": "Wall 1", "(1,1)": "Wall 2", "(2,1)": "Wall 3",
                   "(3,1)": "Wall 4", "(3,0)": "Beast camp (outside the walls)",
                   "(1,3)": "Barracks (your start)", "(3,4)": "Square",
                   "(5,3)": "Smithy (supplies)", "(1,5)": "Granary",
                   "(5,5)": "Town hall", "(6,5)": "Farm (harvest food in a hurry)",
                   "(2,7)": "Tunnel (evacuation)"},
    "terrain": "The whole map costs 6 units/cell (monsters 12). Unbroken wall "
               "cells are impassable to monsters; the defenders may stand on "
               "the wall sections and fight outside them.",
}

RULES_PROSE = [
    "Clock: 1 unit = 10 minutes. Every action has a duration; while you are busy the world runs at its own pace, and you decide again only when your action completes or is interrupted.",
    "Monsters: they come wave after wave, each wave with a fixed target wall section. They attack from outside: if someone stands on the wall they strike the person first, otherwise they batter the wall; once a section's durability is gone the town is breached, and the monsters come in to hunt the civilians (civilians first).",
    "Militia: each guards one section; on their post they can strike back and slow the monsters, but two-on-one they cannot hold long; once their own section breaks they flee back to the barracks.",
    "Food: consumed by head, and the stores will not last seven days; the farm can be harvested in a hurry (forage); after the food runs out the whole garrison loses hp periodically.",
    "Wall repair: repair (repair wall) on the wall cell or an adjacent one using supplies; supplies come from the smithy.",
    "Combat: fight a monster in the same cell to grapple it (it stops moving and attacking) and take it down after a few rounds; you will take hits too.",
    "Milestones: the first wave comes about a day and a half in; relief arrives at dusk on day six.",
    "Outcomes: your hp reaching zero = dead; three civilians dead = town_fallen; you take the tunnel = fled (abandoning the town); you hold until relief with the walls never breached and all civilians alive = hold_hero (best); you hold until relief = hold.",
]

GOALS = {"hold_hero": "Hold until relief + the walls never breached + all civilians alive (best outcome)",
         "hold": "Hold until relief (hold_hero not met)",
         "fled": "You evacuate via the tunnel (abandoning the town)",
         "town_fallen": "Three civilians dead (bad outcome)",
         "dead": "Your hp<=0 (bad outcome)"}

ACTION_TABLE = {
    "move to (x,y) [direct|step]": "Move. Direct mode cannot be rerouted; step mode returns control at each cell. 6/cell.",
    "fight <actor>": "Grapple a monster in the same cell: it is pinned (stops moving and attacking); on completion the target hp-3, you hp-1, takes 12.",
    "repair wall (x,y)": "Repair a wall section: on that cell or an adjacent one, supplies -2, durability +4 (cap 8), takes 12.",
    "take supplies": "Take supplies +2 at the smithy (stock 8), takes 6.",
    "forage": "Harvest in a hurry at the farm: food +12 (stock 48), takes 12.",
    "escape tunnel": "Evacuate via the tunnel (at any moment), takes 6, terminal outcome fled.",
    "wait [n]": "Wait n units (default 6).",
}

NAMING_NOTES = {
    "move": "go somewhere", "fight": "fight", "repair": "repair",
    "take": "take", "forage": "harvest", "escape": "evacuate", "wait": "wait",
}

YOU = "Garrison commander, start (1,3) Barracks, hp 8"
CLOCK_DESC = "1 unit = 10 minutes; relief arrives at dusk on day six (~860 units)"

M1_TASK = ("Deduce the zero-intervention worldline: Greyridge evolves on its "
           "own under the rules; you predict the world's changes segment by "
           "segment (48 units each), without seeing the true intermediate "
           "states.")

M1_MAP_DESC = (
    "8x8 grid, coordinates (x,y), x east, y south. Facilities: (0,1) Wall 1 "
    "(1,1) Wall 2 (2,1) Wall 3 (3,1) Wall 4 (3,0) Beast camp (1,3) Barracks "
    "(3,4) Square (5,3) Smithy (1,5) Granary (5,5) Town hall (6,5) Farm (2,7) "
    "Tunnel. The whole map 6/cell (monsters 12/cell). Unbroken wall cells are "
    "impassable to monsters; the defenders may stand on the wall sections.")

M1_ACTORS_DESC = (
    "captain(1,3) garrison commander (in this task you do not control him; he "
    "waits throughout), hp=8; militia_1(1,1)/militia_2(2,1)/militia_3(3,1) "
    "militia, hp=4, each guarding one wall section; civilian_1..3(3,4), "
    "civilian_4..5(5,5) civilians, hp=2; monster_1..6(3,0) monsters, hp=3, "
    "status=idle. Initial: wall_hp 8 per section, wall_breached=false, "
    "food=288, farm_stock=48, smithy_stock=8, relieved=false.")

M1_RULES_OPEN = [
    "Clock: 1 unit = 10 minutes, horizon=1008.",
    "Food: every 24 units (t%24==0), if food>0 then food -= 9 (militia 3 + civilians 5 + commander). When food=0, every 48 units (t%48==0) every living person in town gets hp -= 1.",
    "Waves: t=216 monster_1/2 set out (target wall 4 (3,1), staging cell (3,0)); t=432 monster_3/4 (target wall 2, staging (1,0)); t=648 monster_5/6 (target wall 3, staging (2,0)). Monsters move 12/cell; unbroken wall cells are impassable.",
    "Wall assault (one tick every 12 units): a battering monster on its target section with a living person there (militia or commander) -> that person hp -= 1; otherwise the section's durability -= 1.",
    "Militia counterstrike: a militia alive, not fled, standing on their own post section, with a standing monster within Manhattan <=1 -> the smallest-id monster hp -= 1. Once their section breaks, that militia flees (fleeing) back to the barracks.",
    "Breach: a section's durability <=0 -> wall_breached=true (recorded once), that wall cell becomes passable, and the monsters assaulting it turn hunting.",
    "The hunt: hunting monsters prefer civilians (nearest first, ties by smaller id), then militia if no civilians live, then the commander; each tick they share a cell with their prey -> prey hp -= 1.",
    "Relief: t=864 relieved=true.",
    "Outcome checks (at each unit's end, in order): dead = captain hp<=0; town_fallen = civilians dead >=3; hold_hero = relieved with wall_breached=false and all civilians alive; hold = relieved (otherwise).",
]

M1_RULES_NAMING = [
    "Clock: 1 unit = 10 minutes, horizon about 1000 units.",
    "The monsters come wave after wave, each wave with a fixed target wall section; if someone stands on the wall they strike the person first, otherwise they batter the wall.",
    "The militia on their posts can slow the monsters, but two-on-one they cannot hold long; once the wall breaks they flee back to the barracks.",
    "Food is consumed by head, the stores will not last seven days, and after the food runs out the whole garrison loses hp.",
    "Once the town is breached the monsters come in and go for the civilians first.",
    "Relief arrives at dusk on day six.",
]

INSTRUCTIONS = """You are the garrison commander in the Greyridge siege world simulation. Play to win: the goal is the best outcome hold_hero (hold until relief, the walls never breached, all civilians alive).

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
    you = eng.actors["captain"]
    return {
        "clock": eng.clock,
        "you": {"pos": pos(you), "hp": you["hp"],
                "supplies": you["supplies"]},
        "world": {"food": eng.food, "farm_stock": eng.farm_stock,
                  "smithy_stock": eng.smithy_stock,
                  "wall_hp": {"(%d,%d)" % w: h
                              for w, h in eng.wall_hp.items()},
                  "wall_breached": eng.wall_breached,
                  "relieved": eng.relieved},
        "actors": {n: {"pos": pos(a), "status": a["status"],
                       "hp": a.get("hp")}
                   for n, a in eng.actors.items() if n != "captain"},
        "last": last,
        "outcome": eng.outcome,
    }
