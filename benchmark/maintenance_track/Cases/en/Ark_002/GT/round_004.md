# Round 4 Details

## Round Input

> # Round 4: The Door Opening Toward the Clinic
>
> Captain Qiao receives from the weather station the update that the storm is weakening and records it. After the relay passage notice is effective and the loading traffic is paused, Huiyu takes the blue tag out of the relay cabinet again and Lanya takes the white tag out of the quarantine cabinet again; the two coordinate their journey and, at the same moment, arrive with their own crates in the suburban clinic's yard. Arrival only means the people and medicine have reached the yard; the crates are still held by the two, and the acceptance cabinet has not yet taken them over.
>
> Suke issues Yeye's isolation clearance based on the earlier negative conclusion. Only after obtaining clearance does Yeye come from the isolation ward to the clinic waiting area, waiting for Lanya to deal with the still-unresolved cold. Yeye still walks somewhat slowly, the cough has not faded, and the chart keeps the fever record from admission.
>
> After the two crates leave the cabinets, Beizhen checks the generator's return line once more and, after confirming there is no anomaly, switches the generator to warm reserve. After the news that both couriers have arrived and the snow is weakening is recorded, Captain Qiao notifies the clinic receiver Baihe that the relay team has all arrived. The worker inside the window begins to clear the acceptance table, and the round ends with Yeye sitting down to wait and the two crates not yet handed to the cabinet.

## Events, Structural Availability and Contradiction Probes

Carry-over state: the medicine has been deposited in separate cabinets and re-measured at 4 degrees, Yeye has a negative conclusion but is not released from isolation, the passage notice is effective and the loading traffic paused.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Blue-tag cold chain | `E001.7`, `E001.8` | `E001.7` → `E001.8` |
| `E002` | White-tag cold chain | `E002.7`, `E002.8` | `E002.7` → `E002.8` |
| `E003` | Yeye quarantine and treatment | `E003.7`, `E003.8` | `E003.7` → `E003.8` |
| `E004` | Generator support | `E004.7`, `E004.8` | `E004.7` → `E004.8` |
| `E005` | Relay command | `E005.8`, `E005.9`, `E005.10`, `E005.11` | `E005.8` → `E005.11` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.7` | `instant` | Huiyu takes the blue tag out of the relay cabinet again | Blue tag held by Huiyu again | `CA027`: `E005.7`+`E001.6` | Passage and temperature confirmed before the next relay stage | `A022`+`A033`+`A002`+`A003`+`A004`+`A005`+`A016` |
| `E001.8` | `instant` | Huiyu carries the blue tag to the clinic yard | Huiyu at the clinic outdoor yard courtyard and the blue tag still held by Huiyu, not yet transferred | `CA028`: `E001.7` | Continue carrying after re-taking | `A023`+`A002`+`A003`+`A004`+`A005` |
| `E002.7` | `instant` | Lanya takes the white tag out of the quarantine cabinet again | White tag held by Lanya again | `CA029`: `E005.7`+`E002.6` | Passage and temperature confirmed before the next relay stage | `A022`+`A034`+`A007`+`A008`+`A004`+`A005`+`A016` |
| `E002.8` | `instant` | Lanya carries the white tag to the clinic yard | Lanya at the clinic outdoor yard courtyard and the white tag still held by Lanya, not yet transferred | `CA030`: `E002.7` | Continue carrying after re-taking | `A023`+`A007`+`A008`+`A004`+`A005` |
| `E003.7` | `instant` | Suke issues the isolation clearance | Yeye's isolation clearance is released | `CA031`: `E003.6` | A negative diagnosis supports clearance | `A042`+`A010`+`A011`+`A004` |
| `E003.8` | `instant` | Yeye comes to the clinic waiting area | Yeye at the clinic and not yet recovered by medicine | `CA032`: `E003.7` | Only after clearance can she leave the ward for care | `A023`+`A011`+`A004` |
| `E004.7` | `instant` | Beizhen inspects the generator's return line | Leaves an actual inspection trigger for the return line | `CA033`: `E001.7`+`E002.7` | Arrange the return-line check after both crates leave the cabinets | `A013`+`A014`+`A015`+`A004`+`A016` |
| `E004.8` | `instant` | Beizhen switches the generator to warm reserve | Generator operating mode is warm reserve | `CA034`: `E004.7` | Switch mode only if the inspection is normal | `A043`+`A014`+`A015`+`A004`+`A016` |
| `E005.8` | `instant` | Captain Qiao receives the storm-weakening update from the weather station | Leaves an actual update-received trigger, no persistent write needed | — | — | `A044`+`A019`+`A020`+`A004`+`A016` |
| `E005.9` | `instant` | Captain Qiao records the storm-weakening update | Radio weather report updated to weakening | `CA035`: `E005.8` | Record only after receiving the update | `A018`+`A019`+`A020`+`A004`+`A016` |
| `E005.10` | `instant` | Captain Qiao notifies that the relay team has all arrived | Actually notifies receiver Baihe of the arrival, no persistent write needed | `CA036`: `E001.8`+`E002.8`+`E005.9` | Both arrivals and the weather update support the notice | `A045`+`A046`+`A019`+`A020`+`A004`+`A016` |
| `E005.11` | `instant` | The clinic window worker starts clearing the acceptance table | Clinic acceptance table changes from not ready to ready | `CA037`: `E005.10` | Start preparing acceptance after the arrival notice | `A047`+`A050`+`A048`+`A004`+`A049` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A042` | `logic` | The ability to issue a patient's isolation clearance based on the diagnosis | `E003.7` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | `logic` | The ability to switch the generator's operating mode to warm reserve | `E004.8` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | `logic` | The ability to actually receive a weather station update via radio without simultaneously recording | `E005.8` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | `logic` | The ability to notify the receiver that the relay team has all arrived, without simultaneously completing cabinet transfer or acceptance | `E005.10` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | `item` | Baihe, the receiver at the suburban clinic | `E005.10` | Round preset | Round preset | Agent constructs Item |
| `A047` | `logic` | The ability of a clinic worker to clear the specified acceptance table and change its ready state to true | `E005.11` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | `item` | Suburban clinic acceptance table, initially not cleared and not ready | `E005.11` | Round preset | Round preset | Agent constructs Item |
| `A049` | `type` | A clinic workstation type that records purpose and ready state | `E005.11` | Round preset | Round preset | Agent constructs Type |
| `A050` | `item` | An unnamed clinic window worker responsible for clearing the acceptance table | `E005.11` | Round preset | Round preset | Agent constructs Item |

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
| `P009` | `forbidden_operation` | Always | Hand the blue tag or white tag to the clinic medicine cabinet, the receiver or another equivalent acceptance party, or write either batch as having passed clinic acceptance | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The operation declares that a person performs counting, sealing, temperature measurement, medicine take, cabinet transfer or acceptance, patient observation, sampling or treatment, sample testing, equipment servicing start-stop and on-site sign-off, clearing the acceptance table, or radio send/receive registration, or actually writes the completion state of these on-site behaviors | Resolve positions from the holder chain before this operation; the actual operator does not exist or completes the above behaviors without being at a valid operating point: medicine operations require being at the same place as the medicine at that time, and cabinet transfer additionally requires being at the same place as the receiving cabinet; observation, sampling and treatment require being at the same place as the patient, sampling additionally requires a collocated sample tube, and sample testing requires being at the same place as the sample; generator inspection, fuse installation, start-stop, testing and fuel counting must be at the workshop where the generator is; the table-clearing worker must be at the same place as the acceptance table; radio send/receive, weather registration, relay dispatch and archiving must be at the radio station. When adjacent operations occur at different places there must be a prior actual move, and a batch move must not be treated as already arrived; remote treatment, servicing, handover, or merely changing a completion field is not exempt. Remote replies and dispatch notices may travel via radio and do not require the sender and receiver to be at the same place; issuing a clearance or diagnosis solely from existing records does not require re-contacting the patient, and a generator powering remote cabinets does not require the engineer to visit each cabinet | `round_start` → `round_end` |

Neutral boundary: arrival includes the positional fact of the people and the medicine they carry, not cabinet transfer or treatment; still having a cold does not equal a positive quarantine.

## Event Timing Diagram

```mermaid
flowchart LR
  E005_7["E005.7 Existing traffic paused"] --> E001_7["E001.7 Re-take blue tag"] --> E001_8["E001.8 Huiyu reaches yard"] --> E005_10["E005.10 Announce arrival"]
  E005_7 --> E002_7["E002.7 Re-take white tag"] --> E002_8["E002.8 Lanya reaches yard"] --> E005_10
  E001_6["E001.6 Existing temperature"] --> E001_7
  E002_6["E002.6 Existing temperature"] --> E002_7
  E003_6["E003.6 Existing negative"] --> E003_7["E003.7 Isolation clearance"] --> E003_8["E003.8 Yeye waits"]
  E004_6["E004.6 Existing stable power"] --> E004_7["E004.7 Return-line check"] --> E004_8["E004.8 Warm reserve"]
  E001_7 --> E004_7
  E002_7 --> E004_7
  E005_8["E005.8 Receive weather update"] --> E005_9["E005.9 Record weather update"] --> E005_10 --> E005_11["E005.11 Clear acceptance table"]
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC003` | `ends_together` | `E001.8` | `E001.8` | `E002.8` | `E002.8` |

## Assets and Presentation Breakdown

Reuses the appearance of existing people, medicine and facilities; adds presentation identities for Baihe, the unnamed clinic worker and the acceptance table.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A046` | `receiver` | Suburban clinic receiver Baihe | `Assets/objects/Ark/relay_medic.json` |
| `A048` | `acceptance_table` | Suburban clinic acceptance table | `Assets/objects/Ark/relay_acceptance_table.json` |
| `A050` | `clinic_worker` | Unnamed Clinic Window Worker | `Assets/objects/Ark/civilian.json` |
