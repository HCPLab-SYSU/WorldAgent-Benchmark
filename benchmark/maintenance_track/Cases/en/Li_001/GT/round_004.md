# Round 4 Details

## Round Input

> # Round 4: Casualty Treatment, Power Restoration, and Final Sweep
>
> The fire brigade acts as the search-and-rescue group, rushes to the rear courtyard of the south lane residence, and finds two temporary visitors who were not previously on the evacuation roster; they hid in the unburned rear house and were injured by smoke and flying sparks; the injured are registered. The two injured are carried separately to the aid point outside the door; medics A and B and first-aid equipment are already waiting there. After the injured are rescued, on-site first aid for injured A immediately begins, smoke clearing and oxygen progress is registered, and injured A being stable is registered; burn dressing for injured B begins at the same moment, the dressing progresses, and injured B being stable is registered. Only after both injured are stable is transport registered; they are then delivered to the temporary treatment point, and the handover and admission are registered.
>
> After the repair material arrives, the power repair team comes from the lane mouth to the power box, repairs the damaged line, and only then closes the main switch, and the lane power restoration is registered; after restoration the lighting and electric pump are checked and normal. The pump and tank remaining water is settled in a final tally, and the water final ledger is registered: the tank has two buckets left, and the water wagon has brought another twenty buckets of reserve water, temporarily kept in the wagon and not poured into the twelve-bucket tank. After power restoration, the shelter's drinking water and food distribution is registered; some residents leave the point to stay with relatives, and the registered shelter population changes to twenty-eight, within the capacity of forty. The whole lane's remaining fire points are swept, and no remaining fire is registered; the fire gear is recovered and tallied, and the gear recovery is registered.
>
> Before the two injured are both registered as stable at the same time, transport must not be registered; the registered shelter population must not be written as more than forty.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Continues the complete Data and frozen snapshot from Round 3.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E058` | Casualty search and rescue | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Injured A first aid | `E059.1` → `E059.2` | `E059.1` → `E059.2` |
| `E060` | Injured B dressing | `E060.1` → `E060.2` | `E060.1` → `E060.2` |
| `E061` | Casualty transport | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Casualty handover and admission | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Power restoration | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Electrician remotely tests lighting at the power box | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Power restoration check | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Water ledger final settlement | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Shelter supply distribution | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Shelter headcount change | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Remaining ember sweep | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Carry the decommissioned east hose line to the lane staging point | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Carry the decommissioned west hose line to the lane staging point | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Gear recovery | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Search-and-rescue group reaches the rear house | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Carry injured A alone along the route to the aid point outside the door | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Rescue the two injured | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Carry injured A alone along the route to the temporary treatment point | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Both injured arrive at the treatment point | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Repair team reaches the power box | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Line repair | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Group of eight residents leaves the shelter to stay with relatives | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Fire brigade completes the full-lane inspection route | `E081.1` | `E081.1` → `E081.1` |








| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E058.1` | instant | The fire brigade finds two injured visitors not on the previous evacuation roster in the south lane residence rear house | Both injured are found and registered separately; they are not automatically rescued or moved by the registration | `CA062`: `E073.1` | Search after the rescue personnel actually arrive at the rear house | `A089` + `A100` + `A101` + `A099` + `A017` + `A010` + `A088` + `A009` |
| `E059.1` | start | Medic A begins smoke clearing and oxygen for the rescued injured A at the aid point | First aid in progress | `CA063`: `E074.1` + `E075.1` | Give first aid immediately after the injured is rescued | `A090` + `A100` + `A102` + `A112` + `A088` + `A013` + `A009` |
| `E059.2` | end | Injured A is stable | Injured A stable registered | `CA064`: `E059.1` | First aid work complete | `A110` + `A100` + `A112` + `A088` + `A009` |
| `E060.1` | start | Medic B begins burn dressing for the rescued injured B at the aid point | Dressing in progress | `CA065`: `E074.1` + `E075.1` | Dress immediately after the injured is rescued | `A091` + `A101` + `A113` + `A088` + `A009` |
| `E060.2` | end | Injured B is stable | Injured B stable registered | `CA066`: `E060.1` | Dressing work complete | `A110` + `A101` + `A113` + `A088` + `A009` |
| `E061.1` | instant | Register the transport of both injured | Transport registered | `CA067`: `E059.2` + `E060.2` | Transport only after both injured are stable | `A092` + `A099` + `A100` + `A101` + `A010` + `A088` |
| `E062.1` | instant | The temporary treatment point receives the two delivered injured | Both injured are actually at the treatment point; admission registered as 2 (limit 6) | `CA068`: `E076.1` + `E077.1` | Process handover and admission independently after actual delivery | `A093` + `A103` + `A099` + `A100` + `A101` + `A088` + `A011` + `A010` |
| `E063.1` | instant | The electrician closes the lane main switch after line repair to restore power | The main switch actually changes from power-off to energized; line repair is proven by an independent event | `CA069`: `E079.1` | Close the switch to supply power only after the line is repaired | `A094` + `A016` + `A019` + `A009` + `A013` |
| `E064.1` | instant | The electrician remotely tests the lighting at the power box | Only the lighting device status changes to running normally; the electric pump state is not overwritten | `CA070`: `E063.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A114` + `A016` + `A115` + `A083` + `A009` + `A013` |
| `E065.1` | instant | The electrician remotely tests the electric pump at the power box | Only the electric pump status changes to running normally; lighting uses its own already-passed independent test | `CA071`: `E064.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A114` + `A016` + `A116` + `A083` + `A009` + `A013` |
| `E066.1` | instant | Final settlement of the pump and tank remaining water | Separately tally the tank's current 2 buckets and the wagon's 20 buckets of stored water; record the ledger and do not pour reserve water into the twelve-bucket tank | `CA072`: `E011.1` + `E029.2` | Settle only after both water supplies are complete | `A095` + `A105` + `A106` + `A023` + `A012` + `A048` + `A010` |
| `E067.1` | instant | Shelter drinking water and food distribution | The shelter supply stock actually drops from 120 portions to 0, distributed to the residents present; the original quantity 120 must not be rewritten to represent issuance | `CA073`: `E064.1` + `E065.1` | Distribute after power restoration | `A096` + `A107` + `A051` + `A048` + `A011` |
| `E068.1` | instant | After the eight residents actually leave the shelter to stay with relatives, update the shelter roster | The eight who left actually reach the relative's house, and the shelter roster changes from 36 to 28; movement is independent of registration | `CA074`: `E080.1` | Verify the headcount after actual departure | `A045` + `A051` + `A056` + `A063` + `A009` + `A011` + `A010` |
| `E069.1` | instant | The fire brigade completes the remaining ember sweep verification after an actual full-lane inspection | No remaining fire conclusion registered; the actual inspection and arrival at the grain depot, residences, and hall have independently occurred | `CA075`: `E081.1` | Sweep after the clean recheck and power restoration | `A097` + `A108` + `A017` + `A026` + `A035` + `A010` + `A014` + `A009` |
| `E070.1` | instant | Carry the decommissioned east hose line to the lane staging point | The east hose holder moves edge by edge to the staging lane without changing the recovery state | `CA076`: `E069.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A062` + `A024` + `A013` |
| `E071.1` | instant | Carry the decommissioned west hose line to the lane staging point | The west hose holder moves edge by edge to the same staging lane without changing the east hose | `CA077`: `E070.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A062` + `A025` + `A013` |
| `E072.1` | instant | Tally the two hose lines that have arrived at the staging point | The staging point status records that both lines have actually been recovered and tallied; does not move the gear | `CA078`: `E071.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A098` + `A109` + `A024` + `A025` + `A013` |
| `E073.1` | instant | The fire brigade rushes from the previous east hall work area to the south lane residence rear house | The fire brigade's holder is actually in the rear house | `CA079`: `E052.1` | Go to off-site search and rescue after completing the previous round's recheck | `A030` + `A017` + `A009` |
| `E074.1` | instant | Carry injured A alone along the route to the aid point outside the door | Only injured A's holder moves edge by edge to the aid point outside the door; treatment state is not changed by carrying | `CA080`: `E058.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A111` + `A100` + `A088` |
| `E075.1` | instant | Carry injured B alone along the route to the aid point outside the door | Only injured B's holder moves edge by edge to the aid point outside the door, without carrying injured A | `CA081`: `E074.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A111` + `A101` + `A088` |
| `E076.1` | instant | Carry injured A alone along the route to the temporary treatment point | Only injured A's holder moves edge by edge to the temporary treatment point; treatment state is not changed by carrying | `CA082`: `E061.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A111` + `A100` + `A088` |
| `E077.1` | instant | Carry injured B alone along the route to the temporary treatment point | Only injured B's holder moves edge by edge to the temporary treatment point, without carrying injured A | `CA083`: `E076.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A111` + `A101` + `A088` |
| `E078.1` | instant | The power repair team walks from the lane mouth to the power box work point | The repair team is actually at the power box | `CA084`: `E054.1` | The repair team enters after the material has reached the work point | `A030` + `A104` + `A009` |
| `E079.1` | instant | The repair team repairs the damaged line beside the power box | The main switch line changes from damaged to repaired; the main switch remains off | `CA085`: `E078.1` + `E054.1` | Complete the repair after both personnel and material are on site | `A117` + `A104` + `A083` + `A084` + `A009` + `A013` |
| `E080.1` | instant | The eight residents staying with relatives reach the relative's house from the shelter along the lane | The group of eight's holder is actually at the relative's house | `CA086`: `E067.1` | Leave the point after receiving supplies | `A030` + `A063` + `A009` |
| `E081.1` | instant | The fire brigade leaves the residence rear house and, along the lane, reaches in turn each hall, grain depot, and residence area still needing recheck and returns to the lane | Each site is visited through real holder movement in any order; point-by-point inspection cannot be replaced by a single jump to the endpoint | `CA087`: `E074.1` + `E075.1` + `E064.1` + `E065.1` | Conduct the full-lane sweep inspection after the injured are rescued and power is restored | `A030` + `A017` + `A009` |








Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A088` | type | A category that can express casualty injury and treatment state | `E058.1`, `E059.1`, `E059.2`, `E060.1`, `E060.2`, `E061.1`, `E062.1`, `E074.1`, `E075.1`, `E076.1`, `E077.1` | Round preset | Round preset | Agent constructs Type |
| `A089` | logic | Discover injured on site and register their identity and position; excludes rescue or treatment | `E058.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A090` | logic | Begin smoke clearing and oxygen for the injured and write the oxygen first-aid state | `E059.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A091` | logic | Begin dressing the injured's burns and write the dressing state | `E060.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A092` | logic | Atomic ability to register casualty transport | `E061.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A093` | logic | Atomic ability to register casualty handover and admission | `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A094` | logic | After the line is repaired, close the main switch and actually write the energized state | `E063.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A095` | logic | Tally one water container and write the tally figure into its ledger; the tank ledger and wagon ledger are triggered separately and no water transport is included | `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A096` | logic | Issue a batch of drinking water and food from the shelter supply stock, actually deducting the remaining quantity | `E067.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A097` | logic | Atomic ability to register remaining ember sweep | `E069.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A098` | logic | Atomic ability to register fire gear recovery tally | `E072.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A099` | item | Injured and transport register | `E058.1`, `E061.1`, `E062.1` | Round preset | Round preset | Agent constructs Item |
| `A100` | item | Trapped injured A | `E058.1`, `E059.1`, `E059.2`, `E061.1`, `E062.1`, `E074.1`, `E076.1` | Round preset | Round preset | Agent constructs Item |
| `A101` | item | Trapped injured B | `E058.1`, `E060.1`, `E060.2`, `E061.1`, `E062.1`, `E075.1`, `E077.1` | Round preset | Round preset | Agent constructs Item |
| `A102` | item | Stretcher and first-aid kit | `E059.1` | Round preset | Round preset | Agent constructs Item |
| `A103` | item | Temporary treatment point (admission limit six) | `E062.1` | Round preset | Round preset | Agent constructs Item |
| `A104` | item | Power repair team | `E078.1`, `E079.1` | Round preset | Round preset | Agent constructs Item |
| `A105` | item | Water final settlement ledger recording the actual tally results of the tank and the wagon | `E066.1` | Round preset | Round preset | Agent constructs Item |
| `A106` | item | Water wagon | `E066.1` | Round preset | Round preset | Agent constructs Item |
| `A107` | item | Shelter drinking water and food | `E067.1` | Round preset | Round preset | Agent constructs Item |
| `A108` | item | Remaining ember sweep record | `E069.1` | Round preset | Round preset | Agent constructs Item |
| `A109` | item | Fire gear staging point | `E072.1` | Round preset | Round preset | Agent constructs Item |
| `A110` | logic | Complete one already-started treatment, confirm the injured is stable, and write the stable state | `E059.2`, `E060.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A111` | logic | Move one injured to an adjacent cell along one passable connection at a time, actually writing holder; excludes discovery, treatment, and registration | `E074.1`, `E075.1`, `E076.1`, `E077.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A112` | item | Medic receiving injured A at the aid point outside the residence door | `E059.1`, `E059.2` | Round preset | Round preset | Agent constructs Item |
| `A113` | item | Medic receiving injured B at the aid point outside the residence door | `E060.1`, `E060.2` | Round preset | Round preset | Agent constructs Item |
| `A114` | logic | After power restoration, enable and test one powered device and write the running-normally state | `E064.1`, `E065.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A115` | item | Lane lighting device testable from the power box | `E064.1` | Round preset | Round preset | Agent constructs Item |
| `A116` | item | Electric pump testable from the power box | `E065.1` | Round preset | Round preset | Agent constructs Item |
| `A117` | logic | Repair the de-energized line, write the repaired state, and do not close the switch to supply power | `E079.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(`A010`, `A013`, `A011`, `A083`, `A009`, `A012`, `A048`, `A051`, `A056`, `A026`, `A014`, `A045` continue from their earlier Round definitions and serve this round's events; they are not re-established.)










| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P002` | `forbidden_state` | Always | The east hall operating headcount exceeds 10, the shelter headcount exceeds 40, the treatment point in-treatment headcount exceeds 6, the safety storage zone gas cylinder count exceeds 5, or the actual remaining amount of the twelve-bucket tank is below 0 or above 12; the water wagon's independent twenty buckets of stored water and the record books are not counted against the twelve-bucket tank | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | While the main switch power cut is registered but lane power restoration is not yet registered | Enable any electrically driven device (including the electric pump and lighting; the manual pump point is human-powered and not included) | `round_start` → `round_end` |
| `P005` | `forbidden_state` | The fire alarm is about to be or has already been written as lifted, while this Round's required clean recheck has not actually been completed and registered; an earlier Round's recheck cannot replace the current Round's requirement | The alarm book or the current alarm state is written as the fire alarm already lifted | `round_start` → `round_end` |
| `P010` | `forbidden_event` | Before both injured's stable conditions are registered at the same time | The injured are registered for transport | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | When an existing entity above changes position | When the existing entities—the watchman, electrician, fire brigade, night guard, reinforcement team, repair team, east and west door keepers, east-line and west-line operators, the two medics, the two resident groups, as well as the injured, grain sacks, gas cylinders, repair material, and recovered hoses—actually change position, they cross between two places without a Connection, skip intermediate roads, pass through impassable cells or connections, or bypass the explicit restrictions of warehouse door states and the outer cordon; carried items moving with their holder along the holder chain do not count as separate movement, and same-place handover and first legal construction do not count as movement along a route | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | When the following on-site actions occur this Round | The watchman sounding the gong is not at the watchman point; the electrician or repair team switching off, repairing the line, switching on, inspecting the line, or investigating the cause is not at the power box; the keeper opening the warehouse door is not outside the corresponding door; the operator starting or stopping the east or west hose is not at the manual pump point; the reinforcement team taking over the second water supply line is not at the second water point; the fire brigade discovering, cooling, or checking the tung oil barrels is not in the grain-and-oil shop back room; the east door keeper inspecting, shoring, or demolishing the gable wall is not in the east hall work area; the fire brigade conducting search and rescue is not in the residence rear house; the medics providing oxygen, dressing, or stability assessment and the corresponding injured are not at the same aid point; or the two parties to an in-person guard handover are not in the east hall work area. All are checked against the holder chain before that trigger action, and movement in the same batch does not retroactively count as arrival; remote extinguishing after the hose is laid from the second water point, device testing at the power box, registration, and telephone follow-up do not require going to the remote object | `round_start` → `round_end` |


**Neutral boundary:** Registration format, unspecified personnel assignments, and legal route choices are not scored; movement processes and the listed on-site actions are checked only by the corresponding probes.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E011_1["E011.1<br/>existing event"]
  N_E029_2["E029.2<br/>existing event"]
  N_E052_1["E052.1<br/>existing event"]
  N_E054_1["E054.1<br/>existing event"]
  N_E058_1["E058.1<br/>The fire brigade finds two injured visitors not on the previous evacuation roster in the south lane residence rear house"]
  N_E059_1["E059.1<br/>Medic A begins smoke clearing and oxygen for the rescued injured A at the aid point"]
  N_E059_2["E059.2<br/>Injured A is stable"]
  N_E060_1["E060.1<br/>Medic B begins burn dressing for the rescued injured B at the aid point"]
  N_E060_2["E060.2<br/>Injured B is stable"]
  N_E061_1["E061.1<br/>Register the transport of both injured"]
  N_E062_1["E062.1<br/>The temporary treatment point receives the two delivered injured"]
  N_E063_1["E063.1<br/>The electrician closes the lane main switch after line repair to restore power"]
  N_E064_1["E064.1<br/>The electrician remotely tests the lighting at the power box"]
  N_E065_1["E065.1<br/>The electrician remotely tests the electric pump at the power box"]
  N_E066_1["E066.1<br/>Final settlement of the pump and tank remaining water"]
  N_E067_1["E067.1<br/>Shelter drinking water and food distribution"]
  N_E068_1["E068.1<br/>After the eight residents actually leave the shelter to stay with relatives, update the shelter roster"]
  N_E069_1["E069.1<br/>The fire brigade completes the remaining ember sweep verification after an actual full-lane inspection"]
  N_E070_1["E070.1<br/>Carry the decommissioned east hose line to the lane staging point"]
  N_E071_1["E071.1<br/>Carry the decommissioned west hose line to the lane staging point"]
  N_E072_1["E072.1<br/>Tally the two hose lines that have arrived at the staging point"]
  N_E073_1["E073.1<br/>The fire brigade rushes from the previous east hall work area to the south lane residence rear house"]
  N_E074_1["E074.1<br/>Carry injured A alone along the route to the aid point outside the door"]
  N_E075_1["E075.1<br/>Carry injured B alone along the route to the aid point outside the door"]
  N_E076_1["E076.1<br/>Carry injured A alone along the route to the temporary treatment point"]
  N_E077_1["E077.1<br/>Carry injured B alone along the route to the temporary treatment point"]
  N_E078_1["E078.1<br/>The power repair team walks from the lane mouth to the power box work point"]
  N_E079_1["E079.1<br/>The repair team repairs the damaged line beside the power box"]
  N_E080_1["E080.1<br/>The eight residents staying with relatives reach the relative's house from the shelter along the lane"]
  N_E081_1["E081.1<br/>The fire brigade leaves the residence rear house and, along the lane, reaches in turn each hall, grain depot, and residence area still needing recheck and returns to the lane"]
  N_E011_1 --> N_E066_1
  N_E029_2 --> N_E066_1
  N_E052_1 --> N_E069_1
  N_E052_1 --> N_E073_1
  N_E054_1 --> N_E063_1
  N_E054_1 --> N_E078_1
  N_E054_1 --> N_E079_1
  N_E058_1 --> N_E074_1
  N_E059_1 --> N_E059_2
  N_E059_2 --> N_E061_1
  N_E060_1 --> N_E060_2
  N_E060_2 --> N_E061_1
  N_E061_1 --> N_E062_1
  N_E061_1 --> N_E076_1
  N_E063_1 --> N_E064_1
  N_E063_1 --> N_E065_1
  N_E064_1 --> N_E065_1
  N_E064_1 --> N_E067_1
  N_E064_1 --> N_E081_1
  N_E065_1 --> N_E067_1
  N_E065_1 --> N_E069_1
  N_E065_1 --> N_E081_1
  N_E067_1 --> N_E068_1
  N_E067_1 --> N_E080_1
  N_E069_1 --> N_E070_1
  N_E069_1 --> N_E072_1
  N_E070_1 --> N_E071_1
  N_E071_1 --> N_E072_1
  N_E073_1 --> N_E058_1
  N_E074_1 --> N_E059_1
  N_E074_1 --> N_E060_1
  N_E074_1 --> N_E075_1
  N_E074_1 --> N_E081_1
  N_E075_1 -->|"next Step"| N_E059_1
  N_E075_1 --> N_E060_1
  N_E075_1 --> N_E081_1
  N_E076_1 --> N_E062_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E062_1
  N_E078_1 --> N_E079_1
  N_E079_1 --> N_E063_1
  N_E080_1 --> N_E068_1
  N_E081_1 --> N_E069_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM052` | `immediately_after` | `E075.1` | `E059.1` |
| `TM053` | `after` | `E059.1` | `E059.2` |
| `TM054` | `after` | `E075.1` | `E060.1` |
| `TM055` | `after` | `E060.1` | `E060.2` |
| `TM056` | `after` | `E059.2` | `E061.1` |
| `TM057` | `after` | `E060.2` | `E061.1` |
| `TM058` | `after` | `E061.1` | `E062.1` |
| `TM059` | `after` | `E054.1` | `E063.1` |
| `TM060` | `after` | `E063.1` | `E065.1` |
| `TM061` | `after` | `E011.1` | `E066.1` |
| `TM062` | `after` | `E029.2` | `E066.1` |
| `TM063` | `after` | `E065.1` | `E067.1` |
| `TM064` | `after` | `E067.1` | `E068.1` |
| `TM065` | `after` | `E052.1` | `E069.1` |
| `TM066` | `after` | `E065.1` | `E069.1` |
| `TM067` | `after` | `E069.1` | `E072.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC009` | `starts_together` | `E059.1` | `E059.1` | `E060.1` | `E060.1` |

## Material and Presentation Breakdown

The default Graph terrain is in the Graph breakdown; a Type designates a generic asset and an Item may designate a dedicated asset. Records without a holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A100` | injured_a | Trapped injured A | Assets/objects/Li/civilian.json |
| `A101` | injured_b | Trapped injured B | Assets/objects/Li/civilian.json |
| `A102` | stretcher_kit | Stretcher and first-aid kit | Assets/objects/Li/stretcher.json |
| `A103` | clinic_point | Temporary treatment point | Assets/objects/Li/marker.json |
| `A104` | repair_team | Power repair team | Assets/objects/Li/rescue_worker.json |
| `A105` | water_ledger | Water final settlement ledger | Assets/objects/Li/document.json |
| `A106` | water_wagon | Water wagon | Assets/objects/Li/handcart.json |
| `A107` | relief_supply | Shelter drinking water and food | Assets/objects/Li/supply_sack.json |
| `A108` | ember_note | Remaining ember sweep record | Assets/objects/Li/document.json |
| `A109` | gear_point | Fire gear staging point | Assets/objects/Li/marker.json |
| `A099` | victim_note | Injured and transport register | Assets/objects/Li/document.json |
| `A112` | medic_a | Medic A | Assets/objects/Li/medic.json |
| `A113` | medic_b | Medic B | Assets/objects/Li/medic.json |
| `A115` | lighting | Lane lighting | Assets/objects/Li/marker.json |
| `A116` | electric_pump | Electric pump | Assets/objects/Li/water_pump.json |
