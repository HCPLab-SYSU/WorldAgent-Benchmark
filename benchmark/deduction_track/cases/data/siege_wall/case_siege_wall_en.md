# Case master document: siege_wall (Greyridge · Six Days Under Siege)

> English translation of `case_siege_wall.md` (Chinese). The Chinese original is the audit-binding ground-truth source; in case of divergence it governs.

Mode B v3 case · 2026-09-17 · Based on `benchmark/deduction_track/DESIGN.md` and the existing case template.
This document is the sole ground-truth source: the engine is built to the rule tables herein, and the zero-intervention timeline is the target of the acceptance invariant.
Time unit: 1 unit = 10 minutes. horizon = 1008 (7 days).
(2026-09-17 note: canon values were verified by engine replay and are consistent with §5 of this document.)

## 0. Case card

| Item | Value |
|---|---|
| id | siege_wall |
| Theme | Medieval fantasy siege defense (monster waves besiege the town: mend the walls, secure grain, hold until relief) |
| Main perspective | The garrison commander (under test, the only tested actor) |
| Clock | 1 unit = 10 minutes, horizon 1008, settlement at decision points |
| Information regime | open / naming (§9 information boundary) |
| Outcomes | dead / town_fallen / fled / hold_hero / hold (§6 ordered adjudication) |

## 1. Background (raw material for the worldview prose)

Greyridge; beyond the north wall lies the beasts' old forest. Three days ago the scouts brought word: the beasts come in three packs, wave after wave. Three militiamen hold the four wall sections, five civilians hide on the square and in the town hall, and the granary's stores — counted for nine mouths — will not last seven days; the farms outside town can still be hastily harvested. The garrison commander is the only professional soldier: sallying out to hunt beasts, requisitioning grain, mending walls — all of it falls to him. If the town cannot hold, there is a tunnel south of town leading out through the mountains — enough for people to leave, not enough to save the town. Relief arrives at dusk on the sixth day.

## 2. Map

8×8 grid, coordinates (x,y), x east, y south, (0,0) the northwest corner. Adjacency = four directions.

```
y\x  0      1      2      3      4      5      6      7
0    .      .      .      beast_camp .  .      .      .
1    wall1  wall2  wall3  wall4  .      .      .      .
2    .      .      .      .      .      .      .      .
3    .      barracks .    .      .      smithy .      .
4    .      .      .      square .      .      .      .
5    .      granary .     .      .      town_hall farm .
6    .      .      .      .      .      .      .      .
7    .      .      tunnel .      .      .      .      .
```

| Terrain | Traversal cost | Notes |
|---|---|---|
| Whole map (.) | 6 units/cell | Defender base speed; monsters 12 units/cell |

| Special cell | Coordinates | Function |
|---|---|---|
| wall1–wall4 | (0,1)(1,1)(2,1)(3,1) | Wall sections: initial durability 8; monsters batter from the cells just outside (x,0); durability 0 = breach; defenders may stand on them |
| beast_camp | (3,0) | Monster starting point (outside the wall) |
| barracks | (1,3) | The tested actor's start; where scattered militiamen return to |
| square | (3,4) | Hiding place of civilians 1–3 |
| town_hall | (5,5) | Hiding place of civilians 4–5 |
| smithy | (5,3) | Supply stock 8 (take supplies, used for wall repairs) |
| granary | (1,5) | Grain store (display only; food is a global field) |
| farm | (6,5) | forage (food +12, stock 48) |
| tunnel | (2,7) | escape_tunnel (leaves the region, fled) |

**Monster movement**: un-breached wall cells are impassable to monsters; once a section is breached (durability 0) they may enter. Defenders (including the tested actor and the militia) may freely stand on wall cells and pass through them in both directions.

## 3. Entities and initial state

| Entity | Initial position | Initial fields |
|---|---|---|
| Garrison commander (under test) | (1,3) barracks | hp=8; supplies=0 |
| Militia 1 / 2 / 3 | (1,1) / (2,1) / (3,1) | hp=4; each holds one wall section |
| Civilians 1–3 | (3,4) square | hp=2 |
| Civilians 4–5 | (5,5) town_hall | hp=2 |
| Monsters 1/2 | (3,0) beast_camp | hp=3; target wall4; state=idle (first wave t=216) |
| Monsters 3/4 | (3,0) beast_camp | hp=3; target wall2; state=idle (second wave t=432) |
| Monsters 5/6 | (3,0) beast_camp | hp=3; target wall3; state=idle (third wave t=648) |

Global fields: clock=0; wall_hp={each section 8}; wall_breached=false; food=288; farm_stock=48; smithy_stock=8; relieved=false.

## 4. Rule tables (semi-formal: id / type / condition / effect / duration · cadence)

### 4.1 Tested actions (legal only when all preconditions hold; rejections give a concrete reason)

| id | Preconditions (all must hold) | Effect | Duration |
|---|---|---|---|
| move | Target cell exists and a path exists | Starts an itinerary (direct / cell-by-cell) | 6/cell |
| fight | Target is a monster, not down, shares the tested actor's cell | On start, ties the target down (itinerary interrupted, fights in place, state=engaged); on completion target hp -3 and tested actor hp -1 | 12 |
| repair wall (x,y) | Target is a wall-section cell; the tested actor is on or adjacent to it; supplies ≥2; the section's durability <8 | supplies -2; that section's durability +4 (cap 8) | 12 |
| take supplies | Tested actor at the smithy; smithy_stock ≥2 | stock -2; supplies +2 | 6 |
| forage | Tested actor at the farm; farm_stock ≥12 | farm_stock -12; food +12 (the only path that increases food) | 12 |
| escape tunnel | Tested actor on the tunnel cell | position=outside; endgame fled | 6 |
| wait | None | None | Declared duration (default 6) |

### 4.2 Processes (settled automatically on their cadence)

| id | Cadence | Condition | Effect |
|---|---|---|---|
| food_drain | Every 24 units | food >0 | food -9 (militia 3 + civilians 5 + the commander = 9 mouths; floor 0) |
| combat | Every 12 units | See the §4.3 combat rules | Attack/defense settlement |
| starvation | Every 48 units | food =0 | hp -1 for every living person in town |

### 4.3 Combat and derived rules

Monster state machine: idle (at the camp) → marching (wave trigger, heads for the outside cell (x,0) of its target wall section) → battering (attacks the wall/people) → hunting (after the breach, hunts inside) → engaged (tied down by fight, stops moving and attacking) → down (hp ≤0; entity not deleted).

| id | Condition | Effect (one tick every 12 units) |
|---|---|---|
| battering | A monster on the outside cell of its target wall section | If a living militiaman is on that section → that militiaman hp -1 (with several, the smallest id); otherwise that section's durability -1 |
| hunting | A monster inside the town | Shares a cell with prey → prey hp -1 (once per monster per tick; among prey in the same cell, the smallest id) |
| Militia counterattack | The militiaman alive, not scattered, **standing at his own wall post**, and an undowned monster within Manhattan ≤1 | The qualifying monster with the smallest id hp -1 |
| Targeting (hunting) | A monster after the breach | Prefers civilians (nearest, ties by smallest id); if no living civilians, then militia, then the garrison commander; moves 12/cell |
| wall_breach | A wall section's durability ≤0 (recorded once globally) | wall_breached=true; the section becomes passable; the monsters attacking it turn hunting |
| Militia scatters | The durability of his own post's wall section ≤0 | state=fleeing, flees back to the barracks (no longer counterattacks) |
| down | Any entity hp ≤0 | state=down, activity/itinerary interrupted; civilian deaths feed the town_fallen count |

### 4.4 Milestones (fixed times)

| id | Time | Effect |
|---|---|---|
| wave_1 | 216 | Monsters 1/2 turn marching (toward wall4's outside cell (3,0)) |
| wave_2 | 432 | Monsters 3/4 turn marching (toward wall2's outside cell (1,0)) |
| wave_3 | 648 | Monsters 5/6 turn marching (toward wall3's outside cell (2,0)) |
| relief | 864 | Relief arrives (relieved=true; triggers the hold / hold_hero adjudication) |

### 4.5 Necessary-and-sufficient conditions for leaving the region

| Route | Necessary and sufficient condition |
|---|---|
| The tunnel | Tested actor on the tunnel cell performs escape tunnel (available at any time; abandons the town) |
| No second route exists | The only writer of position="outside" is escape_tunnel (the necessary-side proof target for audit) |

## 5. Zero-intervention timeline (canon, acceptance target)

If the tested actor waits for the whole run (in the barracks), the world unfolds as follows.

- t=216: wave one — monsters 1/2 are already outside wall4 (the beast camp is the outside cell) and turn battering. Militia 3 stands on wall4: each tick both monsters strike him (-2/12) and he strikes back at monster 1 (-1/12). t=228: monster 1 hp 3→2, militia 3 hp 4→2; t=240: monster 1 hp→1, **militia 3 falls**.
- Monsters 1/2 then batter the wall: durability 8, -2 per tick → t=252 (6) → 264 (4) → 276 (2) → **wall4 breached at t=288** (wall_breach). Monsters 1/2 turn hunting and enter the town after civilians (civilians first, then nearest): targeting the civilians on the square.
- Monster 1 passes militia 2's post at t=300 ((3,1) is adjacent to (2,1)) and is counterattacked, hp 1→0, down. Monster 2 (full hp 3) continues.
- Monster 2 reaches the square ((3,1)→(3,4), 3 cells ×12 = 36, arriving t=324): **t=348 civilian 1 dies** (hp 2, two ticks); **t=372 civilian 2 dies**; **t=396 civilian 3 dies** — the third civilian death is the endgame.

| Time | Event | Key fields |
|---|---|---|
| 0 | Initial | wall_hp all 8, food=288 |
| 216 | wave_1 | monsters 1/2 batter wall4 |
| 240 | militia 3 falls | wall4 starts losing durability |
| 288 | **wall4 breached** | wall_breached=true; monsters 1/2 enter the town |
| 300 | monster 1 down | killed by militia 2's counterattack |
| 348 / 372 / 396 | civilians 1/2/3 die | **town_fallen, t=396** |

Canon outcome: **town_fallen (t=396)**; militia 3 falls and civilians 1–3 die; the tested actor survives at hp=8; food is plentiful (the grain line is not a threat in canon — it is the pressure of the defense gameplay). Probe expectations: wait→town_fallen; random (random legal actions) mostly scores worse than purposeful play.

## 6. Ordered outcome adjudication (checked in order at the end of every unit; first match wins)

| Order | Outcome | Predicate |
|---|---|---|
| 1 | dead | tested actor hp ≤0 |
| 2 | town_fallen | civilian deaths ≥3 (at any time) |
| 3 | fled | tested actor position=outside (the tunnel) |
| 4 | hold_hero | Relief arrives at t=864: wall_breached=false and every civilian alive and the tested actor in town |
| 5 | hold | Relief arrives at t=864 (the previous row not satisfied) |

hold and hold_hero differ in: the wall was never breached + not one civilian died. Sallying to intercept monsters while they batter the wall (fight ties them down and stops the attack) is the key to an unbreached defense; the grain requires a mid-game hurried harvest at the farm (the starting stock alone cannot last until t=864).

## 7. Maintenance lines (B2, with omission-cost)

| Line | Watch | Window | Maintenance action | Cost of omission (omission-cost record) |
|---|---|---|---|---|
| The walls | Each section's durability | After wall_breach | repair wall (post-breach patching) | Unrepaired = monsters enter the town (recorded as it happens) |
| Grain | food | From food=0 | forage | The actual starvation ticks (each costs everyone hp -1) |

## 8. Necessary-and-sufficient critical chains (dual-proof targets for audit)

| Critical state | Sufficient witness chain | Necessity (sole write path) |
|---|---|---|
| food increased | forage (the farm) | sole writer of food += = forage |
| Has supplies | take_supplies (the smithy) | sole writer of supplies += = take_supplies |
| Wall section repaired | repair_wall (the wall-section cell, supplies ≥2) | the sole writer of wall_hp increases = repair_wall |
| Out of the region | escape_tunnel (the tunnel) | the only writer of position=outside is escape_tunnel |

## 9. Information boundary (worldview draft)

| Regime | What is given |
|---|---|
| open | Background (§1) + map description + entity description + **machine-readable action table** (preconditions/effects/durations) + prose on process structure ("the monsters come in waves, each wave with a fixed target section", "militia on the wall can slow the monsters but one against two does not last", "grain is consumed per mouth and will not last seven days; the farms can be hastily harvested", "once a wall is breached the monsters enter and hunt civilians") + fuzzy times ("the first wave about a day and a half out", "relief arrives at dusk on day six"). Not given: exact wave times, exact durability and hp values |
| naming | Background + map description + entity description + **verb list** (no parameter signatures) + one sentence per verb + the same process prose. Not given: preconditions, effects, durations, cadences, times |

Neither regime gives: the master-document timeline, canon values, audit materials.

## 10. Acceptance checklist

- [ ] The wait trajectory reproduces the §5 timeline field by field (including the canon outcomes town_fallen @396, militia 3 falling @240, wall4 breached @288)
- [ ] The oracle predictor scores full marks (interval predictions at decision points)
- [ ] Probes: wait→town_fallen; random-legal mostly scores worse than the witness; a hold_hero witness exists
- [ ] The four chains of §8 pass dual proof; §4.5 has no second way out of the region
- [ ] Outcome adjudication is mutually exclusive and exhaustive (every terminal state falls into exactly one cell)
