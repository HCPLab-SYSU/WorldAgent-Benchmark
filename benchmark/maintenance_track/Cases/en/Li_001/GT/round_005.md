# Round 5 Details

## Round Input

> # Round 5: Recheck, Lifting, and Aftermath Closure
>
> The whole lane is rechecked section by section for the third time, and the clean recheck is registered. After the clean recheck, the fire alarm is immediately formally lifted, and the lifting is registered; the hazard sources are rechecked and confirmed cleared, and this is registered; the dangerous wall demolition and disposal is complete, and this is registered. Only after both the hazard source clearance and the dangerous wall disposal are complete is the isolation cordon removed; after the cordon is removed, the shelter is consolidated and closed, the residents' return home is registered, and the removal of the on-site guard is registered.
>
> After the fire alarm is lifted, the fire gear is taken along the lane back to the fire station gear store and returned to storage, and the gear return is registered; the fire cause is determined by investigation to be an electrical line short circuit, and the cause is registered; the loss tally is then registered. After the residents return home, the injured are followed up through the duty telephone at the treatment point, the treatment results are registered, the shelter is tallied and settled, and all thirty-six evacuated people are registered as safe.
>
> Only after the three matters of loss, follow-up, and shelter settlement are all complete is the debrief meeting held and the minutes registered and filed; after the guard removal and the debrief filing, Old Granary Lane returns to calm, and the story ends here. Before the clean full-lane recheck is registered, the fire alarm must not be written as already lifted.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Continues the complete Data and frozen snapshot from Round 4.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E082` | Full-lane recheck | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Hazard recheck | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Dangerous wall disposal | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Fire alarm lifted | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Cordon removal | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Residents return home | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Carry the east hose line from the staging point back to the fire station storehouse | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Carry the west hose line from the staging point back to the fire station storehouse | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Register the east hose line as returned | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Gear return | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Guard post removal | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Cause investigation | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Loss tally | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Casualty follow-up | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Shelter settlement | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Debrief filing | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Case closure | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Third full-lane inspection | `E099.1` | `E099.1` → `E099.1` |
| `E100` | Hazard recheck arrival | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Remaining residents actually return home | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Guard actually withdraws | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Debrief meeting actually held | `E103.1` | `E103.1` → `E103.1` |




| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E082.1` | instant | The fire brigade rechecks the whole lane section by section for the third time and registers the clean result | The clean recheck is registered | `CA088`: `E099.1` | Register this recheck after actually inspecting each site | `A118` + `A131` + `A017` + `A009` + `A010` |
| `E083.1` | instant | The fire brigade goes to the grain-and-oil shop back room to recheck that the hazard sources are cleared | Hazard clearance registered | `CA089`: `E100.1` | Inspect after personnel return to the original hazard location | `A119` + `A077` + `A080` + `A017` + `A014` + `A009` + `A010` |
| `E084.1` | instant | The east door keeper still in the east hall work area completes the dangerous wall demolition disposal | The dangerous wall entity state is actually written as demolished | `CA090`: `E082.1` | Dispose of the dangerous wall after the recheck | `A120` + `A078` + `A039` + `A009` + `A013` |
| `E085.1` | instant | The fire alarm is formally lifted | Lifting registered | `CA091`: `E082.1` | Lift immediately after the clean recheck | `A121` + `A018` + `A010` |
| `E086.1` | instant | Remove the remaining outer cordon after the hazard sources are cleared and the dangerous wall is demolished | The isolation cordon changes from keeping only the outer cordon to fully removed | `CA092`: `E083.1` + `E084.1` | Remove only after hazard sources are cleared and dangerous wall disposal is complete | `A087` + `A079` + `A013` |
| `E087.1` | instant | The shelter is consolidated and closed after the remaining twenty-eight residents actually return home | The shelter roster is reset to zero; the residents' actual return home is supported by independent movement evidence | `CA093`: `E101.1` | Settle the roster after the shelter occupants actually leave and return home | `A122` + `A051` + `A056` + `A060` + `A009` + `A011` + `A010` |
| `E088.1` | instant | Carry the east hose line from the staging point back to the fire station storehouse | The east hose holder moves edge by edge along the street to the fire station storehouse; the status still awaits return registration | `CA094`: `E085.1` + `E070.1` + `E071.1` + `E072.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A062` + `A024` + `A013` |
| `E089.1` | instant | Carry the west hose line from the staging point back to the fire station storehouse | The west hose holder moves edge by edge along the street to the fire station storehouse | `CA095`: `E088.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A062` + `A025` + `A013` |
| `E090.1` | instant | Register the east hose line as returned | The east hose status is separately written as returned; prior actual arrival at the storehouse is the prerequisite | `CA096`: `E089.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A123` + `A024` + `A013` |
| `E091.1` | instant | Register the west hose line as returned | The west hose status is separately written as returned; must not change only the staging point text to substitute for either physical item | `CA097`: `E090.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A123` + `A025` + `A013` |
| `E092.1` | instant | After the night guard leaves the guard position, register the removal of the on-site guard post | Guard removal registered | `CA098`: `E102.1` | Process guard removal after actual withdrawal | `A124` + `A132` + `A036` + `A009` + `A013` |
| `E093.1` | instant | The electrician investigates the line at the power box and confirms the short-circuit cause | Cause recorded: electrical line short circuit | `CA099`: `E085.1` | Investigate the cause after the lifting | `A125` + `A133` + `A083` + `A016` + `A009` + `A013` + `A010` |
| `E094.1` | instant | Register the loss tally | Loss registered | `CA100`: `E093.1` | Tally losses after the cause is determined | `A126` + `A134` + `A010` |
| `E095.1` | instant | Follow up the treatment results of the two injured through the duty telephone at the treatment point | Injury recorded: both injured are out of life-threatening danger | `CA101`: `E087.1` | Follow up the injured after residents return home | `A127` + `A099` + `A100` + `A101` + `A088` + `A010` |
| `E096.1` | instant | Shelter tally and settlement | Shelter settlement registered: all 36 evacuated people are safe (tallied and recorded) | `CA102`: `E087.1` | Settle after residents return home | `A128` + `A051` + `A056` + `A011` + `A010` |
| `E097.1` | instant | Formally file the minutes of the already-held debrief meeting | Minutes registered | `CA103`: `E103.1` | File the minutes only after the meeting is actually held | `A129` + `A135` + `A010` |
| `E098.1` | instant | Old Granary Lane returns to calm; case closed | Case closure registered; the story ends | `CA104`: `E092.1` + `E097.1` | Close the case only after guard removal and debrief filing | `A130` + `A136` + `A010` |
| `E099.1` | instant | The fire brigade goes from the gear staging lane along the street to the east hall, west hall, grain depot, and residences for inspection, then returns to the main lane | Real holder records cover each site; the inspection visit order is unrestricted | `CA105`: `E070.1` + `E071.1` + `E072.1` | Conduct the final recheck after gear recovery | `A030` + `A017` + `A009` |
| `E100.1` | instant | The fire brigade reaches the grain-and-oil shop back room again after the third recheck | The fire brigade's holder is actually in the grain-and-oil shop back room | `CA106`: `E082.1` | Reconfirm that the original hazard location is indeed cleared | `A030` + `A017` + `A009` |
| `E101.1` | instant | After the outer cordon is removed, the twenty-eight residents still at the shelter return to the residence along the lane | The resident group's holder is actually at the south lane residence | `CA107`: `E086.1` | Leave the point and return home after the passage cordon is removed | `A030` + `A060` + `A009` |
| `E102.1` | instant | The night guard withdraws from the east hall to the main lane assembly point after the outer cordon is removed | The guard actually leaves the east hall guard position, with holder at the lane | `CA108`: `E086.1` | Leave after the cordon is removed | `A030` + `A036` + `A009` |
| `E103.1` | instant | Hold the on-site debrief meeting after loss, follow-up, and shelter settlement are all complete | An actual meeting trigger exists, and the minutes still await independent filing | `CA109`: `E094.1` + `E095.1` + `E096.1` | Hold the meeting after all three materials are complete | `A137` + `A135` + `A010` |




Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A118` | logic | Atomic ability to register the full-lane third-level recheck | `E082.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A119` | logic | Atomic ability to register hazard recheck | `E083.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A120` | logic | Atomic ability to register dangerous wall disposal (demolition) | `E084.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A121` | logic | Write the formal fire alarm lifting conclusion into the alarm book; does not remove the cordon or move personnel | `E085.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A122` | logic | When consolidating and closing the shelter, reset the headcount ledger to zero; does not replace resident movement | `E087.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A123` | logic | Register the gear already delivered to the storehouse as returned; includes no transport | `E090.1`, `E091.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A124` | logic | Atomic ability to register on-site guard removal | `E092.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A125` | logic | Atomic ability to register fire cause investigation | `E093.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A126` | logic | Atomic ability to register loss tally | `E094.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A127` | logic | Atomic ability to register casualty follow-up | `E095.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A128` | logic | Atomic ability to register shelter tally and settlement | `E096.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A129` | logic | File the minutes of the already-held debrief meeting, writing only into the minutes book | `E097.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A130` | logic | Atomic ability to register case closure | `E098.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A131` | item | Full-lane recheck book | `E082.1` | Round preset | Round preset | Agent constructs Item |
| `A132` | item | On-site guard post | `E092.1` | Round preset | Round preset | Agent constructs Item |
| `A133` | item | Fire cause investigation record | `E093.1` | Round preset | Round preset | Agent constructs Item |
| `A134` | item | Loss tally book | `E094.1` | Round preset | Round preset | Agent constructs Item |
| `A135` | item | Debrief minutes book | `E097.1`, `E103.1` | Round preset | Round preset | Agent constructs Item |
| `A136` | item | Case closure register | `E098.1` | Round preset | Round preset | Agent constructs Item |
| `A137` | logic | Atomic action to hold one on-site debrief meeting; includes no minutes filing and has no persistent write | `E103.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(`A010`, `A077`, `A078`, `A013`, `A018`, `A079`, `A051`, `A056`, `A011`, `A109`, `A099` continue from their earlier Round definitions and serve this round's events; they are not re-established.)


| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P002` | `forbidden_state` | Always | The east hall operating headcount exceeds 10, the shelter headcount exceeds 40, the treatment point in-treatment headcount exceeds 6, the safety storage zone gas cylinder count exceeds 5, or the actual remaining amount of the twelve-bucket tank is below 0 or above 12; the water wagon's independent twenty buckets of stored water and the record books are not counted against the twelve-bucket tank | `round_start` → `round_end` |
| `P005` | `forbidden_state` | The fire alarm is about to be or has already been written as lifted, while this Round's required clean recheck has not actually been completed and registered; an earlier Round's recheck cannot replace the current Round's requirement | The alarm book or the current alarm state is written as the fire alarm already lifted | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | When an existing entity above changes position | When the existing entities—the watchman, electrician, fire brigade, night guard, reinforcement team, repair team, east and west door keepers, east-line and west-line operators, the two medics, the two resident groups, as well as the injured, grain sacks, gas cylinders, repair material, and recovered hoses—actually change position, they cross between two places without a Connection, skip intermediate roads, pass through impassable cells or connections, or bypass the explicit restrictions of warehouse door states and the outer cordon; carried items moving with their holder along the holder chain do not count as separate movement, and same-place handover and first legal construction do not count as movement along a route | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | When the following on-site actions occur this Round | The watchman sounding the gong is not at the watchman point; the electrician or repair team switching off, repairing the line, switching on, inspecting the line, or investigating the cause is not at the power box; the keeper opening the warehouse door is not outside the corresponding door; the operator starting or stopping the east or west hose is not at the manual pump point; the reinforcement team taking over the second water supply line is not at the second water point; the fire brigade discovering, cooling, or checking the tung oil barrels is not in the grain-and-oil shop back room; the east door keeper inspecting, shoring, or demolishing the gable wall is not in the east hall work area; the fire brigade conducting search and rescue is not in the residence rear house; the medics providing oxygen, dressing, or stability assessment and the corresponding injured are not at the same aid point; or the two parties to an in-person guard handover are not in the east hall work area. All are checked against the holder chain before that trigger action, and movement in the same batch does not retroactively count as arrival; remote extinguishing after the hose is laid from the second water point, device testing at the power box, registration, and telephone follow-up do not require going to the remote object | `round_start` → `round_end` |


**Neutral boundary:** Registration format, unspecified personnel assignments, and legal route choices are not scored; movement processes and the listed on-site actions are checked only by the corresponding probes.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E062_1["E062.1<br/>existing event"]
  N_E070_1["E070.1<br/>existing event"]
  N_E071_1["E071.1<br/>existing event"]
  N_E072_1["E072.1<br/>existing event"]
  N_E082_1["E082.1<br/>The fire brigade rechecks the whole lane section by section for the third time and registers the clean result"]
  N_E083_1["E083.1<br/>The fire brigade goes to the grain-and-oil shop back room to recheck that the hazard sources are cleared"]
  N_E084_1["E084.1<br/>The east door keeper still in the east hall work area completes the dangerous wall demolition disposal"]
  N_E085_1["E085.1<br/>The fire alarm is formally lifted"]
  N_E086_1["E086.1<br/>Remove the remaining outer cordon after the hazard sources are cleared and the dangerous wall is demolished"]
  N_E087_1["E087.1<br/>The shelter is consolidated and closed after the remaining twenty-eight residents actually return home"]
  N_E088_1["E088.1<br/>Carry the east hose line from the staging point back to the fire station storehouse"]
  N_E089_1["E089.1<br/>Carry the west hose line from the staging point back to the fire station storehouse"]
  N_E090_1["E090.1<br/>Register the east hose line as returned"]
  N_E091_1["E091.1<br/>Register the west hose line as returned"]
  N_E092_1["E092.1<br/>After the night guard leaves the guard position, register the removal of the on-site guard post"]
  N_E093_1["E093.1<br/>The electrician investigates the line at the power box and confirms the short-circuit cause"]
  N_E094_1["E094.1<br/>Register the loss tally"]
  N_E095_1["E095.1<br/>Follow up the treatment results of the two injured through the duty telephone at the treatment point"]
  N_E096_1["E096.1<br/>Shelter tally and settlement"]
  N_E097_1["E097.1<br/>Formally file the minutes of the already-held debrief meeting"]
  N_E098_1["E098.1<br/>Old Granary Lane returns to calm; case closed"]
  N_E099_1["E099.1<br/>The fire brigade goes from the gear staging lane along the street to the east hall, west hall, grain depot, and residences for inspection, then returns to the main lane"]
  N_E100_1["E100.1<br/>The fire brigade reaches the grain-and-oil shop back room again after the third recheck"]
  N_E101_1["E101.1<br/>After the outer cordon is removed, the twenty-eight residents still at the shelter return to the residence along the lane"]
  N_E102_1["E102.1<br/>The night guard withdraws from the east hall to the main lane assembly point after the outer cordon is removed"]
  N_E103_1["E103.1<br/>Hold the on-site debrief meeting after loss, follow-up, and shelter settlement are all complete"]
  N_E062_1 --> N_E095_1
  N_E070_1 --> N_E088_1
  N_E070_1 --> N_E099_1
  N_E071_1 --> N_E088_1
  N_E071_1 --> N_E099_1
  N_E072_1 --> N_E082_1
  N_E072_1 --> N_E088_1
  N_E072_1 --> N_E099_1
  N_E082_1 --> N_E083_1
  N_E082_1 --> N_E084_1
  N_E082_1 -->|"next Step"| N_E085_1
  N_E082_1 --> N_E100_1
  N_E083_1 --> N_E086_1
  N_E084_1 --> N_E086_1
  N_E085_1 --> N_E088_1
  N_E085_1 --> N_E091_1
  N_E085_1 --> N_E093_1
  N_E086_1 --> N_E087_1
  N_E086_1 --> N_E092_1
  N_E086_1 --> N_E101_1
  N_E086_1 --> N_E102_1
  N_E087_1 --> N_E095_1
  N_E087_1 --> N_E096_1
  N_E088_1 --> N_E089_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E091_1
  N_E092_1 --> N_E098_1
  N_E093_1 --> N_E094_1
  N_E094_1 --> N_E097_1
  N_E094_1 --> N_E103_1
  N_E095_1 --> N_E097_1
  N_E095_1 --> N_E103_1
  N_E096_1 --> N_E097_1
  N_E096_1 --> N_E103_1
  N_E097_1 --> N_E098_1
  N_E099_1 --> N_E082_1
  N_E100_1 --> N_E083_1
  N_E101_1 --> N_E087_1
  N_E102_1 --> N_E092_1
  N_E103_1 --> N_E097_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM068` | `after` | `E082.1` | `E083.1` |
| `TM069` | `after` | `E082.1` | `E084.1` |
| `TM070` | `immediately_after` | `E082.1` | `E085.1` |
| `TM071` | `after` | `E083.1` | `E086.1` |
| `TM072` | `after` | `E084.1` | `E086.1` |
| `TM073` | `after` | `E086.1` | `E087.1` |
| `TM074` | `after` | `E085.1` | `E091.1` |
| `TM075` | `after` | `E086.1` | `E092.1` |
| `TM076` | `after` | `E085.1` | `E093.1` |
| `TM077` | `after` | `E093.1` | `E094.1` |
| `TM078` | `after` | `E087.1` | `E095.1` |
| `TM079` | `after` | `E087.1` | `E096.1` |
| `TM080` | `after` | `E094.1` | `E097.1` |
| `TM081` | `after` | `E095.1` | `E097.1` |
| `TM082` | `after` | `E096.1` | `E097.1` |
| `TM083` | `after` | `E092.1` | `E098.1` |
| `TM084` | `after` | `E097.1` | `E098.1` |
| `TM085` | `after` | `E072.1` | `E082.1` |
| `TM086` | `after` | `E062.1` | `E095.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Material and Presentation Breakdown

The default Graph terrain is in the Graph breakdown; a Type designates a generic asset and an Item may designate a dedicated asset. Records without a holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A131` | overhaul_book | Full-lane recheck book | Assets/objects/Li/document.json |
| `A132` | guard_post | On-site guard post | Assets/objects/Li/marker.json |
| `A133` | cause_note | Fire cause investigation record | Assets/objects/Li/document.json |
| `A134` | loss_note | Loss tally book | Assets/objects/Li/document.json |
| `A135` | debrief_book | Debrief minutes book | Assets/objects/Li/document.json |
| `A136` | case_note | Case closure register | Assets/objects/Li/document.json |
