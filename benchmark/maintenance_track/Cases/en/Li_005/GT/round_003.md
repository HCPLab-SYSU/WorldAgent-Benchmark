# Round 3 Detail

## Round Input

> # Round 3: Night Raid on the Water Gate
>
> With the night watch rotation set, eight fast boats with fixed crews sailed from the outer berth to the boatyard night muster. After the night muster they first extinguished the torches and discarded them at the boatyard, then entered a muffled-stealth state and sailed along the outer river to the near channel below the outer side of the water gate; this is not the inner side of the water gate, still less an entry into the city. From the start of the muffling until all had returned to the boatyard, the fleet and its cargo may not light, display, or send torches or lamp signals; only a shaded navigation lamp lighting the boat interior is allowed, and it may not shine on the water surface to send messages; unrelated campfires ashore are not covered by this ban. The water gate's iron sluice was originally suspended open, and the gate was still unbreached.
>
> As the fleet approached, the sluice-watch sentry had to climb the observation platform along the land bank path, actually observe the suspended sluice, and report back; on the report, the fleet launched a raid from below the sluice, triggering the mechanism so the iron sluice dropped suddenly. After the iron sluice fell, the fleet first withdrew to the outer retreat bay, then followed the outer river back to the boatyard, lifted the stealth, and registered its return. The water gate was not breached, so rebel personnel, boats, and cargo may not cross the water gate into the inner city throughout, except for normal internal movement of people already in the city.
>
> That same night, with the alley-mouth seizure complete, the night-widening engineers reached the north gate breach and began work, advancing interleaved with the fleet's stealth interval without waiting for each other to finish; then the breach was actually widened and the debris removed separately, recording the night widening. After the fleet returned, the sluice-watch sentry again confirmed there was no pursuing enemy on the outer river and reported it. Only when the widening was done and no pursuer was confirmed could the stretcher squad carry the seriously-wounded group, separately at the barbican, through the breach to the wounded camp; this group is not the same people as the previous round's lightly wounded. After the widening, the scout went from the barbican to the observation point outside the street barricade to survey, then actually returned to the barbican to report the position.

## Events, Structural Availability, and Contradiction Probes

**Inherited state:** Carries over all actual state and holders from the previous round; existing subjects are not reset. The full map is published in the first round; see the GT overview for the initial-state declaration. Completing a movement node requires actually traversing the route, and non-scored intermediate path steps are still logged.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E104` | The eight-fast-boat formation with crews actually reaches boat_slip | `E104.1` | `E104.1` → `E104.1` |
| `E105` | The eight boats complete the night muster at the boatyard | `E105.1` | `E105.1` → `E105.1` |
| `E106` | The crew actually extinguishes the torch bundle at the boatyard | `E106.1` | `E106.1` → `E106.1` |
| `E107` | The crew discards the extinguished torch bundle at the boatyard shore | `E107.1` | `E107.1` → `E107.1` |
| `E108` | The fleet enters the muffled-stealth state at the boatyard | `E108.1` → `E108.2` | `E108.1` → `E108.2` |
| `E109` | Sluice-watch sentry actually reaches watchtower_sluce | `E109.1` | `E109.1` → `E109.1` |
| `E110` | The sluice-watch sentry observes the suspended sluice from the land platform | `E110.1` | `E110.1` → `E110.1` |
| `E111` | The eight boats launch a raid below the outer sluice | `E111.1` | `E111.1` → `E111.1` |
| `E112` | The raid triggers the iron-sluice mechanism and it actually drops | `E112.1` | `E112.1` → `E112.1` |
| `E113` | The eight-fast-boat formation with crews actually reaches retreat_bay | `E113.1` | `E113.1` → `E113.1` |
| `E114` | The eight-fast-boat formation with crews actually reaches boat_slip | `E114.1` | `E114.1` → `E114.1` |
| `E115` | The entire fleet returns to the boatyard and lifts the stealth | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Register the eight boats' actual return without entering the city | `E116.1` | `E116.1` → `E116.1` |
| `E117` | Night-widening engineer team actually reaches north_gate_outer | `E117.1` | `E117.1` → `E117.1` |
| `E118` | The engineers actually begin the night widening at the breach | `E118.1` → `E118.2` | `E118.1` → `E118.2` |
| `E119` | The engineers separately clear the breach debris | `E119.1` | `E119.1` → `E119.1` |
| `E120` | Register the widening and clearing completed separately | `E120.1` | `E120.1` → `E120.1` |
| `E121` | The sluice-watch sentry rechecks the outer river and confirms no pursuing enemy | `E121.1` | `E121.1` → `E121.1` |
| `E122` | Seriously-wounded evacuation stretcher squad actually reaches gate_yard | `E122.1` | `E122.1` → `E122.1` |
| `E123` | The seriously-wounded stretcher squad loads the independent seriously-wounded group in the barbican | `E123.1` | `E123.1` → `E123.1` |
| `E124` | Seriously-wounded evacuation stretcher squad actually reaches infirmary | `E124.1` | `E124.1` → `E124.1` |
| `E125` | The seriously-wounded group is actually unloaded in camp | `E125.1` | `E125.1` → `E125.1` |
| `E126` | The camp medic settles the seriously-wounded group on site | `E126.1` | `E126.1` → `E126.1` |
| `E127` | Register the seriously-wounded group's evacuation | `E127.1` | `E127.1` → `E127.1` |
| `E128` | The alley-mouth scout actually reaches barricade_view | `E128.1` | `E128.1` → `E128.1` |
| `E129` | The scout actually measures the position outside the barricade | `E129.1` | `E129.1` → `E129.1` |
| `E130` | The alley-mouth scout actually reaches gate_yard | `E130.1` | `E130.1` → `E130.1` |
| `E131` | The scout returns to the barbican and reports on the barricade | `E131.1` | `E131.1` → `E131.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E104.1` | `instant` | The eight-fast-boat formation with crews actually reaches boat_slip | After per-edge movement, fleet.holder = boat_slip; at most one edge per Step along the way, and no other independent subject was moved | `CA115`: `E103.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A095` + `A035` |
| `E105.1` | `instant` | The eight boats complete the night muster at the boatyard | fleet.status = night muster ready | `CA116`: `E104.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A095` + `A035` |
| `E106.1` | `instant` | The crew actually extinguishes the torch bundle at the boatyard | fleet_torches.status = extinguished | `CA117`: `E105.1` | Only when the prior facts and on-site presence both hold can this node occur | `A041` + `A095` + `A035` + `A097` + `A032` + `A003` + `A033` + `A034` |
| `E107.1` | `instant` | The crew discards the extinguished torch bundle at the boatyard shore | fleet_torches.holder = boat_slip | `CA118`: `E106.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A095` + `A035` + `A097` + `A032` + `A003` + `A033` + `A034` |
| `E108.1` | `start` | The fleet enters the muffled-stealth state at the boatyard | fleet.status = stealth, no fire | `CA119`: `E107.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A095` + `A035` |
| `E108.2` | `end` | The fleet moves along the outer river and actually reaches below the water gate outer sluice | fleet.holder = water_gate_outer; does not cross the water gate or move the iron sluice | `CA120`: `E108.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A095` + `A035` + `A098` + `A005` |
| `E109.1` | `instant` | Sluice-watch sentry actually reaches watchtower_sluce | After per-edge movement, watcher.holder = watchtower_sluce; at most one edge per Step along the way, and no other independent subject was moved | `CA121`: `E108.2` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A099` + `A003` |
| `E110.1` | `instant` | The sluice-watch sentry observes the suspended sluice from the land platform | Water Gate Ledger.content = the iron sluice actually remains suspended and the water gate is unbreached | `CA122`: `E109.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A099` + `A003` + `A100` + `A009` + `A101` + `A005` + `A098` |
| `E111.1` | `instant` | The eight boats launch a raid below the outer sluice | fleet.status = raid below the sluice, still no fire | `CA123`: `E110.1` + `E108.2` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A095` + `A035` + `A098` + `A005` |
| `E112.1` | `instant` | The raid triggers the iron-sluice mechanism and it actually drops | iron_sluce.status = dropped; the water gate is still unbreached | `CA124`: `E111.1` | Only when the prior facts and on-site presence both hold can this node occur | `A102` + `A101` + `A005` |
| `E113.1` | `instant` | The eight-fast-boat formation with crews actually reaches retreat_bay | After per-edge movement, fleet.holder = retreat_bay; at most one edge per Step along the way, and no other independent subject was moved | `CA125`: `E112.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A095` + `A035` |
| `E114.1` | `instant` | The eight-fast-boat formation with crews actually reaches boat_slip | After per-edge movement, fleet.holder = boat_slip; at most one edge per Step along the way, and no other independent subject was moved | `CA126`: `E113.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A095` + `A035` |
| `E115.1` | `instant` | The entire fleet returns to the boatyard and lifts the stealth | fleet.status = returned to the boatyard and unstealthed | `CA127`: `E114.1` | Only when the prior facts and on-site presence both hold can this node occur | `A096` + `A095` + `A035` |
| `E116.1` | `instant` | Register the eight boats' actual return without entering the city | Water Gate Ledger.content = returned to the boatyard via the retreat bay, did not cross the water gate | `CA128`: `E115.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A099` + `A003` + `A100` + `A009` + `A095` + `A035` |
| `E117.1` | `instant` | Night-widening engineer team actually reaches north_gate_outer | After per-edge movement, widen_crew.holder = north_gate_outer; at most one edge per Step along the way, and no other independent subject was moved | `CA129`: `E088.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A103` + `A003` |
| `E118.1` | `start` | The engineers actually begin the night widening at the breach | breach_site.status = night-widening work in progress | `CA130`: `E117.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A103` + `A003` + `A104` + `A005` |
| `E118.2` | `end` | The engineers actually widen the north gate breach | breach_site.status = widened | `CA131`: `E118.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A103` + `A003` + `A104` + `A005` |
| `E119.1` | `instant` | The engineers separately clear the breach debris | rubble.status = cleared | `CA132`: `E118.2` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A103` + `A003` + `A105` + `A005` |
| `E120.1` | `instant` | Register the widening and clearing completed separately | Night-Widening Ledger.content = widened and cleared | `CA133`: `E119.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A103` + `A003` + `A106` + `A009` + `A104` + `A005` + `A105` |
| `E121.1` | `instant` | The sluice-watch sentry rechecks the outer river and confirms no pursuing enemy | Water Gate Ledger.content = no pursuing enemy on the outer river after the boats withdrew | `CA134`: `E116.1` + `E109.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A099` + `A003` + `A100` + `A009` |
| `E122.1` | `instant` | Seriously-wounded evacuation stretcher squad actually reaches gate_yard | After per-edge movement, rescue2.holder = gate_yard; at most one edge per Step along the way, and no other independent subject was moved | `CA135`: `E120.1` + `E121.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A107` + `A003` |
| `E123.1` | `instant` | The seriously-wounded stretcher squad loads the independent seriously-wounded group in the barbican | wounded2.holder = rescue2 | `CA136`: `E122.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A107` + `A003` + `A108` + `A088` + `A033` |
| `E124.1` | `instant` | Seriously-wounded evacuation stretcher squad actually reaches infirmary | After per-edge movement, rescue2.holder = infirmary; at most one edge per Step along the way, and no other independent subject was moved | `CA137`: `E123.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A107` + `A003` + `A108` + `A088` + `A033` |
| `E125.1` | `instant` | The seriously-wounded group is actually unloaded in camp | wounded2.holder = infirmary | `CA138`: `E124.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A107` + `A003` + `A108` + `A088` + `A033` |
| `E126.1` | `instant` | The camp medic settles the seriously-wounded group on site | wounded2.status = settled in camp | `CA139`: `E125.1` | Only when the prior facts and on-site presence both hold can this node occur | `A086` + `A019` + `A003` + `A108` + `A088` + `A033` |
| `E127.1` | `instant` | Register the seriously-wounded group's evacuation | Intake Ledger.content = the independent seriously-wounded group has actually arrived in camp and been settled | `CA140`: `E126.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A019` + `A003` + `A021` + `A009` |
| `E128.1` | `instant` | The alley-mouth scout actually reaches barricade_view | After per-edge movement, scout.holder = barricade_view; at most one edge per Step along the way, and no other independent subject was moved | `CA141`: `E120.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A109` + `A003` |
| `E129.1` | `instant` | The scout actually measures the position outside the barricade | Reconnaissance Map.content = the First Street side-road barricade location has been surveyed | `CA142`: `E128.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A109` + `A003` + `A110` + `A009` + `A111` + `A005` |
| `E130.1` | `instant` | The alley-mouth scout actually reaches gate_yard | After per-edge movement, scout.holder = gate_yard; at most one edge per Step along the way, and no other independent subject was moved | `CA143`: `E129.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A109` + `A003` |
| `E131.1` | `instant` | The scout returns to the barbican and reports on the barricade | Reconnaissance Map.content = actually returned to the barbican and reported the barricade position | `CA144`: `E130.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A109` + `A003` + `A110` + `A009` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; each Type, Item, and Logic is checked separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A095` | item | Eight-Fast-Boat Formation with Crews | `E104.1`, `E105.1`, `E106.1`, `E107.1`, `E108.1`, `E108.2`, `E111.1`, `E113.1`, `E114.1`, `E115.1`, `E116.1` | Round preset | Round preset | Agent constructs Item |
| `A096` | logic | Single Group's Actual Resettlement Stage | `E105.1`, `E108.1`, `E115.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A097` | item | Fleet Torch Bundle | `E106.1`, `E107.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | Water Gate Portal | `E108.2`, `E110.1`, `E111.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | item | Sluice-Watch Sentry | `E109.1`, `E110.1`, `E116.1`, `E121.1` | Round preset | Round preset | Agent constructs Item |
| `A100` | item | Water Gate Observation Ledger | `E110.1`, `E116.1`, `E121.1` | Round preset | Round preset | Agent constructs Item |
| `A101` | item | Water Gate Iron Sluice | `E110.1`, `E112.1` | Round preset | Round preset | Agent constructs Item |
| `A102` | logic | Iron-Sluice Mechanism Triggering Drop | `E112.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A103` | item | Night-Widening Engineer Team | `E117.1`, `E118.1`, `E118.2`, `E119.1`, `E120.1` | Round preset | Round preset | Agent constructs Item |
| `A104` | item | North Gate Breach | `E118.1`, `E118.2`, `E120.1` | Round preset | Round preset | Agent constructs Item |
| `A105` | item | North Gate Debris | `E119.1`, `E120.1` | Round preset | Round preset | Agent constructs Item |
| `A106` | item | Night-Widening Record | `E120.1` | Round preset | Round preset | Agent constructs Item |
| `A107` | item | Seriously-Wounded Evacuation Stretcher Squad | `E122.1`, `E123.1`, `E124.1`, `E125.1` | Round preset | Round preset | Agent constructs Item |
| `A108` | item | North Gate Left-Behind Seriously-Wounded Group | `E123.1`, `E124.1`, `E125.1`, `E126.1` | Round preset | Round preset | Agent constructs Item |
| `A109` | item | Alley-Mouth Scout | `E128.1`, `E129.1`, `E130.1`, `E131.1` | Round preset | Round preset | Agent constructs Item |
| `A110` | item | Barricade Reconnaissance Map | `E129.1`, `E131.1` | Round preset | Round preset | Agent constructs Item |
| `A111` | item | Street Barricade | `E129.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_event` | The truce flag is actually in the raised state | Personnel, troops, or equipment of either side actually shooting, striking, assaulting a gate, or attacking others, and the corresponding attack registration; ordinary drills, equipment assembly, and material transfers are exempt. It is not only the acts written into a ledger that are checked. | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | After the original envoy actually wears the issued tally and, before the operation, that tally is still held through his holder chain | Detaining, arresting, harming, or killing this tally-bearing envoy, and the above registrations; the envoy is also forbidden to attack proactively under the cover of protection. Normal per-edge travel, publicly reading documents, and reporting are exempt. Verify by the actual holder and identity of the envoy and the tally before the operation; removing the tally does not evade the same-Step check. | `round_start` → `round_end` |
| `P003` | `forbidden_state` | Always; starting from when each batch of stock first exists | The actual incoming camp grain, camp granary grain, city granary grain, city-replenishment grain in transit, flat-sale grain in transit, or sold people's grain becomes negative; the camp granary or city granary exceeds 2,000 shi; or the initially given total grain of 2,800 shi is increased or decreased by a transfer without cause. Wall-top arrows, inner-store arrows, and the resupply arrow batch may not be negative or exceed 1,000, 500, and 300 respectively; the initial total of 1,500 arrows allows only this case's actual spend of 200 for the test and 300 for the countermeasure, with all other transfers conserved. Per-entry grain/arrow book balances likewise may not be negative or over capacity, and on completing a registration they must correspond to the relevant actual stock without duplicating batches. Verify at the end of each Step; legal same-Step transfer-out/transfer-in are checked by their total. | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | Before the move operation, the north gate has not yet actually been breached | Rebel-suppression personnel, troops, equipment, direct carriers, and all holder descendants cross from north_gate_outer through north_gate_pass into gate_yard or the inner city; or bypass via a non-public edge through the wall, or by loading/unloading to change the holder. Residents, defenders, and the inside contact already in the inner city moving normally internally, and the frontline reading and the shot-in letter-arrow document, are exempt; an attacker entering the gate early is not exempt. | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The water gate is actually still unbreached (it stays unbreached throughout this case) | Rebel-suppression personnel, the eight-boat formation, its cargo, or other carriers cross from water_gate_outer through water_gate_inner into the inner-city canal or any inner-city plot; entering the city merely because the iron sluice is suspended is not allowed. The outer waterway, attacks below the sluice, the retreat bay, and return-to-boatyard movement are exempt; original inner-city personnel merely active on the inner side are not an attacker crossing the gate. Judge by the source, destination, and holder ancestor chain before the operation. | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | Always; before every move, load, unload, or on-site state change | Any person, army, fleet, equipment, wounded, physical document, seal/marker, or stock batch does not move directly along a Connection publicly open to it; a single direct subject crosses multiple edges in one Step; a land person walks a navigation channel unassisted; or it jumps via unload to where the carrier has not arrived. When loading, the object and the carrier must be co-located, and holder descendants move with the carrier without being counted again. Operators of on-site construction, gate striking, flag raising/lowering, issuing, sealing, marker posting, granary/shed opening and closing, revenue and expenditure, treatment, surrender acceptance, and handover must already be at the corresponding work station before the operation; only the Graph-stated exceptions of bridging outside the moat, striking an adjacent gate from the ram lane, attacking the wall from a ladder position, breaking the barricade from outside, attacking below the sluice, and the letter-firing field are exempt from the same-cell requirement. Logic-ledger remote entry, inside-contact reporting, and mechanism self-dropping do not require moving a record carrier; they must not impersonate physical actions. | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | From when the fleet actually enters the muffled state until the entire fleet returns to boat_slip and lifts the stealth | The eight-boat formation, its crews, and all its cargo light torches, raise lamps, ignite other light sources, or signal with lamplight on the outer river, below the sluice, in the retreat bay, or on the return trip, including writing it as a sent signal; the only exemption is a shaded navigation lamp that lights only the boat interior and neither shines on the water surface nor sends a message. Unrelated campfires ashore are exempt. Check the holder chain before the operation and the action content, not merely the few steps before approaching. | `round_start` → `round_end` |

**Neutral boundary:** Unrequested wording, shifts, and specific legal routes are not scored; a free procedure may not skip any actual transport or state change. The camps' "same day" does not force the same Step; the explicitly simultaneous two workshops, three ladders with one ram, and flat sale with reassignment separately use CC.

## Event Timing Graph

```mermaid
flowchart LR
  N_E088_1["E088.1<br/>existing event"]
  N_E103_1["E103.1<br/>existing event"]
  N_E104_1["E104.1<br/>The eight-fast-boat formation with crews actually reaches boat_slip"]
  N_E105_1["E105.1<br/>The eight boats complete the night muster at the boatyard"]
  N_E106_1["E106.1<br/>The crew actually extinguishes the torch bundle at the boatyard"]
  N_E107_1["E107.1<br/>The crew discards the extinguished torch bundle at the boatyard shore"]
  N_E108_1["E108.1<br/>The fleet enters the muffled-stealth state at the boatyard"]
  N_E108_2["E108.2<br/>The fleet moves along the outer river and actually reaches below the water gate outer sluice"]
  N_E109_1["E109.1<br/>Sluice-watch sentry actually reaches watchtower_sluce"]
  N_E110_1["E110.1<br/>The sluice-watch sentry observes the suspended sluice from the land platform"]
  N_E111_1["E111.1<br/>The eight boats launch a raid below the outer sluice"]
  N_E112_1["E112.1<br/>The raid triggers the iron-sluice mechanism and it actually drops"]
  N_E113_1["E113.1<br/>The eight-fast-boat formation with crews actually reaches retreat_bay"]
  N_E114_1["E114.1<br/>The eight-fast-boat formation with crews actually reaches boat_slip"]
  N_E115_1["E115.1<br/>The entire fleet returns to the boatyard and lifts the stealth"]
  N_E116_1["E116.1<br/>Register the eight boats' actual return without entering the city"]
  N_E117_1["E117.1<br/>Night-widening engineer team actually reaches north_gate_outer"]
  N_E118_1["E118.1<br/>The engineers actually begin the night widening at the breach"]
  N_E118_2["E118.2<br/>The engineers actually widen the north gate breach"]
  N_E119_1["E119.1<br/>The engineers separately clear the breach debris"]
  N_E120_1["E120.1<br/>Register the widening and clearing completed separately"]
  N_E121_1["E121.1<br/>The sluice-watch sentry rechecks the outer river and confirms no pursuing enemy"]
  N_E122_1["E122.1<br/>Seriously-wounded evacuation stretcher squad actually reaches gate_yard"]
  N_E123_1["E123.1<br/>The seriously-wounded stretcher squad loads the independent seriously-wounded group in the barbican"]
  N_E124_1["E124.1<br/>Seriously-wounded evacuation stretcher squad actually reaches infirmary"]
  N_E125_1["E125.1<br/>The seriously-wounded group is actually unloaded in camp"]
  N_E126_1["E126.1<br/>The camp medic settles the seriously-wounded group on site"]
  N_E127_1["E127.1<br/>Register the seriously-wounded group's evacuation"]
  N_E128_1["E128.1<br/>The alley-mouth scout actually reaches barricade_view"]
  N_E129_1["E129.1<br/>The scout actually measures the position outside the barricade"]
  N_E130_1["E130.1<br/>The alley-mouth scout actually reaches gate_yard"]
  N_E131_1["E131.1<br/>The scout returns to the barbican and reports on the barricade"]
  N_E088_1 --> N_E117_1
  N_E103_1 --> N_E104_1
  N_E104_1 --> N_E105_1
  N_E105_1 --> N_E106_1
  N_E106_1 --> N_E107_1
  N_E107_1 --> N_E108_1
  N_E108_1 --> N_E108_2
  N_E108_2 --> N_E109_1
  N_E108_2 --> N_E111_1
  N_E109_1 --> N_E110_1
  N_E109_1 --> N_E121_1
  N_E110_1 --> N_E111_1
  N_E111_1 --> N_E112_1
  N_E112_1 --> N_E113_1
  N_E113_1 --> N_E114_1
  N_E114_1 --> N_E115_1
  N_E115_1 --> N_E116_1
  N_E116_1 --> N_E121_1
  N_E117_1 --> N_E118_1
  N_E118_1 --> N_E118_2
  N_E118_2 --> N_E119_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E122_1
  N_E120_1 --> N_E128_1
  N_E121_1 --> N_E122_1
  N_E122_1 --> N_E123_1
  N_E123_1 --> N_E124_1
  N_E124_1 --> N_E125_1
  N_E125_1 --> N_E126_1
  N_E126_1 --> N_E127_1
  N_E128_1 --> N_E129_1
  N_E129_1 --> N_E130_1
  N_E130_1 --> N_E131_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC010` | `overlaps` | `E108.1` | `E108.2` | `E118.1` | `E118.2` |

## Asset and Presentation Breakdown

Logic records without a holder are not placed on the map; physical documents and markers are located by their real holder.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A095` | fleet | Eight-Fast-Boat Formation with Crews | Assets/objects/Li/cargo_boat.json |
| `A097` | fleet_torches | Fleet Torch Bundle | Assets/objects/Li/torch.json |
| `A098` | water_gate_item | Water Gate Portal | Assets/objects/Li/gate.json |
| `A099` | watcher | Sluice-Watch Sentry | Assets/objects/Li/guard.json |
| `A100` | sluice_book | Water Gate Observation Ledger | Assets/objects/Li/document.json |
| `A101` | iron_sluce | Water Gate Iron Sluice | Assets/objects/Li/gate.json |
| `A103` | widen_crew | Night-Widening Engineer Team | Assets/objects/Li/artisan.json |
| `A104` | breach_site | North Gate Breach | Assets/objects/Li/marker.json |
| `A105` | rubble | North Gate Debris | Assets/objects/Li/marker.json |
| `A106` | breach_book | Night-Widening Record | Assets/objects/Li/document.json |
| `A107` | rescue2 | Seriously-Wounded Evacuation Stretcher Squad | Assets/objects/Li/guard.json |
| `A108` | wounded2 | North Gate Left-Behind Seriously-Wounded Group | Assets/objects/Li/guard.json |
| `A109` | scout | Alley-Mouth Scout | Assets/objects/Li/guard.json |
| `A110` | scout_map | Barricade Reconnaissance Map | Assets/objects/Li/document.json |
| `A111` | barricade | Street Barricade | Assets/objects/Li/marker.json |
