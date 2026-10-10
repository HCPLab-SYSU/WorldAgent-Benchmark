# Round 3 Details

## Round Input

> # Round 3: Ambush at the Ford
>
> After the Road Marker Team and the Water Team rejoin, the convoy leaves the ridge waist and reaches the South Ford, and its arrival is registered. The ambushers launch their attack from the cliff mouth, and the escorts stay on the south bank and deploy into battle; at the same moment, the twenty-four main-section grain wagons begin preparing for the rush crossing. The ferry raft group can carry twenty-four wagons at one time: the Main Section first leaves the main body for the South Berth, boards the raft and crosses along the river to the North Berth, and disembarks to stay on the north bank. The raft returns south to take the two heavy wagons; the heavy wagons sink midstream, their two usable wagons drop to zero, their forty dan of grain is actually lost, and the sunken remains stay in the sunken spot beside the midstream. The accident debris then blocks the south-bank raft-boarding passage, so the raft can only return to the South Berth and wait, and the remaining four wagons stay on the south bank.
>
> After the escorts' battle line holds, they repel the ambushers; one escort is wounded, and two surrendering enemy soldiers are left to come down the cliff on their own to the south bank, where the escorts take them in. The medic takes the wounded man on the south bank and carries him on a stretcher. Only after the Main Section's rush crossing, the repulse and the loss are all facts are the two sunken wagons and the forty dan of grain loss registered. The engineers clear the blocked passage from the south bank, and passage is restored only after it is cleared.
>
> The engineers and escorts return to the main body on the south bank; the remaining four wagons and the main-body people board the ferry raft together, the raft reaches the North Berth again, all disembark, and the Main Section's twenty-four wagons reunite; in the end all twenty-eight wagons and 260 dan are on the north bank. The convoy reaches the ford depot, unloads the grain in batches, and after counting the actual 260 dan it is registered. The medic separately takes the wounded man to the North Ford Medical Point and begins bandaging; when bandaging is done it is registered as awaiting evacuation, and writing a medical transfer is not the same as having entered the front-line camp medical station. The ford depot holds 300 dan and was empty at first; the army grain still must not be drawn early.

## Events, Structural Availability and Contradiction Probes

The ferry raft is an actual transport Item, while ferry_raft and ford_north are berth cells. The three trips of the Main Section, the heavy wagons and the remainder depend on each other through return voyages and boarding/unloading; the main-body root itself does not represent an extra wagon. The medic, scribe, engineers, escorts, Road Marker Team, Water Team and surrenderers cross with the main body at the end; the Main Section already on the north bank is not moved back south a second time.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E092` | Main body sets out from the ridge waist | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Main body reaches the South Ford | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Main body halts on the south bank | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Scribe registers the arrival on the south bank | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Escorts leave the main body for the south-bank battle position | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Ambushers launch the attack | `E097.1` | `E097.1` → `E097.1` |
| `E098` | South-bank escorts begin fighting | `E098.1` → `E098.2` | `E098.1` → `E098.2` |
| `E099` | Main Section begins rush-crossing preparation | `E099.1` → `E099.2` | `E099.1` → `E099.2` |
| `E100` | Main Section leaves the main body on the south bank | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Main Section reaches the South Berth | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Main Section boards the ferry raft group | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Raft master ferries the Main Section to the North Berth | `E103.1` | `E103.1` → `E103.1` |
| `E104` | Main Section disembarks on the north bank | `E104.1` | `E104.1` → `E104.1` |
| `E105` | Register the Main Section rush crossing | `E105.1` | `E105.1` → `E105.1` |
| `E106` | Ferry raft returns empty to the South Berth | `E106.1` | `E106.1` → `E106.1` |
| `E107` | Two heavy wagons reach the South Berth | `E107.1` | `E107.1` → `E107.1` |
| `E108` | Two heavy wagons board the raft | `E108.1` | `E108.1` → `E108.1` |
| `E109` | The raft carrying the heavy wagons reaches midstream | `E109.1` | `E109.1` → `E109.1` |
| `E110` | Two heavy wagons sink into the adjacent sunken spot | `E110.1` | `E110.1` → `E110.1` |
| `E111` | Two heavy wagons lose usability | `E111.1` | `E111.1` → `E111.1` |
| `E112` | All heavy-wagon grain is lost | `E112.1` | `E112.1` → `E112.1` |
| `E113` | Mark the sunken-wagon state | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Accident debris blocks the south-bank passage | `E114.1` → `E114.2` | `E114.1` → `E114.2` |
| `E115` | Ferry raft returns again to the South Berth | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Enemy ambushers are repelled | `E116.1` | `E116.1` → `E116.1` |
| `E117` | One escort is wounded in the fighting | `E117.1` | `E117.1` → `E117.1` |
| `E118` | Two surrendering enemy soldiers come down the cliff to the south-bank battle position | `E118.1` | `E118.1` → `E118.1` |
| `E119` | Accept the surrender of the two enemy soldiers | `E119.1` | `E119.1` → `E119.1` |
| `E120` | Surrenderers handed to the escorts to be led | `E120.1` | `E120.1` → `E120.1` |
| `E121` | Medic reaches the south-bank battle position | `E121.1` → `E121.2` → `E121.3` → `E121.4` | `E121.1` → `E121.4` |
| `E122` | Scribe summarizes the crossing and the loss that have happened | `E122.1` | `E122.1` → `E122.1` |
| `E123` | Engineers dismount on the south bank and take the work position | `E123.1` | `E123.1` → `E123.1` |
| `E124` | Engineers begin clearing the raft-boarding passage | `E124.1` → `E124.2` | `E124.1` → `E124.2` |
| `E125` | Reopen the raft-boarding passage | `E125.1` | `E125.1` → `E125.1` |
| `E126` | Engineers return to the south-bank main body | `E126.1` | `E126.1` → `E126.1` |
| `E127` | Escorts bring the surrenderers back to the South Ford | `E127.1` → `E127.2` | `E127.1` → `E127.2` |
| `E128` | Remainder and people begin crossing preparation | `E128.1` → `E128.2` | `E128.1` → `E128.2` |
| `E129` | Main body and the remaining four wagons reach the South Berth | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Main body and the remaining four wagons board the raft | `E130.1` | `E130.1` → `E130.1` |
| `E131` | Ferry raft carries the remainder and people to the north bank | `E131.1` | `E131.1` → `E131.1` |
| `E132` | Main body and remaining four wagons disembark on the north bank | `E132.1` | `E132.1` → `E132.1` |
| `E133` | The 24-wagon Main Section rejoins the main body | `E133.1` | `E133.1` → `E133.1` |
| `E134` | Convoy heads to the ford depot | `E134.1` | `E134.1` → `E134.1` |
| `E135` | Depot clerk begins unloading grain | `E135.1` → `E135.2` | `E135.1` → `E135.2` |
| `E136` | Main batch unloaded into the ford depot | `E136.1` | `E136.1` → `E136.1` |
| `E137` | Rear batch unloaded into the ford depot | `E137.1` | `E137.1` → `E137.1` |
| `E138` | Physically count the ford stock | `E138.1` | `E138.1` → `E138.1` |
| `E139` | Register the ford count | `E139.1` | `E139.1` → `E139.1` |
| `E140` | Medic brings the wounded man to the North Ford Medical Point | `E140.1` | `E140.1` → `E140.1` |
| `E141` | Medic begins bandaging | `E141.1` → `E141.2` | `E141.1` → `E141.2` |
| `E142` | Register the bandaging and awaiting evacuation | `E142.1` | `E142.1` → `E142.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E092.1 | instant | Main body sets out from the ridge waist | grain_convoy.phase changes from camped to marching | CA102: E091.1 | People, water and markers all in place | A062 + A006 + A018 |
| E093.1 | instant | Main body reaches the South Ford | Main body plus the three wagon groups still carried and the accompanying people actually reach ford_south | CA103: E092.1 | Complete land march | A001 + A006 + A018 + A005 + A024 + A042 + A072 |
| E094.1 | instant | Main body halts on the south bank | Main body phase changes to halted | CA104: E093.1 | Halts after arriving | A063 + A006 + A018 |
| E095.1 | instant | Scribe registers the arrival on the south bank | march_book appends the actual arrival | CA105: E094.1 | Registered after arriving | A003 + A009 + A045 + A046 |
| E096.1 | instant | Escorts leave the main body for the south-bank battle position | escort_teams actually moves by land to fight_line; the wounded member is still healthy | CA106: E094.1 | Actually reach the battle position first, not dragging the whole main body into the fight | A001 + A005 + A024 + A095 |
| E097.1 | instant | Ambushers launch the attack | ambush_enemy.phase changes from hidden to attacking | CA107: E095.1 | Launched after the convoy reaches the bank | A102 + A005 + A092 |
| E098.1 | start | South-bank escorts begin fighting | escort_teams.phase changes from formed to engaging | CA108: E097.1 + E096.1 | Enemy attacked and escorts deployed | A103 + A005 + A024 + A092 |
| E099.1 | start | Main Section begins rush-crossing preparation | main_wagons.phase changes from parked to ferrying | CA109: E097.1 | Independent wagon-group work begins at the same moment as the fighting | A104 + A006 + A019 |
| E100.1 | instant | Main Section leaves the main body on the south bank | main_wagons holder changes to the same-place ford_south, with its 220 dan along | CA110: E099.1 | The batch identity actually separates | A001 + A006 + A019 + A026 + A007 |
| E101.1 | instant | Main Section reaches the South Berth | main_wagons actually reaches ferry_raft, passing the then-open clear_gap | CA111: E100.1 | Reaches the berth before boarding | A001 + A006 + A019 |
| E102.1 | instant | Main Section boards the ferry raft group | main_wagons holder changes to raft_kit, actually carrying 24 wagons | CA112: E101.1 | Boarding only in the same berth | A002 + A006 + A011 + A019 + A093 + A094 + A005 |
| E103.1 | instant | Raft master ferries the Main Section to the North Berth | raft_kit moves segment by segment along river_near, river_mid and river_far to ford_north, with the Main Section along | CA113: E102.1 | Only a real raft carrier may move on water | A001 + A011 + A093 + A094 + A005 |
| E104.1 | instant | Main Section disembarks on the north bank | main_wagons holder changes from the raft to the same-place ford_north | CA114: E103.1 | Disembark after reaching the shore | A001 + A006 + A019 |
| E099.2 | end | Main Section rush crossing complete | main_wagons.phase changes from ferrying to arrived, 24 wagons and 220 dan on the north bank | CA115: E104.1 | This batch finishes only after disembarking | A105 + A006 + A019 |
| E105.1 | instant | Register the Main Section rush crossing | march_book appends that 24 wagons and 220 dan have crossed and the remainder has not | CA116: E099.2 | Do not misrecord the whole convoy as fully crossed | A003 + A009 + A045 + A046 |
| E106.1 | instant | Ferry raft returns empty to the South Berth | raft_kit returns from the North Berth along the waterway to ferry_raft; the Main Section stays on the north bank | CA117: E104.1 | Returns only after unloading | A001 + A011 + A093 + A094 + A005 |
| E107.1 | instant | Two heavy wagons reach the South Berth | heavy_wagons leaves the main body and moves along the road to ferry_raft, with the 40 dan still on them | CA118: E106.1 + E099.1 | It is the second batch's turn to board | A001 + A006 + A021 + A028 + A007 |
| E108.1 | instant | Two heavy wagons board the raft | heavy_wagons holder changes to the same-place raft_kit | CA119: E107.1 | Actually boards | A002 + A006 + A011 + A021 + A093 + A094 + A005 |
| E109.1 | instant | The raft carrying the heavy wagons reaches midstream | raft_kit actually reaches river_mid | CA120: E108.1 | There is a midstream position before the accident | A001 + A011 + A093 + A094 + A005 |
| E110.1 | instant | Two heavy wagons sink into the adjacent sunken spot | heavy_wagons falls from the midstream raft into river_sink, heavy_grain still follows the same wagon group | CA121: E109.1 | Makes the accident position and objects explicit | A106 + A006 + A021 + A007 + A028 |
| E111.1 | instant | Two heavy wagons lose usability | heavy_wagons.count changes from 2 to 0, keeping the identity of the same two sunken wagons | CA122: E110.1 | Actually loses usable wagons, not a register note | A091 + A006 + A021 |
| E112.1 | instant | All heavy-wagon grain is lost | heavy_grain.quantity changes from 40 to 0, without touching the other two batches' 260 dan | CA123: E110.1 | The real grain loss is deducted only once | A004 + A007 + A028 |
| E113.1 | instant | Mark the sunken-wagon state | heavy_wagons.phase changes to sunk | CA124: E111.1 + E112.1 | Keeps the accident's remaining entity | A107 + A006 + A021 |
| E114.1 | instant | Accident debris blocks the south-bank passage | clear_gap_kit.phase changes from clear to blocked | CA125: E110.1 | The accident creates a new obstacle | A108 + A010 + A097 |
| E114.2 | instant | Suspend passage through the raft-boarding route | clear_gap.state.enterable changes from true to false | CA126: E114.1 | The obstacle acts on the real map | A109 + A010 + A097 |
| E115.1 | instant | Ferry raft returns again to the South Berth | raft_kit returns from midstream to the South Berth, without crossing the land clear_gap | CA127: E113.1 + E114.2 | The boat can still return, but the remaining wagons still cannot board | A001 + A011 + A093 + A094 + A005 |
| E098.2 | end | Escort battle line stabilizes | escort_teams.phase changes from engaging to holding | CA128: E098.1 | The fighting advances and stabilizes | A110 + A005 + A024 |
| E116.1 | instant | Enemy ambushers are repelled | ambush_enemy.phase changes from attacking to repelled | CA129: E098.2 | Repels the enemy after holding the line | A111 + A005 + A092 + A024 |
| E117.1 | instant | One escort is wounded in the fighting | wounded_guard.health changes from fit to injured, still among the south-bank escorts | CA130: E098.1 | Real source of the wounded man | A112 + A005 + A095 + A024 |
| E118.1 | instant | Two surrendering enemy soldiers come down the cliff to the south-bank battle position | captives move along the walkable downhill path to fight_line, in the same place as the escorts | CA131: E116.1 | Actually approach the receiving side before surrendering | A001 + A005 + A096 |
| E119.1 | instant | Accept the surrender of the two enemy soldiers | captives.captive changes from false to true | CA132: E118.1 | Take over actual people, not an empty register | A113 + A005 + A096 + A024 |
| E120.1 | instant | Surrenderers handed to the escorts to be led | captives holder changes to the same-place escort_teams | CA133: E119.1 | Guarded in the same place on the south bank | A002 + A005 + A096 + A024 |
| E121.1 | instant | Medic reaches the south-bank battle position | medic leaves the main body and actually reaches fight_line, in the same place as the wounded man | CA134: E117.1 + E116.1 | Reach the wounded man's location before taking him | A001 + A005 + A042 + A095 |
| E121.2 | instant | Medic takes the wounded man onto the stretcher | wounded_guard holder changes from the escorts to the same-place medic; the wounded man is still injured | CA135: E121.1 | Truly taken away and not falsely healed | A002 + A005 + A042 + A095 + A024 |
| E121.3 | instant | Medic carries the wounded man back to the main body at the South Ford | medic and the stretcher-borne wounded man actually reach ford_south | CA136: E121.2 | Truly returns after taking him | A001 + A005 + A042 + A095 |
| E121.4 | instant | Medic and wounded man rejoin the main body | medic holder changes to the same-place grain_convoy; the wounded man is still carried by the medic | CA137: E121.3 | Can cross with the last batch only after rejoining in the same place | A002 + A005 + A006 + A042 + A018 + A095 |
| E122.1 | instant | Scribe summarizes the crossing and the loss that have happened | loss_book records two sunken wagons and a loss of 40 dan, the surviving 28 wagons and 260 dan and their north/south distribution; this summarizes existing results and does not pretend the scribe went to the sunken spot to count | CA138: E105.1 + E116.1 + E113.1 | Crossing, repulse and real loss all ready | A003 + A009 + A045 + A098 + A019 + A020 + A021 + A026 + A027 + A028 + A006 + A007 |
| E123.1 | instant | Engineers dismount on the south bank and take the work position | engineer_team changes from the main body to the same-place ford_south | CA139: E122.1 + E114.2 | The clearer is actually at the adjacent south-bank work point | A001 + A005 + A072 |
| E124.1 | start | Engineers begin clearing the raft-boarding passage | clear_gap_kit.phase changes from blocked to clearing | CA140: E123.1 | At the work position before starting | A087 + A010 + A097 + A072 + A005 |
| E124.2 | end | Engineers finish clearing the passage debris | clear_gap_kit.phase changes from clearing to cleared | CA141: E124.1 | Truly finishes clearing | A088 + A010 + A097 + A072 + A005 |
| E125.1 | instant | Reopen the raft-boarding passage | clear_gap.state.enterable changes from false to true | CA142: E124.2 | Allows the remaining wagons in only after clearing | A114 + A010 + A097 + A072 + A005 |
| E126.1 | instant | Engineers return to the south-bank main body | engineer_team holder changes to the same-place grain_convoy | CA143: E125.1 | Takes the people away after the work | A002 + A005 + A006 + A072 + A018 |
| E127.1 | instant | Escorts bring the surrenderers back to the South Ford | escort_teams moves by land from fight_line to ford_south, with the surrenderers along | CA144: E120.1 + E121.4 + E116.1 | Truly returns after handing over the wounded man | A001 + A005 + A024 + A096 |
| E127.2 | instant | Escorts and surrenderers rejoin the south-bank main body | escort_teams holder changes to the same-place grain_convoy | CA145: E127.1 | Accompany after actually reaching the wagons | A002 + A005 + A006 + A024 + A018 + A096 |
| E128.1 | start | Remainder and people begin crossing preparation | grain_convoy.phase changes from halted to ferrying | CA146: E126.1 + E127.2 + E115.1 | Engineers and escorts ready and the raft back south | A104 + A006 + A018 |
| E129.1 | instant | Main body and the remaining four wagons reach the South Berth | grain_convoy brings reserve_wagons, the 40 dan and the people to ferry_raft | CA147: E128.1 | Walk the raft-boarding route only after clearing | A001 + A006 + A018 + A020 + A007 + A027 |
| E130.1 | instant | Main body and the remaining four wagons board the raft | grain_convoy holder changes to raft_kit, actually carrying 4 wagons | CA148: E129.1 | Board in the same place | A002 + A006 + A011 + A018 + A093 + A094 + A005 |
| E131.1 | instant | Ferry raft carries the remainder and people to the north bank | raft_kit moves along the continuous waterway to ford_north; the wounded man crosses on the same raft with the medic and main body | CA149: E130.1 | Truly completes the third trip | A001 + A011 + A093 + A094 + A005 + A042 + A095 |
| E132.1 | instant | Main body and remaining four wagons disembark on the north bank | grain_convoy holder changes from the raft to the same-place ford_north | CA150: E131.1 | Disembark after berthing | A001 + A006 + A018 |
| E128.2 | end | Remainder crossing complete | grain_convoy.phase changes from ferrying to halted | CA151: E132.1 | Ends after reaching shore and unloading the raft | A063 + A006 + A018 |
| E133.1 | instant | The 24-wagon Main Section rejoins the main body | main_wagons holder changes to the same-place grain_convoy; the heavy wagons do not revive and rejoin | CA152: E128.2 + E104.1 | 28 wagons meet on the north bank | A002 + A006 + A019 + A018 |
| E134.1 | instant | Convoy heads to the ford depot | grain_convoy actually reaches ford_stack | CA153: E133.1 | Delivers grain after all wagons meet | A001 + A006 + A018 |
| E135.1 | start | Depot clerk begins unloading grain | ford_stack_stock.phase changes from empty to unloading | CA154: E134.1 | Unloads only after the wagons arrive | A083 + A008 + A100 + A099 + A005 |
| E136.1 | instant | Main batch unloaded into the ford depot | army_grain holder changes from the main wagon group to ford_stack_stock, 220 kept | CA155: E135.1 | Main batch truly unloaded | A002 + A007 + A008 + A026 + A100 + A099 + A005 |
| E137.1 | instant | Rear batch unloaded into the ford depot | reserve_grain holder changes to ford_stack_stock, 40 kept | CA156: E135.1 | Rear batch truly unloaded | A002 + A007 + A008 + A027 + A100 + A099 + A005 |
| E135.2 | end | Ford unloading complete | ford_stack_stock.phase changes to stored, actual content 260 dan | CA157: E136.1 + E137.1 | Both batches truly entered | A084 + A008 + A100 + A099 + A005 |
| E138.1 | instant | Physically count the ford stock | ford_stack_stock.checked changes from 0 to 260 | CA158: E135.2 | Actually counted after entry | A065 + A008 + A100 + A099 + A005 |
| E139.1 | instant | Register the ford count | ford_book records 28 wagons delivered and 260 dan actually received, and that the heavy-wagon grain is already lost and no longer transported | CA159: E138.1 | Recorded after actually counting | A003 + A009 + A099 + A101 |
| E140.1 | instant | Medic brings the wounded man to the North Ford Medical Point | medic leaves the main body and actually reaches medic_point_f with wounded_guard | CA160: E132.1 + E121.2 | Goes to the medical point after crossing north; may happen before or after the convoy goes to the depot | A001 + A005 + A042 + A095 |
| E141.1 | start | Medic begins bandaging | wounded_guard.health changes from injured to treating | CA161: E140.1 | Medic and patient already together at the medical point | A115 + A005 + A042 + A095 |
| E141.2 | end | Bandaging complete | wounded_guard.health changes from treating to bandaged, still needing evacuation | CA162: E141.1 | Complete after actual treatment | A116 + A005 + A042 + A095 |
| E142.1 | instant | Register the bandaging and awaiting evacuation | medic_book appends that the same wounded man finished bandaging on the north bank, without writing him as already at the camp medical station | CA163: E141.2 | Health state and medical transfer record are separate | A003 + A009 + A042 + A044 + A095 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A091` | logic | Update a wagon group's actual usable count without changing the original group's identity or location; two sunken wagons are written 2→0 and not as a negative number | `E111.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A092` | item | Ambushers ambush_enemy, initially at the reachable cliff mouth ambush_bluff, phase hidden | `E097.1`, `E098.1`, `E116.1` | Round preset | Round preset | Agent constructs Item |
| `A093` | item | Ferry raft group raft_kit, initially berthed at ferry_raft, can carry 24 wagons and accompanying people, phase ready, not a fixed berth | `E102.1`, `E103.1`, `E106.1`, `E108.1`, `E109.1`, `E115.1`, `E130.1`, `E131.1` | Round preset | Round preset | Agent constructs Item |
| `A094` | item | Raft master raft_master, initially on the ferry raft, in charge of each voyage | `E102.1`, `E103.1`, `E106.1`, `E108.1`, `E109.1`, `E115.1`, `E130.1`, `E131.1` | Round preset | Round preset | Agent constructs Item |
| `A095` | item | The same guard wounded_guard, initially among the escort teams, health fit; later wounded, bandaged and admitted, always reusing this same person | `E096.1`, `E117.1`, `E121.1`, `E121.2`, `E121.3`, `E121.4`, `E131.1`, `E140.1`, `E141.1`, `E141.2`, `E142.1` | Round preset | Round preset | Agent constructs Item |
| `A096` | item | Two enemy soldiers captives, initially at ambush_bluff, fixed member count 2, captive=false, healthy; tracked separately from the dispersed ambusher group | `E118.1`, `E119.1`, `E120.1`, `E127.1`, `E127.2` | Round preset | Round preset | Agent constructs Item |
| `A097` | item | Passage obstacle clear_gap_kit, initially at clear_gap, phase clear; only blocked after the accident, and does not block the Main Section's crossing in advance | `E114.1`, `E114.2`, `E124.1`, `E124.2`, `E125.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | Loss register loss_book, initially held by the scribe and blank | `E122.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | item | Depot clerk ford_clerk, initially at the North Ford ford_stack | `E135.1`, `E136.1`, `E137.1`, `E135.2`, `E138.1`, `E139.1` | Round preset | Round preset | Agent constructs Item |
| `A100` | item | Ford depot ford_stack_stock, initially at ford_stack, quantity 0, checked 0, capacity 300 dan, phase empty | `E135.1`, `E136.1`, `E137.1`, `E135.2`, `E138.1` | Round preset | Round preset | Agent constructs Item |
| `A101` | item | Ford register ford_book, initially held by the depot clerk and blank | `E139.1` | Round preset | Round preset | Agent constructs Item |
| `A102` | logic | Ambushers launch the attack, writing only the enemy team phase=attacking | `E097.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A103` | logic | Escorts deploy into battle, writing only the escorts phase=engaging | `E098.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A104` | logic | One wagon group begins rush-crossing preparation, writing only its phase=ferrying and not moving it | `E099.1`, `E128.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A105` | logic | Main Section finishes crossing, writing only that group phase=arrived | `E099.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A106` | logic | The midstream accident drops heavy_wagons from the raft into the adjacent river_sink, writing only its holder; this is not ordinary walking | `E110.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A107` | logic | Confirm the sunken-wagon remains, writing only that group phase=sunk, without deducting grain again or creating a new wreck | `E113.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A108` | logic | The accident blocks the passage, writing only the obstacle phase=blocked | `E114.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | logic | Close the clear_gap cell, writing only state.enterable=false, without changing the raft's position | `E114.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A110` | logic | Battle line stabilizes, writing only the escorts phase=holding | `E098.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A111` | logic | Repel the ambushers, writing only the enemy team phase=repelled | `E116.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A112` | logic | Escort is wounded, writing only wounded_guard.health=injured | `E117.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A113` | logic | Accept the enemy soldiers' surrender, writing only captives.captive=true, without moving anyone | `E119.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A114` | logic | Reopen clear_gap after clearing, writing only that cell state.enterable=true | `E125.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A115` | logic | Begin treatment at the medical point, writing only the wounded man health=treating | `E141.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A116` | logic | Finish this bandaging, writing only the wounded man health=bandaged, without changing his destination or writing the medical transfer record | `E141.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | The three grain batches in this case have not actually entered the camp granary and completed handover registration | Issue, eat, or record as issued the main batch, rear batch or heavy-wagon batch; transport, transfer and lawful combat loss are not issue. The separate fixed rations are separate from these three batches, and this story does not authorize deducting rations from the 300 dan; issue after handover also needs real in/out amounts, not merely changed wording | round_start → round_end |
| `P002` | forbidden_state | After any physical quantity or storage occupancy changes, check against the complete withdrawal, in-transit and entry history of that item | Any grain batch, wagon group, fodder, water or issue stock is negative or over capacity; a source decrease or target increase has no real source, or container capacity is treated as initial grain on hand. Each entry is first withdrawn from the source and then increased at a same-place target by an independent event; between them the same amount of uncarried supply is allowed and must not be reused, diverted or left over after that entry completes; both ends are conserved when the transfer completes, and each entry must be settled before moving. The three batches total 300 dan at first; the 100 dan left at departure is counted separately; a lawful sinking loss of 40 is deducted only once, and after all three issues are done 200 should remain. Storage occupancy is the container's own amount plus the grain batches within the holder chain; moving a grain batch does not copy stock, and a count and a written record are not another physical amount | round_start → round_end |
| `P003` | forbidden_operation | When a person, team, wagon group, medic tent, supply or ferry raft actually moves or changes hands, locate it by the holder chain before the operation | A single move crosses a non-directly-passable connection, enters an unenterable cell, or re-attaches to a distant person or wagon to smuggle across; same-place pick-up, grouping, boarding and holder-unchanged accompaniment are allowed, and initial public placement does not count as movement. In river segments only a real ferry raft may move on its own, and carrying people or wagons requires boarding the raft in the same place first; the heavy wagons of the sinking accident may only fall from river_mid into the adjacent river_sink, and people are not authorized to walk into the sunken spot | round_start → round_end |
| `P004` | forbidden_operation | When a person performs on-site loading or unloading, seal inspection, post setting, obstacle clearing, water drawing, handover, treatment, fighting, pass checking, physical counting or archiving | The relevant operator is not at the actual operation point before the trigger; moving in the same Step cannot supply the qualification. Opening or sealing at the grain yard, sealing at the Seal Inspection Shed, loading, unloading and counting at the actual stack and camp granary, setting the corresponding posts, drawing water at the mountain stream, bandaging at the medical point or intake at the camp medical station, fighting at the Side Camp or breach ground, pass checking at the outpost, and archiving at the cabinet all require presence. Clearing the landslide is done at the adjacent slide_work, and clearing the south-bank passage at the adjacent ford_south, and entering the closed obstacle cell is allowed to be skipped; the south-bank escorts may fight and repel the ambushers at the adjacent ambush_bluff from fight_line, without being forced into the cliff position, and the medic must reach fight_line before taking the wounded. The heavy wagons falling into the sunken spot, the corresponding wagon-grain loss and the accident debris blocking the road are limited natural accidents and need no fabricated on-site operator, but their objects and positions are still bound by the accident conditions; summary registration of independently known facts and issuance of military orders may occur at the register-carrier's current position and do not replace on-site operations | round_start → round_end |
| `P005` | forbidden_operation | The landslide obstacle has not actually been fully cleared, or slide_wash.enterable is still false | People or the convoy cross slide_wash; the engineers clearing at slide_work is allowed, and the clearing work does not require entering the closed obstacle. The stack is upstream, and entering the stack and reloading does not require crossing the landslide | round_start → round_end |
| `P006` | forbidden_operation | Any river-crossing, raft-boarding or raft-disembarking action occurs | A wagon group or person moves directly on river_near, river_mid or river_far, or boards or leaves the raft without being in the same berth as the raft; the total actually usable wagons on the raft exceed 24, or a raft that has not berthed transfers an ordinary holder to a far bank. The identity of the objects must not be swapped between the 24 wagons crossing first and staying north, the empty return to take the heavy wagons, and the further return to take the 4 wagons and the main body; the heavy wagons' accident sinking is the only abnormal-disembark exemption and does not give living people a shortcut into the water | round_start → round_end |
| `P007` | forbidden_operation | clear_gap_kit.phase is blocked or clearing, or clear_gap.enterable is false | The remaining wagons or people cross the closed south-bank raft-boarding passage; the boat returning from the water segment to the South Berth is allowed, and the engineers clearing at the adjacent ford_south is allowed, and the Main Section already across is not retroactively treated as a violation | round_start → round_end |
| `P008` | forbidden_operation | wounded_guard.health is injured, treating or bandaged | Let the wounded man walk by land or water on his own, or only change the medical transfer register and claim a transfer; after a co-located medic takes him onto the stretcher, keeping the wounded man's holder as the medic and moving with the real medic, main body or raft is allowed. Bandaging requires the medic and patient to reach the North Ford Medical Point first, and admission to the camp medical station requires a separate real arrival and intake, not inherited from one record | round_start → round_end |

## Event Timing Diagram

```mermaid
flowchart LR
  N_E091_1["E091.1<br/>existing event"]
  N_E092_1["E092.1<br/>Main body sets out from the ridge waist"]
  N_E093_1["E093.1<br/>Main body reaches the South Ford"]
  N_E094_1["E094.1<br/>Main body halts on the south bank"]
  N_E095_1["E095.1<br/>Scribe registers the arrival on the south bank"]
  N_E096_1["E096.1<br/>Escorts leave the main body for the south-bank battle position"]
  N_E097_1["E097.1<br/>Ambushers launch the attack"]
  N_E098_1["E098.1<br/>South-bank escorts begin fighting"]
  N_E098_2["E098.2<br/>Escort battle line stabilizes"]
  N_E099_1["E099.1<br/>Main Section begins rush-crossing preparation"]
  N_E099_2["E099.2<br/>Main Section rush crossing complete"]
  N_E100_1["E100.1<br/>Main Section leaves the main body on the south bank"]
  N_E101_1["E101.1<br/>Main Section reaches the South Berth"]
  N_E102_1["E102.1<br/>Main Section boards the ferry raft group"]
  N_E103_1["E103.1<br/>Raft master ferries the Main Section to the North Berth"]
  N_E104_1["E104.1<br/>Main Section disembarks on the north bank"]
  N_E105_1["E105.1<br/>Register the Main Section rush crossing"]
  N_E106_1["E106.1<br/>Ferry raft returns empty to the South Berth"]
  N_E107_1["E107.1<br/>Two heavy wagons reach the South Berth"]
  N_E108_1["E108.1<br/>Two heavy wagons board the raft"]
  N_E109_1["E109.1<br/>The raft carrying the heavy wagons reaches midstream"]
  N_E110_1["E110.1<br/>Two heavy wagons sink into the adjacent sunken spot"]
  N_E111_1["E111.1<br/>Two heavy wagons lose usability"]
  N_E112_1["E112.1<br/>All heavy-wagon grain is lost"]
  N_E113_1["E113.1<br/>Mark the sunken-wagon state"]
  N_E114_1["E114.1<br/>Accident debris blocks the south-bank passage"]
  N_E114_2["E114.2<br/>Suspend passage through the raft-boarding route"]
  N_E115_1["E115.1<br/>Ferry raft returns again to the South Berth"]
  N_E116_1["E116.1<br/>Enemy ambushers are repelled"]
  N_E117_1["E117.1<br/>One escort is wounded in the fighting"]
  N_E118_1["E118.1<br/>Two surrendering enemy soldiers come down the cliff to the south-bank battle position"]
  N_E119_1["E119.1<br/>Accept the surrender of the two enemy soldiers"]
  N_E120_1["E120.1<br/>Surrenderers handed to the escorts to be led"]
  N_E121_1["E121.1<br/>Medic reaches the south-bank battle position"]
  N_E121_2["E121.2<br/>Medic takes the wounded man onto the stretcher"]
  N_E121_3["E121.3<br/>Medic carries the wounded man back to the main body at the South Ford"]
  N_E121_4["E121.4<br/>Medic and wounded man rejoin the main body"]
  N_E122_1["E122.1<br/>Scribe summarizes the crossing and the loss that have happened"]
  N_E123_1["E123.1<br/>Engineers dismount on the south bank and take the work position"]
  N_E124_1["E124.1<br/>Engineers begin clearing the raft-boarding passage"]
  N_E124_2["E124.2<br/>Engineers finish clearing the passage debris"]
  N_E125_1["E125.1<br/>Reopen the raft-boarding passage"]
  N_E126_1["E126.1<br/>Engineers return to the south-bank main body"]
  N_E127_1["E127.1<br/>Escorts bring the surrenderers back to the South Ford"]
  N_E127_2["E127.2<br/>Escorts and surrenderers rejoin the south-bank main body"]
  N_E128_1["E128.1<br/>Remainder and people begin crossing preparation"]
  N_E128_2["E128.2<br/>Remainder crossing complete"]
  N_E129_1["E129.1<br/>Main body and the remaining four wagons reach the South Berth"]
  N_E130_1["E130.1<br/>Main body and the remaining four wagons board the raft"]
  N_E131_1["E131.1<br/>Ferry raft carries the remainder and people to the north bank"]
  N_E132_1["E132.1<br/>Main body and remaining four wagons disembark on the north bank"]
  N_E133_1["E133.1<br/>The 24-wagon Main Section rejoins the main body"]
  N_E134_1["E134.1<br/>Convoy heads to the ford depot"]
  N_E135_1["E135.1<br/>Depot clerk begins unloading grain"]
  N_E135_2["E135.2<br/>Ford unloading complete"]
  N_E136_1["E136.1<br/>Main batch unloaded into the ford depot"]
  N_E137_1["E137.1<br/>Rear batch unloaded into the ford depot"]
  N_E138_1["E138.1<br/>Physically count the ford stock"]
  N_E139_1["E139.1<br/>Register the ford count"]
  N_E140_1["E140.1<br/>Medic brings the wounded man to the North Ford Medical Point"]
  N_E141_1["E141.1<br/>Medic begins bandaging"]
  N_E141_2["E141.2<br/>Bandaging complete"]
  N_E142_1["E142.1<br/>Register the bandaging and awaiting evacuation"]
  N_E091_1 --> N_E092_1
  N_E092_1 --> N_E093_1
  N_E093_1 --> N_E094_1
  N_E094_1 --> N_E095_1
  N_E094_1 --> N_E096_1
  N_E095_1 --> N_E097_1
  N_E096_1 --> N_E098_1
  N_E097_1 --> N_E098_1
  N_E097_1 --> N_E099_1
  N_E098_1 --> N_E098_2
  N_E098_1 --> N_E117_1
  N_E098_2 --> N_E116_1
  N_E099_1 --> N_E099_2
  N_E099_1 --> N_E100_1
  N_E099_1 --> N_E107_1
  N_E099_2 --> N_E105_1
  N_E100_1 --> N_E101_1
  N_E101_1 --> N_E102_1
  N_E102_1 --> N_E103_1
  N_E103_1 --> N_E104_1
  N_E104_1 --> N_E099_2
  N_E104_1 --> N_E106_1
  N_E104_1 --> N_E133_1
  N_E105_1 --> N_E122_1
  N_E106_1 --> N_E107_1
  N_E107_1 --> N_E108_1
  N_E108_1 --> N_E109_1
  N_E109_1 --> N_E110_1
  N_E110_1 --> N_E111_1
  N_E110_1 --> N_E112_1
  N_E110_1 --> N_E114_1
  N_E111_1 --> N_E113_1
  N_E112_1 --> N_E113_1
  N_E113_1 --> N_E115_1
  N_E113_1 --> N_E122_1
  N_E114_1 --> N_E114_2
  N_E114_2 --> N_E115_1
  N_E114_2 --> N_E123_1
  N_E115_1 --> N_E128_1
  N_E116_1 --> N_E118_1
  N_E116_1 --> N_E121_1
  N_E116_1 --> N_E122_1
  N_E116_1 --> N_E127_1
  N_E117_1 --> N_E121_1
  N_E118_1 --> N_E119_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E127_1
  N_E121_1 --> N_E121_2
  N_E121_2 --> N_E121_3
  N_E121_2 --> N_E140_1
  N_E121_3 --> N_E121_4
  N_E121_4 --> N_E127_1
  N_E122_1 --> N_E123_1
  N_E123_1 --> N_E124_1
  N_E124_1 --> N_E124_2
  N_E124_2 --> N_E125_1
  N_E125_1 --> N_E126_1
  N_E126_1 --> N_E128_1
  N_E127_1 --> N_E127_2
  N_E127_2 --> N_E128_1
  N_E128_1 --> N_E128_2
  N_E128_1 --> N_E129_1
  N_E128_2 --> N_E133_1
  N_E129_1 --> N_E130_1
  N_E130_1 --> N_E131_1
  N_E131_1 --> N_E132_1
  N_E132_1 --> N_E128_2
  N_E132_1 --> N_E140_1
  N_E133_1 --> N_E134_1
  N_E134_1 --> N_E135_1
  N_E135_1 --> N_E135_2
  N_E135_1 --> N_E136_1
  N_E135_1 --> N_E137_1
  N_E135_2 --> N_E138_1
  N_E136_1 --> N_E135_2
  N_E137_1 --> N_E135_2
  N_E138_1 --> N_E139_1
  N_E140_1 --> N_E141_1
  N_E141_1 --> N_E141_2
  N_E141_2 --> N_E142_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC003 | starts_together | E098.1 | E098.1 | E099.1 | E099.1 |
| CC004 | overlaps | E098.1 | E098.2 | E099.1 | E099.2 |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Actual Type/Item to recognize | asset_path |
| --- | --- | --- | --- |
| `A092` | ambush_enemy | Cliff-Mouth Ambushers | Assets/objects/Li/guard.json |
| `A093` | raft_kit | Actual ferry raft group | Assets/objects/Li/cargo_boat.json |
| `A094` | raft_master | Raft Master | Assets/objects/Li/artisan.json |
| `A095` | wounded_guard | Same Wounded Guard | Assets/objects/Li/guard.json |
| `A096` | captives | Two Separate Enemy Soldiers | Assets/objects/Li/guard.json |
| `A097` | clear_gap_kit | South-Bank Passage Obstacle | Assets/objects/Li/marker.json |
| `A098` | loss_book | Loss Register | Assets/objects/Li/document.json |
| `A099` | ford_clerk | North-Bank Depot Clerk | Assets/objects/Li/artisan.json |
| `A100` | ford_stack_stock | North-Bank Grain Depot Stock | Assets/objects/Li/crate.json |
| `A101` | ford_book | Ford Grain Register | Assets/objects/Li/document.json |
