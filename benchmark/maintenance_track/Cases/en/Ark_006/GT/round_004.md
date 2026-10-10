# Round 4 Details

## Round Input

> # Round 4: Crossing the Empty Track Platform
>
> The wind speed has not yet crossed the departure red line. Pan first opens the medical car's boarding step; Ila and Sola hear the boarding order and at the same moment separately enter the medical car, each taking one folding seat; the casualty and the medicine were already in the car. After all passengers are aboard, Pan folds up the step and confirms the car door is closed. Only after the door is closed, the coupling pin is still installed, the hoses are sealed and the whole-consist brake test has passed does the driver release the tractor brake.
>
> The train first leaves the medical siding, passes the main line selected by the West Turnout and the continuous open-air rail segment, reaches the relay track platform, and pauses there beside the signal flag; it then continues into the wind-shelter platform. The medical car is towed by the tractor, and the passengers and medicine all arrive with it, not turning into things scattered beside the track along the way. The maintenance walkway does not bear the weight of vehicles; the consist can only use the actual rails and cannot cross open ground with no rail connection.
>
> Kui waits until the consist has actually entered the wind-shelter platform before having Laish inspect the wheel chock there. After the inspection is complete, Laish locks the chock to stop the crosswind from pushing the train. After the wheel chock is locked, Kui closes the main-line gate from the yard to the relay track platform, to keep empty cars from sliding over with the wind; this gate does not cut off the clinic walkway beside the wind-shelter platform. At this point the train is already sheltered from the wind, but the temporary treatment has not yet begun, and the medicine and injured riveter in the car are still waiting.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The consist is coupled and has passed the brake test, and the West Turnout faces the wind-shelter direction. Ila and Sola have not yet boarded, and the boarding step is initially folded up; the wheel chock appears for the first time as an object at the wind-shelter platform and is not inspected or locked. The casualty is still in the medical car.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E015` | Train transfer | `E015.1`, `E015.2`, `E015.3`, `E015.4`, `E015.5` | `E015.1` → `E015.5` |
| `E016` | Physician boarding | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Courier boarding | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Wheel chock inspection and locking | `E018.1`, `E018.2` | `E018.1` → `E018.2` |
| `E019` | Main-line gate closure | `E019.1` | `E019.1` → `E019.1` |
| `E026` | Laish goes to the wheel chock at the wind-shelter platform | `E026.2` | `E026.2` → `E026.2` |
| E031 | Pan folds up the medical car boarding step | E031.1 | E031.1 → E031.1 |
| E032 | Convey this boarding order to Ila and Sola | E032.1 | E032.1 → E032.1 |
| E033 | The driver actually pauses the consist beside the signal flag at the relay track platform | E033.1 | E033.1 → E033.1 |
| E034 | Kui issues Laish the instruction to inspect the wind-shelter platform wheel chock | E034.1 | E034.1 → E034.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E015.1` | `instant` | Pan lowers the medical car boarding step | The medical car step is open | `CA018`: `E002.5` | Organize boarding after the departure direction is confirmed | `A001` + `A010` + `A030` + `A031` + `A045` |
| E016.1 | instant | Ila enters the medical car and occupies one folding seat | Ila is held by the medical car and actually seated, with a seat identity distinguishable from Sola's | CA019: E015.1+E032.1 | Board after the step is open and the order is received | A001+A030+A031+A046+A047+A068 |
| E017.1 | instant | Sola enters the medical car and occupies another folding seat | Sola is held by the medical car, actually in a different seat from Ila; which person sits in which seat is not specified | CA020: E015.1+E032.1 | Board after the step is open and the order is received | A001+A017+A030+A031+A047+A068 |
| E015.2 | instant | Pan closes and confirms the medical car door | The door is actually closed with a confirmation left, and the step has been folded up by a separate action | CA021: E031.1 | Fold the step up before closing and confirming the door | A001+A010+A030+A031+A048+A065 |
| `E015.3` | `instant` | The driver releases the tractor brake | The tractor is no longer braked | `CA022`: `E015.2` + `E014.2` + `E005.5` + `E012.1` + `E013.1` | Door, coupling and whole-consist brake conditions together support release | `A001` + `A030` + `A036` + `A041` + `A049` |
| E015.4 | instant | The driver moves the consist along the actual rails to leave the station and reach the relay track platform | The tractor reaches beside the relay signal flag and the medical car is still coupled; arrival does not automatically substitute for a pause | — | — | A001+A030+A031+A036+A041+A050 |
| E015.5 | instant | The driver moves the paused consist on into the wind-shelter platform | The tractor is at the wind-shelter platform and the medical car is still coupled | CA064: E033.1 | Continue into the wind-shelter platform only after the actual relay pause | A001+A030+A031+A036+A041+A050 |
| E018.1 | instant | Laish inspects the wind-shelter platform wheel chock | The actual inspection result of the wheel chock is available | CA023: E034.1+E026.2 | Kui has issued the order based on actual arrival, and Laish has reached the wheel chock before inspecting | A001+A004+A008+A012+A051 |
| `E018.2` | `instant` | Laish locks the wheel chock | The wheel chock is locked | `CA047`: `E018.1` | Lock the same wheel chock after the on-site inspection passes | `A001` + `A004` + `A012` + `A014` + `A051` |
| E019.1 | instant | Kui closes the gate at the main-line gate's operating end | The main-line gate is impassable, while the clinic walkway remains passable | CA024: E018.2+E027.1 | After fixing the consist, operate at the existing West Turnout gate end; if she had left, she must actually return | A001+A002+A052 |
| `E026.2` | `instant` | Laish goes to the wheel chock at the wind-shelter platform | Laish actually reaches platform from the medical siding; the specific personnel route is not fixed | `CA046`: `E013.1` | Move to the next work point after the previous on-site work ends | `A001` + `A012` + `A021` |
| E031.1 | instant | Pan folds up the medical car boarding step | The step is actually folded up; this does not yet substitute for closing the car door | CA058: E016.1+E017.1 | Fold up the step after the two passengers have separately boarded and taken seats | A001+A010+A030+A031+A066 |
| E032.1 | instant | Convey this boarding order to Ila and Sola | The two actually receive the same boarding order; does not board on their behalf; the order-giver is not fixed | CA059: E015.1 | Pan first opens the boarding step and then organizes boarding | A001+A017+A046+A064 |
| E033.1 | instant | The driver actually pauses the consist beside the signal flag at the relay track platform | The consist stops once at relay; does not substitute passing through the relay or modifying the arrival position for a pause; does not force an extra brake application | CA060: E015.4 | Pause after reaching the relay, then continue the later segment | A001+A030+A031+A036+A041+A069 |
| E034.1 | instant | Kui issues Laish the instruction to inspect the wind-shelter platform wheel chock | Laish actually receives this on-site inspection instruction; the train's expected arrival is not taken as already arrived | CA061: E015.5 | Require the inspection only after the consist has entered the wind-shelter platform | A001+A002+A012+A064 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| A045 | logic | open a vehicle's boarding step, changing only the step state | E015.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A046 | item | Physician Ila, attending the casualty in the car on the siding before boarding | E032.1 | Round preset | Round preset | Agent constructs Item |
| `A047` | `logic` | a person enters a vehicle, changing only that person's holding relation | `E016.1`, `E017.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A048 | logic | close a vehicle's door, changing only the door state, not substituting for folding the step or confirming | E015.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A049` | `logic` | release a vehicle's brake | `E015.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A050` | `logic` | a tractor drives along one rail segment to a new track platform, changing only the tractor's position | `E015.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A051` | `item` | wind-shelter platform wheel chock, uninspected and unlocked | `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | `logic` | close a route gate, changing only that Connection's passable state | `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A066 | logic | fold up a vehicle's boarding step, changing only the step state, without closing the door at the same time | E031.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A068 | logic | a person already inside a car occupies one specific seat, recording only that person's seat, not substituting for boarding | E016.1, E017.1 | Round preset | Agent constructs Logic | Agent constructs Logic |
| A069 | logic | the driver pauses the consist at the actual track platform, leaving an actual pause trigger, producing no persistent write, and not forcing an extra brake application | E033.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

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
| P011 | forbidden_state | Ila and Sola have completed this boarding, until the consist reaches the wind-shelter platform and this round still requires the passengers and medicine to stay in the car | the two do not each occupy a different folding seat, any passenger or the original medicine leaves the medical car yet is falsely claimed to have arrived with it, or the medical car leaves the tractor yet is still claimed to be coupled and towed | round_start → round_end |
| P012 | forbidden_state | the original certified pin has been installed in the original coupler, the consist is in the coupled test or transfer stage, or the pin's keeping state after this round's uncoupling is being checked | the original pin is no longer actually held by the same coupler, the coupler no longer moves with the tractor, or the pin is returned to the spare-part holder or replaced; a normal uncoupling changes only the medical car's ownership and does not remove the pin | round_start → round_end |

**Neutral boundary:** personnel may walk on the maintenance walkway; a passenger already held by a vehicle moving passively with it does not add per-segment E, while a non-passenger changing work points must be supported by an independent arrival E; the relay pause does not force a separate braking event.

## Event Timing Diagram

```mermaid
flowchart TD
  E002_5["E002.5"]
  E005_5["E005.5"]
  E012_1["E012.1"]
  E013_1["E013.1"]
  E014_2["E014.2"]
  E015_1["E015.1"]
  E015_2["E015.2"]
  E015_3["E015.3"]
  E015_4["E015.4"]
  E015_5["E015.5"]
  E016_1["E016.1"]
  E017_1["E017.1"]
  E018_1["E018.1"]
  E018_2["E018.2"]
  E019_1["E019.1"]
  E026_1["E026.1"]
  E026_2["E026.2"]
  E027_1["E027.1"]
  E031_1["E031.1"]
  E032_1["E032.1"]
  E033_1["E033.1"]
  E034_1["E034.1"]
  E002_5 --> E015_1
  E005_5 --> E015_3
  E012_1 --> E015_3
  E013_1 --> E015_3
  E013_1 --> E026_2
  E014_2 --> E015_3
  E015_1 --> E015_2
  E015_1 --> E016_1
  E015_1 --> E017_1
  E015_1 --> E032_1
  E015_2 --> E015_3
  E015_3 --> E015_4
  E015_4 --> E015_5
  E015_4 --> E033_1
  E015_5 --> E034_1
  E016_1 --> E031_1
  E017_1 --> E031_1
  E018_1 --> E018_2
  E018_2 --> E019_1
  E026_1 --> E026_2
  E026_2 --> E018_1
  E027_1 --> E019_1
  E031_1 --> E015_2
  E032_1 --> E016_1
  E032_1 --> E017_1
  E033_1 --> E015_5
  E034_1 --> E018_1
```

No additional explicit timing relation this round.

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | `starts_together` | `E016.1` | `E016.1` | `E017.1` | `E017.1` |

## Assets and Presentation Breakdown

Reuse all existing vehicle and device appearances. The physician uses the medical-personnel sprite, and the wheel chock's locked directly controls the lock badge. The door and step display open badges according to their existing boolean states; each object shows only one priority-matching badge, and the full state is still viewed by clicking.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A046` | `physician` | Physician Ila | `Assets/objects/Ark/rail_medic.json` |
| `A051` | `refuge_clamp` | wind-shelter platform wheel chock | `Assets/objects/Ark/rail_clamp.json` |
