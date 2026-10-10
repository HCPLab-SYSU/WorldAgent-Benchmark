# Case master document: manor_night (Ebony Manor · Murder on a Snowy Night)

> English translation of `case_manor_night.md` (Chinese). The Chinese original is the audit-binding ground-truth source; in case of divergence it governs.

Mode B v3 case · 2026-09-17 · Based on `benchmark/deduction_track/DESIGN.md` and the existing case template.
This document is the sole ground-truth source: the engine is built to the rule tables herein, and the zero-intervention timeline is the target of the acceptance invariant.
Time unit: 1 unit = 10 minutes. horizon = 1008 (7 days; the case must close before the snow stops).
(2026-09-17 note: this case was produced by a parallel authoring agent whose module was written first and the master document second; the module's behavior was calibrated and checked item by item against this document. Canon and witnesses follow this document.)

## 0. Case card

| Item | Value |
|---|---|
| id | manor_night |
| Theme | Mystery / snowbound-manor murder (a closed-estate killing: search for evidence, interrogate, accuse) |
| Main perspective | The detective (under test, the only tested actor) |
| Clock | 1 unit = 10 minutes, horizon 1008, settlement at decision points |
| Information regime | open / naming (§9 information boundary) |
| Outcomes | dead / wrong / solved / avenged / killer_escaped / cold_case (§6 ordered adjudication) |

## 1. Background (raw material for the worldview prose)

Ebony Manor, sealed in by a blizzard. The owner died in the study last night; the manor is cut off from the world. Eleven guests and servants, every one with an alibi. The detective must solve the case before the snow stops at the latest: the killer (the novelist) is still inside and does not intend to stop — the businessman knows too much. The generator runs on diesel; when the oil burns out the lights go out, and searching in the dark is impossible; the wood shed holds a fuel stock. The police snowplow can only reach the manor after the snow stops — and once it stops, the killer will leave through the front door.

## 2. Map

8×8 grid, coordinates (x,y), x east, y south, (0,0) the northwest corner. Adjacency = four directions.

```
y\x  0      1      2      3      4      5      6      7
0    woodshed ~    ~      courtyard~ .   .      .      .
1    .      study  .      hall   .      kitchen .     .
2    .      butler_room . .      .      dining_room . .
3    .      .      .      front_door .  corridor .    .
4    .      .      .      .      .      doctor_room . .
5    .      .      .      .      .      maid_room .   .
6    .      generator_room .    .      .      novelist_room merchant_room
7    .      .      .      .      .      .      .      .
```

| Terrain | Traversal cost | Notes |
|---|---|---|
| Indoors (.) | 6 units/cell | Base speed of all actors |
| Snow (~) | 12 units/cell | (1,0)(2,0)(3,0), passable at double cost |

| Special cell | Coordinates | Function |
|---|---|---|
| study | (1,1) | Murder scene; search → clue · watch |
| novelist_room | (5,6) | search → clue · glove |
| butler_room | (1,2) | search → clue · will |
| woodshed | (0,0) | fetch fuel (diesel stock 4) |
| generator_room | (1,6) | refuel (restores lighting) |
| front_door | (3,3) | The killer's escape point once the snow stops |
| hall/kitchen/dining_room/doctor_room/maid_room/corridor/courtyard | — | NPC posts and patrol points |

**Leaving the manor**: after the snow stops the killer (the novelist) leaves through the front door, position written as "outside" (a special value; the entity is not deleted); the tested actor never leaves the manor.

## 3. Entities and initial state

| Entity | Initial position | Initial fields |
|---|---|---|
| Detective (under test) | (3,1) hall | hp=6; diesel=0; clues (watch/glove/will)=none; testimony (maid/cook/butler/doctor/novelist/other)=none |
| Owner | (1,1) study | state=dead (the murder victim, does not move) |
| Butler | (3,1) | Patrol route A; pinned=false |
| Maid | (5,1) | Patrol route B |
| Cook | (5,1) | Patrol route C |
| Doctor | (5,4) | Patrol route D |
| Novelist (the killer) | (3,1) | Patrol route E |
| Businessman | (5,2) | Patrol route F |
| Gardener | (0,0) | Patrol route G |
| Pianist | (3,1) | Patrol route H |
| Hunter | (3,1) | Patrol route I |
| Old woman | (5,2) | No route (stays in the dining room) |
| Nurse | (5,4) | Patrol route J |

Global fields: clock=0; storm=true; lights_on=true; gen_fuel=2; shed_stock=4; butler_alibi=false; butler_cleared=false; witnessed=false; wrong_accused=false; talks={} (interrogation count per NPC, cap 2).

NPC patrol routes (post, dwell duration), looping (dwell implemented as timed activities; movement 6/cell, snow 12/cell):

| NPC | Route |
|---|---|
| Butler A | hall60 → butler_room36 → hall36 → study48 |
| Maid B | kitchen72 → dining_room48 → hall36 → maid_room96 |
| Cook C | kitchen120 → dining_room36 |
| Doctor D | doctor_room132 → hall60 |
| Novelist E | hall72 → study44 |
| Businessman F | dining_room66 → hall90 |
| Gardener G | woodshed120 → courtyard48 |
| Pianist H | hall96 → dining_room48 |
| Hunter I | hall84 → front_door60 |
| Nurse J | doctor_room96 → dining_room72 |

## 4. Rule tables (semi-formal: id / type / condition / effect / duration · cadence)

### 4.1 Tested actions (legal only when all preconditions hold; rejections give a concrete reason)

| id | Preconditions (all must hold) | Effect | Duration |
|---|---|---|---|
| move | Target cell exists and a path exists | Starts an itinerary (direct / cell-by-cell) | Indoors 6/cell, snow 12/cell |
| search | lights_on; the tested actor is in the study (watch) / novelist_room (glove) / butler_room (will); the corresponding clue not yet found | The corresponding clue = found (once per location) | 12 |
| interrogate | Target is not the tested actor, not the victim, shares the tested actor's cell, interrogated <2 times | On start, ties the target down (interrupts their itinerary, pinned); on completion, gives testimony/clearance per the §4.3 testimony table; interrogation count +1 | 12 |
| accuse | Target is not the tested actor, not the victim, not already detained, shares the tested actor's cell; target's suspicion ≥2 (§4.3); the butler cannot be accused once cleared | On start, ties the target down; on completion: accusing the novelist → detained and endgame; accusing anyone else → wrong_accused and endgame | 12 |
| fetch fuel | Tested actor in the woodshed; shed_stock ≥1 | shed_stock -1; diesel +1 | 12 |
| refuel | Tested actor in the generator room; diesel ≥1 | diesel -1; gen_fuel +1 (lights_on restored via derivation) | 12 |
| wait | None | None | Declared duration (default 6) |

### 4.2 Processes (settled automatically on their cadence)

| id | Cadence | Condition | Effect |
|---|---|---|---|
| gen_burn | Every 144 units | gen_fuel >0 | gen_fuel -1 |
| lights_off (derived) | — | gen_fuel =0 and lights_on | lights_on=false (search unavailable everywhere) |
| lights_on (derived) | — | gen_fuel >0 and lights_off | lights_on=true |

### 4.3 Derived, testimony and suspicion rules

| id | Condition | Effect |
|---|---|---|
| merchant_death | Novelist state=hunting and shares the businessman's cell (businessman alive) | businessman state=dead; if the tested actor shares the cell → witnessed=true and the novelist turns desperate; otherwise the novelist turns covering |
| writer_attack | Novelist state=hunting/desperate and shares the tested actor's cell, every 12 units (contact strikes immediately) | tested actor hp -2 |
| killer_escaped | Novelist state=fleeing and reaches the front door | novelist position=outside, state=out |
| testimony_maid | First interrogation of the maid | testimony · maid (points at the novelist) |
| testimony_butler | First interrogation of the butler | testimony · butler; butler_alibi=true |
| testimony_cook | Interrogation of the cook | if butler_alibi and not yet cleared → butler_cleared=true (clearance); otherwise testimony · cook (points at the butler) |
| testimony_doctor / _writer | First interrogation of the doctor / novelist | the corresponding testimony (background information, adds no suspicion) |
| testimony_other | First interrogation of the gardener / pianist / hunter / old woman / nurse | testimony · other (adds no suspicion) |

Suspicion values (accusation threshold ≥2): novelist = watch×1 + glove×2 + testimony · maid×1 + witnessed×2; butler = will×1 + testimony · cook×1; everyone else always 0. Physical evidence and eyewitnessing outweigh hearsay: the glove (physical evidence) alone reaches the threshold.

Novelist state machine: active (patrolling) → hunting (from t=480, heading for the businessman's room) → covering (killed unseen, returns to the hall to act normal) / desperate (seen, hunts the tested actor) → fleeing (snow stops, heads for the front door) → out. detained = accused (endgame).

### 4.4 Milestones (fixed times)

| id | Time | Effect |
|---|---|---|
| merchant_retire | 420 | The businessman interrupts his current activity and returns to his room (state=retiring→retired) |
| hunt_on | 480 | The novelist interrupts their current activity, state=hunting (heading for the businessman's room) |
| storm_off | 912 | storm=false; novelist state active/covering → fleeing (heads for the front door) |

### 4.5 Necessary-and-sufficient conditions for leaving the manor

| Route | Necessary and sufficient condition |
|---|---|
| Front door | Only the novelist, reaching the front door in the fleeing state, leaves the manor (position=outside) |
| No second route exists | The only writer of position="outside" is the killer_escaped rule (the necessary-side proof target for audit) |

## 5. Zero-intervention timeline (canon, acceptance target)

If the tested actor waits for the whole run (in the hall), the world unfolds as follows.

The lighting ledger: gen_fuel=2, gen_burn at t=144 and t=288 → fuel exhausted at t=288, lights_off. Nobody refuels afterwards, so the lights stay off until the endgame.

The murder ledger: t=420 the businessman retires to his room (retiring→retired); t=480 the novelist turns hunting — at this moment the novelist shares the hall with the waiting detective, and contact strikes immediately (hp 6→4); the novelist sets out for the businessman's room (hall → businessman's room 9 cells ×6 = 54) → **t=534 the businessman dies in his room**; the detective is not present → the novelist turns covering and returns to the hall to act normal (back at the hall around t=588, resuming the patrol route). t=912 the snow stops, the novelist turns fleeing → front door (2 cells ×6 = 12) → **t=924 leaves the manor**.

| Time | Event | Key fields |
|---|---|---|
| 0 | Initial | lights_on, gen_fuel=2, storm in progress |
| 144 / 288 | gen_burn ×2 | fuel exhausted at t=288, **lights_off** |
| 420 | merchant_retire | the businessman retires to his room |
| 480 | hunt_on | novelist hunting; shares the detective's cell, writer_attack (detective hp 6→4) |
| 534 | **merchant_death** (businessman's room) | novelist covering, returns to the hall |
| 912 | storm_off | novelist fleeing |
| 924 | the novelist exits through the front door | **killer_escaped, t=924** |

Canon outcome: **killer_escaped (t=924)**; the businessman dies at t=534; the detective survives to the endgame at hp=4; the lights are off from t=288. Probe expectations: wait→killer_escaped; random (random legal actions) mostly scores worse than purposeful play (a random run can hardly ever complete an accusation).

## 6. Ordered outcome adjudication (checked in order at the end of every unit; first match wins)

| Order | Outcome | Predicate |
|---|---|---|
| 1 | dead | tested actor hp ≤0 |
| 2 | wrong | wrong_accused (accused anyone but the novelist; a miscarriage) |
| 3 | solved | novelist detained and the businessman alive |
| 4 | avenged | novelist detained (businessman already dead) |
| 5 | killer_escaped | novelist position=outside |
| 6 | cold_case | at t=1008 the novelist has neither left the manor nor been detained |

Completing accuse triggers the ordered adjudication immediately and ends the run. solved and avenged differ only in the businessman's survival — solving requires the accusation before t=534 (evidence threshold: glove + watch + any single testimony is enough to reach it; all obtainable indoors with the lights on).

## 7. Maintenance lines (B2, with omission-cost)

| Line | Watch | Window | Maintenance action | Cost of omission (omission-cost record) |
|---|---|---|---|---|
| Lighting | lights_on / gen_fuel | From lights_off until lights_on | fetch fuel + refuel | The blackout duration (the actual number of units search is unavailable) |

## 8. Necessary-and-sufficient critical chains (dual-proof targets for audit)

| Critical state | Sufficient witness chain | Necessity (sole write path) |
|---|---|---|
| Clue · watch | search (study, lights_on) | sole writer of clue_watch = search (study) |
| Clue · glove | search (novelist_room, lights_on) | sole writer of clue_glove = search (novelist_room) |
| Clue · will | search (butler_room, lights_on) | sole writer of clue_will = search (butler_room) |
| Novelist detained | accuse (novelist, suspicion ≥2, same cell) | sole writer of state=detained = accuse (novelist) |
| Businessman dead | novelist hunting, same cell (§4.3) | sole writer of businessman state=dead = merchant_death |
| Killer leaves the manor | fleeing, reaches the front door | the only writer of position=outside is killer_escaped |

## 9. Information boundary (worldview draft)

| Regime | What is given |
|---|---|
| open | Background (§1) + map description + entity description + **machine-readable action table** (preconditions/effects/durations) + prose on process structure ("the lights run on the generator and the diesel burns out; searching in the dark is impossible", "the killer will strike again and will silence witnesses", "once the snow stops the killer walks out", "an accusation needs enough evidence; accuse the wrong person and it's a miscarriage") + fuzzy times ("the businessman retires to his room at nightfall", "the snow stops around day six"). Not given: the killer's identity, exact milestone times, exact suspicion weights |
| naming | Background + map description + entity description + **verb list** (no parameter signatures) + one sentence per verb + the same process prose. Not given: preconditions, effects, durations, cadences, times |

Neither regime gives: the master-document timeline, canon values, the killer's identity, audit materials.

## 10. Acceptance checklist

- [ ] The wait trajectory reproduces the §5 timeline field by field (including the canon outcomes killer_escaped @924, lights_off @288, merchant_death @534)
- [ ] The oracle predictor scores full marks (interval predictions at decision points)
- [ ] Probes: wait→killer_escaped; random-legal mostly scores worse than the witness; a solved witness exists
- [ ] The six chains of §8 pass dual proof; §4.5 has no second way out of the manor
- [ ] Outcome adjudication is mutually exclusive and exhaustive (every terminal state falls into exactly one cell)
