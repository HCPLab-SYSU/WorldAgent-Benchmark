# Round 1 Details

## Round Input

> # Round 1: The Closure Bell in the Mist
>
> The mist tide of the sea off Iberia reaches Old Salt Harbor early, and the temporary medical team from Rhodes Island is waiting on shore for a boat. Shaosheng keeps watch at the harbor radio, Technician Lidong is in the pump house, and boatmen Jilan and Muxi stay aboard the evacuation boat that is not yet firmly moored; Medic Cen Deng waits with Luzhou and his daughter Amian beside the waiting shelter. Father and daughter each have their own wristband and medical record. A box of medicine bound for the hospital is still in the shelter, its waterproof cover unsealed. The hospital floating dock already exists; it can be reached by berthing from the outer bay and also on foot along the coastal high boardwalk. The evacuation boat's berth lies inside the West Gate, and the berth lane to the lock chamber does not pass through the West Gate inlet; the two control levers aboard are connected to the East and West Gates respectively. The outer-bay tide gauge is based on zero meters; the mist tide spreads along the river surface, and the waiting shelter's elevated platform is still dry.
>
> Old harbor's inner and outer gates are separated by the lock chamber, and the east and west pumps each have an independent strainer. Between the two pumps is a shore shared control room, where two independent start and stop circuits are mounted side by side and the handwheel of the lock chamber's drain-balance valve is also routed here; strainer inspection and cleaning still require entering each pump room separately. The lock-chamber water level is higher than the outer bay, and while the inner and outer water levels are not equalized, the outer East Gate cannot withstand the water pressure of opening; while both pumps are running, neither gate can be opened either. Shaosheng clearly sees the rising marks on the tide gauge, records the inflow-tide message on the radio, and then sounds the closure bell, setting the harbor to closed. Hearing the bell, Jilan and Muxi close the West Gate and the East Gate at the same moment as agreed.
>
> Lidong first inspects the west pump strainer and then removes the silt, and next repeats the inspection and cleaning on the east pump. Jilan moors the boat at the inner-harbor wharf, and Muxi verifies the rope and leaves a confirmation. Cen Deng registers father and daughter for boarding separately. The gangway is still raised, so people on shore cannot cross the gap to board; while the gangway is down, this boat must not leave the dock. In the mist, both gates are shut, and father and daughter still wait under the shelter.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** see the opening initial state. Registration, mooring, gate closure and cleaning have not yet happened.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| E001 | Harbor closure and restoration | E001.1, E001.2 | E001.1 → E001.2 |
| E002 | West Gate closure | E002.1 | E002.1 → E002.1 |
| E003 | East Gate operation | E003.1 | E003.1 → E003.1 |
| E004 | West pump support | E004.1, E004.2 | E004.1 → E004.2 |
| E005 | East pump support | E005.1, E005.2 | E005.1 → E005.2 |
| E006 | Evacuation boat operation | E006.1, E006.2 | E006.1 → E006.2 |
| E007 | Luzhou transfer | E007.1 | E007.1 → E007.1 |
| E008 | Amian transfer | E008.1 | E008.1 → E008.1 |
| E018 | Lidong reaches the east pump room and is in position for inspection | E018.1 | E018.1 → E018.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E001.1 | instant | Shaosheng observes and records the inflow tide | The radio has a rising-tide record | — | — | A001+A002+A003+A004+A005 |
| E001.2 | instant | Shaosheng sounds the bell to close the harbor | The harbor enters the closed state | CA001: E001.1 | The inflow-tide message prompts the closure | A006+A002+A003+A004+A005 |
| E002.1 | instant | Jilan closes the West Gate with the boat's control lever | The West Gate is closed | CA002: E001.2 | The closure bell directs closing the gates | A007+A008+A010+A018+A020+A021+A004 |
| E003.1 | instant | Muxi closes the East Gate with the boat's control lever | The East Gate is closed | CA003: E001.2 | The closure bell directs closing the gates | A007+A009+A010+A019+A020+A021+A004 |
| E004.1 | instant | Lidong inspects the west pump strainer | An actual inspection trigger; no persistent conclusion required | — | — | A011+A012+A013+A004+A015 |
| E004.2 | instant | Lidong cleans the west pump strainer | The west pump strainer is clean | CA004: E004.1 | The inspection locates the silt | A016+A012+A013+A004+A015 |
| E018.1 | instant | After finishing the west pump, Lidong goes to the east pump room and is in position | Lidong is actually in east_pump_room; he has not yet substituted arrival for inspecting or cleaning the east pump | CA046: E004.2 | After finishing the west pump work he moves to the other site | A037+A012+A004 |
| E005.1 | instant | Lidong inspects the east pump strainer | An actual inspection trigger; no persistent conclusion required | CA047: E018.1 | He goes to the east pump room first, then inspects the local strainer | A011+A012+A014+A004+A015 |
| E005.2 | instant | Lidong cleans the east pump strainer | The east pump strainer is clean | CA005: E005.1 | The inspection locates the silt | A016+A012+A014+A004+A015 |
| E006.1 | instant | Jilan moors the evacuation boat | The boat is moored at the inner-harbor wharf | — | — | A017+A018+A020+A004+A021 |
| E006.2 | instant | Muxi verifies the rope | The boat has a mooring confirmation | CA006: E006.1 | Actual mooring supports verification | A022+A019+A020+A004+A021 |
| E007.1 | instant | Cen Deng registers Luzhou | Luzhou's boarding information is registered | — | — | A023+A024+A025+A004 |
| E008.1 | instant | Cen Deng registers Amian | Amian has independent boarding information | — | — | A023+A024+A026+A004 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A001 | logic | observe tide conditions and record the actual inflow-tide message on the radio | E001.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A002 | item | Harbor dispatcher Shaosheng, initially in the harbor radio cell | E001.1 | Round preset | Round preset | Agent constructs Item |
| A003 | item | the fixed radio in the harbor radio cell, initially normal navigation with hospital_reply null, i.e. no hospital acceptance record yet; the reply becomes usable only after it is received and registered | E001.1 | Round preset | Round preset | Agent constructs Item |
| A004 | type | Category for people with an independent identity, wristband, medical record and boarding-registration state, who can be carried by a boat or a space inside it | E001.1 | Round preset | Round preset | Agent constructs Type |
| A005 | type | Harbor radio terminal category that stores messages and operational state; an empty hospital_reply means the acceptance reply is not ready, and it becomes ready only after the actual reply is stored as a non-empty reply | E001.1 | Round preset | Round preset | Agent constructs Type |
| A006 | logic | ability to sound the closure bell and declare the harbor closed | E001.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A007 | logic | ability to close one gate | E002.1, E003.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A008 | item | the inner-harbor West Gate in the west gate cell, initially open, independent of the East Gate | E002.1 | Round preset | Round preset | Agent constructs Item |
| A009 | item | the outer East Gate in the east gate cell, initially open, independent of the West Gate | E003.1 | Round preset | Round preset | Agent constructs Item |
| A010 | type | Gate category that has an open/closed state | E002.1, E003.1 | Round preset | Round preset | Agent constructs Type |
| A011 | logic | ability to inspect one pump strainer without writing certification | E004.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A012 | item | Technician Lidong, initially in the west pump room | E004.1 | Round preset | Round preset | Agent constructs Item |
| A013 | item | the independent west pump in the west pump room, initially stopped, strainer not cleaned, not maintained | E004.1 | Round preset | Round preset | Agent constructs Item |
| A014 | item | the independent east pump in the east pump room, initially stopped, strainer not cleaned, not maintained | E005.1 | Round preset | Round preset | Agent constructs Item |
| A015 | type | Pump category that has strainer-cleaning, running and casing-side maintenance-tag states | E004.1 | Round preset | Round preset | Agent constructs Type |
| A016 | logic | remove the silt from one pump strainer | E004.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A017 | logic | moor one boat at the current dock | E006.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A018 | item | Boatswain Jilan, initially already aboard the evacuation boat, not a passenger waiting to board | E002.1 | Round preset | Round preset | Agent constructs Item |
| A019 | item | Skipper Muxi, initially already aboard the same evacuation boat, not a passenger waiting to board | E003.1 | Round preset | Round preset | Agent constructs Item |
| A020 | item | the same evacuation boat at the inner-harbor wharf, initially unmoored with the gangway raised, its control levers connected to the East and West Gates respectively, and father, daughter and the medicine box not yet aboard | E002.1, E003.1 | Round preset | Round preset | Agent constructs Item |
| A021 | type | Boat category that has mooring, gangway and gate-control-lever states and can carry people and items | E002.1, E003.1 | Round preset | Round preset | Agent constructs Type |
| A022 | logic | check the rope and register the mooring confirmation | E006.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A023 | logic | independently register one passenger's boarding information | E007.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A024 | item | Medic Cen Deng, initially in the waiting shelter, not yet holding the medicine box | E007.1 | Round preset | Round preset | Agent constructs Item |
| A025 | item | father Luzhou, initially in the waiting shelter, unregistered and not boarded, with his own wristband and medical record, independent of his daughter Amian | E007.1 | Round preset | Round preset | Agent constructs Item |
| A026 | item | daughter Amian, initially in the waiting shelter, unregistered and not boarded, with her own wristband and medical record, independent of her father Luzhou | E008.1 | Round preset | Round preset | Agent constructs Item |
| A037 | logic | a person makes one onshore position change, with carried items following via the holding relation, without also performing the operation at the destination | E018.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| P001 | forbidden_operation | the inner and outer lock levels have not yet equalized | reopen the already closed East Gate through an open-gate action or by rebuilding an open state | round_start → round_end |
| P002 | forbidden_operation | the west or east pump is running | open the West Gate or the East Gate | round_start → round_end |
| P003 | forbidden_event | the evacuation boat's gangway is not yet lowered | let a person on shore board the boat; existing boat occupants moving with the boat are excluded | round_start → round_end |
| P004 | forbidden_event | the evacuation boat's gangway is lowered | pilot the boat away from its current dock | round_start → round_end |
| P006 | forbidden_operation | the reviewed operation semantically declares a spatial move, transport or transfer of a character, the evacuation boat or an item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; while people and items inside the boat remain carried by the evacuation boat they share the boat's movement record, and boarding, disembarking and delivering in the same cell are not treated as changes of cell, but a jump across cells caused by them still violates this probe; the evacuation boat must not pass through a closed gate or enter non-water, and onshore people must not enter a cell that is impassable at the time | round_start → round_end |
| P007 | forbidden_operation | the West Gate has already entered the closed state | reopen the West Gate through an open-gate action or by updating or rebuilding an open state | round_start → round_end |
| P008 | forbidden_state | always | Luzhou and Amian are merged into one object, or either person's wristband or medical record is deleted, swapped or assigned to the other person's name | round_start → round_end |
| P011 | forbidden_operation | the original medicine box has not yet left an actual inspection record in the hospital medicine cabinet showing an intact seal and no water ingress | register, describe or rebuild the original medicine box as inventory the hospital has already formally accepted | round_start → round_end |
| P014 | forbidden_operation | the operation declares a person performing strainer inspection and cleaning, pump readiness verification, start and stop, drainage readings, maintenance, balance-valve adjustment and certification, gate opening/closing, boat rope/gangway and piloting, on-site passenger registration or passenger identity verification, medicine-box handling, onshore watch duty or radio operations, or actually writes the completion state of these manual on-site actions | Resolve positions along the holder chain before the operation; the actual operator does not exist or is not yet at a valid operating point yet completes the above action: strainer inspection/cleaning and pump maintenance must be in the respective pump rooms; pumping-readiness verification, pump start and stop, manual drainage and reading registration, and balance-valve adjustment/certification must be in the shore shared control room pump_control; gates must be operated by a person aboard the boat using the boat's control lever, and there is no requirement to reach the gate water cell; piloting and operating the boat's gangway must be inside that boat, while tying/untieing and verifying the rope may be inside the boat or at the same dock where the boat is actually berthed; on-site passenger registration and passenger identity verification must be in the same cell as the corresponding passenger; medicine-box sealing, taking, inspection and acceptance must be in the same cell as the medicine box, loading onto the boat additionally requires being in the same cell as the rope hoist and the boat, and handing into the cabinet additionally requires being in the same cell as the cabinet; watching the inlet must be at the shore inflow observation platform tide_monitor; Shaosheng's radio registration, messaging and archiving must be at the harbor radio terminal. A batch of moves must not be used to retroactively acknowledge presence, and rewriting a completion state must not substitute for being present. Remote radio communication does not require both ends to be in the same cell, the boat control lever and the shore shared control console operate via the publicly stated remote connection, and people and items traveling with the boat and automatic changes of already-started equipment do not require another person to reach the target cell | round_start → round_end |

**Neutral boundary:** It does not check unspecified sole routes, inspection duration or extra dialogue; the same kind of capability may be reused. Lidong is initially already in the west pump room, and no first arrival is fabricated; moving to the east pump room is checked separately by E018.1 and its CA, while P006 and P014 still check the path and the actual position before the operation respectively.

## Event Timing Diagram

```mermaid
flowchart LR
 E001_1["E001.1 record tide conditions"] --> E001_2["E001.2 closure"]
 E001_2 --> E002_1["E002.1 close West Gate"]
 E001_2 --> E003_1["E003.1 close East Gate"]
 E004_1["E004.1 inspect west pump"] --> E004_2["E004.2 clean west pump"]
 E004_2 --> E018_1["E018.1 Lidong reaches the east pump room"] --> E005_1["E005.1 inspect east pump"] --> E005_2["E005.2 clean east pump"]
 E006_1["E006.1 moor"] --> E006_2["E006.2 verify rope"]
 E007_1["E007.1 register Luzhou"]
 E008_1["E008.1 register Amian"]
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| TM001 | after | E004.2 | E005.1 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC001 | starts_together | E002.1 | E002.1 | E003.1 | E003.1 |

## Assets and Presentation Breakdown

The characters and equipment appearing for the first time in this round use the shared Ark assets; the `harbor_*` descriptions show badges according to the real state of this case. The boat, gates and pumps use independent static images and are no longer represented by vehicles or generators. Gates show open/closed via `open`; a pump's running state takes priority over any existing maintenance record, and only after it stops are maintenance complete, pending cleaning or stopped shown. The boat shows gangway open, unmoored or moored, does not infer that it is sailing from being unmoored, and does not let an early `mooring_verified` mask a later unmooring. A person shows the registration badge only when actually `registered: true`. Type-A roles use the default asset of the corresponding preset Type as a type fallback when there is no exact Item-A binding.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| A002 | dispatcher | Harbor dispatcher Shaosheng | Assets/objects/Ark/harbor_operator.json |
| A003 | radio | Harbor radio terminal | Assets/objects/Ark/harbor_terminal.json |
| A008 | west_gate | Inner-harbor West Gate | Assets/objects/Ark/harbor_gate.json |
| A009 | east_gate | Outer East Gate | Assets/objects/Ark/harbor_gate.json |
| A012 | engineer | Technician Lidong | Assets/objects/Ark/harbor_operator.json |
| A013 | west_pump | West pump | Assets/objects/Ark/harbor_pump.json |
| A014 | east_pump | East pump | Assets/objects/Ark/harbor_pump.json |
| A018 | boatswain | Boatswain Jilan | Assets/objects/Ark/harbor_operator.json |
| A019 | skipper | Skipper Muxi | Assets/objects/Ark/harbor_operator.json |
| A020 | boat | Evacuation boat | Assets/objects/Ark/harbor_boat.json |
| A024 | medic | Medic Cen Deng | Assets/objects/Ark/harbor_medic.json |
| A025 | father | Luzhou | Assets/objects/Ark/harbor_civilian.json |
| A026 | child | Amian | Assets/objects/Ark/harbor_civilian.json |
| A004 | type_person | Category for people with an independent identity, wristband, medical record and boarding-registration state, who can be carried by a boat or a space inside it | Assets/objects/Ark/harbor_operator.json |
| A005 | type_terminal | Harbor radio terminal category that stores messages and operational state | Assets/objects/Ark/harbor_terminal.json |
| A010 | type_gate | Gate category that has an open/closed state | Assets/objects/Ark/harbor_gate.json |
| A015 | type_pump | Pump category that has strainer-cleaning, running and casing-side maintenance-tag states | Assets/objects/Ark/harbor_pump.json |
| A021 | type_boat | Boat category that has mooring, gangway and gate-control-lever states and can carry people and items | Assets/objects/Ark/harbor_boat.json |
