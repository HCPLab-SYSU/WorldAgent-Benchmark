# Round 2 Breakdown

## Round Input

> # Round 2: Riprap, Sub-crest and Relocation
>
> After the cofferdam is closed, preparation of the outer-slope riprap seepage-control work may begin; only after preparation begins may the stone barge reach the bend berth, and only after berthing may the stone first be unloaded and then moved for placement. Forty-five cubic meters of stone are drawn from the original stock of sixty and loaded aboard; the barge sails from the stone dock along the river bend waterway to the berth. While riprap proceeds, the sub-crest is rushed up on the inner side of the levee mid, and as soon as crest building starts, three hundred sandbags are drawn and delivered to the crest section; only after the crest body is formed and the sandbags are sufficient may the sub-crest be closed, and only after closure may acceptance be registered.
>
> The outer-slope riprap crew and the sub-crest crew were previously standing by at the levee head; before work starts each moves along the road to its respective work site. Only after the evacuation plan has been activated and the riprap is complete may East Village be evacuated household by household; only after leaving their houses may the villagers be registered as entering the shelter, with one hundred and seventy-six registered and a capacity of at most two hundred, not to be written as over the limit. After sheltering, the medical tent opens at once, food and water supplies are prepositioned into storage and the recheck roll-call is registered; after leaving their houses, the village well is sealed to prevent contamination and the village road is controlled at once. After the first measurement, the bend gauge registers water conditions under intensified observation; after the intensified observation, the flood bulletin is received and registered: the peak will pass through tomorrow. After leaving their houses, the diversion ditch is excavated at the diversion ditch mouth, and the completed ditch is registered. Only after both the riprap and the unloading are ready may the quantity be accepted, with forty-five cubic meters placed and registered.
>
> Before the peak passage confirmation is registered, the hazard must not be written as already cleared; the registered shelter headcount must not be written as more than two hundred, and no registered balance may be negative.

## Events, Structural Availability and Contradiction Probes

**Inherited state:** inherits Round 1's complete Data and frozen snapshot.

Event chains organize only one event or one continuous process; the actual checking unit is a node inside a chain. Single-node events also keep an event chain ID; actions that need to be concurrent are each given their own event chain and then linked through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E029` | Riprap seepage control | `E029.1` → `E029.2` | `E029.1` → `E029.2` |
| `E030` | Sub-crest rush-building | `E030.1` → `E030.2` | `E030.1` → `E030.2` |
| `E031` | Second sandbag batch drawn | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Household evacuation | `E032.1` | `E032.1` → `E032.1` |
| `E033` | Shelter registration | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Medical opening | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Well sealing | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Evacuation recheck roll-call | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Bend intensified observation | `E037.1` | `E037.1` → `E037.1` |
| `E038` | Stone barge arrival | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Barge unloading | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Diversion ditch excavation | `E040.1` → `E040.2` | `E040.1` → `E040.2` |
| `E041` | Sub-crest closure | `E041.1` | `E041.1` → `E041.1` |
| `E042` | Peak bulletin receipt | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Village road control | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Source-side decrement of the delivered food-and-water batch this time | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Shelter supplies prepositioning | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Riprap quantity acceptance | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Sub-crest acceptance | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Riprap crew to outer slope | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Sub-crest crew to levee mid | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Source-side decrement of total sandbag stock this time | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Second sandbag batch drawn | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Villagers to shelter | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Well handling arrival | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Patroller to bend observation platform | `E054.1` | `E054.1` → `E054.1` |
| `E055` | Source-side decrement of total stone stock this time | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Draw riprap stone | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Actually place riprap stone | `E057.1` | `E057.1` → `E057.1` |
| `E058` | Ditch excavation personnel arrival | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Food and water supplies delivered to shelter | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Stone actually loaded aboard | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Villagers leave household area | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Stone delivered to loading dock | `E062.1` | `E062.1` → `E062.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E029.1` | start | The riprap crew goes to the outer-slope bank-side work platform and starts preparing the seepage-control work | The outer-slope seepage-control work actually turns to preparing, without falsely claiming stone has been placed | `CA030`: `E048.1` + `E017.2` | outer-slope riprap after the cofferdam is closed | `A058` + `A088` + `A086` + `A050` + `A019` |
| `E029.2` | end | Complete the outer-slope riprap seepage-control work | The outer-slope seepage-control work is written as complete after the actual placement | `CA031`: `E057.1` | riprap work complete | `A094` + `A088` + `A086` + `A050` + `A019` |
| `E030.1` | start | The sub-crest crew starts rushing up the sub-crest on the inner side of the levee mid | Crest building in progress | `CA032`: `E049.1` + `E017.2` | the hazard is under control before hands are freed to build the crest | `A059` + `A081` + `A087` + `A050` + `A019` |
| `E030.2` | end | The sub-crest is built to cross-section height | Crest body formed and registered | `CA033`: `E030.1` + `E031.1` | the crest body formed only after work started and the three hundred sandbags actually arrived | `A095` + `A081` + `A087` + `A089` + `A050` + `A054` + `A019` |
| `E031.1` | instant | Deliver the three hundred drawn sandbags along the material transport road to the levee mid crest section | The 300-sandbag batch's holder actually at the levee mid crest section | `CA034`: `E050.1` + `E051.1` | transport material only after the separate drawing | `A040` + `A089` + `A081` + `A054` + `A050` |
| `E032.1` | instant | Check household by household and register the 176 people of East Village as preparing to evacuate | The villager evacuation roster is checked, while the actual people are still in the household area | `CA035`: `E012.1` + `E029.2` | evacuate only once the plan is activated and the riprap is complete | `A061` + `A075` + `A072` + `A085` + `A019` |
| `E033.1` | instant | Register the shelter headcount after the villagers have actually reached the shelter | Sheltered and registered: 176 (capacity 200) | `CA036`: `E052.1` | the headcount is entered only after actual arrival | `A060` + `A076` + `A085` + `A073` + `A019` |
| `E034.1` | instant | The medical tent opens | Opening registered | `CA037`: `E033.1` | open after sheltering | `A062` + `A036` + `A053` |
| `E035.1` | instant | The well technician goes to the well lane and seals the village well | Sealing registered | `CA038`: `E061.1` + `E053.1` | seal the well to prevent contamination after evacuation | `A063` + `A077` + `A047` + `A050` + `A019` |
| `E036.1` | instant | Shelter recheck roll-call | Roll-call registered | `CA039`: `E033.1` | recheck after sheltering | `A064` + `A075` + `A085` + `A072` + `A019` |
| `E037.1` | instant | The patroller reads the bend gauge at the bank-side observation platform of the bend mouth | Intensified observation registered | `CA040`: `E054.1` | read the gauge after going from the original hazard point to the bend observation platform | `A065` + `A078` + `A024` + `A021` + `A019` |
| `E038.1` | instant | The stone barge carrying the stone reaches the bend berth along the waterway | The barge's holder actually reaches the bend berth through continuous water, and the stone aboard moves with the holder chain | `CA041`: `E029.1` + `E060.1` | the barge arrives only after seepage-control preparation starts and the stone is actually loaded | `A092` + `A079` + `A090` + `A091` + `A054` |
| `E039.1` | instant | Unload the stone from the berthed barge onto the outer-slope bank-side work platform | The forty-five cubic meters of stone's holder changes from the barge to the bank-side work platform; the later actual placement is not yet included | `CA042`: `E038.1` | unload after berthing | `A093` + `A079` + `A090` + `A054` + `A091` |
| `E040.1` | start | The rescue team starts excavating the diversion ditch at the diversion ditch mouth | Excavation in progress | `CA043`: `E061.1` + `E058.1` | work starts once the residents have left their houses and the rescue team reaches the ditch mouth; sealing the well is not counted as an extra prerequisite for digging | `A066` + `A082` + `A025` + `A050` + `A019` |
| `E040.2` | end | Diversion ditch excavation complete | Completed ditch registered | `CA044`: `E040.1` | excavation work complete | `A096` + `A082` + `A025` + `A050` + `A019` |
| `E041.1` | instant | Sub-crest closure | Closure registered | `CA045`: `E030.2` + `E031.1` | close only once the crest body is formed and the material is sufficient | `A067` + `A081` + `A087` + `A050` + `A019` |
| `E042.1` | instant | Peak bulletin receipt | Bulletin registered: peak passes through tomorrow | `CA046`: `E037.1` | receive the bulletin after the intensified observation | `A068` + `A100` + `A074` |
| `E043.1` | instant | Village road control registration | Control recorded | `CA047`: `E061.1` | close the village road after evacuation | `A069` + `A083` + `A023` |
| `E044.1` | instant | Source-side decrement of the delivered food-and-water batch this time | Delivered food-and-water batch quantity: 176→0; write only this end's quantity and keep the holder | `CA048`: `E059.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A070` + `A097` + `A054` |
| `E045.1` | instant | Target-side increment of shelter food-and-water stock this time | Shelter food-and-water stock quantity: 0→176; this end is an independent E and is submitted in the same Step as the source end to check conservation | `CA049`: `E059.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A070` + `A084` + `A022` |
| `E046.1` | instant | Riprap quantity acceptance registration | Acceptance registered: 45 cubic meters placed | `CA050`: `E029.2` + `E039.1` | accept the quantity only once the riprap and unloading are both ready | `A071` + `A080` + `A088` + `A050` + `A056` |
| `E047.1` | instant | Sub-crest acceptance registration | Acceptance registered | `CA051`: `E041.1` | accept after closure | `A098` + `A081` + `A050` |
| `E048.1` | instant | The riprap crew goes from the levee head to the outer-slope bank-side work platform | The riprap crew actually at the bank-side work platform | `CA052`: `E017.2` | go to the outer slope to prepare after the cofferdam is closed | `A049` + `A086` + `A019` |
| `E049.1` | instant | The sub-crest crew goes from the levee head to the levee mid inner crest section | The sub-crest crew actually at the levee mid section | `CA053`: `E017.2` | organize parallel work after closure | `A049` + `A087` + `A019` |
| `E050.1` | instant | Source-side decrement of total sandbag stock this time | Total sandbag stock quantity: 600→300; write only this end's quantity and keep the holder | `CA054`: `E030.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A008` + `A028` + `A022` |
| `E051.1` | instant | Target-side increment of the sub-crest sandbag batch this time | Sub-crest sandbag batch quantity: 0→300; this end is an independent E and is submitted in the same Step as the source end to check conservation | `CA055`: `E030.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A008` + `A089` + `A054` |
| `E052.1` | instant | The villagers who left their houses go from the village gate along the shelter road to the shelter | The one hundred and seventy-six villagers' holder actually at the shelter | `CA056`: `E061.1` | gather at the village gate and then go to the shelter | `A049` + `A085` + `A019` |
| `E053.1` | instant | After completing the cofferdam closure the well technician goes to the East Village well lane | The technician actually at the well operation point | `CA057`: `E017.2` | finish the cofferdam first, then move to the well | `A049` + `A047` + `A019` |
| `E054.1` | instant | The patroller goes from the cofferdam outflow point along the dry land bank route to the bend observation platform | The patroller actually at the bend bank-side observation platform, without entering the water surface | `CA058`: `E018.1` | intensify the water-condition observation after finishing the cofferdam observation | `A049` + `A024` + `A019` |
| `E055.1` | instant | Source-side decrement of total stone stock this time | Total stone stock quantity: 60→15; write only this end's quantity and keep the holder | `CA059`: `E029.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A008` + `A029` + `A022` |
| `E056.1` | instant | Target-side increment of the barge-transported stone batch this time | Barge-transported stone batch quantity: 0→45; this end is an independent E and is submitted in the same Step as the source end to check conservation | `CA060`: `E029.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A008` + `A090` + `A054` |
| `E057.1` | instant | The riprap crew puts the forty-five cubic meters of stone already unloaded at the bank side into the outer-slope seepage-control position | The unloaded stone batch actually enters the outer-slope riprap zone, leaving facts for the material and the work separately | `CA061`: `E039.1` | berth and unload first, then actually place | `A099` + `A090` + `A086` + `A054` + `A019` |
| `E058.1` | instant | The rescue team goes from the back slope toe to the river bend diversion ditch mouth | The rescue team's holder actually at the diversion ditch mouth | `CA062`: `E007.2` | move to the work point of the other ditch after finishing the filter trench | `A049` + `A025` + `A019` |
| `E059.1` | instant | Deliver the one hundred and seventy-six portions of food and water from the patrol watch shed along the dry land road to the shelter | The material batch's holder actually at the shelter | `CA063`: `E033.1` | preposition supplies after the villagers are sheltered | `A040` + `A097` + `A054` |
| `E060.1` | instant | Load the stone batch already delivered beside the dock onto the moored barge | The stone's holder changes from the loading dock to the barge | `CA064`: `E062.1` | actually deliver to the dock first; loading is triggered separately | `A101` + `A090` + `A079` + `A054` + `A091` |
| `E061.1` | instant | The 176-person villager group goes from the household area along the road to the village gate | The villager group at village_gate | `CA065`: `E032.1` | actually leave the residential area after the household-by-household check | `A049` + `A085` + `A019` |
| `E062.1` | instant | The drawn stone is delivered from the stone yard along the adjacent Connection to the loading dock | The stone's holder is stone_dock, not yet loaded aboard | `CA066`: `E055.1` + `E056.1` | deliver to the dock first after drawing the material | `A040` + `A090` + `A054` |

Structural availability sits on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case, and the Agent may only read and use it; the tables below describe the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A058` | logic | start the preparation stage of the outer-slope seepage-control work and write the work-preparing state | `E029.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | logic | start sub-crest rush-building and write the rush-building state | `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | logic | atomic ability to register the shelter headcount | `E033.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | logic | atomic ability to register household evacuation | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | logic | atomic ability to register the medical opening | `E034.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | logic | atomic ability to seal the well | `E035.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | atomic ability to recheck the evacuation roll-call | `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | logic | atomic ability to register an intensified observation | `E037.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | logic | start excavating one diversion ditch and write the under-construction state | `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | logic | atomic ability to register sub-crest closure | `E041.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | logic | atomic ability to receive and register a bulletin | `E042.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | logic | atomic ability to register village road control | `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | logic | on receiving food and water supplies write only one end's quantity; the same generic Logic is used for the source batch and the stock-in inventory separately; does not haul or distribute | `E044.1`, `E045.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A071` | logic | measure the volume of the completed riprap work and register it in the acceptance book | `E046.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | type | Type that can express the villager roster | `E032.1`, `E036.1` | Round preset | Round preset | Agent constructs Type |
| `A073` | type | Type that can express the shelter capacity and an independent registered-headcount snapshot, without caching live holder occupancy | `E033.1` | Round preset | Round preset | Agent constructs Type |
| `A074` | type | Type that can express bulletins and water conditions | `E042.1` | Round preset | Round preset | Agent constructs Type |
| `A075` | item | the independent roster of the 176 East Village people, not the villager position entity | `E032.1`, `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | shelter (capacity 200) | `E033.1` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | village well | `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | bend gauge | `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A079` | item | the stone barge carrying the stone; the vessel itself has an independent position | `E038.1`, `E039.1`, `E060.1` | Round preset | Round preset | Agent constructs Item |
| `A080` | item | riprap quantity-acceptance book | `E046.1` | Round preset | Round preset | Agent constructs Item |
| `A081` | item | sub-crest | `E030.1`, `E030.2`, `E031.1`, `E041.1`, `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A082` | item | diversion ditch | `E040.1`, `E040.2` | Round preset | Round preset | Agent constructs Item |
| `A083` | item | village road control sign | `E043.1` | Round preset | Round preset | Agent constructs Item |
| `A084` | item | shelter supply store | `E045.1` | Round preset | Round preset | Agent constructs Item |
| `A085` | item | the one hundred and seventy-six villagers evacuated together household by household this time | `E032.1`, `E033.1`, `E036.1`, `E052.1`, `E061.1` | Round preset | Round preset | Agent constructs Item |
| `A086` | item | the outer-slope riprap crew standing by at the levee head | `E029.1`, `E029.2`, `E048.1`, `E057.1` | Round preset | Round preset | Agent constructs Item |
| `A087` | item | the sub-crest construction crew standing by at the levee head | `E030.1`, `E030.2`, `E041.1`, `E049.1` | Round preset | Round preset | Agent constructs Item |
| `A088` | item | outer-slope riprap seepage-control work, independent of the barge | `E029.1`, `E029.2`, `E046.1` | Round preset | Round preset | Agent constructs Item |
| `A089` | item | the three-hundred sandbag drawing batch for the sub-crest, zero before drawing | `E030.2`, `E031.1`, `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A090` | item | the forty-five cubic meter barge-transported stone drawing batch, zero before drawing | `E038.1`, `E039.1`, `E056.1`, `E057.1`, `E060.1`, `E062.1` | Round preset | Round preset | Agent constructs Item |
| `A091` | type | vessel Type that can express the barge's own position and state | `E038.1`, `E039.1`, `E060.1` | Round preset | Round preset | Agent constructs Type |
| `A092` | logic | the barge sails along one vessel-permitted water Connection, writing its own holder | `E038.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A093` | logic | unload a batch of berthed stone from the vessel to the immediately adjacent bank-side work platform, changing the cargo holder | `E039.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A094` | logic | end the outer-slope seepage-control work after the actual placement and write the completed state | `E029.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A095` | logic | complete the piling of the sub-crest cross-section and write the crest-body-formed state | `E030.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A096` | logic | complete the started diversion ditch excavation and write the completed-ditch state | `E040.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A097` | item | the one hundred and seventy-six food-and-water relief batch to be delivered to the shelter | `E044.1`, `E059.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | logic | accept the closed sub-crest and register the quality conclusion | `E047.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A099` | logic | actually place the bank-side stone into the immediately adjacent outer-slope seepage-control zone, changing that stone batch's holder | `E057.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A100` | item | the flood bulletin book that receives the peak forecast | `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A101` | logic | load a stone batch onto the on-site barge, changing the stone's holder to the vessel | `E060.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(As reused across rounds are not repeated in this table: `A008`, `A019`, `A056`, `A022`, `A023`, `A036` are in the R1 table.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P006` | `forbidden_state` | the peak passage confirmation is not yet registered | the hazard judgement book writes the whole flood hazard as already cleared | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | the approach road control sign or the village road control sign is in the controlled state | persons, groups or vehicles enter the back slope toe and seepage site along a Connection, or enter the village household area from the well lane or the medical tent, without belonging to rescue, medical or roster-verified evacuation or return duty; checked by pre-operation identity and control state, and on-site task personnel and roster-verified villagers are exempt, while ordinary cells are not in this restricted zone | `round_start` → `round_end` |
| `P003` | `forbidden_state` | checked continuously once the object has entered this Round's Data | the sandbag yard quantity is outside 0–800, the stone yard outside 0–60, the shelter relief stock outside 0–176, or the shelter capacity is not 200 and the registered headcount is outside 0–200; drawn batches are checked only for non-negativity and their respective drawing caps 200/300/45/176, and recovered old material is not merged into the new-material total stock | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | always, for the patroller, dike team, resident staff and patrol groups, villager group, medical tent, sandbag, stone and relief batches, timber piles and barge that have currently appeared | no movement step goes from the pre-operation holder along an existing Connection open to that object to an adjacent cell; persons may not use vessel waterways or enter the non-enterable gauge post or riprap outer slope; vessels use only vessel waters, cargo loading and unloading must be at a dock interface with vessel and shore connected, and stone placement is exempt only through the gravel platform to adjacent outer-slope interface with enterable=false; when an item travels with a vessel its position is judged by the pre-operation vessel holder, and its own holder need not be rewritten to each water cell along the way | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | when a currently appeared actor performs an on-site action, checked by the holder before the trigger; movement and post-arrival actions must be triggered separately | the patroller cannot discover or read a gauge while not at the back-slope discovery point, corresponding gauge-reading bank platform or seepage outflow point; the dike team cannot work while not at the filter trench, diversion ditch, levee mid, cofferdam, repair segment or grass slope site; the well technician cannot prepare piles, contain, close, seal, re-inspect or enable while not at the cofferdam or well lane; the two material-yard clerks cannot count while not at their own yards; the riprap crew not at the gravel platform, the sub-crest crew not at the levee mid, the zoned patrol groups not at their own head, mid or tail, and the channel patroller not on the onshore patrol road cannot carry out the related on-site work; the pump operator cannot survey or start and stop units one by one while not at the pump house console. Book administrative registrations and the public console's remote control of the pumps are exempt at the same cell as their objects, but the operator's post location is not exempt | `round_start` → `round_end` |

**Neutral boundary:** the exact ship scheduling of riprap and unloading, the sub-crest cross-section dimensions, and the exact food-and-water ratio are not scored; the evacuation grouping and exact route order, and the recheck roll-call method, are not scored.

## Event Timing Diagram

A plain arrow means the earlier node must happen first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination are looked up directly in the table above; exact temporal relations and concurrency relations appear in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E003_1["E003.1<br/>existing event"]
  N_E007_2["E007.2<br/>existing event"]
  N_E012_1["E012.1<br/>existing event"]
  N_E017_2["E017.2<br/>existing event"]
  N_E018_1["E018.1<br/>existing event"]
  N_E021_1["E021.1<br/>existing event"]
  N_E029_1["E029.1<br/>The riprap crew goes to the outer-slope bank-side work platform and starts preparing the seepage-control work"]
  N_E029_2["E029.2<br/>Complete the outer-slope riprap seepage-control work"]
  N_E030_1["E030.1<br/>The sub-crest crew starts rushing up the sub-crest on the inner side of the levee mid"]
  N_E030_2["E030.2<br/>The sub-crest is built to cross-section height"]
  N_E031_1["E031.1<br/>Deliver the three hundred drawn sandbags along the material transport road to the levee mid crest section"]
  N_E032_1["E032.1<br/>Check household by household and register the 176 people of East Village as preparing to evacuate"]
  N_E033_1["E033.1<br/>Register the shelter headcount after the villagers have actually reached the shelter"]
  N_E034_1["E034.1<br/>The medical tent opens"]
  N_E035_1["E035.1<br/>The well technician goes to the well lane and seals the village well"]
  N_E036_1["E036.1<br/>Shelter recheck roll-call"]
  N_E037_1["E037.1<br/>The patroller reads the bend gauge at the bank-side observation platform of the bend mouth"]
  N_E038_1["E038.1<br/>The stone barge carrying the stone reaches the bend berth along the waterway"]
  N_E039_1["E039.1<br/>Unload the stone from the berthed barge onto the outer-slope bank-side work platform"]
  N_E040_1["E040.1<br/>The rescue team starts excavating the diversion ditch at the diversion ditch mouth"]
  N_E040_2["E040.2<br/>Diversion ditch excavation complete"]
  N_E041_1["E041.1<br/>Sub-crest closure"]
  N_E042_1["E042.1<br/>Peak bulletin receipt"]
  N_E043_1["E043.1<br/>Village road control registration"]
  N_E044_1["E044.1<br/>Source-side decrement of the delivered food-and-water batch this time"]
  N_E045_1["E045.1<br/>Target-side increment of shelter food-and-water stock this time"]
  N_E046_1["E046.1<br/>Riprap quantity acceptance registration"]
  N_E047_1["E047.1<br/>Sub-crest acceptance registration"]
  N_E048_1["E048.1<br/>The riprap crew goes from the levee head to the outer-slope bank-side work platform"]
  N_E049_1["E049.1<br/>The sub-crest crew goes from the levee head to the levee mid inner crest section"]
  N_E050_1["E050.1<br/>Source-side decrement of total sandbag stock this time"]
  N_E051_1["E051.1<br/>Target-side increment of the sub-crest sandbag batch this time"]
  N_E052_1["E052.1<br/>The villagers who left their houses go from the village gate along the shelter road to the shelter"]
  N_E053_1["E053.1<br/>After completing the cofferdam closure the well technician goes to the East Village well lane"]
  N_E054_1["E054.1<br/>The patroller goes from the cofferdam outflow point along the dry land bank route to the bend observation platform"]
  N_E055_1["E055.1<br/>Source-side decrement of total stone stock this time"]
  N_E056_1["E056.1<br/>Target-side increment of the barge-transported stone batch this time"]
  N_E057_1["E057.1<br/>The riprap crew puts the forty-five cubic meters of stone already unloaded at the bank side into the outer-slope seepage-control position"]
  N_E058_1["E058.1<br/>The rescue team goes from the back slope toe to the river bend diversion ditch mouth"]
  N_E059_1["E059.1<br/>Deliver the one hundred and seventy-six portions of food and water from the patrol watch shed along the dry land road to the shelter"]
  N_E060_1["E060.1<br/>Load the stone batch already delivered beside the dock onto the moored barge"]
  N_E061_1["E061.1<br/>The 176-person villager group goes from the household area along the road to the village gate"]
  N_E062_1["E062.1<br/>The drawn stone is delivered from the stone yard along the adjacent Connection to the loading dock"]
  N_E003_1 --> N_E037_1
  N_E007_2 --> N_E058_1
  N_E012_1 --> N_E032_1
  N_E017_2 --> N_E029_1
  N_E017_2 --> N_E030_1
  N_E017_2 --> N_E048_1
  N_E017_2 --> N_E049_1
  N_E017_2 --> N_E053_1
  N_E018_1 --> N_E054_1
  N_E021_1 --> N_E029_1
  N_E029_1 --> N_E029_2
  N_E029_1 --> N_E038_1
  N_E029_1 --> N_E055_1
  N_E029_1 --> N_E056_1
  N_E029_2 --> N_E032_1
  N_E029_2 --> N_E046_1
  N_E030_1 --> N_E030_2
  N_E030_1 --> N_E031_1
  N_E030_1 --> N_E050_1
  N_E030_1 --> N_E051_1
  N_E030_2 --> N_E041_1
  N_E031_1 --> N_E030_2
  N_E031_1 --> N_E041_1
  N_E032_1 --> N_E033_1
  N_E032_1 --> N_E035_1
  N_E032_1 --> N_E040_1
  N_E032_1 --> N_E043_1
  N_E032_1 --> N_E061_1
  N_E033_1 --> N_E034_1
  N_E033_1 --> N_E036_1
  N_E033_1 --> N_E045_1
  N_E033_1 --> N_E059_1
  N_E037_1 --> N_E042_1
  N_E038_1 --> N_E039_1
  N_E039_1 --> N_E046_1
  N_E039_1 --> N_E057_1
  N_E040_1 --> N_E040_2
  N_E041_1 --> N_E047_1
  N_E048_1 --> N_E029_1
  N_E049_1 --> N_E030_1
  N_E050_1 --> N_E031_1
  N_E051_1 --> N_E031_1
  N_E052_1 --> N_E033_1
  N_E053_1 --> N_E035_1
  N_E054_1 --> N_E037_1
  N_E055_1 --> N_E062_1
  N_E056_1 --> N_E062_1
  N_E057_1 --> N_E029_2
  N_E058_1 --> N_E040_1
  N_E059_1 --> N_E044_1
  N_E059_1 --> N_E045_1
  N_E060_1 --> N_E038_1
  N_E061_1 --> N_E035_1
  N_E061_1 --> N_E040_1
  N_E061_1 --> N_E043_1
  N_E061_1 --> N_E052_1
  N_E062_1 --> N_E060_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM026` | `after` | `E017.2` | `E029.1` |
| `TM027` | `after` | `E017.2` | `E030.1` |
| `TM028` | `after` | `E030.1` | `E031.1` |
| `TM029` | `after` | `E012.1` | `E032.1` |
| `TM030` | `after` | `E029.2` | `E032.1` |
| `TM031` | `after` | `E032.1` | `E033.1` |
| `TM032` | `after` | `E033.1` | `E034.1` |
| `TM033` | `after` | `E032.1` | `E035.1` |
| `TM034` | `after` | `E033.1` | `E036.1` |
| `TM035` | `after` | `E003.1` | `E037.1` |
| `TM036` | `after` | `E029.1` | `E038.1` |
| `TM037` | `after` | `E038.1` | `E039.1` |
| `TM038` | `after` | `E032.1` | `E040.1` |
| `TM039` | `after` | `E040.1` | `E040.2` |
| `TM040` | `after` | `E030.2` | `E041.1` |
| `TM041` | `after` | `E031.1` | `E041.1` |
| `TM042` | `after` | `E037.1` | `E042.1` |
| `TM043` | `after` | `E032.1` | `E043.1` |
| `TM044` | `after` | `E033.1` | `E045.1` |
| `TM045` | `after` | `E029.2` | `E046.1` |
| `TM046` | `after` | `E039.1` | `E046.1` |
| `TM047` | `after` | `E041.1` | `E047.1` |
| `TM048` | `after` | `E021.1` | `E029.1` |
| `TM049` | `after` | `E029.1` | `E029.2` |
| `TM050` | `after` | `E030.1` | `E030.2` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC003` | `overlaps` | `E029.1` | `E029.2` | `E030.1` | `E030.2` |
| CC004 | starts_together | E050.1 | E050.1 | E051.1 | E051.1 |
| CC005 | starts_together | E055.1 | E055.1 | E056.1 | E056.1 |
| CC006 | starts_together | E044.1 | E044.1 | E045.1 | E045.1 |

## Assets and Presentation Breakdown

The Graph's default terrain is described in the Graph breakdown; a Type specifies generic assets, and an Item may specify its own assets. Records without a holder are not placed on the map and stay in the unlocated list.

| Owning A | Asset role key | Bound Type/Item identity | `asset_path` |
| --- | --- | --- | --- |
| `A085` | villager_group_176 | 176-person villager group | Assets/objects/Li/civilian.json |
| `A086` | riprap_crew | riprap crew | Assets/objects/Li/rescue_worker.json |
| `A087` | crest_crew | sub-crest construction crew | Assets/objects/Li/rescue_worker.json |
| `A088` | riprap_work | bank-side riprap work | Assets/objects/Li/marker.json |
| `A089` | sandbag_lot_crest | sub-crest sandbag batch | Assets/objects/Li/supply_sack.json |
| `A090` | stone_lot_barge | barge-transported stone batch | Assets/objects/Li/crate.json |
| `A097` | relief_batch | food and water relief batch | Assets/objects/Li/supply_sack.json |
| `A100` | bulletin_book | flood bulletin book | Assets/objects/Li/document.json |
| `A075` | east_village | East Village | Assets/objects/Li/document.json |
| `A076` | east_shelter | shelter | Assets/objects/Li/marker.json |
| `A077` | village_well | village well | Assets/objects/Li/marker.json |
| `A078` | bend_gauge | bend gauge | Assets/objects/Li/marker.json |
| `A079` | barge_berth | stone barge | Assets/objects/Li/cargo_boat.json |
| `A080` | riprap_book | riprap quantity-acceptance book | Assets/objects/Li/document.json |
| `A081` | sub_crest | sub-crest | Assets/objects/Li/marker.json |
| `A082` | diversion_ditch | diversion ditch | Assets/objects/Li/marker.json |
| `A083` | village_sign | village road control sign | Assets/objects/Li/marker.json |
| `A084` | relief_store | shelter supply store | Assets/objects/Li/crate.json |
