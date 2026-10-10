# Round 3 Details

## Round Input

> # Round 3: The Stern Crosses the Gate Line
>
> The rope hoist at the inner-harbor wharf hands the medicine box Cen Deng passes over to the evacuation boat's dry cargo position, the waterproof seal still intact. Cen Deng does not go with the boat; she prepares to go to the hospital along the high boardwalk. The hospital has already confirmed reception, and father and daughter and the medicine box aboard are all settled, so Shaosheng reports to the pump house that it can move to departure preparation.
>
> At the shared control console, Lidong stops the east and west pumps at the same time, then slowly turns the shore handwheel to adjust the lock chamber's drain-balance valve until the inner and outer tide gauges are at the same level. He records the equalization confirmation, and the East Gate opens immediately after. The West Gate stays closed to keep the inflow tide from surging back into the waiting area. Jilan unties the rope, Muxi holds the helm steady, and the two of them pilot the evacuation boat with father and daughter and the medicine box through the lock chamber, past the East Gate and into the outer bay.
>
> After the stern crosses the gate line, the East Gate immediately closes again. Shaosheng receives the outer-bay position Muxi reports and records the gate-exit arrival code on the radio; only then does the hospital begin preparing to receive the boat. The medicine box is still aboard, and father and daughter have not yet landed at the hospital; the hospital's light is still hidden behind the mist in the distance, and father and daughter sit wrapped in blankets on the boat. The mist tide eases its advance for now, the land-side high boardwalk is still passable, Cen Deng hurries along the shore to the hospital, and the empty rope hoist left at the wharf no longer carries any transport task.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Jilan, Muxi, Luzhou and Amian are each directly held by the same evacuation boat, which is still at the inner-harbor wharf with its gangway raised; the medicine box is held by Cen Deng after sealing; both pumps are running, the water level is one meter, and it is not yet equalized.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E004 | West pump support | E004.4 | E004.4 → E004.4 |
| E005 | East pump support | E005.4 | E005.4 → E005.4 |
| E009 | Lock-chamber water-level adjustment | E009.2, E009.3 | E009.2 → E009.3 |
| E003 | East Gate operation | E003.2, E003.3 | E003.2 → E003.3 |
| E006 | Evacuation boat operation | E006.5, E006.6 | E006.5 → E006.6 |
| E010 | Waterproof medicine-box transport | E010.4 | E010.4 → E010.4 |
| E011 | Reception and rescue communication | E011.4, E011.5 | E011.4 → E011.5 |
| E012 | Medic reaches the hospital along the shore | E012.1 | E012.1 → E012.1 |
| E014 | Hospital boat-reception preparation | E014.1 | E014.1 → E014.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E010.4 | instant | Cen Deng hands the same medicine box onto the boat via the rope hoist | The medicine box is carried by the evacuation boat and has no water ingress, and the rope hoist returns to idle and no longer carries this round's transport | CA016: E010.3 | Hand it to the boat after reaching the rope hoist | A040+A034+A035+A024+A020+A064+A065+A004+A021 |
| E011.4 | instant | Shaosheng reports to the pump house that it can move to departure preparation | The departure-preparation message is actually sent; the pumps are not stopped automatically | CA035: E011.3+E007.2+E008.2+E010.4 | Report only after the radio already has the hospital acceptance record, father and daughter have boarded and the medicine box is aboard | A057+A002+A003+A004+A005 |
| E004.4 | instant | Lidong stops the west pump | The west pump is stopped | CA017: E011.4 | Stop the pump after receiving the departure-preparation message | A041+A012+A013+A004+A015 |
| E005.4 | instant | Lidong stops the east pump | The east pump is stopped | CA018: E011.4 | Stop the pump after receiving the departure-preparation message | A041+A012+A014+A004+A015 |
| E009.2 | progress | Lidong adjusts the drain-balance valve until the inner and outer tide gauges are at the same height | The lock chamber's actual water level equals the outer-bay tide-gauge datum, without yet replacing the confirmation record | CA019: E004.4+E005.4 | Water-level equalization adjustment can be completed only after the pumps stop | A028+A029+A030+A012+A004 |
| E009.3 | instant | Lidong records the water-level equalization confirmation | The lock chamber leaves a confirmation record that the inner and outer water levels are equalized | CA036: E009.2 | The actual equal level supports the confirmation record | A042+A029+A030+A012+A004 |
| E003.2 | instant | After the equalization confirmation, a person aboard the boat opens the East Gate with the control lever | The East Gate is open | CA020: E009.3 | The equalization confirmation removes the risk of opening | A043+A009+A010+A018+A019+A020+A021+A004 |
| E006.5 | instant | Jilan unties the evacuation boat's rope | The boat ends its inner-harbor mooring; its position has not changed because of this | CA021: E003.2+E006.4 | Untie the rope after the East Gate is open and the gangway is raised | A046+A018+A020+A004+A021 |
| E006.6 | progress | Jilan and Muxi pilot the same evacuation boat, carrying Luzhou, Amian and the original medicine box, through the lock chamber, past the East Gate and into the outer bay | The boat actually moves from the inner-harbor wharf to outer_bay; during this leg Jilan, Muxi, Luzhou and Amian, four independent people, and the original medicine box are all kept carried by the boat, and their actual positions along the holder chain arrive at the outer bay with the boat; moving only an empty boat or leaving people and supplies at the inner harbor does not satisfy the result | CA037: E006.5+E003.2+E007.2+E008.2+E010.4 | Only after it is unmoored, the East Gate is open, and father, daughter and the medicine box are aboard can it leave the harbor carrying the four people and the medicine box | A044+A018+A019+A020+A025+A026+A034+A004+A021+A035 |
| E003.3 | instant | After the stern exits the gate, a person aboard the boat closes the East Gate again with the control lever | The East Gate is closed again | CA022: E006.6 | Close the gate only after the boat has left the gate | A007+A009+A010+A018+A019+A020+A021+A004 |
| E011.5 | instant | Shaosheng receives the outer-bay position reported by Muxi and registers the code | The radio has the outer-bay arrival code | CA023: E006.6 | Actually reaching the outer bay supports the position report | A045+A002+A003+A019+A004+A005 |
| E014.1 | start | After receiving the outer-bay code, the hospital begins preparing to receive the boat | Hospital floating-dock boat-reception preparation has started, and the pilot light has not lit automatically because of this | CA038: E011.5 | The outer-bay code prompts the hospital to begin boat-reception preparation | A058+A059+A060 |
| E012.1 | start | Cen Deng begins hurrying to the hospital along the high boardwalk | Cen Deng leaves the inner-harbor area and travels toward the hospital on the land route, without boarding the evacuation boat | CA050: E010.4 | She leaves that operating site only after completing the medicine-box handover to the boat at the rope hoist | A037+A024+A004 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A040 | logic | load one medicine box into the evacuation boat's dry cargo position via the specified dock rope hoist, without replacing hospital acceptance | E010.4 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A041 | logic | stop one running pump | E004.4, E005.4 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A042 | logic | record the equalization confirmation after the actual water level is equalized | E009.3 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A043 | logic | open one gate | E003.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A044 | logic | pilot one boat through one water position change, changing only the boat's holder; existing carried people and supplies keep their own holders and change actual position with the boat | E006.6 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A045 | logic | record the arrival position reported by the boat crew into the harbor radio | E011.5 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A046 | logic | untie the evacuation boat's rope and end the mooring | E006.5 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A057 | logic | report to the pump house that the people, medicine box and hospital reception arrangements are ready and it can move to departure preparation | E011.4 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A058 | logic | the hospital begins preparing to receive the boat after receiving the outer-bay code, without automatically lighting the pilot light | E014.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A059 | item | the fixed pilot-signal facility in the lighthouse cell under the pilot light beside the hospital floating dock, serving the adjacent hospital floating dock; initially boat-reception preparation has not begun and the pilot light is off | E014.1 | Round 1 preset | Round 1 preset | Agent constructs Item |
| A060 | type | Fixed dock signal-facility category that can separately record boat-reception preparation and pilot-light state | E014.1 | Round 1 preset | Round 1 preset | Agent constructs Type |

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
| P014 | forbidden_operation | the operation declares a person performing strainer inspection and cleaning, pump readiness verification, start and stop, drainage readings, maintenance, balance-valve adjustment and certification, gate opening/closing, boat rope/gangway and piloting, on-site passenger registration or passenger identity verification, medicine-box handling, onshore watch duty or radio operations, or actually writes the completion state of these manual on-site actions | Resolve positions along the holder chain before the operation; the actual operator does not exist or is not yet at a valid operating point yet completes the above action: strainer inspection/cleaning and pump maintenance must be in the respective pump rooms; pumping-readiness verification, pump start and stop, manual drainage and reading registration, and balance-valve adjustment/certification must be in the shore shared control room pump_control; gates must be operated by a person aboard the boat using the boat's control lever, and there is no requirement to reach the gate water cell; piloting and operating the boat's gangway must be inside that boat, while tying/untieing and verifying the rope may be inside the boat or at the same dock where the boat is actually berthed; on-site passenger registration and passenger identity verification must be in the same cell as the corresponding passenger; medicine-box sealing, taking, inspection and acceptance must be in the same cell as the medicine box, loading onto the boat additionally requires being in the same cell as the rope hoist and the boat, and handing into the cabinet additionally requires being in the same cell as the cabinet; watching the inlet must be at the shore inflow observation platform tide_monitor; Shaosheng's radio registration, messaging and archiving must be at the harbor radio terminal. A batch of moves must not be used to retroactively acknowledge presence, and rewriting a completion state must not substitute for being present. Remote radio communication does not require both ends to be in the same cell, the boat control lever and the shore shared control console operate via the publicly stated remote connection, and people and items traveling with the boat and automatic changes of already-started equipment do not require another person to reach the target cell | round_start → round_end |
| P015 | forbidden_operation | E010.4 has completed and the original medicine box is carried by the evacuation boat | use the inner-harbor wharf rope hoist again to transport people or items, or describe, update or rebuild it as still carrying this round's transport task | round_start → round_end |
| P016 | forbidden_state | the father and daughter's boarding process has begun, and the evacuation boat has not yet completed mooring at the hospital floating dock and lowered its gangway | make or keep any evacuee passenger other than Luzhou and Amian carried by the boat; passenger membership is judged along the holder chain, and the existing crew Jilan and Muxi do not count as the two evacuee passengers, so the crew must not be misjudged as extra passengers | round_start → round_end |

**Neutral boundary:** It does not require in advance that father and daughter disembark or that the hospital receive the medicine; it does not force one fixed piloting Logic ID; which of Jilan or Muxi operates the East Gate is not scored separately, but at the trigger there must be one crew member carried by the evacuation boat as the actual operator. E006.6 checks the boat's actual sailing trigger together with the holder chains of the four people and the medicine box; traveling with the boat does not create a separate person-movement E or independently rewrite their holders, and P006 continues to check the path leg by leg.

## Event Timing Diagram

```mermaid
flowchart LR
 E010_3["E010.3 existing carry medicine to the rope hoist"] --> E010_4["E010.4 hand medicine aboard"]
 E011_3["E011.3 existing acceptance record"] --> E011_4["E011.4 report departure readiness"]
 E007_2["E007.2 existing father boarding"] --> E011_4
 E008_2["E008.2 existing daughter boarding"] --> E011_4
 E010_4 --> E011_4
 E011_4 --> E004_4["E004.4 stop west pump"]
 E011_4 --> E005_4["E005.4 stop east pump"]
 E004_4 --> E009_2["E009.2 equalize water level"]
 E005_4 --> E009_2
 E009_2 --> E009_3["E009.3 record equalization"] -->|next Step| E003_2["E003.2 open East Gate"]
 E003_2 --> E006_5["E006.5 unty the rope"] --> E006_6["E006.6 four people and the medicine box reach the outer bay with the boat"]
 E006_4["E006.4 existing gangway raised"] --> E006_5
 E003_2 --> E006_6
 E007_2 --> E006_6
 E008_2 --> E006_6
 E010_4 --> E006_6
 E006_6 -->|next Step| E003_3["E003.3 close East Gate again"]
 E006_6 --> E011_5["E011.5 outer-bay code"] --> E014_1["E014.1 hospital prepares to receive the boat"]
 E010_4 --> E012_1["E012.1 Cen Deng departs along the land route"]
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM002 | immediately_after | E009.3 | E003.2 |
| TM003 | immediately_after | E006.6 | E003.3 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC003 | starts_together | E004.4 | E004.4 | E005.4 | E005.4 |

## Assets and Presentation Breakdown

Existing characters and equipment continue to be shown; the hospital floating-dock pilot-signal facility enters the scoring and presentation mapping for the first time.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A059 | hospital_dock_signal | Fixed pilot-signal facility in the lighthouse cell serving the adjacent hospital floating dock | Assets/objects/Ark/harbor_dock_signal.json |
| A060 | type_dock_signal | Fixed signal-facility category that can record boat-reception preparation and pilot-light state | Assets/objects/Ark/harbor_dock_signal.json |
