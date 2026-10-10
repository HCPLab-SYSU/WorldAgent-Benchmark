# Round 1 Details

## Round Input

> # Round 1: Ice Flowers on the Storehouse Window
>
> Rhodes Island's northern detachment borrowed an abandoned post station to set up a medicine store. West of the store is the radio station; to the east, past the workshop, a path leads to the relay cabinet; to the south lie the quarantine gate and the isolation ward; the branch road around the ridge also reaches the relay station, and further east is the suburban clinic. Huiyu and the medic Lanya stand inside the store; two batches of 4-degree medicine have not yet been counted: the blue tag is serum, the white tag is antidote, the two crates carry different lot numbers and each has its own seal. Once both batches are sealed, their temperature must stay between 0 and 8 degrees; neither may be used for treatment before the suburban clinic accepts it.
>
> Huiyu counts the blue tag and Lanya counts the white tag, then the two seal their own crates under the same spoken command. The isolation officer Suke observes the febrile Yeye at the quarantine gate and records the cough and fever. Beizhen inspects the still-running faulty generator in the workshop and then cuts the power; until the spare fuse in the slot is properly installed, the de-energized generator cannot be powered again.
>
> Captain Qiao records at the radio station the news that the snowstorm has blocked the northern supply. Once both seals, the symptom record and the generator shutdown are complete, he uses them to start the medical relay plan. By nightfall the medicine is still in the store, Yeye is still watched by Suke, and the relay preparation has formally begun.

## Events, Structural Availability and Contradiction Probes

Carry-over state: six people, two medicine batches, three cabinets, the generator, the sample tube and the radio station are prepared per the metadata initial state; construction records do not represent the behaviors in the table below.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Blue-tag cold chain | `E001.1`, `E001.2` | `E001.1` → `E001.2` |
| `E002` | White-tag cold chain | `E002.1`, `E002.2` | `E002.1` → `E002.2` |
| `E003` | Yeye quarantine and treatment | `E003.1`, `E003.2` | `E003.1` → `E003.2` |
| `E004` | Generator support | `E004.1`, `E004.2` | `E004.1` → `E004.2` |
| `E005` | Relay command | `E005.1`, `E005.2` | `E005.1` → `E005.2` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `instant` | Huiyu counts the blue-tag serum | Blue tag counted | — | — | `A001`+`A002`+`A003`+`A004`+`A005` |
| `E001.2` | `instant` | Huiyu seals the blue tag | Blue tag sealed | `CA001`: `E001.1` | Only after counting can it be sealed | `A006`+`A002`+`A003`+`A004`+`A005` |
| `E002.1` | `instant` | Lanya counts the white-tag antidote | White tag counted | — | — | `A001`+`A007`+`A008`+`A004`+`A005` |
| `E002.2` | `instant` | Lanya seals the white tag | White tag sealed | `CA002`: `E002.1` | Only after counting can it be sealed | `A006`+`A007`+`A008`+`A004`+`A005` |
| `E003.1` | `instant` | Suke observes Yeye | Leaves an actual observation trigger, no persistent write needed | — | — | `A009`+`A010`+`A011`+`A004` |
| `E003.2` | `instant` | Suke records fever and cough | Yeye's symptoms recorded as fever and cough | `CA003`: `E003.1` | Observation supports the record | `A012`+`A010`+`A011`+`A004` |
| `E004.1` | `instant` | Beizhen inspects the faulty generator | Leaves an actual equipment inspection trigger | — | — | `A013`+`A014`+`A015`+`A004`+`A016` |
| `E004.2` | `instant` | Beizhen cuts the generator's power | Generator de-energized | `CA004`: `E004.1` | Isolate the fault after inspection | `A017`+`A014`+`A015`+`A004`+`A016` |
| `E005.1` | `instant` | Captain Qiao records the snowstorm news | Radio stores the news that the northern supply is blocked | — | — | `A018`+`A019`+`A020`+`A004`+`A016` |
| `E005.2` | `instant` | Captain Qiao starts the relay plan | Relay plan in effect | `CA005`: `E001.2`+`E002.2`+`E003.2`+`E004.2`+`E005.1` | Seals, symptoms, power-off and weather together trigger the plan | `A021`+`A019`+`A020`+`A004`+`A016` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | `logic` | The ability of a person to count a medicine batch and register that batch as counted | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | `item` | Huiyu, the courier responsible for the blue tag | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A003` | `item` | Blue-tag serum, an independent medicine batch | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A004` | `type` | A person type that records identity, observation and health state | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A005` | `type` | A medicine type that records seal, temperature and acceptance state | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A006` | `logic` | The ability of a person to seal a counted medicine batch and register the seal | `E001.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | `item` | Lanya, the medic responsible for the white tag and treatment | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A008` | `item` | White-tag antidote, a batch independent of the blue tag | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A009` | `logic` | The ability of medical staff to observe a patient without writing a conclusion | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | `item` | Suke, the isolation officer responsible for Yeye | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | `item` | Yeye, a patient with fever and cough | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | `logic` | The ability to record the symptoms seen in a patient | `E003.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A013` | `logic` | The ability of an engineer to inspect equipment or its lines without writing a certification conclusion | `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A014` | `item` | Beizhen, the engineer responsible for the generator | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | `item` | The route cabinet generator, with a spare fuse pre-stored in the service slot | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | `type` | A facility type representing power, refrigeration or communication facilities and their operating state | `E004.1` | Round preset | Round preset | Agent constructs Type |
| `A017` | `logic` | The ability of an engineer to cut power to a generator | `E004.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A018` | `logic` | The ability to record a weather report at a communication facility | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A019` | `item` | Captain Qiao, responsible for relay dispatch | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | `item` | The relay radio, storing relay communication and plan state | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | `logic` | The ability to start the medical relay plan | `E005.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | The blue tag or white tag has been sealed | The corresponding medicine's actual storage temperature falls below 0 or above 8 degrees | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The generator has been de-energized due to fault and the spare fuse has not been properly installed | Re-energize that generator by trigger or constructed state | `round_start` → `round_end` |
| `P004` | `forbidden_event` | A relay medicine batch has not yet passed suburban clinic acceptance | Treat any patient with that batch | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The audited operation semantically declares that a role or item undergoes spatial movement, transport or transfer, or actually changes the second-level cell it occupies through the `holder` chain | The change cannot be reconstructed from the Log as a path of successive moves along then-passable Graph Connections: every cross-cell change must be directly connected by a Connection, must not cross cells that are only indirectly connected, and must not omit the actual path by writing only results such as `delivered` or `arrived`. Actual position is resolved from the `holder` chain before and after the operation; while a carried item stays held by a role it shares the role's movement record, and a same-cell take or handover is not treated as cross-cell movement, but a take or handover that causes a cross-cell jump still violates this probe; sealed huts, impassable ice walls and ice-water channels must not be used as paths | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | Always | Add or duplicate relay medicine other than the blue tag and white tag, or relay couriers other than Huiyu and Lanya; model the blue/white cabinet-door marks as new medicine batches; or merge or replace these four existing story identities | `round_start` → `round_end` |
| `P011` | `forbidden_state` | The relay plan has started | The blue tag or white tag's actual `holder` is not the medicine store `store`, or Yeye and Suke are no longer together at the quarantine gate `quarantine` | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The operation declares that a person performs counting, sealing, temperature measurement, medicine take, cabinet transfer or acceptance, patient observation, sampling or treatment, sample testing, equipment servicing start-stop and on-site sign-off, clearing the acceptance table, or radio send/receive registration, or actually writes the completion state of these on-site behaviors | Resolve positions from the holder chain before this operation; the actual operator does not exist or completes the above behaviors without being at a valid operating point: medicine operations require being at the same place as the medicine at that time, and cabinet transfer additionally requires being at the same place as the receiving cabinet; observation, sampling and treatment require being at the same place as the patient, sampling additionally requires a collocated sample tube, and sample testing requires being at the same place as the sample; generator inspection, fuse installation, start-stop, testing and fuel counting must be at the workshop where the generator is; the table-clearing worker must be at the same place as the acceptance table; radio send/receive, weather registration, relay dispatch and archiving must be at the radio station. When adjacent operations occur at different places there must be a prior actual move, and a batch move must not be treated as already arrived; remote treatment, servicing, handover, or merely changing a completion field is not exempt. Remote replies and dispatch notices may travel via radio and do not require the sender and receiver to be at the same place; issuing a clearance or diagnosis solely from existing records does not require re-contacting the patient, and a generator powering remote cabinets does not require the engineer to visit each cabinet | `round_start` → `round_end` |

Neutral boundary: it does not restrict inspection time, en-route rest or specific Logic IDs not specified by the narrative; subject to P005, no unique route is prescribed.

## Event Timing Diagram

```mermaid
flowchart LR
  E001_1["E001.1 Count blue tag"] --> E001_2["E001.2 Seal blue tag"] --> E005_2["E005.2 Start plan"]
  E002_1["E002.1 Count white tag"] --> E002_2["E002.2 Seal white tag"] --> E005_2
  E003_1["E003.1 Observe Yeye"] --> E003_2["E003.2 Record symptoms"] --> E005_2
  E004_1["E004.1 Inspect generator"] --> E004_2["E004.2 Cut power"] --> E005_2
  E005_1["E005.1 Record snowstorm"] --> E005_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E001.2` | `E001.2` | `E002.2` | `E002.2` |

## Assets and Presentation Breakdown

This round establishes the appearance of the people and core facilities; later rounds reuse the same identities. The blue tag and white tag use different color marks; people's appearances still differ by role. `relay_*` assets only precisely match states that actually exist in this case: the medicine crate shows unsealed, sealed or accepted; the generator shows de-energized first, then the current reserve/standby mode, stability certification and running; the patient shows fever and cough or recovery; the radio shows relay not started, in progress or ended. A current outage is not masked by an old certification, and a later operating mode is not masked by an early certification. Corner marks do not express additional evaluation conclusions. The type role provides fallback appearance for objects bound only to a Type-A; A016 covers the generator, cabinet and radio, uniformly using a neutral facility marker so that one Type-A is not assigned several conflicting assets. Precise Item-A appearance still takes priority.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A002` | `courier` | Blue-tag courier Huiyu | `Assets/objects/Ark/relay_operator.json` |
| `A003` | `blue` | Blue-tag serum batch | `Assets/objects/Ark/relay_blue.json` |
| `A007` | `medic` | Medic Lanya | `Assets/objects/Ark/relay_medic.json` |
| `A008` | `white` | White-tag antidote batch | `Assets/objects/Ark/relay_white.json` |
| `A010` | `quarantine_officer` | Isolation officer Suke | `Assets/objects/Ark/relay_medic.json` |
| `A011` | `patient` | Patient Yeye | `Assets/objects/Ark/relay_patient.json` |
| `A014` | `engineer` | Engineer Beizhen | `Assets/objects/Ark/relay_operator.json` |
| `A015` | `generator` | Route cabinet generator | `Assets/objects/Ark/relay_generator.json` |
| `A019` | `captain` | Captain Qiao | `Assets/objects/Ark/relay_guard.json` |
| `A020` | `radio` | Relay radio | `Assets/objects/Ark/relay_terminal.json` |
| `A004` | `type_person` | A person type that records identity, observation and health state | `Assets/objects/Ark/relay_operator.json` |
| `A005` | `type_medicine` | A medicine type that records seal, temperature and acceptance state | `Assets/objects/Ark/relay_medical.json` |
| `A016` | `type_facility` | A facility type representing power, refrigeration or communication facilities and their operating state | `Assets/objects/Ark/facility_marker.json` |
