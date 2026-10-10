# Round 1 Details

## Round Input

> # Round 1: Lockdown Before the Sand Wall
>
> On the Columbia border, the outer marshalling yard of the Grey Ridge mobile city is preparing to break away from the mother city. Dispatcher Kui keeps watch in the control tower, engineer Luke is at the West Turnout, and West Operator Pan and East Operator Laish each guard a wheel-rail clamp. The warehouse forecourt and the maintenance shed spread around the servicing siding; the open drain in the yard can only be bypassed via the covered-drain path on the south side, and to the north are the scrap rail stack and barriers. The medical siding connects through the throat to the West Turnout; one branch runs to the loading dead end, and the other runs along the outer rail corridor toward the relay track platform and the wind-shelter area. Both sides of the rail corridor have steep slopes, a windbreak wall and an independent maintenance walkway, and freight cars must not run onto the walkway. In the wind-shelter area, the unloading apron and the rest yard connect to the front and back door routes of the not-yet-opened clinic, and the off-site slope cannot be entered. Each of the two wheel-rail clamps is attached to its own steel cable; leaving either side unlocked will not hold back the rail's spring.
>
> Kui reads from the disaster courier's telegram that the sand wall will arrive tonight, and records the alarm in the dispatch desk. Luke then inspects the West Turnout and finds its lock tongue jammed, and cuts off its drive. After the drive is isolated, Pan and Laish hear the same order and at the same time lock their respective wheel-rail clamps to prevent the rail from springing during maintenance. Luke begins repairing the lock tongue; the bonding adhesive allows only one continuous closing, and the very next action after starting must complete the pressing.
>
> There is only one certified coupling pin in the warehouse; courier Sola collects it from the storage point and then delivers it to the maintenance shed for Luke to keep; at this point the coupling pin is only a spare part and has not been installed in any vehicle. Only after the West Turnout is repaired, both clamps are locked, and the coupling pin is delivered does Kui declare maintenance preparation complete. Tonight's goal is to deliver the medical car to the wind-shelter platform, and for the sake of time a vehicle that has not been serviced must not leave carrying people.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** First round; Kui is in the Control Tower, Luke at the West Turnout, Pan and Laish each guard an independent clamp at the West Turnout, and Sola is in the Warehouse. The dispatch desk has no record, the coupling pin is in the Warehouse, the West Turnout lock tongue is faulty and its drive is not isolated. The clamps are not yet locked.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Alert and dispatch closure | `E001.1`, `E001.2` | `E001.1` → `E001.2` |
| `E002` | West Turnout servicing | `E002.1`, `E002.2`, `E002.3`, `E002.4` | `E002.3` → `E002.4` |
| `E003` | West clamp locking | `E003.1` | `E003.1` → `E003.1` |
| `E004` | East clamp locking | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Handover of the only coupling pin | `E005.1`, `E005.2` | `E005.1` → `E005.2` |
| `E023` | Luke reaches the maintenance shed to receive the coupling pin after completing the turnout repair | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Sola arrives at the maintenance shed carrying the coupling pin | `E024.1` | `E024.1` → `E024.1` |
| E028 | Kui reads the disaster courier's telegram | E028.1 | E028.1 → E028.1 |
| E029 | Convey the same rail-locking order to Pan and Laish | E029.1 | E029.1 → E029.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E001.1 | instant | Kui registers the sand-wall alert she just read | The dispatch desk keeps tonight's sand-wall alert | CA054: E028.1 | Read the actual telegram before registering its warning | A001+A002+A003+A004+A005 |
| `E002.1` | `instant` | Luke inspects the West Turnout | The turnout inspection result records a lock-tongue fault | `CA001`: `E001.1` | The alert prompts an equipment check | `A001` + `A004` + `A006` + `A007` + `A008` |
| `E002.2` | `instant` | Luke isolates the turnout drive | The turnout drive is isolated | `CA002`: `E002.1` | Isolate for maintenance after finding the fault | `A001` + `A004` + `A006` + `A007` + `A009` |
| E003.1 | instant | Pan locks the west wheel-rail clamp | The west clamp is locked | CA003: E002.2+E029.1 | Lock the west side after isolation and the shared order | A001+A004+A010+A011+A014 |
| E004.1 | instant | Laish locks the east wheel-rail clamp | The east clamp is locked | CA004: E002.2+E029.1 | Lock the east side after isolation and the shared order | A001+A004+A012+A013+A014 |
| E002.3 | start | Luke begins repairing the turnout lock tongue | The turnout enters one continuous lock-tongue pressing; both clamps are locked | CA005: E002.2+E003.1+E004.1 | Pressing may begin only after isolation and both sides hold the rail from springing | A001+A004+A006+A007+A011+A013+A015 |
| `E002.4` | `end` | Luke completes the lock-tongue pressing repair | The turnout repair is complete | — | — | `A001` + `A004` + `A006` + `A007` + `A016` |
| `E005.1` | `instant` | Sola collects the coupling pin from the warehouse | The only coupling pin is held by Sola | — | — | `A001` + `A017` + `A018` + `A019` + `A020` |
| `E005.2` | `instant` | Sola hands the delivered original pin to Luke at the maintenance shed | Luke keeps the coupling pin at the maintenance shed | `CA035`: `E023.1` + `E024.1` | Hand over the original pin separately after both Sola and Luke reach the maintenance shed | `A001` + `A006` + `A017` + `A018` + `A019` + `A022` |
| `E001.2` | `instant` | Kui declares maintenance preparation complete | The dispatch desk registers maintenance preparation complete | `CA006`: `E002.4` + `E003.1` + `E004.1` + `E005.2` | Repair, both clamps and the spare part together support accepting the servicing | `A001` + `A002` + `A003` + `A004` + `A023` |
| `E023.1` | `instant` | After completing the turnout repair, Luke reaches the maintenance shed to receive the coupling pin | Luke actually arrives at shed from switch | `CA033`: `E002.4` | Move to the next work point after the previous on-site work ends | `A001` + `A006` + `A021` |
| `E024.1` | `instant` | Sola arrives at the maintenance shed carrying the coupling pin | Sola actually arrives at shed, and the original coupling pin is still held by Sola | `CA034`: `E005.1` | Move to the next work point after the previous on-site work ends | `A001` + `A017` + `A018` + `A019` + `A021` |
| E028.1 | instant | Kui reads the disaster courier's telegram | Reads from the actual telegram the warning that the sand wall will arrive tonight; creating the telegram is not treated as reading | — | — | A001+A002+A019+A062+A063 |
| E029.1 | instant | Convey the same rail-locking order to Pan and Laish | The two receive the same order; does not substitute for locking the clamps separately; does not fix an unspecified order-giver | CA055: E002.2 | Issue the rail-locking order only after the drive is isolated | A001+A010+A012+A064 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A001 | type | personnel category, able to record independent identity, personal state and seat, and to be located in a cell or inside a vehicle | E028.1, E005.1 | Round preset | Round preset | Agent constructs Type |
| A002 | item | Dispatcher Kui, at the control tower at the start | E028.1 | Round preset | Round preset | Agent constructs Item |
| `A003` | `item` | control-tower dispatch desk, able to keep alerts and dispatch records | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A004` | `type` | yard facility category, independently keeping inspection and work state | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A005` | `logic` | register one weather message, updating the dispatch desk's weather record | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | `item` | Engineer Luke, at the West Turnout at the start | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A007` | `item` | West Turnout drive and lock-tongue facility fixed at switch; initially the lock tongue is faulty and not isolated, direction is loading; loading selects loading__switch, refuge selects main_gate, and passage is still constrained by each Connection's open/closed state | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A008` | `logic` | inspect a facility or vehicle, saving the object's inspection conclusion | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | `logic` | isolate the drive or power of a facility | `E002.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A010 | item | West Operator Pan, independent of the East Operator | E029.1 | Round preset | Round preset | Agent constructs Item |
| `A011` | `item` | west wheel-rail clamp fixed at switch and under Pan's charge, initially unlocked, each with its own steel cable separate from the east clamp | `E003.1` | Round preset | Round preset | Agent constructs Item |
| A012 | item | East Operator Laish, independent of the West Operator | E029.1 | Round preset | Round preset | Agent constructs Item |
| `A013` | `item` | east wheel-rail clamp fixed at switch and under Laish's charge, initially unlocked, each with its own steel cable separate from the west clamp | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | `logic` | lock one clamp; cannot substitute for two clamps at once | `E003.1`, `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A015` | `logic` | begin a device repair, putting the object into the repairing state | `E002.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A016` | `logic` | complete a device repair, making the object repaired | `E002.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A017` | `item` | Courier Sola, in the warehouse at the start | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | `item` | the only certified coupling pin, initially in the warehouse and not installed | `E005.1` | Round preset | Round preset | Agent constructs Item |
| A019 | type | portable supply category, keeping original-part identity, medicine seal, holding relation and consumption state, and also accommodating telegrams and stretchers | E028.1, E005.1 | Round preset | Round preset | Agent constructs Type |
| `A020` | `logic` | a person collects a portable supply from its current location | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A021` | `logic` | a person walks to a new cell, changing only that person's direct position | `E023.1`, `E024.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A022` | `logic` | hand a held item to another person, facility or vehicle at the delivery site | `E005.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | `logic` | register one stage-acceptance result, updating the dispatch desk's stage record | `E001.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A062 | item | disaster courier telegram received by the control tower, whose body warns the sand wall will arrive tonight | E028.1 | Round preset | Round preset | Agent constructs Item |
| A063 | logic | read an existing text carrier and leave an actual reading conclusion, producing no persistent write | E028.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A064 | logic | actually convey a shared password or instruction once to explicit recipients, not substituting for the recipients' execution, producing no persistent write | E029.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | the operation involves creating, handing over, installing or declaring a substitute for the certified coupling pin | pass off a copy or another pin as the only certified pin; an already installed pin is still held by someone else at the same time | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | the operation under review semantically declares a spatial move, transport or transfer of a character, vehicle or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; people and items inside a car follow the car, and while the medical car stays coupled it shares the tractor's movement record; picking up in the same cell, boarding/alighting and delivering are not treated as a change of cell, but a jump across cells caused by them still violates this probe; a consist may only travel along rail Connections, must not enter the maintenance walkway, must not pass a closed rail segment, and must not violate the then-current turnout direction | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | the operation declares that one of the following manual operations is being carried out, or actually rewrites an object to indicate that one of them has occurred | Before the operation begins (before the transaction containing it commits), no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; movement appended within the same transaction cannot make up for not being there first. Turnout maintenance, manual switching and the two wheel-rail clamps are at switch; the genset, pipe and pump are at their respective maintenance-shed stations in shed; vehicle inspection, coupling/uncoupling, hoses, installed parts and door/step operations are at the consist's actual parking location; driving and operating the driving brake require being at the tractor's driving position, and the driver may move with the vehicle; the wheel chock is at platform; the main-line gate's on-site operation is at either end of that Connection; dispatch registration is at tower, and an order may be conveyed remotely but receiving it does not substitute for on-site operation; dressing and opening the medicine seal are at the clinic where the patient, physician and medicine are together; during stretcher carrying the stretcher must be co-located with the carrier and the patient and actually accompany them; taking a seat requires already being inside the corresponding car, and pausing requires being at the actual relay track platform. State verification may consult existing actual logs or genuine reports, and does not require the dispatcher to remotely touch the verified equipment; on-site door confirmation still requires being beside the door. Collecting, checking carried items and delivering require the item's then-actual location, and both parties to an on-site delivery must be co-located; a carried item's position is resolved through its holder. Communication allows remote sending and receiving without requiring both parties to be co-located; automatic operation and natural change do not thereby require people to remain present. | `round_start` → `round_end` |
| P008 | forbidden_operation | the operation begins, continues or completes West Turnout lock-tongue maintenance, or changes the turnout's drive state during a phase in which the original text requires the drive to stay isolated | pressing maintenance while any wheel-rail clamp is unlocked or the drive is not isolated; unlocking a clamp or restoring the drive during pressing; restoring a drive that should stay isolated on the grounds of manual switching | round_start → round_end |

**Neutral boundary:** extra observation and legal detours by maintenance personnel, vehicle appearance, and the wording of orders are not scored; this round does not require the genset or future vehicles to appear early.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_1["E001.1"]
  E001_2["E001.2"]
  E002_1["E002.1"]
  E002_2["E002.2"]
  E002_3["E002.3"]
  E002_4["E002.4"]
  E003_1["E003.1"]
  E004_1["E004.1"]
  E005_1["E005.1"]
  E005_2["E005.2"]
  E023_1["E023.1"]
  E024_1["E024.1"]
  E028_1["E028.1"]
  E029_1["E029.1"]
  E001_1 --> E001_2
  E001_1 --> E002_1
  E002_1 --> E002_2
  E002_2 --> E002_3
  E002_2 --> E003_1
  E002_2 --> E004_1
  E002_2 --> E029_1
  E002_3 --> E002_4
  E002_3 -->|next Step| E002_4
  E002_4 --> E001_2
  E002_4 --> E023_1
  E003_1 --> E001_2
  E003_1 --> E002_3
  E004_1 --> E001_2
  E004_1 --> E002_3
  E005_1 --> E005_2
  E005_1 --> E024_1
  E005_2 --> E001_2
  E023_1 --> E005_2
  E024_1 --> E005_2
  E028_1 --> E001_1
  E029_1 --> E003_1
  E029_1 --> E004_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `immediately_after` | `E002.3` | `E002.4` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E003.1` | `E003.1` | `E004.1` | `E004.1` |

## Assets and Presentation Breakdown

Reuse the Ark personnel sprites; the turnout and clamps use mechanical components, and the coupling pin uses a small metallic marker rather than a supply crate. Each device configures its badge according to its actual state; free text such as inspection, weather and acceptance is never semantically guessed, and may only show an explicit empty-to-be-recorded value or be viewed in the state panel.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A001` | `crew` | yard personnel category | `Assets/objects/Ark/rail_crew.json` |
| `A004` | `equipment` | yard facility category | `Assets/objects/Ark/rail_facility.json` |
| `A003` | `dispatch` | control-tower dispatch desk | `Assets/objects/Ark/rail_dispatch.json` |
| `A019` | `supplies` | portable supply category | `Assets/objects/Ark/rail_supply.json` |
| `A007` | `turnout` | West Turnout drive and lock-tongue facility | `Assets/objects/Ark/rail_switch.json` |
| `A011` | `west_clamp` | west wheel-rail clamp | `Assets/objects/Ark/rail_clamp.json` |
| `A013` | `east_clamp` | east wheel-rail clamp | `Assets/objects/Ark/rail_clamp.json` |
| `A018` | `certified_pin` | the only certified coupling pin | `Assets/objects/Ark/rail_pin.json` |
| A062 | disaster_telegram | disaster courier telegram | Assets/objects/Ark/rail_supply.json |
| A002 | dispatcher_kui | Dispatcher Kui | Assets/objects/Ark/rail_crew.json |
| A006 | engineer_luke | Engineer Luke | Assets/objects/Ark/rail_crew.json |
| A010 | west_operator_pan | West Operator Pan | Assets/objects/Ark/rail_crew.json |
| A012 | east_operator_laish | East Operator Laish | Assets/objects/Ark/rail_crew.json |
| A017 | courier_sola | Courier Sola | Assets/objects/Ark/rail_crew.json |
