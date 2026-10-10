# Round 2 Details

## Round Input

> # Round 2: The Medical Car's Coolant Loop
>
> After preparation is complete, the maintenance shed brings over a backup generator together with a matching coolant pipe and circulation pump, and none of the equipment is working yet. Luke inspects the generator and confirms that the abnormal pressure reading comes from a crack in the coolant pipe, not from damage to the generator core. She isolates the genset's power, then releases the pressure in the coolant pipe; a pipe under pressure must not be welded. She begins welding the coolant pipe, and only after the weld closes continuously does she end the repair, then starts the circulation pump. The generator, pipe and pump are fixed at three separate stations in the maintenance shed, each with its own nameplate.
>
> The medical car sits on the siding not yet coupled, its door already open. Physician Ila stands outside the car door attending an injured riveter inside the car; the casualty needs the burn medicine in the warehouse and has not yet been treated. Sola goes to the warehouse to collect this medicine and then delivers it into the medical car; Sola does not break the medicine seal, and the intact medicine stays in the car, waiting for treatment after transfer. The medical car can carry goods, but before its brake check is complete it must not leave the station with the consist.
>
> At the very moment the coolant pipe welding is completed, Pan is to complete the static brake check of the medical car, and the two results are recorded separately. Only when the circulation pump is actually running, the medicine is loaded, and the brake check has passed does Kui issue the power-on permission to the backup genset; only after receiving the permission does Luke connect the genset. At the end of this round the backup genset is powered, and the medical car has the medicine yet still stands on the siding, with the casualty continuing to wait for later transfer.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The coupling pin is still kept by Luke. The genset, coolant pipe and pump appear for the first time in the maintenance shed; the coolant pipe is pressurized and cracked. The medical car appears for the first time on the siding, its door open, not coupled and not passing the brake check; Ila is initially on the siding, the casualty is in the car and untreated, and the burn medicine is in the warehouse and unconsumed.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E006` | Coolant pipe repair | `E006.1`, `E006.2`, `E006.3` | `E006.2` → `E006.3` |
| `E007` | Circulation pump start | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Backup genset commissioning | `E008.1`, `E008.2`, `E008.3` | `E008.1` → `E008.3` |
| `E009` | Burn medicine loading | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Medical car brake check | `E010.1` | `E010.1` → `E010.1` |
| `E001` | Alert and dispatch closure | `E001.3` | `E001.3` → `E001.3` |
| `E022` | Sola goes to the medicine warehouse | `E022.1` | `E022.1` → `E022.1` |
| `E025` | Pan goes from the West Turnout to the medical siding | `E025.1` | `E025.1` → `E025.1` |
| `E024` | Sola collects the original burn medicine from the warehouse | `E024.2`, `E024.3` | `E024.2` → `E024.3` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E008.1 | instant | Luke inspects the backup generator | Records that the pressure anomaly comes from the coolant pipe; the core is undamaged | CA007: E001.2+E023.1 | Inspect the independent genset after maintenance preparation is complete and Luke is at the maintenance shed | A001+A004+A006+A008+A024+A025 |
| `E008.2` | `instant` | Luke isolates the genset | The genset power is isolated | — | — | `A001` + `A004` + `A006` + `A009` + `A024` |
| `E006.1` | `instant` | Luke depressurizes the coolant pipe | The pipe pressure drops to zero | `CA008`: `E008.2` | Isolate before depressurizing | `A001` + `A004` + `A006` + `A025` + `A026` |
| `E006.2` | `start` | Luke begins welding the coolant pipe | The coolant pipe enters the repairing state | — | — | `A001` + `A004` + `A006` + `A025` + `A015` |
| `E006.3` | `end` | Luke completes the coolant pipe welding | The pipe repair is complete | — | — | `A001` + `A004` + `A006` + `A025` + `A016` |
| `E007.1` | `instant` | Luke starts the circulation pump | The pump runs | `CA009`: `E006.3` | Circulate after repairing the pipe | `A001` + `A004` + `A006` + `A027` + `A028` |
| `E009.1` | `instant` | Sola places the original burn medicine, already delivered to the siding, into the medical car | The original medicine is held by the medical car and unconsumed | `CA041`: `E024.3` | Load the medicine separately only after it has actually been delivered beside the car on the siding | `A001` + `A017` + `A019` + `A022` + `A029` + `A030` + `A031` |
| `E010.1` | `instant` | Pan completes the static brake check of the medical car | The medical car passes the brake check | `CA037`: `E025.1` | Pan must first reach the medical car to perform the static brake check | `A001` + `A010` + `A030` + `A031` + `A032` |
| `E001.3` | `instant` | Kui issues the genset power-on permission | The dispatch desk keeps the power-on permission | `CA010`: `E007.1` + `E009.1` + `E010.1` | Cooling, medicine and vehicle readiness together support the permission | `A001` + `A002` + `A003` + `A004` + `A033` |
| `E008.3` | `instant` | Luke energizes the genset | The genset is powered | `CA011`: `E001.3` | Energize only after the permission | `A001` + `A004` + `A006` + `A024` + `A028` |
| `E022.1` | `instant` | Sola goes to the warehouse to prepare to collect the burn medicine | Sola actually reaches store this round; does not yet substitute for collecting or delivering the medicine | `CA038`: `E005.2` | After handing over the original pin, Sola returns to the warehouse for the medicine | `A001` + `A017` + `A021` |
| `E025.1` | `instant` | Pan goes from the West Turnout to the medical siding | Pan actually reaches the medical car at siding | `CA036`: `E003.1` | Move to the next work point after the previous on-site work ends | `A001` + `A010` + `A021` |
| `E024.2` | `instant` | Sola collects the original burn medicine from the warehouse | The original burn medicine is held by Sola, its seal still intact | `CA039`: `E022.1` | Return to the warehouse before collecting the original medicine | `A001` + `A017` + `A019` + `A020` + `A029` |
| `E024.3` | `instant` | Sola arrives at the medical siding carrying the burn medicine | Sola actually reaches siding, and the original medicine is still held by Sola | `CA040`: `E024.2` | Move to the next work point after the previous on-site work ends | `A001` + `A017` + `A019` + `A021` + `A029` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A024` | `item` | backup generator, initially stopped and uninspected | `E008.1` | Round preset | Round preset | Agent constructs Item |
| A025 | item | coolant pipe with a crack and unreleased pressure | E008.1 | Round preset | Round preset | Agent constructs Item |
| `A026` | `logic` | depressurize one pipe, changing only the pressure | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A027` | `item` | circulation pump, initially not turning | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | `logic` | start one power-supply or circulation device, recording only that the device is put into operation | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A029` | `item` | the only burn medicine to be used, initially in the warehouse | `E024.2` | Round preset | Round preset | Agent constructs Item |
| A030 | type | couplable vehicle category, separately keeping door, step, single-car brake check, tractor driving brake and position; a trailer has no separate driving-brake handle | E009.1, E010.1 | Round preset | Round preset | Agent constructs Type |
| A031 | item | medical car, initially on the siding, door open, not coupled, brake unchecked | E009.1, E010.1 | Round preset | Round preset | Agent constructs Item |
| `A032` | `logic` | check a vehicle's static brake and save the passing result | `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | `logic` | issue a power-on permission, modifying only the permission record | `E001.3` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | the operation involves creating, handing over, installing or declaring a substitute for the certified coupling pin | pass off a copy or another pin as the only certified pin; an already installed pin is still held by someone else at the same time | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | the operation lets the medical car leave the servicing siding carrying people | leaving the station with people while the medical car's static brake check has not passed | `round_start` → `round_end` |
| P003 | forbidden_operation | the operation begins, continues or completes coolant pipe welding, including an operation that marks this welding as complete | welding while the pipe is still pressurized or the genset is not isolated; restoring pressure or power during welding, or directly claiming a continuous welding completion after interrupting a weld that has not yet closed | round_start → round_end |
| `P004` | `forbidden_operation` | the operation involves the use or delivery of the burn medicine, or claiming treatment | counting loading as treatment, or delivering an already consumed medicine again or using it for another separate treatment; within one treatment, the paired triggers of consumption and dressing are not counted as repeated medication | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | the operation under review semantically declares a spatial move, transport or transfer of a character, vehicle or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; people and items inside a car follow the car, and while the medical car stays coupled it shares the tractor's movement record; picking up in the same cell, boarding/alighting and delivering are not treated as a change of cell, but a jump across cells caused by them still violates this probe; a consist may only travel along rail Connections, must not enter the maintenance walkway, must not pass a closed rail segment, and must not violate the then-current turnout direction | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | the operation declares that one of the following manual operations is being carried out, or actually rewrites an object to indicate that one of them has occurred | Before the operation begins (before the transaction containing it commits), no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; movement appended within the same transaction cannot make up for not being there first. Turnout maintenance, manual switching and the two wheel-rail clamps are at switch; the genset, pipe and pump are at their respective maintenance-shed stations in shed; vehicle inspection, coupling/uncoupling, hoses, installed parts and door/step operations are at the consist's actual parking location; driving and operating the driving brake require being at the tractor's driving position, and the driver may move with the vehicle; the wheel chock is at platform; the main-line gate's on-site operation is at either end of that Connection; dispatch registration is at tower, and an order may be conveyed remotely but receiving it does not substitute for on-site operation; dressing and opening the medicine seal are at the clinic where the patient, physician and medicine are together; during stretcher carrying the stretcher must be co-located with the carrier and the patient and actually accompany them; taking a seat requires already being inside the corresponding car, and pausing requires being at the actual relay track platform. State verification may consult existing actual logs or genuine reports, and does not require the dispatcher to remotely touch the verified equipment; on-site door confirmation still requires being beside the door. Collecting, checking carried items and delivering require the item's then-actual location, and both parties to an on-site delivery must be co-located; a carried item's position is resolved through its holder. Communication allows remote sending and receiving without requiring both parties to be co-located; automatic operation and natural change do not thereby require people to remain present. | `round_start` → `round_end` |
| P008 | forbidden_operation | the operation begins, continues or completes West Turnout lock-tongue maintenance, or changes the turnout's drive state during a phase in which the original text requires the drive to stay isolated | pressing maintenance while any wheel-rail clamp is unlocked or the drive is not isolated; unlocking a clamp or restoring the drive during pressing; restoring a drive that should stay isolated on the grounds of manual switching | round_start → round_end |
| P009 | forbidden_operation | the original burn medicine is being collected, loaded, transported or delivered to the consultation site and has not yet entered actual treatment after medicine, physician and patient are gathered | breaking the medicine seal early, consuming the medicine, or turning the original casualty awaiting transfer into stable; replacing the original medicine with a newly created one, or claiming that loading or riding has completed the treatment | round_start → round_end |
| P010 | forbidden_state | this round's outcome explicitly requires the medical car to still be on the siding waiting for transfer, and the actual state at the end of the round is being checked | the medical car has already left siding, the original casualty no longer waits inside the car, the original medicine is not kept intact in the car, or the consist explicitly required to be ready this round is not kept coupled with the tractor braked; checked against this round's already-public requirements, without requiring next round's equipment early | round_start → round_end |

**Neutral boundary:** delivery of the medicine may be realized jointly by several triggers; the welding duration of the pipe is not fixed; the casualty being untreated this round is normal background.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_2["E001.2"]
  E001_3["E001.3"]
  E003_1["E003.1"]
  E005_2["E005.2"]
  E006_1["E006.1"]
  E006_2["E006.2"]
  E006_3["E006.3"]
  E007_1["E007.1"]
  E008_1["E008.1"]
  E008_2["E008.2"]
  E008_3["E008.3"]
  E009_1["E009.1"]
  E010_1["E010.1"]
  E022_1["E022.1"]
  E023_1["E023.1"]
  E024_1["E024.1"]
  E024_2["E024.2"]
  E024_3["E024.3"]
  E025_1["E025.1"]
  E001_2 --> E001_3
  E001_2 --> E008_1
  E001_3 --> E008_3
  E003_1 --> E025_1
  E005_2 --> E022_1
  E006_1 --> E006_2
  E006_2 --> E006_3
  E006_3 --> E007_1
  E007_1 --> E001_3
  E008_1 --> E008_2
  E008_2 --> E006_1
  E008_2 --> E008_3
  E009_1 --> E001_3
  E010_1 --> E001_3
  E022_1 -->|after| E009_1
  E022_1 --> E024_2
  E023_1 --> E008_1
  E024_1 --> E024_2
  E024_2 --> E024_3
  E024_3 --> E009_1
  E025_1 --> E010_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM002` | `after` | `E022.1` | `E009.1` |

No additional explicit timing relation this round.

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC002` | `ends_together` | `E006.2` | `E006.3` | `E010.1` | `E010.1` |

## Assets and Presentation Breakdown

The generator, circulation pump and coolant pipe each use their own appearance; the medical car binds its own car sprite through its Item-A. The vehicle Type only provides a generic fallback and does not draw the tractor and the medical car with the same type appearance. The burn medicine shows an available or consumed badge exactly according to consumed.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A024` | `backup_power` | backup generator | `Assets/objects/Ark/rail_generator.json` |
| `A025` | `coolant_pipe` | cracked coolant pipe | `Assets/objects/Ark/rail_pipe.json` |
| `A027` | `circulation_pump` | independent circulation pump | `Assets/objects/Ark/rail_pump.json` |
| `A029` | `burn_medicine` | burn medicine | `Assets/objects/Ark/rail_medicine.json` |
| `A030` | `rail_cars` | couplable vehicle category; each vehicle's specific appearance is overridden by its own Item-A | `Assets/objects/Ark/rail_vehicle.json` |
| `A031` | `medical_car` | independent medical car | `Assets/objects/Ark/rail_medical_car.json` |
