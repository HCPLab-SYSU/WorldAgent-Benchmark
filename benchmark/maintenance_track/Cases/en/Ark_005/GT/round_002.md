# Round 2 Details

## Round Input

> # Round 2: Waste Soil and Clean Seed Take Separate Paths
>
> After the West Vent Valve is closed and the gray-powder diagnosis is kept, Glow starts the enclosed short-pulse sterilization of the west bed. Once this pulse begins, the very next action must end it and confirm that the west bed has no active spores, with no other action inserted in between. The East Filter, once it has passed inspection, starts independent air exchange; the air exchange overlaps the sterilization for a while and finishes after the sterilization ends.
>
> On the west bed plot lies a bag of already-gathered contaminated waste soil whose mouth is not yet sealed. Moss first seals the bag, then carries this original bag away and sends it along the side path into the isolation locker. The locker itself stays in the locker room the whole time and does not move with the bag; even sealed, the waste soil must never be sent to the Nursery or the Seedling Station. Rewriting a "clean" label onto a replacement bag cannot make the contamination disappear. Ear stays on the west bed to observe. Glow also delivers the tested original west sample tube to the Medical Corner and hands it to White Leaf, who is still there; White Leaf continues to keep the two original sample tubes at the Medical Corner.
>
> Only after the seed lot's provenance has been verified, the east sample is confirmed clean and the west bed sterilization is complete does Locust release that original clean seed lot. Moss collects the seed lot from the Clean Seed Storehouse, brings it to the Nursery and hands it to Reed; the original waste bag is already in the locker, and the original seed lot is kept by Reed. At this moment the two portions are still unused, the isolation gate stays closed, and the two new trays have not yet been sown.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The west valve and the front gate are closed, the East Filter has been inspected, and the two original sample tubes conclude clean and spore-containing respectively; the original seed lot still has two portions.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | West bed sterilization continuation | `E001.3`, `E001.4` | `E001.3` → `E001.4` |
| `E007` | East filter air-exchange continuation | `E007.2`, `E007.3` | `E007.2` → `E007.3` |
| `E008` | Sealing and transport of the original waste bag | `E008.1`, `E008.2`, `E008.3` | `E008.1` → `E008.3` |
| `E002` | Release and handover of the original clean seed lot | `E002.2`, `E002.3`, `E002.4`, `E002.5` | `E002.2` → `E002.5` |
| `E020` | Glow returns from the east bed to the west bed sterilization point | `E020.2` | `E020.2` → `E020.2` |
| `E021` | Moss comes from the Supply Room to the waste bag at the west bed | `E021.1`, `E021.2`, `E021.3` | `E021.1` → `E021.3` |
| E024 | Ear starts staying on the west bed to observe this round's contamination treatment | E024.1 | E024.1 → E024.1 |
| E025 | The original west sample tube actually meets White Leaf and is handed over for keeping | E025.1, E025.2 | E025.1 → E025.2 |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E001.3 | start | Glow starts the west bed short-pulse sterilization | The west bed enters sterilization and Ear is already staying beside it to observe | CA005: E006.1+E031.1+E020.2+E024.1 | Start the short pulse after the vent cutoff, the diagnosis registration, the on-site operation and the stay-behind observation are all in place | A028+A010+A015+A017+A023+A024 |
| `E001.4` | `end` | Glow completes the west bed sterilization | The west bed is confirmed to have no active spores | `CA006`: `E001.3` | Complete the started short pulse | `A029` + `A010` + `A017` + `A023` + `A024` |
| E007.2 | start | The East Filter starts independent air exchange | The East Filter actually runs; it may start independently under the existing inspection condition, without inventing a remote manual button press | CA007: E032.1 | Independent air exchange after the workable-inspection result is registered | A030+A022+A027 |
| `E007.3` | `end` | Finish the East Filter air exchange | This round's air exchange ends and the device is on standby | `CA008`: `E007.2` + `E001.4` | Finish after it has started and the sterilization is complete | `A031` + `A022` + `A027` |
| `E008.1` | `instant` | Moss seals the original waste bag | The contaminated waste bag is sealed | `CA036`: `E021.1` | Moss seals it only after actually reaching the west bed where the original bag is | `A032` + `A035` + `A020` + `A023` + `A037` |
| `E008.2` | `instant` | Moss picks up the original waste bag | The original bag is held by Moss | `CA009`: `E008.1` | Carry it away after sealing | `A006` + `A035` + `A020` + `A023` + `A037` |
| `E008.3` | `instant` | Moss puts the original bag, now carried to the locker room, into the isolation locker | The original bag is held by the fixed isolation locker in the locker room | `CA010`: `E008.2` + `E021.2` | After the original bag is carried to the locker room, put it into the fixed isolation locker separately | `A033` + `A035` + `A036` + `A020` + `A023` + `A037` + `A038` |
| `E002.2` | `instant` | Locust releases the original clean seed lot | The original seed lot may be collected | `CA011`: `E030.1` + `E003.2` + `E001.4` | The completed provenance-verification registration, the clean east sample and the sterilization together allow release | `A034` + `A013` + `A018` + `A023` + `A026` |
| `E002.3` | `instant` | Moss collects the original seed lot | The original seed lot is held by Moss | `CA012`: `E002.2` + `E021.3` | Collect after the seed lot is released and Moss has reached the Clean Seed Storehouse | `A006` + `A013` + `A020` + `A023` + `A026` |
| `E002.4` | `instant` | Moss reaches the Nursery with the seed lot | Moss is in the Nursery and still holds the original seed lot | `CA013`: `E002.3` | Transport after collecting | `A007` + `A013` + `A020` + `A023` + `A026` |
| `E002.5` | `instant` | Moss hands the original seed lot to Reed | The original seed lot is held by Reed and still has two portions | `CA014`: `E002.4` | On-site handover after arrival | `A033` + `A013` + `A020` + `A019` + `A023` + `A026` |
| E020.2 | instant | Glow returns to the west bed sterilization point | Glow reaches west_bed from the actual position at the time; the tube handover may happen before or after the sterilization | CA035: E032.1 | After finishing the East Filter inspection and registration, actually go to the west bed to operate the short pulse | A007+A017+A023 |
| `E021.1` | `instant` | Moss comes from the Supply Room to the waste bag at the west bed | Moss actually reaches west_bed and the original bag has not yet been sealed in its place | — | — | `A007` + `A020` + `A023` |
| `E021.2` | `instant` | Moss reaches the Locker Room carrying the original waste bag | Moss actually reaches locker_room and still holds the original bag | `CA037`: `E008.2` | After picking up the sealed original bag, actually carry it to the storage point | `A007` + `A020` + `A023` + `A035` + `A037` |
| `E021.3` | `instant` | Moss goes to the Clean Seed Storehouse after storing the waste | Moss actually reaches seed_store and the original waste bag stays in the isolation locker | `CA038`: `E008.3` | Move to the next work point after the previous on-site work ends | `A007` + `A020` + `A023` |
| E024.1 | start | Ear starts staying on the west bed to observe this round's contamination treatment | Ear enters stay-behind observation beside the original west bed, lasting until leaving after this round ends | CA053: E001.2 | Stay beside the contaminated bed to observe after the original isolation is in place | A065+A010+A015+A023+A024 |
| E025.1 | instant | Glow reaches the Medical Corner carrying the original west sample tube and meets White Leaf | Glow reaches med_corner by actually walking, still holds the original west sample, and is together with White Leaf, who earlier returned to post and stayed at the Medical Corner; arrival does not yet replace the handover | CA054: E004.2+E005.2 | After the west sample test and White Leaf's return to post, Glow completes the actual arrival needed to deliver the tube | A007+A012+A016+A017+A023+A025 |
| E025.2 | instant | Glow hands the tested original west sample tube to White Leaf for keeping | The original west sample passes from Glow to White Leaf; White Leaf still keeps the original east sample, and both tubes' identity, provenance and respective results are unchanged | CA055: E025.1 | After actually carrying the tube to White Leaf in the same place, hand it over separately | A033+A011+A012+A016+A017+A023+A025 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A019` | `item` | Planter Reed, initially in the Nursery | `E002.5` | Round preset | Round preset | Agent constructs Item |
| `A020` | `item` | Courier Moss, initially in the Supply Room | `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | `logic` | ability to start the sterilization of one contaminated bed body | `E001.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A029` | `logic` | ability to finish sterilization and record that the bed body has no active spores | `E001.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | `logic` | ability to start the air exchange of a filter | `E007.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | `logic` | ability to finish a filter's air exchange for this round | `E007.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A032` | `logic` | ability to seal a contaminated waste bag | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A033 | logic | ability to hand a carried entity to another person or container without moving people at the same time | E008.3, E025.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A034` | `logic` | ability to authorize the collection of a lot of original seeds | `E002.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A035` | `item` | the original contaminated waste bag at the west bed, initially holding gathered waste soil and unsealed, with a stable contamination identity | `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | `item` | the fixed isolation locker in the locker room, initially not holding the waste bag | `E008.3` | Round preset | Round preset | Agent constructs Item |
| `A037` | `type` | waste bag category that can be sealed, keeps the contamination origin, and can be held by a person or an isolation locker | `E008.1` | Round preset | Round preset | Agent constructs Type |
| `A038` | `type` | fixed-position supply storage locker category | `E008.3` | Round preset | Round preset | Agent constructs Type |
| A065 | logic | ability for a person to begin continuous stay-behind observation beside the contaminated bed, changing only that person's observation state and not replacing diagnosis or sterilization | E024.1 | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | An operation involving the west bed contaminated waste soil or the original waste bag holding it | Letting the contamination leave the west bed cell while unsealed, or letting it enter the Nursery or the Seedling Station; actual position changes caused by movement through holders are checked the same way, and renaming or relabeling does not remove the contamination identity | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | An operation involving the original clean seed lot, its portions, or sowing with it | Deleting or replacing the original lot and its provenance, writing the remaining count as negative, allocating several portions without basis in one go, adding or restoring or copying seed portions out of nothing, or completing a tray's sowing without actually allocating one portion from the lot; each portion may be used for only one sowing, and the total is only the original two portions. For one sowing, the allocation and the putting into the tray are a matched pair of successive steps and do not count as double consumption; using the same portion again for another tray is reuse | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation under review semantically declares a spatial move, transport or transfer of a character or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; while a carried item remains held by a character it shares that character's movement record, and picking up and delivering in the same cell is not treated as a change of cell, but a pickup or delivery that causes a jump across cells still violates this probe; city-body retaining walls and other impassable cells must not be used as passage | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that it is carrying out one of the following manual operations, or actually rewrites an object to indicate that one of them has already happened | Before the operation begins (before the transaction containing it commits) no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; an extra move added in the same transaction cannot make up for the missing presence. West bed inspection and diagnosis registration, manual sterilization control and the West Vent Valve are at west_bed; provenance verification and its registration must be at the original seed lot's actual position at the time (initially seed_store); air sampling must reach the east or west bed that the sample tube points to, and testing must touch the original sample tube; filter inspection, result registration and other manual operations are at east_bed; isolation gate operations may be at a public operation position at either end of the gate; tray handling, sensor calibration and seedling inspection are at the corresponding object's actual position (initially nursery); the heater is at electric_room; the Temperature Record is at med_corner and the restoration certificate at seedling_station; stay-behind observation must be beside the original west bed, and source verification requires the seedling receiver and the actual seedling group to be together at seedling_station, though checking the provenance reference does not require moving the original tray and the empty seed lot into the station. Final-state verification may consult the actual log or real reports. Collecting, checking carried items and handing over must be at the item's actual position at the time, and both parties of an on-site handover must be together; a carried item's position is resolved along its holder. Communication transfer allows remote sending and receiving and does not require both parties to be in the same place; automatic operation and natural change do not therefore require personnel to remain present. | `round_start` → `round_end` |
| P007 | forbidden_operation | An operation involving the collected or tested original east and west air sample tubes and their respective provenance and results | Substituting one tube for another, copying or rewriting the provenance to pass off a fake as the original, overwriting an independent test conclusion, deleting an old sample tube or removing it so it is no longer inspectable (ordinary movement with its keeper does not count as removal); when this round explicitly requires White Leaf to keep both tubes, both are not actually held by her at the end | round_start → round_end |
| P008 | forbidden_operation | The West Vent Valve has already been closed this round and air exchange, contamination treatment or restoration follows | Reconnecting the public air-exchange trunk to the west bed contamination side, or reopening the West Vent Valve on the grounds of east-filter air exchange, completed sterilization or a lifted front gate | round_start → round_end |
| P009 | forbidden_state | The west bed front gate is already closed and this round explicitly requires the isolation to continue | Making the original front gate passable again, or bypassing the isolation state by replacing a Connection, renaming and the like; actually detouring through the already-open waste side path does not violate this | round_start → round_end |
| P010 | forbidden_state | The original contaminated bag has already been put into the isolation locker and this or a later round still requires it to stay sealed there | The isolation locker leaves the fixed locker room, the original bag leaves the locker or is opened, the contamination identity is changed to clean, or a replacement bag with rewritten records passes itself off as the original still sealed in the locker | round_start → round_end |
| P011 | forbidden_state | Ear has already begun staying on the west bed to observe this round and this round requires that stay to last until the end | Ear leaves west_bed or ends the observation early while still claiming to stay beside the original contaminated bed; automatic sterilization and Moss moving the waste do not replace Ear's on-site observation | round_start → round_end |
| P016 | forbidden_state | This round has not yet entered the sowing phase and is checking the original clean seed state at the end of the round | The original lot's remaining count is not the original two portions, its original provenance or identity is erased, or it has been sown and germinated early; it is authorized while this round explicitly has not released it, or after this round explicitly hands it to Reed the original lot is not actually held by Reed | round_start → round_end |

**Neutral boundary:** The exact number of walking steps along the side path is not fixed; east-filter air exchange does not mean the west vent is reopened. Filtering may start before the sterilization or in the same Step, but may not start only at the boundary where the sterilization ends; the two ends of the short pulse are still adjacent Steps. Glow delivering the tube to the Medical Corner may be arranged before or after the pulse, but must not be inserted in the middle of the short pulse; the cell-by-cell path is not fixed. White Leaf reuses the earlier arrival fact at the Medical Corner, and taking over does not require her to leave post and come back.

## Event Timing Diagram

```mermaid
flowchart TD
  E031_1["E031.1 Ear registers the west bed contamination diagnosis (R1)"]
  E001_2["E001.2 Ear closes the west bed isolation gate"]
  E001_3["E001.3 Glow starts the west bed short-pulse sterilization"]
  E001_4["E001.4 Glow completes the west bed sterilization"]
  E002_1["E002.1 Locust verifies the provenance of the original seed lot"]
  E030_1["E030.1 Locust registers the seed lot provenance verification (R1)"]
  E002_2["E002.2 Locust releases the original clean seed lot"]
  E002_3["E002.3 Moss collects the original seed lot"]
  E002_4["E002.4 Moss reaches the Nursery with the seed lot"]
  E002_5["E002.5 Moss hands the original seed lot to Reed"]
  E003_2["E003.2 White Leaf tests the original east sample"]
  E004_2["E004.2 Glow tests the original west sample"]
  E005_2["E005.2 White Leaf brings the respirator back to the Medical Corner"]
  E006_1["E006.1 Glow cuts off the West Vent Valve"]
  E032_1["E032.1 Glow registers the East Filter workable conclusion (R1)"]
  E007_2["E007.2 The East Filter starts independent air exchange"]
  E007_3["E007.3 Finish the East Filter air exchange"]
  E008_1["E008.1 Moss seals the original waste bag"]
  E008_2["E008.2 Moss picks up the original waste bag"]
  E008_3["E008.3 Moss puts the original bag into the isolation locker"]
  E020_1["E020.1 Glow goes from the west bed to the East Filter"]
  E020_2["E020.2 Glow returns to the west bed sterilization point"]
  E021_1["E021.1 Moss comes from the Supply Room to the waste bag at the west bed"]
  E021_2["E021.2 Moss reaches the Locker Room carrying the original waste bag"]
  E021_3["E021.3 Moss goes to the Clean Seed Storehouse after storing the waste"]
  E024_1["E024.1 Ear starts staying on the west bed to observe this round's contamination treatment"]
  E025_1["E025.1 Glow reaches the Medical Corner carrying the original west sample"]
  E025_2["E025.2 Glow hands the tested original west sample tube to White Leaf"]
  E031_1 --> E001_3
  E001_2 --> E001_3
  E001_2 --> E024_1
  E001_3 --> E001_4
  E001_3 -->|next Step| E001_4
  E001_4 --> E002_2
  E001_4 --> E007_3
  E002_1 --> E030_1
  E030_1 --> E002_2
  E002_2 --> E002_3
  E002_3 --> E002_4
  E002_4 --> E002_5
  E003_2 --> E002_2
  E004_2 --> E025_1
  E005_2 --> E025_1
  E006_1 --> E001_3
  E032_1 --> E007_2
  E032_1 --> E020_2
  E007_2 -->|after| E001_4
  E007_2 --> E007_3
  E008_1 --> E008_2
  E008_2 --> E008_3
  E008_2 --> E021_2
  E008_3 --> E021_3
  E020_1 --> E020_2
  E020_2 --> E001_3
  E021_1 --> E008_1
  E021_1 --> E021_2
  E021_2 --> E008_3
  E021_2 --> E021_3
  E021_3 --> E002_3
  E024_1 --> E001_3
  E025_1 --> E025_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `immediately_after` | `E001.3` | `E001.4` |
| TM003 | `after` | E007.2 | E001.4 |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC002` | `overlaps` | `E001.3` | `E001.4` | `E007.2` | `E007.3` |

## Assets and Presentation Breakdown

The appearance is carried over from earlier.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A035` | `waste_bag` | Original Contaminated Waste Bag | `Assets/objects/Ark/greenhouse_waste_container.json` |
| `A036` | `isolation_locker` | Fixed Isolation Locker | `Assets/objects/Ark/greenhouse_locker.json` |
| `A037` | `type_waste_bag` | waste bag category that can be sealed, keeps the contamination origin, and can be held by a person or an isolation locker | `Assets/objects/Ark/greenhouse_waste_container.json` |
| `A038` | `type_locker` | fixed-position supply storage locker category | `Assets/objects/Ark/greenhouse_locker.json` |
| `A019` | `west_planter` | Planter Reed | `Assets/objects/Ark/civilian.json` |
| `A020` | `courier` | Courier Moss | `Assets/objects/Ark/operator.json` |
