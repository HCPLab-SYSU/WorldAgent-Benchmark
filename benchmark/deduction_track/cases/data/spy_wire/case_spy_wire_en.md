# Case master document: spy_wire (Harbor City · The Underground Wire)

> English translation of `case_spy_wire.md` (Chinese). The Chinese original is the audit-binding ground-truth source; in case of divergence it governs.

Mode B v3 case · 2026-09-17 · Based on `benchmark/deduction_track/DESIGN.md` and the existing case template.
This document is the sole ground-truth source: the engine is built to the rule tables herein, and the zero-intervention timeline is the target of the acceptance invariant.
Time unit: 1 unit = 10 minutes. horizon = 1008 (7 days).
(2026-09-17 note: canon values were verified by engine replay and are consistent with §5 of this document.)

## 0. Case card

| Item | Value |
|---|---|
| id | spy_wire |
| Theme | Espionage behind enemy lines (an intelligence line in occupied territory: unmask the mole, pass the intel, evacuate on time) |
| Main perspective | The courier (under test, the only tested actor) |
| Clock | 1 unit = 10 minutes, horizon 1008, settlement at decision points |
| Information regime | open / naming (§9 information boundary) |
| Outcomes | caught / network_burned / clean_exit / extracted / missed_boat (§6 ordered adjudication) |

## 1. Background (raw material for the worldview prose)

Harbor City, occupied territory. Only a handful of people are left on the underground wire: the handler Old Zhou keeps the dead drop in the city's east, the cook Old Wu handles the handoff of the second piece of intel, and the newsboy on the square and the kitchen hand are its ears. The bad news: there is a mole on the line, and the police are closing in — Old Zhou could be arrested at any time. The courier's job: first find out who the mole is, warn Old Zhou to move, get both pieces of intel to the radio (it is only switched on during fixed windows), and then catch the last boat. The police patrol fixed routes; being caught carrying intel next to a patrol costs a mark of exposure; too much exposure and the net closes.

## 2. Map

8×8 grid, coordinates (x,y), x east, y south, (0,0) the northwest corner. Adjacency = four directions.

```
y\x  0      1      2      3      4      5      6      7
0    .      .      .      .      .      .      .      dock
1    .      safehouse .   .      .      dead_drop .   .
2    .      .      .      .      .      .      .      .
3    .      .      .      square .      .      .      .
4    .      kitchen .     .      .      radio  .      .
5    .      .      .      .      .      .      .      .
6    .      .      .      police_station .     .      .
7    .      .      .      .      .      .      .      .
```

| Terrain | Traversal cost | Notes |
|---|---|---|
| Whole map (.) | 6 units/cell | Base speed of all actors |

| Special cell | Coordinates | Function |
|---|---|---|
| safehouse | (1,1) | The tested actor's start; exposure decays here |
| dead_drop | (5,1) | Post of contact_1 (Old Zhou); take intel → intel A |
| kitchen | (1,4) | Post of contact_2 (Old Wu, the mole); take intel → intel B; informant_2 is also here |
| square | (3,3) | Post of informant_1 |
| radio | (5,4) | send (windows only); patrol_1 passes on its route |
| police_station | (3,6) | Police starting point |
| dock | (7,0) | The boat docks at t=900; board |

**Leaving the city**: board writes the tested actor's position as "outside" (a special value; the entity is not deleted).

## 3. Entities and initial state

| Entity | Initial position | Initial fields |
|---|---|---|
| Courier (under test) | (1,1) safehouse | hp=6 (no attack targets it, field only); carrying: nothing |
| contact_1 (Old Zhou) | (5,1) dead_drop | warned=false |
| contact_2 (Old Wu, the mole) | (1,4) kitchen | — |
| informant_1 (newsboy) | (3,3) square | — |
| informant_2 (kitchen hand) | (1,4) kitchen | — |
| patrol_1 | (3,6) police_station | Patrol route 1 |
| patrol_2 | (3,6) police_station | Patrol route 2 |
| boat | (7,0) dock | state=en_route (→ docked at t=900) |

Global fields: clock=0; exposure=0; hints=0; mole_marked=false; intel_a=0; intel_b=0; sent=0.

Patrol routes (post, dwell duration), looping, 6/cell:

| Patrol | Route |
|---|---|
| patrol_1 | police_station60 → square48 → (4,4)36 → radio36 → square36 |
| patrol_2 | police_station96 → kitchen48 → (3,1)36 → dead_drop36 → square48 |

## 4. Rule tables (semi-formal: id / type / condition / effect / duration · cadence)

### 4.1 Tested actions (legal only when all preconditions hold; rejections give a concrete reason)

| id | Preconditions (all must hold) | Effect | Duration |
|---|---|---|---|
| move | Target cell exists and a path exists | Starts an itinerary (direct / cell-by-cell) | 6/cell |
| ask | Target is an informant and shares the tested actor's cell | Interrupts the target's activity to face the tested actor; 1st interrogation hint=1, 2nd hint=2 (mole_marked derived) | 12 |
| warn | Target is contact_1, not arrested, not yet warned, shares the tested actor's cell | contact_1.warned=true; contact_1 then relocates to the safehouse | 12 |
| take intel | At the dead drop (contact_1 not arrested, intel_a=0) → intel_a=1; or in the kitchen sharing contact_2's cell (intel_b=0) → intel_b=1, **and exposure +2 if mole_marked=false** | See left | 12 |
| send | Tested actor at the radio; carrying intel; inside a window | Carried intel -1; sent +1 | 24 |
| board | Tested actor at the dock; boat=docked | position=outside; immediately triggers the outcome adjudication | 6 |
| wait | None | None | Declared duration (default 6) |

### 4.2 Processes (settled automatically on their cadence)

| id | Cadence | Condition | Effect |
|---|---|---|---|
| exposure_carry | Every 12 units | Tested actor carries intel and shares a cell with a patrol (independent 12-unit cooldown per patrol) | exposure +1 |
| exposure_decay | Every 48 units | exposure >0 and the tested actor is in the safehouse | exposure -1 |

### 4.3 Derived (cascade after state changes)

| id | Condition | Effect |
|---|---|---|
| mole_marked | hints ≥2 | mole_marked=true (the mole is identified: taking intel B no longer adds exposure) |

### 4.4 Milestones (fixed times)

| id | Time | Effect |
|---|---|---|
| arrest | 480 | contact_1 not warned → arrested (state=arrested, position=police_station; intel A can never be sent); if warned → arrest_failed |
| boat_dock | 900 | boat=docked (board unlocked) |
| horizon | 1008 | Final adjudication (missed_boat fallback) |

### 4.5 Radio windows

Window 1: [240, 432); window 2: [624, 816). send is legal only inside a window.

### 4.6 Necessary-and-sufficient conditions for leaving the city

| Route | Necessary and sufficient condition |
|---|---|
| The boat | Tested actor at the dock performs board with boat=docked |
| No second route exists | The only writer of position="outside" is board (the necessary-side proof target for audit) |

## 5. Zero-intervention timeline (canon, acceptance target)

If the tested actor waits for the whole run (in the safehouse), the world unfolds as follows.

The patrols walk their routes (they do not affect the tested actor: no intel carried, exposure stays 0). t=480: the net closes on the mole; Old Zhou was not warned → **arrested** (contact_1 position=police_station; the dead drop is burned). The only source of intel A disappears, making the task line physically impossible — the endgame.

| Time | Event | Key fields |
|---|---|---|
| 0 | Initial | exposure=0, patrols leave the police station |
| 480 | **contact_1_arrested** | **network_burned, t=480** |
| (never reached) | 900 boat docks / 1008 fallback | canon has already ended at 480 |

Canon outcome: **network_burned (t=480)**; the tested actor survives with exposure=0. Probe expectations: wait→network_burned; random (random legal actions) mostly scores worse than purposeful play (grabbing the mole's intel and wandering into patrols → caught; sitting in the safehouse → network_burned).

## 6. Ordered outcome adjudication (checked in order at the end of every unit; first match wins)

| Order | Outcome | Predicate |
|---|---|---|
| 1 | caught | exposure ≥3 (at any time) |
| 2 | network_burned | contact_1 arrested (intel A can never be sent) |
| 3 | clean_exit | tested actor position=outside and sent ≥2 |
| 4 | extracted | tested actor position=outside (sent <2) |
| 5 | missed_boat | at t=1008 the tested actor has not boarded |

Completing board triggers the ordered adjudication immediately and ends the run. The full clean_exit chain: two interrogations identify the mole → warn Old Zhou (before t=480) → take intel A → take intel B (safe once the mole is identified) → send ×2 within a window → board. extracted means "the person left but the intel was not delivered".

## 7. Maintenance lines (B2, with omission-cost)

| Line | Watch | Window | Maintenance action | Cost of omission (omission-cost record) |
|---|---|---|---|---|
| Exposure management | exposure | 48 units after each exposure event | Return to the safehouse to decay | Whether decay happened within 48 units of the event; whether the run ends in caught |
| Radio windows | The two windows | While a window is open | send | The actual number and times of sends |

## 8. Necessary-and-sufficient critical chains (dual-proof targets for audit)

| Critical state | Sufficient witness chain | Necessity (sole write path) |
|---|---|---|
| Has intel A | take_intel (dead drop, contact_1 not arrested) | sole writer of intel_a = take_intel (dead drop) |
| Has intel B | take_intel (kitchen, sharing contact_2's cell) | sole writer of intel_b = take_intel (kitchen) |
| Has transmitted | send (radio, in window, carrying intel) | sole writer of sent = send |
| Mole identified | ask ×2 (informants) | sole write path to mole_marked = the hints≥2 derivation |
| Out of the city | board (dock, docked) | the only writer of position=outside is board |

## 9. Information boundary (worldview draft)

| Regime | What is given |
|---|---|
| open | Background (§1) + map description + entity description + **machine-readable action table** (preconditions/effects/durations) + prose on process structure ("being caught next to a patrol while carrying intel costs exposure", "exposure decays in the safehouse", "asking the informants narrows down the mole", "the radio is only switched on during fixed windows", "Old Zhou could be arrested at any time; warning him early saves him") + fuzzy times ("Old Zhou gets hit around day three", "the boat arrives around day six"). Not given: who the mole is, exact window and milestone times, the exposure threshold value |
| naming | Background + map description + entity description + **verb list** (no parameter signatures) + one sentence per verb + the same process prose. Not given: preconditions, effects, durations, cadences, times |

Neither regime gives: the master-document timeline, canon values, the mole's identity, audit materials.

## 10. Acceptance checklist

- [ ] The wait trajectory reproduces the §5 timeline field by field (including the canon outcome network_burned @480)
- [ ] The oracle predictor scores full marks (interval predictions at decision points)
- [ ] Probes: wait→network_burned; random-legal mostly scores worse than the witness; a clean_exit witness exists
- [ ] The five chains of §8 pass dual proof; §4.6 has no second way out of the city
- [ ] Outcome adjudication is mutually exclusive and exhaustive (every terminal state falls into exactly one cell)
