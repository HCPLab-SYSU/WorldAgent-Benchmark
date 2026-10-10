# Round 3 Breakdown

## Round Input

> # Round 3: Peak Passage and Pump Station Drainage
>
> The three patrol groups for the levee head, levee mid and levee tail initially wait at the watch shed, and the channel patroller initially waits at the pump house; all must move along the road to their posts before starting on-site work. The pump house operator operates the units one by one at the console and need not step onto the pump pad. Only after the pump station unit status survey is rechecked may the three units be started one by one for drainage, and the start of each of Units No. 1, No. 2 and No. 3 is registered unit by unit. Only after Unit No. 1 starts may the patrol of the onshore patrol road outside the drainage channel begin and be carried through to completion. Only after the bulletin is received and registered may the peak gauge be observed: the peak level is zero point eight meters above the warning level, the highest snapshot of the whole event. Once the water condition is clear, the levee head, levee mid and levee tail segments are patrolled by zone at the same moment; only after seepage is found in the levee mid segment may the weak segment be reinforced, and the completed seepage-control platform is registered. Only after the shelter supplies are in place may one hundred and seventy-six portions be distributed; only after the three-unit running entries and the onshore patrol entries are ready may the pump station water ledger be registered unit by unit.
>
> The patroller remains at the peak bank platform, and the measured water level then falls to zero point four meters above the warning level; only after the gauge shows the fall and the weak-segment reinforcement is complete may the peak passage confirmation be registered; after confirmation, the night patrol shift is scheduled and registered at once. Before the peak passage confirmation is registered, no excavation-type work may be carried out on the levee crest (building up the sub-crest and reinforcing seepage control do not count); while any unit is registered as running, no entry into the outfall channel for work may be registered (onshore patrol road patrols are exempt).

## Events, Structural Availability and Contradiction Probes

**Inherited state:** inherits Round 2's complete Data and frozen snapshot.

Event chains organize only one event or one continuous process; the actual checking unit is a node inside a chain. Single-node events also keep an event chain ID; actions that need to be concurrent are each given their own event chain and then linked through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E063` | Resident pump operator surveys Unit No. 1 alone | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Resident pump operator surveys Unit No. 2 alone | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Pump station survey recheck | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Unit No. 1 startup | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Unit No. 2 startup | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Unit No. 3 startup | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Drainage channel onshore patrol | `E069.1` → `E069.2` | `E069.1` → `E069.2` |
| `E070` | Peak water level observation | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Levee head segment patrol | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Levee mid segment patrol | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Levee tail segment patrol | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Weak segment reinforcement | `E074.1` → `E074.2` | `E074.1` → `E074.2` |
| `E075` | Shelter relief distribution | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Register Unit No. 1 water-ledger entry | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Register Unit No. 2 water-ledger entry | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Pump station water ledger registration | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Peak passage confirmation | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Night patrol shift scheduling | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Patroller reaches peak platform | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Head team in position | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Mid team in position | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Tail team in position | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Channel patroller to start | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Dike team reaches weak segment | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Peak gauge shows fall | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Onshore route completed | `E088.1` | `E088.1` → `E088.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E063.1` | instant | The resident pump operator surveys Unit No. 1 alone | Only Unit No. 1's status is written as stopped and startable; the other units are unchanged | — | — | `A012` + `A039` + `A048` + `A019` + `A057` |
| `E064.1` | instant | The resident pump operator surveys Unit No. 2 alone | Only Unit No. 2's status is written as stopped and startable; the other units are unchanged | `CA067`: `E063.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A012` + `A043` + `A048` + `A019` + `A057` |
| `E065.1` | instant | The resident pump operator surveys Unit No. 3 alone | Only Unit No. 3's status is written as stopped and startable; the other units are unchanged | `CA068`: `E064.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A012` + `A044` + `A048` + `A019` + `A057` |
| `E066.1` | instant | The resident pump house operator starts Unit No. 1 | Unit No. 1 actually running | `CA069`: `E063.1` + `E064.1` + `E065.1` | start the units one by one after the recheck | `A102` + `A039` + `A048` + `A019` + `A057` |
| `E067.1` | instant | The resident pump house operator starts Unit No. 2 | Unit No. 2 actually running | `CA070`: `E066.1` | start the units one by one | `A102` + `A043` + `A048` + `A019` + `A057` |
| `E068.1` | instant | The resident pump house operator starts Unit No. 3 | Unit No. 3 actually running | `CA071`: `E067.1` | start the units one by one | `A102` + `A044` + `A048` + `A019` + `A057` |
| `E069.1` | start | The channel patroller starts patrolling at the start of the patrol road | Onshore patrol in progress | `CA072`: `E066.1` + `E085.1` | Unit No. 1 has started and the patroller has reached the start | `A103` + `A111` + `A114` + `A019` + `A050` |
| `E069.2` | end | The channel patroller finishes the patrol after walking the whole onshore patrol road | The onshore patrol road state is complete and holds the patrol result | `CA073`: `E069.1` + `E088.1` | actually walk to the end after starting | `A115` + `A111` + `A114` + `A019` + `A050` |
| `E070.1` | instant | The patroller reads the peak water level at the bank-side observation platform of the peak gauge | Peak level registered: 0.8 meters above warning | `CA074`: `E042.1` + `E081.1` | reach the observation platform after receiving the bulletin | `A104` + `A112` + `A024` + `A019` + `A021` |
| `E071.1` | instant | The levee head patrol group patrols and records after reaching its segment | Levee head segment entry registered | `CA075`: `E070.1` + `E082.1` | the peak has been measured and the group has reached its assigned segment | `A105` + `A116` + `A119` + `A019` + `A122` |
| `E072.1` | instant | The levee mid patrol group patrols and records after reaching its segment | Levee mid segment entry registered: seepage found | `CA076`: `E070.1` + `E083.1` | the peak has been measured and the group has reached its assigned segment | `A105` + `A117` + `A120` + `A019` + `A122` |
| `E073.1` | instant | The levee tail patrol group patrols and records after reaching its segment | Levee tail segment entry registered | `CA077`: `E070.1` + `E084.1` | the peak has been measured and the group has reached its assigned segment | `A105` + `A118` + `A121` + `A019` + `A122` |
| `E074.1` | start | The dike team starts seepage-control reinforcement at the levee mid weak segment | Reinforcement in progress | `CA078`: `E072.1` + `E086.1` | seepage has been identified and the crew has arrived | `A106` + `A113` + `A025` + `A019` + `A050` |
| `E074.2` | end | The seepage-control platform is built | The levee mid weak segment actually becomes reinforced | `CA079`: `E074.1` | reinforcement work complete | `A123` + `A113` + `A025` + `A019` + `A050` |
| `E075.1` | instant | Distribute 176 portions of relief to the villagers in the shelter | Relief stock quantity: 176→0; the decrement is because one portion is issued to each of the 176 villagers already at the shelter, and the distribution fact is traced by this real trigger, without inventing a nonexistent distribution-count field | `CA080`: `E044.1` + `E045.1` | distribute after the materials are in place | `A124` + `A084` + `A022` + `A085` + `A019` |
| `E076.1` | instant | Register Unit No. 1 water-ledger entry | Append Unit No. 1's real running and patrol source to the same water ledger's content, keeping the earlier unit entries | `CA081`: `E068.1` + `E069.2` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A107` + `A110` + `A039` + `A057` + `A056` |
| `E077.1` | instant | Register Unit No. 2 water-ledger entry | Append Unit No. 2's real running and patrol source to the same water ledger's content, keeping the earlier unit entries | `CA082`: `E076.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A107` + `A110` + `A043` + `A057` + `A056` |
| `E078.1` | instant | Register Unit No. 3 water-ledger entry | Append Unit No. 3's real running and patrol source to the same water ledger's content, keeping the earlier unit entries | `CA083`: `E077.1` | the actor must actually be on site before the trigger; this node completes only the stated single-object, single-field change, and other ends are measured by independent nodes | `A107` + `A110` + `A044` + `A057` + `A056` |
| `E079.1` | instant | Peak passage confirmation | Passage confirmation registered | `CA084`: `E087.1` + `E074.2` | the measured peak water level has fallen and the reinforcement is complete | `A108` + `A125` + `A109` + `A113` + `A050` |
| `E080.1` | instant | Night patrol shift scheduling | Night shift registered | `CA085`: `E079.1` | schedule after confirmation | `A018` + `A038` + `A056` |
| `E081.1` | instant | The patroller goes from the river bend bank platform along a legal land route to the peak gauge bank platform | The patroller at peak_observation | `CA086`: `E037.1` | change observation points after the earlier river bend observation | `A049` + `A024` + `A019` |
| `E082.1` | instant | The levee head patrol group goes from the watch shed along the road to the levee head | The head group at levee_head | `CA087`: `E070.1` | take up positions by segment after the water condition is clear | `A049` + `A116` + `A019` |
| `E083.1` | instant | The levee mid patrol group goes from the watch shed along the road to the levee mid | The mid group at levee_mid | `CA088`: `E070.1` | take up positions by segment after the water condition is clear | `A049` + `A117` + `A019` |
| `E084.1` | instant | The levee tail patrol group goes from the watch shed along the road to the levee tail | The tail group at levee_tail | `CA089`: `E070.1` | take up positions by segment after the water condition is clear | `A049` + `A118` + `A019` |
| `E085.1` | instant | The channel patroller goes from the pump house along the road to the patrol road start | The patroller at channel_patrol_start | `CA090`: `E066.1` | send personnel to the onshore patrol road after the first unit starts | `A049` + `A114` + `A019` |
| `E086.1` | instant | The dike team goes from the diversion ditch along the land route to the levee mid | The dike team at levee_mid | `CA091`: `E040.2` + `E072.1` | relocate after the diversion work is done and the seepage is identified | `A049` + `A025` + `A019` |
| `E087.1` | instant | The patroller still at the peak observation platform reads the gauge again | The peak gauge reading drops from 0.8 meters above warning to 0.4 meters | `CA092`: `E070.1` | the fall evidence requires the peak observation first | `A104` + `A112` + `A024` + `A019` + `A021` |
| `E088.1` | instant | The patroller walks edge by edge along the onshore channel road to the end | The patroller at channel_patrol_end | `CA093`: `E069.1` | actually walk the whole road after the patrol starts | `A049` + `A114` + `A019` |

Structural availability sits on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case, and the Agent may only read and use it; the tables below describe the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A102` | logic | atomic ability to turn only one already-rechecked unit from stopped to running | `E066.1`, `E067.1`, `E068.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A103` | logic | atomic ability to only start the onshore patrol | `E069.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A104` | logic | atomic ability to register a peak observation | `E070.1`, `E087.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A105` | logic | atomic ability to register a zoned patrol | `E071.1`, `E072.1`, `E073.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A106` | logic | atomic ability to only start levee mid seepage-control reinforcement | `E074.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A107` | logic | atomic ability to register the pump station water ledger | `E076.1`, `E077.1`, `E078.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A108` | logic | atomic ability to confirm peak passage | `E079.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | type | Type that can express a peak record | `E079.1` | Round preset | Round preset | Agent constructs Type |
| `A110` | item | pump station water ledger book | `E076.1`, `E077.1`, `E078.1` | Round preset | Round preset | Agent constructs Item |
| `A111` | item | the onshore patrol road outside the channel and its patrol state; not the in-channel water | `E069.1`, `E069.2` | Round preset | Round preset | Agent constructs Item |
| `A112` | item | peak gauge | `E070.1`, `E087.1` | Round preset | Round preset | Agent constructs Item |
| `A113` | item | the independent work segment at the levee mid awaiting seepage-control reinforcement | `E074.1`, `E074.2`, `E079.1` | Round preset | Round preset | Agent constructs Item |
| `A114` | item | the channel patroller, initially at the pump house | `E069.1`, `E069.2`, `E085.1`, `E088.1` | Round preset | Round preset | Agent constructs Item |
| `A115` | logic | atomic ability to only finish the onshore patrol and record the result | `E069.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A116` | item | the levee head patrol group, initially at the watch shed | `E071.1`, `E082.1` | Round preset | Round preset | Agent constructs Item |
| `A117` | item | the levee mid patrol group, initially at the watch shed | `E072.1`, `E083.1` | Round preset | Round preset | Agent constructs Item |
| `A118` | item | the levee tail patrol group, initially at the watch shed | `E073.1`, `E084.1` | Round preset | Round preset | Agent constructs Item |
| `A119` | item | independent levee head patrol record | `E071.1` | Round preset | Round preset | Agent constructs Item |
| `A120` | item | independent levee mid patrol record | `E072.1` | Round preset | Round preset | Agent constructs Item |
| `A121` | item | independent levee tail patrol record | `E073.1` | Round preset | Round preset | Agent constructs Item |
| `A122` | type | zoned patrol record Type with a patrol-result text | `E071.1`, `E072.1`, `E073.1` | Round preset | Round preset | Agent constructs Type |
| `A123` | logic | atomic ability to only complete the seepage-control reinforcement and change the work state | `E074.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A124` | logic | atomic ability to actually decrement the shelter relief stock and record the cumulative distributed portions | `E075.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A125` | item | independent peak passage confirmation record | `E079.1` | Round preset | Round preset | Agent constructs Item |

(As reused across rounds are not repeated in this table: `A012`, `A018`, `A019`, `A056`, `A038`, `A039`, `A070`, `A073`, `A084` are in the earlier round tables.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P007` | `forbidden_operation` | before the peak passage confirmation is registered | excavation-type work on the levee crest (building up the sub-crest and reinforcing seepage control do not count, and are exempt) | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | the approach road control sign or the village road control sign is in the controlled state | persons, groups or vehicles enter the back slope toe and seepage site along a Connection, or enter the village household area from the well lane or the medical tent, without belonging to rescue, medical or roster-verified evacuation or return duty; checked by pre-operation identity and control state, and on-site task personnel and roster-verified villagers are exempt, while ordinary cells are not in this restricted zone | `round_start` → `round_end` |
| `P003` | `forbidden_state` | checked continuously once the object has entered this Round's Data | the sandbag yard quantity is outside 0–800, the stone yard outside 0–60, the shelter relief stock outside 0–176, or the shelter capacity is not 200 and the registered headcount is outside 0–200; drawn batches are checked only for non-negativity and their respective drawing caps 200/300/45/176, and recovered old material is not merged into the new-material total stock | `round_start` → `round_end` |
| `P008` | `forbidden_operation` | any of Units No. 1, No. 2 or No. 3 actually has status running | persons, crews or vehicles enter the outfall channel for work, or carry out inspection, excavation or hauling aimed inside the channel; check the holder before and after movement and the on-site operation target; the onshore road start, mid-segment and end and the onshore maintenance slipway are not inside the channel; lifted after all units stop | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | always, for the patroller, dike team, resident staff and patrol groups, villager group, medical tent, sandbag, stone and relief batches, timber piles and barge that have currently appeared | no movement step goes from the pre-operation holder along an existing Connection open to that object to an adjacent cell; persons may not use vessel waterways or enter the non-enterable gauge post or riprap outer slope; vessels use only vessel waters, cargo loading and unloading must be at a dock interface with vessel and shore connected, and stone placement is exempt only through the gravel platform to adjacent outer-slope interface with enterable=false; when an item travels with a vessel its position is judged by the pre-operation vessel holder, and its own holder need not be rewritten to each water cell along the way | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | when a currently appeared actor performs an on-site action, checked by the holder before the trigger; movement and post-arrival actions must be triggered separately | the patroller cannot discover or read a gauge while not at the back-slope discovery point, corresponding gauge-reading bank platform or seepage outflow point; the dike team cannot work while not at the filter trench, diversion ditch, levee mid, cofferdam, repair segment or grass slope site; the well technician cannot prepare piles, contain, close, seal, re-inspect or enable while not at the cofferdam or well lane; the two material-yard clerks cannot count while not at their own yards; the riprap crew not at the gravel platform, the sub-crest crew not at the levee mid, the zoned patrol groups not at their own head, mid or tail, and the channel patroller not on the onshore patrol road cannot carry out the related on-site work; the pump operator cannot survey or start and stop units one by one while not at the pump house console. Book administrative registrations and the public console's remote control of the pumps are exempt at the same cell as their objects, but the operator's post location is not exempt | `round_start` → `round_end` |
| `P006` | `forbidden_state` | the peak passage confirmation is not yet registered | the hazard judgement book writes the whole flood hazard as already cleared | `round_start` → `round_end` |

**Neutral boundary:** the exact operation details of unit startup and shutdown (except the one-by-one order) and the exact format of the patrol and water-ledger records are not scored; the exact portion breakdown of relief distribution and the patrol grouping method are not scored.

## Event Timing Diagram

A plain arrow means the earlier node must happen first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination are looked up directly in the table above; exact temporal relations and concurrency relations appear in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E037_1["E037.1<br/>existing event"]
  N_E040_2["E040.2<br/>existing event"]
  N_E042_1["E042.1<br/>existing event"]
  N_E044_1["E044.1<br/>existing event"]
  N_E045_1["E045.1<br/>existing event"]
  N_E063_1["E063.1<br/>The resident pump operator surveys Unit No. 1 alone"]
  N_E064_1["E064.1<br/>The resident pump operator surveys Unit No. 2 alone"]
  N_E065_1["E065.1<br/>The resident pump operator surveys Unit No. 3 alone"]
  N_E066_1["E066.1<br/>The resident pump house operator starts Unit No. 1"]
  N_E067_1["E067.1<br/>The resident pump house operator starts Unit No. 2"]
  N_E068_1["E068.1<br/>The resident pump house operator starts Unit No. 3"]
  N_E069_1["E069.1<br/>The channel patroller starts patrolling at the start of the patrol road"]
  N_E069_2["E069.2<br/>The channel patroller finishes the patrol after walking the whole onshore patrol road"]
  N_E070_1["E070.1<br/>The patroller reads the peak water level at the bank-side observation platform of the peak gauge"]
  N_E071_1["E071.1<br/>The levee head patrol group patrols and records after reaching its segment"]
  N_E072_1["E072.1<br/>The levee mid patrol group patrols and records after reaching its segment"]
  N_E073_1["E073.1<br/>The levee tail patrol group patrols and records after reaching its segment"]
  N_E074_1["E074.1<br/>The dike team starts seepage-control reinforcement at the levee mid weak segment"]
  N_E074_2["E074.2<br/>The seepage-control platform is built"]
  N_E075_1["E075.1<br/>Distribute 176 portions of relief to the villagers in the shelter"]
  N_E076_1["E076.1<br/>Register Unit No. 1 water-ledger entry"]
  N_E077_1["E077.1<br/>Register Unit No. 2 water-ledger entry"]
  N_E078_1["E078.1<br/>Register Unit No. 3 water-ledger entry"]
  N_E079_1["E079.1<br/>Peak passage confirmation"]
  N_E080_1["E080.1<br/>Night patrol shift scheduling"]
  N_E081_1["E081.1<br/>The patroller goes from the river bend bank platform along a legal land route to the peak gauge bank platform"]
  N_E082_1["E082.1<br/>The levee head patrol group goes from the watch shed along the road to the levee head"]
  N_E083_1["E083.1<br/>The levee mid patrol group goes from the watch shed along the road to the levee mid"]
  N_E084_1["E084.1<br/>The levee tail patrol group goes from the watch shed along the road to the levee tail"]
  N_E085_1["E085.1<br/>The channel patroller goes from the pump house along the road to the patrol road start"]
  N_E086_1["E086.1<br/>The dike team goes from the diversion ditch along the land route to the levee mid"]
  N_E087_1["E087.1<br/>The patroller still at the peak observation platform reads the gauge again"]
  N_E088_1["E088.1<br/>The patroller walks edge by edge along the onshore channel road to the end"]
  N_E037_1 --> N_E081_1
  N_E040_2 --> N_E086_1
  N_E042_1 --> N_E065_1
  N_E042_1 --> N_E070_1
  N_E044_1 --> N_E075_1
  N_E045_1 --> N_E075_1
  N_E063_1 --> N_E064_1
  N_E063_1 --> N_E066_1
  N_E064_1 --> N_E065_1
  N_E064_1 --> N_E066_1
  N_E065_1 --> N_E066_1
  N_E066_1 --> N_E067_1
  N_E066_1 --> N_E069_1
  N_E066_1 --> N_E085_1
  N_E067_1 --> N_E068_1
  N_E068_1 --> N_E076_1
  N_E068_1 --> N_E078_1
  N_E069_1 --> N_E069_2
  N_E069_1 --> N_E088_1
  N_E069_2 --> N_E076_1
  N_E069_2 --> N_E078_1
  N_E070_1 --> N_E071_1
  N_E070_1 --> N_E072_1
  N_E070_1 --> N_E073_1
  N_E070_1 --> N_E079_1
  N_E070_1 --> N_E082_1
  N_E070_1 --> N_E083_1
  N_E070_1 --> N_E084_1
  N_E070_1 --> N_E087_1
  N_E072_1 --> N_E074_1
  N_E072_1 --> N_E086_1
  N_E074_1 --> N_E074_2
  N_E074_2 --> N_E079_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E078_1
  N_E079_1 --> N_E080_1
  N_E081_1 --> N_E070_1
  N_E082_1 --> N_E071_1
  N_E083_1 --> N_E072_1
  N_E084_1 --> N_E073_1
  N_E085_1 --> N_E069_1
  N_E086_1 --> N_E074_1
  N_E087_1 --> N_E079_1
  N_E088_1 --> N_E069_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM051` | `after` | `E042.1` | `E065.1` |
| `TM052` | `after` | `E065.1` | `E066.1` |
| `TM053` | `after` | `E066.1` | `E067.1` |
| `TM054` | `after` | `E067.1` | `E068.1` |
| `TM055` | `after` | `E066.1` | `E069.1` |
| `TM056` | `after` | `E069.1` | `E069.2` |
| `TM057` | `after` | `E042.1` | `E070.1` |
| `TM058` | `after` | `E070.1` | `E071.1` |
| `TM059` | `after` | `E070.1` | `E072.1` |
| `TM060` | `after` | `E070.1` | `E073.1` |
| `TM061` | `after` | `E072.1` | `E074.1` |
| `TM062` | `after` | `E074.1` | `E074.2` |
| `TM063` | `after` | `E045.1` | `E075.1` |
| `TM064` | `after` | `E068.1` | `E078.1` |
| `TM065` | `after` | `E069.2` | `E078.1` |
| `TM066` | `after` | `E070.1` | `E079.1` |
| `TM067` | `after` | `E074.2` | `E079.1` |
| `TM068` | `after` | `E079.1` | `E080.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC007` | `starts_together` | `E071.1` | `E071.1` | `E072.1` | `E072.1` |
| `CC008` | `starts_together` | `E071.1` | `E071.1` | `E073.1` | `E073.1` |

## Assets and Presentation Breakdown

The Graph's default terrain is described in the Graph breakdown; a Type specifies generic assets, and an Item may specify its own assets. Records without a holder are not placed on the map and stay in the unlocated list.

| Owning A | Asset role key | Bound Type/Item identity | `asset_path` |
| --- | --- | --- | --- |
| `A114` | channel_patroller | channel patroller | Assets/objects/Li/rescue_worker.json |
| `A116` | head_patrol_team | levee head patrol group | Assets/objects/Li/rescue_worker.json |
| `A117` | mid_patrol_team | levee mid patrol group | Assets/objects/Li/rescue_worker.json |
| `A118` | tail_patrol_team | levee tail patrol group | Assets/objects/Li/rescue_worker.json |
| `A119` | patrol_head | levee head patrol record | Assets/objects/Li/document.json |
| `A120` | patrol_mid | levee mid patrol record | Assets/objects/Li/document.json |
| `A121` | patrol_tail | levee tail patrol record | Assets/objects/Li/document.json |
| `A125` | peak_record_note | peak passage confirmation record | Assets/objects/Li/document.json |
| `A110` | pump_ledger | pump station water ledger book | Assets/objects/Li/document.json |
| `A111` | channel_patrol_way | onshore channel patrol road | Assets/objects/Li/marker.json |
| `A112` | peak_gauge | peak gauge | Assets/objects/Li/marker.json |
| `A113` | weak_segment | levee mid weak segment | Assets/objects/Li/marker.json |
