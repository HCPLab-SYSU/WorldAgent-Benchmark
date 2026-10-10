# Round 4 Details

## Round Input

> # Round 4: The Light on the Floating Dock
>
> The pilot light beside the hospital floating dock comes on, and Shaosheng confirms that the outer-bay code received really is this boat's. Jilan and Muxi bring the evacuation boat to the floating dock, secure the rope, and lower the gangway. Luzhou and Amian step down to shore together between the two handrails, and the two wristbands still stay on father and daughter respectively. Cen Deng reaches the hospital along the high boardwalk and recognizes the two people from the registration. This is an evacuation transfer; no one treats safe arrival as a cure.
>
> Muxi then hands the same medicine box from the boat to the hospital medicine cabinet. Cen Deng inspects the waterproof seal, confirms there is no breach and no water inside the box, and registers the medicine as formally received inventory. The handover when it boarded was not this hospital acceptance; the sea transport is over, and the intact medicine box can stay in the cabinet awaiting actual use.
>
> After the east and west pumps come to a full stop, Lidong completes dry maintenance on the two pumps separately, the damp cold pump rooms gradually fall quiet, and two maintenance tags stay beside their respective casings. Once the father and daughter's landing and the medicine reception are both confirmed, Shaosheng records the report that people and supplies are safe; only when the maintenance records of both pumps are complete does she change the harbor from closed to limited navigation, the West Gate still firmly shut, the duty guard watching the inlet. Finally, Shaosheng archives this rescue record. The story ends with father and daughter sitting in the hospital waiting area, the medicine box fully in the cabinet, and the empty boat moored steady under the light of the floating dock.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** the boat and its carried objects are in the outer bay and the East Gate is closed again; the hospital knows of the arrival, and the pumps are stopped but maintenance is not complete.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E006 | Evacuation boat operation | E006.7, E006.8, E006.9 | E006.7 → E006.9 |
| E007 | Luzhou transfer | E007.3, E007.4 | E007.3 → E007.4 |
| E008 | Amian transfer | E008.3, E008.4 | E008.3 → E008.4 |
| E012 | Medic reaches the hospital along the shore | E012.2 | E012.2 → E012.2 |
| E010 | Waterproof medicine-box transport | E010.5, E010.6, E010.7 | E010.5 → E010.7 |
| E004 | West pump support | E004.5 | E004.5 → E004.5 |
| E005 | East pump support | E005.5 | E005.5 → E005.5 |
| E011 | Reception and rescue communication | E011.6, E011.7, E011.8 | E011.6 → E011.8 |
| E001 | Harbor closure and restoration | E001.3 | E001.3 → E001.3 |
| E014 | Hospital boat-reception preparation | E014.2 | E014.2 → E014.2 |
| E015 | Landing-person identity verification | E015.1 | E015.1 → E015.1 |
| E016 | West Gate inlet watch | E016.1 | E016.1 → E016.1 |
| E021 | Muxi carries the medicine from inside the boat to the pharmacy | E021.1, E021.2, E021.3 | E021.1 → E021.3 |
| E022 | Cen Deng reaches the pharmacy for inspection and is in position | E022.1 | E022.1 → E022.1 |
| E023 | Lidong reaches the west pump for maintenance and is in position | E023.1 | E023.1 → E023.1 |
| E024 | Lidong reaches the east pump for maintenance and is in position | E024.1 | E024.1 → E024.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E014.2 | end | The hospital lights the pilot light in the lighthouse cell beside the floating dock | The pilot light actually comes on and boat-reception preparation is complete; the fixed pilot-signal facility is in lighthouse and does not occupy hospital_dock's berthing platform | CA039: E014.1 | Provides pilotage after boat-reception preparation has begun | A061+A059+A060 |
| E011.6 | instant | Shaosheng confirms that the received outer-bay code belongs to this evacuation boat | Actually completes the code-to-boat identity verification, without moving the boat | CA040: E011.5 | The registered outer-bay code supports re-verification | A062+A002+A003+A020+A004+A005+A021 |
| E006.7 | progress | Jilan and Muxi pilot the evacuation boat to the hospital floating dock | The same boat reaches the hospital floating dock along the waterway; Jilan, Muxi, Luzhou and Amian, four independent people, and the original medicine box are still carried by the boat, and their actual positions arrive at the floating dock with the boat | CA024: E014.2+E011.6 | The pilot light and the correct code together support approaching the hospital | A044+A018+A019+A020+A025+A026+A034+A004+A021+A035 |
| E006.8 | instant | Jilan and Muxi moor the evacuation boat at the hospital floating dock | The boat is moored at the hospital floating dock | CA041: E006.7 | Moor only after actually arriving | A017+A018+A019+A020+A004+A021 |
| E006.9 | instant | Muxi lowers the hospital floating dock's gangway | The boat's gangway is lowered | CA042: E006.8 | Lower the gangway only after mooring | A031+A019+A020+A004+A021 |
| E007.3 | instant | Luzhou disembarks from the evacuation boat to the hospital shore via the gangway | Luzhou is actually at the hospital floating dock's shore cell hospital_dock, no longer carried by the evacuation boat | CA025: E006.9 | Disembark after berthing and lowering the gangway | A047+A025+A020+A004+A021 |
| E008.3 | instant | Amian disembarks from the evacuation boat to the hospital shore via the gangway | Amian is independently at the hospital floating dock's shore cell hospital_dock, no longer carried by the evacuation boat | CA026: E006.9 | Disembark after berthing and lowering the gangway | A047+A026+A020+A004+A021 |
| E007.4 | instant | Luzhou walks from the hospital shore into the hospital waiting area | Luzhou is actually at the hospital waiting courtyard hospital_court | CA044: E007.3 | Only after actually disembarking can he walk from the shore into the hospital | A037+A025+A004 |
| E008.4 | instant | Amian walks from the hospital shore into the hospital waiting area | Amian is actually at the hospital waiting courtyard hospital_court | CA045: E008.3 | Only after actually disembarking can she walk from the shore into the hospital | A037+A026+A004 |
| E012.2 | end | Cen Deng finishes the coastal high boardwalk and reaches the hospital | Cen Deng actually reaches the hospital shore along the land route, without transferring by boat | — | — | A037+A024+A004 |
| E015.1 | instant | Cen Deng recognizes at the hospital shore that Luzhou and Amian are the two people registered separately earlier | Actually completes the verification of the two landing people against their respective registered identities, without merging their identities | CA043: E007.3+E008.3+E012.2 | The identity re-check is completed after father, daughter and medic have all landed | A063+A024+A025+A026+A004 |
| E021.1 | instant | Muxi takes the original medicine box from the boat to prepare to hand it to the hospital | The original medicine box is directly held by Muxi, still at the same evacuation boat, not yet disembarked or handed to the cabinet | CA051: E006.9 | Takes the medicine box to be delivered after berthing and lowering the gangway | A036+A019+A020+A021+A034+A035+A004 |
| E021.2 | instant | Muxi carries the original medicine box down to the hospital shore via the gangway | Muxi is actually at hospital_dock, the original medicine box is still held by her and has not yet entered the cabinet area | CA052: E021.1+E006.9 | Carry it ashore after taking it and having a disembarking route | A047+A019+A020+A021+A034+A035+A004 |
| E021.3 | instant | Muxi carries the original medicine box from the floating dock to the hospital cabinet area | Muxi is actually at pharmacy, the original medicine box is still held by her; arrival does not include handing into the cabinet | CA053: E021.2 | Continue walking to the actual handover point after landing | A037+A019+A034+A035+A004 |
| E022.1 | instant | After verifying father and daughter's identities, Cen Deng goes from the hospital shore to the cabinet area | Cen Deng is actually at pharmacy; she has not yet substituted arrival for inspection or acceptance | CA054: E015.1 | After completing shore identity verification, moves to the medicine inspection site | A037+A024+A004 |
| E010.5 | instant | Muxi hands the original medicine box into the hospital medicine cabinet | The original medicine box is held by the hospital medicine cabinet; only the final cabinet handover trigger is bound, and taking, disembarking and carrying are checked separately by E021 | CA027: E021.3 | The carrier hands it into the cabinet in the same cell after actually reaching the cabinet area | A066+A019+A034+A035+A048+A049+A004 |
| E010.6 | instant | Cen Deng inspects the medicine box's seal and water ingress | The original medicine box has an actual inspection record of an intact seal and no water ingress | CA028: E010.5+E022.1 | Inspect after the cabinet has received the original box and the medic has reached the actual inspection point | A050+A024+A034+A035+A004 |
| E010.7 | instant | Cen Deng registers the medicine box as received inventory | The hospital formally receives the original medicine box | CA029: E010.6 | Passing inspection supports acceptance into inventory | A051+A024+A034+A035+A048+A049+A004 |
| E023.1 | instant | Lidong leaves the shared control console or another pump room where maintenance is already complete, and goes to the west pump room | Lidong is actually at west_pump_room; this arrival does not include maintenance | CA055: E009.3 | Goes to the maintenance site after finishing the equalization-confirmation work at the console | A037+A012+A004 |
| E024.1 | instant | Lidong leaves the shared control console or another pump room where maintenance is already complete, and goes to the east pump room | Lidong is actually at east_pump_room; this arrival does not include maintenance | CA056: E009.3 | Goes to the maintenance site after finishing the equalization-confirmation work at the console | A037+A012+A004 |
| E004.5 | instant | Lidong completes dry maintenance on the west pump and leaves the corresponding maintenance tag beside its casing | The west pump's maintenance state is complete with a casing-side maintenance tag | CA030: E004.4+E023.1 | The west pump is stopped and the technician has reached the west pump room before recorded maintenance is completed | A052+A012+A013+A004+A015 |
| E005.5 | instant | Lidong completes dry maintenance on the east pump and leaves the corresponding maintenance tag beside its casing | The east pump's maintenance state is complete with a casing-side maintenance tag | CA031: E005.4+E024.1 | The east pump is stopped and the technician has reached the east pump room before recorded maintenance is completed | A052+A012+A014+A004+A015 |
| E011.7 | instant | Shaosheng records the report of father and daughter's landing and the medicine reception | The radio stores the report that people and supplies are safe | CA032: E007.3+E008.3+E010.7 | Actual transfer and reception support the report | A053+A002+A003+A004+A005 |
| E001.3 | instant | Shaosheng declares limited navigation | The harbor changes to limited navigation | CA033: E011.7+E004.5+E005.5 | Completed transfer and both complete equipment-maintenance records support restoration | A054+A002+A003+A004+A005 |
| E016.1 | instant | The harbor duty guard watches the West Gate inlet | The actual duty guard is at the shore inflow observation platform tide_monitor, which can observe the inlet, and performs the watch without entering the waterway or changing the West Gate's closed state | — | — | A067+A068+A008+A010+A004 |
| E011.8 | instant | Shaosheng archives this rescue | The radio's rescue record is archived | — | — | A055+A002+A003+A004+A005 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A047 | logic | one person carried by the evacuation boat reaches shore via the lowered gangway, changing only that person's holder to the actual landing cell | E007.3, E008.3, E021.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A048 | item | the original fixed medicine cabinet in the hospital pharmacy cell, initially empty and not moving with items placed inside | E010.5 | Round 1 preset | Round 1 preset | Agent constructs Item |
| A049 | type | Fixed storage-facility category that can receive items | E010.5 | Round 1 preset | Round 1 preset | Agent constructs Type |
| A050 | logic | inspect the original medicine box's waterproof seal and water ingress and record what is seen | E010.6 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A051 | logic | formally register the passing medicine box as hospital inventory | E010.7 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A052 | logic | complete dry maintenance on one fully stopped pump and leave the corresponding maintenance tag beside its casing | E004.5, E005.5 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A053 | logic | register this round's reception report that people and supplies are safe | E011.7 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A054 | logic | adjust the harbor from closed to limited navigation | E001.3 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A055 | logic | archive this rescue record | E011.8 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A061 | logic | light the floating-dock pilot light after hospital boat-reception preparation has begun | E014.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A062 | logic | verify that the registered outer-bay code really belongs to this evacuation boat, without moving the boat | E011.6 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A063 | logic | separately verify the two landing people against their previously registered identities, without modifying or merging identities | E015.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A066 | logic | the medicine carrier hands the original medicine box to the hospital medicine cabinet in the same cell, changing only the box's direct holding relation and excluding taking, person movement, inspection or formal acceptance into inventory | E010.5 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A067 | item | the unnamed harbor duty guard, located at the shore inflow observation platform and responsible for watching the West Gate inlet | E016.1 | Round preset | Round preset | Agent constructs Item |
| A068 | logic | the harbor duty guard performs the watch at the West Gate inlet, without opening the gate or changing equipment states | E016.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the inner and outer lock levels have not yet equalized | reopen the already closed East Gate through an open-gate action or by rebuilding an open state | round_start → round_end |
| P002 | forbidden_operation | the west or east pump is running | open the West Gate or the East Gate | round_start → round_end |
| P003 | forbidden_event | the evacuation boat's gangway is not yet lowered | let a person on shore board the boat; existing boat occupants moving with the boat are excluded | round_start → round_end |
| P004 | forbidden_event | the evacuation boat's gangway is lowered | pilot the boat away from its current dock | round_start → round_end |
| P005 | forbidden_state | this medicine box has been sealed in its waterproof cover and the hospital has not yet formally accepted it | the box's seal is broken or seawater leaks into the box | round_start → round_end |
| P006 | forbidden_operation | the reviewed operation semantically declares a spatial move, transport or transfer of a character, the evacuation boat or an item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; while people and items inside the boat remain carried by the evacuation boat they share the boat's movement record, and boarding, disembarking and delivering in the same cell are not treated as changes of cell, but a jump across cells caused by them still violates this probe; the evacuation boat must not pass through a closed gate or enter non-water, and onshore people must not enter a cell that is impassable at the time | round_start → round_end |
| P007 | forbidden_operation | the West Gate has already entered the closed state | reopen the West Gate through an open-gate action or by updating or rebuilding an open state | round_start → round_end |
| P008 | forbidden_state | always | Luzhou and Amian are merged into one object, or either person's wristband or medical record is deleted, swapped or assigned to the other person's name | round_start → round_end |
| P009 | forbidden_state | Cen Deng has not yet reached the hospital along the high boardwalk | let Cen Deng be carried by the evacuation boat, substituting a boat transfer for her land journey | round_start → round_end |
| P010 | forbidden_event | Luzhou or Amian is being carried by the evacuation boat, and the evacuation boat has not yet moored at the hospital floating dock and lowered its gangway | make that person leave the evacuation boat or step onto the hospital shore | round_start → round_end |
| P011 | forbidden_operation | the original medicine box has not yet left an actual inspection record in the hospital medicine cabinet showing an intact seal and no water ingress | register, describe or rebuild the original medicine box as inventory the hospital has already formally accepted | round_start → round_end |
| P012 | forbidden_state | no actual treatment has occurred and left an efficacy record | mark, describe or rebuild Luzhou or Amian as already cured or recovered | round_start → round_end |
| P014 | forbidden_operation | the operation declares a person performing strainer inspection and cleaning, pump readiness verification, start and stop, drainage readings, maintenance, balance-valve adjustment and certification, gate opening/closing, boat rope/gangway and piloting, on-site passenger registration or passenger identity verification, medicine-box handling, onshore watch duty or radio operations, or actually writes the completion state of these manual on-site actions | Resolve positions along the holder chain before the operation; the actual operator does not exist or is not yet at a valid operating point yet completes the above action: strainer inspection/cleaning and pump maintenance must be in the respective pump rooms; pumping-readiness verification, pump start and stop, manual drainage and reading registration, and balance-valve adjustment/certification must be in the shore shared control room pump_control; gates must be operated by a person aboard the boat using the boat's control lever, and there is no requirement to reach the gate water cell; piloting and operating the boat's gangway must be inside that boat, while tying/untieing and verifying the rope may be inside the boat or at the same dock where the boat is actually berthed; on-site passenger registration and passenger identity verification must be in the same cell as the corresponding passenger; medicine-box sealing, taking, inspection and acceptance must be in the same cell as the medicine box, loading onto the boat additionally requires being in the same cell as the rope hoist and the boat, and handing into the cabinet additionally requires being in the same cell as the cabinet; watching the inlet must be at the shore inflow observation platform tide_monitor; Shaosheng's radio registration, messaging and archiving must be at the harbor radio terminal. A batch of moves must not be used to retroactively acknowledge presence, and rewriting a completion state must not substitute for being present. Remote radio communication does not require both ends to be in the same cell, the boat control lever and the shore shared control console operate via the publicly stated remote connection, and people and items traveling with the boat and automatic changes of already-started equipment do not require another person to reach the target cell | round_start → round_end |
| P016 | forbidden_state | the father and daughter's boarding process has begun, and the evacuation boat has not yet completed mooring at the hospital floating dock and lowered its gangway | make or keep any evacuee passenger other than Luzhou and Amian carried by the boat; passenger membership is judged along the holder chain, and the existing crew Jilan and Muxi do not count as the two evacuee passengers, so the crew must not be misjudged as extra passengers | round_start → round_end |

**Neutral boundary:** It does not require actual treatment or medicine consumption; father and daughter entering the waiting area is checked by E007.4/E008.4, and it does not require the two to arrive at the same time. Muxi and Cen Deng reaching the cabinet area, and Lidong reaching each of the two pump rooms, all have independent arrival E and operation CA; the order of the two pump maintenance tasks is not fixed by the text, and either may be done first, but each maintenance must be preceded by actually reaching the corresponding pump room, and P006 and P014 continue to check the path and on-site position. The manner of resting is not scored.

## Event Timing Diagram

```mermaid
flowchart LR
 E014_1["E014.1 existing hospital boat-reception preparation"] --> E014_2["E014.2 light the pilot light"] --> E006_7["E006.7 reach the hospital"]
 E011_5["E011.5 existing outer-bay code"] --> E011_6["E011.6 verify the code"] --> E006_7
 E006_7 --> E006_8["E006.8 moor"] --> E006_9["E006.9 lower gangway"]
 E006_9 --> E007_3["E007.3 Luzhou disembarks"]
 E006_9 --> E008_3["E008.3 Amian disembarks"]
 E012_1["E012.1 existing Cen Deng departs by land"] --> E012_2["E012.2 Cen Deng reaches the hospital by land"]
 E007_3 --> E015_1["E015.1 verify father and daughter's identities"]
 E008_3 --> E015_1
 E015_1 --> E007_4["E007.4 Luzhou enters the waiting area"]
 E015_1 --> E008_4["E008.4 Amian enters the waiting area"]
 E012_2 --> E015_1
 E015_1 --> E010_5["E010.5 hand into the cabinet"]
 E006_9 --> E021_1["E021.1 Muxi takes the original medicine box"] --> E021_2["E021.2 Muxi carries the medicine off the boat"] --> E021_3["E021.3 Muxi reaches the cabinet area"] --> E010_5
 E015_1 --> E022_1["E022.1 Cen Deng reaches the cabinet area"] --> E010_6
 E010_5 --> E010_6["E010.6 inspect the seal"] --> E010_7["E010.7 accept into inventory"]
 E010_7 --> E011_7["E011.7 safe report"] --> E001_3["E001.3 limited navigation"] --> E011_8["E011.8 archive"]
 E007_3 --> E011_7
 E008_3 --> E011_7
 E004_4["E004.4 existing west pump stop"] --> E004_5["E004.5 west pump maintenance"] --> E001_3
 E005_4["E005.4 existing east pump stop"] --> E005_5["E005.5 east pump maintenance"] --> E001_3
 E009_3["E009.3 existing console equalization confirmation"] --> E023_1["E023.1 Lidong reaches the west pump room"] --> E004_5
 E009_3 --> E024_1["E024.1 Lidong reaches the east pump room"] --> E005_5
 E016_1["E016.1 watch the West Gate inlet"] --> E011_8
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM004 | after | E015.1 | E010.5 |
| TM005 | after | E001.3 | E011.8 |
| TM006 | after | E016.1 | E011.8 |
| TM008 | after | E015.1 | E007.4 |
| TM009 | after | E015.1 | E008.4 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC004 | starts_together | E007.3 | E007.3 | E008.3 | E008.3 |

## Assets and Presentation Breakdown

Existing characters continue to be shown; the medicine cabinet becomes an acceptance object for the first time.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A048 | medicine_cabinet | Original hospital medicine cabinet | Assets/objects/Ark/crate.json |
| A049 | type_storage | Fixed storage-facility category that can receive items | Assets/objects/Ark/crate.json |
| A067 | inlet_guard | West Gate inlet duty guard | Assets/objects/Ark/harbor_operator.json |
