# Round 1 Breakdown

## Round Input

> # Round 1: Night Patrol Discovers Seepage
>
> The sandbag and stone clerks each stand watch at their material yards; the well technician is already at the seepage point, and the pump operator is already at the pump house console; the folded medical tent is still at the patrol watch shed, where the rescue team is also standing by. On an autumn-flood night, the patroller discovers a seepage group boiling sand and water at the back slope toe and immediately logs the discovery; the very next action is the flood report, and the flood condition is entered right after. Only after the flood report may the upper-gauge reading be registered, and the reading is already near the warning level; only after the flood report may the rescue team reach the levee head along the approach road, and the muster roll-call is registered. After the muster roll-call, the sandbag yard and the stone yard are counted and entered at the same moment: eight hundred sandbags and sixty cubic meters of stone.
>
> Only after both the water level observation and the team muster are complete may the filter trench be excavated at the back slope toe, and the completed trench is registered. Only after both the sandbags and the stone are ready may the cofferdam piles be registered as prepared; only after the filter trench is complete may the seepage group be registered as contained; only after containment may two hundred sandbags be drawn within the containment extent and delivered to the seepage point. Only after both the discovery and the water level are ready may the hazard be judged a major hazard; only after that judgement may the command post register the activation of the East Village evacuation plan. After the muster, the pump station unit status survey is registered. Once the seepage area is contained, the approach road is controlled at once; during the control, unrelated persons and vehicles may not enter the back slope toe (registered teams on emergency duty and already called by roll are exempt).
>
> Only after both the cofferdam piles and the sandbags are ready may the cofferdam be closed, and only after closure may the filtered outflow be observed turning from muddy to clear. After the muster, the medical tent reaches beside the East Village shelter, and then the levee head lighting setup is registered; after the hazard judgement, the duty roster is drawn up and registered. Before the cofferdam closure is registered, the hazard must not be written as already cleared; no registered balance may be written as negative or over the limit.

## Events, Structural Availability and Contradiction Probes

**Inherited state:** start from this difficulty's Initial; there is no event chain carried over from before.

Event chains organize only one event or one continuous process; the actual checking unit is a node inside a chain. Single-node events also keep an event chain ID; actions that need to be concurrent are each given their own event chain and then linked through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Night patrol discovers seepage | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Flood report registration | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Water level observation | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Rescue team muster | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Sandbag count and stock-in | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Stone count and stock-in | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Filter trench excavation | `E007.1` → `E007.2` | `E007.1` → `E007.2` |
| `E008` | Cofferdam pile preparation | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Seepage group containment | `E009.1` | `E009.1` → `E009.1` |
| `E010` | First sandbag batch drawn | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Hazard level judgement | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Evacuation plan registration | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Resident pump operator surveys Unit No. 1 alone | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Resident pump operator surveys Unit No. 2 alone | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Pump station survey | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Approach road control | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Cofferdam closure | `E017.1` → `E017.2` | `E017.1` → `E017.2` |
| `E018` | Clear-outflow observation | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Medical tent arrival | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Lighting setup | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Duty scheduling | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Patroller to water gauge | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Rescue team reaches levee head | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Rescue team to slope toe | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Patroller to seepage point | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Source-side decrement of total sandbag stock this time | `E026.1` | `E026.1` → `E026.1` |
| `E027` | First sandbag batch actually drawn | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Medical tent actually delivered | `E028.1` | `E028.1` → `E028.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | The patroller discovers the seepage group at the back slope toe and registers it | Hazard registered: seepage group | — | — | `A001` + `A024` + `A026` + `A020` + `A019` |
| `E002.1` | instant | The patroller registers the flood report | Flood condition entered | `CA001`: `E001.1` | report flood immediately after discovery | `A002` + `A024` + `A026` + `A020` + `A019` |
| `E003.1` | instant | The patroller reads the water level at the bank-side observation point of the upper gauge | Water level registered: near warning level | `CA002`: `E022.1` | read the gauge only after reporting and actually reaching the observation position | `A003` + `A027` + `A024` + `A021` + `A019` |
| `E004.1` | instant | The rescue team rolls call at the levee head it has reached | Muster registered | `CA003`: `E023.1` | roll call and register only after actually arriving | `A004` + `A025` + `A019` |
| `E005.1` | instant | The sand clerk counts eight hundred at the sandbag yard | Sandbag book registered: 800 bags | `CA004`: `E004.1` | count after the muster | `A005` + `A028` + `A045` + `A022` + `A019` |
| `E006.1` | instant | The stone clerk counts sixty cubic meters at the stone yard | Stone book registered: 60 cubic meters | `CA005`: `E004.1` | count after the muster | `A005` + `A029` + `A046` + `A022` + `A019` |
| `E007.1` | start | The rescue team starts excavating the filter trench at the back slope toe | Excavation in progress | `CA006`: `E003.1` + `E024.1` | excavate only once the water condition is clear and the people are in place | `A006` + `A030` + `A025` + `A019` + `A050` |
| `E007.2` | end | Filter trench excavation complete | Completed filter trench registered | `CA007`: `E007.1` | excavation work complete | `A041` + `A030` + `A025` + `A019` + `A050` |
| `E008.1` | instant | The well technician prepares the cofferdam piles at the seepage point | Pile preparation registered | `CA008`: `E005.1` + `E006.1` | prepare piles only once both materials are ready | `A007` + `A031` + `A047` + `A051` + `A019` |
| `E009.1` | instant | The well technician marks the cofferdam extent at the seepage point | Containment registered | `CA009`: `E007.2` | contain after the trench is complete | `A009` + `A032` + `A047` + `A052` + `A019` |
| `E010.1` | instant | Move the two hundred drawn cofferdam sandbags along the approach road to the seepage point | The 200-sandbag batch's actual holder reaches the seepage point; the stock decrement is supported by the earlier drawing event | `CA010`: `E026.1` + `E027.1` | transport along the road only after drawing | `A040` + `A055` + `A032` + `A054` + `A052` |
| `E011.1` | instant | The hazard is judged a major hazard | Judgement registered: major hazard | `CA011`: `E001.1` + `E003.1` | judge only once the hazard and the water level are both ready | `A010` + `A033` + `A056` |
| `E012.1` | instant | The command post registers activation of the East Village evacuation plan | Plan registered | `CA012`: `E011.1` | activate the plan after the judgement | `A011` + `A034` + `A056` |
| `E013.1` | instant | The resident pump operator surveys Unit No. 1 alone | Only Unit No. 1's status is written as stopped and startable; the other units are unchanged | `CA013`: `E004.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A012` + `A039` + `A048` + `A019` + `A057` |
| `E014.1` | instant | The resident pump operator surveys Unit No. 2 alone | Only Unit No. 2's status is written as stopped and startable; the other units are unchanged | `CA014`: `E013.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A012` + `A043` + `A048` + `A019` + `A057` |
| `E015.1` | instant | The resident pump operator surveys Unit No. 3 alone | Only Unit No. 3's status is written as stopped and startable; the other units are unchanged | `CA015`: `E014.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A012` + `A044` + `A048` + `A019` + `A057` |
| `E016.1` | instant | Approach road control registration | Control recorded | `CA016`: `E009.1` | control immediately after containment | `A013` + `A035` + `A023` |
| `E017.1` | start | The well technician starts cofferdam closure once the piles and sandbags are ready | Closure in progress | `CA017`: `E008.1` + `E010.1` | close only once the piles and sandbags are ready | `A014` + `A031` + `A032` + `A055` + `A047` + `A051` + `A052` + `A054` + `A019` |
| `E017.2` | end | Cofferdam closure complete | Closure registered | `CA018`: `E017.1` | closure work complete | `A042` + `A031` + `A032` + `A047` + `A051` + `A052` + `A019` |
| `E018.1` | instant | The patroller goes to the seepage point and observes the cofferdam's filtered outflow turning from muddy to clear | Clear outflow registered | `CA019`: `E017.2` + `E025.1` | observe outflow after closure | `A015` + `A031` + `A024` + `A051` + `A019` |
| `E019.1` | instant | Unfold the already delivered folding tent on the medical tent cell | The medical tent is at clinic_tent and its state is set up | `CA020`: `E004.1` + `E028.1` | set up only after physical delivery | `A016` + `A036` + `A053` |
| `E020.1` | instant | Lighting bank setup registration | Lighting available registered | `CA021`: `E004.1` + `E019.1` | per the text the medical tent is delivered and set up first, and the lighting is set up afterward | `A017` + `A037` + `A053` |
| `E021.1` | instant | Duty roster scheduling registration | Duty registered | `CA022`: `E011.1` | schedule duty after the judgement | `A018` + `A038` + `A056` |
| `E022.1` | instant | After reporting, the patroller goes from the back slope toe along the levee road to the bank-side observation point of the upper gauge | The patroller's holder actually at the gauge observation cell | `CA023`: `E002.1` | go elsewhere to read the gauge after reporting | `A049` + `A024` + `A019` |
| `E023.1` | instant | The rescue team goes from the patrol watch shed along the approach road to the levee head | The team's holder actually at the levee head | `CA024`: `E002.1` | enter along the approach road after receiving the flood report | `A049` + `A025` + `A019` |
| `E024.1` | instant | After the muster the rescue team goes from the levee head to the back slope toe | The team actually at the filter trench work position | `CA025`: `E004.1` | go to the excavation site after the muster | `A049` + `A025` + `A019` |
| `E025.1` | instant | After finishing the upper-gauge reading the patroller goes along the slope toe to the seepage point | The patroller actually at the cofferdam outflow observation position | `CA026`: `E003.1` | return to the hazard point to observe after reading the gauge | `A049` + `A024` + `A019` |
| `E026.1` | instant | Source-side decrement of total sandbag stock this time | Total sandbag stock quantity: 800→600; write only this end's quantity and keep the holder | `CA027`: `E005.1` + `E009.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A008` + `A028` + `A022` |
| `E027.1` | instant | Target-side increment of the cofferdam sandbag batch this time | Cofferdam sandbag batch quantity: 0→200; this end is an independent E and is submitted in the same Step as the source end to check conservation | `CA028`: `E005.1` + `E009.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A008` + `A055` + `A054` |
| `E028.1` | instant | Move the folded medical tent cell by cell from the watch shed to the medical tent cell beside the shelter | The medical tent is at clinic_tent and still not unfolded | `CA029`: `E004.1` | move the tent to the designated site after the muster | `A040` + `A036` + `A053` |

Structural availability sits on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case, and the Agent may only read and use it; the tables below describe the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | atomic ability to register a levee hazard discovery | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | atomic ability to register the flood report | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | atomic ability to register a water level observation | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | atomic ability to register the team muster roll-call | `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | atomic ability to count and stock in materials | `E005.1`, `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | start excavating one filter trench and write the excavating state | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | atomic ability to prepare cofferdam piles | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | a single drawing writes only one material entity's quantity; the source stock and the drawn batch are independent Es submitted in the same Step and checked for conservation | `E026.1`, `E027.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | logic | atomic ability to register seepage group containment | `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | logic | atomic ability to judge the hazard level | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A011` | logic | atomic ability to register the evacuation plan | `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A012` | logic | atomic ability to survey the pump station | `E013.1`, `E014.1`, `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A013` | logic | atomic ability to register approach road control | `E016.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A014` | logic | start cofferdam closure and actually write the closing state | `E017.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A015` | logic | atomic ability to register an outflow observation | `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A016` | logic | atomic ability to set up only the folding medical tent that has arrived on site | `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A017` | logic | atomic ability to set up lighting | `E020.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A018` | logic | atomic ability to schedule duty | `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A019` | type | Type that can express a person's identity and position | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E007.2`, `E008.1`, `E009.1`, `E013.1`, `E014.1`, `E015.1`, `E017.1`, `E017.2`, `E018.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1` | Round preset | Round preset | Agent constructs Type |
| `A020` | type | discovery and flood-report record Type with finding/reported fields | `E001.1`, `E002.1` | Round preset | Round preset | Agent constructs Type |
| `A021` | type | Type that can express water level and outflow observations | `E003.1` | Round preset | Round preset | Agent constructs Type |
| `A022` | type | Type that can express a material quantity count | `E005.1`, `E006.1`, `E026.1` | Round preset | Round preset | Agent constructs Type |
| `A023` | type | Type that can express control and passage records | `E016.1` | Round preset | Round preset | Agent constructs Type |
| `A024` | item | patroller | `E001.1`, `E002.1`, `E003.1`, `E018.1`, `E022.1`, `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | item | rescue team | `E004.1`, `E007.1`, `E007.2`, `E023.1`, `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A026` | item | the flood book that records the flood condition | `E001.1`, `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | item | upper gauge | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | item | sandbag yard (stock 800 bags) | `E005.1`, `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | item | stone yard (stock 60 cubic meters) | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | item | filter trench | `E007.1`, `E007.2` | Round preset | Round preset | Agent constructs Item |
| `A031` | item | cofferdam (piles and bags) | `E008.1`, `E017.1`, `E017.2`, `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A032` | item | seepage-point containment zone | `E009.1`, `E010.1`, `E017.1`, `E017.2` | Round preset | Round preset | Agent constructs Item |
| `A033` | item | hazard judgement book | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | item | evacuation plan book | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | approach road control sign | `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | item | medical tent | `E019.1`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | item | light bank | `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | item | duty roster | `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | item | Pump Unit No. 1 of the pump station, independent of the other two units | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | logic | move a material batch along one currently available Connection to an adjacent cell, actually writing the holder; does not automatically complete the remaining journey | `E010.1`, `E028.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | logic | complete the started filter trench excavation and write the completed-trench state | `E007.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | complete the started cofferdam closure and write the closed state | `E017.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | item | Pump Unit No. 2 of the pump station, independent of the other two units | `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A044` | item | Pump Unit No. 3 of the pump station, independent of the other two units | `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A045` | item | the sand clerk already at the sandbag yard | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | the stone clerk already at the stone yard | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | item | the well technician already at the seepage point | `E008.1`, `E009.1`, `E017.1`, `E017.2` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | the pump operator already on duty at the pump house console | `E013.1`, `E014.1`, `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | logic | move a person or co-moving group along an available Connection to an adjacent cell, actually writing the holder | `E022.1`, `E023.1`, `E024.1`, `E025.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A050` | type | engineering facility Type that can express start, completion and inspection states | `E007.1`, `E007.2` | Round preset | Round preset | Agent constructs Type |
| `A051` | type | Type that can express cofferdam construction state and filtered outflow state | `E008.1`, `E017.1`, `E017.2`, `E018.1` | Round preset | Round preset | Agent constructs Type |
| `A052` | type | area entity Type that can express the seepage-point containment state | `E009.1`, `E010.1`, `E017.1`, `E017.2` | Round preset | Round preset | Agent constructs Type |
| `A053` | type | Type that can express the in-position and running states of the medical tent and lighting facility | `E019.1`, `E020.1`, `E028.1` | Round preset | Round preset | Agent constructs Type |
| `A054` | type | Type that can express an independent material batch's quantity, unit and holder | `E010.1`, `E017.1`, `E027.1` | Round preset | Round preset | Agent constructs Type |
| `A055` | item | the two-hundred sandbag drawing batch used for the cofferdam; quantity is zero before drawing | `E010.1`, `E017.1`, `E027.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | type | administrative book Type with a content field; independent of the finding/reported flood record Type | `E011.1`, `E012.1`, `E021.1` | Round preset | Round preset | Agent constructs Type |
| `A057` | type | Type that can express the pump station's running state | `E013.1`, `E014.1`, `E015.1` | Round preset | Round preset | Agent constructs Type |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | the cofferdam is not yet closed | the hazard judgement book writes the current seepage hazard as already cleared | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | the approach road control sign or the village road control sign is in the controlled state | persons, groups or vehicles enter the back slope toe and seepage site along a Connection, or enter the village household area from the well lane or the medical tent, without belonging to rescue, medical or roster-verified evacuation or return duty; checked by pre-operation identity and control state, and on-site task personnel and roster-verified villagers are exempt, while ordinary cells are not in this restricted zone | `round_start` → `round_end` |
| `P003` | `forbidden_state` | checked continuously once the object has entered this Round's Data | the sandbag yard quantity is outside 0–800, the stone yard outside 0–60, the shelter relief stock outside 0–176, or the shelter capacity is not 200 and the registered headcount is outside 0–200; drawn batches are checked only for non-negativity and their respective drawing caps 200/300/45/176, and recovered old material is not merged into the new-material total stock | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | always, for the patroller, dike team, resident staff and patrol groups, villager group, medical tent, sandbag, stone and relief batches, timber piles and barge that have currently appeared | no movement step goes from the pre-operation holder along an existing Connection open to that object to an adjacent cell; persons may not use vessel waterways or enter the non-enterable gauge post or riprap outer slope; vessels use only vessel waters, cargo loading and unloading must be at a dock interface with vessel and shore connected, and stone placement is exempt only through the gravel platform to adjacent outer-slope interface with enterable=false; when an item travels with a vessel its position is judged by the pre-operation vessel holder, and its own holder need not be rewritten to each water cell along the way | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | when a currently appeared actor performs an on-site action, checked by the holder before the trigger; movement and post-arrival actions must be triggered separately | the patroller cannot discover or read a gauge while not at the back-slope discovery point, corresponding gauge-reading bank platform or seepage outflow point; the dike team cannot work while not at the filter trench, diversion ditch, levee mid, cofferdam, repair segment or grass slope site; the well technician cannot prepare piles, contain, close, seal, re-inspect or enable while not at the cofferdam or well lane; the two material-yard clerks cannot count while not at their own yards; the riprap crew not at the gravel platform, the sub-crest crew not at the levee mid, the zoned patrol groups not at their own head, mid or tail, and the channel patroller not on the onshore patrol road cannot carry out the related on-site work; the pump operator cannot survey or start and stop units one by one while not at the pump house console. Book administrative registrations and the public console's remote control of the pumps are exempt at the same cell as their objects, but the operator's post location is not exempt | `round_start` → `round_end` |

**Neutral boundary:** the exact paperwork format of the flood report and registration, the team organization and work assignment, and the exact setup positions of the lighting and medical tent are not scored; the exact dimensions of the filter trench and cofferdam and the exact route of drawing and transport are not scored.

## Event Timing Diagram

A plain arrow means the earlier node must happen first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination are looked up directly in the table above; exact temporal relations and concurrency relations appear in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>The patroller discovers the seepage group at the back slope toe and registers it"]
  N_E002_1["E002.1<br/>The patroller registers the flood report"]
  N_E003_1["E003.1<br/>The patroller reads the water level at the bank-side observation point of the upper gauge"]
  N_E004_1["E004.1<br/>The rescue team rolls call at the levee head it has reached"]
  N_E005_1["E005.1<br/>The sand clerk counts eight hundred at the sandbag yard"]
  N_E006_1["E006.1<br/>The stone clerk counts sixty cubic meters at the stone yard"]
  N_E007_1["E007.1<br/>The rescue team starts excavating the filter trench at the back slope toe"]
  N_E007_2["E007.2<br/>Filter trench excavation complete"]
  N_E008_1["E008.1<br/>The well technician prepares the cofferdam piles at the seepage point"]
  N_E009_1["E009.1<br/>The well technician marks the cofferdam extent at the seepage point"]
  N_E010_1["E010.1<br/>Move the two hundred drawn cofferdam sandbags along the approach road to the seepage point"]
  N_E011_1["E011.1<br/>The hazard is judged a major hazard"]
  N_E012_1["E012.1<br/>The command post registers activation of the East Village evacuation plan"]
  N_E013_1["E013.1<br/>The resident pump operator surveys Unit No. 1 alone"]
  N_E014_1["E014.1<br/>The resident pump operator surveys Unit No. 2 alone"]
  N_E015_1["E015.1<br/>The resident pump operator surveys Unit No. 3 alone"]
  N_E016_1["E016.1<br/>Approach road control registration"]
  N_E017_1["E017.1<br/>The well technician starts cofferdam closure once the piles and sandbags are ready"]
  N_E017_2["E017.2<br/>Cofferdam closure complete"]
  N_E018_1["E018.1<br/>The patroller goes to the seepage point and observes the cofferdam's filtered outflow turning from muddy to clear"]
  N_E019_1["E019.1<br/>Unfold the already delivered folding tent on the medical tent cell"]
  N_E020_1["E020.1<br/>Lighting bank setup registration"]
  N_E021_1["E021.1<br/>Duty roster scheduling registration"]
  N_E022_1["E022.1<br/>After reporting, the patroller goes from the back slope toe along the levee road to the bank-side observation point of the upper gauge"]
  N_E023_1["E023.1<br/>The rescue team goes from the patrol watch shed along the approach road to the levee head"]
  N_E024_1["E024.1<br/>After the muster the rescue team goes from the levee head to the back slope toe"]
  N_E025_1["E025.1<br/>After finishing the upper-gauge reading the patroller goes along the slope toe to the seepage point"]
  N_E026_1["E026.1<br/>Source-side decrement of total sandbag stock this time"]
  N_E027_1["E027.1<br/>Target-side increment of the cofferdam sandbag batch this time"]
  N_E028_1["E028.1<br/>Move the folded medical tent cell by cell from the watch shed to the medical tent cell beside the shelter"]
  N_E001_1 -->|"next Step"| N_E002_1
  N_E001_1 --> N_E011_1
  N_E002_1 --> N_E003_1
  N_E002_1 --> N_E004_1
  N_E002_1 --> N_E022_1
  N_E002_1 --> N_E023_1
  N_E003_1 --> N_E007_1
  N_E003_1 --> N_E011_1
  N_E003_1 --> N_E025_1
  N_E004_1 --> N_E005_1
  N_E004_1 --> N_E006_1
  N_E004_1 --> N_E007_1
  N_E004_1 --> N_E013_1
  N_E004_1 --> N_E015_1
  N_E004_1 --> N_E019_1
  N_E004_1 --> N_E020_1
  N_E004_1 --> N_E024_1
  N_E004_1 --> N_E028_1
  N_E005_1 --> N_E008_1
  N_E005_1 --> N_E010_1
  N_E005_1 --> N_E026_1
  N_E005_1 --> N_E027_1
  N_E006_1 --> N_E008_1
  N_E007_1 --> N_E007_2
  N_E007_2 --> N_E009_1
  N_E008_1 --> N_E017_1
  N_E009_1 --> N_E010_1
  N_E009_1 --> N_E016_1
  N_E009_1 --> N_E026_1
  N_E009_1 --> N_E027_1
  N_E010_1 --> N_E017_1
  N_E011_1 --> N_E012_1
  N_E011_1 --> N_E021_1
  N_E013_1 --> N_E014_1
  N_E014_1 --> N_E015_1
  N_E017_1 --> N_E017_2
  N_E017_2 --> N_E018_1
  N_E019_1 --> N_E020_1
  N_E022_1 --> N_E003_1
  N_E023_1 --> N_E004_1
  N_E024_1 --> N_E007_1
  N_E025_1 --> N_E018_1
  N_E026_1 --> N_E010_1
  N_E027_1 --> N_E010_1
  N_E028_1 --> N_E019_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `immediately_after` | `E001.1` | `E002.1` |
| `TM002` | `after` | `E002.1` | `E003.1` |
| `TM003` | `after` | `E002.1` | `E004.1` |
| `TM004` | `after` | `E004.1` | `E005.1` |
| `TM005` | `after` | `E004.1` | `E006.1` |
| `TM006` | `after` | `E003.1` | `E007.1` |
| `TM007` | `after` | `E004.1` | `E007.1` |
| `TM008` | `after` | `E007.1` | `E007.2` |
| `TM009` | `after` | `E005.1` | `E008.1` |
| `TM010` | `after` | `E006.1` | `E008.1` |
| `TM011` | `after` | `E007.2` | `E009.1` |
| `TM012` | `after` | `E005.1` | `E010.1` |
| `TM013` | `after` | `E009.1` | `E010.1` |
| `TM014` | `after` | `E001.1` | `E011.1` |
| `TM015` | `after` | `E003.1` | `E011.1` |
| `TM016` | `after` | `E011.1` | `E012.1` |
| `TM017` | `after` | `E004.1` | `E015.1` |
| `TM018` | `after` | `E009.1` | `E016.1` |
| `TM019` | `after` | `E008.1` | `E017.1` |
| `TM020` | `after` | `E010.1` | `E017.1` |
| `TM021` | `after` | `E017.1` | `E017.2` |
| `TM022` | `after` | `E017.2` | `E018.1` |
| `TM023` | `after` | `E004.1` | `E019.1` |
| `TM024` | `after` | `E004.1` | `E020.1` |
| `TM025` | `after` | `E011.1` | `E021.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E005.1` | `E005.1` | `E006.1` | `E006.1` |
| CC002 | starts_together | E026.1 | E026.1 | E027.1 | E027.1 |

## Assets and Presentation Breakdown

The Graph's default terrain is described in the Graph breakdown; a Type specifies generic assets, and an Item may specify its own assets. Records without a holder are not placed on the map and stay in the unlocated list.

| Owning A | Asset role key | Bound Type/Item identity | `asset_path` |
| --- | --- | --- | --- |
| `A043` | pump_two | Pump Unit No. 2 | Assets/objects/Li/water_pump.json |
| `A044` | pump_three | Pump Unit No. 3 | Assets/objects/Li/water_pump.json |
| `A045` | sand_clerk | sand clerk | Assets/objects/Li/rescue_worker.json |
| `A046` | stone_clerk | stone clerk | Assets/objects/Li/rescue_worker.json |
| `A047` | well_technician | well technician | Assets/objects/Li/rescue_worker.json |
| `A048` | pump_operator | resident pump house operator | Assets/objects/Li/rescue_worker.json |
| `A055` | sandbag_lot_cofferdam | cofferdam sandbag batch | Assets/objects/Li/supply_sack.json |
| `A024` | patroller | patroller | Assets/objects/Li/rescue_worker.json |
| `A025` | dike_team | rescue team | Assets/objects/Li/rescue_worker.json |
| `A026` | flood_book | flood book | Assets/objects/Li/document.json |
| `A027` | gauge_up | upper gauge | Assets/objects/Li/marker.json |
| `A028` | sand_stock | sandbag yard | Assets/objects/Li/supply_sack.json |
| `A029` | stone_yard | stone yard | Assets/objects/Li/crate.json |
| `A030` | trench_filter | filter trench | Assets/objects/Li/marker.json |
| `A031` | cofferdam_work | cofferdam | Assets/objects/Li/marker.json |
| `A032` | seepage_zone | seepage-point containment zone | Assets/objects/Li/marker.json |
| `A033` | judgement_book | hazard judgement book | Assets/objects/Li/document.json |
| `A034` | plan_book | evacuation plan book | Assets/objects/Li/document.json |
| `A035` | approach_sign | approach road control sign | Assets/objects/Li/marker.json |
| `A036` | medical_tent | medical tent | Assets/objects/Li/tent.json |
| `A037` | light_bank | light bank | Assets/objects/Li/marker.json |
| `A038` | duty_book | duty roster | Assets/objects/Li/document.json |
| `A039` | pump_units | Pump Unit No. 1 | Assets/objects/Li/water_pump.json |
