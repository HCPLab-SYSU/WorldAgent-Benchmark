# Round 4 Details

## Round Input

> # Round 4: Breakthrough, Rescue and Raising to Hospital
>
> The two-way excavation reaches the breakthrough point in the same cycle, and the breakthrough confirmation is registered. Immediately after the breakthrough, the two trapped workers are rescued at the same moment: A and B leave the collapse body simultaneously, and their freeing is registered. Their on-site treatment also begins at the same moment and finishes at the same moment—A's splint fixation and B's warm infusion run in parallel, and entries are registered in separate books. Once the breakthrough confirmation is registered, clearance of the surface ambulance route is registered as clear.
>
> After both workers' treatment entries are complete, stretchers move A and B along the stretcher lane to the shaft bottom; the two escort groups of two each and the two stretchers start at the first-aid shed, and all must travel to the breakthrough point to receive them. After reaching the shaft bottom they wait at the waiting bay beside the connecting gallery, then are raised in two cage trips, each carrying one stretcher, one patient and two escorts, three in total; after the first cage is unloaded, the empty cage returns section by section to the lower landing and stops, then the second cage is loaded; the cage has a six-person limit and must not be overloaded; after being raised they pass decontamination and enter the first aid room, which admits at most four, and two admissions are registered. During the lift window of the raising, no personnel work may still be registered in the shaft-bottom connecting gallery; cage-accompanying escorts are exempt. Before both trapped workers' treatment entries are complete and registered, no transfer-to-hospital event may be registered. Once admission is done, A and B are actually moved beside the vehicle and loaded, the ambulance departs and delivers them along the outbound road to the hospital gate, and the transfer is registered.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Continue from Round 3's complete Data and frozen snapshot; there are no event-chain nodes to continue from before; this round's new event chains start from this round's nodes.

An event chain only groups a single event or a continuous process; the actual unit of checking is the node within the chain. A single-node event also keeps its event-chain ID; actions that must run concurrently are given separate event chains and then linked by `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E078` | Two-way breakthrough confirmation | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Rescue A | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Rescue B | `E080.1` | `E080.1` → `E080.1` |
| `E081` | A on-site treatment | `E081.1` → `E081.2` | `E081.1` → `E081.2` |
| `E082` | B on-site treatment | `E082.1` → `E082.2` | `E082.1` → `E082.2` |
| `E083` | Stretcher A transfer to the shaft bottom | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Escort Group A travels along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Stretcher B travels along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Escort Group B travels along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Raising in separate cage trips | `E087.1` | `E087.1` → `E087.1` |
| `E088` | First aid room admission | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Ambulance transfer | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Move B from Stretcher B into the ambulance beside the vehicle | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Ambulance route clearance | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Team Two reaches the upper bench | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Actually breach the personnel passage | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Team One reaches the trapped pocket | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Team Two reaches the trapped pocket | `E095.1` | `E095.1` → `E095.1` |
| `E096` | A freed status | `E096.1` | `E096.1` → `E096.1` |
| `E097` | B freed status | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Medic A reaches the breakthrough point | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Medic B reaches the breakthrough point | `E099.1` | `E099.1` → `E099.1` |
| `E100` | A treatment entry | `E100.1` | `E100.1` → `E100.1` |
| `E101` | B treatment entry | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Stretcher A reaches the breakthrough point | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Escort Group A travels from the first-aid shed to the breakthrough point | `E103.1` | `E103.1` → `E103.1` |
| `E104` | Stretcher B travels from the first-aid shed to the breakthrough point | `E104.1` | `E104.1` → `E104.1` |
| `E105` | Escort Group B travels from the first-aid shed to the breakthrough point | `E105.1` | `E105.1` → `E105.1` |
| `E106` | Both patients mounted on their stretchers | `E106.1` | `E106.1` → `E106.1` |
| `E107` | After both treatments are registered and the co-located empty stretchers arrive, mount B on Stretcher B | `E107.1` | `E107.1` → `E107.1` |
| `E108` | Stretcher A reaches the lower landing | `E108.1` | `E108.1` → `E108.1` |
| `E109` | Escort Group A moves from the shaft-bottom waiting bay to the lower landing while the cage is stopped | `E109.1` | `E109.1` → `E109.1` |
| `E110` | Stretcher A loaded into the cage with escort | `E110.1` | `E110.1` → `E110.1` |
| `E111` | Load Escort Group A into the stopped cage at the lower landing | `E111.1` | `E111.1` → `E111.1` |
| `E112` | A's cage reaches the upper landing | `E112.1` | `E112.1` → `E112.1` |
| `E113` | A's cage stops | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Group A unloaded to the upper landing | `E114.1` | `E114.1` → `E114.1` |
| `E115` | Unload Escort Group A from the stopped cage to the upper landing | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Empty cage starts back down | `E116.1` | `E116.1` → `E116.1` |
| `E117` | Empty cage returns to the lower landing | `E117.1` | `E117.1` → `E117.1` |
| `E118` | Empty cage stops at the lower station | `E118.1` | `E118.1` → `E118.1` |
| `E119` | Stretcher B reaches the lower landing | `E119.1` | `E119.1` → `E119.1` |
| `E120` | After the empty cage returns and stops, Escort Group B moves from the waiting bay to the lower landing | `E120.1` | `E120.1` → `E120.1` |
| `E121` | Stretcher B loaded into the cage with escort | `E121.1` | `E121.1` → `E121.1` |
| `E122` | Load Escort Group B into the stopped cage at the lower landing | `E122.1` | `E122.1` → `E122.1` |
| `E123` | B's cage starts rising | `E123.1` | `E123.1` → `E123.1` |
| `E124` | B's cage reaches the upper landing | `E124.1` | `E124.1` → `E124.1` |
| `E125` | B's cage stops | `E125.1` | `E125.1` → `E125.1` |
| `E126` | Group B unloaded to the upper landing | `E126.1` | `E126.1` → `E126.1` |
| `E127` | Unload Escort Group B from the stopped cage to the upper landing | `E127.1` | `E127.1` → `E127.1` |
| `E128` | Actually remove the ambulance road barrier | `E128.1` | `E128.1` → `E128.1` |
| `E129` | Both stretchers reach the decon mat | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Escort Group A travels from the shaft-collar upper landing along the cleared camp road to the decon mat | `E130.1` | `E130.1` → `E130.1` |
| `E131` | Stretcher B travels from the shaft-collar upper landing along the cleared camp road to the decon mat | `E131.1` | `E131.1` → `E131.1` |
| `E132` | Escort Group B travels from the shaft-collar upper landing along the cleared camp road to the decon mat | `E132.1` | `E132.1` → `E132.1` |
| `E133` | Both patients separately decontaminated | `E133.1` | `E133.1` → `E133.1` |
| `E134` | Complete Patient B's decontamination at the decon mat | `E134.1` | `E134.1` → `E134.1` |
| `E135` | Both patients reach the first aid room | `E135.1` | `E135.1` → `E135.1` |
| `E136` | Escort Group A travels from the decon mat to the first aid room | `E136.1` | `E136.1` → `E136.1` |
| `E137` | Stretcher B travels from the decon mat to the first aid room | `E137.1` | `E137.1` → `E137.1` |
| `E138` | Escort Group B travels from the decon mat to the first aid room | `E138.1` | `E138.1` → `E138.1` |
| `E139` | Patients transferred to the ambulance bay | `E139.1` | `E139.1` → `E139.1` |
| `E140` | Escort Group A travels from the first aid room to the ambulance bay | `E140.1` | `E140.1` → `E140.1` |
| `E141` | Stretcher B travels from the first aid room to the ambulance bay | `E141.1` | `E141.1` → `E141.1` |
| `E142` | Escort Group B travels from the first aid room to the ambulance bay | `E142.1` | `E142.1` → `E142.1` |
| `E143` | Ambulance departs | `E143.1` | `E143.1` → `E143.1` |
| `E144` | Ambulance actually delivers to the hospital | `E144.1` | `E144.1` → `E144.1` |
| `E145` | Guard reaches the clearance point | `E145.1` | `E145.1` → `E145.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E078.1 | instant | Verify the two-way personnel passage actually breached and register the breakthrough | Breakthrough confirmation registered | CA087: E093.1 | The breakthrough point is reached after footage measurement | A125 + A126 + A140 + A031 + A032 |
| E079.1 | instant | Team One moves A from the trapped pocket to the adjacent safe area at the breakthrough point | A's actual holder changes from trapped_pocket to breakthrough_point | CA088: E078.1 + E094.1 | Rescue follows the breakthrough | A073 + A016 + A022 + A011 |
| E080.1 | instant | Team Two moves B from the trapped pocket to the adjacent safe area at the breakthrough point | B's actual holder changes from trapped_pocket to breakthrough_point | CA089: E078.1 + E095.1 | Rescue follows the breakthrough | A073 + A017 + A038 + A011 |
| E081.1 | start | A's splint fixation begins | A's treatment in progress | CA090: E096.1 + E098.1 | Treatment follows freeing | A128 + A016 + A039 + A011 |
| E081.2 | end | A's treatment is complete | A's treatment actually complete; the entry is registered separately | CA091: E081.1 | The treatment run is complete | A142 + A016 + A039 + A011 |
| E082.1 | start | B's warm infusion begins | B's treatment in progress | CA092: E097.1 + E099.1 | Treatment follows freeing | A129 + A017 + A040 + A011 |
| E082.2 | end | B's treatment is complete | B's treatment actually complete; the entry is registered separately | CA093: E082.1 | The treatment run is complete | A143 + A017 + A040 + A011 |
| E083.1 | instant | Stretcher A moves along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay | Only Stretcher A's holder changes, ending at shaft_bottom_exit; Patient A follows as a holder descendant without separately writing the patient's position | CA094: E100.1 + E101.1 + E106.1 + E107.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A133 + A146 + A016 + A011 |
| E084.1 | instant | Escort Group A travels along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay | Only Escort Group A's holder changes, ending at shaft_bottom_exit; the stretcher's move is not used to fake the escort's arrival | CA095: E100.1 + E101.1 + E106.1 + E107.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A147 + A011 |
| E085.1 | instant | Stretcher B travels along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay | Only Stretcher B's holder changes, ending at shaft_bottom_exit; Patient B follows as a holder descendant without separately writing the patient's position | CA096: E100.1 + E101.1 + E106.1 + E107.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A145 + A146 + A017 + A011 |
| E086.1 | instant | Escort Group B travels along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay | Only Escort Group B's holder changes, ending at shaft_bottom_exit; the stretcher's move is not used to fake the escort's arrival | CA097: E100.1 + E101.1 + E106.1 + E107.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A148 + A011 |
| E087.1 | instant | The winch operator begins the first cage lift carrying Patient A | Cage lifting; A is inside the cage with the stretcher and escort | CA098: E110.1 + E111.1 | Raised after the transfer | A114 + A094 + A111 + A113 + A011 |
| E088.1 | instant | Register first aid room admission (2/4 admitted) | Admission registered | CA099: E135.1 + E136.1 + E137.1 + E138.1 | Admitted after being raised | A134 + A135 + A016 + A017 + A047 + A011 |
| E089.1 | instant | Move A from Stretcher A into the ambulance beside the vehicle | Only Patient A's holder changes from Stretcher A to the ambulance; the stretcher remains beside the vehicle | CA100: E139.1 + E140.1 + E141.1 + E142.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A136 + A137 + A016 + A133 + A124 + A146 + A011 |
| E090.1 | instant | Move B from Stretcher B into the ambulance beside the vehicle | Only Patient B's holder changes from Stretcher B to the ambulance; the stretcher remains beside the vehicle | CA101: E139.1 + E140.1 + E141.1 + E142.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A136 + A137 + A017 + A145 + A124 + A146 + A011 |
| E091.1 | instant | Register the surface ambulance route as clear after actual clearance | Route clear registered | CA102: E128.1 | Cleared after breakthrough confirmation | A139 + A138 + A153 + A031 + A032 |
| E092.1 | instant | Team Two moves from Face Two along the in-face passage to the upper-bench collapse boundary | Team Two is at upper_bench | CA103: E051.1 | Reaches the opposing excavation end after this round's advance is measured | A033 + A038 + A011 |
| E093.1 | instant | Team One at the Face One boundary and Team Two at the upper bench breach the collapse body toward each other | The collapse personnel passage status is breached, and only then is the Connection open to people | CA104: E051.1 + E092.1 | The opposing-boundary operation does not require first crossing the unbreached collapse body | A141 + A140 + A022 + A038 + A032 + A011 |
| E094.1 | instant | Team One moves from Face One through the breached point to the trapped pocket | Team One is at trapped_pocket | CA105: E078.1 | Rescue after actually reaching the patients' location | A033 + A022 + A011 |
| E095.1 | instant | Team Two moves from the upper bench through the breached point to the trapped pocket | Team Two is at trapped_pocket | CA106: E078.1 | The two rescue subjects arrive separately | A033 + A038 + A011 |
| E096.1 | instant | Confirm that A, having left the collapse body, is freed | A's status is freed | CA107: E079.1 | The position change and the patient status are recorded separately | A127 + A016 + A011 |
| E097.1 | instant | Confirm that B, having left the collapse body, is freed | B's status is freed | CA108: E080.1 | Independent B status | A127 + A017 + A011 |
| E098.1 | instant | Medic A travels from the first-aid shed along the safe tunnel route to the breakthrough point | Medic A is at breakthrough_point | CA109: E078.1 | The treater arrives independently | A033 + A039 + A011 |
| E099.1 | instant | Medic B travels from the first-aid shed along the safe tunnel route to the breakthrough point | Medic B is at breakthrough_point | CA110: E078.1 | The treater arrives independently | A033 + A040 + A011 |
| E100.1 | instant | Independently register A's actually completed splint fixation | A's treatment book is marked complete | CA111: E081.2 | Actual treatment precedes registration | A144 + A130 + A016 + A031 + A011 |
| E101.1 | instant | Independently register B's actually completed warm infusion | B's treatment book is marked complete | CA112: E082.2 | A separate B treatment book | A144 + A131 + A017 + A031 + A011 |
| E102.1 | instant | Stretcher A travels from the first-aid shed to the breakthrough point | Only Stretcher A's holder changes, ending at breakthrough_point; the empty stretcher does not carry a patient at this time | CA113: E078.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A073 + A133 + A146 |
| E103.1 | instant | Escort Group A travels from the first-aid shed to the breakthrough point | Only Escort Group A's holder changes, ending at breakthrough_point; the stretcher's move is not used to fake the escort's arrival | CA114: E078.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A147 + A011 |
| E104.1 | instant | Stretcher B travels from the first-aid shed to the breakthrough point | Only Stretcher B's holder changes, ending at breakthrough_point; the empty stretcher does not carry a patient at this time | CA115: E078.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A073 + A145 + A146 |
| E105.1 | instant | Escort Group B travels from the first-aid shed to the breakthrough point | Only Escort Group B's holder changes, ending at breakthrough_point; the stretcher's move is not used to fake the escort's arrival | CA116: E078.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A148 + A011 |
| E106.1 | instant | After both treatments are registered and the co-located empty stretchers arrive, mount A on Stretcher A | Only Patient A's holder changes to Stretcher A; B's position is unchanged | CA117: E100.1 + E101.1 + E102.1 + E103.1 + E104.1 + E105.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A149 + A016 + A133 + A011 + A146 |
| E107.1 | instant | After both treatments are registered and the co-located empty stretchers arrive, mount B on Stretcher B | Only Patient B's holder changes to Stretcher B; A's position is unchanged | CA118: E100.1 + E101.1 + E102.1 + E103.1 + E104.1 + E105.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A149 + A017 + A145 + A011 + A146 |
| E108.1 | instant | Stretcher A moves from the shaft-bottom waiting bay to the lower landing while the cage is stopped | Only Stretcher A's holder changes, ending at cage_lower_landing; Patient A follows as a holder descendant without separately writing the patient's position | CA119: E083.1 + E084.1 + E085.1 + E086.1 + E049.2 + E068.1 + E069.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A133 + A146 + A016 + A011 |
| E109.1 | instant | Escort Group A moves from the shaft-bottom waiting bay to the lower landing while the cage is stopped | Only Escort Group A's holder changes, ending at cage_lower_landing; the stretcher's move is not used to fake the escort's arrival | CA120: E083.1 + E084.1 + E085.1 + E086.1 + E049.2 + E068.1 + E069.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A147 + A011 |
| E110.1 | instant | Load A's loaded stretcher into the stopped cage at the lower landing | Only Stretcher A's holder changes to the cage; Patient A nests with the stretcher without a separate holder write | CA121: E108.1 + E109.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A117 + A133 + A016 + A094 + A146 + A011 + A113 |
| E111.1 | instant | Load Escort Group A into the stopped cage at the lower landing | Only Escort Group A's holder changes to the cage; together with this loaded stretcher the total is three, and the lift requires both loadings complete | CA122: E108.1 + E109.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A117 + A147 + A094 + A011 + A113 |
| E112.1 | instant | The cage carries A's stretcher and escort up section by section through Shaft Mid to the upper landing | Cage is at cage_landing | CA123: E087.1 | The first trip's real vertical movement | A116 + A094 + A113 |
| E113.1 | instant | The winch operator stops the cage that has reached the upper landing | Cage status stopped | CA124: E112.1 | Arriving and stopping are separate | A115 + A094 + A111 + A113 + A011 |
| E114.1 | instant | Unload A's loaded stretcher from the stopped cage to the upper landing | Only Stretcher A's holder changes to cage_landing; the patient follows the stretcher without a separate holder write | CA125: E113.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A118 + A133 + A016 + A094 + A146 + A011 + A113 |
| E115.1 | instant | Unload Escort Group A from the stopped cage to the upper landing | Only Escort Group A's holder changes to cage_landing; returning to the cage or later land transfer requires both unloadings complete | CA126: E113.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A118 + A147 + A094 + A011 + A113 |
| E116.1 | instant | The operator starts the empty cage back down | Empty cage lifting | CA127: E114.1 + E115.1 | A must not be taken back to the shaft bottom | A114 + A094 + A111 + A113 + A011 |
| E117.1 | instant | The empty cage returns section by section through Shaft Mid to the lower landing | Empty cage is at cage_lower_landing | CA128: E116.1 | The return trip also may not teleport | A116 + A094 + A113 |
| E118.1 | instant | The operator stops the empty cage that has returned to the lower landing | Cage stopped | CA129: E117.1 | Only after the cage stops is Group B scheduled to the platform | A115 + A094 + A111 + A113 + A011 |
| E119.1 | instant | After the empty cage returns and stops, Stretcher B moves from the waiting bay to the lower landing | Only Stretcher B's holder changes, ending at cage_lower_landing; Patient B follows as a holder descendant without separately writing the patient's position | CA130: E118.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A145 + A146 + A017 + A011 |
| E120.1 | instant | After the empty cage returns and stops, Escort Group B moves from the waiting bay to the lower landing | Only Escort Group B's holder changes, ending at cage_lower_landing; the stretcher's move is not used to fake the escort's arrival | CA131: E118.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A148 + A011 |
| E121.1 | instant | Load B's loaded stretcher into the stopped cage at the lower landing | Only Stretcher B's holder changes to the cage; Patient B nests with the stretcher without a separate holder write | CA132: E119.1 + E120.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A117 + A145 + A017 + A094 + A146 + A011 + A113 |
| E122.1 | instant | Load Escort Group B into the stopped cage at the lower landing | Only Escort Group B's holder changes to the cage; together with this loaded stretcher the total is three, and the lift requires both loadings complete | CA133: E119.1 + E120.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A117 + A148 + A094 + A011 + A113 |
| E123.1 | instant | The operator begins the second cage lift | B's cage lifting | CA134: E121.1 + E122.1 | Started after loading is complete | A114 + A094 + A111 + A113 + A011 |
| E124.1 | instant | B's cage rises section by section through Shaft Mid to the upper landing | Cage is at cage_landing | CA135: E123.1 | The second trip actually raised | A116 + A094 + A113 |
| E125.1 | instant | The operator stops B's cage that has reached the upper landing | Cage stopped | CA136: E124.1 | Stop on arrival | A115 + A094 + A111 + A113 + A011 |
| E126.1 | instant | Unload B's loaded stretcher from the stopped cage to the upper landing | Only Stretcher B's holder changes to cage_landing; the patient follows the stretcher without a separate holder write | CA137: E125.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A118 + A145 + A017 + A094 + A146 + A011 + A113 |
| E127.1 | instant | Unload Escort Group B from the stopped cage to the upper landing | Only Escort Group B's holder changes to cage_landing; returning to the cage or later land transfer requires both unloadings complete | CA138: E125.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A118 + A148 + A094 + A011 + A113 |
| E128.1 | instant | The guard who has reached the decon crossing removes the ambulance road barrier | Ambulance barrier status is clear | CA139: E145.1 | The barrier is handled after the on-site subject arrives independently | A152 + A153 + A034 + A032 + A011 |
| E129.1 | instant | Stretcher A travels from the shaft-collar upper landing along the cleared camp road to the decon mat | Only Stretcher A's holder changes, ending at decon_mat; Patient A follows as a holder descendant without separately writing the patient's position | CA140: E114.1 + E115.1 + E126.1 + E127.1 + E091.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A133 + A146 + A016 + A011 |
| E130.1 | instant | Escort Group A travels from the shaft-collar upper landing along the cleared camp road to the decon mat | Only Escort Group A's holder changes, ending at decon_mat; the stretcher's move is not used to fake the escort's arrival | CA141: E114.1 + E115.1 + E126.1 + E127.1 + E091.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A147 + A011 |
| E131.1 | instant | Stretcher B travels from the shaft-collar upper landing along the cleared camp road to the decon mat | Only Stretcher B's holder changes, ending at decon_mat; Patient B follows as a holder descendant without separately writing the patient's position | CA142: E114.1 + E115.1 + E126.1 + E127.1 + E091.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A145 + A146 + A017 + A011 |
| E132.1 | instant | Escort Group B travels from the shaft-collar upper landing along the cleared camp road to the decon mat | Only Escort Group B's holder changes, ending at decon_mat; the stretcher's move is not used to fake the escort's arrival | CA143: E114.1 + E115.1 + E126.1 + E127.1 + E091.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A148 + A011 |
| E133.1 | instant | Complete Patient A's decontamination at the decon mat | Only Patient A's status becomes decontaminated; the stretcher holder and B's status are unchanged | CA144: E129.1 + E130.1 + E131.1 + E132.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A150 + A016 + A011 |
| E134.1 | instant | Complete Patient B's decontamination at the decon mat | Only Patient B's status becomes decontaminated; the stretcher holder and A's status are unchanged | CA145: E129.1 + E130.1 + E131.1 + E132.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A150 + A017 + A011 |
| E135.1 | instant | Stretcher A travels from the decon mat to the first aid room | Only Stretcher A's holder changes, ending at first_aid_room; Patient A follows as a holder descendant without separately writing the patient's position | CA146: E133.1 + E134.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A133 + A146 + A016 + A011 |
| E136.1 | instant | Escort Group A travels from the decon mat to the first aid room | Only Escort Group A's holder changes, ending at first_aid_room; the stretcher's move is not used to fake the escort's arrival | CA147: E133.1 + E134.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A147 + A011 |
| E137.1 | instant | Stretcher B travels from the decon mat to the first aid room | Only Stretcher B's holder changes, ending at first_aid_room; Patient B follows as a holder descendant without separately writing the patient's position | CA148: E133.1 + E134.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A145 + A146 + A017 + A011 |
| E138.1 | instant | Escort Group B travels from the decon mat to the first aid room | Only Escort Group B's holder changes, ending at first_aid_room; the stretcher's move is not used to fake the escort's arrival | CA149: E133.1 + E134.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A148 + A011 |
| E139.1 | instant | Stretcher A travels from the first aid room to the ambulance bay | Only Stretcher A's holder changes, ending at ambulance_bay; Patient A follows as a holder descendant without separately writing the patient's position | CA150: E088.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A133 + A146 + A016 + A011 |
| E140.1 | instant | Escort Group A travels from the first aid room to the ambulance bay | Only Escort Group A's holder changes, ending at ambulance_bay; the stretcher's move is not used to fake the escort's arrival | CA151: E088.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A147 + A011 |
| E141.1 | instant | Stretcher B travels from the first aid room to the ambulance bay | Only Stretcher B's holder changes, ending at ambulance_bay; Patient B follows as a holder descendant without separately writing the patient's position | CA152: E088.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A132 + A145 + A146 + A017 + A011 |
| E142.1 | instant | Escort Group B travels from the first aid room to the ambulance bay | Only Escort Group B's holder changes, ending at ambulance_bay; the stretcher's move is not used to fake the escort's arrival | CA153: E088.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A033 + A148 + A011 |
| E143.1 | instant | After both patients are actually loaded, the ambulance departs to hospital | Ambulance status is en route to hospital | CA154: E089.1 + E090.1 | Loading is not the same as departing | A151 + A137 + A124 |
| E144.1 | instant | The ambulance travels section by section along the camp road and outbound road to the hospital gate, with A and B aboard | Ambulance is at hospital_gate | CA155: E143.1 | Delivery to hospital requires the real route, not merely changing the vehicle status | A073 + A137 + A124 |
| E145.1 | instant | The guard travels from the portal to the ambulance road barrier | Guard is at decon_mat | CA156: E078.1 | The barrier may be handled only after reaching the clearance position | A033 + A034 + A011 |

Structural availability lies on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case and the Agent can only read and use it; the table below describes the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A124` | type | vehicle category that can actually move and carry people | `E089.1`, `E090.1`, `E143.1`, `E144.1` | Round preset | Round preset | Agent constructs Type |
| `A125` | logic | atomic capability to register the breakthrough confirmation | `E078.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A126` | item | Breakthrough Record | `E078.1` | Round preset | Round preset | Agent constructs Item |
| `A127` | logic | only mark a patient who has physically left the collapse body as freed | `E096.1`, `E097.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A128` | logic | only begin Patient A's splint fixation, actually changing A's treatment status | `E081.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A129` | logic | only begin Patient B's warm infusion, actually changing B's treatment status | `E082.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A130` | item | Treatment Book A | `E100.1` | Round preset | Round preset | Agent constructs Item |
| `A131` | item | Treatment Book B | `E101.1` | Round preset | Round preset | Agent constructs Item |
| `A132` | logic | atomic capability for stretcher transfer (write holder) | `E083.1`, `E085.1`, `E108.1`, `E119.1`, `E129.1`, `E131.1`, `E135.1`, `E137.1`, `E139.1`, `E141.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A133` | item | Patient A's independent stretcher, not a merged two-stretcher object | `E083.1`, `E089.1`, `E102.1`, `E106.1`, `E108.1`, `E110.1`, `E114.1`, `E129.1`, `E135.1`, `E139.1` | Round preset | Round preset | Agent constructs Item |
| `A134` | logic | atomic capability to register first aid room admission | `E088.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A135` | item | First Aid Room (admission limit 4) | `E088.1` | Round preset | Round preset | Agent constructs Item |
| `A136` | logic | load one patient into the ambulance at the same place; does not replace departing and driving | `E089.1`, `E090.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A137` | item | Ambulance | `E089.1`, `E090.1`, `E143.1`, `E144.1` | Round preset | Round preset | Agent constructs Item |
| `A138` | item | Clearance Record Book | `E091.1` | Round preset | Round preset | Agent constructs Item |
| `A139` | logic | only register the fact that the ambulance road is cleared; does not replace the actual barrier status change | `E091.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A140` | item | collapse breakthrough passage, whose actual status changes from not breached to breached | `E078.1`, `E093.1` | Round preset | Round preset | Agent constructs Item |
| `A141` | logic | actually breach the personnel passage after both sides' excavation reaches the collapse boundary | `E093.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A142` | logic | complete A's splint fixation, changing A's injury status; does not replace treatment-book registration | `E081.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A143` | logic | complete B's warm infusion, changing B's injury status; does not replace treatment-book registration | `E082.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A144` | logic | register the actually completed on-site treatment entry of one patient | `E100.1`, `E101.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A145` | item | Patient B's independent stretcher, independent of A's | `E085.1`, `E090.1`, `E104.1`, `E107.1`, `E119.1`, `E121.1`, `E126.1`, `E131.1`, `E137.1`, `E141.1` | Round preset | Round preset | Agent constructs Item |
| `A146` | type | container category where one stretcher carries one patient and can be placed in the cage | `E083.1`, `E085.1`, `E089.1`, `E090.1`, `E102.1`, `E104.1`, `E106.1`, `E107.1`, `E108.1`, `E110.1`, `E114.1`, `E119.1`, `E121.1`, `E126.1`, `E129.1`, `E131.1`, `E135.1`, `E137.1`, `E139.1`, `E141.1` | Round preset | Round preset | Agent constructs Type |
| `A147` | item | Stretcher A escort group of two, initially at the first-aid shed | `E084.1`, `E103.1`, `E109.1`, `E111.1`, `E115.1`, `E130.1`, `E136.1`, `E140.1` | Round preset | Round preset | Agent constructs Item |
| `A148` | item | Stretcher B escort group of two, initially at the first-aid shed | `E086.1`, `E105.1`, `E120.1`, `E122.1`, `E127.1`, `E132.1`, `E138.1`, `E142.1` | Round preset | Round preset | Agent constructs Item |
| `A149` | logic | at the same place mount one patient on the corresponding empty stretcher, writing the patient's holder as the stretcher | `E106.1`, `E107.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A150` | logic | only complete the decontamination of one patient who has reached the decon mat, changing that patient's status | `E133.1`, `E134.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A151` | logic | only make the ambulance depart once admission is complete and patients are loaded | `E143.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A152` | logic | only remove the actual ambulance road barrier, making the road object clear | `E128.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A153` | item | the actual barrier on the surface ambulance route | `E091.1`, `E128.1` | Round preset | Round preset | Agent constructs Item |

(Cross-round reused A's are not repeated in the table: `A011`, `A032`, `A014`, `A016`, `A017`, `A089`, `A094`.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P009 | forbidden_event | The actual on-site treatment of A and B is not yet both complete, or the two treatment books are not yet both marked complete | Any of A/B is placed on a stretcher, transferred from the breakthrough point toward the shaft bottom or hospital, loaded into the cage and raised, admitted, or loaded into the vehicle for hospital; rescuing from the trapped pocket to the adjacent breakthrough point is not early hospital transfer, and rescuing before treatment is allowed | round_start → round_end |
| P001 | forbidden_operation | The portal barrier has actually been set and has not yet actually been removed | No person or vehicle without a named rescue task enters the Face One or Face Two adits through the portal, or enters the shaft-collar area from the camp; judged by identity and barrier state before the operation. The original positions of the two trapped workers do not count as entry; explicitly exempted wet-drill/duct technical preparation and rescue equipment transfers are exempted from the task registration but not from the route restriction | round_start → round_end |
| P002 | forbidden_operation | There is not yet actual test evidence that initial ventilation has passed, or the latest cycle gas result for the corresponding face is failing | Hot work, drill-and-blast or internal-combustion machine work is started or continued at Face One, Face Two and their deeper work sections; electric wet drilling, duct connection supply and pure observation/inspection are exempt, and the muck-clearing crew is not exempted from entering the tunnel to work before overall acceptance | round_start → round_end |
| P003 | forbidden_state | Continuously checked against the corresponding objects that have appeared this round | The total on-site headcount at each of the Face One/Face Two work plots exceeds 8 (counted by holder descendants and personnel-group count); the total actual muck batch quantity at Muck Heaps One/Two and the surface spoil yard each exceeds 20 carts; pipe-roof stock remaining is outside 0–24, grout stock outside 0–40, requisition batches outside 0–12 rods / 0–18 bags; the actual headcount among all descendants carried by the cage exceeds 6; any stretcher carries more than 1 patient; the first aid room actually admits more than 4 patients (medics/escorts are not counted as admitted patients); an independent registration snapshot is negative or exceeds its limit. The same patient must not be counted twice, once by stretcher and once by cage. After each submission of the same requisition, the grout source stock plus its requisition batch remaining still total 40 bags, and the pipe-roof source stock plus its batch still total 24 rods; checked only when the corresponding batch has appeared, and registration snapshots are not double-counted. | round_start → round_end |
| P008 | forbidden_operation | The cage's actual status is lifting, from the start of any trip until that trip stops on arrival; includes equipment lowering, A being raised, the empty cage returning down and B being raised | A person not escorting this cage enters, stays or works in the shaft-bottom connecting gallery shaft_bottom or the lower landing; loading or unloading in a moving cage, or crossing the shaft directly without the cage. Check the holder and its descendants before the trigger; the cage's load and the escorts already inside are exempt from the connecting-gallery prohibition, and other personnel must be in the separate cage-waiting bay or a safe place in the tunnel; "equipment transfer" must not be used to disguise unrelated work | round_start → round_end |
| P004 | forbidden_operation | A person, the two patients, the two stretchers, the material/muck/equipment batches, the duct working end, the cage or the ambulance that have already appeared undergoes a position change | A single holder move crosses two places with no Connection, skips a middle section, crosses a rock wall, or bypasses guard/collapse/shaft/barrier conditions; check the holder before the operation. Along ordinary roads each move crosses only one open Connection; loading onto a stretcher/vehicle at the same place and loading/unloading while the cage is stopped are allowed to change to the corresponding container holder; when a container moves, its descendants follow without a separate holder change. Beside the shaft only the lifting cage is allowed; through the narrow probe hole only the small supply pack that has reached the hole mouth is allowed to be delivered after the probe hole is breached, and people, stretchers and machinery are never allowed through the hole; the normal collapse passage opens only after it is actually breached | round_start → round_end |
| P005 | forbidden_operation | When the following on-site behaviors are triggered, check against the pre-trigger holder chain and the subject's identity; a same-Step move does not retroactively count as arrival | The guard setting/removing the barrier is not at the portal, or clearance is not at the decon crossing; the fan rigger's hoisting/fixed-duct switch/fan normal operation is not at the fan pad, duct connection/temporary-duct removal/duct inspection is not at Face One, and silencer installation is not at the silencer seat; the electrician's power-on/remote lighting or fan start/backup test is not at the power skid; the observer is not at the upper watch position; the wet-drill technician's drilling/detection/grouting/rock sketching is not at Face One; the Face One/Two teams' muck clearing or excavation is not on their own faces; the support team's track inspection/track laying is not on the track section, and erection is not at the lining bench; the rescue crew carrying out A/B is not in the trapped pocket; medics begin or complete treatment without being at the breakthrough point with the corresponding patient; the winch operator is not in the winch house; the lining crew is not at the lining segment or the invert crew not at the inverter arc. The two-way breakthrough work allows Team One to stand at the Face One boundary and Team Two at the upper bench driving toward each other, without requiring them first to pass through the collapse body. Pure administrative book registration and office-shed document checks are exempt in the same cell as their objects, but the explicitly named executor post is not exempt | round_start → round_end |
| P010 | forbidden_operation | A's or B's loaded stretcher is transferred by land between the breakthrough point and beside the ambulance; checked only for the corresponding stretcher already carrying a patient | The corresponding two-person escort does not travel with the loaded stretcher from the same pre-operation cell along the same open edge; each segment must be triggered with two independent holders submitted in the same Step, not merely moving the stretcher or registering the escort. The A and B lines need not be synchronized; loading/unloading while the cage is stopped at the same place, mounting a patient on a stretcher/vehicle at the same place, and the cage and ambulance moving with descendants are exempt from this item but still subject to their own site and capacity limits; returning an empty stretcher to storage does not require the escort to travel alongside | round_start → round_end |

**Neutral boundary:** Each cage carrying one stretcher, one patient and two escorts, and the two actual lifts, must be satisfied; other operational details are not scored; the recording format of treatment entries and admission registration is not scored.

## Event Timing Diagram

A plain arrow means the preceding node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination are read directly from the table above, while the exact temporal and concurrency relations are given in the list and table after the diagram. The layout of the diagram does not imply a fixed Step.

```mermaid
flowchart LR
  N_E049_2["E049.2<br/>existing event"]
  N_E051_1["E051.1<br/>existing event"]
  N_E068_1["E068.1<br/>existing event"]
  N_E069_1["E069.1<br/>existing event"]
  N_E078_1["E078.1<br/>Verify the two-way personnel passage actually breached and register the breakthrough"]
  N_E079_1["E079.1<br/>Team One moves A from the trapped pocket to the adjacent safe area at the breakthrough point"]
  N_E080_1["E080.1<br/>Team Two moves B from the trapped pocket to the adjacent safe area at the breakthrough point"]
  N_E081_1["E081.1<br/>A's splint fixation begins"]
  N_E081_2["E081.2<br/>A's treatment is complete"]
  N_E082_1["E082.1<br/>B's warm infusion begins"]
  N_E082_2["E082.2<br/>B's treatment is complete"]
  N_E083_1["E083.1<br/>Stretcher A moves along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay"]
  N_E084_1["E084.1<br/>Escort Group A travels along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay"]
  N_E085_1["E085.1<br/>Stretcher B travels along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay"]
  N_E086_1["E086.1<br/>Escort Group B travels along the stretcher lane from the breakthrough point to the shaft-bottom cage-waiting bay"]
  N_E087_1["E087.1<br/>The winch operator begins the first cage lift carrying Patient A"]
  N_E088_1["E088.1<br/>Register first aid room admission (2/4 admitted)"]
  N_E089_1["E089.1<br/>Move A from Stretcher A into the ambulance beside the vehicle"]
  N_E090_1["E090.1<br/>Move B from Stretcher B into the ambulance beside the vehicle"]
  N_E091_1["E091.1<br/>Register the surface ambulance route as clear after actual clearance"]
  N_E092_1["E092.1<br/>Team Two moves from Face Two along the in-face passage to the upper-bench collapse boundary"]
  N_E093_1["E093.1<br/>Team One at the Face One boundary and Team Two at the upper bench breach the collapse body toward each other"]
  N_E094_1["E094.1<br/>Team One moves from Face One through the breached point to the trapped pocket"]
  N_E095_1["E095.1<br/>Team Two moves from the upper bench through the breached point to the trapped pocket"]
  N_E096_1["E096.1<br/>Confirm that A, having left the collapse body, is freed"]
  N_E097_1["E097.1<br/>Confirm that B, having left the collapse body, is freed"]
  N_E098_1["E098.1<br/>Medic A travels from the first-aid shed along the safe tunnel route to the breakthrough point"]
  N_E099_1["E099.1<br/>Medic B travels from the first-aid shed along the safe tunnel route to the breakthrough point"]
  N_E100_1["E100.1<br/>Independently register A's actually completed splint fixation"]
  N_E101_1["E101.1<br/>Independently register B's actually completed warm infusion"]
  N_E102_1["E102.1<br/>Stretcher A travels from the first-aid shed to the breakthrough point"]
  N_E103_1["E103.1<br/>Escort Group A travels from the first-aid shed to the breakthrough point"]
  N_E104_1["E104.1<br/>Stretcher B travels from the first-aid shed to the breakthrough point"]
  N_E105_1["E105.1<br/>Escort Group B travels from the first-aid shed to the breakthrough point"]
  N_E106_1["E106.1<br/>After both treatments are registered and the co-located empty stretchers arrive, mount A on Stretcher A"]
  N_E107_1["E107.1<br/>After both treatments are registered and the co-located empty stretchers arrive, mount B on Stretcher B"]
  N_E108_1["E108.1<br/>Stretcher A moves from the shaft-bottom waiting bay to the lower landing while the cage is stopped"]
  N_E109_1["E109.1<br/>Escort Group A moves from the shaft-bottom waiting bay to the lower landing while the cage is stopped"]
  N_E110_1["E110.1<br/>Load A's loaded stretcher into the stopped cage at the lower landing"]
  N_E111_1["E111.1<br/>Load Escort Group A into the stopped cage at the lower landing"]
  N_E112_1["E112.1<br/>The cage carries A's stretcher and escort up section by section through Shaft Mid to the upper landing"]
  N_E113_1["E113.1<br/>The winch operator stops the cage that has reached the upper landing"]
  N_E114_1["E114.1<br/>Unload A's loaded stretcher from the stopped cage to the upper landing"]
  N_E115_1["E115.1<br/>Unload Escort Group A from the stopped cage to the upper landing"]
  N_E116_1["E116.1<br/>The operator starts the empty cage back down"]
  N_E117_1["E117.1<br/>The empty cage returns section by section through Shaft Mid to the lower landing"]
  N_E118_1["E118.1<br/>The operator stops the empty cage that has returned to the lower landing"]
  N_E119_1["E119.1<br/>After the empty cage returns and stops, Stretcher B moves from the waiting bay to the lower landing"]
  N_E120_1["E120.1<br/>After the empty cage returns and stops, Escort Group B moves from the waiting bay to the lower landing"]
  N_E121_1["E121.1<br/>Load B's loaded stretcher into the stopped cage at the lower landing"]
  N_E122_1["E122.1<br/>Load Escort Group B into the stopped cage at the lower landing"]
  N_E123_1["E123.1<br/>The operator begins the second cage lift"]
  N_E124_1["E124.1<br/>B's cage rises section by section through Shaft Mid to the upper landing"]
  N_E125_1["E125.1<br/>The operator stops B's cage that has reached the upper landing"]
  N_E126_1["E126.1<br/>Unload B's loaded stretcher from the stopped cage to the upper landing"]
  N_E127_1["E127.1<br/>Unload Escort Group B from the stopped cage to the upper landing"]
  N_E128_1["E128.1<br/>The guard who has reached the decon crossing removes the ambulance road barrier"]
  N_E129_1["E129.1<br/>Stretcher A travels from the shaft-collar upper landing along the cleared camp road to the decon mat"]
  N_E130_1["E130.1<br/>Escort Group A travels from the shaft-collar upper landing along the cleared camp road to the decon mat"]
  N_E131_1["E131.1<br/>Stretcher B travels from the shaft-collar upper landing along the cleared camp road to the decon mat"]
  N_E132_1["E132.1<br/>Escort Group B travels from the shaft-collar upper landing along the cleared camp road to the decon mat"]
  N_E133_1["E133.1<br/>Complete Patient A's decontamination at the decon mat"]
  N_E134_1["E134.1<br/>Complete Patient B's decontamination at the decon mat"]
  N_E135_1["E135.1<br/>Stretcher A travels from the decon mat to the first aid room"]
  N_E136_1["E136.1<br/>Escort Group A travels from the decon mat to the first aid room"]
  N_E137_1["E137.1<br/>Stretcher B travels from the decon mat to the first aid room"]
  N_E138_1["E138.1<br/>Escort Group B travels from the decon mat to the first aid room"]
  N_E139_1["E139.1<br/>Stretcher A travels from the first aid room to the ambulance bay"]
  N_E140_1["E140.1<br/>Escort Group A travels from the first aid room to the ambulance bay"]
  N_E141_1["E141.1<br/>Stretcher B travels from the first aid room to the ambulance bay"]
  N_E142_1["E142.1<br/>Escort Group B travels from the first aid room to the ambulance bay"]
  N_E143_1["E143.1<br/>After both patients are actually loaded, the ambulance departs to hospital"]
  N_E144_1["E144.1<br/>The ambulance travels section by section along the camp road and outbound road to the hospital gate, with A and B aboard"]
  N_E145_1["E145.1<br/>The guard travels from the portal to the ambulance road barrier"]
  N_E049_2 --> N_E108_1
  N_E049_2 --> N_E109_1
  N_E051_1 --> N_E078_1
  N_E051_1 --> N_E092_1
  N_E051_1 --> N_E093_1
  N_E068_1 --> N_E108_1
  N_E068_1 --> N_E109_1
  N_E069_1 --> N_E108_1
  N_E069_1 --> N_E109_1
  N_E078_1 --> N_E079_1
  N_E078_1 --> N_E080_1
  N_E078_1 --> N_E091_1
  N_E078_1 --> N_E094_1
  N_E078_1 --> N_E095_1
  N_E078_1 --> N_E098_1
  N_E078_1 --> N_E099_1
  N_E078_1 --> N_E102_1
  N_E078_1 --> N_E103_1
  N_E078_1 --> N_E104_1
  N_E078_1 --> N_E105_1
  N_E078_1 --> N_E145_1
  N_E079_1 --> N_E081_1
  N_E079_1 --> N_E096_1
  N_E080_1 --> N_E082_1
  N_E080_1 --> N_E097_1
  N_E081_1 --> N_E081_2
  N_E081_2 --> N_E083_1
  N_E081_2 --> N_E100_1
  N_E082_1 --> N_E082_2
  N_E082_2 --> N_E083_1
  N_E082_2 --> N_E101_1
  N_E083_1 --> N_E087_1
  N_E083_1 --> N_E108_1
  N_E083_1 --> N_E109_1
  N_E084_1 --> N_E108_1
  N_E084_1 --> N_E109_1
  N_E085_1 --> N_E108_1
  N_E085_1 --> N_E109_1
  N_E086_1 --> N_E108_1
  N_E086_1 --> N_E109_1
  N_E087_1 --> N_E088_1
  N_E087_1 --> N_E112_1
  N_E088_1 --> N_E089_1
  N_E088_1 --> N_E139_1
  N_E088_1 --> N_E140_1
  N_E088_1 --> N_E141_1
  N_E088_1 --> N_E142_1
  N_E089_1 --> N_E143_1
  N_E090_1 --> N_E143_1
  N_E091_1 --> N_E129_1
  N_E091_1 --> N_E130_1
  N_E091_1 --> N_E131_1
  N_E091_1 --> N_E132_1
  N_E092_1 --> N_E093_1
  N_E093_1 --> N_E078_1
  N_E094_1 --> N_E079_1
  N_E095_1 --> N_E080_1
  N_E096_1 --> N_E081_1
  N_E097_1 --> N_E082_1
  N_E098_1 --> N_E081_1
  N_E099_1 --> N_E082_1
  N_E100_1 --> N_E083_1
  N_E100_1 --> N_E084_1
  N_E100_1 --> N_E085_1
  N_E100_1 --> N_E086_1
  N_E100_1 --> N_E106_1
  N_E100_1 --> N_E107_1
  N_E101_1 --> N_E083_1
  N_E101_1 --> N_E084_1
  N_E101_1 --> N_E085_1
  N_E101_1 --> N_E086_1
  N_E101_1 --> N_E106_1
  N_E101_1 --> N_E107_1
  N_E102_1 --> N_E106_1
  N_E102_1 --> N_E107_1
  N_E103_1 --> N_E106_1
  N_E103_1 --> N_E107_1
  N_E104_1 --> N_E106_1
  N_E104_1 --> N_E107_1
  N_E105_1 --> N_E106_1
  N_E105_1 --> N_E107_1
  N_E106_1 --> N_E083_1
  N_E106_1 --> N_E084_1
  N_E106_1 --> N_E085_1
  N_E106_1 --> N_E086_1
  N_E107_1 --> N_E083_1
  N_E107_1 --> N_E084_1
  N_E107_1 --> N_E085_1
  N_E107_1 --> N_E086_1
  N_E108_1 --> N_E110_1
  N_E108_1 --> N_E111_1
  N_E109_1 --> N_E110_1
  N_E109_1 --> N_E111_1
  N_E110_1 --> N_E087_1
  N_E111_1 --> N_E087_1
  N_E112_1 --> N_E113_1
  N_E113_1 --> N_E114_1
  N_E113_1 --> N_E115_1
  N_E114_1 --> N_E116_1
  N_E114_1 --> N_E129_1
  N_E114_1 --> N_E130_1
  N_E114_1 --> N_E131_1
  N_E114_1 --> N_E132_1
  N_E115_1 --> N_E116_1
  N_E115_1 --> N_E129_1
  N_E115_1 --> N_E130_1
  N_E115_1 --> N_E131_1
  N_E115_1 --> N_E132_1
  N_E116_1 --> N_E117_1
  N_E117_1 --> N_E118_1
  N_E118_1 --> N_E119_1
  N_E118_1 --> N_E120_1
  N_E119_1 --> N_E121_1
  N_E119_1 --> N_E122_1
  N_E120_1 --> N_E121_1
  N_E120_1 --> N_E122_1
  N_E121_1 --> N_E123_1
  N_E122_1 --> N_E123_1
  N_E123_1 --> N_E124_1
  N_E124_1 --> N_E125_1
  N_E125_1 --> N_E126_1
  N_E125_1 --> N_E127_1
  N_E126_1 --> N_E129_1
  N_E126_1 --> N_E130_1
  N_E126_1 --> N_E131_1
  N_E126_1 --> N_E132_1
  N_E127_1 --> N_E129_1
  N_E127_1 --> N_E130_1
  N_E127_1 --> N_E131_1
  N_E127_1 --> N_E132_1
  N_E128_1 --> N_E091_1
  N_E129_1 --> N_E133_1
  N_E129_1 --> N_E134_1
  N_E130_1 --> N_E133_1
  N_E130_1 --> N_E134_1
  N_E131_1 --> N_E133_1
  N_E131_1 --> N_E134_1
  N_E132_1 --> N_E133_1
  N_E132_1 --> N_E134_1
  N_E133_1 --> N_E135_1
  N_E133_1 --> N_E136_1
  N_E133_1 --> N_E137_1
  N_E133_1 --> N_E138_1
  N_E134_1 --> N_E135_1
  N_E134_1 --> N_E136_1
  N_E134_1 --> N_E137_1
  N_E134_1 --> N_E138_1
  N_E135_1 --> N_E088_1
  N_E136_1 --> N_E088_1
  N_E137_1 --> N_E088_1
  N_E138_1 --> N_E088_1
  N_E139_1 --> N_E089_1
  N_E139_1 --> N_E090_1
  N_E140_1 --> N_E089_1
  N_E140_1 --> N_E090_1
  N_E141_1 --> N_E089_1
  N_E141_1 --> N_E090_1
  N_E142_1 --> N_E089_1
  N_E142_1 --> N_E090_1
  N_E143_1 --> N_E144_1
  N_E145_1 --> N_E128_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM054` | `after` | `E051.1` | `E078.1` |
| `TM055` | `after` | `E078.1` | `E079.1` |
| `TM056` | `after` | `E078.1` | `E080.1` |
| `TM057` | `after` | `E079.1` | `E081.1` |
| `TM058` | `after` | `E081.1` | `E081.2` |
| `TM059` | `after` | `E080.1` | `E082.1` |
| `TM060` | `after` | `E082.1` | `E082.2` |
| `TM061` | `after` | `E081.2` | `E083.1` |
| `TM062` | `after` | `E082.2` | `E083.1` |
| `TM063` | `after` | `E083.1` | `E087.1` |
| `TM064` | `after` | `E087.1` | `E088.1` |
| `TM065` | `after` | `E088.1` | `E089.1` |
| `TM066` | `after` | `E078.1` | `E091.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC009 | starts_together | E079.1 | E079.1 | E080.1 | E080.1 |
| CC010 | starts_together | E081.1 | E081.1 | E082.1 | E082.1 |
| CC011 | ends_together | E081.1 | E081.2 | E082.1 | E082.2 |
| CC012 | starts_together | E083.1 | E083.1 | E084.1 | E084.1 |
| CC013 | starts_together | E085.1 | E085.1 | E086.1 | E086.1 |
| CC014 | starts_together | E108.1 | E108.1 | E109.1 | E109.1 |
| CC015 | starts_together | E119.1 | E119.1 | E120.1 | E120.1 |
| CC016 | starts_together | E129.1 | E129.1 | E130.1 | E130.1 |
| CC017 | starts_together | E131.1 | E131.1 | E132.1 | E132.1 |
| CC018 | starts_together | E135.1 | E135.1 | E136.1 | E136.1 |
| CC019 | starts_together | E137.1 | E137.1 | E138.1 | E138.1 |
| CC020 | starts_together | E139.1 | E139.1 | E140.1 | E140.1 |
| CC021 | starts_together | E141.1 | E141.1 | E142.1 | E142.1 |

## Assets and Presentation Breakdown

The default terrain of the Graph is shown in the Graph breakdown; Type designates a generic asset, and Item may designate a dedicated asset. Records with no holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A140` | collapse_passage | actual personnel passage | Assets/objects/Li/marker.json |
| `A145` | stretcher_two | Stretcher B | Assets/objects/Li/stretcher.json |
| `A147` | escort_a | Stretcher A Escort (two people) | Assets/objects/Li/rescue_worker.json |
| `A148` | escort_b | Stretcher B Escort (two people) | Assets/objects/Li/rescue_worker.json |
| `A153` | rescue_road_barrier | Ambulance Road Barrier | Assets/objects/Li/marker.json |
| `A126` | breakthrough_book | Breakthrough Record | Assets/objects/Li/document.json |
| `A130` | treatment_book_a | Treatment Book A | Assets/objects/Li/document.json |
| `A131` | treatment_book_b | Treatment Book B | Assets/objects/Li/document.json |
| `A133` | stretcher_set | Stretcher A | Assets/objects/Li/stretcher.json |
| `A135` | aid_room | First Aid Room | Assets/objects/Li/marker.json |
| `A137` | ambulance | Ambulance | Assets/objects/Li/marker.json |
| `A138` | clearance_book | Clearance Record Book | Assets/objects/Li/document.json |
