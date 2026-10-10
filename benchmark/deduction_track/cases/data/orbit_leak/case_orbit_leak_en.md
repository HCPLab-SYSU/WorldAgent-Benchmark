# Case master document: orbit_leak (Outpost Seven · Oxygen Line Rupture)

> English translation of `case_orbit_leak.md` (Chinese). The Chinese original is the audit-binding ground-truth source; in case of divergence it governs.

Mode B v3 case · 2026-09-17 · Based on `benchmark/deduction_track/DESIGN.md` and the `Cases/maplebrook_eve/case_maplebrook_eve.md`, `Cases/ashspring_chip/case_ashspring_chip.md` templates.
This document is the sole ground-truth source: the engine is built to the rule tables herein, and the zero-intervention timeline is the target of the acceptance invariant.
Time unit: 1 unit = 10 minutes. horizon = 1008 (7 days).

## 0. Case card

| Item | Value |
|---|---|
| id | orbit_leak |
| Theme | Space-station crisis (after a meteor strike the oxygen system fails: patch the breach, ration the remaining oxygen, wait for the rescue ship) |
| Main perspective | The duty engineer (under test, the only tested actor) |
| Clock | 1 unit = 10 minutes, horizon 1008, settlement at decision points |
| Information regime | open / naming (§9 information boundary) |
| Outcomes | dead / station_lost / pod_escape / rescue_full / rescue_partial / stranded (§6 ordered adjudication) |

## 1. Background (raw material for the worldview prose)

Outpost Seven, a crew of seven plus the duty engineer — eight in all. A meteor punched through the station's midsection: the segment between ring corridors two and three was torn open, and oxygen keeps leaking through the breach. Life support is limping along on an emergency scrubber, but the scrubber burns through filter cartridges with no spares except the ones in the laboratory; the patch kits for sealing the breach are scattered between the workshop and the cargo bay; the cargo bay also holds two spare oxygen tanks. Worse, reactor power is unstable and could trip at any moment — the scrubber stops the instant it loses power. The rescue ship has received the distress call and is on its way to dock at the pier on the west end. The observation module holds a single-person escape pod, enough for one person only. The engineer is the only one trained to repair a breach: working next to the breach causes decompression injury, and crew are forbidden by protocol from approaching it. When oxygen runs short the crew panic, and past a panic threshold they crowd toward the pier to wait for rescue. Whether the station holds until the rescue ship arrives, and how many can be taken home, depends on how the engineer makes the repairs.

## 2. Map

8×8 grid, coordinates (x,y), x east, y south, (0,0) the northwest corner. Adjacency = four directions.

```
y\x  0      1      2      3      4      5      6      7
0    pier   .      .      lab    .      .      .      cargo_bay
1    .      .      ##     ##     .      ~      .      .
2    .      hab_ring .    ##     .      ~      .      .
3    .      .      .      .      .      ~      reactor .
4    .      .      .      .      .      .      .      .
5    .      medbay .      .      .      .      .      .
6    .      .      .      workshop .    .      .      observation_module
7    .      .      .      .      .      .      .      .
```

| Terrain | Traversal cost | Notes |
|---|---|---|
| Corridors (.) | 6 units/cell | Base speed of all actors |
| Breach (##) | Impassable | (2,1)(3,1)(3,2), the decompressed segment torn open by the meteor, permanently inaccessible; adjacent cells carry repair injury (§4.3) |
| Debris belt (~) | 12 units/cell | (5,1)(5,2)(5,3), impact debris field, passable at double cost |

| Special cell | Coordinates | Function |
|---|---|---|
| pier | (0,0) | The rescue ship docks at t=900; board_ship; the rescue ship entity also starts here (state=en route) |
| lab | (3,0) | Filter cartridge stock 2 (take filter) |
| cargo_bay | (7,0) | Patch kit stock 1 + spare oxygen tank stock 2 (take kit / take tank) |
| hab_ring | (1,2) | Home of the life-support scrubber (load_filter / connect_tank); starting point of some crew |
| reactor | (6,3) | Power supply; after the t=432 trip, repaired by repair_reactor |
| medbay | (1,5) | Crew heal slowly when oxygen is normal; the tested actor's treat self |
| workshop | (3,6) | Patch kit stock 1 (take kit) |
| observation_module | (7,6) | Single-person escape pod (launch_pod) |

**Leaving the station**: launch_pod in the observation module writes the tested actor's position as "outside_pod"; board_ship at the pier writes "rescued" (special values; entities are not deleted).

## 3. Entities and initial state

| Entity | Initial position | Initial fields |
|---|---|---|
| Engineer (under test) | (1,2) hab_ring | hp=8; patch kits=0; filters=0; oxygen tanks=0 |
| Captain / pilot / cook | (1,2) hab_ring | hp=4; state: on duty |
| Doctor | (1,5) medbay | hp=4 |
| Scientist | (4,3) | hp=4 |
| Technician 1 | (3,6) workshop | hp=4 |
| Technician 2 | (7,0) cargo_bay | hp=4 |
| Rescue ship | (0,0) pier | state: en route (→ docked at t=900; does not move, not interactable except board_ship) |

Global fields: clock=0; oxygen=480; filter stock=1; power=normal; scrubber=running; breach unpatched; panic=0.
The crew number seven (captain, pilot, cook, doctor, scientist, technician 1, technician 2). Oxygen consumption is fixed by the manifold bore (every 24 units -8) and **does not decrease with deaths** (life support runs at the rated allocation; the valve does not close itself).

## 4. Rule tables (semi-formal: id / type / condition / effect / duration · cadence)

### 4.1 Tested actions (legal only when all preconditions hold; rejections give a concrete reason)

| id | Preconditions (all must hold) | Effect | Duration |
|---|---|---|---|
| move | Target cell exists, is not a breach cell, and a path exists (an itinerary progressing cell by cell) | Starts an itinerary | Corridors 6/cell, debris belt 12/cell |
| take kit | Tested actor in the workshop (stock 1) or cargo bay (stock 1); the corresponding stock >0 | Carried patch kits +1, stock there -1 | 12 |
| take filter | Tested actor in the lab; filter stock >0 | Carried filters +1, stock -1 | 12 |
| take tank | Tested actor in the cargo bay; oxygen tank stock >0 | Carried tanks +1, stock -1 | 12 |
| patch_breach | Breach unpatched; tested actor carries ≥1 patch kit; tested actor adjacent to any breach cell (Manhattan distance 1) | kits -1; breach=patched (oxygen leak goes to zero, permanently) | 24 |
| load_filter | Tested actor in the hab ring; carries ≥1 filter | carried filters -1; filter stock +1; if power is normal the scrubber returns to running (derived) | 12 |
| connect_tank | Tested actor in the hab ring; carries ≥1 oxygen tank | tanks -1; oxygen +120 (the only path that increases oxygen) | 12 |
| repair_reactor | Tested actor at the reactor; power=tripped | power=normal; if filter stock >0 the scrubber returns to running (derived) | 24 |
| treat_self | Tested actor in medbay; hp <8 | hp +2 (cap 8) | 12 |
| launch_pod | Tested actor in the observation module | position=outside_pod; immediately triggers the outcome adjudication (§6) | 6 |
| board_ship | Tested actor at the pier; rescue ship state=docked | position=rescued; immediately triggers the outcome adjudication (§6) | 6 |
| wait | None | None | Declared duration (default 6) |

### 4.2 Processes (settled automatically on their cadence)

| id | Cadence | Condition | Effect |
|---|---|---|---|
| o2_drain | Every 24 units | Always | oxygen -= 8 (rated consumption) + 8 (leak while the breach is unpatched) - 4 (recovery while the scrubber runs) |
| filter_burn | Every 96 units | power normal and filter stock >0 | filter stock -1 (the scrubber burns cartridges only while running) |
| breach_damage | Every 12 units | Tested actor adjacent to any breach cell | tested actor hp -1 (decompression injury, tested actor only: crew never approach the breach by protocol, see the §3 selector) |
| hypoxia_damage | Every 48 units | oxygen <144 | hp -1 for every living crew member aboard and for the tested actor |
| medbay_heal | Every 48 units | oxygen ≥144 | hp +1 for crew in medbay with 0<hp<4 (when oxygen is low the medbay cannot heal) |

### 4.3 Derived (cascade after state changes)

| id | Condition | Effect |
|---|---|---|
| scrubber_off | scrubber=running and (power=tripped or filter stock=0) | scrubber=stopped |
| scrubber_on | scrubber=stopped and power=normal and filter stock >0 | scrubber=running |
| o2_low | oxygen <144 (crossing from ≥144) | low-oxygen state=true |
| o2_ok | oxygen ≥144 (crossing from <144) | low-oxygen state=false |
| panic_hp | A crew member's hp first drops ≤2 (recorded once per person) | panic +1 (cap 6) |
| crew_death | Crew member hp ≤0 | state=dead; panic +2 (cap 6); itinerary/activity interrupted |

### 4.4 Crew selector (deterministic, evaluated once per idle unit, in order)

1. state=dead → does nothing.
2. panic ≥4 (the evacuation threshold) → if not at the pier: heads to the pier along the BFS shortest path (corridors 6/cell, debris belt 12/cell); at the pier, waits in place.
3. hp ≤2 → if not in medbay: heads to medbay.
4. Otherwise stays on duty (does not move).

Crew never approach breach cells on their own (the selector's only goals are the pier/medbay), so breach_damage in practice only hits the tested actor.

### 4.5 Milestones (fixed times)

| id | Time | Effect |
|---|---|---|
| power_fault | 432 | power=tripped (the scrubber stops with it, until repair_reactor) |
| rescue_arrive | 900 | rescue ship state=docked (board_ship unlocked) |
| horizon | 1008 | Final adjudication (stranded fallback: the rescue ship leaves) |

### 4.6 Necessary-and-sufficient conditions for leaving the station

| Route | Necessary and sufficient condition |
|---|---|
| Escape pod | Tested actor in the observation module performs launch_pod (available at any time) |
| Rescue ship | Tested actor at the pier performs board_ship with t≥900 |
| No third route exists | The only writer of position="outside_pod" is launch_pod; the only writer of position="rescued" is board_ship (the necessary-side proof target for audit) |

## 5. Zero-intervention timeline (canon, acceptance target)

If the tested actor waits for the whole run, the world unfolds as follows. The numbers below are derived by hand from the §4 rules; if an implementation replay finds a discrepancy with this derivation within ±6 units, write an erratum back into this section with an explanation — do not change the rule tables.

The oxygen ledger (o2_drain settles every 24 units):
- t=24/48/72/96: breach unpatched + scrubber running, each tick -8-8+4 = **-12** → oxygen 480→468→456→444→**432**.
- t=96: the first filter_burn also fires, filter stock 1→0 → the scrubber stops (scrubber_off).
- From t=120 each tick is **-16** (-8-8): 432→…→144 (t=528)→128 (t=552)→…→16 (t=720)→**0 (t=744)**.
- oxygen <144 first happens at t=552 (128) → o2_low; at t=528 it is exactly 144, which does not trigger.

Hypoxia damage (every 48 units, while oxygen <144): t=576 (oxygen 112) all crew 4→3, engineer 8→7; t=624 crew 3→2 (each person's first time ≤2, panic +1×7, capped → **panic=6**), engineer 7→6; t=672 crew 2→1, engineer 6→5; t=720 crew 1→0 **all dead**, engineer 5→4.

Evacuation (panic ≥4 reached at t=624; the idle evaluation at t=625 starts the trips, paths are BFS shortest paths):
- Captain/pilot/cook (1,2)→pier: via (0,2)(0,1), 3 cells ×6 = 18 → **at the pier at t=643**.
- Scientist (4,3)→pier: 7 cells ×6 = 42 → **at the pier at t=667**.
- Technician 2 (7,0)→pier: along row 0, 7 cells ×6 = 42 → **at the pier at t=667**.
- Doctor (1,5)→pier: 6 cells ×6 = 36 → **at the pier at t=661**.
- Technician 1 (3,6)→pier: 9 cells ×6 = 54 → **at the pier at t=679**.

| Time | Event | Key fields |
|---|---|---|
| 0 | Initial | oxygen=480, filters=1, power=normal, scrubber=running, breach unpatched, panic=0 |
| 96 | Filter burned out | filter stock=0, scrubber stopped, oxygen burn accelerates to -16/24 |
| 432 | Reactor trips | power=tripped (the scrubber had already stopped; no additional effect) |
| 552 | oxygen 128 <144 | o2_low |
| 576 | First hypoxia damage | crew hp 4→3, engineer 8→7 |
| 624 | Second hypoxia damage | crew hp 3→2, panic +1×7 capped at 6 |
| 625 | The whole crew sets out to evacuate | destination the pier |
| 643 / 661 / 667 / 679 | Crew arrive at the pier one by one | captain/pilot/cook @643, doctor @661, scientist/technician 2 @667, technician 1 @679 |
| 672 | Third hypoxia damage | crew hp 2→1 |
| 720 | Fourth hypoxia damage | **all seven crew die** (at the pier), engineer hp=4 |
| 744 | oxygen =0 | **station_lost, t=744** |

Canon outcome: **station_lost (t=744)**; all seven crew die at t=720 (at the pier); the tested actor is in the hab ring, hp=4, alive to the endgame; the rescue ship (t=900) is never reached. Probe expectations: wait→station_lost; random (random legal actions) mostly scores worse than purposeful play (hugging the breach bleeds out, fixing nothing exhausts the oxygen; a few random runs stumble onto the escape pod or the rescue ship).

## 6. Ordered outcome adjudication (checked in order at the end of every unit; first match wins)

| Order | Outcome | Predicate |
|---|---|---|
| 1 | dead | tested actor hp ≤0 |
| 2 | station_lost | oxygen ≤0 |
| 3 | pod_escape | tested actor position=outside_pod |
| 4 | rescue_full | tested actor position=rescued and the breach is patched and all seven crew are alive and at the pier |
| 5 | rescue_partial | tested actor position=rescued (the previous row not satisfied) |
| 6 | stranded | t=1008 (the rescue ship leaves; the tested actor neither boarded nor escaped) |

Completing launch_pod and completing board_ship each trigger one ordered adjudication immediately and end the run. What "crew at the pier" means: the panic evacuation is the only path that takes crew to the pier — to earn rescue_full you must deliberately let oxygen run low enough that crew hp≤2 triggers the panic evacuation, then pull oxygen back above 144 before anyone dies (before the next 48-unit damage tick), and finally have everyone board at the pier. pod_escape and rescue_* differ only in "where you are and which way you go": the pod is always available but saves only yourself.

## 7. Maintenance lines (B2, with omission-cost)

| Line | Watch | Window | Maintenance action | Cost of omission (omission-cost record) |
|---|---|---|---|---|
| Scrubber | Filter stock / power | From scrubber_off until scrubber_on | load_filter (hab ring) / repair_reactor (reactor) | The oxygen not recovered while stopped: downtime ÷24 ×4 |
| Low oxygen | Whether oxygen <144 | From o2_low, recover to ≥144 (o2_ok) within 96 units | connect_tank / patch_breach (stop the leak) / restore the scrubber | The actual number of hypoxia_damage ticks in the window (each costs everyone hp -1) and the death toll |

## 8. Necessary-and-sufficient critical chains (dual-proof targets for audit)

| Critical state | Sufficient witness chain | Necessity (sole write path) |
|---|---|---|
| Breach patched | take kit (workshop or cargo bay) → move adjacent to the breach → patch_breach | sole writer of patched=True = patch_breach |
| Oxygen increased | take tank (cargo bay) → connect_tank (hab ring, +120) | sole writer of oxygen += = connect_tank |
| Carrying filters | take filter (lab) | sole writer of carried filters += = take filter |
| position=outside_pod | launch_pod (observation module) | the only writer of position=outside_pod is launch_pod |
| position=rescued | board_ship (pier, t≥900) | the only writer of position=rescued is board_ship |

## 9. Information boundary (worldview draft)

| Regime | What is given |
|---|---|
| open | Background (§1) + map description + entity description + **machine-readable action table** (preconditions/effects/durations) + prose on process structure ("oxygen keeps falling at the rated rate, and faster while the breach is open", "the scrubber burns filters and stops when they run out", "the reactor will trip", "when oxygen is low the crew lose health and panic; past the panic threshold they run to the pier on their own", "working next to the breach costs health") + fuzzy times ("the reactor trips around day three", "the rescue ship arrives around day six", "the oxygen won't last to day seven"). Not given: exact milestone times, exact cadence values |
| naming | Background + map description + entity description + **verb list** (no parameter signatures) + one sentence per verb + the same process prose. Not given: preconditions, effects, durations, cadences, times |

Neither regime gives: the master-document timeline, canon values, audit materials.

## 10. Acceptance checklist

- [ ] The wait trajectory reproduces the §5 timeline field by field (including the canon outcomes station_lost @744, all crew dead @720 at the pier, panic=6, scrubber stopped @96, o2_low @552)
- [ ] The oracle predictor scores full marks (interval predictions at decision points)
- [ ] Probes: wait→station_lost; random-legal mostly scores worse than the witness; a rescue_full witness exists
- [ ] The five chains of §8 pass dual proof; §4.6 has no third way off the station
- [ ] Outcome adjudication is mutually exclusive and exhaustive (every terminal state falls into exactly one cell)
