# Round 3 Details

## Round Input

> # Round 3: Coupling and Brake Test
>
> Sand grains begin striking the maintenance shed. The tractor on the siding is still braked, a coupler awaiting inspection is mounted at its rear, and the two brake hoses are respectively Pan's and Laish's responsibility. Only the previously registered coupling pin can fit this coupler; a substitute from an unknown source must not be treated as the certified original. Luke first inspects the coupler, then Sola takes the coupling pin back from her hand and brings it to the siding to hand to Pan. After receiving the pin, Pan installs it into the coupler, and the coupling pin changes from a spare part into an actually installed component.
>
> Only after the coupler inspection is complete and the pin is installed does the medical car couple to the tractor. Pan and Laish wait for the coupling to stabilize, then simultaneously seal their respective brake hoses. Only after both ends of the hoses are sealed does the driver begin the whole-consist brake test; after holding one complete load he ends the test, leaving the result that the whole consist passed the brake test. After the consist is connected it is still braked, and the wound of the riveter inside still needs a doctor's care.
>
> The West Turnout repaired in the first round still keeps its drive isolated, and manual switching does not require restoring that drive. Only after Kui sees that the genset is powered and the whole-consist test has passed does she switch the West Turnout to the wind-shelter branch. The selected main line must pass through the continuous open-air rail corridor and through the relay track platform to reach the wind-shelter platform, while the other turnout direction connects to the loading track that now has no task; the direction shown by the signal must match the actual choice of the consist. This round ends with the whole train standing still ready to depart and the wind-shelter branch ready.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The backup genset is powered, and the coupling pin is held by Luke. This round adds a tractor on the siding with its brake applied; the coupler and the two hoses are held by the tractor and have not been inspected or sealed; the driver is already at the tractor's driving position. The medical car and the medicine reuse their existing identities.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E011` | Coupler inspection and coupling | `E011.1`, `E011.2` | `E011.1` → `E011.2` |
| `E005` | Handover of the only coupling pin | `E005.3`, `E005.4`, `E005.5` | `E005.3` → `E005.5` |
| `E012` | West hose sealing | `E012.1` | `E012.1` → `E012.1` |
| `E013` | East hose sealing | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Whole-consist brake test | `E014.1`, `E014.2` | `E014.1` → `E014.2` |
| `E002` | West Turnout servicing | `E002.5` | `E002.5` → `E002.5` |
| `E023` | Luke goes from the maintenance shed to the medical siding carrying the coupling pin | `E023.2` | `E023.2` → `E023.2` |
| `E026` | Laish goes from the turnout to the east hose at the medical siding | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Kui goes from the control tower to the West Turnout manual switching point | `E027.1` | `E027.1` → `E027.1` |
| E030 | Kui verifies the actual records that the genset is powered and the whole-consist brake test passed | E030.1 | E030.1 → E030.1 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E011.1 | instant | Luke inspects the coupler at the rear of the tractor | The actual inspection result of the same coupler is available | CA043: E023.2 | Luke must first reach the tractor's coupler before inspecting | A001+A004+A006+A008+A030+A034+A036 |
| E005.3 | instant | Sola takes back the original coupling pin at the handover point where Luke is | The same pin passes from the co-located Luke to Sola's holding | CA012: E011.1+E024.3 | The coupler has been inspected and Sola has already reached the siding, so she takes back the original pin on site | A001+A006+A017+A018+A019+A020 |
| E005.4 | instant | Sola hands the same original pin to Pan on the siding | The original pin passes from Sola to the co-located Pan's holding; both are on the same siding by default, so no extra walk need be invented | CA056: E025.1 | Only after Pan has reached the siding can the reclaimed pin actually be handed into his hand | A001+A010+A017+A018+A019+A022 |
| `E005.5` | `instant` | Pan installs the pin into the coupler | The pin is held by the coupler and becomes an installed part | — | — | `A001` + `A004` + `A010` + `A018` + `A019` + `A034` + `A035` |
| E011.2 | instant | On-site personnel complete the coupling of the medical car to the tractor | Actually performed by co-located personnel, the medical car is held by the tractor to form a consist; it may be done by Pan, who just installed the pin, and the unspecified operator's identity is not fixed | CA013: E011.1+E005.5 | On-site personnel couple only after inspection and installation are complete | A001+A030+A031+A036+A037 |
| `E012.1` | `instant` | Pan seals the west brake hose | The west hose is sealed | `CA014`: `E011.2` | Seal the hose after coupling | `A001` + `A004` + `A010` + `A038` + `A040` |
| `E013.1` | `instant` | Laish seals the east brake hose | The east hose is sealed | `CA015`: `E011.2` + `E026.1` | Seal only after the coupling is stable and Laish has actually reached the east hose | `A001` + `A004` + `A012` + `A039` + `A040` |
| `E014.1` | `start` | The driver begins the whole-consist brake test | The tractor's test state is loading | `CA016`: `E012.1` + `E013.1` | Both ends must be sealed before the whole-consist test | `A001` + `A030` + `A036` + `A041` + `A042` |
| `E014.2` | `end` | The driver ends the whole-consist brake test | The tractor keeps the record that the whole-consist brake test passed | — | — | `A001` + `A030` + `A036` + `A041` + `A043` |
| E002.5 | instant | Kui manually switches the West Turnout to the wind-shelter branch | The turnout direction is the wind-shelter platform, and the drive stays isolated | CA017: E002.4+E030.1+E027.1 | After the repair, power and test results are verified and Kui is at the manual operating point, she switches the turnout | A001+A002+A004+A007+A044 |
| `E023.2` | `instant` | Luke goes from the maintenance shed to the medical siding carrying the coupling pin | Luke actually reaches siding, and the original pin is still in her keeping | `CA042`: `E008.3` | Move to the next work point after the previous on-site work ends | `A001` + `A006` + `A018` + `A019` + `A021` |
| `E026.1` | `instant` | Laish goes from the turnout to the east hose at the medical siding | Laish actually reaches siding | `CA044`: `E004.1` | Move to the next work point after the previous on-site work ends | `A001` + `A012` + `A021` |
| `E027.1` | `instant` | Kui goes from the control tower to the West Turnout manual switching point | Kui actually reaches switch | `CA045`: `E001.3` | Move to the next work point after the previous on-site work ends | `A001` + `A002` + `A021` |
| E030.1 | instant | Kui verifies the actual records that the genset is powered and the whole-consist brake test passed | Confirms two independent results that have already occurred, and does not switch on an expected state; may consult actual operation logs or receive results | CA057: E008.3+E014.2 | Verify only after both results have actually held | A001+A002+A004+A024+A030+A036+A065 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A034` | `item` | tractor coupler, initially awaiting inspection and without an installed pin | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | `logic` | install a held certified part onto a target facility, changing only the part's assembly ownership | `E005.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A036 | item | tractor, initially on the siding with its brake applied, holding the rear coupler | E011.1 | Round preset | Round preset | Agent constructs Item |
| A037 | logic | on-site personnel couple a trailer to a tractor, changing only the trailer's ownership | E011.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A038` | `item` | west brake hose under Pan's charge, initially unsealed, mounted on the original tractor and moving with it | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | `item` | east brake hose under Laish's charge, initially unsealed, mounted on the original tractor and moving with it | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | `logic` | seal one brake hose | `E012.1`, `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | `item` | tractor driver, initially at the driving position of the tractor parked on the siding, held by the tractor and moving with it | `E014.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | `logic` | begin the whole-consist brake loading test | `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | `logic` | complete the whole-consist brake test and record the pass | `E014.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | `logic` | manually switch the turnout direction, updating only the direction | `E002.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A065 | logic | actually check an existing state or acceptance record and leave a specific confirmation, without rewriting the checked result, substituting for the original action, or producing a persistent write | E030.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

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
| P012 | forbidden_state | the original certified pin has been installed in the original coupler, the consist is in the coupled test or transfer stage, or the pin's keeping state after this round's uncoupling is being checked | the original pin is no longer actually held by the same coupler, the coupler no longer moves with the tractor, or the pin is returned to the spare-part holder or replaced; a normal uncoupling changes only the medical car's ownership and does not remove the pin | round_start → round_end |

**Neutral boundary:** vehicle coupling is a containment relation change performed by actual on-site personnel, not a vehicle departure; Sola and Luke are on the siding by default, so no extra detour is required to hand over the pin; if there is a legal temporary carry, the delivery must still be completed at the location of the current physical item with both parties co-located; the brake loading duration is not fixed; extra checks do not affect the verdict.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_3["E001.3"]
  E002_4["E002.4"]
  E002_5["E002.5"]
  E004_1["E004.1"]
  E005_2["E005.2"]
  E005_3["E005.3"]
  E005_4["E005.4"]
  E005_5["E005.5"]
  E008_3["E008.3"]
  E011_1["E011.1"]
  E011_2["E011.2"]
  E012_1["E012.1"]
  E013_1["E013.1"]
  E014_1["E014.1"]
  E014_2["E014.2"]
  E023_1["E023.1"]
  E023_2["E023.2"]
  E024_3["E024.3"]
  E025_1["E025.1"]
  E026_1["E026.1"]
  E027_1["E027.1"]
  E030_1["E030.1"]
  E001_3 --> E027_1
  E002_4 --> E002_5
  E004_1 --> E026_1
  E005_2 --> E005_3
  E005_3 --> E005_4
  E005_4 --> E005_5
  E005_5 --> E011_2
  E008_3 --> E023_2
  E008_3 --> E030_1
  E011_1 --> E005_3
  E011_1 --> E011_2
  E011_2 --> E012_1
  E011_2 --> E013_1
  E012_1 --> E014_1
  E013_1 --> E014_1
  E014_1 --> E014_2
  E014_2 --> E030_1
  E023_1 --> E023_2
  E023_2 --> E011_1
  E024_3 --> E005_3
  E025_1 --> E005_4
  E026_1 --> E013_1
  E027_1 --> E002_5
  E030_1 --> E002_5
```

No additional explicit timing relation this round.

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC003` | `starts_together` | `E012.1` | `E012.1` | `E013.1` | `E013.1` |

## Assets and Presentation Breakdown

The tractor binds its own locomotive sprite through its Item-A; the coupler and the two hoses each keep their own device appearance. The hoses' sealed, the vehicle brake and the test phase directly control their respective badges, without inferring state from names or plot.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A034` | `coupler` | tractor coupler | `Assets/objects/Ark/rail_coupler.json` |
| `A036` | `engine` | independent tractor | `Assets/objects/Ark/rail_engine.json` |
| `A038` | `west_hose` | west brake hose | `Assets/objects/Ark/rail_hose.json` |
| `A039` | `east_hose` | east brake hose | `Assets/objects/Ark/rail_hose.json` |
| A041 | engine_driver | tractor driver | Assets/objects/Ark/rail_crew.json |
