# Round 2 Details

## Round Input

> # Round 2: The White Line on the Staff Gauge
>
> As the echo of the closure bell fades, Lidong returns to the shore shared control console, confirms that both gates are firmly shut and both strainers are cleaned, and has the east and west pumps start pumping at the same moment. The pumping goes on for a while, and the lock-chamber water level drops to the one-meter white line; Lidong records this actual reading on the staff gauge. The white line means the dock height difference is now suitable for lowering the gangway, but it does not mean the inner and outer water pressures are equalized; the East Gate is still shut.
>
> Muxi checks the water level and the earlier mooring confirmation, then lowers the gangway. Cen Deng calls Luzhou by the register; Luzhou boards first, steadies himself at the gunwale and reaches back for his daughter, and Amian boards after him. Father and daughter board separately, the daughter holding her father's cuff the whole time. These two are the only evacuee passengers temporarily aboard, and Cen Deng still has to reach the hospital by land.
>
> Cen Deng seals the box of medicine in the waiting shelter into its waterproof cover, takes it into her own hands, and carries it to the rope hoist at the inner-harbor wharf. Until the hospital receives it, the waterproof seal must stay intact and seawater must not get into the box. She keeps the medicine box for now; it has not been handed to the boat yet. Only after father and daughter are both aboard and Cen Deng has taken her place beside the rope hoist does Muxi raise the gangway, preparing for the later departure. At the same time Shaosheng is busy calling the outer-bay hospital; the hospital replies that the floating dock and medicine cabinet have been vacated, and she stores the acceptance reply on the radio.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** the harbor is closed, both gates are shut, the strainers are cleaned, the boat is moored and the rope verified, and father and daughter are independently registered but not boarded.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E004 | West pump support | E004.3 | E004.3 → E004.3 |
| E005 | East pump support | E005.3 | E005.3 → E005.3 |
| E006 | Evacuation boat operation | E006.3, E006.4 | E006.3 → E006.4 |
| E007 | Luzhou transfer | E007.2 | E007.2 → E007.2 |
| E008 | Amian transfer | E008.2 | E008.2 → E008.2 |
| E009 | Lock-chamber water-level adjustment | E009.1 | E009.1 → E009.1 |
| E010 | Waterproof medicine-box transport | E010.1, E010.2, E010.3 | E010.1 → E010.3 |
| E011 | Reception and rescue communication | E011.1, E011.2, E011.3 | E011.1 → E011.3 |
| E013 | Pumping-readiness confirmation | E013.1 | E013.1 → E013.1 |
| E017 | Lidong returns to the shared control console | E017.1 | E017.1 → E017.1 |
| E019 | Luzhou reaches the boarding point | E019.1 | E019.1 → E019.1 |
| E020 | Amian reaches the boarding point | E020.1 | E020.1 → E020.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E017.1 | instant | Lidong returns from the east pump room to the shore shared control console | Lidong actually reaches the shared control room for both pumps, pump_control; this action does not check equipment or start the pumps | — | — | A037+A012+A004 |
| E013.1 | instant | Lidong confirms that both gates are firmly closed and both strainers are cleaned | Actually completes the pumping-readiness state verification without rewriting existing gate or strainer states | CA034: E002.1+E003.1+E004.2+E005.2+E017.1 | The state of both gates and both strainers plus Lidong's return to the console jointly support the pumping-readiness confirmation | A056+A012+A008+A009+A010+A013+A014+A015+A004 |
| E004.3 | instant | Lidong starts the west pump | The west pump is running | CA007: E013.1 | Pump after readiness is confirmed | A027+A012+A013+A004+A015 |
| E005.3 | instant | Lidong starts the east pump | The east pump is running | CA008: E013.1 | Pump after readiness is confirmed | A027+A012+A014+A004+A015 |
| E009.1 | instant | Lidong operates both pumps to drain at the shared control console and reads the white line | The actual lock-chamber water level is one meter | CA009: E004.3+E005.3 | The two pumps drain together | A028+A029+A030+A012+A013+A014+A015+A004 |
| E006.3 | instant | Muxi lowers the inner-harbor gangway | The boat's gangway is lowered | CA010: E009.1+E006.2 | The safe height difference and the mooring confirmation support lowering the gangway | A031+A019+A020+A004+A021 |
| E019.1 | instant | Luzhou goes from the waiting shelter to the inner-harbor shore boarding point | Luzhou is actually at wharf, not yet aboard the evacuation boat | CA048: E007.1 | After registration, from the waiting position to the boarding position | A037+A025+A004 |
| E020.1 | instant | Amian goes from the waiting shelter to the inner-harbor shore boarding point | Amian is actually at wharf, not yet aboard the evacuation boat | CA049: E008.1 | After registration, from the waiting position to the boarding position | A037+A026+A004 |
| E007.2 | instant | Luzhou boards the evacuation boat via the gangway | Luzhou becomes directly held by the same evacuation boat, keeping his independent person identity | CA011: E007.1+E006.3+E019.1 | After registration, gangway preparation and his own arrival at the boarding point, he boards | A032+A025+A020+A004+A021 |
| E008.2 | instant | Amian boards the evacuation boat with her father's help via the gangway | Amian becomes directly held by the same evacuation boat as her father, and the two remain independent Items | CA012: E008.1+E006.3+E007.2+E020.1 | Amian reaches the boarding point first, and her father steadies himself to help his daughter | A032+A026+A025+A020+A004+A021 |
| E010.1 | instant | Cen Deng seals the medicine box's waterproof cover | The medicine box is waterproof-sealed | — | — | A033+A034+A035+A024+A004 |
| E010.2 | instant | Cen Deng takes the medicine box | The medicine box is held by Cen Deng | CA013: E010.1 | Seal it before taking it away | A036+A034+A035+A024+A004 |
| E010.3 | instant | Cen Deng carries the medicine to beside the inner-harbor rope hoist | Cen Deng is beside the rope hoist at the inner-harbor wharf, still holding the medicine | CA014: E010.2 | Carry it after taking it | A037+A034+A035+A024+A064+A065+A004 |
| E006.4 | instant | Muxi raises the inner-harbor gangway | The boat's gangway is raised | CA015: E007.2+E008.2+E010.3 | After father and daughter have boarded and the medicine has reached the rope hoist, the berth is freed | A038+A019+A020+A004+A021 |
| E011.1 | instant | Shaosheng calls the outer-bay hospital via the radio to request reception | Leaves the trigger of actually sending the reception request; the reply has not been received and no acceptance record is written | — | — | A039+A002+A003+A004+A005 |
| E011.2 | instant | Shaosheng receives the hospital's reply that the floating dock and medicine cabinet have been vacated and the hospital agrees to receive | Leaves the trigger of actually receiving the above reply; the radio's acceptance record has not yet been written | CA057: E011.1 | Call the hospital first, then receive its reply | A069+A002+A003+A004+A005 |
| E011.3 | instant | Shaosheng stores the hospital's acceptance reply in the harbor radio | The radio's state.hospital_reply changes from null to a non-empty reply stating that the floating dock and medicine cabinet are vacated and the hospital agrees to receive; only now is this record usable later | CA058: E011.2 | Only after the reply is actually received can it be registered as a usable reception record | A070+A002+A003+A004+A005 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A027 | logic | start one pump to drain | E004.3, E005.3 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A028 | logic | lower the lock chamber's actual water level to the measured value by draining, without replacing equalization certification | E009.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A029 | item | the water body, tide gauge and balance valve in the lock chamber cell, initially at a two-meter water level, higher than the outer bay's zero meters, equalization not certified | E009.1 | Round 1 preset | Round 1 preset | Agent constructs Item |
| A030 | type | Water-body category with an actual water level and inner/outer equalization state | E009.1 | Round 1 preset | Round 1 preset | Agent constructs Type |
| A031 | logic | lower the gangway of one moored boat | E006.3 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A032 | logic | one person boards the boat from shore via the gangway, changing only that person's direct holder to the boat boarded | E007.2, E008.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A033 | logic | seal the waterproof cover for one medicine box | E010.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A034 | item | the same medicine box in the waiting shelter, initially not waterproof-sealed, not water-ingressed, not inspected and not accepted | E010.1 | Round 1 preset | Round 1 preset | Agent constructs Item |
| A035 | type | Medicine-box category that can be carried, sealed, inspected and accepted | E010.1 | Round 1 preset | Round 1 preset | Agent constructs Type |
| A036 | logic | a person takes the medicine box and becomes its direct holder | E010.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A038 | logic | raise one boat's gangway | E006.4 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A039 | logic | send a reception request to the outer-bay hospital via the harbor radio without also generating the reply or the reception record | E011.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A069 | logic | actually receive, via the harbor radio, the hospital's reply about the floating dock, medicine cabinet and its agreement to receive, without archiving it at the same time | E011.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A070 | logic | write the already received hospital acceptance reply into the radio's hospital_reply field without also calling or receiving the reply | E011.3 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A056 | logic | verify that both gates are closed and both pump strainers are cleaned, without replacing closing gates, cleaning or starting pumps | E013.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A064 | item | the existing fixed rope hoist at the inner-harbor wharf, used by shore people to hand items to the boat, initially idle | E010.3 | Round preset | Round preset | Agent constructs Item |
| A065 | type | rope-hoist facility category that has an idle state, is fixed in a second-level cell and is used for dock hoisting | E010.3 | Round preset | Round preset | Agent constructs Type |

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
| P013 | forbidden_state | the original medicine box has been sealed in its waterproof cover and this round has not yet ended | make the original medicine box become held by the evacuation boat or the hospital medicine cabinet; this round the box must remain in Cen Deng's keeping | round_start → round_end |
| P014 | forbidden_operation | the operation declares a person performing strainer inspection and cleaning, pump readiness verification, start and stop, drainage readings, maintenance, balance-valve adjustment and certification, gate opening/closing, boat rope/gangway and piloting, on-site passenger registration or passenger identity verification, medicine-box handling, onshore watch duty or radio operations, or actually writes the completion state of these manual on-site actions | Resolve positions along the holder chain before the operation; the actual operator does not exist or is not yet at a valid operating point yet completes the above action: strainer inspection/cleaning and pump maintenance must be in the respective pump rooms; pumping-readiness verification, pump start and stop, manual drainage and reading registration, and balance-valve adjustment/certification must be in the shore shared control room pump_control; gates must be operated by a person aboard the boat using the boat's control lever, and there is no requirement to reach the gate water cell; piloting and operating the boat's gangway must be inside that boat, while tying/untieing and verifying the rope may be inside the boat or at the same dock where the boat is actually berthed; on-site passenger registration and passenger identity verification must be in the same cell as the corresponding passenger; medicine-box sealing, taking, inspection and acceptance must be in the same cell as the medicine box, loading onto the boat additionally requires being in the same cell as the rope hoist and the boat, and handing into the cabinet additionally requires being in the same cell as the cabinet; watching the inlet must be at the shore inflow observation platform tide_monitor; Shaosheng's radio registration, messaging and archiving must be at the harbor radio terminal. A batch of moves must not be used to retroactively acknowledge presence, and rewriting a completion state must not substitute for being present. Remote radio communication does not require both ends to be in the same cell, the boat control lever and the shore shared control console operate via the publicly stated remote connection, and people and items traveling with the boat and automatic changes of already-started equipment do not require another person to reach the target cell | round_start → round_end |
| P016 | forbidden_state | the father and daughter's boarding process has begun, and the evacuation boat has not yet completed mooring at the hospital floating dock and lowered its gangway | make or keep any evacuee passenger other than Luzhou and Amian carried by the boat; passenger membership is judged along the holder chain, and the existing crew Jilan and Muxi do not count as the two evacuee passengers, so the crew must not be misjudged as extra passengers | round_start → round_end |

**Neutral boundary:** It does not specify an undeclared sole land route or additional medical judgement; loading the medicine box onto the boat happens in a later round, and not yet handing it to the boat is not a failure this round. "These two are the only evacuee passengers temporarily aboard" is the passenger-composition fact after father and daughter have boarded, checked by P016, and no separate placement action or space inside the boat is defined; the existing crew Jilan and Muxi do not count as these two evacuee passengers.

## Event Timing Diagram

```mermaid
flowchart LR
 E005_2["E005.2 existing east pump cleaning"] --> E017_1["E017.1 Lidong returns to the console"] --> E013_1["E013.1 confirm pumping readiness"]
 E002_1["E002.1 existing West Gate closure"] --> E013_1["E013.1 confirm pumping readiness"]
 E003_1["E003.1 existing East Gate closure"] --> E013_1
 E004_2["E004.2 existing west pump cleaning"] --> E013_1
 E005_2["E005.2 existing east pump cleaning"] --> E013_1
 E013_1 --> E004_3["E004.3 start west pump"]
 E013_1 --> E005_3["E005.3 start east pump"]
 E004_3 --> E009_1["E009.1 lower to white line"]
 E005_3 --> E009_1
 E009_1 --> E006_3["E006.3 lower gangway"]
 E006_2["E006.2 existing mooring confirmation"] --> E006_3
 E006_3 --> E007_2["E007.2 father boards"] --> E008_2["E008.2 daughter boards"]
 E007_1["E007.1 existing father registration"] --> E007_2
 E008_1["E008.1 existing daughter registration"] --> E008_2
 E007_1 --> E019_1["E019.1 Luzhou reaches the shore boarding point"] --> E007_2
 E008_1 --> E020_1["E020.1 Amian reaches the shore boarding point"] --> E008_2
 E007_2 --> E006_4["E006.4 raise gangway"]
 E008_2 --> E006_4
 E010_1["E010.1 waterproof sealing"] --> E010_2["E010.2 take medicine"] --> E010_3["E010.3 carry medicine to the rope hoist"] --> E006_4
 E011_1["E011.1 call hospital"] --> E011_2["E011.2 receive reply"] --> E011_3["E011.3 store in radio"]
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM007 | after | E005.2 | E017.1 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC002 | starts_together | E004.3 | E004.3 | E005.3 | E005.3 |
| CC005 | overlaps | E011.1 | E011.1 | E006.3 | E006.4 |

## Assets and Presentation Breakdown

Reuses the round-1 identity appearances; the newly reviewed roles already have preset objects in round 1, and the binding covers the same lifecycle.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A029 | basin | Lock-chamber water body and tide gauge | Assets/objects/Ark/harbor_basin.json |
| A034 | medicine | Waterproof medicine box | Assets/objects/Ark/harbor_cargo.json |
| A030 | type_basin | Water-body category with an actual water level and inner/outer equalization state | Assets/objects/Ark/harbor_basin.json |
| A035 | type_cargo | Medicine-box category that can be carried, sealed, inspected and accepted | Assets/objects/Ark/harbor_cargo.json |
| A064 | dock_hoist | Fixed rope hoist at the inner-harbor wharf | Assets/objects/Ark/harbor_rope_hoist.json |
| A065 | type_dock_hoist | Fixed dock rope-hoist facility category | Assets/objects/Ark/harbor_rope_hoist.json |

The medicine box shows water ingress or a broken seal first, and only after that formal acceptance or sealing; the conclusion is not guessed from free-text inspection reports. The staff gauge shows the scale stage or confirmed equalization according to the real `water_level` and `equalized`, and a confirmation badge does not replace an actual water-level check. The radio shows closure, limited navigation and archiving, and does not treat an old report marker as the current harbor condition. Each object has at most one badge; scene position comes only from the holder, missing fields are not guessed, and different field naming in Extreme is not converted automatically.
