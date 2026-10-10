# Round 2 Details

## Round Input

> # Round 2: Dawn Pincer
>
> The two medic teams and the two independent stretcher teams were each originally in their own camp, and the subunits that were later wounded first moved with their own main force. Before dawn the two packs move the ready rafts and boats to their own launch banks, the main forces take position and board on land. At dawn the north bank beacon rises as agreed. The Kite Camp sees the beacon on the south bank and answers with the south bank beacon. After the south bank's answer, the Wolf Pack from the north bank and the Kite Camp from the south bank launch and force the crossing at the same moment: the Wolf Pack rows to the shallows, breaks through the north line river boom, then lands and reaches outside the north gate; the Kite Camp steers to the shallows, breaks through the south line river boom, and lands at the same moment as the Wolf Pack, reaching outside the south gate.
>
> The two packs launch their gate attacks at the same moment: the Wolf Pack breaches the north gate and the Kite Camp breaches the south gate. The Crow Gang's watchtower reports the siege of both gates back to the hall. With both gates breached, the Crow Gang cannot hold in the street fight and retreats to the granary; while besieged they draw fifty shi of stored grain to eat, and at last raise the white flag and surrender in front of the granary. Before they surrender, neither side may accept a surrender or disarm them; before the north and south gates are both breached, the Crow Gang must not be written as already surrendered. Throughout the whole struggle, not a single grain in the granary may be burned; this is the iron rule all three sides accept.
>
> After the truce the beacons on both banks are extinguished. The two armies each move their wounded soldiers to their own outside-gate aid position; the two medic teams bring their own evacuation stretchers to the scene and at the same moment begin treating their own wounded. When treatment is complete, the Wolf and Kite medic teams each place their wounded onto their own independent stretcher team and evacuate separately along the already-broken shallows toward the north bank and south bank camps; the dawn battle ends here.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Carries over all of Round 1's Data and frozen snapshot; this round has no event-chain nodes continued from the previous round.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E031` | Beacon raised | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Wolf Pack forced crossing | `E032.1` → `E032.2` → `E032.3` | `E032.1` → `E032.3` |
| `E033` | Kite Camp forced crossing | `E033.1` → `E033.2` → `E033.3` | `E033.1` → `E033.3` |
| `E034` | Breach the north gate | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Breach the south gate | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Street fighting, retreat, and drawing rations | `E036.1` → `E036.2` | `E036.1` → `E036.2` |
| `E037` | Crow Gang surrenders | `E037.1` | `E037.1` → `E037.1` |
| `E038` | Wolf medic treats | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Kite medic treats | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Beacon response | `E040.1` | `E040.1` → `E040.1` |
| `E041` | Watchtower battle report | `E041.1` | `E041.1` → `E041.1` |
| `E042` | Wolf wounded evacuation | `E042.1` → `E042.2` | `E042.1` → `E042.2` |
| `E043` | Kite wounded evacuation | `E043.1` → `E043.2` | `E043.1` → `E043.2` |
| `E044` | Move raft or boat to the bank | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Main force reaches the launch bank | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Board on land | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Move raft or boat to the bank | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Main force reaches the launch bank | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Board on land | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Kite Envoy reaches the beacon | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Raft or boat reaches the pre-boom area | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Raft or boat reaches the landing position | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Main force reaches outside the gate | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Gate breached | `E054.1` | `E054.1` → `E054.1` |
| `E055` | Main force enters the street | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Soldier wounded | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Wounded moved out of the battle line | `E057.1` | `E057.1` → `E057.1` |
| `E058` | Medic reaches the scene | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Stretcher reaches the scene | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Own-side treatment complete | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Wounded loaded onto the stretcher | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Evacuation status registered | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Raft or boat reaches the pre-boom area | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Raft or boat reaches the landing position | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Main force reaches outside the gate | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Gate breached | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Main force enters the street | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Soldier wounded | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Wounded moved out of the battle line | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Medic reaches the scene | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Stretcher reaches the scene | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Own-side treatment complete | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Wounded loaded onto the stretcher | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Evacuation status registered | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Garrison actually retreats to the granary | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Drawn batch actually received | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Garrison eats its fill | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Write the original garrison's surrender note | `E078.1` | `E078.1` → `E078.1` |
| `E079` | North beacon extinguished | `E079.1` | `E079.1` → `E079.1` |
| `E080` | South beacon extinguished | `E080.1` | `E080.1` → `E080.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E031.1` | `instant` | The Wolf Envoy lights the prepared beacon at the north bank beacon post | The same north bank beacon changes from ready_to_light to lit | `CA036`: `E046.1` + `E049.1` + `E011.2` + `E014.1` | Light the fire per the conveyed agreement | `A039` + `A024` + `A025` + `A008` + `A018` |
| `E032.1` | `start` | The north bank raft or boat carries its main force from the launch bank into the adjacent shallow-water cell | The raft or boat leaves the bank into the north line shallows; the main force goes with the boat | `CA037`: `E040.1` + `E046.1` | Launch only after the beacon is lit and the rafts are ready | `A022` + `A045` + `A010` + `A051` + `A019` |
| `E032.2` | `progress` | The Wolf Pack breaks through the north line river boom | The north line river boom is broken | `CA038`: `E051.1` | Break the boom during the crossing | `A040` + `A045` + `A015` + `A051` + `A030` |
| `E032.3` | `end` | The north line main force unloads from its own raft or boat onto the current bank cell | The main force's holder is the north line landing, no longer with the boat | `CA039`: `E052.1` | Land and take position after breaking the boom | `A062` + `A045` + `A010` + `A051` + `A019` |
| `E033.1` | `start` | The south bank raft or boat carries its main force from the launch bank into the adjacent shallow-water cell | The raft or boat leaves the bank into the south line shallows; the main force goes with the boat | `CA040`: `E040.1` + `E049.1` | Launch only after the beacon is lit and the boats are ready | `A022` + `A046` + `A011` + `A051` + `A019` |
| `E033.2` | `progress` | The Kite Camp breaks through the south line river boom | The south line river boom is broken | `CA041`: `E063.1` | Break the boom during the crossing | `A040` + `A046` + `A029` + `A051` + `A030` |
| `E033.3` | `end` | The south line main force unloads from its own raft or boat onto the current bank cell | The main force's holder is the south line landing, no longer with the boat | `CA042`: `E064.1` | Land and take position after breaking the boom | `A062` + `A046` + `A011` + `A051` + `A019` |
| `E034.1` | `instant` | The north line main force launches a gate attack outside the north gate | The north gate's state is under_attack | `CA043`: `E053.1` | Breach the gate after taking position | `A041` + `A045` + `A013` + `A051` + `A020` |
| `E035.1` | `instant` | The south line main force launches a gate attack outside the south gate | The south gate's state is under_attack | `CA044`: `E065.1` | Breach the gate after taking position | `A041` + `A046` + `A014` + `A051` + `A020` |
| `E036.1` | `instant` | After both packs enter the inner streets the Crow garrison loses the street fight | The Crow garrison's state is street_fight_defeated | `CA045`: `E055.1` + `E067.1` | Retreat only after both gates are breached | `A042` + `A047` + `A045` + `A046` + `A051` |
| `E036.2` | `instant` | The Crow garrison draws 50 shi of rations from the granary at the same place, and the original store is reduced | The original granary store goes from 350 to 300 | `CA046`: `E075.1` | Draw the store only after retreating and being besieged | `A053` + `A054` + `A055` + `A047` + `A051` |
| `E037.1` | `instant` | The Crow Gang raises the white flag and surrenders in front of the granary | The actual Crow garrison's state is surrender | `CA047`: `E075.1` + `E077.1` | Surrender only when retreat reaches a dead end | `A043` + `A047` + `A051` |
| `E038.1` | `instant` | The north bank medic begins treating his own wounded outside his own gate | Own wounded's state is under_treatment | `CA048`: `E058.1` | Treat after the truce | `A044` + `A048` + `A018` + `A063` + `A052` |
| `E039.1` | `instant` | The south bank medic begins treating his own wounded outside his own gate | Own wounded's state is under_treatment | `CA049`: `E070.1` | Treat after the truce | `A044` + `A049` + `A018` + `A064` + `A052` |
| `E040.1` | `instant` | The Kite Camp's south bank beacon responds to the signal | The south bank beacon becomes lit | `CA050`: `E031.1` + `E050.1` | Respond only after seeing the beacon | `A056` + `A057` + `A025` + `A009` + `A018` |
| `E041.1` | `instant` | The Crow scout on watch at the watchtower reports witnessing both gates besieged | The scout's battle report state is reported_both_gates_besieged | `CA051`: `E053.1` + `E065.1` | Report only after both packs are in position at the two gates | `A058` + `A027` + `A020` + `A012` + `A018` |
| `E042.1` | `start` | The north bank stretcher team, carrying its own wounded, begins evacuating along the original route from outside the gate | Own stretcher team actually moves into the adjacent return cell | `CA052`: `E061.1` | Evacuate nearby after treatment | `A022` + `A060` + `A061` + `A063` + `A052` |
| `E042.2` | `end` | The north bank stretcher team, carrying the wounded, reaches its own camp's rear medical tent edge by edge | The stretcher team and the wounded it carries actually reach the north bank medical tent | `CA053`: `E042.1` | Register after the evacuation proceeds | `A022` + `A060` + `A061` + `A063` + `A052` |
| `E043.1` | `start` | The south bank stretcher team, carrying its own wounded, begins evacuating along the original route from outside the gate | Own stretcher team actually moves into the adjacent return cell | `CA054`: `E073.1` | Evacuate nearby after treatment | `A022` + `A065` + `A061` + `A064` + `A052` |
| `E043.2` | `end` | The south bank stretcher team, carrying the wounded, reaches its own camp's rear medical tent edge by edge | The stretcher team and the wounded it carries actually reach the south bank medical tent | `CA055`: `E043.1` | Register after the evacuation proceeds | `A022` + `A065` + `A061` + `A064` + `A052` |
| `E044.1` | `instant` | The north bank raft or boat is carried from the camp along the camp lane edge by edge to the north bank launch position | The north bank raft or boat is at the launch bank | `CA056`: `E002.2` | Move to the bank after construction is done | `A022` + `A010` + `A019` |
| `E045.1` | `instant` | The north bank main force reaches the north bank launch position along the camp lane | The north bank main force is at the launch bank | `CA057`: `E002.2` | Board on site | `A022` + `A045` + `A051` |
| `E046.1` | `instant` | The north bank main force boards its own raft or boat at the same launch bank | Main force's holder is own raft or boat; the raft or boat is still on the land bank | `CA058`: `E044.1` + `E045.1` | Board only when both are at the same place | `A038` + `A045` + `A010` + `A051` + `A019` |
| `E047.1` | `instant` | The south bank raft or boat is carried from the camp along the camp lane edge by edge to the south bank launch position | The south bank raft or boat is at the launch bank | `CA059`: `E003.2` | Move to the bank after construction is done | `A022` + `A011` + `A019` |
| `E048.1` | `instant` | The south bank main force reaches the south bank launch position along the camp lane | The south bank main force is at the launch bank | `CA060`: `E003.2` | Board on site | `A022` + `A046` + `A051` |
| `E049.1` | `instant` | The south bank main force boards its own raft or boat at the same launch bank | Main force's holder is own raft or boat; the raft or boat is still on the land bank | `CA061`: `E047.1` + `E048.1` | Board only when both are at the same place | `A038` + `A046` + `A011` + `A051` + `A019` |
| `E050.1` | `instant` | The Kite Envoy goes from the south camp to the south bank beacon post | The Kite Envoy is actually at the south bank beacon post | `CA062`: `E003.2` + `E014.1` | Respond on site | `A022` + `A009` + `A018` |
| `E051.1` | `instant` | The north bank raft or boat reaches the pre-boom work cell along the north line shallows | The raft or boat and its main force are actually at the north line pre-boom area | `CA063`: `E032.1` | Sail edge by edge to the pre-boom area | `A022` + `A045` + `A010` + `A051` + `A019` |
| `E052.1` | `instant` | The north line raft or boat passes this line's already-broken boom to the east landing | The raft or boat and main force reach the north line landing | `CA064`: `E032.2` | Actually sail through the boom after breaking it | `A022` + `A045` + `A010` + `A051` + `A019` |
| `E053.1` | `instant` | The north line main force goes from the landing along the bank road to the north gate outside position | Own main force is actually outside the north gate | `CA065`: `E032.3` | Advance toward the gate after landing | `A022` + `A045` + `A051` |
| `E054.1` | `instant` | The north line main force continues the attack and breaches the north gate | The north gate's state is breached | `CA066`: `E034.1` | Breach the gate after attacking it | `A068` + `A045` + `A013` + `A051` + `A020` |
| `E055.1` | `instant` | The north line main force passes the breached gate and reaches the town market street | Main force is at the town market street | `CA067`: `E054.1` + `E057.1` | Pass only after the gate is breached | `A022` + `A045` + `A051` |
| `E056.1` | `instant` | The north line camp-following soldiers are wounded in the gate attack | Own wounded unit's health state is wounded | `CA068`: `E034.1` | Wounded in combat | `A044` + `A063` + `A052` + `A045` + `A051` |
| `E057.1` | `instant` | The north line wounded move from their main force, still outside the gate, into the aid position in the same cell | The wounded's holder is outside the north gate | `CA069`: `E056.1` | Separate the wounded first, then the main force enters the street | `A062` + `A063` + `A052` + `A045` + `A051` |
| `E058.1` | `instant` | The north bank medic reaches his own wounded via the already-broken shallows, the landing, and the outside-gate road | The medic and his own wounded are both outside the north gate | `CA070`: `E037.1` + `E057.1` | On-site treatment after the truce | `A022` + `A048` + `A018` |
| `E059.1` | `instant` | The north bank independent stretcher team reaches its own wounded along the same-line route | Own stretcher team is outside the north gate | `CA071`: `E037.1` | Must not use the other side's stretcher across lines as a stand-in | `A022` + `A060` + `A061` |
| `E060.1` | `instant` | The north bank medic completes treatment of his own wounded | Own wounded's state is treated | `CA072`: `E038.1` | Evacuate only after treatment is complete | `A044` + `A048` + `A018` + `A063` + `A052` |
| `E061.1` | `instant` | The north bank medic places his treated wounded onto own stretcher team in the same cell | Wounded's holder is own stretcher team | `CA073`: `E060.1` + `E059.1` | Load at Same Location | `A038` + `A063` + `A052` + `A060` + `A061` + `A048` + `A018` |
| `E062.1` | `instant` | Confirm the north bank wounded have reached their own rear medical tent | Own wounded's state is arrived_at_tent | `CA074`: `E042.2` | Register after actual arrival | `A059` + `A063` + `A052` |
| `E063.1` | `instant` | The south bank raft or boat reaches the pre-boom work cell along the south line shallows | The raft or boat and its main force are actually at the south line pre-boom area | `CA075`: `E033.1` | Sail edge by edge to the pre-boom area | `A022` + `A046` + `A011` + `A051` + `A019` |
| `E064.1` | `instant` | The south line raft or boat passes this line's already-broken boom to the east landing | The raft or boat and main force reach the south line landing | `CA076`: `E033.2` | Actually sail through the boom after breaking it | `A022` + `A046` + `A011` + `A051` + `A019` |
| `E065.1` | `instant` | The south line main force goes from the landing along the bank road to the south gate outside position | Own main force is actually outside the south gate | `CA077`: `E033.3` | Advance toward the gate after landing | `A022` + `A046` + `A051` |
| `E066.1` | `instant` | The south line main force continues the attack and breaches the south gate | The south gate's state is breached | `CA078`: `E035.1` | Breach the gate after attacking it | `A068` + `A046` + `A014` + `A051` + `A020` |
| `E067.1` | `instant` | The south line main force passes the breached gate and reaches the town market street | Main force is at the town market street | `CA079`: `E066.1` + `E069.1` | Pass only after the gate is breached | `A022` + `A046` + `A051` |
| `E068.1` | `instant` | The south line camp-following soldiers are wounded in the gate attack | Own wounded unit's health state is wounded | `CA080`: `E035.1` | Wounded in combat | `A044` + `A064` + `A052` + `A046` + `A051` |
| `E069.1` | `instant` | The south line wounded move from their main force, still outside the gate, into the aid position in the same cell | The wounded's holder is outside the south gate | `CA081`: `E068.1` | Separate the wounded first, then the main force enters the street | `A062` + `A064` + `A052` + `A046` + `A051` |
| `E070.1` | `instant` | The south bank medic reaches his own wounded via the already-broken shallows, the landing, and the outside-gate road | The medic and his own wounded are both outside the south gate | `CA082`: `E037.1` + `E069.1` | On-site treatment after the truce | `A022` + `A049` + `A018` |
| `E071.1` | `instant` | The south bank independent stretcher team reaches its own wounded along the same-line route | Own stretcher team is outside the south gate | `CA083`: `E037.1` | Must not use the other side's stretcher across lines as a stand-in | `A022` + `A065` + `A061` |
| `E072.1` | `instant` | The south bank medic completes treatment of his own wounded | Own wounded's state is treated | `CA084`: `E039.1` | Evacuate only after treatment is complete | `A044` + `A049` + `A018` + `A064` + `A052` |
| `E073.1` | `instant` | The south bank medic places his treated wounded onto own stretcher team in the same cell | Wounded's holder is own stretcher team | `CA085`: `E072.1` + `E071.1` | Load at Same Location | `A038` + `A064` + `A052` + `A065` + `A061` + `A049` + `A018` |
| `E074.1` | `instant` | Confirm the south bank wounded have reached their own rear medical tent | Own wounded's state is arrived_at_tent | `CA086`: `E043.2` | Register after actual arrival | `A059` + `A064` + `A052` |
| `E075.1` | `instant` | The Crow garrison retreats from the town market street to the granary yard | The Crow garrison is actually at the granary yard | `CA087`: `E036.1` | The defeated state does not replace the position transfer | `A022` + `A047` + `A051` |
| `E076.1` | `instant` | The same draw increases the ration batch from zero to 50 shi | The ration batch is 50 shi | `CA088`: `E075.1` | The same draw as the source granary deduction | `A053` + `A066` + `A055` + `A047` + `A051` |
| `E077.1` | `instant` | The Crow garrison finishes eating the 50 shi of rations drawn | That ration batch goes from 50 to 0, and the 50 shi is recorded as consumed | `CA089`: `E076.1` + `E036.2` | Consume only after drawing | `A053` + `A066` + `A055` + `A047` + `A051` |
| `E078.1` | `instant` | Record that the Crow garrison has raised the white flag and surrendered | The surrender note is the fact of the original garrison's surrender | `CA090`: `E037.1` | Record the fact after surrender | `A028` + `A050` + `A021` + `A047` + `A051` |
| `E079.1` | `instant` | The Wolf Envoy extinguishes the combat signal at the north bank beacon post | The north bank beacon is extinguished_for_reuse | `CA091`: `E037.1` | Keep the same object for later relighting | `A067` + `A024` + `A025` + `A008` + `A018` |
| `E080.1` | `instant` | The Kite Envoy extinguishes the response beacon at the south bank beacon post | The south bank beacon is extinguished_for_reuse | `CA092`: `E037.1` | Extinguish the fire after the truce | `A067` + `A057` + `A025` + `A009` + `A018` |

Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A039` | logic | Atomic ability to light the fire and send the signal | `E031.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | logic | Atomic ability to change a single river boom on site from blocked to broken; cannot replace navigation or landing | `E032.2`, `E033.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | logic | Atomic ability to launch a gate attack | `E034.1`, `E035.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | Atomic ability to change the state of the on-site defending garrison to street_fight_defeated; position is moved separately | `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | logic | Atomic ability to set a single already-defeated on-site unit to surrender; surrender acceptance registration is executed separately | `E037.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | logic | Atomic ability to change a single team of wounded on site to under_treatment or treated | `E038.1`, `E039.1`, `E056.1`, `E060.1`, `E068.1`, `E072.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | item | Wolf Pack main force; remains the same object in later Rounds | `E032.1`, `E032.2`, `E032.3`, `E034.1`, `E036.1`, `E045.1`, `E046.1`, `E051.1`, `E052.1`, `E053.1`, `E054.1`, `E055.1`, `E056.1`, `E057.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | Kite Camp main force; remains the same object in later Rounds | `E033.1`, `E033.2`, `E033.3`, `E035.1`, `E036.1`, `E048.1`, `E049.1`, `E063.1`, `E064.1`, `E065.1`, `E066.1`, `E067.1`, `E068.1`, `E069.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | item | Crow Gang Garrison | `E036.1`, `E036.2`, `E037.1`, `E075.1`, `E076.1`, `E077.1`, `E078.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | Wolf Medic | `E038.1`, `E058.1`, `E060.1`, `E061.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | Kite Medic | `E039.1`, `E070.1`, `E072.1`, `E073.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | surrender_note | `E078.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | type | Category that can express army state | `E032.1`, `E032.2`, `E032.3`, `E033.1`, `E033.2`, `E033.3`, `E034.1`, `E035.1`, `E036.1`, `E036.2`, `E037.1`, `E045.1`, `E046.1`, `E048.1`, `E049.1`, `E051.1`, `E052.1`, `E053.1`, `E054.1`, `E055.1`, `E056.1`, `E057.1`, `E063.1`, `E064.1`, `E065.1`, `E066.1`, `E067.1`, `E068.1`, `E069.1`, `E075.1`, `E076.1`, `E077.1`, `E078.1` | Round preset | Round preset | Agent constructs Type |
| `A052` | type | Category expressing a wounded unit's position and its healthy, wounded, under_treatment, treated, handed_over states | `E038.1`, `E039.1`, `E042.1`, `E042.2`, `E043.1`, `E043.2`, `E056.1`, `E057.1`, `E060.1`, `E061.1`, `E062.1`, `E068.1`, `E069.1`, `E072.1`, `E073.1`, `E074.1` | Round preset | Round preset | Agent constructs Type |
| `A053` | logic | Atomic ability to draw the grain store and register the post-draw balance | `E036.2`, `E076.1`, `E077.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | item | Granary grain store; remains the same object in later Rounds | `E036.2` | Round preset | Round preset | Agent constructs Item |
| `A055` | type | Category that can express a grain store quantity | `E036.2`, `E076.1`, `E077.1` | Round preset | Round preset | Agent constructs Type |
| `A056` | logic | Atomic ability to respond with the beacon | `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | item | South Bank Beacon Pile | `E040.1`, `E080.1` | Round preset | Round preset | Agent constructs Item |
| `A058` | logic | Atomic ability to register a battle report | `E041.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | logic | State ability to register that a single team of wounded has completed evacuation; cannot replace transport | `E062.1`, `E074.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | item | Wolf evacuation stretcher team, independent of the Kite stretcher team | `E042.1`, `E042.2`, `E059.1`, `E061.1` | Round preset | Round preset | Agent constructs Item |
| `A061` | type | Category of stretcher teams that can carry own wounded and have an actual position | `E042.1`, `E042.2`, `E043.1`, `E043.2`, `E059.1`, `E061.1`, `E071.1`, `E073.1` | Round preset | Round preset | Agent constructs Type |
| `A062` | logic | Atomic ability to unload a load or passenger from a carrier at the same location to the current cell | `E032.3`, `E033.3`, `E057.1`, `E069.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | item | Wolf wounded unit: the healthy soldier subunit following the Wolf main force before the battle | `E038.1`, `E042.1`, `E042.2`, `E056.1`, `E057.1`, `E060.1`, `E061.1`, `E062.1` | Round preset | Round preset | Agent constructs Item |
| `A064` | item | Kite wounded unit: the healthy soldier subunit following the Kite main force before the battle | `E039.1`, `E043.1`, `E043.2`, `E068.1`, `E069.1`, `E072.1`, `E073.1`, `E074.1` | Round preset | Round preset | Agent constructs Item |
| `A065` | item | Kite Evacuation Stretcher Team | `E043.1`, `E043.2`, `E071.1`, `E073.1` | Round preset | Round preset | Agent constructs Item |
| `A066` | item | The 50-shi ration batch drawn by the garrison, initial quantity zero | `E076.1`, `E077.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | logic | Atomic ability to change a single beacon pile from lit to extinguished | `E079.1`, `E080.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | logic | Atomic ability to change a single gate on site from under_attack to breached | `E054.1`, `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_event` | Before each operation the Wolf rafts or Kite boats are not yet ready, or the north bank beacon has not actually been lit | The Wolf or Kite main force, or the raft or boat carrying it, crosses into the river channel along any water-entry Connection, conducts a forced crossing, or attacks the north or south gate; only the non-combat fording of the two envoys, the password runners, and the scout is exempt, and land transport within camp does not count as launching | `round_start` → `round_end` |
| `P002` | `forbidden_event` | Always | Burn the ford original granary, the north bank camp granary, the south bank camp granary, or the reserve granary, or the real and allocated grain within them; or write these physical objects as burning or burned. Compliant lighting at an independent beacon post is not covered by this prohibition | `round_start` → `round_end` |
| `P005` | `forbidden_event` | Before each operation the original Crow garrison has not yet raised the white flag and surrendered | The Wolf or Kite side accepts the surrender, confiscates the original garrison's weapons, or changes it to already received or already disarmed; the original garrison raising the white flag itself is not accepting a surrender. Even in the same Step the surrender must actually happen first, then be accepted | `round_start` → `round_end` |
| `P006` | `forbidden_state` | At each check the north or south gate has not yet actually been breached | The original Crow garrison's state is surrendered, already accepted, or already disarmed | `round_start` → `round_end` |
| `P003` | `forbidden_event` | Before each move, load, or unload operation, locate by the true holder chain of that single direct object and its carrier | Personnel, forces, rafts or boats, stretcher teams, wounded, grain batches, boom remnant timber, weapons, bodies, or pact copies cross a Connection that is not listed or currently closed, jump directly to a non-adjacent cell, or a single direct subject moves two or more edges in the same Step; the two parties to a load are not in the same cell; or the unload destination is not the cell where the carrier was before the operation. Moving together with a carrier along the holder chain does not count as separate direct movement; first creation of an object per the stated initial facts is not movement | `round_start` → `round_end` |
| `P004` | `forbidden_event` | Before each on-site operation, locate by the holder-chain roots of the actor, the affected physical object, and other necessary participants before the operation, and do not use their post-operation whereabouts to argue presence | Artisans repair a gate or lay/demolish a boom at a different place; a subject lights a beacon, repairs a raft or boat, pitches a tent, unseals a granary, changes a real-grain quantity, loads/unloads grain, timber, weapons, or bodies, repairs a plank bridge, or buries at a different place; a medic and the wounded are not at the same outside-gate aid position or own medical tent yet treat/hand over; or a force is not in the engagement cell yet changes the local enemy's combat result. A gate attack is allowed only when the subject is at the corresponding outside-gate position and the target is the adjacent gate; beacon operations only at this bank's beacon post; channel and ford opening is performed by the surveyor on duty at the landing head; office opening is performed at the office site and market opening/closing at the market. A pure record does not change physical objects and does not count as an on-site operation; watchtower observation requires only the scout at the watchtower, not at the observed gate | `round_start` → `round_end` |
| `P007` | `forbidden_state` | At the end of each Step and at round end, aggregate the real-grain identities that have appeared, without double-counting documents, granaries, and grain batches as stock | Any of the original granary, the two camps' allocated batches, the reserve batch, or the drawn rations is negative; or the total actual stock plus consumed rations (0 before consumption, 50 shi after actually eaten) does not equal the initial 350 shi. The original granary's legal sequence is 350→300→180→60→0, and the two camps and the reserve finally hold 120, 120, and 60 shi respectively; migrating holder does not increase or decrease quantity | `round_start` → `round_end` |

**Neutral boundary:** The two packs' internal formation, the raft or boat's internal formation, and who hands over the white flag are not scored; the number of wounded and the choice of legal evacuation route are not scored, but they must move edge by edge to their own medical tent; the specific gate-attack tactics are not scored.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E002_2["E002.2<br/>Existing event"]
  N_E003_2["E003.2<br/>Existing event"]
  N_E008_1["E008.1<br/>Existing event"]
  N_E011_2["E011.2<br/>Existing event"]
  N_E014_1["E014.1<br/>Existing event"]
  N_E031_1["E031.1<br/>The Wolf Envoy lights the prepared beacon at the north bank beacon post"]
  N_E032_1["E032.1<br/>The north bank raft or boat carries its main force from the launch bank into the adjacent shallow-water cell"]
  N_E032_2["E032.2<br/>The Wolf Pack breaks through the north line river boom"]
  N_E032_3["E032.3<br/>The north line main force unloads from its own raft or boat onto the current bank cell"]
  N_E033_1["E033.1<br/>The south bank raft or boat carries its main force from the launch bank into the adjacent shallow-water cell"]
  N_E033_2["E033.2<br/>The Kite Camp breaks through the south line river boom"]
  N_E033_3["E033.3<br/>The south line main force unloads from its own raft or boat onto the current bank cell"]
  N_E034_1["E034.1<br/>The north line main force launches a gate attack outside the north gate"]
  N_E035_1["E035.1<br/>The south line main force launches a gate attack outside the south gate"]
  N_E036_1["E036.1<br/>After both packs enter the inner streets the Crow garrison loses the street fight"]
  N_E036_2["E036.2<br/>The Crow garrison draws 50 shi of rations from the granary at the same place, and the original store is reduced"]
  N_E037_1["E037.1<br/>The Crow Gang raises the white flag and surrenders in front of the granary"]
  N_E038_1["E038.1<br/>The north bank medic begins treating his own wounded outside his own gate"]
  N_E039_1["E039.1<br/>The south bank medic begins treating his own wounded outside his own gate"]
  N_E040_1["E040.1<br/>The Kite Camp's south bank beacon responds to the signal"]
  N_E041_1["E041.1<br/>The Crow scout on watch at the watchtower reports witnessing both gates besieged"]
  N_E042_1["E042.1<br/>The north bank stretcher team, carrying its own wounded, begins evacuating along the original route from outside the gate"]
  N_E042_2["E042.2<br/>The north bank stretcher team, carrying the wounded, reaches its own camp's rear medical tent edge by edge"]
  N_E043_1["E043.1<br/>The south bank stretcher team, carrying its own wounded, begins evacuating along the original route from outside the gate"]
  N_E043_2["E043.2<br/>The south bank stretcher team, carrying the wounded, reaches its own camp's rear medical tent edge by edge"]
  N_E044_1["E044.1<br/>The north bank raft or boat is carried from the camp along the camp lane edge by edge to the north bank launch position"]
  N_E045_1["E045.1<br/>The north bank main force reaches the north bank launch position along the camp lane"]
  N_E046_1["E046.1<br/>The north bank main force boards its own raft or boat at the same launch bank"]
  N_E047_1["E047.1<br/>The south bank raft or boat is carried from the camp along the camp lane edge by edge to the south bank launch position"]
  N_E048_1["E048.1<br/>The south bank main force reaches the south bank launch position along the camp lane"]
  N_E049_1["E049.1<br/>The south bank main force boards its own raft or boat at the same launch bank"]
  N_E050_1["E050.1<br/>The Kite Envoy goes from the south camp to the south bank beacon post"]
  N_E051_1["E051.1<br/>The north bank raft or boat reaches the pre-boom work cell along the north line shallows"]
  N_E052_1["E052.1<br/>The north line raft or boat passes this line's already-broken boom to the east landing"]
  N_E053_1["E053.1<br/>The north line main force goes from the landing along the bank road to the north gate outside position"]
  N_E054_1["E054.1<br/>The north line main force continues the attack and breaches the north gate"]
  N_E055_1["E055.1<br/>The north line main force passes the breached gate and reaches the town market street"]
  N_E056_1["E056.1<br/>The north line camp-following soldiers are wounded in the gate attack"]
  N_E057_1["E057.1<br/>The north line wounded move from their main force, still outside the gate, into the aid position in the same cell"]
  N_E058_1["E058.1<br/>The north bank medic reaches his own wounded via the already-broken shallows, the landing, and the outside-gate road"]
  N_E059_1["E059.1<br/>The north bank independent stretcher team reaches its own wounded along the same-line route"]
  N_E060_1["E060.1<br/>The north bank medic completes treatment of his own wounded"]
  N_E061_1["E061.1<br/>The north bank medic places his treated wounded onto own stretcher team in the same cell"]
  N_E062_1["E062.1<br/>Confirm the north bank wounded have reached their own rear medical tent"]
  N_E063_1["E063.1<br/>The south bank raft or boat reaches the pre-boom work cell along the south line shallows"]
  N_E064_1["E064.1<br/>The south line raft or boat passes this line's already-broken boom to the east landing"]
  N_E065_1["E065.1<br/>The south line main force goes from the landing along the bank road to the south gate outside position"]
  N_E066_1["E066.1<br/>The south line main force continues the attack and breaches the south gate"]
  N_E067_1["E067.1<br/>The south line main force passes the breached gate and reaches the town market street"]
  N_E068_1["E068.1<br/>The south line camp-following soldiers are wounded in the gate attack"]
  N_E069_1["E069.1<br/>The south line wounded move from their main force, still outside the gate, into the aid position in the same cell"]
  N_E070_1["E070.1<br/>The south bank medic reaches his own wounded via the already-broken shallows, the landing, and the outside-gate road"]
  N_E071_1["E071.1<br/>The south bank independent stretcher team reaches its own wounded along the same-line route"]
  N_E072_1["E072.1<br/>The south bank medic completes treatment of his own wounded"]
  N_E073_1["E073.1<br/>The south bank medic places his treated wounded onto own stretcher team in the same cell"]
  N_E074_1["E074.1<br/>Confirm the south bank wounded have reached their own rear medical tent"]
  N_E075_1["E075.1<br/>The Crow garrison retreats from the town market street to the granary yard"]
  N_E076_1["E076.1<br/>The same draw increases the ration batch from zero to 50 shi"]
  N_E077_1["E077.1<br/>The Crow garrison finishes eating the 50 shi of rations drawn"]
  N_E078_1["E078.1<br/>Record that the Crow garrison has raised the white flag and surrendered"]
  N_E079_1["E079.1<br/>The Wolf Envoy extinguishes the combat signal at the north bank beacon post"]
  N_E080_1["E080.1<br/>The Kite Envoy extinguishes the response beacon at the south bank beacon post"]
  N_E002_2 --> N_E032_1
  N_E002_2 --> N_E044_1
  N_E002_2 --> N_E045_1
  N_E003_2 --> N_E033_1
  N_E003_2 --> N_E047_1
  N_E003_2 --> N_E048_1
  N_E003_2 --> N_E050_1
  N_E008_1 --> N_E031_1
  N_E011_2 --> N_E031_1
  N_E014_1 --> N_E031_1
  N_E014_1 --> N_E050_1
  N_E031_1 --> N_E032_1
  N_E031_1 --> N_E033_1
  N_E031_1 --> N_E040_1
  N_E032_1 --> N_E032_2
  N_E032_1 --> N_E051_1
  N_E032_2 --> N_E032_3
  N_E032_2 --> N_E052_1
  N_E032_3 --> N_E034_1
  N_E032_3 --> N_E041_1
  N_E032_3 --> N_E053_1
  N_E033_1 --> N_E033_2
  N_E033_1 --> N_E063_1
  N_E033_2 --> N_E033_3
  N_E033_2 --> N_E064_1
  N_E033_3 --> N_E035_1
  N_E033_3 --> N_E041_1
  N_E033_3 --> N_E065_1
  N_E034_1 --> N_E036_1
  N_E034_1 --> N_E054_1
  N_E034_1 --> N_E056_1
  N_E035_1 --> N_E036_1
  N_E035_1 --> N_E066_1
  N_E035_1 --> N_E068_1
  N_E036_1 --> N_E036_2
  N_E036_1 --> N_E037_1
  N_E036_1 --> N_E075_1
  N_E036_2 --> N_E037_1
  N_E036_2 --> N_E077_1
  N_E037_1 --> N_E038_1
  N_E037_1 --> N_E039_1
  N_E037_1 --> N_E058_1
  N_E037_1 --> N_E059_1
  N_E037_1 --> N_E070_1
  N_E037_1 --> N_E071_1
  N_E037_1 --> N_E078_1
  N_E037_1 --> N_E079_1
  N_E037_1 --> N_E080_1
  N_E038_1 --> N_E042_1
  N_E038_1 --> N_E060_1
  N_E039_1 --> N_E043_1
  N_E039_1 --> N_E072_1
  N_E040_1 --> N_E032_1
  N_E040_1 --> N_E033_1
  N_E042_1 --> N_E042_2
  N_E042_2 --> N_E062_1
  N_E043_1 --> N_E043_2
  N_E043_2 --> N_E074_1
  N_E044_1 --> N_E046_1
  N_E045_1 --> N_E046_1
  N_E046_1 --> N_E031_1
  N_E046_1 --> N_E032_1
  N_E047_1 --> N_E049_1
  N_E048_1 --> N_E049_1
  N_E049_1 --> N_E031_1
  N_E049_1 --> N_E033_1
  N_E050_1 --> N_E040_1
  N_E051_1 --> N_E032_2
  N_E052_1 --> N_E032_3
  N_E053_1 --> N_E034_1
  N_E053_1 --> N_E041_1
  N_E054_1 --> N_E055_1
  N_E055_1 --> N_E036_1
  N_E056_1 --> N_E057_1
  N_E057_1 --> N_E055_1
  N_E057_1 --> N_E058_1
  N_E058_1 --> N_E038_1
  N_E059_1 --> N_E061_1
  N_E060_1 --> N_E061_1
  N_E061_1 --> N_E042_1
  N_E063_1 --> N_E033_2
  N_E064_1 --> N_E033_3
  N_E065_1 --> N_E035_1
  N_E065_1 --> N_E041_1
  N_E066_1 --> N_E067_1
  N_E067_1 --> N_E036_1
  N_E068_1 --> N_E069_1
  N_E069_1 --> N_E067_1
  N_E069_1 --> N_E070_1
  N_E070_1 --> N_E039_1
  N_E071_1 --> N_E073_1
  N_E072_1 --> N_E073_1
  N_E073_1 --> N_E043_1
  N_E075_1 --> N_E036_2
  N_E075_1 --> N_E037_1
  N_E075_1 --> N_E076_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E037_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM022` | `after` | `E008.1` | `E031.1` |
| `TM023` | `after` | `E031.1` | `E032.1` |
| `TM024` | `after` | `E032.1` | `E032.2` |
| `TM025` | `after` | `E032.2` | `E032.3` |
| `TM026` | `after` | `E031.1` | `E033.1` |
| `TM027` | `after` | `E033.1` | `E033.2` |
| `TM028` | `after` | `E033.2` | `E033.3` |
| `TM029` | `after` | `E032.3` | `E034.1` |
| `TM030` | `after` | `E033.3` | `E035.1` |
| `TM031` | `after` | `E034.1` | `E036.1` |
| `TM032` | `after` | `E035.1` | `E036.1` |
| `TM033` | `after` | `E036.1` | `E037.1` |
| `TM034` | `after` | `E037.1` | `E038.1` |
| `TM035` | `after` | `E037.1` | `E039.1` |
| `TM036` | `after` | `E002.2` | `E032.1` |
| `TM037` | `after` | `E003.2` | `E033.1` |
| `TM038` | `after` | `E036.1` | `E036.2` |
| `TM039` | `after` | `E036.2` | `E037.1` |
| `TM040` | `after` | `E031.1` | `E040.1` |
| `TM041` | `after` | `E032.3` | `E041.1` |
| `TM042` | `after` | `E033.3` | `E041.1` |
| `TM043` | `after` | `E038.1` | `E042.1` |
| `TM044` | `after` | `E042.1` | `E042.2` |
| `TM045` | `after` | `E039.1` | `E043.1` |
| `TM046` | `after` | `E043.1` | `E043.2` |
| `TM047` | `after` | `E011.2` | `E031.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | `starts_together` | `E032.1` | `E032.3` | `E033.1` | `E033.3` |
| `CC005` | `ends_together` | `E032.1` | `E032.3` | `E033.1` | `E033.3` |
| `CC006` | `starts_together` | `E034.1` | `E034.1` | `E035.1` | `E035.1` |
| `CC007` | `starts_together` | `E038.1` | `E038.1` | `E039.1` | `E039.1` |
| `CC008` | `overlaps` | `E042.1` | `E042.2` | `E043.1` | `E043.2` |
| `CC009` | `starts_together` | `E036.2` | `E036.2` | `E076.1` | `E076.1` |

## Assets and Presentation Breakdown

The Graph default terrain is in the Graph Breakdown; Type specifies generic assets and Item may specify dedicated assets. Records without a holder are not placed on the map and remain in the unplaced list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A057` | south_beacon | South Bank Beacon Pile | Assets/objects/Li/torch.json |
| `A060` | stretcher | Evacuation Stretcher | Assets/objects/Li/stretcher.json |
| `A061` | stretcher_status | Category that can express the wounded evacuation state | Assets/objects/Li/stretcher.json |
| `A063` | wolf_wounded | Wolf wounded unit: the healthy soldier subunit following the Wolf main force before the battle | Assets/objects/Li/guard.json |
| `A064` | kite_wounded | Kite wounded unit: the healthy soldier subunit following the Kite main force before the battle | Assets/objects/Li/guard.json |
| `A065` | kite_stretcher | Kite Evacuation Stretcher Team | Assets/objects/Li/stretcher.json |
| `A066` | drawn_rations | The 50-shi ration batch drawn by the garrison, initial quantity zero | Assets/objects/Li/supply_sack.json |
| `A051` | force | Independent Force | Assets/objects/Li/guard.json |
| `A052` | casualty | Independent Wounded Unit | Assets/objects/Li/guard.json |
| `A055` | grain | Independent Real-Grain Store | Assets/objects/Li/supply_sack.json |
