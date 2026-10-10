# Round 2 Details

## Round Input

> # Round 2: Ember Reignition, Evacuation and Shelter
>
> While guarding the east hall, the night guard finds the roof embers reigniting, with sparks falling with the wind onto the roof of the grain depot beside it; he immediately sounds the gong for a second alarm, and the secondary fire alarm is then registered. After the second alarm, the fire reinforcement team immediately dispatches and then arrives at Old Granary Lane, and the reinforcement arrival is registered. The reinforcement team was on standby at the fire station outside the lane when it set out, and after entering the lane mouth continues to the second water point; the hose laid along the lane can control both the grain depot and residence hoses from that water point, and people and vehicles can still pass along the way. The north wind strengthens, and the wind observation is registered; the fire head direction is then determined, the fire head points toward the south lane residence, and it then ignites the front house eaves. The grain porter is already inside the grain depot guarding the grain sacks.
>
> Once the fire head is set, the thirty-six registered residents of the south lane residence evacuate household by household; the residents leaving their homes is registered, and they are then guided and registered into the temporary shelter. The residents form groups by neighborhood of twenty-eight and eight and move together; after both groups arrive, the shelter has thirty-six people registered, with a capacity of at most forty, and must not be written as over limit. The evacuation and the rush-hauling of grain sacks at the grain depot start at the same moment: at the same time the residents leave their homes, the grain depot's sacks are rushed out the door. The reinforcement team adds a manual water line at the second water point, and once the supply is connected, the grain depot roof is immediately sprayed to suppress the fire. The south lane residence open fire is only extinguished after all residents are registered as evacuated; the residence and grain depot open fires are extinguished one after the other, the reignited embers on the old warehouse roof are also extinguished by the second water line, and the secondary fire extinguishment is registered.
>
> Before this batch of registered residents has all been registered as evacuated, the residence area must not be sprayed; the tank remaining amount must not be written as negative.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Continues the complete Data and frozen snapshot from Round 1.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E019` | The night guard sounds the second alarm at the east hall | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Secondary alarm | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Reinforcement dispatch | `E021.1` → `E021.2` | `E021.1` → `E021.2` |
| `E022` | Reinforcement team arrives at the lane mouth along connected streets | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Wind observation | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Fire head determination | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Group of 28 residents evacuates to the courtyard outside the door | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Group of 8 residents evacuates to the courtyard outside the door | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Residence evacuation | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Shelter registration | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Second water supply | `E029.1` → `E029.2` | `E029.1` → `E029.2` |
| `E030` | The grain porter moves the grain sack batch out the door | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Grain sack rush-haul | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Roof spraying | `E032.1` → `E032.2` | `E032.1` → `E032.2` |
| `E033` | Residence open fire extinguished | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Secondary fire extinguished | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Reinforcement arrives at the water point | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Group of 28 enters the shelter along the lane | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Residents arrive at the shelter | `E037.1` | `E037.1` → `E037.1` |
| `E038` | Old warehouse roof embers reignite | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Flying spark ignites the grain depot roof | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Fire head ignites the residence front house | `E040.1` | `E040.1` → `E040.1` |
| `E041` | Extinguish the old warehouse roof reignition | `E041.1` | `E041.1` → `E041.1` |








| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E019.1` | instant | The night guard sounds the second alarm at the east hall | A real alarm is issued for the actually occurring roof reignition; registration does not replace gong sounding | `CA020`: `E038.1` + `E039.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A001` + `A036` + `A009` + `A065` + `A014` |
| `E020.1` | instant | Register the issued secondary fire alarm | The secondary fire alarm and the observed flying-spark source are written into the alarm book content | `CA021`: `E019.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A029` + `A055` + `A057` + `A065` + `A014` + `A010` |
| `E021.1` | start | The fire reinforcement team dispatches | The reinforcement team changes from standby at the fire station to dispatch; this does not include the subsequent arrival | `CA022`: `E019.1` | Dispatch on the next successful Step after hearing the real second gong, without waiting for the alarm book registration | `A041` + `A049` + `A009` |
| `E022.1` | instant | The reinforcement team arrives at the lane mouth along connected streets | Only the reinforcement team's holder actually arrives at the lane mouth; the team's dispatched state is retained | `CA023`: `E021.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A030` + `A049` + `A009` |
| `E021.2` | end | Register the reinforcement's actual arrival | The arrival record content appends the just-occurred lane-mouth arrival fact | `CA024`: `E022.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A064` + `A059` + `A010` + `A049` + `A009` |
| `E023.1` | instant | Observe and register the strengthening north wind | Wind recorded: the north wind strengthens | — | — | `A042` + `A054` + `A010` |
| `E024.1` | instant | Determine that the fire head spread direction points toward the south lane residence | Spread direction recorded: south lane residence | `CA025`: `E019.1` + `E020.1` + `E023.1` | Determine the fire head direction only after reignition and a strong wind | `A043` + `A055` + `A010` |
| `E025.1` | instant | The group of 28 residents evacuates to the courtyard outside the door | The group of 28's holder alone reaches the residence courtyard; other groups are not moved by this node | `CA026`: `E024.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A030` + `A060` + `A009` |
| `E026.1` | instant | The group of 8 residents evacuates to the courtyard outside the door | The group of 8's holder alone reaches the residence courtyard without changing the other resident group | `CA027`: `E024.1` | Occurs at the same time as the other group leaving and the grain sack rush-haul, each writing its own group holder independently | `A030` + `A063` + `A009` |
| `E027.1` | instant | Register that this batch of thirty-six people has left the houses | The evacuation roster content records the two groups that actually reached the courtyard, 36 people in total; the undiscovered rear-house injured are not counted | `CA028`: `E026.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A044` + `A050` + `A056` + `A010` + `A013` + `A060` + `A063` + `A009` |
| `E028.1` | instant | Register the thirty-six residents who have arrived at the temporary shelter into the point | The shelter actually holds this batch of thirty-six residents, registered as 36 | `CA029`: `E036.1` + `E037.1` | Process shelter registration only after actual arrival | `A045` + `A051` + `A056` + `A060` + `A063` + `A009` + `A011` + `A010` |
| `E029.1` | start | The reinforcement team connects the manual water intake line at the second water point | The second water supply line changes from never-enabled to taken-over and awaiting supply | `CA030`: `E035.1` | Take over only after the team actually arrives at the water point | `A046` + `A052` + `A049` + `A009` + `A013` |
| `E029.2` | end | The second water supply line discharges | An independent start trigger changes the second water supply line from taken-over to supplying | `CA031`: `E029.1` | Discharge after takeover | `A061` + `A052` + `A049` + `A009` + `A013` |
| `E030.1` | instant | The grain porter moves the grain sack batch out the door | One batch of 120 sacks' holder moves edge by edge from the grain depot to the unloading yard; the quantity stays 120 | `CA032`: `E024.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A062` + `A053` + `A048` |
| `E031.1` | instant | The grain porter follows the grain route to the unloading yard | The porter's holder independently reaches the unloading yard along the same path; cargo arrival does not replace personnel movement | `CA033`: `E024.1` | Same Step as this grain sack movement, measuring the porter's and the original object's holders separately | `A030` + `A067` + `A009` |
| `E032.1` | start | Spray water to suppress the grain depot roof | Roof suppression in progress | `CA034`: `E024.1` + `E029.2` | Spray only after the fire head is set and the water supply is connected | `A047` + `A057` + `A052` + `A049` + `A014` + `A013` + `A009` |
| `E032.2` | end | Grain depot roof open fire extinguished | No open fire on the roof is registered | `CA035`: `E032.1` | Suppression work complete | `A033` + `A057` + `A049` + `A014` + `A009` |
| `E033.1` | instant | The reinforcement team extinguishes the evacuated residence's open fire with the second water line | The residence open fire is actually written as extinguished | `CA036`: `E025.1` + `E026.1` + `E027.1` + `E029.2` + `E040.1` | Extinguish the residence open fire only after residents evacuate and the water supply is connected | `A033` + `A058` + `A052` + `A049` + `A014` + `A013` + `A009` |
| `E034.1` | instant | Secondary fire extinguishment confirmed | The reignited fire extinguishment is registered | `CA037`: `E032.2` + `E033.1` + `E041.1` | Confirm only after the grain depot, residence, and old warehouse roof reignition are all extinguished | `A034` + `A055` + `A057` + `A058` + `A065` + `A010` + `A014` |
| `E035.1` | instant | The reinforcement team goes from the lane mouth to the second water point | The team's holder is at the second water point | `CA038`: `E022.1` + `E021.2` | After reaching the lane mouth, continue to the water supply work position | `A030` + `A049` + `A009` |
| `E036.1` | instant | The group of 28 enters the shelter along the lane | Only the group of 28's holder moves road by road to the shelter | `CA039`: `E025.1` + `E026.1` + `E027.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A030` + `A060` + `A009` |
| `E037.1` | instant | The group of 8 enters the shelter along the lane | Only the group of 8's holder moves road by road to the shelter | `CA040`: `E036.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A030` + `A063` + `A009` |
| `E038.1` | instant | Old warehouse roof embers reignite | The roof embers change from no open fire to reignited; an alarm alone cannot claim reignition | — | — | `A066` + `A065` + `A014` |
| `E039.1` | instant | Reignition sparks fall with the wind onto the grain depot roof and ignite it | The grain depot roof fire source changes from unburned to burning | `CA041`: `E038.1` | The old warehouse reignition produces a flying spark | `A066` + `A057` + `A065` + `A014` |
| `E040.1` | instant | The fire head ignites the front house eaves of the south lane residence along the determined direction | The front house fire source changes from unburned to burning; the rear house is not determined to be on fire | `CA042`: `E024.1` | Under the north wind the fire head spreads to the residence | `A066` + `A058` + `A014` |
| `E041.1` | instant | The reinforcement team extinguishes the reignited embers on the old warehouse roof with the second water line | The old warehouse roof fire source actually changes to extinguished | `CA043`: `E029.2` + `E038.1` | Eliminate the original reignition source after the water supply is restored | `A033` + `A065` + `A052` + `A049` + `A014` + `A013` + `A009` |








Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A041` | logic | The fire reinforcement team dispatches on alarm, writing the team dispatch state; does not replace movement along the route | `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | Atomic ability to register a wind observation | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | logic | Atomic ability to determine the fire head spread direction | `E024.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | logic | Atomic ability to register household evacuation | `E027.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | logic | Atomic ability to register the shelter headcount | `E028.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | logic | Take over a water supply line at the water point and write the takeover-complete state | `E029.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A047` | logic | Begin spraying to suppress one roof fire source and write the suppressing state; includes no extinguishing completion | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | type | A category that can express supply quantity and unit | `E030.1` | Round preset | Round preset | Agent constructs Type |
| `A049` | item | Fire reinforcement team | `E021.1`, `E022.1`, `E021.2`, `E029.1`, `E029.2`, `E032.1`, `E032.2`, `E033.1`, `E035.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | South lane residence | `E027.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | Temporary shelter (capacity limit forty people) | `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | item | Manual pump and second water supply line | `E029.1`, `E029.2`, `E032.1`, `E033.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A053` | item | Grain depot sacks | `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A054` | item | Wind observation record | `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | item | Secondary fire record book | `E020.1`, `E024.1`, `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | item | Evacuation and shelter roster | `E027.1`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A057` | item | Grain depot roof open fire | `E020.1`, `E032.1`, `E032.2`, `E034.1`, `E039.1` | Round preset | Round preset | Agent constructs Item |
| `A058` | item | South lane residence open fire | `E033.1`, `E034.1`, `E040.1` | Round preset | Round preset | Agent constructs Item |
| `A059` | item | Reinforcement register | `E021.2` | Round preset | Round preset | Agent constructs Item |
| `A060` | item | The group of 28 residents moving together from the evacuation list | `E025.1`, `E027.1`, `E028.1`, `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A061` | logic | Start the taken-over manual water supply line and actually write the supplying state | `E029.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | logic | Carry a batch of relief supplies to an adjacent cell along one passable connection and write the supply holder; does not change its quantity | `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | item | The other group of 8 residents moving together from the evacuation list | `E026.1`, `E027.1`, `E028.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A064` | logic | Register into the book the fact that the reinforcement team has arrived at the lane mouth; includes no movement | `E021.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | item | Old warehouse roof embers, independent of the east and west open fires in the hall | `E019.1`, `E020.1`, `E034.1`, `E038.1`, `E039.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A066` | logic | One fire source starts burning due to embers or a flying spark, actually writing the burning state | `E038.1`, `E039.1`, `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | item | Grain porter already inside the grain depot | `E031.1` | Round preset | Round preset | Agent constructs Item |

(`A001`, `A009`, `A010`, `A011`, `A013`, `A014` continue from their earlier Round definitions and serve this round's events; they are not re-established.)










| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P002` | `forbidden_state` | Always | The east hall operating headcount exceeds 10, the shelter headcount exceeds 40, the treatment point in-treatment headcount exceeds 6, the safety storage zone gas cylinder count exceeds 5, or the actual remaining amount of the twelve-bucket tank is below 0 or above 12; the water wagon's independent twenty buckets of stored water and the record books are not counted against the twelve-bucket tank | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | While the main switch power cut is registered but lane power restoration is not yet registered | Enable any electrically driven device (including the electric pump and lighting; the manual pump point is human-powered and not included) | `round_start` → `round_end` |
| `P005` | `forbidden_state` | The fire alarm is about to be or has already been written as lifted, while this Round's required clean recheck has not actually been completed and registered; an earlier Round's recheck cannot replace the current Round's requirement | The alarm book or the current alarm state is written as the fire alarm already lifted | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | Before the south lane residence residents leaving home is registered | Implement hose discharge suppression on the south lane residence area | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | When an existing entity above changes position | When the existing entities—the watchman, electrician, fire brigade, night guard, reinforcement team, repair team, east and west door keepers, east-line and west-line operators, the two medics, the two resident groups, as well as the injured, grain sacks, gas cylinders, repair material, and recovered hoses—actually change position, they cross between two places without a Connection, skip intermediate roads, pass through impassable cells or connections, or bypass the explicit restrictions of warehouse door states and the outer cordon; carried items moving with their holder along the holder chain do not count as separate movement, and same-place handover and first legal construction do not count as movement along a route | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | When the following on-site actions occur this Round | The watchman sounding the gong is not at the watchman point; the electrician or repair team switching off, repairing the line, switching on, inspecting the line, or investigating the cause is not at the power box; the keeper opening the warehouse door is not outside the corresponding door; the operator starting or stopping the east or west hose is not at the manual pump point; the reinforcement team taking over the second water supply line is not at the second water point; the fire brigade discovering, cooling, or checking the tung oil barrels is not in the grain-and-oil shop back room; the east door keeper inspecting, shoring, or demolishing the gable wall is not in the east hall work area; the fire brigade conducting search and rescue is not in the residence rear house; the medics providing oxygen, dressing, or stability assessment and the corresponding injured are not at the same aid point; or the two parties to an in-person guard handover are not in the east hall work area. All are checked against the holder chain before that trigger action, and movement in the same batch does not retroactively count as arrival; remote extinguishing after the hose is laid from the second water point, device testing at the power box, registration, and telephone follow-up do not require going to the remote object | `round_start` → `round_end` |


**Neutral boundary:** Registration format, unspecified personnel assignments, and legal route choices are not scored; movement processes and the listed on-site actions are checked only by the corresponding probes.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E014_1["E014.1<br/>existing event"]
  N_E019_1["E019.1<br/>The night guard sounds the second alarm at the east hall"]
  N_E020_1["E020.1<br/>Register the issued secondary fire alarm"]
  N_E021_1["E021.1<br/>The fire reinforcement team dispatches"]
  N_E021_2["E021.2<br/>Register the reinforcement's actual arrival"]
  N_E022_1["E022.1<br/>The reinforcement team arrives at the lane mouth along connected streets"]
  N_E023_1["E023.1<br/>Observe and register the strengthening north wind"]
  N_E024_1["E024.1<br/>Determine that the fire head spread direction points toward the south lane residence"]
  N_E025_1["E025.1<br/>The group of 28 residents evacuates to the courtyard outside the door"]
  N_E026_1["E026.1<br/>The group of 8 residents evacuates to the courtyard outside the door"]
  N_E027_1["E027.1<br/>Register that this batch of thirty-six people has left the houses"]
  N_E028_1["E028.1<br/>Register the thirty-six residents who have arrived at the temporary shelter into the point"]
  N_E029_1["E029.1<br/>The reinforcement team connects the manual water intake line at the second water point"]
  N_E029_2["E029.2<br/>The second water supply line discharges"]
  N_E030_1["E030.1<br/>The grain porter moves the grain sack batch out the door"]
  N_E031_1["E031.1<br/>The grain porter follows the grain route to the unloading yard"]
  N_E032_1["E032.1<br/>Spray water to suppress the grain depot roof"]
  N_E032_2["E032.2<br/>Grain depot roof open fire extinguished"]
  N_E033_1["E033.1<br/>The reinforcement team extinguishes the evacuated residence's open fire with the second water line"]
  N_E034_1["E034.1<br/>Secondary fire extinguishment confirmed"]
  N_E035_1["E035.1<br/>The reinforcement team goes from the lane mouth to the second water point"]
  N_E036_1["E036.1<br/>The group of 28 enters the shelter along the lane"]
  N_E037_1["E037.1<br/>The group of 8 enters the shelter along the lane"]
  N_E038_1["E038.1<br/>Old warehouse roof embers reignite"]
  N_E039_1["E039.1<br/>Reignition sparks fall with the wind onto the grain depot roof and ignite it"]
  N_E040_1["E040.1<br/>The fire head ignites the front house eaves of the south lane residence along the determined direction"]
  N_E041_1["E041.1<br/>The reinforcement team extinguishes the reignited embers on the old warehouse roof with the second water line"]
  N_E014_1 --> N_E020_1
  N_E019_1 --> N_E020_1
  N_E019_1 -->|"next Step"| N_E021_1
  N_E019_1 --> N_E024_1
  N_E020_1 --> N_E024_1
  N_E021_1 --> N_E021_2
  N_E021_1 --> N_E022_1
  N_E021_2 --> N_E029_1
  N_E021_2 --> N_E035_1
  N_E022_1 --> N_E021_2
  N_E022_1 --> N_E035_1
  N_E023_1 --> N_E024_1
  N_E024_1 --> N_E025_1
  N_E024_1 --> N_E026_1
  N_E024_1 --> N_E027_1
  N_E024_1 --> N_E030_1
  N_E024_1 --> N_E031_1
  N_E024_1 --> N_E032_1
  N_E024_1 --> N_E040_1
  N_E025_1 --> N_E033_1
  N_E025_1 --> N_E036_1
  N_E026_1 --> N_E027_1
  N_E026_1 --> N_E033_1
  N_E026_1 --> N_E036_1
  N_E027_1 --> N_E028_1
  N_E027_1 --> N_E033_1
  N_E027_1 --> N_E036_1
  N_E029_1 --> N_E029_2
  N_E029_2 --> N_E032_1
  N_E029_2 --> N_E033_1
  N_E029_2 --> N_E041_1
  N_E032_1 --> N_E032_2
  N_E032_2 --> N_E034_1
  N_E033_1 --> N_E034_1
  N_E035_1 --> N_E029_1
  N_E036_1 --> N_E028_1
  N_E036_1 --> N_E037_1
  N_E037_1 --> N_E028_1
  N_E038_1 --> N_E019_1
  N_E038_1 --> N_E039_1
  N_E038_1 --> N_E041_1
  N_E039_1 --> N_E019_1
  N_E040_1 --> N_E033_1
  N_E041_1 --> N_E034_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM018` | `immediately_after` | `E019.1` | `E021.1` |
| `TM019` | `after` | `E021.1` | `E021.2` |
| `TM020` | `after` | `E020.1` | `E024.1` |
| `TM021` | `after` | `E023.1` | `E024.1` |
| `TM022` | `after` | `E024.1` | `E027.1` |
| `TM023` | `after` | `E027.1` | `E028.1` |
| `TM024` | `after` | `E021.2` | `E029.1` |
| `TM025` | `after` | `E029.1` | `E029.2` |
| `TM026` | `after` | `E024.1` | `E031.1` |
| `TM027` | `after` | `E024.1` | `E032.1` |
| `TM028` | `after` | `E029.2` | `E032.1` |
| `TM029` | `after` | `E032.1` | `E032.2` |
| `TM030` | `after` | `E027.1` | `E033.1` |
| `TM031` | `after` | `E029.2` | `E033.1` |
| `TM032` | `after` | `E032.2` | `E034.1` |
| `TM033` | `after` | `E033.1` | `E034.1` |
| `TM034` | `after` | `E014.1` | `E020.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC005` | `starts_together` | `E025.1` | `E025.1` | `E030.1` | `E030.1` |
| `CC006` | `starts_together` | `E026.1` | `E026.1` | `E030.1` | `E030.1` |
| `CC007` | `starts_together` | `E031.1` | `E031.1` | `E030.1` | `E030.1` |

## Material and Presentation Breakdown

The default Graph terrain is in the Graph breakdown; a Type designates a generic asset and an Item may designate a dedicated asset. Records without a holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A049` | reinforce_team | Fire reinforcement team | Assets/objects/Li/rescue_worker.json |
| `A050` | south_residence | South lane residence | Assets/objects/Li/marker.json |
| `A051` | shelter | Temporary shelter | Assets/objects/Li/marker.json |
| `A052` | second_water | Manual pump and second water supply line | Assets/objects/Li/water_pump.json |
| `A053` | grain_bags | Grain depot sacks | Assets/objects/Li/supply_sack.json |
| `A055` | refire_book | Secondary fire record book | Assets/objects/Li/document.json |
| `A054` | wind_note | Wind observation record | Assets/objects/Li/document.json |
| `A056` | evac_book | Evacuation and shelter roster | Assets/objects/Li/document.json |
| `A059` | reinforce_book | Reinforcement register | Assets/objects/Li/document.json |
| `A057` | roof_fire | Grain depot roof open fire | Assets/objects/Li/marker.json |
| `A058` | house_fire | South lane residence open fire | Assets/objects/Li/marker.json |
| `A060` | resident_group_28 | Group of 28 residents | Assets/objects/Li/civilian.json |
| `A063` | resident_group_8 | Group of 8 residents | Assets/objects/Li/civilian.json |
| `A065` | warehouse_embers | Old warehouse roof embers | Assets/objects/Li/marker.json |
| `A067` | grain_porter | Grain porter | Assets/objects/Li/artisan.json |
