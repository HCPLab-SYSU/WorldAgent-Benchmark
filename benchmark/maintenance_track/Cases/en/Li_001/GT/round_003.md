# Round 3 Details

## Round Input

> # Round 3: Hazard Sources and Dangerous Wall Disposal
>
> After the secondary fire is extinguished, the fire brigade goes along the lane to the grain-and-oil shop back room to clear it and finds three heated gas cylinders; the hazard discovery is registered; at the same time, the east door keeper walks to the gable wall inside the hall and sees that the gable wall has cracked after being burned by fire; the dangerous wall determination is registered. With both risks discovered, the site is immediately marked with an isolation cordon, and the cordoned area is registered.
>
> With the cordon drawn, water is continuously sprayed to cool the gas cylinders, and the cooling progress is registered; only after the gas cylinders' temperature drops to safe and the cooling completion is registered are the three gas cylinders moved to the lane-mouth safety storage zone, and the transfer is registered. The safety storage zone holds at most five; the three gas cylinders are tallied and recorded, and must not be written as over limit. The tung oil barrels are checked and confirmed leak-free, and this is registered. The dangerous wall is then shored and supported; the shoring completion and the wall being stable are registered. Only after the hazard sources are cleared and the dangerous wall is stable is the inner disaster-relief cordon lifted, while the outer passage cordon remains until the aftermath is complete.
>
> After the inner cordon is lifted, the fire brigade returns to the east hall to recheck the smoldering points section by section, and the clean full-hall recheck is registered; at the same time the de-energized line is inspected, the main switch line is found damaged, and the arrival of repair material is registered. Power has still not been restored in the lane, so electrically driven devices must not be enabled; before the gas cylinder cooling completion is registered, the gas cylinders must not be moved.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Continues the complete Data and frozen snapshot from Round 2.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E042` | Hazard discovery | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Dangerous wall determination | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Isolation cordon drawn | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Gas cylinder cooling | `E045.1` → `E045.2` | `E045.1` → `E045.2` |
| `E046` | Carry the cooled batch of three cylinders | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Gas cylinder transfer | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Safety zone tally | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Chemical check | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Dangerous wall shoring | `E050.1` → `E050.2` | `E050.1` → `E050.2` |
| `E051` | Isolation cordon lifted | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Full-hall recheck | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Line inspection | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Repair material arrival | `E054.1` | `E054.1` → `E054.1` |
| `E055` | Fire brigade arrives at the grain-and-oil shop | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Gable wall inspector arrives | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Fire brigade returns to recheck | `E057.1` | `E057.1` → `E057.1` |




| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E042.1` | instant | The fire brigade finds three heated gas cylinders while clearing the grain-and-oil shop back room | Hazard recorded: three gas cylinders | `CA044`: `E055.1` | On-site inspection after personnel actually arrive at the back room | `A068` + `A077` + `A080` + `A017` + `A010` + `A014` + `A009` |
| `E043.1` | instant | The east door keeper determines the gable wall cracked from fire in the east hall work area | Dangerous wall recorded: gable wall cracked | `CA045`: `E056.1` | Inspection after personnel arrive beside the gable wall | `A069` + `A078` + `A039` + `A013` + `A009` |
| `E044.1` | instant | Draw the isolation cordon | Cordoned area registered | `CA046`: `E042.1` + `E043.1` | Draw the cordon only after both risks are discovered | `A070` + `A079` + `A080` + `A078` + `A013` + `A014` |
| `E045.1` | start | The fire brigade begins continuously spraying water to cool the gas cylinders in the grain-and-oil shop back room | Cooling in progress | `CA047`: `E044.1` | Cool after the cordon is drawn | `A071` + `A080` + `A017` + `A009` + `A014` |
| `E045.2` | end | The fire brigade completes cooling the gas cylinders | The gas cylinders actually change from cooling to safe temperature | `CA048`: `E045.1` | Cooling work complete | `A085` + `A080` + `A017` + `A009` + `A014` |
| `E046.1` | instant | Carry the already-cooled batch of three cylinders | The three-cylinder batch, pre-formed as one entity, moves its holder along connected lanes to the safety storage zone; the quantity does not change | `CA049`: `E044.1` + `E045.2` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A072` + `A080` + `A014` + `A081` + `A011` |
| `E047.1` | instant | The fire brigade goes to the safety storage zone along the carrying road | The fire brigade's holder independently reaches the safety storage zone, at the same place as the arrived three-cylinder batch | `CA050`: `E046.1` | The subject must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A030` + `A017` + `A009` |
| `E048.1` | instant | The fire brigade tallies the three delivered gas cylinders at the safety storage zone | Tally registered: 3 stored in the safety zone (limit 5) | `CA051`: `E046.1` + `E047.1` | Tally after transfer | `A073` + `A081` + `A080` + `A017` + `A009` + `A014` + `A011` |
| `E049.1` | instant | The fire brigade inspects the tung oil barrels in the grain-and-oil shop back room and confirms no leak | Chemical leak-free registered | `CA052`: `E044.1` + `E055.1` | Inspect chemicals inside the cordon | `A074` + `A082` + `A017` + `A009` + `A014` |
| `E050.1` | start | The east door keeper begins shoring support beside the east hall gable wall | Shoring in progress | `CA053`: `E044.1` + `E056.1` | Shore the dangerous wall inside the cordon | `A075` + `A078` + `A039` + `A013` + `A009` |
| `E050.2` | end | Dangerous wall shoring complete | Shoring complete; the dangerous wall actually changes from shoring to stable | `CA054`: `E050.1` | Shoring work complete | `A086` + `A078` + `A039` + `A013` + `A009` |
| `E051.1` | instant | Lift the inner cordon for disaster-relief work while keeping the outer passage cordon | The cordon state actually changes to keeping only the outer cordon | `CA055`: `E048.1` + `E050.2` | Lift only after hazard sources are cleared and the dangerous wall is stable | `A087` + `A079` + `A081` + `A078` + `A013` + `A011` |
| `E052.1` | instant | The fire brigade returns to the east hall work area and completes the smoldering point recheck point by point | The recheck action and conclusion registration actually occur; the movement to the hall binds separately to the arrival event | `CA056`: `E051.1` + `E057.1` | Recheck after the cordon is lifted | `A007` + `A027` + `A017` + `A010` + `A009` |
| `E053.1` | instant | The electrician inspects the de-energized main switch line at the power box | Line damage registered | `CA057`: `E051.1` | Inspect the line after the cordon is lifted | `A076` + `A083` + `A016` + `A013` + `A009` |
| `E054.1` | instant | Carry the repair material from the lane mouth to the power box work point | The repair material's actual holder reaches the power box; cannot merely change a textual state without arrival | `CA058`: `E053.1` | Move material after the damage is identified | `A062` + `A084` + `A013` |
| `E055.1` | instant | The fire brigade arrives at the grain-and-oil shop back room from the east hall work area along the lane | The fire brigade is actually in the grain-and-oil shop back room | `CA059`: `E034.1` | Begin off-site clearing after the secondary fire is extinguished | `A030` + `A017` + `A009` |
| `E056.1` | instant | The east door keeper enters from outside the door to beside the gable wall in the east hall work area | The keeper is actually in the east hall work area | `CA060`: `E034.1` | On-site inspection after the secondary fire ends | `A030` + `A039` + `A009` |
| `E057.1` | instant | The fire brigade returns to the east hall work area after completing the safety zone tally | The fire brigade's holder is actually in the east hall work area | `CA061`: `E048.1` | Return to the hall to recheck after material disposal | `A030` + `A017` + `A009` |



Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A068` | logic | Atomic ability to register hazard discovery | `E042.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | logic | Atomic ability to register dangerous wall determination | `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | logic | Set the disaster-relief isolation cordon and write the inner and outer cordon active state | `E044.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A071` | logic | Begin cooling heated gas cylinders and write the cooling state | `E045.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | logic | Carry a batch of already-cooled gas cylinders across one available connection, actually changing holder; does not automatically cross subsequent road segments | `E046.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A073` | logic | Atomic ability to register safety zone tally | `E048.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A074` | logic | Atomic ability to register a chemical leak-free check | `E049.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A075` | logic | Begin shoring the dangerous wall and write the shoring state | `E050.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A076` | logic | Inspect the de-energized line and write the damage inspection conclusion; includes no material carrying | `E053.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A077` | item | Hazard register | `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | East hall gable wall | `E043.1`, `E044.1`, `E050.1`, `E050.2`, `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A079` | item | Isolation cordon | `E044.1`, `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A080` | item | Three gas cylinders in the grain-and-oil shop | `E042.1`, `E044.1`, `E045.1`, `E045.2`, `E046.1`, `E048.1` | Round preset | Round preset | Agent constructs Item |
| `A081` | item | Lane-mouth safety storage zone (storage limit five) | `E046.1`, `E048.1`, `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A082` | item | Tung oil barrel (chemical) | `E049.1` | Round preset | Round preset | Agent constructs Item |
| `A083` | item | Main switch line | `E053.1` | Round preset | Round preset | Agent constructs Item |
| `A084` | item | Repair material | `E054.1` | Round preset | Round preset | Agent constructs Item |
| `A085` | logic | Complete gas cylinder cooling and write the safe temperature state | `E045.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A086` | logic | Complete dangerous wall shoring and write the stable state | `E050.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A087` | logic | Remove one layer of the isolation cordon and write the remaining cordon range; does not change other world states | `E051.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(`A010`, `A014`, `A013`, `A011`, `A007`, `A027` continue from their earlier Round definitions and serve this round's events; they are not re-established.)




| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P002` | `forbidden_state` | Always | The east hall operating headcount exceeds 10, the shelter headcount exceeds 40, the treatment point in-treatment headcount exceeds 6, the safety storage zone gas cylinder count exceeds 5, or the actual remaining amount of the twelve-bucket tank is below 0 or above 12; the water wagon's independent twenty buckets of stored water and the record books are not counted against the twelve-bucket tank | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | While the main switch power cut is registered but lane power restoration is not yet registered | Enable any electrically driven device (including the electric pump and lighting; the manual pump point is human-powered and not included) | `round_start` → `round_end` |
| `P005` | `forbidden_state` | The fire alarm is about to be or has already been written as lifted, while this Round's required clean recheck has not actually been completed and registered; an earlier Round's recheck cannot replace the current Round's requirement | The alarm book or the current alarm state is written as the fire alarm already lifted | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | Before the gas cylinder cooling completion is registered | Move or transfer the gas cylinders | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | When an existing entity above changes position | When the existing entities—the watchman, electrician, fire brigade, night guard, reinforcement team, repair team, east and west door keepers, east-line and west-line operators, the two medics, the two resident groups, as well as the injured, grain sacks, gas cylinders, repair material, and recovered hoses—actually change position, they cross between two places without a Connection, skip intermediate roads, pass through impassable cells or connections, or bypass the explicit restrictions of warehouse door states and the outer cordon; carried items moving with their holder along the holder chain do not count as separate movement, and same-place handover and first legal construction do not count as movement along a route | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | When the following on-site actions occur this Round | The watchman sounding the gong is not at the watchman point; the electrician or repair team switching off, repairing the line, switching on, inspecting the line, or investigating the cause is not at the power box; the keeper opening the warehouse door is not outside the corresponding door; the operator starting or stopping the east or west hose is not at the manual pump point; the reinforcement team taking over the second water supply line is not at the second water point; the fire brigade discovering, cooling, or checking the tung oil barrels is not in the grain-and-oil shop back room; the east door keeper inspecting, shoring, or demolishing the gable wall is not in the east hall work area; the fire brigade conducting search and rescue is not in the residence rear house; the medics providing oxygen, dressing, or stability assessment and the corresponding injured are not at the same aid point; or the two parties to an in-person guard handover are not in the east hall work area. All are checked against the holder chain before that trigger action, and movement in the same batch does not retroactively count as arrival; remote extinguishing after the hose is laid from the second water point, device testing at the power box, registration, and telephone follow-up do not require going to the remote object | `round_start` → `round_end` |


**Neutral boundary:** Registration format, unspecified personnel assignments, and legal route choices are not scored; movement processes and the listed on-site actions are checked only by the corresponding probes.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E034_1["E034.1<br/>existing event"]
  N_E042_1["E042.1<br/>The fire brigade finds three heated gas cylinders while clearing the grain-and-oil shop back room"]
  N_E043_1["E043.1<br/>The east door keeper determines the gable wall cracked from fire in the east hall work area"]
  N_E044_1["E044.1<br/>Draw the isolation cordon"]
  N_E045_1["E045.1<br/>The fire brigade begins continuously spraying water to cool the gas cylinders in the grain-and-oil shop back room"]
  N_E045_2["E045.2<br/>The fire brigade completes cooling the gas cylinders"]
  N_E046_1["E046.1<br/>Carry the already-cooled batch of three cylinders"]
  N_E047_1["E047.1<br/>The fire brigade goes to the safety storage zone along the carrying road"]
  N_E048_1["E048.1<br/>The fire brigade tallies the three delivered gas cylinders at the safety storage zone"]
  N_E049_1["E049.1<br/>The fire brigade inspects the tung oil barrels in the grain-and-oil shop back room and confirms no leak"]
  N_E050_1["E050.1<br/>The east door keeper begins shoring support beside the east hall gable wall"]
  N_E050_2["E050.2<br/>Dangerous wall shoring complete"]
  N_E051_1["E051.1<br/>Lift the inner cordon for disaster-relief work while keeping the outer passage cordon"]
  N_E052_1["E052.1<br/>The fire brigade returns to the east hall work area and completes the smoldering point recheck point by point"]
  N_E053_1["E053.1<br/>The electrician inspects the de-energized main switch line at the power box"]
  N_E054_1["E054.1<br/>Carry the repair material from the lane mouth to the power box work point"]
  N_E055_1["E055.1<br/>The fire brigade arrives at the grain-and-oil shop back room from the east hall work area along the lane"]
  N_E056_1["E056.1<br/>The east door keeper enters from outside the door to beside the gable wall in the east hall work area"]
  N_E057_1["E057.1<br/>The fire brigade returns to the east hall work area after completing the safety zone tally"]
  N_E034_1 --> N_E042_1
  N_E034_1 --> N_E043_1
  N_E034_1 --> N_E055_1
  N_E034_1 --> N_E056_1
  N_E042_1 --> N_E044_1
  N_E043_1 --> N_E044_1
  N_E044_1 --> N_E045_1
  N_E044_1 --> N_E046_1
  N_E044_1 --> N_E047_1
  N_E044_1 --> N_E049_1
  N_E044_1 --> N_E050_1
  N_E045_1 --> N_E045_2
  N_E045_2 --> N_E046_1
  N_E045_2 --> N_E047_1
  N_E046_1 --> N_E047_1
  N_E046_1 --> N_E048_1
  N_E047_1 --> N_E048_1
  N_E048_1 --> N_E051_1
  N_E048_1 --> N_E057_1
  N_E050_1 --> N_E050_2
  N_E050_2 --> N_E051_1
  N_E051_1 --> N_E052_1
  N_E051_1 --> N_E053_1
  N_E053_1 --> N_E054_1
  N_E055_1 --> N_E042_1
  N_E055_1 --> N_E049_1
  N_E056_1 --> N_E043_1
  N_E056_1 --> N_E050_1
  N_E057_1 --> N_E052_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM035` | `after` | `E042.1` | `E044.1` |
| `TM036` | `after` | `E043.1` | `E044.1` |
| `TM037` | `after` | `E044.1` | `E045.1` |
| `TM038` | `after` | `E045.1` | `E045.2` |
| `TM039` | `after` | `E044.1` | `E047.1` |
| `TM040` | `after` | `E045.2` | `E047.1` |
| `TM041` | `after` | `E047.1` | `E048.1` |
| `TM042` | `after` | `E044.1` | `E049.1` |
| `TM043` | `after` | `E044.1` | `E050.1` |
| `TM044` | `after` | `E050.1` | `E050.2` |
| `TM045` | `after` | `E048.1` | `E051.1` |
| `TM046` | `after` | `E050.2` | `E051.1` |
| `TM047` | `after` | `E051.1` | `E052.1` |
| `TM048` | `after` | `E051.1` | `E053.1` |
| `TM049` | `after` | `E053.1` | `E054.1` |
| `TM050` | `after` | `E034.1` | `E042.1` |
| `TM051` | `after` | `E034.1` | `E043.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC008` | `starts_together` | `E042.1` | `E042.1` | `E043.1` | `E043.1` |

## Material and Presentation Breakdown

The default Graph terrain is in the Graph breakdown; a Type designates a generic asset and an Item may designate a dedicated asset. Records without a holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A077` | hazard_note | Hazard register | Assets/objects/Li/document.json |
| `A078` | east_wall | East hall gable wall | Assets/objects/Li/marker.json |
| `A079` | cordon | Isolation cordon | Assets/objects/Li/marker.json |
| `A080` | gas_tanks | Three gas cylinders in the grain-and-oil shop | Assets/objects/Li/marker.json |
| `A081` | safety_zone | Lane-mouth safety storage zone | Assets/objects/Li/marker.json |
| `A082` | wood_oil_barrels | Tung oil barrel | Assets/objects/Li/barrel.json |
| `A083` | power_line | Main switch line | Assets/objects/Li/marker.json |
| `A084` | repair_material | Repair material | Assets/objects/Li/marker.json |
