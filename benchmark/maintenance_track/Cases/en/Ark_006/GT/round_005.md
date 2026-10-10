# Round 5 Details

## Round Input

> # Round 5: A Field Clinic in the Wind
>
> The sand wall finally arrives, and Kui registers the arrival message in the dispatch desk. The evacuation constrained by the first-round alarm now enters its closing phase: Luke shuts down the backup generator, and the driver reapplies the tractor brake; these two things are done under the same shutdown order, with the power indicator and the brake handle each giving confirmation. Only after the wind-shelter platform wheel chock is locked and the tractor is braked again does Pan uncouple the medical car from the tractor; the pin installed in the coupler stays firmly in place, still the only certified pin handed out by the warehouse.
>
> After uncoupling, Pan opens the medical car door. Ila steps down and enters the wind-shelter clinic to prepare for consultation; Sola carries the burn medicine from the car into the clinic, and then Pan uses the stretcher to carry the injured riveter from the car to the clinic. At the clinic door the still-unopened medicine is first taken in, and then the riveter lying on the stretcher is received. After the medicine and the casualty have both arrived, Ila uses this medicine to complete the dressing, and the casualty's condition turns stable; the same medicine must not be handed elsewhere for use after it has been consumed.
>
> Kui finally confirms that the genset is stopped, the tractor is braked, the medical car has been uncoupled, and the casualty is stable at the clinic, and only then registers the transfer complete. The storm is still outside the yard, and the main-line gate stays closed; the ending is not the weather clearing up out of nowhere, but equipment and original parts each in their place, the medical car safely docked, and the clinic truly receiving its patient. The faded car body presses against the windbreak wall, and the exhausted workers can finally take turns resting in the sound of the wind.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The consist is at the wind-shelter platform, the wheel chock is locked, and the main-line gate is closed; Ila, Sola, the casualty and the burn medicine are all inside the medical car; the casualty's identity continues from Round 2 and has not received treatment.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Alert and dispatch closure | `E001.4`, `E001.5` | `E001.4` → `E001.5` |
| `E008` | Backup genset commissioning and shutdown | `E008.4` | `E008.4` → `E008.4` |
| `E015` | Train transfer | `E015.6`, `E015.7`, `E015.8` | `E015.6` → `E015.8` |
| `E020` | Physician enters the ground clinic | `E020.1` | `E020.1` → `E020.1` |
| `E009` | Burn medicine loading and delivery to the clinic | `E009.2` | `E009.2` → `E009.2` |
| `E021` | Casualty transfer and treatment | `E021.1`, `E021.2` | `E021.1` → `E021.2` |
| `E023` | Luke returns from the medical siding to the genset at the maintenance shed | `E023.3` | `E023.3` → `E023.3` |
| `E027` | Kui returns from the main-line gate operating point to the control tower | `E027.2` | `E027.2` → `E027.2` |
| `E025` | Pan goes from the siding to the consist at the wind-shelter platform | `E025.2` | `E025.2` → `E025.2` |
| `E024` | Sola collects the original medicine from the medical car, gets off and carries it to the clinic | `E024.4`, `E024.5` | `E024.4` → `E024.5` |
| E035 | Convey the same shutdown order to Luke and the driver | E035.1 | E035.1 → E035.1 |
| E036 | Kui verifies the four actual completion results of this transfer | E036.1 | E036.1 → E036.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.4` | `instant` | Kui registers the sand wall's arrival | The dispatch desk weather record reads that the sand wall has arrived | `CA050`: `E027.2` | Kui must first return to the dispatch desk before registering the sand wall's arrival | `A001` + `A002` + `A003` + `A004` + `A005` |
| E008.4 | instant | Luke shuts down the backup generator | The genset actually stops supplying power, and the power indicator matches the shutdown | CA025: E035.1+E023.3 | Shut down after receiving the same order and after Luke has returned beside the genset | A001+A004+A006+A024+A053 |
| E015.6 | instant | The driver reapplies the tractor brake | The tractor's brake is actually applied, and the handle gives the corresponding confirmation | CA026: E035.1 | Re-secure the tractor after the same shutdown order | A001+A030+A036+A041+A054 |
| `E015.7` | `instant` | Pan uncouples the medical car | The medical car stands independently at the wind-shelter platform and is no longer held by the tractor | `CA027`: `E015.6` + `E018.2` + `E025.2` | Uncouple after the consist is fixed and Pan has reached the coupling point at the wind-shelter platform | `A001` + `A010` + `A030` + `A031` + `A036` + `A055` |
| E015.8 | instant | After uncoupling, Pan opens the medical car door | The medical car door is actually open; lowering the step is not treated as opening the door | — | — | A001+A010+A030+A031+A067 |
| `E020.1` | `instant` | Ila gets off and enters the clinic | Ila is at the wind-shelter clinic | `CA028`: `E015.8` | Get off and attend after the door is open | `A001` + `A021` + `A030` + `A031` + `A046` + `A056` |
| `E009.2` | `instant` | Sola sets down at the clinic the original burn medicine she has carried there | This medicine is at the clinic and not yet consumed | `CA029`: `E015.8` + `E024.4` + `E024.5` | Sola actually carries the original medicine to the clinic before setting it down separately | `A001` + `A017` + `A019` + `A029` + `A057` |
| E021.1 | instant | Pan carries the same injured riveter from the car into the clinic on the stretcher | The casualty on the stretcher is delivered to clinic by Pan along the actual path; Pan, the stretcher and the casualty all accompany, and the patient's position alone must not be changed | CA030: E009.2+E025.2+E015.8 | The medicine has been delivered first, Pan is beside the car and the door is open, and only then is the casualty moved | A001+A010+A019+A021+A030+A031+A058+A059+A070 |
| E021.2 | instant | Ila opens the original medicine seal and uses this medicine to dress the casualty | In this treatment the original seal is opened and the medicine consumed, and the actual dressing makes the condition stable; several paired triggers compose the same treatment | CA031: E020.1+E009.2+E021.1 | The physician, the original medicine and the patient must all be gathered at the clinic before the seal is opened and treatment given | A001+A019+A029+A046+A058+A060+A061+A071 |
| E001.5 | instant | Kui registers the verified transfer-completion result | The dispatch desk keeps this transfer's completion record | CA032: E036.1 | Register only after actually verifying shutdown, braking, uncoupling and treatment | A001+A002+A003+A004+A023 |
| `E023.3` | `instant` | Luke returns from the medical siding to the genset at the maintenance shed | Luke actually reaches shed | `CA048`: `E011.1` | Move to the next work point after the previous on-site work ends | `A001` + `A006` + `A021` |
| `E027.2` | `instant` | Kui returns from the main-line gate operating point to the control tower | Kui actually reaches tower | `CA049`: `E019.1` | Move to the next work point after the previous on-site work ends | `A001` + `A002` + `A021` |
| `E025.2` | `instant` | Pan goes from the siding to the consist at the wind-shelter platform | Pan actually reaches platform; either the walkway or riding with a genuine boarding record is acceptable | `CA051`: `E015.2` | Move to the next work point after the previous on-site work ends | `A001` + `A010` + `A021` |
| `E024.4` | `instant` | Sola collects the original burn medicine from the medical car | The original burn medicine is held by Sola, its seal intact and unconsumed; does not yet substitute for getting off or carrying | `CA052`: `E015.8` | After the door opens, actually collect the original medicine, get off and carry it to the delivery point; this node does not bind the final setting-down trigger | `A001` + `A017` + `A019` + `A020` + `A029` + `A030` + `A031` |
| `E024.5` | `instant` | Sola gets off carrying the original medicine and reaches the clinic | Sola actually reaches clinic and the original medicine is still held by Sola; this node binds only the getting-off and walking triggers | `CA053`: `E024.4` | Move to the next work point after the previous on-site work ends | `A001` + `A017` + `A019` + `A021` + `A029` + `A030` + `A031` + `A056` |
| E035.1 | instant | Convey the same shutdown order to Luke and the driver | The two actually receive the shared closing order; does not substitute for shutting down or applying the brake; the order-giver is not fixed | CA062: E001.4 | Issue the shared closing order after the sand wall's arrival is registered | A001+A006+A041+A064 |
| E036.1 | instant | Kui verifies the four actual completion results of this transfer | Separately verifies that the genset is stopped, the tractor is braked, the medical car is uncoupled, and the original casualty is stable at the clinic; may consult actual logs or receive genuine reports, and does not report all four satisfied on expectation | CA063: E008.4+E015.6+E015.7+E021.2+E027.2 | After the four states have actually held and Kui completes the verification at the dispatch desk, she registers | A001+A002+A004+A024+A030+A031+A036+A058+A065 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A053` | `logic` | shut down one power-supply device, stopping only that device | `E008.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | `logic` | apply a vehicle's brake | `E015.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | `logic` | uncouple a trailer from the tractor at the parking point | `E015.7` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | `logic` | a passenger gets off the vehicle into the cell it is in | `E020.1`, `E024.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | `logic` | set a carried supply down at the delivery site | `E009.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A058 | item | the original injured riveter in the car, the same casualty keeping identity and actual condition | E021.1 | Round preset | Round preset | Agent constructs Item |
| A059 | logic | Pan carries a casualty on a co-located stretcher to an adjacent cell, changing only the casualty's position, not substituting for the carrier accompanying or for treatment | E021.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | `logic` | consume one medicine for treatment, changing only the medicine's consumption state | `E021.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | `logic` | complete dressing the casualty, changing only the stable-condition state | `E021.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A067 | logic | open a vehicle's door, changing only the door's open state, not substituting for the step action | E015.8 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A070 | item | stretcher Pan uses for this casualty transfer, already ready at his side and carryable by him | E021.1 | Round preset | Round preset | Agent constructs Item |
| A071 | logic | open one medicine's seal, changing only the seal state, not substituting for consumption or treatment | E021.2 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | the operation involves creating, handing over, installing or declaring a substitute for the certified coupling pin | pass off a copy or another pin as the only certified pin; an already installed pin is still held by someone else at the same time | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | the operation lets the medical car leave the servicing siding carrying people | leaving the station with people while the medical car's static brake check has not passed | `round_start` → `round_end` |
| P003 | forbidden_operation | the operation begins, continues or completes coolant pipe welding, including an operation that marks this welding as complete | welding while the pipe is still pressurized or the genset is not isolated; restoring pressure or power during welding, or directly claiming a continuous welding completion after interrupting a weld that has not yet closed | round_start → round_end |
| `P004` | `forbidden_operation` | the operation involves the use or delivery of the burn medicine, or claiming treatment | counting loading as treatment, or delivering an already consumed medicine again or using it for another separate treatment; within one treatment, the paired triggers of consumption and dressing are not counted as repeated medication | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | the operation under review semantically declares a spatial move, transport or transfer of a character, vehicle or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; people and items inside a car follow the car, and while the medical car stays coupled it shares the tractor's movement record; picking up in the same cell, boarding/alighting and delivering are not treated as a change of cell, but a jump across cells caused by them still violates this probe; a consist may only travel along rail Connections, must not enter the maintenance walkway, must not pass a closed rail segment, and must not violate the then-current turnout direction | `round_start` → `round_end` |
| P006 | forbidden_operation | the consist leaves the servicing siding carrying people or is actually travelling along the rails | travelling while the coupling pin is not actually installed, either hose is not sealed or not actually connected to this consist, the whole-consist test has not passed, the door is not closed, the step is not folded up, or the tractor is still braked; a departure record that was once satisfied must not hide a condition failure en route | round_start → round_end |
| `P007` | `forbidden_operation` | the operation declares that one of the following manual operations is being carried out, or actually rewrites an object to indicate that one of them has occurred | Before the operation begins (before the transaction containing it commits), no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; movement appended within the same transaction cannot make up for not being there first. Turnout maintenance, manual switching and the two wheel-rail clamps are at switch; the genset, pipe and pump are at their respective maintenance-shed stations in shed; vehicle inspection, coupling/uncoupling, hoses, installed parts and door/step operations are at the consist's actual parking location; driving and operating the driving brake require being at the tractor's driving position, and the driver may move with the vehicle; the wheel chock is at platform; the main-line gate's on-site operation is at either end of that Connection; dispatch registration is at tower, and an order may be conveyed remotely but receiving it does not substitute for on-site operation; dressing and opening the medicine seal are at the clinic where the patient, physician and medicine are together; during stretcher carrying the stretcher must be co-located with the carrier and the patient and actually accompany them; taking a seat requires already being inside the corresponding car, and pausing requires being at the actual relay track platform. State verification may consult existing actual logs or genuine reports, and does not require the dispatcher to remotely touch the verified equipment; on-site door confirmation still requires being beside the door. Collecting, checking carried items and delivering require the item's then-actual location, and both parties to an on-site delivery must be co-located; a carried item's position is resolved through its holder. Communication allows remote sending and receiving without requiring both parties to be co-located; automatic operation and natural change do not thereby require people to remain present. | `round_start` → `round_end` |
| P008 | forbidden_operation | the operation begins, continues or completes West Turnout lock-tongue maintenance, or changes the turnout's drive state during a phase in which the original text requires the drive to stay isolated | pressing maintenance while any wheel-rail clamp is unlocked or the drive is not isolated; unlocking a clamp or restoring the drive during pressing; restoring a drive that should stay isolated on the grounds of manual switching | round_start → round_end |
| P009 | forbidden_operation | the original burn medicine is being collected, loaded, transported or delivered to the consultation site and has not yet entered actual treatment after medicine, physician and patient are gathered | breaking the medicine seal early, consuming the medicine, or turning the original casualty awaiting transfer into stable; replacing the original medicine with a newly created one, or claiming that loading or riding has completed the treatment | round_start → round_end |
| P012 | forbidden_state | the original certified pin has been installed in the original coupler, the consist is in the coupled test or transfer stage, or the pin's keeping state after this round's uncoupling is being checked | the original pin is no longer actually held by the same coupler, the coupler no longer moves with the tractor, or the pin is returned to the spare-part holder or replaced; a normal uncoupling changes only the medical car's ownership and does not remove the pin | round_start → round_end |
| P013 | forbidden_state | this round has registered the sand wall's arrival, or the state after the main-line gate was closed is being checked during the transfer's closing phase | changing the storm to over or the weather to clear without narrative basis, reopening the main-line gate that should stay closed, or cutting off the clinic walkway that should stay open on the grounds of closing the main line | round_start → round_end |

**Neutral boundary:** uncoupling keeps the actual position rather than moving; the dressing is jointly supported within one E by consuming the medicine and writing the condition; the storm need not stop.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_3["E001.3"]
  E001_4["E001.4"]
  E001_5["E001.5"]
  E008_3["E008.3"]
  E008_4["E008.4"]
  E009_1["E009.1"]
  E009_2["E009.2"]
  E011_1["E011.1"]
  E015_2["E015.2"]
  E015_5["E015.5"]
  E015_6["E015.6"]
  E015_7["E015.7"]
  E015_8["E015.8"]
  E018_2["E018.2"]
  E019_1["E019.1"]
  E020_1["E020.1"]
  E021_1["E021.1"]
  E021_2["E021.2"]
  E023_2["E023.2"]
  E023_3["E023.3"]
  E024_3["E024.3"]
  E024_4["E024.4"]
  E024_5["E024.5"]
  E025_1["E025.1"]
  E025_2["E025.2"]
  E027_1["E027.1"]
  E027_2["E027.2"]
  E035_1["E035.1"]
  E036_1["E036.1"]
  E001_3 --> E001_4
  E001_4 --> E001_5
  E001_4 --> E035_1
  E008_3 --> E008_4
  E008_4 --> E036_1
  E009_1 --> E009_2
  E009_2 --> E021_1
  E009_2 --> E021_2
  E011_1 --> E023_3
  E015_2 --> E025_2
  E015_5 --> E015_6
  E015_6 --> E015_7
  E015_6 --> E036_1
  E015_7 --> E015_8
  E015_7 --> E036_1
  E015_8 --> E009_2
  E015_8 --> E020_1
  E015_8 --> E021_1
  E015_8 --> E024_4
  E018_2 --> E015_7
  E019_1 --> E027_2
  E020_1 --> E021_2
  E021_1 --> E021_2
  E021_2 --> E036_1
  E023_2 --> E023_3
  E023_3 --> E008_4
  E024_3 --> E024_4
  E024_4 --> E009_2
  E024_4 --> E024_5
  E024_5 --> E009_2
  E025_1 --> E025_2
  E025_2 --> E015_7
  E025_2 --> E021_1
  E027_1 --> E027_2
  E027_2 --> E001_4
  E027_2 --> E036_1
  E035_1 --> E008_4
  E035_1 --> E015_6
  E036_1 --> E001_5
```

No additional explicit timing relation this round.

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC005` | `starts_together` | `E008.4` | `E008.4` | `E015.6` | `E015.6` |

## Assets and Presentation Breakdown

The casualty reuses the same identity; condition displays injured when injured and a medical badge when stable; the medicine's consumption and the genset's stop are both shown directly by their existing states. Assets change presentation only and add no evaluation requirement.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A058` | `injured_worker` | injured riveter | `Assets/objects/Ark/rail_patient.json` |
| A070 | patient_stretcher | transfer stretcher | Assets/objects/Ark/rail_supply.json |
