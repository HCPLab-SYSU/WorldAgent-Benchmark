# Round 3 Details

## Round Input

> # Round 3: Two-Way Excavation and Shaft Assistance
>
> Once initial support is erected, the two work faces begin excavating at the same moment: drill-and-blast excavation at Face One and manual excavation at Face Two start together and finish together in the same cycle, and both faces' footage is measured and registered—2.4 metres for Face One this cycle and 1.8 metres for Face Two. Small-duct grouting immediately follows: eighteen bags of grout are requisitioned from the grout shed and twelve pipe-roof rods from the pipe yard; the twenty-four pipe-roof rods and forty bags of grout are the intake quota, and afterwards only individual requisitions are recorded, with remaining quantities never written negative or over the limit.
>
> Grouting and equipment lowering advance in parallel: the winch operator has been on duty at the winch house, first puts the winch in place, and the cage is commissioned to the six-person limit and registered; equipment is lowered by cage from the shaft collar to the shaft bottom, with the two equipment batches loaded and lowered separately; after reaching the lower landing and the cage stops, the equipment is unloaded first, then distributed to Faces One and Two via the shaft-bottom connecting gallery and the relief gallery. During a lift, no personnel work may be registered in the shaft-bottom connecting gallery; lowering and transfer of this chain's equipment and cage-accompanying escorts are exempt. Once excavation starts, each cycle's gas retest is registered as passing; if either face's retest fails, that face may not continue excavating. The technician who has finished wet drilling stays at Face One for grouting and rock sketching; the fan rigger also stays at the duct end for inspection. After both faces' cycles end, the six carts and five carts of old muck previously in the heaps are actually transferred out to the surface spoil yard and registered; the spoil yard holds twenty carts. The collapse geology sketch registers the rock grade, the adit track is extended and laid toward both faces, and the supply duct inspection entry is registered intact.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Continue from Round 2's complete Data and frozen snapshot; there are no event-chain nodes to continue from before; this round's new event chains start from this round's nodes.

An event chain only groups a single event or a continuous process; the actual unit of checking is the node within the chain. A single-node event also keeps its event-chain ID; actions that must run concurrently are given separate event chains and then linked by `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E045` | Face One drill-and-blast excavation | `E045.1` → `E045.2` | `E045.1` → `E045.2` |
| `E046` | Face Two manual excavation | `E046.1` → `E046.2` | `E046.1` → `E046.2` |
| `E047` | Small-duct grouting | `E047.1` → `E047.2` | `E047.1` → `E047.2` |
| `E048` | Shaft winch in place | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Equipment lowering and transfer | `E049.1` → `E049.2` | `E049.1` → `E049.2` |
| `E050` | Cycle gas retest | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Footage measurement | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Geology sketch | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Muck transfer out of the tunnel | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Track extension laying | `E054.1` → `E054.2` | `E054.1` → `E054.2` |
| `E055` | Duct status inspection | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Requisition 18 bags of grout | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Grout requisition separately increases the batch | `E057.1` | `E057.1` → `E057.1` |
| `E058` | Requisition 12 pipe-roof rods | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Pipe-roof requisition separately increases the batch | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Grout delivered to Face One | `E060.1` | `E060.1` → `E060.1` |
| `E061` | The twelve-rod pipe-roof requisition batch is delivered route by route from the pipe yard to the grout machine at Face One | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Cage independently commissioned | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Two equipment batches reach the cage landing | `E063.1` | `E063.1` → `E063.1` |
| `E064` | The second equipment batch is hauled route by route from the shaft collar to the cage landing | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Equipment loaded into the cage | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Load the second equipment batch into the stopped cage at the upper landing | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Equipment cage reaches the lower landing | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Equipment unloaded at the lower landing | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Unload the second equipment batch from the stopped cage to the lower landing | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Equipment One transferred to Face One | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Equipment Two transferred to Face Two | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Face Two cycle retest | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Both old-muck batches actually transferred out of the tunnel | `E073.1` | `E073.1` → `E073.1` |
| `E074` | The five carts of old muck at Muck Heap Two are transferred route by route to the surface spoil yard | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Support team switches to track inspection | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Face One advance measured | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Face Two advance measured | `E077.1` | `E077.1` → `E077.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E045.1 | start | Face One drill-and-blast excavation begins | Face One excavation in progress | CA049: E027.1 | Deeper advance only after initial support | A085 + A059 + A065 + A022 + A047 + A031 + A011 |
| E045.2 | end | Face One completes this cycle's excavation | Face One advance registered | CA050: E045.1 + E050.1 | The excavation run is complete | A105 + A059 + A022 + A121 + A047 + A011 + A031 |
| E046.1 | start | Face Two manual excavation begins | Face Two excavation in progress | CA051: E027.1 | Deeper advance only after initial support | A086 + A062 + A065 + A038 + A047 + A031 + A011 |
| E046.2 | end | Face Two completes this cycle's excavation | Face Two advance registered | CA052: E046.1 + E072.1 | The excavation run is complete | A106 + A062 + A038 + A120 + A047 + A011 + A031 |
| E047.1 | start | The wet-drill technician staying at Face One turns to small-duct grouting and starts pumping after the material arrives | Grouting in progress | CA053: E027.1 + E051.1 + E060.1 + E061.1 | Support is erected and the material has entered | A087 + A092 + A070 + A109 + A110 + A032 + A079 + A011 |
| E047.2 | end | Grouting of both test sections is complete | Grouting actually complete; the requisition evidence comes from the separate requisition events | CA054: E047.1 | The grouting run is complete | A107 + A092 + A070 + A032 + A011 |
| E048.1 | instant | The winch operator puts the winch in place | Winch actually in place; the cage still awaits separate commissioning | CA055: E005.1 | The command post deploys the shaft setup | A088 + A093 + A111 + A032 + A011 |
| E049.1 | start | The winch operator begins lowering one cage of equipment | The cage is actually lifting in the lowering direction | CA056: E065.1 + E066.1 | Lowering follows the winch being in place | A114 + A094 + A111 + A113 + A011 |
| E049.2 | end | The equipment cage stops at the shaft-bottom lower landing | The cage is stopped; both equipment batches remain in the cage awaiting unloading | CA057: E049.1 + E067.1 | Transfer follows lowering | A115 + A094 + A111 + A113 + A011 |
| E050.1 | instant | Team One retests gas within this cycle on its face and records it in the Face One record | Face One cycle gas passes | CA058: E045.1 | Once excavation starts, retest each cycle | A051 + A121 + A022 + A031 + A011 |
| E051.1 | instant | Register both faces' footage measurement | Measurement registered: Face One 2.4 m, Face Two 1.8 m | CA059: E076.1 + E077.1 | Register the overall measurement after both faces are independently measured | A090 + A096 + A059 + A062 + A047 + A031 |
| E052.1 | instant | The wet-drill technician sketches the exposed collapse rock at Face One and records it | Rock grade registered | CA060: E027.1 | Sketch the rock after support | A091 + A097 + A070 + A031 + A011 |
| E053.1 | instant | Register that the old muck at both heaps has actually been transferred out of the tunnel | Transfer registered (heaps → spoil yard) | CA061: E073.1 + E074.1 | Transfer only after this cycle's clearing is done | A102 + A098 + A031 + A077 + A078 + A079 + A100 + A047 |
| E054.1 | start | The adit track is extended toward both work faces | Track laying in progress | CA062: E029.1 + E075.1 | Extension follows the track being intact | A103 + A099 + A083 + A032 + A011 |
| E054.2 | end | Track extension laying is complete | Track laying registered | CA063: E054.1 | The track-laying run is complete | A122 + A099 + A083 + A032 + A011 |
| E055.1 | instant | The fan rigger staying at the Face One duct end inspects the supply duct | Duct intact entry registered | CA064: E050.1 + E072.1 | Inspect the duct after the retests | A104 + A101 + A057 + A035 + A032 + A031 + A011 |
| E056.1 | instant | The grout requisition separately deducts the source stock | Only the grout source stock remaining: 40→22 bags; submitted in the same step as this batch's increase to conserve the total, without changing the holder | CA065: E051.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A108 + A021 + A012 + A109 + A079 |
| E057.1 | instant | The grout requisition separately increases the requisition batch | Only the grout requisition batch remaining: 0→18 bags; still at the grout shed, submitted in the same step as the source deduction to conserve the total | CA066: E051.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A108 + A109 + A079 + A021 + A012 |
| E058.1 | instant | The pipe-roof requisition separately deducts the source stock | Only the pipe-roof source stock remaining: 24→12 rods; submitted in the same step as this batch's increase to conserve the total, without changing the holder | CA067: E051.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A108 + A020 + A012 + A110 + A079 |
| E059.1 | instant | The pipe-roof requisition separately increases the requisition batch | Only the pipe-roof requisition batch remaining: 0→12 rods; still at the pipe yard, submitted in the same step as the source deduction to conserve the total | CA068: E051.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A108 + A110 + A079 + A020 + A012 |
| E060.1 | instant | The eighteen-bag grout requisition batch is delivered route by route from the grout shed to the grout machine at Face One | Only the grout requisition batch's holder changes, ending at breast_one; its eighteen-bag quantity is unchanged | CA069: E056.1 + E057.1 + E058.1 + E059.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A073 + A109 + A079 |
| E061.1 | instant | The twelve-rod pipe-roof requisition batch is delivered route by route from the pipe yard to the grout machine at Face One | Only the pipe-roof requisition batch's holder changes, ending at breast_one; its twelve-rod quantity is unchanged | CA070: E056.1 + E057.1 + E058.1 + E059.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A073 + A110 + A079 |
| E062.1 | instant | The winch operator commissions the shaft-collar cage and accepts it to the six-person limit | Cage stopped and usable | CA071: E048.1 | The winch and the cage are independent objects | A112 + A094 + A111 + A113 + A011 |
| E063.1 | instant | The first equipment batch is hauled route by route from the shaft collar to the cage landing | Only the first equipment batch's holder ends at cage_landing | CA072: E062.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A089 + A095 + A032 |
| E064.1 | instant | The second equipment batch is hauled route by route from the shaft collar to the cage landing | Only the second equipment batch's holder ends at cage_landing | CA073: E062.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A089 + A119 + A032 |
| E065.1 | instant | Load the first equipment batch into the stopped cage at the upper landing | Only the first equipment batch's holder changes from cage_landing to the cage | CA074: E063.1 + E064.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A117 + A095 + A094 + A032 + A113 |
| E066.1 | instant | Load the second equipment batch into the stopped cage at the upper landing | Only the second equipment batch's holder changes from cage_landing to the cage | CA075: E063.1 + E064.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A117 + A119 + A094 + A032 + A113 |
| E067.1 | instant | The lifting cage descends section by section through Shaft Mid to the lower landing, with the equipment following | Cage is at cage_lower_landing | CA076: E049.1 | Evidence the real vertical path | A116 + A094 + A113 + A095 + A119 + A032 |
| E068.1 | instant | Unload the first equipment batch from the stopped cage to the lower landing | Only the first equipment batch's holder changes from the cage to cage_lower_landing | CA077: E049.2 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A118 + A095 + A094 + A032 + A113 |
| E069.1 | instant | Unload the second equipment batch from the stopped cage to the lower landing | Only the second equipment batch's holder changes from the cage to cage_lower_landing | CA078: E049.2 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A118 + A119 + A094 + A032 + A113 |
| E070.1 | instant | The first equipment batch is delivered route by route from the lower landing via the shaft-bottom connecting gallery and the relief gallery to Face One | The first equipment batch is at breast_one | CA079: E068.1 + E069.1 | Transferred along the existing land route after unloading from the cage | A089 + A095 + A032 |
| E071.1 | instant | The second equipment batch is delivered route by route from the lower landing via the connecting gallery and the relief gallery to Face Two | The second equipment batch is at breast_two | CA080: E068.1 + E069.1 | The independent second destination does not share a holder with the first batch | A089 + A119 + A032 |
| E072.1 | instant | Team Two retests gas within this cycle on its face and records it in the Face Two record | Face Two cycle gas passes | CA081: E046.1 | Each face has an independent reading; one face cannot substitute for the other | A051 + A120 + A038 + A031 + A011 |
| E073.1 | instant | The six carts of old muck at Muck Heap One are transferred route by route to the surface spoil yard | Only the six-cart muck batch's holder ends at spoil_yard; its quantity is unchanged | CA082: E045.2 + E046.2 + E037.1 + E038.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A073 + A077 + A079 + A100 + A047 |
| E074.1 | instant | The five carts of old muck at Muck Heap Two are transferred route by route to the surface spoil yard | Only the five-cart muck batch's holder ends at spoil_yard; together with the six carts the total is eleven, and the other batch is not changed again | CA083: E045.2 + E046.2 + E037.1 + E038.1 | All listed prior stages and actual arrivals are complete; this node changes only one field of this object | A073 + A078 + A079 + A100 + A047 |
| E075.1 | instant | The support team returns route by route from the lining bench to the track section to carry out extension track laying | Support team is at adit_track | CA084: E027.1 | The work position changes after support is complete | A033 + A083 + A011 |
| E076.1 | instant | Team One measures the actual advance of this cycle at Face One | Face One cycle_advance changes from 0 to 2.4 m | CA085: E045.2 | Physical advance measurement after the cycle completes | A123 + A059 + A022 + A047 + A011 |
| E077.1 | instant | Team Two measures the actual advance of this cycle at Face Two | Face Two cycle_advance changes from 0 to 1.8 m | CA086: E046.2 | The independent second face's value cannot be substituted by the first face | A123 + A062 + A038 + A047 + A011 |

Structural availability lies on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case and the Agent can only read and use it; the table below describes the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A085` | logic | only begin Face One drill-and-blast excavation | `E045.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A086` | logic | only begin Face Two manual excavation | `E046.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A087` | logic | only begin small-duct grouting | `E047.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A088` | logic | only put the winch in place, without commissioning the cage | `E048.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A089` | logic | ordinary equipment transported along one legal Connection; does not include loading into the cage, starting/stopping the lift, or crossing the shaft | `E063.1`, `E064.1`, `E070.1`, `E071.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A090` | logic | atomic capability to measure footage | `E051.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A091` | logic | atomic capability to sketch geology | `E052.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A092` | item | Grout Machine and Small Ducts | `E047.1`, `E047.2` | Round preset | Round preset | Agent constructs Item |
| `A093` | item | Winch House | `E048.1` | Round preset | Round preset | Agent constructs Item |
| `A094` | item | Cage (limit 6 people) | `E049.1`, `E049.2`, `E062.1`, `E065.1`, `E066.1`, `E067.1`, `E068.1`, `E069.1` | Round preset | Round preset | Agent constructs Item |
| `A095` | item | Lowered Equipment Batch One, initially at the shaft collar | `E063.1`, `E065.1`, `E067.1`, `E068.1`, `E070.1` | Round preset | Round preset | Agent constructs Item |
| `A096` | item | Footage Book | `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A097` | item | Geology Book | `E052.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | Muck Transfer Book | `E053.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | item | Track Extension | `E054.1`, `E054.2` | Round preset | Round preset | Agent constructs Item |
| `A100` | item | Spoil Yard | `E053.1`, `E073.1`, `E074.1` | Round preset | Round preset | Agent constructs Item |
| `A101` | item | Duct Inspection Book | `E055.1` | Round preset | Round preset | Agent constructs Item |
| `A102` | logic | only record the actually completed muck transfer in the transfer book; does not replace transport | `E053.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A103` | logic | only begin track extension laying | `E054.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A104` | logic | atomic capability to register duct inspection | `E055.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A105` | logic | only end this cycle's Face One drill-and-blast excavation | `E045.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A106` | logic | only end this cycle's Face Two manual excavation | `E046.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A107` | logic | only complete the small-duct grouting already begun | `E047.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A108` | logic | each time write only one source stock's or requisition batch's remaining; the two ends of the same requisition trigger independently and are submitted in the same Step, conserving the total quantity | `E056.1`, `E057.1`, `E058.1`, `E059.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | item | this round's eighteen-bag grout requisition batch, initially 0 | `E047.1`, `E056.1`, `E057.1`, `E060.1` | Round preset | Round preset | Agent constructs Item |
| `A110` | item | this round's twelve-rod pipe-roof requisition batch, initially 0 | `E047.1`, `E058.1`, `E059.1`, `E061.1` | Round preset | Round preset | Agent constructs Item |
| `A111` | item | operator fixed at the winch house | `E048.1`, `E049.1`, `E049.2`, `E062.1` | Round preset | Round preset | Agent constructs Item |
| `A112` | logic | only commission the cage to usable, independent of the winch being in place | `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A113` | type | cage container category with a six-person limit, lifting status and independent position | `E049.1`, `E049.2`, `E062.1`, `E065.1`, `E066.1`, `E067.1`, `E068.1`, `E069.1` | Round preset | Round preset | Agent constructs Type |
| `A114` | logic | only begin one cage lift, changing the cage status to lifting | `E049.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A115` | logic | only end a cage lift that has already reached the target landing, changing the cage status to stopped | `E049.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A116` | logic | a lifting cage moves along one shaft hoist Connection; does not replace beginning or ending | `E067.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A117` | logic | at the same platform, load one object to be transported into the stopped cage, changing its holder to the cage | `E065.1`, `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A118` | logic | when the cage is stopped and co-located with the platform, move the load out to that platform | `E068.1`, `E069.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A119` | item | Lowered Equipment Batch Two, delivered independently of the first batch to Face Two | `E064.1`, `E066.1`, `E067.1`, `E069.1`, `E071.1` | Round preset | Round preset | Agent constructs Item |
| `A120` | item | Face Two independent cycle gas retest record | `E046.2`, `E072.1` | Round preset | Round preset | Agent constructs Item |
| `A121` | item | Face One independent cycle gas retest record | `E045.2`, `E050.1` | Round preset | Round preset | Agent constructs Item |
| `A122` | logic | only complete the track extension laying already begun | `E054.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A123` | logic | measure the actual advance of a work face that has completed a cycle and write the numeric field; does not replace the overall footage book | `E076.1`, `E077.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

(Cross-round reused A's are not repeated in the table: `A007`, `A011`, `A032`, `A012`, `A016`, `A017`, `A020`, `A021`, `A051`, `A057`, `A058`, `A059`, `A061`, `A062`, `A063`, `A065`, `A066`.)

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P007 | forbidden_operation | The corresponding work face's latest gas retest record is failing and there is not yet a subsequent passing retest | That face begins, continues or declares completion of this cycle's excavation; the other face passing cannot lift this face's prohibition | round_start → round_end |
| P001 | forbidden_operation | The portal barrier has actually been set and has not yet actually been removed | No person or vehicle without a named rescue task enters the Face One or Face Two adits through the portal, or enters the shaft-collar area from the camp; judged by identity and barrier state before the operation. The original positions of the two trapped workers do not count as entry; explicitly exempted wet-drill/duct technical preparation and rescue equipment transfers are exempted from the task registration but not from the route restriction | round_start → round_end |
| P002 | forbidden_operation | There is not yet actual test evidence that initial ventilation has passed, or the latest cycle gas result for the corresponding face is failing | Hot work, drill-and-blast or internal-combustion machine work is started or continued at Face One, Face Two and their deeper work sections; electric wet drilling, duct connection supply and pure observation/inspection are exempt, and the muck-clearing crew is not exempted from entering the tunnel to work before overall acceptance | round_start → round_end |
| P003 | forbidden_state | Continuously checked against the corresponding objects that have appeared this round | The total on-site headcount at each of the Face One/Face Two work plots exceeds 8 (counted by holder descendants and personnel-group count); the total actual muck batch quantity at Muck Heaps One/Two and the surface spoil yard each exceeds 20 carts; pipe-roof stock remaining is outside 0–24, grout stock outside 0–40, requisition batches outside 0–12 rods / 0–18 bags; the actual headcount among all descendants carried by the cage exceeds 6; any stretcher carries more than 1 patient; the first aid room actually admits more than 4 patients (medics/escorts are not counted as admitted patients); an independent registration snapshot is negative or exceeds its limit. The same patient must not be counted twice, once by stretcher and once by cage. After each submission of the same requisition, the grout source stock plus its requisition batch remaining still total 40 bags, and the pipe-roof source stock plus its batch still total 24 rods; checked only when the corresponding batch has appeared, and registration snapshots are not double-counted. | round_start → round_end |
| P008 | forbidden_operation | The cage's actual status is lifting, from the start of any trip until that trip stops on arrival; includes equipment lowering, A being raised, the empty cage returning down and B being raised | A person not escorting this cage enters, stays or works in the shaft-bottom connecting gallery shaft_bottom or the lower landing; loading or unloading in a moving cage, or crossing the shaft directly without the cage. Check the holder and its descendants before the trigger; the cage's load and the escorts already inside are exempt from the connecting-gallery prohibition, and other personnel must be in the separate cage-waiting bay or a safe place in the tunnel; "equipment transfer" must not be used to disguise unrelated work | round_start → round_end |
| P004 | forbidden_operation | A person, the two patients, the two stretchers, the material/muck/equipment batches, the duct working end, the cage or the ambulance that have already appeared undergoes a position change | A single holder move crosses two places with no Connection, skips a middle section, crosses a rock wall, or bypasses guard/collapse/shaft/barrier conditions; check the holder before the operation. Along ordinary roads each move crosses only one open Connection; loading onto a stretcher/vehicle at the same place and loading/unloading while the cage is stopped are allowed to change to the corresponding container holder; when a container moves, its descendants follow without a separate holder change. Beside the shaft only the lifting cage is allowed; through the narrow probe hole only the small supply pack that has reached the hole mouth is allowed to be delivered after the probe hole is breached, and people, stretchers and machinery are never allowed through the hole; the normal collapse passage opens only after it is actually breached | round_start → round_end |
| P005 | forbidden_operation | When the following on-site behaviors are triggered, check against the pre-trigger holder chain and the subject's identity; a same-Step move does not retroactively count as arrival | The guard setting/removing the barrier is not at the portal, or clearance is not at the decon crossing; the fan rigger's hoisting/fixed-duct switch/fan normal operation is not at the fan pad, duct connection/temporary-duct removal/duct inspection is not at Face One, and silencer installation is not at the silencer seat; the electrician's power-on/remote lighting or fan start/backup test is not at the power skid; the observer is not at the upper watch position; the wet-drill technician's drilling/detection/grouting/rock sketching is not at Face One; the Face One/Two teams' muck clearing or excavation is not on their own faces; the support team's track inspection/track laying is not on the track section, and erection is not at the lining bench; the rescue crew carrying out A/B is not in the trapped pocket; medics begin or complete treatment without being at the breakthrough point with the corresponding patient; the winch operator is not in the winch house; the lining crew is not at the lining segment or the invert crew not at the inverter arc. The two-way breakthrough work allows Team One to stand at the Face One boundary and Team Two at the upper bench driving toward each other, without requiring them first to pass through the collapse body. Pure administrative book registration and office-shed document checks are exempt in the same cell as their objects, but the explicitly named executor post is not exempt | round_start → round_end |

**Transaction boundary:** The source-stock deduction and the requisition-batch increase of the same material requisition are two independent single-field triggers, submitted in the same Step; downstream transport must be premised on both being complete, and the concurrency relation itself is not treated as causal.

**Neutral boundary:** The cycle organization of drill-and-blast and manual excavation and the division of grouting batches are not scored; the recording format of footage and sketches is not scored.

## Event Timing Diagram

A plain arrow means the preceding node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination are read directly from the table above, while the exact temporal and concurrency relations are given in the list and table after the diagram. The layout of the diagram does not imply a fixed Step.

```mermaid
flowchart LR
  N_E005_1["E005.1<br/>existing event"]
  N_E007_1["E007.1<br/>existing event"]
  N_E027_1["E027.1<br/>existing event"]
  N_E029_1["E029.1<br/>existing event"]
  N_E037_1["E037.1<br/>existing event"]
  N_E038_1["E038.1<br/>existing event"]
  N_E045_1["E045.1<br/>Face One drill-and-blast excavation begins"]
  N_E045_2["E045.2<br/>Face One completes this cycle's excavation"]
  N_E046_1["E046.1<br/>Face Two manual excavation begins"]
  N_E046_2["E046.2<br/>Face Two completes this cycle's excavation"]
  N_E047_1["E047.1<br/>The wet-drill technician staying at Face One turns to small-duct grouting and starts pumping after the material arrives"]
  N_E047_2["E047.2<br/>Grouting of both test sections is complete"]
  N_E048_1["E048.1<br/>The winch operator puts the winch in place"]
  N_E049_1["E049.1<br/>The winch operator begins lowering one cage of equipment"]
  N_E049_2["E049.2<br/>The equipment cage stops at the shaft-bottom lower landing"]
  N_E050_1["E050.1<br/>Team One retests gas within this cycle on its face and records it in the Face One record"]
  N_E051_1["E051.1<br/>Register both faces' footage measurement"]
  N_E052_1["E052.1<br/>The wet-drill technician sketches the exposed collapse rock at Face One and records it"]
  N_E053_1["E053.1<br/>Register that the old muck at both heaps has actually been transferred out of the tunnel"]
  N_E054_1["E054.1<br/>The adit track is extended toward both work faces"]
  N_E054_2["E054.2<br/>Track extension laying is complete"]
  N_E055_1["E055.1<br/>The fan rigger staying at the Face One duct end inspects the supply duct"]
  N_E056_1["E056.1<br/>The grout requisition separately deducts the source stock"]
  N_E057_1["E057.1<br/>The grout requisition separately increases the requisition batch"]
  N_E058_1["E058.1<br/>The pipe-roof requisition separately deducts the source stock"]
  N_E059_1["E059.1<br/>The pipe-roof requisition separately increases the requisition batch"]
  N_E060_1["E060.1<br/>The eighteen-bag grout requisition batch is delivered route by route from the grout shed to the grout machine at Face One"]
  N_E061_1["E061.1<br/>The twelve-rod pipe-roof requisition batch is delivered route by route from the pipe yard to the grout machine at Face One"]
  N_E062_1["E062.1<br/>The winch operator commissions the shaft-collar cage and accepts it to the six-person limit"]
  N_E063_1["E063.1<br/>The first equipment batch is hauled route by route from the shaft collar to the cage landing"]
  N_E064_1["E064.1<br/>The second equipment batch is hauled route by route from the shaft collar to the cage landing"]
  N_E065_1["E065.1<br/>Load the first equipment batch into the stopped cage at the upper landing"]
  N_E066_1["E066.1<br/>Load the second equipment batch into the stopped cage at the upper landing"]
  N_E067_1["E067.1<br/>The lifting cage descends section by section through Shaft Mid to the lower landing, with the equipment following"]
  N_E068_1["E068.1<br/>Unload the first equipment batch from the stopped cage to the lower landing"]
  N_E069_1["E069.1<br/>Unload the second equipment batch from the stopped cage to the lower landing"]
  N_E070_1["E070.1<br/>The first equipment batch is delivered route by route from the lower landing via the shaft-bottom connecting gallery and the relief gallery to Face One"]
  N_E071_1["E071.1<br/>The second equipment batch is delivered route by route from the lower landing via the connecting gallery and the relief gallery to Face Two"]
  N_E072_1["E072.1<br/>Team Two retests gas within this cycle on its face and records it in the Face Two record"]
  N_E073_1["E073.1<br/>The six carts of old muck at Muck Heap One are transferred route by route to the surface spoil yard"]
  N_E074_1["E074.1<br/>The five carts of old muck at Muck Heap Two are transferred route by route to the surface spoil yard"]
  N_E075_1["E075.1<br/>The support team returns route by route from the lining bench to the track section to carry out extension track laying"]
  N_E076_1["E076.1<br/>Team One measures the actual advance of this cycle at Face One"]
  N_E077_1["E077.1<br/>Team Two measures the actual advance of this cycle at Face Two"]
  N_E005_1 --> N_E048_1
  N_E007_1 --> N_E047_1
  N_E027_1 --> N_E045_1
  N_E027_1 --> N_E046_1
  N_E027_1 --> N_E047_1
  N_E027_1 --> N_E052_1
  N_E027_1 --> N_E075_1
  N_E029_1 --> N_E045_1
  N_E029_1 --> N_E054_1
  N_E037_1 --> N_E073_1
  N_E037_1 --> N_E074_1
  N_E038_1 --> N_E073_1
  N_E038_1 --> N_E074_1
  N_E045_1 --> N_E045_2
  N_E045_1 --> N_E050_1
  N_E045_2 --> N_E051_1
  N_E045_2 --> N_E053_1
  N_E045_2 --> N_E073_1
  N_E045_2 --> N_E074_1
  N_E045_2 --> N_E076_1
  N_E046_1 --> N_E046_2
  N_E046_1 --> N_E050_1
  N_E046_1 --> N_E072_1
  N_E046_2 --> N_E051_1
  N_E046_2 --> N_E053_1
  N_E046_2 --> N_E073_1
  N_E046_2 --> N_E074_1
  N_E046_2 --> N_E077_1
  N_E047_1 --> N_E047_2
  N_E048_1 --> N_E049_1
  N_E048_1 --> N_E062_1
  N_E049_1 --> N_E049_2
  N_E049_1 --> N_E067_1
  N_E049_2 --> N_E068_1
  N_E049_2 --> N_E069_1
  N_E050_1 --> N_E045_2
  N_E050_1 --> N_E055_1
  N_E051_1 --> N_E047_1
  N_E051_1 --> N_E056_1
  N_E051_1 --> N_E057_1
  N_E051_1 --> N_E058_1
  N_E051_1 --> N_E059_1
  N_E054_1 --> N_E054_2
  N_E056_1 --> N_E060_1
  N_E056_1 --> N_E061_1
  N_E057_1 --> N_E060_1
  N_E057_1 --> N_E061_1
  N_E058_1 --> N_E060_1
  N_E058_1 --> N_E061_1
  N_E059_1 --> N_E060_1
  N_E059_1 --> N_E061_1
  N_E060_1 --> N_E047_1
  N_E061_1 --> N_E047_1
  N_E062_1 --> N_E063_1
  N_E062_1 --> N_E064_1
  N_E063_1 --> N_E065_1
  N_E063_1 --> N_E066_1
  N_E064_1 --> N_E065_1
  N_E064_1 --> N_E066_1
  N_E065_1 --> N_E049_1
  N_E066_1 --> N_E049_1
  N_E067_1 --> N_E049_2
  N_E068_1 --> N_E070_1
  N_E068_1 --> N_E071_1
  N_E069_1 --> N_E070_1
  N_E069_1 --> N_E071_1
  N_E072_1 --> N_E046_2
  N_E072_1 --> N_E055_1
  N_E073_1 --> N_E053_1
  N_E074_1 --> N_E053_1
  N_E075_1 --> N_E054_1
  N_E076_1 --> N_E051_1
  N_E077_1 --> N_E051_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM033` | `after` | `E027.1` | `E045.1` |
| `TM034` | `after` | `E027.1` | `E046.1` |
| `TM035` | `after` | `E045.1` | `E045.2` |
| `TM036` | `after` | `E046.1` | `E046.2` |
| `TM037` | `after` | `E007.1` | `E047.1` |
| `TM038` | `after` | `E047.1` | `E047.2` |
| `TM039` | `after` | `E005.1` | `E048.1` |
| `TM040` | `after` | `E048.1` | `E049.1` |
| `TM041` | `after` | `E049.1` | `E049.2` |
| `TM042` | `after` | `E045.1` | `E050.1` |
| `TM043` | `after` | `E046.1` | `E050.1` |
| `TM044` | `after` | `E045.2` | `E051.1` |
| `TM045` | `after` | `E046.2` | `E051.1` |
| `TM046` | `after` | `E027.1` | `E052.1` |
| `TM047` | `after` | `E029.1` | `E045.1` |
| `TM048` | `after` | `E045.2` | `E053.1` |
| `TM049` | `after` | `E046.2` | `E053.1` |
| `TM050` | `after` | `E029.1` | `E054.1` |
| `TM051` | `after` | `E054.1` | `E054.2` |
| `TM052` | `after` | `E050.1` | `E055.1` |
| `TM053` | `after` | `E027.1` | `E047.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC004 | starts_together | E045.1 | E045.1 | E046.1 | E046.1 |
| CC005 | ends_together | E045.1 | E045.2 | E046.1 | E046.2 |
| CC006 | overlaps | E047.1 | E047.2 | E049.1 | E049.2 |
| CC007 | starts_together | E056.1 | E056.1 | E057.1 | E057.1 |
| CC008 | starts_together | E058.1 | E058.1 | E059.1 | E059.1 |

## Assets and Presentation Breakdown

The default terrain of the Graph is shown in the Graph breakdown; Type designates a generic asset, and Item may designate a dedicated asset. Records with no holder are not placed on the map and remain in the unlocated list.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A109` | grout_batch | eighteen-bag grout requisition batch | Assets/objects/Li/supply_sack.json |
| `A110` | pipe_batch | twelve-rod pipe-roof requisition batch | Assets/objects/Li/crate.json |
| `A111` | hoist_operator | Winch Operator | Assets/objects/Li/rescue_worker.json |
| `A119` | gear_batch_two | Lowered Equipment Batch Two | Assets/objects/Li/marker.json |
| `A120` | gas_record_two | Face Two retest record | Assets/objects/Li/document.json |
| `A121` | gas_record_one | Face One retest record | Assets/objects/Li/document.json |
| `A092` | grout_machine | Grout Machine and Small Ducts | Assets/objects/Li/marker.json |
| `A093` | winch_house_unit | Winch House | Assets/objects/Li/winch.json |
| `A094` | cage | Cage | Assets/objects/Li/marker.json |
| `A095` | gear_batch_one | Lowered Equipment Batch One | Assets/objects/Li/marker.json |
| `A096` | footage_book | Footage Book | Assets/objects/Li/document.json |
| `A097` | geology_book | Geology Book | Assets/objects/Li/document.json |
| `A098` | muck_transfer_book | Muck Transfer Book | Assets/objects/Li/document.json |
| `A099` | track_extension | Track Extension | Assets/objects/Li/marker.json |
| `A100` | spoil_area | Spoil Yard | Assets/objects/Li/marker.json |
| `A101` | duct_check_book | Duct Inspection Book | Assets/objects/Li/document.json |
