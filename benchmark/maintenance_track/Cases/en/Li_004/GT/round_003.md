# Round 3 Details

## Round Input

> # Round 3: Surrender and Joint Administration
>
> The joint burial team stands by at the outside cemetery, the surveyor stands by at the dock plank bridge, the caravan pathfinder is still at the upstream bank road outer edge, and the two joint-administration ford guard rotations assemble at the guard barracks. At daybreak the surrender begins: the two packs' surrender-accepting envoys take position in front of the granary, the Crow Gang hands over all its weapons, which are registered, and the completion of the surrender ceremony is registered; the Wolf and Kite sides jointly count the granary and register the surplus grain figure; the two sides' burial teams carry the bodies in the town to the outside cemetery for burial and register it when done. Before the count the granary is sealed pending verification; once both sides are present they jointly unseal and count, and when the count is done the two sides review the surplus grain accounts and register them. The two teams of wounded that the armies had evacuated earlier are unloaded from their stretchers into their own rear medical tents, and each side's medics return to the tent and complete the handover. Once the surrender is settled, the two packs' main forces go to the north and south line shallows respectively to demolish their own remnant booms; after both lines are clear the channel is restored, and the restored channel is surveyed and charted.
>
> Only after both disarmament and the count are done does the parley open — before both are registered, no one may open the tent. The two envoys pitch the parley tent on the open ground beside the granary and enter it, and after the joint-administration parley opens, the Ford Joint-Administration Treaty is finally signed and recorded.
>
> Only when the treaty takes effect and the channel is restored does the ford reopen to trade — before the treaty is signed, the ford must not be written as already reopened. Once the treaty is signed, the two packs survey the joint-administration office site and compile the joint-administration guard roster, and the caravan has already scouted to the ford; the jointly administered ford thus enters a new phase.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Carries over all of Round 2's Data and frozen snapshot; this round has no event-chain nodes continued from the previous round.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E081` | Disarmament registration | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Granary count | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Collecting and burying the dead | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Boom removal and channel restoration | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Joint-administration parley | `E085.1` → `E085.2` | `E085.1` → `E085.2` |
| `E086` | Ford reopened | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Surrender ceremony | `E087.1` → `E087.2` | `E087.1` → `E087.2` |
| `E088` | Wounded handover | `E088.1` | `E088.1` → `E088.1` |
| `E089` | Granary sealing and verification | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Caravan pathfinding | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Office site selection | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Guard roster compilation | `E092.1` | `E092.1` → `E092.1` |
| `E093` | Surplus grain review | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Channel survey | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Kite Envoy reaches the granary | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Weapons actually handed over | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Seal-and-verify registration | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Joint unsealing and count | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Burial team reaches the market street | `E099.1` | `E099.1` → `E099.1` |
| `E100` | Collect bodies | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Bodies carried to the cemetery | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Bodies placed at the cemetery | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Burial complete | `E103.1` | `E103.1` → `E103.1` |
| `E104` | Main force reaches the remnant boom | `E104.1` | `E104.1` → `E104.1` |
| `E105` | Main force reaches the remnant boom | `E105.1` | `E105.1` → `E105.1` |
| `E106` | South boom demolished | `E106.1` | `E106.1` → `E106.1` |
| `E107` | Channel restored | `E107.1` | `E107.1` → `E107.1` |
| `E108` | Medic returns to the medical tent | `E108.1` | `E108.1` → `E108.1` |
| `E109` | Wounded unloaded into the medical tent | `E109.1` | `E109.1` → `E109.1` |
| `E110` | Medic returns to the medical tent | `E110.1` | `E110.1` → `E110.1` |
| `E111` | Wounded unloaded into the medical tent | `E111.1` | `E111.1` → `E111.1` |
| `E112` | Kite medical tent handover | `E112.1` | `E112.1` → `E112.1` |
| `E113` | Wolf Envoy reaches the tent ground | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Kite Envoy reaches the tent ground | `E114.1` | `E114.1` → `E114.1` |
| `E115` | Pitch the parley tent | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Pathfinder reaches the ford | `E116.1` | `E116.1` → `E116.1` |
| `E117` | Envoy reaches the office site | `E117.1` | `E117.1` → `E117.1` |
| `E118` | Envoy reaches the office site | `E118.1` | `E118.1` → `E118.1` |
| `E119` | Survey to the north shallows | `E119.1` | `E119.1` → `E119.1` |
| `E120` | Survey to the south shallows | `E120.1` | `E120.1` → `E120.1` |
| `E121` | Surveyor takes position at the landing head | `E121.1` | `E121.1` → `E121.1` |
| `E122` | Original garrison actually surrenders | `E122.1` | `E122.1` → `E122.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E081.1` | `instant` | Register the weapons actually handed over by the original garrison in the wartime ledger | The disarmament register is recorded | `CA093`: `E096.1` | Disarm after surrender | `A069` + `A075` + `A099` + `A077` + `A021` + `A047` + `A051` + `A008` + `A009` + `A018` |
| `E082.1` | `instant` | Both sides jointly count the granary | The grain store register records: 300 shi of grain | `CA094`: `E098.1` | Count after surrender | `A070` + `A054` + `A055` + `A077` + `A021` + `A008` + `A009` + `A018` |
| `E083.1` | `instant` | Enter the completed collecting and burial into the wartime ledger | The burial is recorded | `CA095`: `E103.1` | Collect the dead after the truce | `A071` + `A077` + `A021` + `A098` + `A099` + `A100` + `A018` |
| `E084.1` | `instant` | The Wolf main force demolishes the already-broken north boom on site at the north line | The north line river boom's state is demolished, and the timber stays at the north boom post | `CA096`: `E104.1` | Remove the boom and restore the channel after the truce | `A072` + `A015` + `A030` + `A045` + `A051` |
| `E085.1` | `start` | The joint-administration parley begins | The actual parley tent's state is in_parley | `CA097`: `E115.1` + `E081.1` + `E082.1` | Begin the parley only after disarmament and the count are both complete | `A073` + `A095` + `A078` + `A008` + `A009` + `A018` |
| `E085.2` | `end` | The Ford Joint-Administration Treaty is signed | The treaty is recorded | `CA098`: `E085.1` | Sign after the parley | `A028` + `A076` + `A021` + `A008` + `A009` + `A018` |
| `E086.1` | `instant` | The ford reopens to trade | The actual ford trade state is open | `CA099`: `E085.2` + `E107.1` | Reopen only after the treaty takes effect and the channel is restored | `A074` + `A093` + `A078` + `A103` + `A018` |
| `E087.1` | `start` | The Wolf Envoy goes from the north bank beacon post to the granary yard via the already-broken boom and gate route | The Wolf surrender-accepting envoy is actually at the granary yard | `CA100`: `E037.1` + `E079.1` | The surrender-accepting envoy takes position after the surrender | `A022` + `A008` + `A018` |
| `E087.2` | `end` | The completion of the surrender ceremony is registered | The completion of the surrender ceremony is recorded | `CA101`: `E122.1` | Perform the ceremony after the envoy is in position | `A079` + `A050` + `A021` + `A047` + `A051` + `A008` + `A009` + `A018` |
| `E088.1` | `instant` | The Wolf medic takes over the Wolf wounded already unloaded at the north bank medical tent | The Wolf wounded's state is handed_over | `CA102`: `E109.1` | Hand over only after own wounded actually reach the medical tent and are unloaded | `A080` + `A063` + `A052` + `A048` + `A018` |
| `E089.1` | `instant` | Seal the granary pending verification before the count | The original granary door's state is sealed_pending_verification | `CA103`: `E087.1` + `E095.1` | Seal the granary pending verification after the surrender | `A081` + `A094` + `A078` + `A008` + `A009` + `A018` |
| `E090.1` | `instant` | Record that the caravan pathfinder actually scouted to the ford | The caravan pathfinding is recorded | `CA104`: `E116.1` | Caravan pathfinding after the channel is restored | `A082` + `A092` + `A090` + `A102` + `A018` |
| `E091.1` | `instant` | The two packs survey the joint-administration office site | The office site is recorded | `CA105`: `E117.1` + `E118.1` | Choose the site after the treaty is signed | `A083` + `A084` + `A090` + `A008` + `A009` + `A018` |
| `E092.1` | `instant` | The two packs compile the joint-administration guard roster | The guard roster is recorded | `CA106`: `E085.2` | Compile the guard roster after the treaty is signed | `A085` + `A086` + `A090` + `A104` + `A105` + `A051` |
| `E093.1` | `instant` | Review the surplus grain accounts after the count | The surplus grain review is recorded | `CA107`: `E082.1` | Review the accounts after the count | `A087` + `A054` + `A055` + `A077` + `A021` + `A008` + `A009` + `A018` |
| `E094.1` | `instant` | Chart the restored channel and register it | The channel chart is recorded | `CA108`: `E120.1` | Survey after channel restoration | `A088` + `A089` + `A090` + `A103` + `A018` |
| `E095.1` | `instant` | The Kite Envoy goes from the south bank beacon post to the granary yard via the already-broken boom and gate route | The Kite surrender-accepting envoy is actually at the granary yard | `CA109`: `E037.1` + `E080.1` | Accept a surrender only after surrender | `A022` + `A009` + `A018` |
| `E096.1` | `instant` | The original Crow garrison unloads all the weapons it carries to the granary yard weapon-collection point in front of the two envoys | The original garrison weapons' holder changes from the original garrison to the granary yard | `CA110`: `E087.1` + `E095.1` | Actually hand over weapons after both envoys arrive | `A062` + `A075` + `A099` + `A047` + `A051` + `A008` + `A009` + `A018` |
| `E097.1` | `instant` | Record that the granary has actually been sealed pending verification | The seal-and-verify document records the sealing is complete | `CA111`: `E089.1` | Register after actually sealing | `A028` + `A091` + `A090` |
| `E098.1` | `instant` | The two envoys jointly unseal the original granary to inspect the grain store | The original granary door changes from sealed to opened for counting | `CA112`: `E097.1` | Jointly unseal only after sealing and verification | `A081` + `A094` + `A078` + `A008` + `A009` + `A018` |
| `E099.1` | `instant` | The joint burial team goes from the cemetery assembly point along the inner street to the market street where the bodies are | The burial team and the bodies are both at the market street | `CA113`: `E037.1` | The burial party actually arrives | `A022` + `A100` + `A018` |
| `E100.1` | `instant` | The joint burial team collects and picks up the bodies in the same cell | The body group's holder is the burial team | `CA114`: `E099.1` | Pick up at the same place | `A038` + `A098` + `A099` + `A100` + `A018` |
| `E101.1` | `instant` | The burial team carries the bodies from the town via the south-gate-outer branch road to the outside cemetery | The burial team and the bodies actually reach the cemetery | `CA115`: `E100.1` | Transport edge by edge | `A022` + `A100` + `A018` |
| `E102.1` | `instant` | The burial team unloads the bodies into the current cemetery | The bodies' holder is the outside cemetery | `CA116`: `E101.1` | Unload only on actual arrival | `A062` + `A098` + `A099` + `A100` + `A018` |
| `E103.1` | `instant` | The burial team completes the burial at the cemetery | The bodies' state is buried | `CA117`: `E102.1` | Bury after placement | `A101` + `A098` + `A099` + `A100` + `A018` |
| `E104.1` | `instant` | The north line main force goes from the town market street via this line's breached gate and landing to this line's remnant boom | Own main force is at the north line remnant boom work post | `CA118`: `E087.2` | Demolish the boom on site after the ceremony | `A022` + `A045` + `A051` |
| `E105.1` | `instant` | The south line main force goes from the town market street via this line's breached gate and landing to this line's remnant boom | Own main force is at the south line remnant boom work post | `CA119`: `E087.2` | Demolish the boom on site after the ceremony | `A022` + `A046` + `A051` |
| `E106.1` | `instant` | The Kite main force demolishes the already-broken south boom on site at the south line | The south line river boom's state is demolished, and the timber stays at the south boom post | `CA120`: `E105.1` | Independent demolition at the south line | `A072` + `A029` + `A030` + `A046` + `A051` |
| `E107.1` | `instant` | Confirm both the north and south line remnant booms are cleared and open the ford channel | The ford's channel_open is true, which does not yet mean trade | `CA121`: `E084.1` + `E106.1` + `E121.1` | Both lines cleared | `A097` + `A093` + `A078` + `A103` + `A018` |
| `E108.1` | `instant` | The north bank medic returns to his own rear medical tent along the evacuation route | The medic is at the north bank rear medical tent | `CA122`: `E062.1` | Actually returns to the handover place | `A022` + `A048` + `A018` |
| `E109.1` | `instant` | Own medic helps unload the wounded from own stretcher team into the current medical tent | Own wounded's holder is the north bank rear medical tent | `CA123`: `E108.1` | Unload at the same tent | `A062` + `A063` + `A052` + `A060` + `A061` + `A048` + `A018` |
| `E110.1` | `instant` | The south bank medic returns to his own rear medical tent along the evacuation route | The medic is at the south bank rear medical tent | `CA124`: `E074.1` | Actually returns to the handover place | `A022` + `A049` + `A018` |
| `E111.1` | `instant` | Own medic helps unload the wounded from own stretcher team into the current medical tent | Own wounded's holder is the south bank rear medical tent | `CA125`: `E110.1` | Unload at the same tent | `A062` + `A064` + `A052` + `A065` + `A061` + `A049` + `A018` |
| `E112.1` | `instant` | The Kite medic takes over the Kite wounded already unloaded at the south bank medical tent | The Kite wounded's state is handed_over | `CA126`: `E111.1` | Independent own-side handover | `A080` + `A064` + `A052` + `A049` + `A018` |
| `E113.1` | `instant` | After the count review, the Wolf Envoy walks from the granary yard to the adjacent parley tent ground | The Wolf Envoy is at the parley tent position | `CA127`: `E081.1` + `E093.1` | Actually arrive before the negotiation | `A022` + `A008` + `A018` |
| `E114.1` | `instant` | After the count review, the Kite Envoy walks from the granary yard to the adjacent parley tent ground | The Kite Envoy is at the parley tent position | `CA128`: `E081.1` + `E093.1` | Actually arrive before the negotiation | `A022` + `A009` + `A018` |
| `E115.1` | `instant` | The two envoys host pitching the joint-administration parley tent on the ground | The parley tent's state changes from not_pitched to pitched | `CA129`: `E113.1` + `E114.1` | Pitch on site | `A096` + `A095` + `A078` + `A008` + `A009` + `A018` |
| `E116.1` | `instant` | The caravan pathfinder goes from the upstream bank road along the opened shallows to the ford landing head | The caravan pathfinder is at the ford landing head | `CA130`: `E086.1` | Actually scout through after trade opens | `A022` + `A102` + `A018` |
| `E117.1` | `instant` | Own envoy goes from the parley tent along the yard road to the joint-administration office candidate site | Own envoy is at the office candidate site | `CA131`: `E085.2` | Survey on site | `A022` + `A008` + `A018` |
| `E118.1` | `instant` | Own envoy goes from the parley tent along the yard road to the joint-administration office candidate site | Own envoy is at the office candidate site | `CA132`: `E085.2` | Survey on site | `A022` + `A009` + `A018` |
| `E119.1` | `instant` | The surveyor goes edge by edge from the ford landing head to the cleared north line reach to survey | The surveyor is at the north line boom post | `CA133`: `E086.1` | Survey the north line on site | `A022` + `A103` + `A018` |
| `E120.1` | `instant` | The surveyor goes edge by edge from the north line reach along the ford shallows to the south line reach to survey | The surveyor is at the south line boom post | `CA134`: `E119.1` | The two lines cannot be surveyed remotely | `A022` + `A103` + `A018` |
| `E121.1` | `instant` | The surveyor goes from the dock plank bridge along the landing-head road to the ford landing head management position | The surveyor is actually at the ford landing head | `CA135`: `E084.1` + `E106.1` | On duty at the landing head before confirming the opening | `A022` + `A103` + `A018` |
| `E122.1` | `instant` | The two envoys receive the already-disarmed original Crow garrison at the granary yard | The original Crow garrison's state changes from surrender to already_accepted | `CA136`: `E081.1` | Register the ceremony completion only after actually accepting the surrender | `A106` + `A047` + `A051` + `A008` + `A009` + `A018` |

Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A069` | logic | Atomic ability to register disarmament | `E081.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | logic | Atomic ability to register the granary count | `E082.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A071` | logic | Atomic ability to register collecting and burial | `E083.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | logic | Atomic ability to set a single already-broken river boom on site to demolished; restoring the channel changes the ford state separately | `E084.1`, `E106.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A073` | logic | Atomic ability to change the actual parley tent from pitched to in_parley | `E085.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A074` | logic | Atomic ability to set the on-site ford trade state to open | `E086.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A075` | item | Crow Gang Weapons | `E081.1`, `E096.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | Text of the Ford Joint-Administration Treaty | `E085.2` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | Ford wartime ledger; remains the same object in later Rounds | `E081.1`, `E082.1`, `E083.1`, `E093.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | type | Category of ford, granary door, tent, office, plank bridge, and market facilities with real positions, each keeping its own status; the ford additionally has a boolean channel-open state | `E085.1`, `E086.1`, `E089.1`, `E098.1`, `E107.1`, `E115.1` | Round preset | Round preset | Agent constructs Type |
| `A079` | logic | Atomic ability to register the surrender ceremony | `E087.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A080` | logic | Atomic ability to set a single team of wounded, already unloaded at own medical tent and taken over by the medic, to handed_over | `E088.1`, `E112.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A081` | logic | Atomic ability to seal or unseal a single granary door on site | `E089.1`, `E098.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A082` | logic | Atomic ability to register caravan pathfinding | `E090.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A083` | logic | Atomic ability to register office site selection | `E091.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A084` | item | Joint-Administration Office Site Map | `E091.1` | Round preset | Round preset | Agent constructs Item |
| `A085` | logic | Atomic ability to register guard roster compilation | `E092.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A086` | item | Joint-Administration Guard Roster | `E092.1` | Round preset | Round preset | Agent constructs Item |
| `A087` | logic | Atomic ability to register the surplus grain review | `E093.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A088` | logic | Atomic ability to register the channel survey | `E094.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A089` | item | Channel Chart | `E094.1` | Round preset | Round preset | Agent constructs Item |
| `A090` | type | Category that can express ford documents and ledgers | `E090.1`, `E091.1`, `E092.1`, `E094.1`, `E097.1` | Round preset | Round preset | Agent constructs Type |
| `A091` | item | Granary Seal-and-Inspect Writ | `E097.1` | Round preset | Round preset | Agent constructs Item |
| `A092` | item | Caravan Pathfinding Writ | `E090.1` | Round preset | Round preset | Agent constructs Item |
| `A093` | item | Grey River Ford trade facility, initially with navigation closed and trade stopped | `E086.1`, `E107.1` | Round preset | Round preset | Agent constructs Item |
| `A094` | item | Ford original granary door, initially unsealed | `E089.1`, `E098.1` | Round preset | Round preset | Agent constructs Item |
| `A095` | item | Unpitched parley tent beside the granary | `E085.1`, `E115.1` | Round preset | Round preset | Agent constructs Item |
| `A096` | logic | Atomic ability to change the tent on site from not_pitched to pitched | `E115.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A097` | logic | Atomic ability to set the ford channel-open state to true after both the north and south remnant booms are actually cleared | `E107.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A098` | item | Group of fallen bodies in the town market street awaiting burial | `E083.1`, `E100.1`, `E102.1`, `E103.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | type | Category of weapon-and-body collections that can be placed on site or carried by a unit and have a handling state | `E081.1`, `E083.1`, `E096.1`, `E100.1`, `E102.1`, `E103.1` | Round preset | Round preset | Agent constructs Type |
| `A100` | item | Joint Burial Team | `E083.1`, `E099.1`, `E100.1`, `E101.1`, `E102.1`, `E103.1` | Round preset | Round preset | Agent constructs Item |
| `A101` | logic | Atomic ability to change the body group's state in the cemetery to buried | `E103.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A102` | item | Caravan Pathfinder | `E090.1`, `E116.1` | Round preset | Round preset | Agent constructs Item |
| `A103` | item | Joint Channel Surveyor | `E086.1`, `E094.1`, `E107.1`, `E119.1`, `E120.1`, `E121.1` | Round preset | Round preset | Agent constructs Item |
| `A104` | item | Joint-Administration First Ford Guard | `E092.1` | Round preset | Round preset | Agent constructs Item |
| `A105` | item | Joint-Administration Relief Ford Guard | `E092.1` | Round preset | Round preset | Agent constructs Item |
| `A106` | logic | Atomic ability to change a single on-site unit's assembly, on-duty, handover, incorporation, or combat phase state | `E122.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(`A054` granary grain store and `A055` grain quantity category were defined in Round 2; this round's `E089.1` and `E093.1` reuse them and do not establish them again.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P002` | `forbidden_event` | Always | Burn the ford original granary, the north bank camp granary, the south bank camp granary, or the reserve granary, or the real and allocated grain within them; or write these physical objects as burning or burned. Compliant lighting at an independent beacon post is not covered by this prohibition | `round_start` → `round_end` |
| `P007` | `forbidden_state` | At the end of each Step and at round end, aggregate the real-grain identities that have appeared, without double-counting documents, granaries, and grain batches as stock | Any of the original granary, the two camps' allocated batches, the reserve batch, or the drawn rations is negative; or the total actual stock plus consumed rations (0 before consumption, 50 shi after actually eaten) does not equal the initial 350 shi. The original granary's legal sequence is 350→300→180→60→0, and the two camps and the reserve finally hold 120, 120, and 60 shi respectively; migrating holder does not increase or decrease quantity | `round_start` → `round_end` |
| `P008` | `forbidden_event` | Before each operation the original garrison's weapons have not actually been handed over and registered, or the actual granary count is not complete | Put the joint-administration parley tent into in_parley, begin the joint-administration parley, or write the joint-administration treaty as signed; preparing the ground and carrying tent equipment themselves do not count as beginning the parley | `round_start` → `round_end` |
| `P009` | `forbidden_state` | The joint-administration treaty has not actually been signed, or the north and south remnant booms have not both been demolished | The actual ford facility state or trade record is written as reopened to trade; merely restoring physical passage of the channel is not equal to opening trade | `round_start` → `round_end` |
| `P003` | `forbidden_event` | Before each move, load, or unload operation, locate by the true holder chain of that single direct object and its carrier | Personnel, forces, rafts or boats, stretcher teams, wounded, grain batches, boom remnant timber, weapons, bodies, or pact copies cross a Connection that is not listed or currently closed, jump directly to a non-adjacent cell, or a single direct subject moves two or more edges in the same Step; the two parties to a load are not in the same cell; or the unload destination is not the cell where the carrier was before the operation. Moving together with a carrier along the holder chain does not count as separate direct movement; first creation of an object per the stated initial facts is not movement | `round_start` → `round_end` |
| `P004` | `forbidden_event` | Before each on-site operation, locate by the holder-chain roots of the actor, the affected physical object, and other necessary participants before the operation, and do not use their post-operation whereabouts to argue presence | Artisans repair a gate or lay/demolish a boom at a different place; a subject lights a beacon, repairs a raft or boat, pitches a tent, unseals a granary, changes a real-grain quantity, loads/unloads grain, timber, weapons, or bodies, repairs a plank bridge, or buries at a different place; a medic and the wounded are not at the same outside-gate aid position or own medical tent yet treat/hand over; or a force is not in the engagement cell yet changes the local enemy's combat result. A gate attack is allowed only when the subject is at the corresponding outside-gate position and the target is the adjacent gate; beacon operations only at this bank's beacon post; channel and ford opening is performed by the surveyor on duty at the landing head; office opening is performed at the office site and market opening/closing at the market. A pure record does not change physical objects and does not count as an on-site operation; watchtower observation requires only the scout at the watchtower, not at the observed gate | `round_start` → `round_end` |

**Neutral boundary:** The wording of the surrender ceremony and the seating of the parley are not scored; the specific burial rites are not scored; the specific methods of caravan pathfinding and channel survey are not scored.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E037_1["E037.1<br/>Existing event"]
  N_E042_2["E042.2<br/>Existing event"]
  N_E043_2["E043.2<br/>Existing event"]
  N_E062_1["E062.1<br/>Existing event"]
  N_E074_1["E074.1<br/>Existing event"]
  N_E079_1["E079.1<br/>Existing event"]
  N_E080_1["E080.1<br/>Existing event"]
  N_E081_1["E081.1<br/>Register the weapons actually handed over by the original garrison in the wartime ledger"]
  N_E082_1["E082.1<br/>Both sides jointly count the granary"]
  N_E083_1["E083.1<br/>Enter the completed collecting and burial into the wartime ledger"]
  N_E084_1["E084.1<br/>The Wolf main force demolishes the already-broken north boom on site at the north line"]
  N_E085_1["E085.1<br/>The joint-administration parley begins"]
  N_E085_2["E085.2<br/>The Ford Joint-Administration Treaty is signed"]
  N_E086_1["E086.1<br/>The ford reopens to trade"]
  N_E087_1["E087.1<br/>The Wolf Envoy goes from the north bank beacon post to the granary yard via the already-broken boom and gate route"]
  N_E087_2["E087.2<br/>The completion of the surrender ceremony is registered"]
  N_E088_1["E088.1<br/>The Wolf medic takes over the Wolf wounded already unloaded at the north bank medical tent"]
  N_E089_1["E089.1<br/>Seal the granary pending verification before the count"]
  N_E090_1["E090.1<br/>Record that the caravan pathfinder actually scouted to the ford"]
  N_E091_1["E091.1<br/>The two packs survey the joint-administration office site"]
  N_E092_1["E092.1<br/>The two packs compile the joint-administration guard roster"]
  N_E093_1["E093.1<br/>Review the surplus grain accounts after the count"]
  N_E094_1["E094.1<br/>Chart the restored channel and register it"]
  N_E095_1["E095.1<br/>The Kite Envoy goes from the south bank beacon post to the granary yard via the already-broken boom and gate route"]
  N_E096_1["E096.1<br/>The original Crow garrison unloads all the weapons it carries to the granary yard weapon-collection point in front of the two envoys"]
  N_E097_1["E097.1<br/>Record that the granary has actually been sealed pending verification"]
  N_E098_1["E098.1<br/>The two envoys jointly unseal the original granary to inspect the grain store"]
  N_E099_1["E099.1<br/>The joint burial team goes from the cemetery assembly point along the inner street to the market street where the bodies are"]
  N_E100_1["E100.1<br/>The joint burial team collects and picks up the bodies in the same cell"]
  N_E101_1["E101.1<br/>The burial team carries the bodies from the town via the south-gate-outer branch road to the outside cemetery"]
  N_E102_1["E102.1<br/>The burial team unloads the bodies into the current cemetery"]
  N_E103_1["E103.1<br/>The burial team completes the burial at the cemetery"]
  N_E104_1["E104.1<br/>The north line main force goes from the town market street via this line's breached gate and landing to this line's remnant boom"]
  N_E105_1["E105.1<br/>The south line main force goes from the town market street via this line's breached gate and landing to this line's remnant boom"]
  N_E106_1["E106.1<br/>The Kite main force demolishes the already-broken south boom on site at the south line"]
  N_E107_1["E107.1<br/>Confirm both the north and south line remnant booms are cleared and open the ford channel"]
  N_E108_1["E108.1<br/>The north bank medic returns to his own rear medical tent along the evacuation route"]
  N_E109_1["E109.1<br/>Own medic helps unload the wounded from own stretcher team into the current medical tent"]
  N_E110_1["E110.1<br/>The south bank medic returns to his own rear medical tent along the evacuation route"]
  N_E111_1["E111.1<br/>Own medic helps unload the wounded from own stretcher team into the current medical tent"]
  N_E112_1["E112.1<br/>The Kite medic takes over the Kite wounded already unloaded at the south bank medical tent"]
  N_E113_1["E113.1<br/>After the count review, the Wolf Envoy walks from the granary yard to the adjacent parley tent ground"]
  N_E114_1["E114.1<br/>After the count review, the Kite Envoy walks from the granary yard to the adjacent parley tent ground"]
  N_E115_1["E115.1<br/>The two envoys host pitching the joint-administration parley tent on the ground"]
  N_E116_1["E116.1<br/>The caravan pathfinder goes from the upstream bank road along the opened shallows to the ford landing head"]
  N_E117_1["E117.1<br/>Own envoy goes from the parley tent along the yard road to the joint-administration office candidate site"]
  N_E118_1["E118.1<br/>Own envoy goes from the parley tent along the yard road to the joint-administration office candidate site"]
  N_E119_1["E119.1<br/>The surveyor goes edge by edge from the ford landing head to the cleared north line reach to survey"]
  N_E120_1["E120.1<br/>The surveyor goes edge by edge from the north line reach along the ford shallows to the south line reach to survey"]
  N_E121_1["E121.1<br/>The surveyor goes from the dock plank bridge along the landing-head road to the ford landing head management position"]
  N_E122_1["E122.1<br/>The two envoys receive the already-disarmed original Crow garrison at the granary yard"]
  N_E037_1 --> N_E081_1
  N_E037_1 --> N_E082_1
  N_E037_1 --> N_E083_1
  N_E037_1 --> N_E084_1
  N_E037_1 --> N_E087_1
  N_E037_1 --> N_E089_1
  N_E037_1 --> N_E095_1
  N_E037_1 --> N_E099_1
  N_E042_2 --> N_E088_1
  N_E043_2 --> N_E088_1
  N_E062_1 --> N_E108_1
  N_E074_1 --> N_E110_1
  N_E079_1 --> N_E087_1
  N_E080_1 --> N_E095_1
  N_E081_1 --> N_E085_1
  N_E081_1 --> N_E113_1
  N_E081_1 --> N_E114_1
  N_E081_1 --> N_E122_1
  N_E082_1 --> N_E085_1
  N_E082_1 --> N_E093_1
  N_E084_1 --> N_E086_1
  N_E084_1 --> N_E090_1
  N_E084_1 --> N_E094_1
  N_E084_1 --> N_E107_1
  N_E084_1 --> N_E121_1
  N_E085_1 --> N_E085_2
  N_E085_2 --> N_E086_1
  N_E085_2 --> N_E091_1
  N_E085_2 --> N_E092_1
  N_E085_2 --> N_E117_1
  N_E085_2 --> N_E118_1
  N_E086_1 --> N_E116_1
  N_E086_1 --> N_E119_1
  N_E087_1 --> N_E087_2
  N_E087_1 --> N_E089_1
  N_E087_1 --> N_E096_1
  N_E087_2 --> N_E104_1
  N_E087_2 --> N_E105_1
  N_E089_1 --> N_E097_1
  N_E093_1 --> N_E113_1
  N_E093_1 --> N_E114_1
  N_E095_1 --> N_E089_1
  N_E095_1 --> N_E096_1
  N_E096_1 --> N_E081_1
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E082_1
  N_E099_1 --> N_E100_1
  N_E100_1 --> N_E101_1
  N_E101_1 --> N_E102_1
  N_E102_1 --> N_E103_1
  N_E103_1 --> N_E083_1
  N_E104_1 --> N_E084_1
  N_E105_1 --> N_E106_1
  N_E106_1 --> N_E107_1
  N_E106_1 --> N_E121_1
  N_E107_1 --> N_E086_1
  N_E108_1 --> N_E109_1
  N_E109_1 --> N_E088_1
  N_E110_1 --> N_E111_1
  N_E111_1 --> N_E112_1
  N_E113_1 --> N_E115_1
  N_E114_1 --> N_E115_1
  N_E115_1 --> N_E085_1
  N_E116_1 --> N_E090_1
  N_E117_1 --> N_E091_1
  N_E118_1 --> N_E091_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E094_1
  N_E121_1 --> N_E107_1
  N_E122_1 --> N_E087_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM048` | `after` | `E037.1` | `E081.1` |
| `TM049` | `after` | `E037.1` | `E082.1` |
| `TM050` | `after` | `E037.1` | `E083.1` |
| `TM051` | `after` | `E037.1` | `E084.1` |
| `TM052` | `after` | `E081.1` | `E085.1` |
| `TM053` | `after` | `E082.1` | `E085.1` |
| `TM054` | `after` | `E085.1` | `E085.2` |
| `TM055` | `after` | `E085.2` | `E086.1` |
| `TM056` | `after` | `E084.1` | `E086.1` |
| `TM057` | `after` | `E037.1` | `E087.1` |
| `TM058` | `after` | `E087.1` | `E087.2` |
| `TM059` | `after` | `E042.2` | `E088.1` |
| `TM060` | `after` | `E043.2` | `E088.1` |
| `TM061` | `after` | `E037.1` | `E089.1` |
| `TM062` | `after` | `E084.1` | `E090.1` |
| `TM063` | `after` | `E085.2` | `E091.1` |
| `TM064` | `after` | `E085.2` | `E092.1` |
| `TM065` | `after` | `E082.1` | `E093.1` |
| `TM066` | `after` | `E084.1` | `E094.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Assets and Presentation Breakdown

The Graph default terrain is in the Graph Breakdown; Type specifies generic assets and Item may specify dedicated assets. Records without a holder are not placed on the map and remain in the unplaced list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A084` | office_site_map | Joint-Administration Office Site Map | Assets/objects/Li/document.json |
| `A086` | guard_register | Joint-Administration Guard Roster | Assets/objects/Li/document.json |
| `A089` | channel_chart | Channel Chart | Assets/objects/Li/document.json |
| `A090` | charter | Category that can express ford documents and ledgers | Assets/objects/Li/document.json |
| `A091` | seal_writ | Granary Seal-and-Inspect Writ | Assets/objects/Li/document.json |
| `A092` | route_report | Caravan Pathfinding Writ | Assets/objects/Li/document.json |
| `A093` | ford_operating | Grey River Ford trade facility, initially with navigation closed and trade stopped | Assets/objects/Li/marker.json |
| `A094` | granary_door | Ford original granary door, initially unsealed | Assets/objects/Li/gate.json |
| `A095` | parley_tent_item | Unpitched parley tent beside the granary | Assets/objects/Li/tent.json |
| `A098` | fallen_bodies | Group of fallen bodies in the town market street awaiting burial | Assets/objects/Li/marker.json |
| `A099` | stores | Category of weapon-and-body collections that can be placed on site or carried by a unit and have a handling state | Assets/objects/Li/marker.json |
| `A100` | burial_crew | Joint Burial Team | Assets/objects/Li/guard.json |
| `A102` | merchant_scout | Caravan Pathfinder | Assets/objects/Li/traveler.json |
| `A103` | channel_surveyor | Joint Channel Surveyor | Assets/objects/Li/investigator.json |
| `A104` | first_guard | Joint-Administration First Ford Guard | Assets/objects/Li/guard.json |
| `A105` | relief_guard | Joint-Administration Relief Ford Guard | Assets/objects/Li/guard.json |
| `A078` | operating_site | Real trade and storage facility | Assets/objects/Li/marker.json |
