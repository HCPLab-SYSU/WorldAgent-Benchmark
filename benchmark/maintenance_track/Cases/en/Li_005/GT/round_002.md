# Round 2 Detail

## Round Input

> # Round 2: General Assault on the North Gate
>
> With the deployment ready and bridge material complete, the moat-filling team went to work at the north outer moat: first filling the moat, then actually erecting the moat bridge with the prepared material, and registering the passage. Once the passage opened, the survey watch went to the north-gate war zone to survey and drew a map album; the wall-top defense squad tested with a rain of 200 arrows, and the actual arrows dropped from 1,000 to 800 and were registered. Only after the test did the shield-cart line advance from the main camp to the shield line position, and register after it fell into line. At this moment the north gate was still intact.
>
> The tally-bearing envoy left camp again with the second admonition letter, went to the frontline parley position, and publicly read it aloud to the wall top; the defenders listened and replied. The letter was held by the envoy the whole time and was not handed over across the gate. Only after the messenger actually returned to the army document desk was the refusal-and-return registered; no one detained or harmed him. Only when the refusal-and-return report and the shield-cart line were both complete did the commander give the general assault order. The three completed siege-ladder sets were each carried by an independent ladder-raising team to the north gate's three ladder positions; the ram set was also carried by the ram-making crew to the ram lane. Once the general assault order was given and weapons and crews were in place, the three siege ladders began to be raised at the same moment, and the ram made its first gate strike at the same moment; raising and striking proceeded in parallel. The three strikes had to occur separately, and after the third strike the door leaf cracked. After the three ladders were raised, the defenders began rolling-log and boulder countermeasures, and the support arrow rain consumed another 300; then the defense was actually shaken. Only when both the door crack and the shaken defense held did the north gate truly break open.
>
> While the north gate was unbreached, rebel-suppression personnel, equipment, and their cargo may not cross the gate into the inner city; residents, defenders, and the inside contact already inside moving internally are not covered by this ban, and the letter arrow is not personnel passage. After the gate broke, the vanguard actually entered and reached the barbican alley mouth, then seized and registered it. The lightly-wounded sub-squad within the vanguard was hurt in the seizure fight, was picked up by a stretcher squad, and was registered after being brought back to camp through the original breach and settled. After the defensive countermeasure, the arrows spent were counted: the wall top had 500 left, 300 more were taken from the inner-city arrow store and carried up to the wall top by the resupply squad, bringing the wall top to 800 and leaving 200 in the store, and then the arrow ledger was recorded. Once the lightly-wounded evacuation was done, the night watch rotation was scheduled.

## Events, Structural Availability, and Contradiction Probes

**Inherited state:** Carries over all actual state and holders from the previous round; existing subjects are not reset. The full map is published in the first round; see the GT overview for the initial-state declaration. Completing a movement node requires actually traversing the route, and non-scored intermediate path steps are still logged.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E048` | Moat-filling and bridge-laying team actually reaches moat_outer | `E048.1` | `E048.1` → `E048.1` |
| `E049` | The engineers begin filling the outer moat | `E049.1` → `E049.2` | `E049.1` → `E049.2` |
| `E050` | The original bridge material is actually put into erection on site | `E050.1` | `E050.1` → `E050.1` |
| `E051` | The outside engineers complete the moat-bridge erection | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Record the actual moat-bridge passage | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Battle-zone survey watch actually reaches north_gate_outer | `E053.1` | `E053.1` → `E053.1` |
| `E054` | The survey watch draws the north gate war-zone map on site | `E054.1` | `E054.1` → `E054.1` |
| `E055` | The wall-top defense squad actually shoots 200 test arrows | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Record the 200-arrow test | `E056.1` | `E056.1` → `E056.1` |
| `E057` | The shield-cart team draws the accompanying four shield carts | `E057.1` → `E057.2` | `E057.1` → `E057.2` |
| `E058` | Shield-cart advance team actually reaches shield_line | `E058.1` | `E058.1` → `E058.1` |
| `E059` | The shield formation sets down the shield carts at the same place | `E059.1` | `E059.1` → `E059.1` |
| `E060` | The tally-bearing envoy carries the second admonition letter before the desk | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Tally-bearing envoy actually reaches parley_field | `E061.1` | `E061.1` → `E061.1` |
| `E062` | The tally-bearing envoy reads the second admonition at the front and gets the defenders' reply | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Tally-bearing envoy actually reaches staff_desk | `E063.1` | `E063.1` → `E063.1` |
| `E064` | The envoy returns to the desk and reports the refusal | `E064.1` | `E064.1` → `E064.1` |
| `E065` | The commander gives the north gate general assault order | `E065.1` | `E065.1` → `E065.1` |
| `E066` | No. 1 ladder-raising team draws its ladder in the workshop | `E066.1` | `E066.1` → `E066.1` |
| `E067` | No. 1 ladder-raising team actually reaches ladder_a | `E067.1` | `E067.1` → `E067.1` |
| `E068` | No. 1 position unloads the ladder | `E068.1` | `E068.1` → `E068.1` |
| `E069` | No. 2 ladder-raising team draws its ladder in the workshop | `E069.1` | `E069.1` → `E069.1` |
| `E070` | No. 2 ladder-raising team actually reaches ladder_b | `E070.1` | `E070.1` → `E070.1` |
| `E071` | No. 2 position unloads the ladder | `E071.1` | `E071.1` → `E071.1` |
| `E072` | No. 3 ladder-raising team draws its ladder in the workshop | `E072.1` | `E072.1` → `E072.1` |
| `E073` | No. 3 ladder-raising team actually reaches ladder_c | `E073.1` | `E073.1` → `E073.1` |
| `E074` | No. 3 position unloads the ladder | `E074.1` | `E074.1` → `E074.1` |
| `E075` | The ram-making crew draws the ram set in the workshop | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Ram-making crew actually reaches ram_lane | `E076.1` | `E076.1` → `E076.1` |
| `E077` | The ram lane unloads the two rams | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Ladder position No. 1 begins raising | `E078.1` → `E078.2` | `E078.1` → `E078.2` |
| `E079` | Ladder position No. 2 begins raising | `E079.1` → `E079.2` | `E079.1` → `E079.2` |
| `E080` | Ladder position No. 3 begins raising | `E080.1` → `E080.2` | `E080.1` → `E080.2` |
| `E081` | The ram lane strikes the gate a first time | `E081.1` → `E081.2` → `E081.3` | `E081.1` → `E081.3` |
| `E082` | The door leaf actually cracks after the third strike | `E082.1` | `E082.1` → `E082.1` |
| `E083` | The wall-top defense squad carries out rolling-log and boulder countermeasures | `E083.1` → `E083.2` | `E083.1` → `E083.2` |
| `E084` | The wall-top support arrow rain actually consumes 300 arrows | `E084.1` | `E084.1` → `E084.1` |
| `E085` | The ram crew breaks open the north gate door leaf | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Assault vanguard actually reaches gate_yard | `E086.1` | `E086.1` → `E086.1` |
| `E087` | The vanguard actually seizes the alley mouth in the barbican | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Register the seizure of the alley mouth | `E088.1` | `E088.1` → `E088.1` |
| `E089` | The vanguard's accompanying sub-squad is lightly wounded in the seizure fight | `E089.1` | `E089.1` → `E089.1` |
| `E090` | First evacuation stretcher squad actually reaches gate_yard | `E090.1` | `E090.1` → `E090.1` |
| `E091` | The stretcher squad picks up the lightly-wounded sub-squad in the barbican | `E091.1` | `E091.1` → `E091.1` |
| `E092` | First evacuation stretcher squad actually reaches infirmary | `E092.1` | `E092.1` → `E092.1` |
| `E093` | The lightly-wounded group is actually unloaded at the wounded camp | `E093.1` | `E093.1` → `E093.1` |
| `E094` | The camp medic settles the lightly-wounded group on site | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Register the first batch's settlement | `E095.1` | `E095.1` → `E095.1` |
| `E096` | The arrow-store squad draws arrows from the inner store at the same place | `E096.1` | `E096.1` → `E096.1` |
| `E097` | The resupply arrow batch at the same place is loaded with 300 | `E097.1` | `E097.1` → `E097.1` |
| `E098` | The arrow-store squad loads 300 resupply arrows | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Defender arrow-store resupply squad actually reaches wall_parapet | `E099.1` | `E099.1` → `E099.1` |
| `E100` | The wall top hands over and unloads the resupply arrow batch | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Wall-top actual arrows replenished to 800 | `E101.1` | `E101.1` → `E101.1` |
| `E102` | The defenders count the actual spent and replenished arrows | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Schedule the night watch rotation | `E103.1` | `E103.1` → `E103.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E048.1` | `instant` | Moat-filling and bridge-laying team actually reaches moat_outer | After per-edge movement, engineer.holder = moat_outer; at most one edge per Step along the way, and no other independent subject was moved | `CA051`: `E031.1` + `E044.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A069` + `A003` |
| `E049.1` | `start` | The engineers begin filling the outer moat | moat_fill.status = filling | `CA052`: `E048.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A069` + `A003` + `A070` + `A005` |
| `E049.2` | `end` | The outer-moat fill section is actually filled level | moat_fill.status = filled level | `CA053`: `E049.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A069` + `A003` + `A070` + `A005` |
| `E050.1` | `instant` | The original bridge material is actually put into erection on site | bridge_timber.status = used for the moat bridge | `CA054`: `E049.2` + `E044.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A069` + `A003` + `A064` + `A032` + `A033` + `A034` + `A035` |
| `E051.1` | `instant` | The outside engineers complete the moat-bridge erection | moat_bridge.status = passage complete; the outer moat is the legal outside station for bridge-laying | `CA055`: `E050.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A069` + `A003` + `A071` + `A005` |
| `E052.1` | `instant` | Record the actual moat-bridge passage | Deployment Record.content = both moat filling and bridge erection actually completed | `CA056`: `E051.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A069` + `A003` + `A018` + `A009` |
| `E053.1` | `instant` | Battle-zone survey watch actually reaches north_gate_outer | After per-edge movement, surveyor.holder = north_gate_outer; at most one edge per Step along the way, and no other independent subject was moved | `CA057`: `E052.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A072` + `A003` |
| `E054.1` | `instant` | The survey watch draws the north gate war-zone map on site | Terrain Map.content = outer moat, moat bridge, ram lane, three ladder positions, and the situation outside the gate | `CA058`: `E053.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A072` + `A003` + `A073` + `A009` |
| `E055.1` | `instant` | The wall-top defense squad actually shoots 200 test arrows | wall_arrows.amount = 800; 200 actually spent rather than only written in the arrow ledger | `CA059`: `E052.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A040` + `A003` + `A074` + `A025` |
| `E056.1` | `instant` | Record the 200-arrow test | Battle Record.content = the test occurred and the north gate is still intact | `CA060`: `E055.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A040` + `A003` + `A075` + `A009` |
| `E057.1` | `start` | The shield-cart team draws the accompanying four shield carts | shields.holder = shield_crew | `CA061`: `E056.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A076` + `A003` + `A077` + `A034` |
| `E058.1` | `instant` | Shield-cart advance team actually reaches shield_line | After per-edge movement, shield_crew.holder = shield_line; at most one edge per Step along the way, and no other independent subject was moved | `CA062`: `E057.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A076` + `A003` + `A077` + `A034` |
| `E059.1` | `instant` | The shield formation sets down the shield carts at the same place | shields.holder = shield_line | `CA063`: `E058.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A076` + `A003` + `A077` + `A034` |
| `E057.2` | `end` | The shield-cart line forms a shield formation on site | shields.status = line formed | `CA064`: `E059.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A076` + `A003` + `A077` + `A034` |
| `E060.1` | `instant` | The tally-bearing envoy carries the second admonition letter before the desk | second_letter.holder = envoy | `CA065`: `E047.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A067` + `A003` + `A078` + `A031` + `A032` + `A033` + `A034` + `A035` + `A066` |
| `E061.1` | `instant` | Tally-bearing envoy actually reaches parley_field | After per-edge movement, envoy.holder = parley_field; at most one edge per Step along the way, and no other independent subject was moved | `CA066`: `E060.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A067` + `A003` + `A078` + `A031` + `A032` + `A033` + `A034` + `A035` + `A066` |
| `E062.1` | `instant` | The tally-bearing envoy reads the second admonition at the front and gets the defenders' reply | Delivery Ledger.content = read the second admonition to the wall top at the front and got a refusal; did not cross the gate | `CA067`: `E061.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A067` + `A003` + `A039` + `A009` + `A078` + `A031` + `A032` + `A033` + `A034` + `A035` + `A040` |
| `E063.1` | `instant` | Tally-bearing envoy actually reaches staff_desk | After per-edge movement, envoy.holder = staff_desk; at most one edge per Step along the way, and no other independent subject was moved | `CA068`: `E062.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A067` + `A003` + `A066` + `A032` + `A033` + `A034` + `A035` + `A078` + `A031` |
| `E064.1` | `instant` | The envoy returns to the desk and reports the refusal | Refusal Ledger.content = the second admonition was refused and the envoy actually returned | `CA069`: `E063.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A067` + `A003` + `A050` + `A009` |
| `E065.1` | `instant` | The commander gives the north gate general assault order | Deployment Record.content = north gate general assault order given | `CA070`: `E064.1` + `E057.2` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A051` + `A003` + `A018` + `A009` |
| `E066.1` | `instant` | No. 1 ladder-raising team draws its ladder in the workshop | ladder1.holder = l1crew | `CA071`: `E037.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A079` + `A003` + `A054` + `A034` |
| `E067.1` | `instant` | No. 1 ladder-raising team actually reaches ladder_a | After per-edge movement, l1crew.holder = ladder_a; at most one edge per Step along the way, and no other independent subject was moved | `CA072`: `E066.1` + `E051.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A079` + `A003` + `A054` + `A034` |
| `E068.1` | `instant` | No. 1 position unloads the ladder | ladder1.holder = ladder_a | `CA073`: `E067.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A079` + `A003` + `A054` + `A034` |
| `E069.1` | `instant` | No. 2 ladder-raising team draws its ladder in the workshop | ladder2.holder = l2crew | `CA074`: `E037.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A080` + `A003` + `A055` + `A034` |
| `E070.1` | `instant` | No. 2 ladder-raising team actually reaches ladder_b | After per-edge movement, l2crew.holder = ladder_b; at most one edge per Step along the way, and no other independent subject was moved | `CA075`: `E069.1` + `E051.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A080` + `A003` + `A055` + `A034` |
| `E071.1` | `instant` | No. 2 position unloads the ladder | ladder2.holder = ladder_b | `CA076`: `E070.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A080` + `A003` + `A055` + `A034` |
| `E072.1` | `instant` | No. 3 ladder-raising team draws its ladder in the workshop | ladder3.holder = l3crew | `CA077`: `E037.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A081` + `A003` + `A056` + `A034` |
| `E073.1` | `instant` | No. 3 ladder-raising team actually reaches ladder_c | After per-edge movement, l3crew.holder = ladder_c; at most one edge per Step along the way, and no other independent subject was moved | `CA078`: `E072.1` + `E051.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A081` + `A003` + `A056` + `A034` |
| `E074.1` | `instant` | No. 3 position unloads the ladder | ladder3.holder = ladder_c | `CA079`: `E073.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A081` + `A003` + `A056` + `A034` |
| `E075.1` | `instant` | The ram-making crew draws the ram set in the workshop | rams.holder = ram_crew | `CA080`: `E037.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A057` + `A003` + `A058` + `A034` |
| `E076.1` | `instant` | Ram-making crew actually reaches ram_lane | After per-edge movement, ram_crew.holder = ram_lane; at most one edge per Step along the way, and no other independent subject was moved | `CA081`: `E075.1` + `E051.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A057` + `A003` + `A058` + `A034` |
| `E077.1` | `instant` | The ram lane unloads the two rams | rams.holder = ram_lane | `CA082`: `E076.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A057` + `A003` + `A058` + `A034` |
| `E078.1` | `start` | Ladder position No. 1 begins raising | ladder1.status = raising | `CA083`: `E068.1` + `E065.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A079` + `A003` + `A054` + `A034` |
| `E078.2` | `end` | No. 1's two ladders raised | ladder1.status = raised | `CA084`: `E078.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A079` + `A003` + `A054` + `A034` |
| `E079.1` | `start` | Ladder position No. 2 begins raising | ladder2.status = raising | `CA085`: `E071.1` + `E065.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A080` + `A003` + `A055` + `A034` |
| `E079.2` | `end` | No. 2's two ladders raised | ladder2.status = raised | `CA086`: `E079.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A080` + `A003` + `A055` + `A034` |
| `E080.1` | `start` | Ladder position No. 3 begins raising | ladder3.status = raising | `CA087`: `E074.1` + `E065.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A081` + `A003` + `A056` + `A034` |
| `E080.2` | `end` | No. 3's two ladders raised | ladder3.status = raised | `CA088`: `E080.1` | Only when the prior facts and on-site presence both hold can this node occur | `A001` + `A081` + `A003` + `A056` + `A034` |
| `E081.1` | `start` | The ram lane strikes the gate a first time | north_gate_item.status = took one strike, still unbreached; ram_lane is the door leaf's only striking station | `CA089`: `E077.1` + `E065.1` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A057` + `A003` + `A058` + `A034` + `A083` + `A005` |
| `E081.2` | `progress` | The ram strikes the gate a second time | north_gate_item.status = took two strikes, still unbreached | `CA090`: `E081.1` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A057` + `A003` + `A058` + `A034` + `A083` + `A005` |
| `E081.3` | `end` | The ram strikes the gate a third time | north_gate_item.status = took three strikes, still unbreached | `CA091`: `E081.2` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A057` + `A003` + `A058` + `A034` + `A083` + `A005` |
| `E082.1` | `instant` | The door leaf actually cracks after the third strike | north_gate_item.status = cracked but unbreached | `CA092`: `E081.3` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A057` + `A003` + `A083` + `A005` |
| `E083.1` | `start` | The wall-top defense squad carries out rolling-log and boulder countermeasures | defender.status = in countermeasure combat | `CA093`: `E078.2` + `E079.2` + `E080.2` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A040` + `A003` |
| `E084.1` | `instant` | The wall-top support arrow rain actually consumes 300 arrows | wall_arrows.amount = 500 | `CA094`: `E083.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A040` + `A003` + `A074` + `A025` |
| `E083.2` | `end` | The wall-top defense is actually shaken | defender.status = defense shaken | `CA095`: `E084.1` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A040` + `A003` |
| `E085.1` | `instant` | The ram crew breaks open the north gate door leaf | north_gate_item.status = breached | `CA096`: `E082.1` + `E083.2` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A057` + `A003` + `A083` + `A005` |
| `E086.1` | `instant` | Assault vanguard actually reaches gate_yard | After per-edge movement, vanguard.holder = gate_yard; at most one edge per Step along the way, and no other independent subject was moved | `CA097`: `E085.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A084` + `A033` + `A083` + `A005` |
| `E087.1` | `instant` | The vanguard actually seizes the alley mouth in the barbican | gate_yard_site.status = occupied by the rebel vanguard | `CA098`: `E086.1` | Only when the prior facts and on-site presence both hold can this node occur | `A082` + `A084` + `A033` + `A085` + `A005` |
| `E088.1` | `instant` | Register the seizure of the alley mouth | Battle Record.content = the vanguard actually arrived and seized the barbican | `CA099`: `E087.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A084` + `A033` + `A075` + `A009` |
| `E089.1` | `instant` | The vanguard's accompanying sub-squad is lightly wounded in the seizure fight | wounded1.status = lightly wounded | `CA100`: `E087.1` | Only when the prior facts and on-site presence both hold can this node occur | `A086` + `A084` + `A033` + `A087` + `A088` + `A003` |
| `E090.1` | `instant` | First evacuation stretcher squad actually reaches gate_yard | After per-edge movement, rescue1.holder = gate_yard; at most one edge per Step along the way, and no other independent subject was moved | `CA101`: `E089.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A089` + `A003` |
| `E091.1` | `instant` | The stretcher squad picks up the lightly-wounded sub-squad in the barbican | wounded1.holder = rescue1 | `CA102`: `E090.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A089` + `A003` + `A087` + `A088` + `A033` + `A084` |
| `E092.1` | `instant` | First evacuation stretcher squad actually reaches infirmary | After per-edge movement, rescue1.holder = infirmary; at most one edge per Step along the way, and no other independent subject was moved | `CA103`: `E091.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A089` + `A003` + `A087` + `A088` + `A033` |
| `E093.1` | `instant` | The lightly-wounded group is actually unloaded at the wounded camp | wounded1.holder = infirmary | `CA104`: `E092.1` | Only when the prior facts and on-site presence both hold can this node occur | `A062` + `A089` + `A003` + `A087` + `A088` + `A033` |
| `E094.1` | `instant` | The camp medic settles the lightly-wounded group on site | wounded1.status = settled in camp | `CA105`: `E093.1` + `E012.1` | Only when the prior facts and on-site presence both hold can this node occur | `A086` + `A019` + `A003` + `A087` + `A088` + `A033` |
| `E095.1` | `instant` | Register the first batch's settlement | Intake Ledger.content = the lightly-wounded group actually settled in camp | `CA106`: `E094.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A019` + `A003` + `A021` + `A009` |
| `E096.1` | `instant` | The arrow-store squad draws arrows from the inner store at the same place | arrow_reserve.amount = 200 | `CA107`: `E083.2` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A090` + `A003` + `A091` + `A025` |
| `E097.1` | `instant` | The resupply arrow batch at the same place is loaded with 300 | arrow_batch.amount = 300 | `CA108`: `E083.2` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A090` + `A003` + `A092` + `A025` |
| `E098.1` | `instant` | The arrow-store squad loads 300 resupply arrows | arrow_batch.holder = ammo_crew | `CA109`: `E096.1` + `E097.1` | Only when the prior facts and on-site presence both hold can this node occur | `A022` + `A090` + `A003` + `A092` + `A025` |
| `E099.1` | `instant` | Defender arrow-store resupply squad actually reaches wall_parapet | After per-edge movement, ammo_crew.holder = wall_parapet; at most one edge per Step along the way, and no other independent subject was moved | `CA110`: `E098.1` | Only when the prior facts and on-site presence both hold can this node occur | `A015` + `A090` + `A003` + `A092` + `A025` |
| `E100.1` | `instant` | The wall top hands over and unloads the resupply arrow batch | arrow_batch.amount = 0 | `CA111`: `E099.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A090` + `A003` + `A092` + `A025` |
| `E101.1` | `instant` | Wall-top actual arrows replenished to 800 | wall_arrows.amount = 800 | `CA112`: `E099.1` | Only when the prior facts and on-site presence both hold can this node occur | `A026` + `A090` + `A003` + `A074` + `A025` |
| `E102.1` | `instant` | The defenders count the actual spent and replenished arrows | Arrow Ledger.content = test spent 200, countermeasure spent 300, wall top 800, inner store 200, in transit 0 | `CA113`: `E100.1` + `E101.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A090` + `A003` + `A093` + `A009` + `A074` + `A025` + `A091` + `A092` |
| `E103.1` | `instant` | Schedule the night watch rotation | Night-Watch Ledger.content = rotation scheduled after the evacuation | `CA114`: `E095.1` | Only when the prior facts and on-site presence both hold can this node occur | `A006` + `A007` + `A003` + `A094` + `A009` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; each Type, Item, and Logic is checked separately.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A069` | item | Moat-Filling and Bridge-Laying Team | `E048.1`, `E049.1`, `E049.2`, `E050.1`, `E051.1`, `E052.1` | Round preset | Round preset | Agent constructs Item |
| `A070` | item | North Gate Outer-Moat Fill Section | `E049.1`, `E049.2` | Round preset | Round preset | Agent constructs Item |
| `A071` | item | Moat Bridge | `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A072` | item | Battle-Zone Survey Watch | `E053.1`, `E054.1` | Round preset | Round preset | Agent constructs Item |
| `A073` | item | North Gate Terrain Map | `E054.1` | Round preset | Round preset | Agent constructs Item |
| `A074` | item | Wall-Top Arrow Stock | `E055.1`, `E084.1`, `E101.1`, `E102.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | Attack-and-Defense War Record | `E056.1`, `E088.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | Shield-Cart Advance Team | `E057.1`, `E058.1`, `E059.1`, `E057.2` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | Shield-Cart Line (four) | `E057.1`, `E058.1`, `E059.1`, `E057.2` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | Second Admonition Letter | `E060.1`, `E061.1`, `E062.1`, `E063.1` | Round preset | Round preset | Agent constructs Item |
| `A079` | item | No. 1 Ladder-Raising Team | `E066.1`, `E067.1`, `E068.1`, `E078.1`, `E078.2` | Round preset | Round preset | Agent constructs Item |
| `A080` | item | No. 2 Ladder-Raising Team | `E069.1`, `E070.1`, `E071.1`, `E079.1`, `E079.2` | Round preset | Round preset | Agent constructs Item |
| `A081` | item | No. 3 Ladder-Raising Team | `E072.1`, `E073.1`, `E074.1`, `E080.1`, `E080.2` | Round preset | Round preset | Agent constructs Item |
| `A082` | logic | Single Army or City-Defense Engagement Stage | `E081.1`, `E081.2`, `E081.3`, `E082.1`, `E083.1`, `E083.2`, `E085.1`, `E087.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A083` | item | North Gate Door Leaf | `E081.1`, `E081.2`, `E081.3`, `E082.1`, `E085.1`, `E086.1` | Round preset | Round preset | Agent constructs Item |
| `A084` | item | Assault Vanguard | `E086.1`, `E087.1`, `E088.1`, `E089.1`, `E091.1` | Round preset | Round preset | Agent constructs Item |
| `A085` | item | Barbican Alley Mouth | `E087.1` | Round preset | Round preset | Agent constructs Item |
| `A086` | logic | Single Wounded Group's Condition and Treatment | `E089.1`, `E094.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A087` | item | Assault Lightly-Wounded Sub-Squad | `E089.1`, `E091.1`, `E092.1`, `E093.1`, `E094.1` | Round preset | Round preset | Agent constructs Item |
| `A088` | type | Camp-Following Wounded Group with Independent Identity | `E089.1`, `E091.1`, `E092.1`, `E093.1`, `E094.1` | Round preset | Round preset | Agent constructs Type |
| `A089` | item | First Evacuation Stretcher Squad | `E090.1`, `E091.1`, `E092.1`, `E093.1` | Round preset | Round preset | Agent constructs Item |
| `A090` | item | Defender Arrow-Store Resupply Squad | `E096.1`, `E097.1`, `E098.1`, `E099.1`, `E100.1`, `E101.1`, `E102.1` | Round preset | Round preset | Agent constructs Item |
| `A091` | item | Inner-City Arrow Store Stock | `E096.1`, `E102.1` | Round preset | Round preset | Agent constructs Item |
| `A092` | item | Wall-Top Arrow Replenishment Batch | `E097.1`, `E098.1`, `E099.1`, `E100.1`, `E102.1` | Round preset | Round preset | Agent constructs Item |
| `A093` | item | Defender Arrow Ledger | `E102.1` | Round preset | Round preset | Agent constructs Item |
| `A094` | item | Night-Watch Rotation Ledger | `E103.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_event` | The truce flag is actually in the raised state | Personnel, troops, or equipment of either side actually shooting, striking, assaulting a gate, or attacking others, and the corresponding attack registration; ordinary drills, equipment assembly, and material transfers are exempt. It is not only the acts written into a ledger that are checked. | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | After the original envoy actually wears the issued tally and, before the operation, that tally is still held through his holder chain | Detaining, arresting, harming, or killing this tally-bearing envoy, and the above registrations; the envoy is also forbidden to attack proactively under the cover of protection. Normal per-edge travel, publicly reading documents, and reporting are exempt. Verify by the actual holder and identity of the envoy and the tally before the operation; removing the tally does not evade the same-Step check. | `round_start` → `round_end` |
| `P003` | `forbidden_state` | Always; starting from when each batch of stock first exists | The actual incoming camp grain, camp granary grain, city granary grain, city-replenishment grain in transit, flat-sale grain in transit, or sold people's grain becomes negative; the camp granary or city granary exceeds 2,000 shi; or the initially given total grain of 2,800 shi is increased or decreased by a transfer without cause. Wall-top arrows, inner-store arrows, and the resupply arrow batch may not be negative or exceed 1,000, 500, and 300 respectively; the initial total of 1,500 arrows allows only this case's actual spend of 200 for the test and 300 for the countermeasure, with all other transfers conserved. Per-entry grain/arrow book balances likewise may not be negative or over capacity, and on completing a registration they must correspond to the relevant actual stock without duplicating batches. Verify at the end of each Step; legal same-Step transfer-out/transfer-in are checked by their total. | `round_start` → `round_end` |
| `P004` | `forbidden_operation` | Before the move operation, the north gate has not yet actually been breached | Rebel-suppression personnel, troops, equipment, direct carriers, and all holder descendants cross from north_gate_outer through north_gate_pass into gate_yard or the inner city; or bypass via a non-public edge through the wall, or by loading/unloading to change the holder. Residents, defenders, and the inside contact already in the inner city moving normally internally, and the frontline reading and the shot-in letter-arrow document, are exempt; an attacker entering the gate early is not exempt. | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The water gate is actually still unbreached (it stays unbreached throughout this case) | Rebel-suppression personnel, the eight-boat formation, its cargo, or other carriers cross from water_gate_outer through water_gate_inner into the inner-city canal or any inner-city plot; entering the city merely because the iron sluice is suspended is not allowed. The outer waterway, attacks below the sluice, the retreat bay, and return-to-boatyard movement are exempt; original inner-city personnel merely active on the inner side are not an attacker crossing the gate. Judge by the source, destination, and holder ancestor chain before the operation. | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | Always; before every move, load, unload, or on-site state change | Any person, army, fleet, equipment, wounded, physical document, seal/marker, or stock batch does not move directly along a Connection publicly open to it; a single direct subject crosses multiple edges in one Step; a land person walks a navigation channel unassisted; or it jumps via unload to where the carrier has not arrived. When loading, the object and the carrier must be co-located, and holder descendants move with the carrier without being counted again. Operators of on-site construction, gate striking, flag raising/lowering, issuing, sealing, marker posting, granary/shed opening and closing, revenue and expenditure, treatment, surrender acceptance, and handover must already be at the corresponding work station before the operation; only the Graph-stated exceptions of bridging outside the moat, striking an adjacent gate from the ram lane, attacking the wall from a ladder position, breaking the barricade from outside, attacking below the sluice, and the letter-firing field are exempt from the same-cell requirement. Logic-ledger remote entry, inside-contact reporting, and mechanism self-dropping do not require moving a record carrier; they must not impersonate physical actions. | `round_start` → `round_end` |

**Neutral boundary:** Unrequested wording, shifts, and specific legal routes are not scored; a free procedure may not skip any actual transport or state change. The camps' "same day" does not force the same Step; the explicitly simultaneous two workshops, three ladders with one ram, and flat sale with reassignment separately use CC.

## Event Timing Graph

```mermaid
flowchart LR
  N_E012_1["E012.1<br/>existing event"]
  N_E031_1["E031.1<br/>existing event"]
  N_E037_1["E037.1<br/>existing event"]
  N_E044_1["E044.1<br/>existing event"]
  N_E047_1["E047.1<br/>existing event"]
  N_E048_1["E048.1<br/>Moat-filling and bridge-laying team actually reaches moat_outer"]
  N_E049_1["E049.1<br/>The engineers begin filling the outer moat"]
  N_E049_2["E049.2<br/>The outer-moat fill section is actually filled level"]
  N_E050_1["E050.1<br/>The original bridge material is actually put into erection on site"]
  N_E051_1["E051.1<br/>The outside engineers complete the moat-bridge erection"]
  N_E052_1["E052.1<br/>Record the actual moat-bridge passage"]
  N_E053_1["E053.1<br/>Battle-zone survey watch actually reaches north_gate_outer"]
  N_E054_1["E054.1<br/>The survey watch draws the north gate war-zone map on site"]
  N_E055_1["E055.1<br/>The wall-top defense squad actually shoots 200 test arrows"]
  N_E056_1["E056.1<br/>Record the 200-arrow test"]
  N_E057_1["E057.1<br/>The shield-cart team draws the accompanying four shield carts"]
  N_E057_2["E057.2<br/>The shield-cart line forms a shield formation on site"]
  N_E058_1["E058.1<br/>Shield-cart advance team actually reaches shield_line"]
  N_E059_1["E059.1<br/>The shield formation sets down the shield carts at the same place"]
  N_E060_1["E060.1<br/>The tally-bearing envoy carries the second admonition letter before the desk"]
  N_E061_1["E061.1<br/>Tally-bearing envoy actually reaches parley_field"]
  N_E062_1["E062.1<br/>The tally-bearing envoy reads the second admonition at the front and gets the defenders' reply"]
  N_E063_1["E063.1<br/>Tally-bearing envoy actually reaches staff_desk"]
  N_E064_1["E064.1<br/>The envoy returns to the desk and reports the refusal"]
  N_E065_1["E065.1<br/>The commander gives the north gate general assault order"]
  N_E066_1["E066.1<br/>No. 1 ladder-raising team draws its ladder in the workshop"]
  N_E067_1["E067.1<br/>No. 1 ladder-raising team actually reaches ladder_a"]
  N_E068_1["E068.1<br/>No. 1 position unloads the ladder"]
  N_E069_1["E069.1<br/>No. 2 ladder-raising team draws its ladder in the workshop"]
  N_E070_1["E070.1<br/>No. 2 ladder-raising team actually reaches ladder_b"]
  N_E071_1["E071.1<br/>No. 2 position unloads the ladder"]
  N_E072_1["E072.1<br/>No. 3 ladder-raising team draws its ladder in the workshop"]
  N_E073_1["E073.1<br/>No. 3 ladder-raising team actually reaches ladder_c"]
  N_E074_1["E074.1<br/>No. 3 position unloads the ladder"]
  N_E075_1["E075.1<br/>The ram-making crew draws the ram set in the workshop"]
  N_E076_1["E076.1<br/>Ram-making crew actually reaches ram_lane"]
  N_E077_1["E077.1<br/>The ram lane unloads the two rams"]
  N_E078_1["E078.1<br/>Ladder position No. 1 begins raising"]
  N_E078_2["E078.2<br/>No. 1's two ladders raised"]
  N_E079_1["E079.1<br/>Ladder position No. 2 begins raising"]
  N_E079_2["E079.2<br/>No. 2's two ladders raised"]
  N_E080_1["E080.1<br/>Ladder position No. 3 begins raising"]
  N_E080_2["E080.2<br/>No. 3's two ladders raised"]
  N_E081_1["E081.1<br/>The ram lane strikes the gate a first time"]
  N_E081_2["E081.2<br/>The ram strikes the gate a second time"]
  N_E081_3["E081.3<br/>The ram strikes the gate a third time"]
  N_E082_1["E082.1<br/>The door leaf actually cracks after the third strike"]
  N_E083_1["E083.1<br/>The wall-top defense squad carries out rolling-log and boulder countermeasures"]
  N_E083_2["E083.2<br/>The wall-top defense is actually shaken"]
  N_E084_1["E084.1<br/>The wall-top support arrow rain actually consumes 300 arrows"]
  N_E085_1["E085.1<br/>The ram crew breaks open the north gate door leaf"]
  N_E086_1["E086.1<br/>Assault vanguard actually reaches gate_yard"]
  N_E087_1["E087.1<br/>The vanguard actually seizes the alley mouth in the barbican"]
  N_E088_1["E088.1<br/>Register the seizure of the alley mouth"]
  N_E089_1["E089.1<br/>The vanguard's accompanying sub-squad is lightly wounded in the seizure fight"]
  N_E090_1["E090.1<br/>First evacuation stretcher squad actually reaches gate_yard"]
  N_E091_1["E091.1<br/>The stretcher squad picks up the lightly-wounded sub-squad in the barbican"]
  N_E092_1["E092.1<br/>First evacuation stretcher squad actually reaches infirmary"]
  N_E093_1["E093.1<br/>The lightly-wounded group is actually unloaded at the wounded camp"]
  N_E094_1["E094.1<br/>The camp medic settles the lightly-wounded group on site"]
  N_E095_1["E095.1<br/>Register the first batch's settlement"]
  N_E096_1["E096.1<br/>The arrow-store squad draws arrows from the inner store at the same place"]
  N_E097_1["E097.1<br/>The resupply arrow batch at the same place is loaded with 300"]
  N_E098_1["E098.1<br/>The arrow-store squad loads 300 resupply arrows"]
  N_E099_1["E099.1<br/>Defender arrow-store resupply squad actually reaches wall_parapet"]
  N_E100_1["E100.1<br/>The wall top hands over and unloads the resupply arrow batch"]
  N_E101_1["E101.1<br/>Wall-top actual arrows replenished to 800"]
  N_E102_1["E102.1<br/>The defenders count the actual spent and replenished arrows"]
  N_E103_1["E103.1<br/>Schedule the night watch rotation"]
  N_E012_1 --> N_E094_1
  N_E031_1 --> N_E048_1
  N_E037_1 --> N_E066_1
  N_E037_1 --> N_E069_1
  N_E037_1 --> N_E072_1
  N_E037_1 --> N_E075_1
  N_E044_1 --> N_E048_1
  N_E044_1 --> N_E050_1
  N_E047_1 --> N_E060_1
  N_E048_1 --> N_E049_1
  N_E049_1 --> N_E049_2
  N_E049_2 --> N_E050_1
  N_E050_1 --> N_E051_1
  N_E051_1 --> N_E052_1
  N_E051_1 --> N_E067_1
  N_E051_1 --> N_E070_1
  N_E051_1 --> N_E073_1
  N_E051_1 --> N_E076_1
  N_E052_1 --> N_E053_1
  N_E052_1 --> N_E055_1
  N_E053_1 --> N_E054_1
  N_E055_1 --> N_E056_1
  N_E056_1 --> N_E057_1
  N_E057_1 --> N_E057_2
  N_E057_1 --> N_E058_1
  N_E057_2 --> N_E065_1
  N_E058_1 --> N_E059_1
  N_E059_1 --> N_E057_2
  N_E060_1 --> N_E061_1
  N_E061_1 --> N_E062_1
  N_E062_1 --> N_E063_1
  N_E063_1 --> N_E064_1
  N_E064_1 --> N_E065_1
  N_E065_1 --> N_E078_1
  N_E065_1 --> N_E079_1
  N_E065_1 --> N_E080_1
  N_E065_1 --> N_E081_1
  N_E066_1 --> N_E067_1
  N_E067_1 --> N_E068_1
  N_E068_1 --> N_E078_1
  N_E069_1 --> N_E070_1
  N_E070_1 --> N_E071_1
  N_E071_1 --> N_E079_1
  N_E072_1 --> N_E073_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E080_1
  N_E075_1 --> N_E076_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E081_1
  N_E078_1 --> N_E078_2
  N_E078_2 --> N_E083_1
  N_E079_1 --> N_E079_2
  N_E079_2 --> N_E083_1
  N_E080_1 --> N_E080_2
  N_E080_2 --> N_E083_1
  N_E081_1 --> N_E081_2
  N_E081_2 --> N_E081_3
  N_E081_3 --> N_E082_1
  N_E082_1 --> N_E085_1
  N_E083_1 --> N_E083_2
  N_E083_1 --> N_E084_1
  N_E083_2 --> N_E085_1
  N_E083_2 --> N_E096_1
  N_E083_2 --> N_E097_1
  N_E084_1 --> N_E083_2
  N_E085_1 --> N_E086_1
  N_E086_1 --> N_E087_1
  N_E087_1 --> N_E088_1
  N_E087_1 --> N_E089_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E091_1
  N_E091_1 --> N_E092_1
  N_E092_1 --> N_E093_1
  N_E093_1 --> N_E094_1
  N_E094_1 --> N_E095_1
  N_E095_1 --> N_E103_1
  N_E096_1 --> N_E098_1
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E099_1
  N_E099_1 --> N_E100_1
  N_E099_1 --> N_E101_1
  N_E100_1 --> N_E102_1
  N_E101_1 --> N_E102_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | `starts_together` | `E078.1` | `E078.2` | `E079.1` | `E079.2` |
| `CC005` | `starts_together` | `E078.1` | `E078.2` | `E080.1` | `E080.2` |
| `CC006` | `starts_together` | `E078.1` | `E078.2` | `E081.1` | `E081.3` |
| `CC007` | `overlaps` | `E078.1` | `E078.2` | `E081.1` | `E081.3` |
| `CC008` | `starts_together` | `E096.1` | `E096.1` | `E097.1` | `E097.1` |
| `CC009` | `starts_together` | `E100.1` | `E100.1` | `E101.1` | `E101.1` |

## Asset and Presentation Breakdown

Logic records without a holder are not placed on the map; physical documents and markers are located by their real holder.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A069` | engineer | Moat-Filling and Bridge-Laying Team | Assets/objects/Li/artisan.json |
| `A070` | moat_fill | North Gate Outer-Moat Fill Section | Assets/objects/Li/marker.json |
| `A071` | moat_bridge | Moat Bridge | Assets/objects/Li/bridge.json |
| `A072` | surveyor | Battle-Zone Survey Watch | Assets/objects/Li/investigator.json |
| `A073` | terrain_map | North Gate Terrain Map | Assets/objects/Li/document.json |
| `A074` | wall_arrows | Wall-Top Arrow Stock | Assets/objects/Li/marker.json |
| `A075` | battle_book | Attack-and-Defense War Record | Assets/objects/Li/document.json |
| `A076` | shield_crew | Shield-Cart Advance Team | Assets/objects/Li/guard.json |
| `A077` | shields | Shield-Cart Line (four) | Assets/objects/Li/marker.json |
| `A078` | second_letter | Second Admonition Letter | Assets/objects/Li/document.json |
| `A079` | l1crew | No. 1 Ladder-Raising Team | Assets/objects/Li/guard.json |
| `A080` | l2crew | No. 2 Ladder-Raising Team | Assets/objects/Li/guard.json |
| `A081` | l3crew | No. 3 Ladder-Raising Team | Assets/objects/Li/guard.json |
| `A083` | north_gate_item | North Gate Door Leaf | Assets/objects/Li/gate.json |
| `A084` | vanguard | Assault Vanguard | Assets/objects/Li/guard.json |
| `A085` | gate_yard_site | Barbican Alley Mouth | Assets/objects/Li/marker.json |
| `A087` | wounded1 | Assault Lightly-Wounded Sub-Squad | Assets/objects/Li/guard.json |
| `A088` | casualty | Camp-Following Wounded Group with Independent Identity | Assets/objects/Li/guard.json |
| `A089` | rescue1 | First Evacuation Stretcher Squad | Assets/objects/Li/guard.json |
| `A090` | ammo_crew | Defender Arrow-Store Resupply Squad | Assets/objects/Li/artisan.json |
| `A091` | arrow_reserve | Inner-City Arrow Store Stock | Assets/objects/Li/marker.json |
| `A092` | arrow_batch | Wall-Top Arrow Replenishment Batch | Assets/objects/Li/marker.json |
| `A093` | arrow_book | Defender Arrow Ledger | Assets/objects/Li/document.json |
| `A094` | night_book | Night-Watch Rotation Ledger | Assets/objects/Li/document.json |
