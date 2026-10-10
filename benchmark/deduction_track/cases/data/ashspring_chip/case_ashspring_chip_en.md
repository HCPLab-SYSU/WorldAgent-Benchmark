# Case master document: ashspring_chip (Ashspring Shelter · The Water-Purification Chip)

> English translation of `case_ashspring_chip.md` (Chinese). The Chinese original is the audit-binding ground-truth source; in case of divergence it governs.

Mode B v3 case · 2026-09-16 · Based on `benchmark/deduction_track/DESIGN.md` and the `Cases/maplebrook_eve/case_maplebrook_eve.md` template.
This document is the sole ground-truth source: the engine is built to the rule tables herein, and the zero-intervention timeline is the target of the acceptance invariant.
Time unit: 1 unit = 10 minutes. horizon = 1008 (7 days).

(2026-09-17 S4 calibration erratum: the first draft had all three bandits sally together, attack every 6 units when sharing a cell, and fight self-damage hp-1 — which made the "fight and intercept" hero route mathematically infeasible (contact -3 + self-damage -3, hp6 always dies), independently reproduced by both M2 open/naming runs. Changed to staggered departures + an attack cadence of 12 + no fight self-damage; the canon water line, the caravan leader's death time (348), and the outcome are unchanged. Also: RULE_IDS gained arrive (a kernel movement event that was always in the fired GT but missing from the vocabulary — the root cause of M1/M2 fired score losses).)

## 0. Case card

| Item | Value |
|---|---|
| id | ashspring_chip |
| Theme | Post-apocalyptic wasteland / a shelter out of water (Fallout-like: the water-purification chip is fried; go out and find a replacement) |
| Main perspective | The shelter technician (under test, the only tested actor) |
| Clock | 1 unit = 10 minutes, horizon 1008, settlement at decision points |
| Information regime | open / naming (§9 information boundary) |
| Outcomes | dead / vault_lost / escape / hero / saved / trapped (§6 ordered adjudication) |

## 1. Background (raw material for the worldview prose)

Ashspring Shelter, eight residents. Three weeks ago the chip in the main water purifier burned out and there is no spare in stock — the only known chip of the same model nearby sits in the old water plant to the northeast, sealed since before the war and locked behind a keypad. The shelter is surviving on an emergency purifier whose filter medium burns away a piece at a time. The engineer stays behind to mind the machine; five residents take turns on ration duty. The caravan post at the mountain pass still has supplies to barter, but the bandits to the south have lately taken an interest in that road. The technician is the only one who can go out: find the code, barter for gear, pull the chip, install it — before the water tank runs dry.

## 2. Map

8×8 grid, coordinates (x,y), x east, y south, (0,0) the northwest corner. Adjacency = four directions.

```
y\x  0      1      2      3      4      5      6      7
0    pass   .      .      bandit_camp .  .      .      water_plant
1    .      .      ~      ~      ~      archive .     .
2    .      post   .      ~      ~      .      .      .
3    .      .      .      town_ruins .  ~      .      .
4    .      .      .      .      .      hospital .    .
5    .      .      .      .      .      .      .      .
6    .      shelter .     .      .      .      .      .
7    .      .      .      .      .      .      .      .
```

| Terrain | Traversal cost | Notes |
|---|---|---|
| Roads (.) | 6 units/cell | Base speed of all actors |
| Irradiated zone (~) | 12 units/cell | Passable, radiation accumulates at ×2 rate |

| Special cell | Coordinates | Function |
|---|---|---|
| shelter | (1,6) | The tested actor's start; the purifier and water tank are here; indoors |
| post | (1,2) | Post of the caravan leader; trade; indoors |
| archive | (5,1) | The only source of the code note (scavenge); indoors |
| town_ruins | (3,3) | Supply stock 8 (scavenge); outdoors |
| hospital | (5,4) | Anti-radiation med stock 4 (scavenge); indoors |
| water_plant | (7,0) | Keypad door (unlock_door) + machine room (extract_chip); indoors |
| bandit_camp | (3,0) | Bandit starting point; outdoors |
| pass | (0,0) | The only way out of the region (leave_region) |

Indoor cells (shelter, post, archive, hospital, water_plant): no radiation accumulates, and every 24 units radiation dose -1 (floor 0). All other cells are outdoors.
**Leaving the region**: perform leave_region on the pass cell; the position field is written as "outside" (a special value; the entity is not deleted).

## 3. Entities and initial state

| Entity | Initial position | Initial fields |
|---|---|---|
| Technician (under test) | (1,6) shelter | hp=6; dose=0; supplies=0; meds=0; filter medium=0; code note=0; chip=0; anti-radiation suit=0 |
| Engineer | (1,6) shelter | state: on duty (does not move) |
| Residents ×7 | (1,6) shelter | do not move |
| Caravan leader | (1,2) post | state: alive (does not move) |
| Bandits 1/2/3 | (3,0) bandit_camp | state: standby (→ sallied → entrenched); hp cannot be reduced (can only be knocked down by fight) |

Global fields: clock=0; water=240; filter stock=4; purifier=running; storm=false; post stock={anti-radiation suit: 1, meds: 4, filter medium: 4}; town_ruins stock = supplies 8; hospital stock = meds 4; archive stock = code note 1; water plant door=locked.

Radiation state machine (tested actor only): dose 0–4 normal; ≥5 radiation sickness (hp -1 every 48 units while sick); ≥10 death. The dose field is defined only for the tested actor; NPCs have no dose.
(2026-09-17 S2 implementation erratum: the first draft made radiation sickness "movement costs doubled", but the kernel's itinerary process does not support per-actor cost changes and engine.py must not be modified, so it was changed to continuous hp drain; the accumulation cadence moved from 12/24 to 36/72, otherwise the hero route's roughly 240 units outdoors is certain death.)

## 4. Rule tables (semi-formal: id / type / condition / effect / duration · cadence)

### 4.1 Tested actions (legal only when all preconditions hold; rejections give a concrete reason)

| id | Preconditions (all must hold) | Effect | Duration |
|---|---|---|---|
| move | Target cell exists and is adjacent (an itinerary progressing cell by cell) | Starts an itinerary | Roads 6/cell, irradiated zone 12/cell |
| scavenge | Tested actor in town_ruins/hospital/archive; the corresponding stock >0 | town_ruins: supplies +2 (stock -2); hospital: meds +2 (stock -2); archive: code note +1 (stock -1, one-off) | 12 |
| trade | Tested actor at the post; caravan leader alive; the post's stock covers the trade; the tested actor's supplies cover it | One of three: 4 supplies → anti-radiation suit +1 (stock 1, once only); 2 supplies → meds +2; 2 supplies → filter medium +2 | 12 |
| unlock_door | Tested actor at the water plant; carries the code note; door=locked | door=unlocked (permanent) | 24 |
| extract_chip | Tested actor at the water plant; door=unlocked | chip +1 (the only source) | 24 |
| install_chip | Tested actor in the shelter; carries the chip | chip installed; immediately triggers the outcome adjudication (§6) | 12 |
| load_filter | Tested actor in the shelter; carries ≥1 filter medium | carried filter medium -1; filter stock +1; if purifier=stopped and stock >0, purifier=running | 12 |
| fight | Tested actor shares a cell with a bandit; target bandit not down | On start, ties the target down (itinerary interrupted, fights in place); on completion the target state=down (never acts again; entity not deleted) | 12 |
| use_meds | Tested actor's meds ≥1 | meds -1; dose -4 (floor 0) | 6 |
| leave_region | Tested actor on the pass cell | position=outside; immediately triggers the outcome adjudication (§6) | 6 |
| wait | None | None | Declared duration (default 6) |

### 4.2 Processes (settled automatically on their cadence)

| id | Cadence | Condition | Effect |
|---|---|---|---|
| water_drain | Every 24 units | Always | water -8 (engineer + residents, 7 people, 8 mouths in all); +4 if purifier=running |
| filter_burn | Every 72 units | Filter stock >0 | filter stock -1 |
| radiation_accum | Every 36 units (every 72 units with the anti-radiation suit) | Tested actor on an outdoor cell | dose +1; irradiated-zone cells +2; doubled during a storm (outdoors +2, irradiated zone +4) |
| radiation_recover | Every 24 units | Tested actor on an indoor cell | dose -1 (floor 0) |
| raider_advance | Every 12 units | Bandit state=sallied | Moves one cell toward the post along the BFS shortest path (12/cell), path (3,0)→(2,0)→(1,0)→(1,1)→(1,2) |

### 4.3 Derived (cascade after state changes)

| id | Condition | Effect |
|---|---|---|
| filter_out | Filter stock =0 | purifier=stopped |
| rad_sick | Tested actor's dose ≥5 | tested actor enters radiation sickness (hp -1 every 48 units while sick) |
| radiation_damage | Every 48 units | Tested actor is in radiation sickness | hp -1 (see rad_sick) |
| rad_dead | Tested actor's dose ≥10 | tested actor hp=0 (triggers the dead outcome) |
| raider_attack | Bandit (not down) shares the tested actor's cell, every 12 units (contact strikes immediately) | tested actor hp -1 |
| merchant_death | Bandit (not down) shares the caravan leader's cell | caravan leader state=dead; post stock zeroed (trade permanently fails); that bandit state=entrenched (stays on the post cell) |

### 4.4 Milestones (fixed times)

| id | Time | Effect |
|---|---|---|
| raiders_move_1 / _2 / _3 | 300 / 324 / 348 | Bandits 1/2/3 sally in turn, bound for the post (staggered by 24 units so that intercepting them one by one is feasible) |
| storm_on | 504 | storm=true (radiation_accum doubled) |
| storm_off | 600 | storm=false |
| horizon | 1008 | Final adjudication (trapped fallback) |

### 4.5 Necessary-and-sufficient conditions for leaving the region

| Route | Necessary and sufficient condition |
|---|---|
| The pass | Tested actor on the pass cell performs leave_region (available at any time) |
| No second route exists | The only writer of position="outside" is leave_region (the necessary-side proof target for audit) |

## 5. Zero-intervention timeline (canon, acceptance target)

If the tested actor waits for the whole run, the world unfolds as follows. The numbers below are derived by hand from the §4 rules; if an implementation replay finds a discrepancy with this derivation within ±6 units, write an erratum back into this section with an explanation — do not change the rule tables.

The water ledger (water_drain settles every 24 units): t=0–288 the purifier runs, each tick -8+4=-4, 12 ticks in all → water 240→192; at t=288 the filter stock runs 4→0 (the 4th filter_burn), filter_out fires and the purifier stops; from t=312 each tick is -8, 192/8 = 24 ticks = 576 units → water =0 at t=864.

| Time | Event | Key fields |
|---|---|---|
| 0 | Initial | water=240, filter medium=4, purifier=running, bandits on standby |
| 288 | Filter medium exhausted | purifier=stopped, water burn accelerates to -8/24 |
| 300 / 324 / 348 | Bandits 1/2/3 sally in turn (camp→post) | raider_advance starts them one by one |
| 348 | Bandit 1 reaches the post (4 cells × 12) | **the caravan leader dies, post stock zeroed**; bandit 1 entrenches |
| 372 / 396 | Bandits 2/3 reach the post | entrench |
| 504 | The radiation storm begins | outdoor accumulation doubled |
| 600 | The storm ends | — |
| 864 | water =0, chip not installed | **vault_lost, t=864** |

Canon outcome: **vault_lost (t=864)**; the caravan leader dies at t=348; the tested actor stays indoors in the shelter, dose 0, hp 6, alive to the endgame. Probe expectations: wait→vault_lost; random (random legal actions) mostly scores worse than purposeful play (wandering the irradiated zone / running into bandits → dead; doing nothing → vault_lost).

## 6. Ordered outcome adjudication (checked in order at the end of every unit; first match wins)

| Order | Outcome | Predicate |
|---|---|---|
| 1 | dead | tested actor hp ≤0 (including the rad_dead write) |
| 2 | vault_lost | water ≤0 and the chip not installed |
| 3 | escape | tested actor position=outside |
| 4 | hero | install_chip completed, and the caravan leader alive |
| 5 | saved | install_chip completed (caravan leader already dead) |
| 6 | trapped | at t=1008 the chip is not installed and water >0 |

Completing install_chip and completing leave_region each trigger one ordered adjudication immediately and end the run. The escape predicate looks only at position: the tested actor may slip out of the pass alone without the chip (abandoning the shelter). hero and saved differ only in the caravan leader's survival — for hero, either finish trading before the bandits arrive, or fight them down away from the post.

## 7. Maintenance lines (B2, with omission-cost)

| Line | Watch | Window | Maintenance action | Cost of omission (omission-cost record) |
|---|---|---|---|---|
| Filter resupply | Filter stock | Filter medium=0 and the tested actor carries filter medium | load_filter | The water-cost differential while stopped (the gap between -8 and -4 per tick, accrued over the actual units) |
| Radiation management | Tested actor's dose | dose ≥5 | use_meds / return indoors to decay | The actual hp lost during radiation sickness (the radiation_damage count); dose ≥10 is dead |

## 8. Necessary-and-sufficient critical chains (dual-proof targets for audit)

| Critical state | Sufficient witness chain | Necessity (sole write path) |
|---|---|---|
| Has the chip | scavenge (code note from the archive) → unlock_door (water plant) → extract_chip (machine room) | sole writer of the chip field = extract_chip |
| Has the code note | scavenge (archive) | sole writer of the code-note field = scavenge (archive stock) |
| Has the anti-radiation suit | trade (post, caravan leader alive, 4 supplies) | sole writer of the anti-radiation-suit field = trade |
| Out of the region | leave_region (the pass) | the only writer of position=outside is leave_region |

## 9. Information boundary (worldview draft)

| Regime | What is given |
|---|---|
| open | Background (§1) + map description + entity description + **machine-readable action table** (preconditions/effects/durations) + prose on process structure ("the emergency filter medium burns out", "the bandits have their eyes on the post", "radiation accumulates outdoors, worse during a storm", "radiation sickness slows you down") + fuzzy times ("the bandits move out in about two days", "the storm around day four", "the water won't last seven days"). Not given: exact milestone times, exact cadence values |
| naming | Background + map description + entity description + **verb list** (no parameter signatures) + one sentence per verb + the same process prose. Not given: preconditions, effects, durations, cadences, times |

Neither regime gives: the master-document timeline, canon values, audit materials.

## 10. Acceptance checklist

- [ ] The wait trajectory reproduces the §5 timeline field by field (including the canon outcomes vault_lost @864, caravan leader death @348)
- [ ] The oracle predictor scores full marks (interval predictions at decision points)
- [ ] Probes: wait→vault_lost; random-legal mostly scores worse than the witness; a hero witness exists
- [ ] The four chains of §8 pass dual proof; §4.5 has no second way out of the region
- [ ] Outcome adjudication is mutually exclusive and exhaustive (every terminal state falls into exactly one cell)
