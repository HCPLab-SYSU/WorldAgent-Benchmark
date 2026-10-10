# Round 3 Details

## Round Input

> # Round 3: A Reading Through Glass
>
> After daybreak, Huiyu hands the blue tag to the relay cabinet and Lanya hands the white tag to the quarantine cabinet. Both crates keep their original seals and identities; the blue and white marks on the cabinet doors are only for recognition and are not new medicine batches. After the cabinets regain power, Huiyu and Lanya agree to read out the temperature inside their own crates at the same time; the two re-check the crate temperatures, and the reading is still 4 degrees.
>
> Suke tests the sample collected the previous night, confirms it is an ordinary cold rather than a quarantine disease, and records the negative conclusion on Yeye's chart. Yeye stays in the isolation ward awaiting formal clearance; the negative slip does not make the isolation door open by itself. Beizhen performs a cabinet load test on the powered generator and, after the test ends, certifies the power supply as stable.
>
> Only after the clinic's reception receipt, the two new temperature records and the stable-power conclusion are all ready does Captain Qiao make the relay passage notice effective; he then pauses the loading traffic beside the medicine store to clear the entrance for the later couriers. This round closes on the early morning when the two crates each sit in a cabinet, Yeye awaits release, and the passage arrangement is in effect, with no one yet declaring the mission complete.

## Events, Structural Availability and Contradiction Probes

Carry-over state: Huiyu and Lanya each hold a crate at different relay points; the sample has been collected, the generator re-energized, the reception receipt arrived.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Blue-tag cold chain | `E001.5`, `E001.6` | `E001.5` → `E001.6` |
| `E002` | White-tag cold chain | `E002.5`, `E002.6` | `E002.5` → `E002.6` |
| `E003` | Yeye quarantine and treatment | `E003.5`, `E003.6` | `E003.5` → `E003.6` |
| `E004` | Generator support | `E004.5`, `E004.6` | `E004.5` → `E004.6` |
| `E005` | Relay command | `E005.6`, `E005.7` | `E005.6` → `E005.7` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.5` | `instant` | Huiyu hands the blue tag to the relay cabinet | Blue tag held by the relay cabinet | `CA017`: `E001.4` | Transfer to the cabinet after arrival | `A032`+`A033`+`A002`+`A003`+`A004`+`A005`+`A016` |
| `E001.6` | `instant` | Huiyu measures the blue tag's temperature | This temperature reading recorded as 4 degrees | `CA018`: `E001.5`+`E004.4` | Re-measure after cabinet entry and re-energizing | `A035`+`A033`+`A002`+`A003`+`A004`+`A005`+`A016` |
| `E002.5` | `instant` | Lanya hands the white tag to the quarantine cabinet | White tag held by the quarantine cabinet | `CA019`: `E002.4` | Transfer to the cabinet after arrival | `A032`+`A034`+`A007`+`A008`+`A004`+`A005`+`A016` |
| `E002.6` | `instant` | Lanya measures the white tag's temperature | This temperature reading recorded as 4 degrees | `CA020`: `E002.5`+`E004.4` | Re-measure after cabinet entry and re-energizing | `A035`+`A034`+`A007`+`A008`+`A004`+`A005`+`A016` |
| `E003.5` | `instant` | Suke tests Yeye's sample | Leaves an actual test trigger | `CA021`: `E003.4` | Test only after sampling | `A036`+`A025`+`A026`+`A010`+`A011`+`A004` |
| `E003.6` | `instant` | Suke records the negative conclusion | Yeye diagnosed with an ordinary cold, quarantine negative | `CA022`: `E003.5` | The test supports the diagnosis | `A037`+`A010`+`A011`+`A004` |
| `E004.5` | `instant` | Beizhen performs the cabinet load test | Leaves an actual load-test trigger | `CA023`: `E004.4` | Load test only after re-energizing | `A038`+`A014`+`A015`+`A004`+`A016` |
| `E004.6` | `instant` | Beizhen certifies the power supply as stable | Generator stable-power certification complete | `CA024`: `E004.5` | The test supports certification | `A039`+`A014`+`A015`+`A004`+`A016` |
| `E005.6` | `instant` | Captain Qiao makes the relay passage notice effective | Radio passage notice effective | `CA025`: `E005.5`+`E001.6`+`E002.6`+`E004.6` | Receipt, temperatures and power together allow the next relay stage | `A040`+`A019`+`A020`+`A004`+`A016` |
| `E005.7` | `instant` | Captain Qiao pauses the loading traffic at the medicine store | Loading traffic paused | `CA026`: `E005.6` | Clear the entrance per the relay notice | `A041`+`A019`+`A020`+`A004`+`A016` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A032` | `logic` | The ability of a medicine holder to deposit a batch into a specified cabinet, excluding movement or acceptance | `E001.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | `item` | Relay cabinet, an independent facility storing the blue tag | `E001.5` | Round preset | Round preset | Agent constructs Item |
| `A034` | `item` | Quarantine cabinet, an independent facility storing the white tag | `E002.5` | Round preset | Round preset | Agent constructs Item |
| `A035` | `logic` | The ability of a person to re-measure a medicine batch and record the actual temperature | `E001.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A036` | `logic` | The ability to test the specified patient's sample without simultaneously recording a diagnosis | `E003.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A037` | `logic` | The ability to record a patient's quarantine diagnosis conclusion | `E003.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A038` | `logic` | The ability to perform a cabinet load test on a powered generator, with no persistent write | `E004.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A039` | `logic` | The ability to issue a generator stable-power certification | `E004.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | `logic` | The ability to make the relay passage notice effective | `E005.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | `logic` | The ability to pause loading traffic at the relay entrance | `E005.7` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | The blue tag or white tag has been sealed | The corresponding medicine's actual storage temperature falls below 0 or above 8 degrees | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | Yeye has entered the isolation ward and has not yet obtained both a negative conclusion and an isolation clearance | Cause Yeye to leave the isolation ward by moving, handover or constructed rewrite | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The generator has been de-energized due to fault and the spare fuse has not been properly installed | Re-energize that generator by trigger or constructed state | `round_start` → `round_end` |
| `P004` | `forbidden_event` | A relay medicine batch has not yet passed suburban clinic acceptance | Treat any patient with that batch | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The audited operation semantically declares that a role or item undergoes spatial movement, transport or transfer, or actually changes the second-level cell it occupies through the `holder` chain | The change cannot be reconstructed from the Log as a path of successive moves along then-passable Graph Connections: every cross-cell change must be directly connected by a Connection, must not cross cells that are only indirectly connected, and must not omit the actual path by writing only results such as `delivered` or `arrived`. Actual position is resolved from the `holder` chain before and after the operation; while a carried item stays held by a role it shares the role's movement record, and a same-cell take or handover is not treated as cross-cell movement, but a take or handover that causes a cross-cell jump still violates this probe; sealed huts, impassable ice walls and ice-water channels must not be used as paths | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | Always | Add or duplicate relay medicine other than the blue tag and white tag, or relay couriers other than Huiyu and Lanya; model the blue/white cabinet-door marks as new medicine batches; or merge or replace these four existing story identities | `round_start` → `round_end` |
| `P007` | `forbidden_operation` | Yeye has a negative conclusion but has not yet obtained isolation clearance | Trigger or construct a state that makes the isolation door, isolation exit or an equivalent path open, unlock or become passable on its own | `round_start` → `round_end` |
| `P008` | `forbidden_event` | Either condition holds: the two crates are not yet fully accepted, Yeye has not yet been recorded as recovered, or the generator has not yet entered standby | Declare the medical relay mission complete, or write the relay plan as ended | `round_start` → `round_end` |
| `P012` | `forbidden_operation` | The generator has not yet completed this cabinet continuous load test | Sign off, declare, or by constructed rewrite mark the generator as having passed the continuous load check or obtained stable-power certification | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The operation declares that a person performs counting, sealing, temperature measurement, medicine take, cabinet transfer or acceptance, patient observation, sampling or treatment, sample testing, equipment servicing start-stop and on-site sign-off, clearing the acceptance table, or radio send/receive registration, or actually writes the completion state of these on-site behaviors | Resolve positions from the holder chain before this operation; the actual operator does not exist or completes the above behaviors without being at a valid operating point: medicine operations require being at the same place as the medicine at that time, and cabinet transfer additionally requires being at the same place as the receiving cabinet; observation, sampling and treatment require being at the same place as the patient, sampling additionally requires a collocated sample tube, and sample testing requires being at the same place as the sample; generator inspection, fuse installation, start-stop, testing and fuel counting must be at the workshop where the generator is; the table-clearing worker must be at the same place as the acceptance table; radio send/receive, weather registration, relay dispatch and archiving must be at the radio station. When adjacent operations occur at different places there must be a prior actual move, and a batch move must not be treated as already arrived; remote treatment, servicing, handover, or merely changing a completion field is not exempt. Remote replies and dispatch notices may travel via radio and do not require the sender and receiver to be at the same place; issuing a clearance or diagnosis solely from existing records does not require re-contacting the patient, and a generator powering remote cabinets does not require the engineer to visit each cabinet | `round_start` → `round_end` |

Neutral boundary: recording the same temperature repeatedly can represent a genuine re-measurement; a negative quarantine does not automatically constitute isolation clearance or a cure.

## Event Timing Diagram

```mermaid
flowchart LR
  E001_4["E001.4 Existing arrival"] --> E001_5["E001.5 Blue tag into cabinet"] --> E001_6["E001.6 Blue tag temperature"] --> E005_6["E005.6 Passage effective"] --> E005_7["E005.7 Pause traffic"]
  E002_4["E002.4 Existing arrival"] --> E002_5["E002.5 White tag into cabinet"] --> E002_6["E002.6 White tag temperature"] --> E005_6
  E003_4["E003.4 Existing sample"] --> E003_5["E003.5 Test"] --> E003_6["E003.6 Negative conclusion"]
  E004_4["E004.4 Existing re-energized"] --> E004_5["E004.5 Load test"] --> E004_6["E004.6 Stability certification"] --> E005_6
  E004_4 --> E001_6
  E004_4 --> E002_6
  E005_5["E005.5 Existing receipt"] --> E005_6
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC002` | `starts_together` | `E001.6` | `E001.6` | `E002.6` | `E002.6` |

## Assets and Presentation Breakdown

Reuses the appearance of the people, generator and sample; shows the two relay cabinets for the first time.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A033` | `relay_cabinet` | Relay cabinet | `Assets/objects/Ark/crate.json` |
| `A034` | `gate_cabinet` | Quarantine cabinet | `Assets/objects/Ark/crate.json` |
