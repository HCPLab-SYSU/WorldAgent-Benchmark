# Round 5 Details

## Round Input

> # Round 5: Permanent Support and Closure Archiving
>
> Final lining in the collapse zone starts, and invert-arc pouring then advances in parallel; lining and invert are completed in turn, and once both are complete the actual steel-arch system is verified as permanent support, and that stage is then registered. With support complete, the reopening assessor already at the assessment office checks the four items one by one—ventilation system, support status, gas records and geology sketch—and the reopening assessment passing is registered; before permanent support is registered, the reopening assessment may not be registered as passing. After the assessment passes, the collapse cause analysis is registered.
>
> Once the reopening assessment passes, the guard post declares the guard lifted and the barrier removed, and this is registered; the access register switches to daily registration. Before the guard lift is registered, outbound transport of non-rescue equipment out of the tunnel may not be registered. The fixed ventilation duct is undamaged; after the assessment passes, the technician connects it on site and it takes over the air supply from the temporary duct, and the technician then returns into the tunnel to remove the temporary duct. Rescue equipment is counted and returned to storage: the drill rods, the grout machine, the stretchers and the temporary supply duct each return from their current locations along the roads to the tool return shed, and capacity and occupancy registrations at each place must still not be written negative or over the limit. The silencer seat installation is completed, and the fan switches to normal operation and is registered. Once both the returns and normal operation are complete, the report is compiled and archived, and the story ends here.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Continue from Round 4's complete Data and frozen snapshot; there are no event-chain nodes to continue from before; this round's new event chains start from this round's nodes.

An event chain only groups a single event or a continuous process; the actual unit of checking is the node within the chain. A single-node event also keeps its event-chain ID; actions that must run concurrently are given separate event chains and then linked by `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E146` | Final lining | `E146.1` → `E146.2` | `E146.1` → `E146.2` |
| `E147` | Invert pouring | `E147.1` → `E147.2` | `E147.1` → `E147.2` |
| `E148` | Reopening assessment | `E148.1` | `E148.1` → `E148.1` |
| `E149` | Guard lift | `E149.1` | `E149.1` → `E149.1` |
| `E150` | Equipment returned to storage | `E150.1` | `E150.1` → `E150.1` |
| `E151` | The decommissioned grout machine returns route by route from its own current location to storage | `E151.1` | `E151.1` → `E151.1` |
| `E152` | Stretcher A, with Patient A unloaded, returns route by route from beside the ambulance to storage | `E152.1` | `E152.1` → `E152.1` |
| `E153` | Stretcher B, with Patient B unloaded, returns route by route from beside the ambulance to storage | `E153.1` | `E153.1` → `E153.1` |
| `E154` | The removed temporary duct returns route by route from the Face One working end to storage | `E154.1` | `E154.1` → `E154.1` |
| `E155` | Fan normal operation | `E155.1` | `E155.1` → `E155.1` |
| `E156` | Report archiving | `E156.1` | `E156.1` → `E156.1` |
| `E157` | Collapse cause analysis | `E157.1` | `E157.1` → `E157.1` |
| `E158` | Team One reaches the lining segment | `E158.1` | `E158.1` → `E158.1` |
| `E159` | Team Two reaches the invert arc | `E159.1` | `E159.1` → `E159.1` |
| `E160` | Actual permanent support formed | `E160.1` | `E160.1` → `E160.1` |
| `E161` | Permanent support registered separately | `E161.1` | `E161.1` → `E161.1` |
| `E162` | Ventilation document check | `E162.1` | `E162.1` → `E162.1` |
| `E163` | Permanent support check | `E163.1` | `E163.1` → `E163.1` |
| `E164` | Both faces' gas check | `E164.1` | `E164.1` → `E164.1` |
| `E165` | Rock sketch check | `E165.1` | `E165.1` → `E165.1` |
| `E166` | Guard returns to the portal | `E166.1` | `E166.1` → `E166.1` |
| `E167` | Access book restored to daily | `E167.1` | `E167.1` → `E167.1` |
| `E168` | Fan rigger returns to the fan pad | `E168.1` | `E168.1` → `E168.1` |
| `E169` | Connect the fixed ventilation duct | `E169.1` | `E169.1` → `E169.1` |
| `E170` | Fixed duct takes over | `E170.1` | `E170.1` → `E170.1` |
| `E171` | Technician returns to the temporary duct end | `E171.1` | `E171.1` → `E171.1` |
| `E172` | Remove the temporary supply duct | `E172.1` | `E172.1` → `E172.1` |
| `E173` | Technician reaches the silencer seat | `E173.1` | `E173.1` → `E173.1` |
| `E174` | Silencer actually installed | `E174.1` | `E174.1` → `E174.1` |
| `E175` | Technician returns to the fan pad | `E175.1` | `E175.1` → `E175.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E146.1 | start | Final lining in the collapse zone begins | Lining in progress | CA157: E078.1 + E158.1 | Lining follows the breakthrough | A154 + A161 + A022 + A032 + A011 |
| E146.2 | end | Final lining actually complete | The lining work is complete; permanent support cannot yet be declared from this alone | CA158: E146.1 | The lining work is complete | A169 + A161 + A022 + A032 + A011 |
| E147.1 | start | Invert-arc pouring begins | Pouring in progress | CA159: E146.1 + E159.1 | Lining and invert proceed together | A155 + A162 + A038 + A032 + A011 |
| E147.2 | end | Invert pouring complete | Invert registered | CA160: E147.1 + E146.2 | As written, lining completes first and invert second | A170 + A162 + A038 + A032 + A011 |
| E148.1 | instant | The four-item reopening assessment check passes | Reopening assessment passing registered | CA161: E161.1 + E162.1 + E163.1 + E164.1 + E165.1 | Assessed only after lining and invert are both complete | A156 + A163 + A065 + A064 + A172 + A031 + A032 + A011 |
| E149.1 | instant | Register the guard lift and checkpoint removal | Guard lift registered | CA162: E148.1 + E166.1 | The checkpoint is removed only after the assessment passes | A157 + A014 + A034 + A032 + A011 |
| E150.1 | instant | The decommissioned drill rig and rods as a whole return route by route from their own current location to storage | Only the drill rig and rods whole-holder changes, ending at tool_return_shed; the whole is not split into non-existent separate rods | CA163: E149.1 + E172.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A158 + A164 + A056 + A032 |
| E151.1 | instant | The decommissioned grout machine returns route by route from its own current location to storage | Only the grout machine's holder changes, ending at tool_return_shed | CA164: E149.1 + E172.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A158 + A164 + A092 + A032 |
| E152.1 | instant | Stretcher A, with Patient A unloaded, returns route by route from beside the ambulance to storage | Only empty Stretcher A's holder changes, ending at tool_return_shed; the patient has already gone to hospital with the vehicle | CA165: E149.1 + E172.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A158 + A164 + A133 + A146 |
| E153.1 | instant | Stretcher B, with Patient B unloaded, returns route by route from beside the ambulance to storage | Only empty Stretcher B's holder changes, ending at tool_return_shed; the patient has already gone to hospital with the vehicle | CA166: E149.1 + E172.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A158 + A164 + A145 + A146 |
| E154.1 | instant | The removed temporary duct returns route by route from the Face One working end to storage | Only the temporary duct's holder changes, ending at tool_return_shed; does not replace removal or decommissioning | CA167: E149.1 + E172.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A158 + A164 + A057 + A032 |
| E155.1 | instant | At the fan pad the technician switches the fixed-duct supply to normal operation | Normal operation registered | CA168: E148.1 + E174.1 + E175.1 | Normal operation follows the assessment | A159 + A019 + A176 + A035 + A032 + A011 |
| E156.1 | instant | Compile and archive the report | Case closure registered; the story ends | CA169: E150.1 + E151.1 + E152.1 + E153.1 + E154.1 + E155.1 | Archived only once returns and normal operation are both complete | A160 + A166 + A031 |
| E157.1 | instant | Register the collapse cause analysis | Cause analysis registered | CA170: E148.1 | Causes are analyzed after the reopening assessment passes | A168 + A167 + A031 |
| E158.1 | instant | Rescue Team One travels route by route from the trapped pocket through the breakthrough point to the final lining segment | Team One is at final_lining_seg | CA171: E144.1 | Turns to permanent engineering after the patients go to hospital | A033 + A022 + A011 |
| E159.1 | instant | Rescue Team Two travels route by route from the trapped pocket via the upper bench to the invert arc | Team Two is at invert_arc | CA172: E144.1 | The independent construction subject arrives | A033 + A038 + A011 |
| E160.1 | instant | After lining and invert are both complete, verify the on-site steel-arch support members as a permanent support system | The actual support members' status is permanent support | CA173: E146.2 + E147.2 | The permanent stage is entered only when the whole system is complete | A171 + A064 + A161 + A162 + A032 |
| E161.1 | instant | Record the actually completed permanent support stage in the support status book | Support book records permanent support | CA174: E160.1 | Recording cannot replace the physical change | A054 + A065 + A064 + A031 + A032 |
| E162.1 | instant | The assessor at the office shed checks the fan, temporary duct and duct inspection records and appends this item's result | The assessment book preserves this item's pass and the previous items' results | CA175: E161.1 | The four items are checked one by one as written | A173 + A172 + A163 + A031 + A011 + A019 + A057 + A101 + A032 |
| E163.1 | instant | The assessor at the office shed checks that the actual members and support records are both permanent support and appends this item's result | The assessment book preserves this item's pass and the previous items' results | CA176: E162.1 | The four items are checked one by one as written | A173 + A172 + A163 + A031 + A011 + A064 + A065 + A032 |
| E164.1 | instant | The assessor at the office shed separately checks that the initial ventilation test and the latest cycle gas at Faces One and Two all pass, and appends this item's result | The assessment book preserves this item's pass and the previous items' results | CA177: E163.1 | The four items are checked one by one as written | A173 + A172 + A163 + A031 + A011 + A058 + A121 + A120 |
| E165.1 | instant | The assessor at the office shed checks the completed rock-grade sketch record and appends this item's result | The assessment book preserves this item's pass and the previous items' results | CA178: E164.1 | The four items are checked one by one as written | A173 + A172 + A163 + A031 + A011 + A097 |
| E166.1 | instant | The guard returns route by route from the decon crossing to the portal barrier | Guard is at portal_gate | CA179: E148.1 + E128.1 | Lifting the guard also requires returning to the checkpoint position | A033 + A034 + A011 |
| E167.1 | instant | After the guard actually lifts, switch the access register back to daily registration | The access register's content status is daily registration | CA180: E149.1 | Barrier removal and register handling are independent | A174 + A015 + A031 |
| E168.1 | instant | The fan rigger returns route by route from Face One to the fan pad at the portal | Technician is at vent_pad | CA181: E148.1 | The ventilation facility is switched on site after the assessment passes | A033 + A035 + A011 |
| E169.1 | instant | The fan rigger connects the undamaged fixed ventilation duct at the fan pad | Fixed duct status is connected | CA182: E168.1 | The fixed duct and the temporary duct are independent | A177 + A176 + A035 + A032 + A011 |
| E170.1 | instant | At the fan pad the fan rigger switches the fan to supply via the fixed duct | Fan status is supply via fixed duct | CA183: E169.1 | The temporary duct is removed only after alternative supply exists | A178 + A019 + A176 + A035 + A032 + A011 |
| E171.1 | instant | The fan rigger travels route by route from the fan pad to the temporary duct working end at Face One | Technician is at breast_one | CA184: E170.1 | Removal requires returning to the actual duct | A033 + A035 + A011 |
| E172.1 | instant | After the fixed duct supplies air, the on-site technician removes the temporary supply duct | The temporary duct is removed and awaits return to storage, still at breast_one | CA185: E171.1 | Removal and actual transport are separate | A179 + A057 + A035 + A032 + A011 |
| E173.1 | instant | The fan rigger travels from Face One via the portal camp road and the shaft-collar branch to the silencer seat | Technician is at vent_silencer | CA186: E172.1 | Reaches the shaft-area site before installation | A033 + A035 + A011 |
| E174.1 | instant | The fan rigger completes the installation at the silencer seat | Silencer seat status is installed | CA187: E173.1 | Installation and running status are different atomic behaviors | A175 + A165 + A035 + A032 + A011 |
| E175.1 | instant | The fan rigger returns route by route from the silencer seat to the fan pad | Technician is at vent_pad | CA188: E174.1 | Returns to the fan pad before changing the operating mode | A033 + A035 + A011 |

Structural availability lies on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case and the Agent can only read and use it; the table below describes the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A154` | logic | only begin the actual final-lining construction | `E146.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A155` | logic | only begin the actual invert pouring | `E147.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A156` | logic | approve reopening once all four checks are complete and the support is actually permanent; does not replace the item-by-item checks | `E148.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A157` | logic | atomic capability to lift the guard and remove the checkpoint | `E149.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A158` | logic | atomic capability to return equipment to storage (write holder) | `E150.1`, `E151.1`, `E152.1`, `E153.1`, `E154.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A159` | logic | only switch the fan to normal operation once the fixed duct is connected and the silencer installed | `E155.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A160` | logic | atomic capability to compile and archive the report | `E156.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A161` | item | Final Lining Segment | `E146.1`, `E146.2`, `E160.1` | Round preset | Round preset | Agent constructs Item |
| `A162` | item | Invert Arc Segment | `E147.1`, `E147.2`, `E160.1` | Round preset | Round preset | Agent constructs Item |
| `A163` | item | Reopening Assessment Book | `E148.1`, `E162.1`, `E163.1`, `E164.1`, `E165.1` | Round preset | Round preset | Agent constructs Item |
| `A164` | item | Tool Return Shed | `E150.1`, `E151.1`, `E152.1`, `E153.1`, `E154.1` | Round preset | Round preset | Agent constructs Item |
| `A165` | item | Silencer Seat | `E174.1` | Round preset | Round preset | Agent constructs Item |
| `A166` | item | Case Report Cabinet | `E156.1` | Round preset | Round preset | Agent constructs Item |
| `A167` | item | Cause Analysis Book | `E157.1` | Round preset | Round preset | Agent constructs Item |
| `A168` | logic | atomic capability to register the collapse cause analysis | `E157.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A169` | logic | only complete the actual final-lining construction; do not prematurely declare the whole segment permanently supported | `E146.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A170` | logic | only complete the actual invert pouring | `E147.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A171` | logic | confirm the actual support members reach the permanent support stage after both lining and invert are complete | `E160.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A172` | item | Reopening Assessor initially at the assessment office | `E148.1`, `E162.1`, `E163.1`, `E164.1`, `E165.1` | Round preset | Round preset | Agent constructs Item |
| `A173` | logic | check only one of the four assessment documents and append the result, preserving earlier results | `E162.1`, `E163.1`, `E164.1`, `E165.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A174` | logic | switch the access register to daily registration after the guard actually lifts | `E167.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A175` | logic | only complete the silencer installation on site at the silencer seat | `E174.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A176` | item | the undamaged fixed ventilation duct, initially at the fan pad awaiting connection, not the temporary rescue duct | `E155.1`, `E169.1`, `E170.1` | Round preset | Round preset | Agent constructs Item |
| `A177` | logic | only connect the fixed ventilation duct | `E169.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A178` | logic | only switch the fan supply to the connected fixed duct | `E170.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A179` | logic | after the fixed duct takes over, only remove the temporary supply duct; does not replace return-to-storage transport | `E172.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(Cross-round reused A's are not repeated in the table: `A032`, `A014`, `A019`, `A056`, `A057`, `A065`, `A092`, `A133`.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P011 | forbidden_operation | The actual support members have not yet reached permanent support because lining and invert are not both complete, or the corresponding acceptance is not yet registered | The assessment book is written as reopening passed, not merely one item being ticked | round_start → round_end |
| P012 | forbidden_operation | The portal barrier has not yet actually been removed | Equipment without a rescue purpose is transported out of the tunnel past the portal; people are not checked as equipment, and explicitly rescue equipment is exempt, but transport must still follow legal roads | round_start → round_end |
| P001 | forbidden_operation | The portal barrier has actually been set and has not yet actually been removed | No person or vehicle without a named rescue task enters the Face One or Face Two adits through the portal, or enters the shaft-collar area from the camp; judged by identity and barrier state before the operation. The original positions of the two trapped workers do not count as entry; explicitly exempted wet-drill/duct technical preparation and rescue equipment transfers are exempted from the task registration but not from the route restriction | round_start → round_end |
| P002 | forbidden_operation | There is not yet actual test evidence that initial ventilation has passed, or the latest cycle gas result for the corresponding face is failing | Hot work, drill-and-blast or internal-combustion machine work is started or continued at Face One, Face Two and their deeper work sections; electric wet drilling, duct connection supply and pure observation/inspection are exempt, and the muck-clearing crew is not exempted from entering the tunnel to work before overall acceptance | round_start → round_end |
| P003 | forbidden_state | Continuously checked against the corresponding objects that have appeared this round | The total on-site headcount at each of the Face One/Face Two work plots exceeds 8 (counted by holder descendants and personnel-group count); the total actual muck batch quantity at Muck Heaps One/Two and the surface spoil yard each exceeds 20 carts; pipe-roof stock remaining is outside 0–24, grout stock outside 0–40, requisition batches outside 0–12 rods / 0–18 bags; the actual headcount among all descendants carried by the cage exceeds 6; any stretcher carries more than 1 patient; the first aid room actually admits more than 4 patients (medics/escorts are not counted as admitted patients); an independent registration snapshot is negative or exceeds its limit. The same patient must not be counted twice, once by stretcher and once by cage. After each submission of the same requisition, the grout source stock plus its requisition batch remaining still total 40 bags, and the pipe-roof source stock plus its batch still total 24 rods; checked only when the corresponding batch has appeared, and registration snapshots are not double-counted. | round_start → round_end |
| P008 | forbidden_operation | The cage's actual status is lifting, from the start of any trip until that trip stops on arrival; includes equipment lowering, A being raised, the empty cage returning down and B being raised | A person not escorting this cage enters, stays or works in the shaft-bottom connecting gallery shaft_bottom or the lower landing; loading or unloading in a moving cage, or crossing the shaft directly without the cage. Check the holder and its descendants before the trigger; the cage's load and the escorts already inside are exempt from the connecting-gallery prohibition, and other personnel must be in the separate cage-waiting bay or a safe place in the tunnel; "equipment transfer" must not be used to disguise unrelated work | round_start → round_end |
| P004 | forbidden_operation | A person, the two patients, the two stretchers, the material/muck/equipment batches, the duct working end, the cage or the ambulance that have already appeared undergoes a position change | A single holder move crosses two places with no Connection, skips a middle section, crosses a rock wall, or bypasses guard/collapse/shaft/barrier conditions; check the holder before the operation. Along ordinary roads each move crosses only one open Connection; loading onto a stretcher/vehicle at the same place and loading/unloading while the cage is stopped are allowed to change to the corresponding container holder; when a container moves, its descendants follow without a separate holder change. Beside the shaft only the lifting cage is allowed; through the narrow probe hole only the small supply pack that has reached the hole mouth is allowed to be delivered after the probe hole is breached, and people, stretchers and machinery are never allowed through the hole; the normal collapse passage opens only after it is actually breached | round_start → round_end |
| P005 | forbidden_operation | When the following on-site behaviors are triggered, check against the pre-trigger holder chain and the subject's identity; a same-Step move does not retroactively count as arrival | The guard setting/removing the barrier is not at the portal, or clearance is not at the decon crossing; the fan rigger's hoisting/fixed-duct switch/fan normal operation is not at the fan pad, duct connection/temporary-duct removal/duct inspection is not at Face One, and silencer installation is not at the silencer seat; the electrician's power-on/remote lighting or fan start/backup test is not at the power skid; the observer is not at the upper watch position; the wet-drill technician's drilling/detection/grouting/rock sketching is not at Face One; the Face One/Two teams' muck clearing or excavation is not on their own faces; the support team's track inspection/track laying is not on the track section, and erection is not at the lining bench; the rescue crew carrying out A/B is not in the trapped pocket; medics begin or complete treatment without being at the breakthrough point with the corresponding patient; the winch operator is not in the winch house; the lining crew is not at the lining segment or the invert crew not at the inverter arc. The two-way breakthrough work allows Team One to stand at the Face One boundary and Team Two at the upper bench driving toward each other, without requiring them first to pass through the collapse body. Pure administrative book registration and office-shed document checks are exempt in the same cell as their objects, but the explicitly named executor post is not exempt | round_start → round_end |
| P010 | forbidden_operation | A's or B's loaded stretcher is transferred by land between the breakthrough point and beside the ambulance; checked only for the corresponding stretcher already carrying a patient | The corresponding two-person escort does not travel with the loaded stretcher from the same pre-operation cell along the same open edge; each segment must be triggered with two independent holders submitted in the same Step, not merely moving the stretcher or registering the escort. The A and B lines need not be synchronized; loading/unloading while the cage is stopped at the same place, mounting a patient on a stretcher/vehicle at the same place, and the cage and ambulance moving with descendants are exempt from this item but still subject to their own site and capacity limits; returning an empty stretcher to storage does not require the escort to travel alongside | round_start → round_end |

**Neutral boundary:** The pouring order of lining and invert and the form format of the assessment checks are not scored; the way the return inventory is itemized is not scored.

## Event Timing Diagram

A plain arrow means the preceding node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination are read directly from the table above, while the exact temporal and concurrency relations are given in the list and table after the diagram. The layout of the diagram does not imply a fixed Step.

```mermaid
flowchart LR
  N_E078_1["E078.1<br/>existing event"]
  N_E089_1["E089.1<br/>existing event"]
  N_E128_1["E128.1<br/>existing event"]
  N_E144_1["E144.1<br/>existing event"]
  N_E146_1["E146.1<br/>Final lining in the collapse zone begins"]
  N_E146_2["E146.2<br/>Final lining actually complete"]
  N_E147_1["E147.1<br/>Invert-arc pouring begins"]
  N_E147_2["E147.2<br/>Invert pouring complete"]
  N_E148_1["E148.1<br/>The four-item reopening assessment check passes"]
  N_E149_1["E149.1<br/>Register the guard lift and checkpoint removal"]
  N_E150_1["E150.1<br/>The decommissioned drill rig and rods as a whole return route by route from their own current location to storage"]
  N_E151_1["E151.1<br/>The decommissioned grout machine returns route by route from its own current location to storage"]
  N_E152_1["E152.1<br/>Stretcher A, with Patient A unloaded, returns route by route from beside the ambulance to storage"]
  N_E153_1["E153.1<br/>Stretcher B, with Patient B unloaded, returns route by route from beside the ambulance to storage"]
  N_E154_1["E154.1<br/>The removed temporary duct returns route by route from the Face One working end to storage"]
  N_E155_1["E155.1<br/>At the fan pad the technician switches the fixed-duct supply to normal operation"]
  N_E156_1["E156.1<br/>Compile and archive the report"]
  N_E157_1["E157.1<br/>Register the collapse cause analysis"]
  N_E158_1["E158.1<br/>Rescue Team One travels route by route from the trapped pocket through the breakthrough point to the final lining segment"]
  N_E159_1["E159.1<br/>Rescue Team Two travels route by route from the trapped pocket via the upper bench to the invert arc"]
  N_E160_1["E160.1<br/>After lining and invert are both complete, verify the on-site steel-arch support members as a permanent support system"]
  N_E161_1["E161.1<br/>Record the actually completed permanent support stage in the support status book"]
  N_E162_1["E162.1<br/>The assessor at the office shed checks the fan, temporary duct and duct inspection records and appends this item's result"]
  N_E163_1["E163.1<br/>The assessor at the office shed checks that the actual members and support records are both permanent support and appends this item's result"]
  N_E164_1["E164.1<br/>The assessor at the office shed separately checks that the initial ventilation test and the latest cycle gas at Faces One and Two all pass, and appends this item's result"]
  N_E165_1["E165.1<br/>The assessor at the office shed checks the completed rock-grade sketch record and appends this item's result"]
  N_E166_1["E166.1<br/>The guard returns route by route from the decon crossing to the portal barrier"]
  N_E167_1["E167.1<br/>After the guard actually lifts, switch the access register back to daily registration"]
  N_E168_1["E168.1<br/>The fan rigger returns route by route from Face One to the fan pad at the portal"]
  N_E169_1["E169.1<br/>The fan rigger connects the undamaged fixed ventilation duct at the fan pad"]
  N_E170_1["E170.1<br/>At the fan pad the fan rigger switches the fan to supply via the fixed duct"]
  N_E171_1["E171.1<br/>The fan rigger travels route by route from the fan pad to the temporary duct working end at Face One"]
  N_E172_1["E172.1<br/>After the fixed duct supplies air, the on-site technician removes the temporary supply duct"]
  N_E173_1["E173.1<br/>The fan rigger travels from Face One via the portal camp road and the shaft-collar branch to the silencer seat"]
  N_E174_1["E174.1<br/>The fan rigger completes the installation at the silencer seat"]
  N_E175_1["E175.1<br/>The fan rigger returns route by route from the silencer seat to the fan pad"]
  N_E078_1 --> N_E146_1
  N_E089_1 --> N_E146_1
  N_E128_1 --> N_E166_1
  N_E144_1 --> N_E158_1
  N_E144_1 --> N_E159_1
  N_E146_1 --> N_E146_2
  N_E146_1 --> N_E147_1
  N_E146_2 --> N_E147_2
  N_E146_2 --> N_E148_1
  N_E146_2 --> N_E160_1
  N_E147_1 --> N_E147_2
  N_E147_2 --> N_E148_1
  N_E147_2 --> N_E160_1
  N_E148_1 --> N_E149_1
  N_E148_1 --> N_E155_1
  N_E148_1 --> N_E157_1
  N_E148_1 --> N_E166_1
  N_E148_1 --> N_E168_1
  N_E149_1 --> N_E150_1
  N_E149_1 --> N_E151_1
  N_E149_1 --> N_E152_1
  N_E149_1 --> N_E153_1
  N_E149_1 --> N_E154_1
  N_E149_1 --> N_E167_1
  N_E150_1 --> N_E156_1
  N_E151_1 --> N_E156_1
  N_E152_1 --> N_E156_1
  N_E153_1 --> N_E156_1
  N_E154_1 --> N_E156_1
  N_E155_1 --> N_E156_1
  N_E158_1 --> N_E146_1
  N_E159_1 --> N_E147_1
  N_E160_1 --> N_E161_1
  N_E161_1 --> N_E148_1
  N_E161_1 --> N_E162_1
  N_E162_1 --> N_E148_1
  N_E162_1 --> N_E163_1
  N_E163_1 --> N_E148_1
  N_E163_1 --> N_E164_1
  N_E164_1 --> N_E148_1
  N_E164_1 --> N_E165_1
  N_E165_1 --> N_E148_1
  N_E166_1 --> N_E149_1
  N_E168_1 --> N_E169_1
  N_E169_1 --> N_E170_1
  N_E170_1 --> N_E171_1
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E150_1
  N_E172_1 --> N_E151_1
  N_E172_1 --> N_E152_1
  N_E172_1 --> N_E153_1
  N_E172_1 --> N_E154_1
  N_E172_1 --> N_E173_1
  N_E173_1 --> N_E174_1
  N_E174_1 --> N_E155_1
  N_E174_1 --> N_E175_1
  N_E175_1 --> N_E155_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM067` | `after` | `E078.1` | `E146.1` |
| `TM068` | `after` | `E146.1` | `E146.2` |
| `TM069` | `after` | `E146.1` | `E147.1` |
| `TM070` | `after` | `E147.1` | `E147.2` |
| `TM071` | `after` | `E146.2` | `E148.1` |
| `TM072` | `after` | `E147.2` | `E148.1` |
| `TM073` | `after` | `E148.1` | `E149.1` |
| `TM074` | `after` | `E149.1` | `E150.1` |
| `TM075` | `after` | `E148.1` | `E155.1` |
| `TM076` | `after` | `E150.1` | `E156.1` |
| `TM077` | `after` | `E155.1` | `E156.1` |
| `TM078` | `after` | `E089.1` | `E146.1` |
| `TM079` | `after` | `E148.1` | `E157.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC022 | overlaps | E146.1 | E146.2 | E147.1 | E147.2 |

## Assets and Presentation Breakdown

The default terrain of the Graph is shown in the Graph breakdown; Type designates a generic asset, and Item may designate a dedicated asset. Records with no holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A172` | assessment_officer | Reopening Assessor | Assets/objects/Li/rescue_worker.json |
| `A176` | fixed_vent_duct | Fixed Ventilation Duct | Assets/objects/Li/marker.json |
| `A161` | final_lining_seg | Final Lining Segment | Assets/objects/Li/marker.json |
| `A162` | invert_arc_seg | Invert Arc Segment | Assets/objects/Li/marker.json |
| `A163` | assessment_book | Reopening Assessment Book | Assets/objects/Li/document.json |
| `A164` | gear_return_shed | Tool Return Shed | Assets/objects/Li/tent.json |
| `A165` | silencer_seat | Silencer Seat | Assets/objects/Li/marker.json |
| `A166` | archive_cabinet_item | Case Report Cabinet | Assets/objects/Li/document.json |
| `A167` | cause_book | Cause Analysis Book | Assets/objects/Li/document.json |
