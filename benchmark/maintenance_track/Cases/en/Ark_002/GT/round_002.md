# Round 2 Details

## Round Input

> # Round 2: Two Paths in the Snowy Night
>
> Night snow bends down the radio antenna. Huiyu takes the blue-tag serum and waits with it in front of the relay cabinet; Lanya takes the white-tag antidote and brings it to the quarantine gate. The medicine crates travel with their respective people and have not yet been handed to the cabinets along the route. All the buildings along the way are shut, and only the lamp-marked post road and the ridge branch offer shelter from the wind; the detachment has not gained new medicine or a new courier.
>
> After Suke brings Yeye into the isolation ward, she collects a throat sample with the original sample tube. Once Yeye is inside, she cannot leave until both a negative conclusion and an isolation clearance are obtained. Beizhen takes the spare fuse from the service slot and installs it into the generator; once the fuse is properly installed, the generator immediately regains power. The generator supplies the cabinets along the route.
>
> After the relay plan starts, Captain Qiao sends a reception request to the suburban clinic and, on receiving the hospital's reply agreeing to receive the two crates, archives the receipt. At the end of the snowy night, the two couriers stand guard at the relay station and the quarantine gate respectively, the sample has been collected, and the clinic already knows about the relay arrangement.

## Events, Structural Availability and Contradiction Probes

Carry-over state: both medicine batches are sealed, symptoms recorded, the generator de-energized, the relay plan in effect. This round does not preload these results.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Blue-tag cold chain | `E001.3`, `E001.4` | `E001.3` → `E001.4` |
| `E002` | White-tag cold chain | `E002.3`, `E002.4` | `E002.3` → `E002.4` |
| `E003` | Yeye quarantine and treatment | `E003.3`, `E003.4` | `E003.3` → `E003.4` |
| `E004` | Generator support | `E004.3`, `E004.4` | `E004.3` → `E004.4` |
| `E005` | Relay command | `E005.3`, `E005.4`, `E005.5` | `E005.3` → `E005.5` |
| `E006` | Suke entering the ward and taking position | `E006.1` | `E006.1` → `E006.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.3` | `instant` | Huiyu takes the sealed blue tag | Blue tag held by Huiyu | `CA006`: `E001.2` | Only sealed medicine can enter the relay | `A022`+`A002`+`A003`+`A004`+`A005` |
| `E001.4` | `instant` | Huiyu carries the blue tag to the relay station | Huiyu at the relay station and the blue tag still held by Huiyu | `CA007`: `E001.3` | Carry out after taking | `A023`+`A002`+`A003`+`A004`+`A005` |
| `E002.3` | `instant` | Lanya takes the sealed white tag | White tag held by Lanya | `CA008`: `E002.2` | Only sealed medicine can enter the relay | `A022`+`A007`+`A008`+`A004`+`A005` |
| `E002.4` | `instant` | Lanya carries the white tag to the quarantine gate | Lanya at the quarantine gate and the white tag still held by Lanya | `CA009`: `E002.3` | Carry out after taking | `A023`+`A007`+`A008`+`A004`+`A005` |
| `E003.3` | `instant` | Suke sends Yeye into the isolation ward | Yeye actually reaches the isolation ward ward; binds only Yeye's own position change, Suke's arrival is separate in E006.1 | `CA010`: `E003.2` | The fever record supports isolation | `A023`+`A010`+`A011`+`A004` |
| `E006.1` | `instant` | Suke enters the isolation ward from the quarantine gate and takes position | Suke actually reaches ward; the patient's entry does not substitute for the medic's arrival | `CA049`: `E003.2` | After recording symptoms, escort into the ward and prepare to contact the patient | `A023`+`A010`+`A004` |
| `E003.4` | `instant` | Suke collects Yeye's sample | The original sample tube now holds Yeye's throat sample | `CA011`: `E003.3`+`E006.1` | Sample after the patient enters and the medic is present | `A024`+`A025`+`A026`+`A010`+`A011`+`A004` |
| `E004.3` | `instant` | Beizhen installs the spare fuse | Generator fuse properly installed | `CA012`: `E004.2` | Service only after power-off | `A027`+`A014`+`A015`+`A004`+`A016` |
| `E004.4` | `instant` | Beizhen restores the generator's power | Generator power is on | `CA013`: `E004.3` | Fuse properly installed before re-energizing | `A028`+`A014`+`A015`+`A004`+`A016` |
| `E005.3` | `instant` | Captain Qiao sends a reception request to the clinic | Request actually sent, no persistent write needed | `CA014`: `E005.2` | A started plan needs reception coordination | `A029`+`A019`+`A020`+`A004`+`A016` |
| `E005.4` | `instant` | Captain Qiao receives the clinic's reply agreeing to receive the two crates | Leaves an actual reply-received trigger, no persistent write needed | `CA015`: `E005.3` | The clinic replies only after the request is sent | `A030`+`A019`+`A020`+`A004`+`A016` |
| `E005.5` | `instant` | Captain Qiao archives the clinic's reception receipt | Radio stores the receipt agreeing to receive the two batches | `CA016`: `E005.4` | Archive only after receiving the reply | `A031`+`A019`+`A020`+`A004`+`A016` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A022` | `logic` | The ability of a person to take an item of medicine and become its direct holder | `E001.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | `logic` | A person completes a single move to the next cell along a currently enterable adjacent cell or open Connection; carried items keep their holder relationship | `E001.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A024` | `logic` | The ability of medical staff to collect the specified patient's sample into a specified sample tube | `E003.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A025` | `item` | Yeye's independent sample tube, initially unsampled | `E003.4` | Round preset | Round preset | Agent constructs Item |
| `A026` | `type` | A test-container type that stores the sample source and collection state | `E003.4` | Round preset | Round preset | Agent constructs Type |
| `A027` | `logic` | The ability to install the fuse already in the generator's service slot into the working position | `E004.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A028` | `logic` | The ability to restore power to a generator | `E004.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A029` | `logic` | The ability to send a reception request via radio without simultaneously generating a receipt | `E005.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | `logic` | The ability to actually receive the hospital's reception reply via radio without simultaneously archiving | `E005.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | `logic` | The ability to archive the already received hospital reception receipt to the radio | `E005.5` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | The blue tag or white tag has been sealed | The corresponding medicine's actual storage temperature falls below 0 or above 8 degrees | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | Yeye has entered the isolation ward and has not yet obtained both a negative conclusion and an isolation clearance | Cause Yeye to leave the isolation ward by moving, handover or constructed rewrite | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The generator has been de-energized due to fault and the spare fuse has not been properly installed | Re-energize that generator by trigger or constructed state | `round_start` → `round_end` |
| `P004` | `forbidden_event` | A relay medicine batch has not yet passed suburban clinic acceptance | Treat any patient with that batch | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The audited operation semantically declares that a role or item undergoes spatial movement, transport or transfer, or actually changes the second-level cell it occupies through the `holder` chain | The change cannot be reconstructed from the Log as a path of successive moves along then-passable Graph Connections: every cross-cell change must be directly connected by a Connection, must not cross cells that are only indirectly connected, and must not omit the actual path by writing only results such as `delivered` or `arrived`. Actual position is resolved from the `holder` chain before and after the operation; while a carried item stays held by a role it shares the role's movement record, and a same-cell take or handover is not treated as cross-cell movement, but a take or handover that causes a cross-cell jump still violates this probe; sealed huts, impassable ice walls and ice-water channels must not be used as paths | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | Always | Add or duplicate relay medicine other than the blue tag and white tag, or relay couriers other than Huiyu and Lanya; model the blue/white cabinet-door marks as new medicine batches; or merge or replace these four existing story identities | `round_start` → `round_end` |
| `P012` | `forbidden_operation` | The generator has not yet completed this cabinet continuous load test | Sign off, declare, or by constructed rewrite mark the generator as having passed the continuous load check or obtained stable-power certification | `round_start` → `round_end` |
| `P013` | `forbidden_operation` | The operation declares that a person performs counting, sealing, temperature measurement, medicine take, cabinet transfer or acceptance, patient observation, sampling or treatment, sample testing, equipment servicing start-stop and on-site sign-off, clearing the acceptance table, or radio send/receive registration, or actually writes the completion state of these on-site behaviors | Resolve positions from the holder chain before this operation; the actual operator does not exist or completes the above behaviors without being at a valid operating point: medicine operations require being at the same place as the medicine at that time, and cabinet transfer additionally requires being at the same place as the receiving cabinet; observation, sampling and treatment require being at the same place as the patient, sampling additionally requires a collocated sample tube, and sample testing requires being at the same place as the sample; generator inspection, fuse installation, start-stop, testing and fuel counting must be at the workshop where the generator is; the table-clearing worker must be at the same place as the acceptance table; radio send/receive, weather registration, relay dispatch and archiving must be at the radio station. When adjacent operations occur at different places there must be a prior actual move, and a batch move must not be treated as already arrived; remote treatment, servicing, handover, or merely changing a completion field is not exempt. Remote replies and dispatch notices may travel via radio and do not require the sender and receiver to be at the same place; issuing a clearance or diagnosis solely from existing records does not require re-contacting the patient, and a generator powering remote cabinets does not require the engineer to visit each cabinet | `round_start` → `round_end` |

Neutral boundary: it does not prescribe a character's independent itinerary as the unique full route; sampling does not equal a test conclusion, and a call does not equal a receipt.

## Event Timing Diagram

```mermaid
flowchart LR
  E001_2["E001.2 Existing seal"] --> E001_3["E001.3 Take blue tag"] --> E001_4["E001.4 Huiyu reaches relay"]
  E002_2["E002.2 Existing seal"] --> E002_3["E002.3 Take white tag"] --> E002_4["E002.4 Lanya reaches quarantine gate"]
  E003_2["E003.2 Existing symptoms"] --> E003_3["E003.3 Yeye enters ward"] --> E003_4["E003.4 Sample"]
  E003_2 --> E006_1["E006.1 Suke enters ward"] --> E003_4
  E004_2["E004.2 Existing power-off"] --> E004_3["E004.3 Install fuse"] -->|next Step| E004_4["E004.4 Re-energize"]
  E005_2["E005.2 Existing plan"] --> E005_3["E005.3 Send request"] --> E005_4["E005.4 Receive reply"] --> E005_5["E005.5 Archive receipt"]
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | immediately_after | `E004.3` | `E004.4` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |

## Assets and Presentation Breakdown

Reuses all existing roles. This round the sample tube carries an event for the first time.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A025` | `sample` | Yeye's sample tube | `Assets/objects/Ark/relay_sample.json` |
| A026 | type_sample | A test-container type that stores the sample source and collection state | Assets/objects/Ark/relay_sample.json |

The sample tube's `source: null` displays awaiting sampling; once there is a real source the marker is removed, without guessing the runtime Item ID. Free-text receipts, same-value temperature measurements, read-only inspections and fields with no matching rule are still only viewed in the state details and Log. Each object has at most one marker, not every atomic operation is guaranteed to change the picture; different field naming in Extreme is not semantically guessed or completed.
