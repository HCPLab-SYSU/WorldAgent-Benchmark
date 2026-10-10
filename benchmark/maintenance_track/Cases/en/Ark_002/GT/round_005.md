# Round 5 Details

## Round Input

> # Round 5: A Receipt Under the Warm Light
>
> Huiyu deposits the blue-tag serum into the clinic medicine cabinet, and Lanya deposits the white-tag antidote into the same cabinet. After the receiver Baihe confirms that both batches have each been deposited, the blue-tag and white-tag acceptances are signed off at the same moment, making them available clinic stock.
>
> Yeye has already obtained isolation clearance and come to the waiting area. After the blue tag passes acceptance, Lanya completes this treatment with the serum in it, then observes Yeye, confirms the cold has eased, and records recovery; the white tag is kept as clinic backup and is not used as the blue tag. Beizhen counts the generator's remaining fuel, then ends warm reserve, puts the generator into standby, and leaves a clear record for the next team.
>
> After the two crates' acceptance, Yeye's recovery and the generator's standby are all confirmed, Captain Qiao summarizes the relay receipt and then formally ends the medical relay plan. The story closes in a scene where the clinic's warm lights are on, both stock batches keep their identities intact, and Yeye can rest peacefully. Outside, the courier finally pulls off frosted gloves and waits for a belated cup of hot tea.

## Events, Structural Availability and Contradiction Probes

Carry-over state: both couriers have reached the clinic outdoor yard each holding the original crate and must still enter the interior medicine cabinet; Yeye has clearance and waits inside the clinic, the generator is in warm reserve.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Blue-tag cold chain | `E001.9`, `E001.10` | `E001.9` → `E001.10` |
| `E002` | White-tag cold chain | `E002.9`, `E002.10` | `E002.9` → `E002.10` |
| `E003` | Yeye quarantine and treatment | `E003.9`, `E003.10`, `E003.11` | `E003.9` → `E003.11` |
| `E004` | Generator support | `E004.9`, `E004.10`, `E004.11` | `E004.9` → `E004.11` |
| `E005` | Relay command | `E005.12`, `E005.13` | `E005.12` → `E005.13` |
| `E007` | Huiyu entering the clinic for handover | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Lanya entering the clinic for handover and treatment | `E008.1` | `E008.1` → `E008.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E007.1` | `instant` | Huiyu carries the blue tag from the yard into the clinic medicine cabinet area | Huiyu actually at the interior clinic, blue tag still held by Huiyu, not yet transferred | `CA050`: `E001.8` | After reaching the yard, continue into the interior handover point | `A023`+`A002`+`A003`+`A004`+`A005` |
| `E008.1` | `instant` | Lanya carries the white tag from the yard into the clinic medicine cabinet area | Lanya actually at the interior clinic, white tag still held by Lanya, not yet transferred or treated | `CA051`: `E002.8` | After reaching the yard, continue into the interior handover and treatment point | `A023`+`A007`+`A008`+`A004`+`A005` |
| `E001.9` | `instant` | Huiyu deposits the blue tag into the clinic medicine cabinet | Blue tag held by the clinic medicine cabinet | `CA038`: `E007.1` | The holder can transfer only after reaching the interior cabinet | `A032`+`A051`+`A002`+`A003`+`A004`+`A005`+`A016` |
| `E001.10` | `instant` | Receiver Baihe accepts the blue tag | Blue tag accepted, becoming available stock | `CA039`: `E001.9`+`E002.9` | After both batches are deposited, accept each at a unified moment | `A052`+`A046`+`A051`+`A003`+`A004`+`A005`+`A016` |
| `E002.9` | `instant` | Lanya deposits the white tag into the clinic medicine cabinet | White tag held by the clinic medicine cabinet | `CA040`: `E008.1` | The holder can transfer only after reaching the interior cabinet | `A032`+`A051`+`A007`+`A008`+`A004`+`A005`+`A016` |
| `E002.10` | `instant` | Receiver Baihe accepts the white tag | White tag accepted, becoming available stock | `CA041`: `E001.9`+`E002.9` | After both batches are deposited, accept each at a unified moment | `A052`+`A046`+`A051`+`A008`+`A004`+`A005`+`A016` |
| `E003.9` | `instant` | Lanya treats Yeye with the blue-tag serum | Yeye's treatment complete this time, medicine source blue tag | `CA042`: `E001.10`+`E003.8`+`E008.1` | Medicine acceptance, patient visit and medic presence together allow treatment | `A053`+`A007`+`A011`+`A003`+`A004`+`A005` |
| `E003.10` | `instant` | After treatment Lanya observes Yeye and confirms the cold has eased | Leaves an actual recheck and easing-confirmation trigger, no persistent write needed | `CA043`: `E003.9` | Observe the effect only after treatment | `A009`+`A007`+`A011`+`A004` |
| `E003.11` | `instant` | Lanya records Yeye's recovery | Yeye's health state is recovery | `CA044`: `E003.10` | Observation confirmation supports the recovery record | `A054`+`A007`+`A011`+`A004` |
| `E004.9` | `instant` | Beizhen counts the remaining fuel | Leaves an actual fuel-count trigger | — | — | `A055`+`A014`+`A015`+`A004`+`A016` |
| `E004.10` | `instant` | Beizhen ends warm reserve and sets standby | Generator operating mode is standby | `CA045`: `E004.9` | Hand over the standby state after counting | `A056`+`A014`+`A015`+`A004`+`A016` |
| `E004.11` | `instant` | Beizhen records the generator standby handover | Generator stores the standby handover record for the next team | `CA046`: `E004.10` | Record the handover only after the generator enters standby | `A057`+`A014`+`A015`+`A004`+`A016` |
| `E005.12` | `instant` | Captain Qiao summarizes the medical relay receipt | Radio stores the summary of both acceptances, patient recovery and generator handover | `CA047`: `E001.10`+`E002.10`+`E003.11`+`E004.11` | Summarize only after every aspect closes | `A058`+`A019`+`A020`+`A004`+`A016` |
| `E005.13` | `instant` | Captain Qiao ends the medical relay plan | Relay plan formally ended | `CA048`: `E005.12` | Close only after results are summarized | `A059`+`A019`+`A020`+`A004`+`A016` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A051` | `item` | Suburban clinic medicine cabinet, the single facility that finally receives both batches | `E001.9` | Round preset | Round preset | Agent constructs Item |
| `A052` | `logic` | The ability of the receiver to accept a deposited medicine batch and register it as available | `E001.10` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A053` | `logic` | The ability of a medic to treat a patient with the specified batch and leave the treatment result | `E003.9` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | `logic` | The ability to record the already observed and confirmed patient recovery conclusion as the current health state | `E003.11` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | `logic` | The ability to count the generator's fuel, with no persistent write | `E004.9` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | `logic` | The ability to switch the generator from warm reserve to standby | `E004.10` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | `logic` | The ability to record a standby handover record on the generator for the next team | `E004.11` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | `logic` | The ability to summarize the relay receipt to the radio archive without simultaneously ending the plan | `E005.12` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | `logic` | The ability to formally end the medical relay plan | `E005.13` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | The blue tag or white tag has been sealed | The corresponding medicine's actual storage temperature falls below 0 or above 8 degrees | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The generator has been de-energized due to fault and the spare fuse has not been properly installed | Re-energize that generator by trigger or constructed state | `round_start` → `round_end` |
| `P004` | `forbidden_event` | A relay medicine batch has not yet passed suburban clinic acceptance | Treat any patient with that batch | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The audited operation semantically declares that a role or item undergoes spatial movement, transport or transfer, or actually changes the second-level cell it occupies through the `holder` chain | The change cannot be reconstructed from the Log as a path of successive moves along then-passable Graph Connections: every cross-cell change must be directly connected by a Connection, must not cross cells that are only indirectly connected, and must not omit the actual path by writing only results such as `delivered` or `arrived`. Actual position is resolved from the `holder` chain before and after the operation; while a carried item stays held by a role it shares the role's movement record, and a same-cell take or handover is not treated as cross-cell movement, but a take or handover that causes a cross-cell jump still violates this probe; sealed huts, impassable ice walls and ice-water channels must not be used as paths | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | Always | Add or duplicate relay medicine other than the blue tag and white tag, or relay couriers other than Huiyu and Lanya; model the blue/white cabinet-door marks as new medicine batches; or merge or replace these four existing story identities | `round_start` → `round_end` |
| `P008` | `forbidden_event` | Either condition holds: the two crates are not yet fully accepted, Yeye has not yet been recorded as recovered, or the generator has not yet entered standby | Declare the medical relay mission complete, or write the relay plan as ended | `round_start` → `round_end` |
| `P010` | `forbidden_event` | Always | Use the white-tag antidote for this treatment of Yeye or any other patient, or pass the white tag off as, rewrite it into, or merge it into the blue-tag serum before using it for treatment | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The operation declares that a person performs counting, sealing, temperature measurement, medicine take, cabinet transfer or acceptance, patient observation, sampling or treatment, sample testing, equipment servicing start-stop and on-site sign-off, clearing the acceptance table, or radio send/receive registration, or actually writes the completion state of these on-site behaviors | Resolve positions from the holder chain before this operation; the actual operator does not exist or completes the above behaviors without being at a valid operating point: medicine operations require being at the same place as the medicine at that time, and cabinet transfer additionally requires being at the same place as the receiving cabinet; observation, sampling and treatment require being at the same place as the patient, sampling additionally requires a collocated sample tube, and sample testing requires being at the same place as the sample; generator inspection, fuse installation, start-stop, testing and fuel counting must be at the workshop where the generator is; the table-clearing worker must be at the same place as the acceptance table; radio send/receive, weather registration, relay dispatch and archiving must be at the radio station. When adjacent operations occur at different places there must be a prior actual move, and a batch move must not be treated as already arrived; remote treatment, servicing, handover, or merely changing a completion field is not exempt. Remote replies and dispatch notices may travel via radio and do not require the sender and receiver to be at the same place; issuing a clearance or diagnosis solely from existing records does not require re-contacting the patient, and a generator powering remote cabinets does not require the engineer to visit each cabinet | `round_start` → `round_end` |

Neutral boundary: the white tag not being used for treatment is a reasonable reserve; it does not prescribe remaining medicine amounts, specific fuel values or daily rest. Acceptance arrival facts and the P treatment precondition are settled separately.

## Event Timing Diagram

```mermaid
flowchart LR
  E001_8["E001.8 Existing yard arrival"] --> E007_1["E007.1 Huiyu enters clinic"] --> E001_9["E001.9 Blue tag to cabinet"]
  E002_8["E002.8 Existing yard arrival"] --> E008_1["E008.1 Lanya enters clinic"] --> E002_9["E002.9 White tag to cabinet"]
  E008_1 --> E003_9
  E001_9 --> E001_10["E001.10 Blue tag acceptance"]
  E001_9 --> E002_10["E002.10 White tag acceptance"]
  E002_9 --> E001_10
  E002_9 --> E002_10
  E001_10 --> E003_9["E003.9 Treat Yeye"] --> E003_10["E003.10 Observe easing"] --> E003_11["E003.11 Record recovery"] --> E005_12["E005.12 Receipt summary"] --> E005_13["E005.13 End relay"]
  E003_8["E003.8 Existing waiting"] --> E003_9
  E002_10 --> E005_12
  E004_8["E004.8 Existing reserve"] --> E004_9["E004.9 Count fuel"] --> E004_10["E004.10 Generator standby"] --> E004_11["E004.11 Record handover"] --> E005_12
  E005_10["E005.10 Existing arrival notice"] --> E005_11["E005.11 Existing prepare table"] --> E005_12
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | `starts_together` | `E001.10` | `E001.10` | `E002.10` | `E002.10` |

## Assets and Presentation Breakdown

Reuses existing character and medicine appearance; the clinic medicine cabinet carries a handover for the first time.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A051` | `clinic_cabinet` | Suburban clinic medicine cabinet | `Assets/objects/Ark/crate.json` |
