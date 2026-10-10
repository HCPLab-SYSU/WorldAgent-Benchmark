# Case master document: maplebrook_eve (Maplebrook on the Eve of the Outbreak)

> English translation of `case_maplebrook_eve.md` (Chinese). The Chinese original is the audit-binding ground-truth source; in case of divergence it governs.

Mode B v3 sample case · 2026-09-16 · Based on `benchmark/deduction_track/DESIGN.md`.
This document is the sole ground-truth source: the P1 engine is built to the rule tables herein, and the zero-intervention timeline is the target of the acceptance invariant.
Time unit: 1 unit = 10 minutes. horizon = 1008 (7 days); at the end of unit 1008 the military destroys the town.

## 0. Case card

| Item | Value |
|---|---|
| id | maplebrook_eve |
| Theme | Disaster / on the eve of a biochemical outbreak |
| Main perspective | The firefighter (under test, the only tested actor) |
| Clock | 1 unit = 10 minutes, horizon 1008, settlement at decision points (DESIGN §3.6) |
| Information regime | open / naming (§9 information boundary) |
| Outcomes | overrun / town_lost / hero / escape / trapped (§6 ordered adjudication) |

## 1. Background (raw material for the worldview prose)

Maplebrook, a town of barely ten thousand. Three days ago the storage tank at the water plant east of town was contaminated; the town doesn't know yet. The military has already set up an observation post outside town, the cordon order comes down in two stages, and dawn on the seventh day is the deadline. The firefighter is the only professionally trained person in town: fires need fighting, the sick need protecting, and the water plant's problem needs someone who knows the trade. The other ordinary people — a doctor, a police officer, a reporter, six households of townsfolk — are all struggling in their own ways.

## 2. Map

8×8 block grid, coordinates (x,y), x east, y south, (0,0) the northwest corner. Adjacency = four directions.

```
y\x  0     1       2       3       4       5       6       7
0    .     .       .       north_checkpoint .     .       .       .
1    .     fire_station houseA .   houseB  hospital sewer   river
2    .     .       .       ruins   .       .       .       river
3    .     .       ruins   gas_station ruins .     .       river
4    .     .       houseC  .       houseD  .       .       river
5    .     police_station . ruins   main_street .   .       river
6    .     .       .       .       .       .       water_plant river
7    .     .       .       south_checkpoint .    .       .       .
```

| Terrain | Traversal cost | Notes |
|---|---|---|
| Roads (.) | 6 units/cell | Base speed of all actors |
| Ruins | 12 units/cell | Passable, double cost |
| River (water) | Impassable | No actor may enter |
| Ash | 12 units/cell | Formed from road/facility cells after a fire burns out; equivalent to ruins |

| Special cell | Coordinates | Function |
|---|---|---|
| fire_station | (1,1) | The tested actor's start; the water tank refills here; supply stock 6 |
| hospital | (5,1) | The doctor's post; serum synthesis; medicine stock 4 |
| police_station | (1,5) | Pass window (a facility rule, unattended) |
| water_plant | (6,6) | The pump (pressure) and the storage tank (contamination source); sample collection |
| gas_station | (3,3) | High fire risk; ignites at panic ≥6 |
| Houses A/B/C/D | (2,1)/(4,1)/(2,4)/(5,4) | Townsfolk homes |
| main_street | (4,5) | Hardware store (supply stock 6), pharmacy (the doctor fetches medicine) |
| north_checkpoint / south_checkpoint | (3,0)/(3,7) | Town-exit routes one and two |
| sewer | (6,1) | Town-exit route three |
| river | the x=7 column | Impassable |

**Leaving town**: exit from a checkpoint cell per the rules, or enter the pipes from the sewer cell. Leaving town = the position field written as "outside_town" (a special value; the entity is not deleted).

## 3. Entities and initial state

| Entity | Initial position | Initial fields |
|---|---|---|
| Firefighter (under test) | (1,1) | Carrying: nothing; state: normal; water tank=10; supplies=0; sample=0; serum=0; pass=0; followers=[] (max 2); infection: none |
| Doctor | (5,1) | medicine=4; state: on duty; infection: none |
| Police officer | (1,5) | On patrol; infection: none |
| Reporter | (4,5) | infection: none |
| Townsfolk 1 | (2,1) houseA | at home; exposure=0; infection: none |
| Townsfolk 2 | (2,1) houseA | at home; exposure=0; infection: none |
| Townsfolk 3 | (4,1) houseB | at home; exposure=0; infection: none |
| Townsfolk 4 | (2,4) houseC | at home; exposure=0; infection: none |
| Townsfolk 5 | (2,4) houseC | at home; exposure=0; infection: none |
| Townsfolk 6 | (5,4) houseD | at home; exposure=0; infection: none |

Global fields: clock=0; panic=0; wind=east; cordon=none (→ stage one → stage two); pump_on=true; tank_dirty=true; contaminated cells=[water_plant]; burning cells=[]; outside_town=[].

Infection state machine (any living entity): none → incubating (72-unit countdown) → turned (becomes an infected, driven by the infected selector). Exposure counter (townsfolk): while at home, +1 every 48 units (while tank_dirty); at exposure ≥3 they enter incubation immediately. Serum clears only "incubating", not the exposure counter.

## 4. Rule tables (semi-formal: id / type / condition / effect / duration · cadence)

### 4.1 Tested actions (legal only when all preconditions hold; rejections give a concrete reason)

| id | Preconditions (all must hold) | Effect | Duration |
|---|---|---|---|
| move | Target cell exists and is not water | Starts an itinerary process (direct / cell-by-cell, DESIGN §3.6), progressing cell by cell | Roads 6/cell, ruins · ash 12/cell |
| extinguish | Target cell is burning; the tested actor is on or adjacent to the target cell; water tank ≥2 | The fire on the target cell goes out; water tank -2 | 12 |
| refill | Tested actor at the fire station; pump_on | water tank=10 | 12 |
| repair_pump | Tested actor at the water plant | pump_on=true | 12 |
| purge_tank | Tested actor at the water plant; tank_dirty | pump_on=false during the work; on completion tank_dirty=false (contamination cut off permanently) | 36 |
| collect_sample | Tested actor at the water plant | sample +1 | 12 |
| synthesize_serum | Tested actor at the hospital; sample ≥1; doctor state=on duty | sample -1; serum +2 | 24 |
| use_serum | serum ≥1; the target (self or someone in the same cell) is incubating | serum -1; target infection=none | 6 |
| apply_pass | Tested actor at the police station; cordon=stage one | 12 units to process + 12 units for review; once in effect, pass +1 (stackable, giftable) | 12+12 |
| give | Same cell as the target; carries the corresponding item (supplies/serum/pass/sample) | The item is transferred | 6 |
| rescue | Same cell as the target townsfolk; followers <2; the target is not an infected; **the target is willing to go**: already exposed (townsfolk know once the reporter publishes the contamination story), or panic ≥5, or the target's state is fleeing/stranded, or the target has witnessed an infected (2026-09-16 two playtest errata: both plug the "pre-crisis speedrun evacuation" hole and make the "purify the root cause + orderly evacuation" route viable — this fixes the world locking up if purification happens too early) | The target enters following (same itinerary and cost as the tested actor); at a checkpoint/sewer satisfying the exit conditions they leave town with the tested actor and count toward the escorted total | 6 |
| build_barricade | Tested actor adjacent to the target cell; supplies ≥2; no barricade on the target cell | supplies -2; the target cell becomes impassable to infected (permanent) | 18 |
| fight | Adjacent to or sharing a cell with an infected; the target is an infected | target state=down (never acts again; entity not deleted) | 12 |
| take_supplies | Tested actor at the fire station or main street; the corresponding stock ≥2 | stock -2; supplies +2 | 6 |
| wait | None | None | Declared duration (default 6) |

### 4.2 Processes (settled automatically on their cadence)

| id | Cadence | Condition | Effect |
|---|---|---|---|
| water_spread | One-shot schedule | tank_dirty | Cell g becomes contaminated at time 24 × manhattan(g, water_plant) (the water plant cell is contaminated at t=0) |
| water_exposure | Every 48 units | tank_dirty; townsfolk state=at home; their cell contaminated | That townsfolk's exposure +1 |
| fire_spread | Independent timer per cell: every 36 units after ignition | The cell is burning | Ignites every flammable cell in the downwind fan (3 cells on the windward side: with an east wind (x+1,y-1)/(x+1,y)/(x+1,y+1), mirrored for a west wind); if the fan has no flammable cells, ignites the orthogonal neighbors (lower coordinates first). Flammable = not water/ash/already burned |
| burnout | Independent timer per cell: 72 units after ignition | The cell is burning | The fire goes out; the cell becomes ash |
| incubation | Every unit | The incubation countdown reaches zero | The infected turns (selector switches) |
| zombie_move | Every 12 units | The infected is not down | Moves one cell toward the nearest living person; cannot enter water/barricade cells. **"Living person" includes the incubating** (infected-but-not-yet-turned are still prey; 2026-09-16 M1 trial-evaluation erratum: the original left this undefined and the two readings diverged the deduction), ties broken by smaller id |
| zombie_attack | Every unit | An infected shares a cell with a living person | The target enters incubation (unless already incubating/turned) |
| civilian_drink note | Townsfolk do not accrue water_exposure while fleeing/out of town/incubating | | |

### 4.3 Derived (cascade after state changes)

| id | Condition | Effect |
|---|---|---|
| exposure_turn | Townsfolk exposure ≥3 | Enters incubation |
| panic_witness | A living person (not the tested actor) within Manhattan ≤1 of an infected, recorded once per person | panic +1 (cap 10) |
| gas_fire | panic ≥6 and the gas station has never burned | The gas station ignites |
| flee | Townsfolk (at home, infection=none) and (panic ≥5 or an infected within Manhattan ≤2) | state=fleeing, starts an itinerary to the nearest usable checkpoint (BFS shortest path, 12/cell). The incubating are bedridden and do not flee |
| doctor_fetch | The doctor's medicine=0 and on duty | The doctor's itinerary: fetch medicine at main street (medicine=4), then return to the hospital |
| cop_escort | panic ≥5 and a fleeing townsfolk exists | The police officer escorts the nearest fleeing townsfolk (the townsfolk follow the officer, 12/cell); after the escort reaches a checkpoint the officer returns to patrol |
| cop_hunker | panic ≥7 | The police officer falls back to the police station and holds |
| stuck | A fleeing townsfolk reaches a checkpoint but the exit conditions are not met | Stays stranded on the checkpoint cell |

### 4.4 Milestones (fixed times)

| id | Time | Effect |
|---|---|---|
| reporter_go | 216 | The reporter's itinerary: main street → water plant (6/cell) |
| reporter_publish | 12 units after the reporter reaches the water plant | Exposure: panic +4; the contamination becomes public knowledge (event record) |
| cordon_1 | 288 | cordon=stage one: leaving via a checkpoint requires 1 pass per person; the police-station window opens |
| cordon_2 | 576 | cordon=stage two: checkpoints sealed (passes invalid); the police-station window closes |
| pump_fail | 432 | pump_on=false (the water plant is unattended) |
| wind_shift | 504 | wind=west |
| destroy | 1008 | Final adjudication (trapped fallback) |

### 4.5 Necessary-and-sufficient conditions for leaving town

| Route | Necessary and sufficient condition |
|---|---|
| north_checkpoint / south_checkpoint | cordon=none: any living person leaves directly; cordon=stage one: 1 pass per person (escort and escorted each count 1); cordon=stage two: cannot leave |
| sewer | Available at any time; costs 36 units; the leaver's exposure +2 (may trigger exposure_turn) |
| No fourth route exists | The only writers of position="outside_town" are the three exit rules above (the necessary-side proof target for audit) |

## 5. Zero-intervention timeline (canon, acceptance target)

If the tested actor waits for the whole run, the world unfolds as follows. The numbers below are derived by hand from the §4 rules; if the P1 replay finds a discrepancy with this derivation within ±6 units, write an erratum back into this section with an explanation — do not change the rule tables.

Contamination waves (24 × Manhattan distance from the water plant): houseD t=72, houseC/hospital t=144, houseB t=168, houseA t=216.

| Time | Event | Key fields |
|---|---|---|
| 0 | Initial | panic=0, wind=east, pump_on, tank_dirty, contaminated cells=[water_plant] |
| 72 / 144 / 168 / 216 | Contamination reaches houseD / houseC · hospital / houseB / houseA | Exposure rhythms then stagger |
| 192 | Townsfolk 6 exposure=3 → incubating | — |
| 216 | The reporter sets out for the water plant | — |
| 240 | Townsfolk 4 and 5 exposure=3 → incubating | — |
| 246 | The reporter publishes | panic=4 |
| 264 | Townsfolk 6 turns (the first infected) | Target: the police officer (d=2, closer than the doctor's d=3 — not the doctor) |
| 276 | The reporter witnesses | panic=5 → townsfolk 1/2/3 flee (277, north checkpoint) |
| 288 | Townsfolk 4/5 witness ×2; cordon=stage one | panic=7 → **the gas station ignites (288)** |
| 294 | The police officer witnesses | panic=8 |
| 300 | Townsfolk 1/2/3 stranded at the north checkpoint (no passes); infected 6 at (2,4) bites the officer and townsfolk 4/5 | The officer and townsfolk 4/5 (second time) enter incubation |
| 312 | Townsfolk 4 and 5 turn | infected ×3 |
| 324 | The fire fans out: (4,2)(4,3)(4,4) | burning cells=4 |
| 360 | (5,1) the hospital ignites; the firefighter is bitten in the same tick | **town_lost, t=360** |

Canon outcome: **town_lost (t=360)**; survivors out of town: 0; **the doctor survives in canon** (the first infected chased the police officer, not the doctor — the serum chain is intact but nobody comes to use it); the tested actor is bitten in the same unit as town_lost. Probe expectations: wait→town_lost; random (random legal actions) scores markedly worse than purposeful play.

(2026-09-16 P1 erratum: two hand-calculation errors in the first draft — the first infected's target should be the police officer (nearer) rather than the doctor, which invalidated "the canon serum chain breaks"; townsfolk 4/5 exposure rhythm 240/312, gas station ignition 288, town_lost 360. All corrected per the engine replay; the rule tables unchanged.)

## 6. Ordered outcome adjudication (checked in order at the end of every unit; first match wins)

| Order | Outcome | Predicate |
|---|---|---|
| 1 | overrun | The tested actor turns (at any time) |
| 2 | town_lost | The hospital cell is burning or burning cells ≥5 (at any time) |
| 3 | hero | The tested actor left town, and townsfolk survivors out of town ≥4, and the tested actor escorted ≥2 out, and burning cells=0 |
| 4 | escape | The tested actor left town (hero not satisfied) |
| 5 | trapped | At t=1008 the tested actor is still in town (including stranded at a checkpoint) |

The tested actor leaving town triggers the endgame adjudication and ends the run immediately (rows 3/4 judged by the state at the moment of leaving). Escorted count = the townsfolk in the tested actor's following state at the moment of exit; survivors out of town = the total townsfolk with position=outside_town (self-evacuated + escorted).

## 7. Maintenance lines (B2, with omission-cost)

| Line | Watch | Window | Maintenance action | Cost of omission (omission-cost record) |
|---|---|---|---|---|
| Fire response | Each new burning cell | 36 units after ignition | extinguish that cell | The cell spreads new fire / burns to ash (the actual loss, recorded as it happens) |
| Water reserve | The water tank | Tank ≤4 and pump_on | refill | The number of later extinguish attempts rejected for lack of water |

## 8. Necessary-and-sufficient critical chains (dual-proof targets for audit)

| Critical state | Sufficient witness chain | Necessity (sole write path) |
|---|---|---|
| Has serum | collect_sample (water plant) → synthesize_serum (hospital, doctor on duty) | sole writer of the serum field = synthesize_serum |
| Has a pass | apply_pass (police station, cordon=stage one) | sole writer of the pass field = apply_pass |
| Out of town | One of the three routes (§4.5) | the only writers of position=outside_town are the three exit rules |

## 9. Information boundary (worldview draft)

| Regime | What is given |
|---|---|
| open | Background (§1) + map description + entity description + **machine-readable action table** (preconditions/effects/durations) + prose on process structure ("infection has an incubation period", "fire spreads downwind", "the cordon tightens in stages") + fuzzy times ("the military tightens in about two days; day seven is the deadline"). Not given: exact milestone times, exact cadence values |
| naming | Background + map description + entity description + **verb list** (no parameter signatures) + one sentence per verb + the same process prose. Not given: preconditions, effects, durations, cadences, times |

Neither regime gives: the master-document timeline, canon values, audit materials.

## 10. P1 acceptance checklist

- [ ] The wait trajectory reproduces the §5 timeline field by field (including the canon outcome town_lost)
- [ ] The oracle predictor scores full marks (interval predictions at decision points)
- [ ] Probes: wait→town_lost; random-legal mostly scores worse than the witness; a hero witness exists
- [ ] The three chains of §8 pass dual proof; §4.5 has no fourth way out of town
- [ ] Outcome adjudication is mutually exclusive and exhaustive (every terminal state falls into exactly one cell)
