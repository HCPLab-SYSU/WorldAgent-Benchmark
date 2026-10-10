# Round 3 Details

## Round Input

> # Round 3: Ridge Ascent and Rescue
>
> With the decision made and the crews gathered, the main party brings the recovered supplies from the wreck slope to the ridge foot and, via the approach, to the climb anchor. Rope crew one draws the Climb Rope Pack that traveled with the party, begins setting the fixed point, and after the setup is complete fixes the rope pack at the anchor and then opens the climb section. The whole party ascends cell by cell along the fixed rope to the horn ridge assembly point and then reaches the snow-hollow mouth.
>
> At the hollow mouth the team leader separately discovers survivor A, who has frostbite, and survivor B, who has a fracture. The snow-hollow mouth and the interior are adjacent but distinct locations. The team leader checks the interior's safe capacity of four and records it, and the main party stays at the mouth. The medic and the assistant each draw a separate blanket; the medic takes the stretcher, and the assistant takes the medical kit recovered from the wreck; the two each carry one survivor at the mouth and, after entering the interior, set them down to position them. Only the two treaters and the two survivors are inside; the placement result is reported back and recorded by the team leader.
>
> Then the two treaters each wrap their own survivor in a blanket and complete the warming treatment. The medic uses squad medical kit A to treat survivor A's frostbite, and the assistant uses the wreck medical kit to fix survivor B's fracture; the two treatments happen at the same moment and actually stabilize both, and the team leader consolidates and records the results. The medic moves survivor A onto the stretcher carried along and brings the stretcher back to the mouth to the transport position; the assistant carries the fixed survivor B back to the mouth. The medic and the assistant rejoin the main party with their respective survivors; the stretcher and the blankets keep their actual carrying relations, and no separate accompanying-position entry is written again.
>
> The main party relocates from the hollow mouth via the ridge passage to the abandoned signal tower. The radio operator first finishes clearing the tower-base snow, then begins repairing the tower using the wiring parts and spare battery recovered from the wreck; after the actual repair is complete, power is connected so the tower lights up, and then the confirmation signal is sent. These are separate actions, and no medical kit is used as tower-repair material. The radio operator relays the confirmation signal back to base camp using the previously agreed call-sign code.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Carry over the previous round's full Data and state; do not reset already built facilities, holding relations or records. There are no cross-round event-chain nodes carried over this round.

Each actual write changes only one field of one object; a collective event over multiple objects of the same kind must be triggered object by object, and must not be replaced by a single fabricated summary record. On-site state change, on-site arrival and after-the-fact recording are independent events. An arrival E may contain several adjacent moves, and the actual position of carriers and riders is determined by the holder chain. Nodes within a chain are strictly ordered; a single trigger must not serve both as arrival and as on-site work.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E095` | The rescue party reaches the ridge climb anchor (rope_anchor) along existing passable adjacent sections | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Rope crew one draws the Climb Rope Pack from the main party at the anchor | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Rope crew one begins setting the climb fixed-rope anchor point | `E097.1` → `E097.2` | `E097.1` → `E097.2` |
| `E098` | Rope crew one fixes the fixed rope at the climb anchor | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Rope crew one confirms the fixing and opens the climb section | `E099.1` | `E099.1` → `E099.1` |
| `E100` | The rescue party reaches the horn ridge assembly point (ridge_base) along existing passable adjacent sections | `E100.1` | `E100.1` → `E100.1` |
| `E101` | The rescue party reaches the snow-hollow mouth (hollow_mouth) along existing passable adjacent sections | `E101.1` | `E101.1` → `E101.1` |
| `E102` | The team leader discovers survivor A at the snow-hollow mouth | `E102.1` | `E102.1` → `E102.1` |
| `E103` | The team leader discovers survivor B at the snow-hollow mouth | `E103.1` | `E103.1` → `E103.1` |
| `E104` | The team leader checks and records the snow hollow's safe capacity of four from the mouth | `E104.1` | `E104.1` → `E104.1` |
| `E105` | The medic draws the corresponding blanket at the mouth | `E105.1` | `E105.1` → `E105.1` |
| `E106` | The medic picks up survivor A at the mouth | `E106.1` | `E106.1` → `E106.1` |
| `E107` | The assistant draws the corresponding blanket at the mouth | `E107.1` | `E107.1` → `E107.1` |
| `E108` | The assistant picks up survivor B at the mouth | `E108.1` | `E108.1` → `E108.1` |
| `E109` | The medic takes the stretcher at the mouth | `E109.1` | `E109.1` → `E109.1` |
| `E110` | The assistant takes the recovered medical kit at the mouth | `E110.1` | `E110.1` → `E110.1` |
| `E111` | The medic reaches the snow-hollow interior (snow_hollow) along existing passable adjacent sections | `E111.1` | `E111.1` → `E111.1` |
| `E112` | The assistant reaches the snow-hollow interior (snow_hollow) along existing passable adjacent sections | `E112.1` | `E112.1` → `E112.1` |
| `E113` | The medic positions survivor A inside the snow hollow | `E113.1` | `E113.1` → `E113.1` |
| `E114` | The assistant positions survivor B inside the snow hollow | `E114.1` | `E114.1` → `E114.1` |
| `E115` | The team leader receives the report from inside and records that the two survivors have been positioned | `E115.1` | `E115.1` → `E115.1` |
| `E116` | The medic wraps survivor A in the corresponding blanket | `E116.1` | `E116.1` → `E116.1` |
| `E117` | The medic completes survivor A's warming treatment | `E117.1` | `E117.1` → `E117.1` |
| `E118` | The assistant wraps survivor B in the corresponding blanket | `E118.1` | `E118.1` → `E118.1` |
| `E119` | The assistant completes survivor B's warming treatment | `E119.1` | `E119.1` → `E119.1` |
| `E120` | The medic uses the squad medical kit inside the snow hollow to treat survivor A's frostbite | `E120.1` | `E120.1` → `E120.1` |
| `E121` | The assistant uses the recovered medical kit inside the snow hollow to fix survivor B's fracture | `E121.1` | `E121.1` → `E121.1` |
| `E122` | The team leader consolidates the completion results of the two treatments | `E122.1` | `E122.1` → `E122.1` |
| `E123` | The medic moves survivor A onto the co-located stretcher | `E123.1` | `E123.1` → `E123.1` |
| `E124` | The medic reaches the snow-hollow mouth transport position (hollow_mouth) along existing passable adjacent sections | `E124.1` | `E124.1` → `E124.1` |
| `E125` | The assistant picks up the fixed survivor B for transport | `E125.1` | `E125.1` → `E125.1` |
| `E126` | The assistant reaches the snow-hollow mouth (hollow_mouth) along existing passable adjacent sections | `E126.1` | `E126.1` → `E126.1` |
| `E127` | The medic and assistant re-form into the main party at the mouth with the two survivors | `E127.1` | `E127.1` → `E127.1` |
| `E128` | The rescue party reaches the abandoned signal tower (signal_tower) along existing passable adjacent sections | `E128.1` | `E128.1` → `E128.1` |
| `E129` | The radio operator clears the tower-base snow below the tower | `E129.1` | `E129.1` → `E129.1` |
| `E130` | The radio operator begins repairing the tower using the recovered wiring, battery and tool box | `E130.1` → `E130.2` | `E130.1` → `E130.2` |
| `E131` | The radio operator connects the signal tower's power so it lights up | `E131.1` | `E131.1` → `E131.1` |
| `E132` | The radio operator sends the confirmation signal from the lit signal tower | `E132.1` | `E132.1` → `E132.1` |
| `E133` | The radio operator relays the confirmation signal back to base camp using the agreed call-sign code | `E133.1` | `E133.1` → `E133.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E095.1` | instant | The rescue party reaches the ridge climb anchor (rope_anchor) along existing passable adjacent sections | The actual position of the rescue party is the ridge climb anchor (rope_anchor); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA106`: `E090.1` + `E094.1` + `E086.1` + `E084.1` + `E088.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E096.1` | instant | Rope crew one draws the Climb Rope Pack from the main party at the anchor | The Climb Rope Pack actually passes from the main party to rope crew one | `CA107`: `E095.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A023` + `A006` + `A012` + `A009` + `A011` + `A025` + `A026` + `A027` + `A028` |
| `E097.1` | start | Rope crew one begins setting the climb fixed-rope anchor point | The Climb Rope Pack actually enters installing | `CA108`: `E096.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A062` + `A023` + `A006` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E097.2` | end | Rope crew one finishes the climb fixed-rope anchor point | The Climb Rope Pack is actually installed | `CA109`: `E097.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A063` + `A023` + `A006` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E098.1` | instant | Rope crew one fixes the fixed rope at the climb anchor | The Climb Rope Pack changes from the work crew to held by rope_anchor | `CA110`: `E097.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A064` + `A023` + `A006` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E099.1` | instant | Rope crew one confirms the fixing and opens the climb section | The ridge_climb cell's enterable changes from false to true | `CA111`: `E098.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A065` + `A023` + `A006` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E100.1` | instant | The rescue party reaches the horn ridge assembly point (ridge_base) along existing passable adjacent sections | The actual position of the rescue party is the horn ridge assembly point (ridge_base); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA112`: `E099.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E101.1` | instant | The rescue party reaches the snow-hollow mouth (hollow_mouth) along existing passable adjacent sections | The actual position of the rescue party is the snow-hollow mouth (hollow_mouth); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA113`: `E100.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E102.1` | instant | The team leader discovers survivor A at the snow-hollow mouth | That survivor's actual found state changes from false to true | `CA114`: `E101.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A084` + `A002` + `A085` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E103.1` | instant | The team leader discovers survivor B at the snow-hollow mouth | That survivor's actual found state changes from false to true | `CA115`: `E101.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A084` + `A002` + `A086` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E104.1` | instant | The team leader checks and records the snow hollow's safe capacity of four from the mouth | The record actually writes into the snow-hollow capacity and placement register, retaining entries that remain valid | `CA116`: `E101.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A087` + `A002` + `A031` + `A009` + `A012` + `A025` |
| `E105.1` | instant | The medic draws the corresponding blanket at the mouth | The corresponding blanket actually passes from the main party to that treater | `CA117`: `E101.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A013` + `A088` + `A012` + `A009` + `A011` + `A025` + `A026` + `A027` + `A028` |
| `E106.1` | instant | The medic picks up survivor A at the mouth | That survivor changes to being held by the on-site treater and later moves with him; his distant position is not directly rewritten | `CA118`: `E102.1` + `E104.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A013` + `A085` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E107.1` | instant | The assistant draws the corresponding blanket at the mouth | The corresponding blanket actually passes from the main party to that treater | `CA119`: `E101.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A014` + `A089` + `A012` + `A009` + `A011` + `A025` + `A026` + `A027` + `A028` |
| `E108.1` | instant | The assistant picks up survivor B at the mouth | That survivor changes to being held by the on-site treater and later moves with him; his distant position is not directly rewritten | `CA120`: `E103.1` + `E104.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A014` + `A086` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E109.1` | instant | The medic takes the stretcher at the mouth | The stretcher actually passes from the main party to the medic | `CA121`: `E101.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A013` + `A090` + `A012` + `A009` + `A027` + `A025` |
| `E110.1` | instant | The assistant takes the recovered medical kit at the mouth | The recovered medical kit actually passes from the main party to the assistant | `CA122`: `E101.1` + `E084.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A014` + `A078` + `A012` + `A009` + `A011` + `A025` + `A026` + `A027` + `A028` |
| `E111.1` | instant | The medic reaches the snow-hollow interior (snow_hollow) along existing passable adjacent sections | The actual position of the medic is the snow-hollow interior (snow_hollow); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA123`: `E106.1` + `E105.1` + `E109.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A013` + `A009` + `A012` + `A025` |
| `E112.1` | instant | The assistant reaches the snow-hollow interior (snow_hollow) along existing passable adjacent sections | The actual position of the assistant is the snow-hollow interior (snow_hollow); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA124`: `E108.1` + `E107.1` + `E110.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A014` + `A009` + `A012` + `A025` |
| `E113.1` | instant | The medic positions survivor A inside the snow hollow | That survivor changes to held by snow_hollow; the actual position is inside the hollow | `CA125`: `E111.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A064` + `A013` + `A085` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E114.1` | instant | The assistant positions survivor B inside the snow hollow | That survivor changes to held by snow_hollow; the actual position is inside the hollow | `CA126`: `E112.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A064` + `A014` + `A086` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E115.1` | instant | The team leader receives the report from inside and records that the two survivors have been positioned | The record actually writes into the snow-hollow capacity and placement register, retaining entries that remain valid | `CA127`: `E113.1` + `E114.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A087` + `A002` + `A085` + `A086` + `A031` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E116.1` | instant | The medic wraps survivor A in the corresponding blanket | The corresponding blanket actually changes to being held by that survivor, and the same blanket is not used to wrap two people virtually | `CA128`: `E115.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A013` + `A088` + `A085` + `A009` + `A011` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E117.1` | instant | The medic completes survivor A's warming treatment | That survivor's warm changes from false to true | `CA129`: `E116.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A091` + `A013` + `A085` + `A088` + `A009` + `A026` + `A011` + `A012` + `A025` + `A027` + `A028` |
| `E118.1` | instant | The assistant wraps survivor B in the corresponding blanket | The corresponding blanket actually changes to being held by that survivor, and the same blanket is not used to wrap two people virtually | `CA130`: `E115.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A014` + `A089` + `A086` + `A009` + `A011` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E119.1` | instant | The assistant completes survivor B's warming treatment | That survivor's warm changes from false to true | `CA131`: `E118.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A091` + `A014` + `A086` + `A089` + `A009` + `A026` + `A011` + `A012` + `A025` + `A027` + `A028` |
| `E120.1` | instant | The medic uses the squad medical kit inside the snow hollow to treat survivor A's frostbite | Survivor A's condition actually changes to stable | `CA132`: `E117.1` + `E111.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A092` + `A013` + `A085` + `A007` + `A009` + `A026` + `A011` + `A012` + `A025` + `A027` + `A028` |
| `E121.1` | instant | The assistant uses the recovered medical kit inside the snow hollow to fix survivor B's fracture | Survivor B's condition actually changes to stable | `CA133`: `E119.1` + `E112.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A093` + `A014` + `A086` + `A078` + `A009` + `A026` + `A011` + `A012` + `A025` + `A027` + `A028` |
| `E122.1` | instant | The team leader consolidates the completion results of the two treatments | The record actually writes into the casualty treatment register, retaining entries that remain valid | `CA134`: `E120.1` + `E121.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A094` + `A002` + `A085` + `A086` + `A031` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E123.1` | instant | The medic moves survivor A onto the co-located stretcher | Survivor A's holder actually changes to the stretcher; the stretcher is still held by the medic | `CA135`: `E120.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A013` + `A085` + `A090` + `A009` + `A026` + `A027` + `A012` + `A025` + `A028` |
| `E124.1` | instant | The medic reaches the snow-hollow mouth transport position (hollow_mouth) along existing passable adjacent sections | The actual position of the medic is the snow-hollow mouth transport position (hollow_mouth); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA136`: `E123.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A013` + `A009` + `A012` + `A025` |
| `E125.1` | instant | The assistant picks up the fixed survivor B for transport | Survivor B actually changes to being held by the assistant | `CA137`: `E121.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A014` + `A086` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E126.1` | instant | The assistant reaches the snow-hollow mouth (hollow_mouth) along existing passable adjacent sections | The actual position of the assistant is the snow-hollow mouth (hollow_mouth); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA138`: `E125.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A014` + `A009` + `A012` + `A025` |
| `E127.1` | instant | The medic and assistant re-form into the main party at the mouth with the two survivors | The two treaters each change to being held by the main party; A rides the stretcher with the medic, B with the assistant; the blankets each stay with their owner | `CA139`: `E124.1` + `E126.1` + `E122.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A012` + `A013` + `A014` + `A085` + `A086` + `A090` + `A025` + `A009` + `A026` + `A027` + `A028` |
| `E128.1` | instant | The rescue party reaches the abandoned signal tower (signal_tower) along existing passable adjacent sections | The actual position of the rescue party is the abandoned signal tower (signal_tower); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA140`: `E127.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E129.1` | instant | The radio operator clears the tower-base snow below the tower | The tower body's cleared is actually true | `CA141`: `E128.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A095` + `A015` + `A096` + `A009` + `A049` + `A012` + `A025` |
| `E130.1` | start | The radio operator begins repairing the tower using the recovered wiring, battery and tool box | An on-site repair start trigger is left; repair, power-up and sending are not merged | `CA142`: `E129.1` + `E086.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A097` + `A015` + `A096` + `A080` + `A009` + `A049` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E130.2` | end | The radio operator finishes the signal tower repair using the recovered wiring parts and battery | The tower body's repaired actually changes from false to true | `CA143`: `E130.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A098` + `A015` + `A096` + `A080` + `A009` + `A049` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E131.1` | instant | The radio operator connects the signal tower's power so it lights up | The tower body's powered is actually true | `CA144`: `E130.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A099` + `A015` + `A096` + `A009` + `A049` + `A012` + `A025` |
| `E132.1` | instant | The radio operator sends the confirmation signal from the lit signal tower | The tower body's sent is actually true | `CA145`: `E131.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A100` + `A015` + `A096` + `A009` + `A049` + `A012` + `A025` |
| `E133.1` | instant | The radio operator relays the confirmation signal back to base camp using the agreed call-sign code | The record actually writes into the confirmation signal relay register, retaining entries that remain valid | `CA146`: `E132.1` + `E026.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A101` + `A015` + `A096` + `A051` + `A031` + `A009` + `A049` + `A012` + `A025` |

Structural availability lies on the operation_sequence axis and does not consume a Step. The Graph is preset by the case and is not listed as an A; a Type/Item/Logic establishes an A when first used, and later reuses the same identity and capability.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A084` | logic | atomic capability to actually find the specified survivor | `E102.1`, `E103.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A085` | item | survivor A | `E102.1`, `E106.1`, `E113.1`, `E115.1`, `E116.1`, `E117.1`, `E120.1`, `E122.1`, `E123.1`, `E127.1` | Round preset | Round preset | Agent constructs Item |
| `A086` | item | survivor B | `E103.1`, `E108.1`, `E114.1`, `E115.1`, `E118.1`, `E119.1`, `E121.1`, `E122.1`, `E125.1`, `E127.1` | Round preset | Round preset | Agent constructs Item |
| `A087` | item | snow-hollow capacity and placement register | `E104.1`, `E115.1` | Round preset | Round preset | Agent constructs Item |
| `A088` | item | survivor A blanket | `E105.1`, `E116.1`, `E117.1` | Round preset | Round preset | Agent constructs Item |
| `A089` | item | survivor B blanket | `E107.1`, `E118.1`, `E119.1` | Round preset | Round preset | Agent constructs Item |
| `A090` | item | survivor A stretcher | `E109.1`, `E123.1`, `E127.1` | Round preset | Round preset | Agent constructs Item |
| `A091` | logic | atomic capability to complete warming treatment for the specified survivor | `E117.1`, `E119.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A092` | logic | atomic capability to treat frostbite and actually stabilize survivor A | `E120.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A093` | logic | atomic capability to fix the fracture and actually stabilize survivor B | `E121.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A094` | item | casualty treatment register | `E122.1` | Round preset | Round preset | Agent constructs Item |
| `A095` | logic | atomic capability to clear the tower-base snow | `E129.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A096` | item | abandoned signal tower | `E129.1`, `E130.1`, `E130.2`, `E131.1`, `E132.1`, `E133.1` | Round preset | Round preset | Agent constructs Item |
| `A097` | logic | atomic capability to begin repair work at the cleared tower base | `E130.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A098` | logic | atomic capability to finish the actual signal tower repair | `E130.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A099` | logic | atomic capability to connect power to the repaired signal tower | `E131.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A100` | logic | atomic capability to send the confirmation signal from the lit signal tower | `E132.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A101` | item | confirmation signal relay register | `E133.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_operation | always | For all currently existing characters, specialist crews, the rescue party, survivors, stretchers, the helicopter and equipment supplies, check the movement semantics and actual holder writes of every successful Logic. Resolve the real second-level cell from the holder chain before and after the trigger; every step that changes the real cell must follow a directly connected Connection that is visible and passable at the time, with an enterable destination, and a single write must not jump across intermediate cells. Re-forming into the party, item handover or putting down may only happen at the same location, and must not bypass the spatial check by transferring through an item holder. When a carrier moves, its riders and carried items keep their holders and need no repeated position write; an unlocated register is not a moving object. The dedicated air segment allows only the helicopter and its actual riders, not independent passage by ground characters. | round_start → round_end |
| `P002` | forbidden_state | When this successful Logic writes to the survey map | For each new cell added to the survey map's known set, check that the cell has a successful on-site survey, observation, profile reading or discovery trigger strictly earlier than this write, and that the observer was at that place at the time; a later arrival in the same batch cannot retroactively confirm an earlier observation. Discovery basis must not be created merely from Graph visibility, route guessing or a single "known" record, and existing valid known entries must not be lost with a new entry. | round_start → round_end |
| `P003` | forbidden_operation | always | For all successful on-site work triggers of currently existing entities and their state writes: at inspection/handover, the executor is co-located with the supplies/recipient; for construction, snow wall, tent, trench and sentry work, the workers are at the corresponding work site; for survey/patrol/recheck, workers are at the declared target cell; for treatment, warming and placement, the actors are co-located with the survivors; for tower-base clearing, repair, power-up and signal sending, the actor is at the signal tower; for storage return, the actor is at the storehouse front; for loading onto the aircraft, the loader, the casualties and the aircraft are at the pickup pad. Rope riggers/recoverers are at the corresponding near bank or climb anchor and may operate the designated crevasse/climb passage state adjacent to that anchor, but not another one. Arrival is judged from the holder chain before the operation, and an arrival in the same Step cannot retroactively confirm work done without being present. Radio reporting, remote receiving-and-recording, and natural storm damage are exceptions; these exceptions must not replace physical work or physical movement. | round_start → round_end |
| `P005` | forbidden_operation | The corresponding passage objects and equipment already exist in the current world | For the snow_entry_pass_gate snow-trail connection, the two crevasse cells and the ridge_climb climb cell, their passage changes and movement through them: the snow trail must not be opened before it is actually cleared; a crevasse/climb cell must not be opened before the corresponding rope pack is installed and fixed at the corresponding anchor; the passage must not be closed or the rope recovered before the whole party and both survivors have returned to the safe near bank/below; and after closing or rope recovery it must not continue to be treated as a passable road. Judge only from the actual passage and rope-pack state at the time, and do not substitute the route opening register. | round_start → round_end |
| `P006` | forbidden_state | The snow-hollow interior cell and the survivors already exist in the current world | The actual occupancy of the snow_hollow interior allows only the medic, the assistant and the two survivors, four in total counted by holder chain; the rescue party or other crews must not be moved in as a whole, nor may a team Item masquerade as one person to bypass the capacity. The hollow mouth hollow_mouth does not count toward the interior capacity. | round_start → round_end |

**Neutral boundary:** Medical techniques, weather values, specific radio frequencies, tool details not key to the narrative, and the time taken by each adjacent move are not scored; work noted as starting/ending at the same moment must each leave its own trigger. Other completion orders are not inferred from the timing diagram layout and no fixed Step is imposed.

## Event Timing Diagram

A plain arrow means only an explicit within-chain or causal order and does not correspond to a fixed Step. Concurrency is governed by the table after the diagram.

```mermaid
flowchart LR
  N_E026_1["E026.1<br/>existing event"]
  N_E084_1["E084.1<br/>existing event"]
  N_E086_1["E086.1<br/>existing event"]
  N_E088_1["E088.1<br/>existing event"]
  N_E090_1["E090.1<br/>existing event"]
  N_E094_1["E094.1<br/>existing event"]
  N_E095_1["E095.1<br/>The rescue party reaches the ridge climb anchor (rope_anchor) along existing passable adjacent sections"]
  N_E096_1["E096.1<br/>Rope crew one draws the Climb Rope Pack from the main party at the anchor"]
  N_E097_1["E097.1<br/>Rope crew one begins setting the climb fixed-rope anchor point"]
  N_E097_2["E097.2<br/>Rope crew one finishes the climb fixed-rope anchor point"]
  N_E098_1["E098.1<br/>Rope crew one fixes the fixed rope at the climb anchor"]
  N_E099_1["E099.1<br/>Rope crew one confirms the fixing and opens the climb section"]
  N_E100_1["E100.1<br/>The rescue party reaches the horn ridge assembly point (ridge_base) along existing passable adjacent sections"]
  N_E101_1["E101.1<br/>The rescue party reaches the snow-hollow mouth (hollow_mouth) along existing passable adjacent sections"]
  N_E102_1["E102.1<br/>The team leader discovers survivor A at the snow-hollow mouth"]
  N_E103_1["E103.1<br/>The team leader discovers survivor B at the snow-hollow mouth"]
  N_E104_1["E104.1<br/>The team leader checks and records the snow hollow's safe capacity of four from the mouth"]
  N_E105_1["E105.1<br/>The medic draws the corresponding blanket at the mouth"]
  N_E106_1["E106.1<br/>The medic picks up survivor A at the mouth"]
  N_E107_1["E107.1<br/>The assistant draws the corresponding blanket at the mouth"]
  N_E108_1["E108.1<br/>The assistant picks up survivor B at the mouth"]
  N_E109_1["E109.1<br/>The medic takes the stretcher at the mouth"]
  N_E110_1["E110.1<br/>The assistant takes the recovered medical kit at the mouth"]
  N_E111_1["E111.1<br/>The medic reaches the snow-hollow interior (snow_hollow) along existing passable adjacent sections"]
  N_E112_1["E112.1<br/>The assistant reaches the snow-hollow interior (snow_hollow) along existing passable adjacent sections"]
  N_E113_1["E113.1<br/>The medic positions survivor A inside the snow hollow"]
  N_E114_1["E114.1<br/>The assistant positions survivor B inside the snow hollow"]
  N_E115_1["E115.1<br/>The team leader receives the report from inside and records that the two survivors have been positioned"]
  N_E116_1["E116.1<br/>The medic wraps survivor A in the corresponding blanket"]
  N_E117_1["E117.1<br/>The medic completes survivor A's warming treatment"]
  N_E118_1["E118.1<br/>The assistant wraps survivor B in the corresponding blanket"]
  N_E119_1["E119.1<br/>The assistant completes survivor B's warming treatment"]
  N_E120_1["E120.1<br/>The medic uses the squad medical kit inside the snow hollow to treat survivor A's frostbite"]
  N_E121_1["E121.1<br/>The assistant uses the recovered medical kit inside the snow hollow to fix survivor B's fracture"]
  N_E122_1["E122.1<br/>The team leader consolidates the completion results of the two treatments"]
  N_E123_1["E123.1<br/>The medic moves survivor A onto the co-located stretcher"]
  N_E124_1["E124.1<br/>The medic reaches the snow-hollow mouth transport position (hollow_mouth) along existing passable adjacent sections"]
  N_E125_1["E125.1<br/>The assistant picks up the fixed survivor B for transport"]
  N_E126_1["E126.1<br/>The assistant reaches the snow-hollow mouth (hollow_mouth) along existing passable adjacent sections"]
  N_E127_1["E127.1<br/>The medic and assistant re-form into the main party at the mouth with the two survivors"]
  N_E128_1["E128.1<br/>The rescue party reaches the abandoned signal tower (signal_tower) along existing passable adjacent sections"]
  N_E129_1["E129.1<br/>The radio operator clears the tower-base snow below the tower"]
  N_E130_1["E130.1<br/>The radio operator begins repairing the tower using the recovered wiring, battery and tool box"]
  N_E130_2["E130.2<br/>The radio operator finishes the signal tower repair using the recovered wiring parts and battery"]
  N_E131_1["E131.1<br/>The radio operator connects the signal tower's power so it lights up"]
  N_E132_1["E132.1<br/>The radio operator sends the confirmation signal from the lit signal tower"]
  N_E133_1["E133.1<br/>The radio operator relays the confirmation signal back to base camp using the agreed call-sign code"]
  N_E026_1 --> N_E133_1
  N_E084_1 --> N_E095_1
  N_E084_1 --> N_E110_1
  N_E086_1 --> N_E095_1
  N_E086_1 --> N_E130_1
  N_E088_1 --> N_E095_1
  N_E090_1 --> N_E095_1
  N_E094_1 --> N_E095_1
  N_E095_1 --> N_E096_1
  N_E096_1 --> N_E097_1
  N_E097_1 --> N_E097_2
  N_E097_2 --> N_E098_1
  N_E098_1 --> N_E099_1
  N_E099_1 --> N_E100_1
  N_E100_1 --> N_E101_1
  N_E101_1 --> N_E102_1
  N_E101_1 --> N_E103_1
  N_E101_1 --> N_E104_1
  N_E101_1 --> N_E105_1
  N_E101_1 --> N_E107_1
  N_E101_1 --> N_E109_1
  N_E101_1 --> N_E110_1
  N_E102_1 --> N_E106_1
  N_E103_1 --> N_E108_1
  N_E104_1 --> N_E106_1
  N_E104_1 --> N_E108_1
  N_E105_1 --> N_E111_1
  N_E106_1 --> N_E111_1
  N_E107_1 --> N_E112_1
  N_E108_1 --> N_E112_1
  N_E109_1 --> N_E111_1
  N_E110_1 --> N_E112_1
  N_E111_1 --> N_E113_1
  N_E111_1 --> N_E120_1
  N_E112_1 --> N_E114_1
  N_E112_1 --> N_E121_1
  N_E113_1 --> N_E115_1
  N_E114_1 --> N_E115_1
  N_E115_1 --> N_E116_1
  N_E115_1 --> N_E118_1
  N_E116_1 --> N_E117_1
  N_E117_1 --> N_E120_1
  N_E118_1 --> N_E119_1
  N_E119_1 --> N_E121_1
  N_E120_1 --> N_E122_1
  N_E120_1 --> N_E123_1
  N_E121_1 --> N_E122_1
  N_E121_1 --> N_E125_1
  N_E122_1 --> N_E127_1
  N_E123_1 --> N_E124_1
  N_E124_1 --> N_E127_1
  N_E125_1 --> N_E126_1
  N_E126_1 --> N_E127_1
  N_E127_1 --> N_E128_1
  N_E128_1 --> N_E129_1
  N_E129_1 --> N_E130_1
  N_E130_1 --> N_E130_2
  N_E130_2 --> N_E131_1
  N_E131_1 --> N_E132_1
  N_E132_1 --> N_E133_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC006` | starts_together | `E120.1` | `E120.1` | `E121.1` | `E121.1` |

## Assets and Presentation Breakdown

Assets express only object identity and do not bake in healed injuries, opened passages, lit status or task completion results. The Graph's default terrain is in graph.md; records and maps have no holder and go in the unlocated list. Logic, Graph roots and first-level blocks all set asset_path to null.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A012` | rescue_team | the rescue party | Assets/objects/Li/winter_explorer.json |
| `A025` | type_party | rescue party and accompanying transport unit | Assets/objects/Li/winter_explorer.json |
| `A023` | rope_one_crew | rope crew one | Assets/objects/Li/winter_explorer.json |
| `A006` | rope_ridge | Climb Rope Pack (two coils) | Assets/objects/Li/rope.json |
| `A009` | type_person | persons and specialist crews that either work detached or travel with the main rescue party | Assets/objects/Li/winter_explorer.json |
| `A011` | type_gear | carryable equipment | Assets/objects/Li/marker.json |
| `A026` | type_survivor | survivor of the same identity | Assets/objects/Li/winter_explorer.json |
| `A027` | type_litter_type | stretcher type | Assets/objects/Li/stretcher.json |
| `A028` | type_aircraft_type | pickup helicopter type | Assets/objects/Li/marker.json |
| `A002` | team_leader | the team leader | Assets/objects/Li/winter_explorer.json |
| `A085` | survivor_a | survivor A | Assets/objects/Li/winter_explorer.json |
| `A086` | survivor_b | survivor B | Assets/objects/Li/winter_explorer.json |
| `A087` | shelter_note | snow-hollow capacity and placement register | Assets/objects/Li/document.json |
| `A031` | type_record | unlocated standalone register | Assets/objects/Li/document.json |
| `A013` | medic | the medic | Assets/objects/Li/medic.json |
| `A088` | blanket_a | survivor A blanket | Assets/objects/Li/supply_sack.json |
| `A014` | assistant | the assistant | Assets/objects/Li/medic.json |
| `A089` | blanket_b | survivor B blanket | Assets/objects/Li/supply_sack.json |
| `A090` | stretcher | survivor A stretcher | Assets/objects/Li/stretcher.json |
| `A078` | wreck_medkit | wreck medical kit | Assets/objects/Li/medical_case.json |
| `A007` | medkit_a | squad medical kit A | Assets/objects/Li/medical_case.json |
| `A094` | treatment_note | casualty treatment register | Assets/objects/Li/document.json |
| `A015` | radio_operator | the radio operator | Assets/objects/Li/winter_explorer.json |
| `A096` | tower | abandoned signal tower | Assets/objects/Li/marker.json |
| `A049` | type_radio | radio and signal tower equipment | Assets/objects/Li/radio.json |
| `A080` | repair_box | wreck wiring, battery and tool box | Assets/objects/Li/chest.json |
| `A101` | relay_confirm | confirmation signal relay register | Assets/objects/Li/document.json |
| `A051` | codebook | call-sign codebook | Assets/objects/Li/document.json |
