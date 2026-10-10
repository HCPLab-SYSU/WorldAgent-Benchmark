# Round 1 Details

## Round Input

> # Round 1: The Gray Powder Above the West Bed
>
> A depleted greenhouse on the lower level of a decommissioned mobile city still grows seedlings for a refugee camp, and Rhodes Island sends Agronomist Ear, Medic White Leaf and Technician Glow to assist. The surface service area has the Clean Seed Storehouse, the Handover Hall, the Medical Corner, the Supply Room, the Electric Room and the Seedling Station; the lower cultivation zone has the Central Walk, the east and west old beds, the Nursery, the Waste Alcove and the Locker Room. The surface storage loading apron connects to the medical and seedling forecourts via the north walk, while the Electric Room sits on the south machine branch; the underground entry joins the Central Walk through the inspection corridor, a waste transfer corridor and a storage return corridor lie to the southwest, and city-body retaining walls enclose the walkable area. The Nursery and the Seedling Station are clean zones, so the waste soil of the west bed must not enter them; contaminated waste may leave the isolation plot of the west bed only after it is sealed, and the side path to the isolation locker remains usable.
>
> Ear inspects the gray powder on the west bed, confirms it is mold spores and writes down the diagnosis, then closes the isolation gate leading from the west bed to the Central Walk. White Leaf and Glow each collect one air sample at the same moment, the east and west ones respectively, and each then tests it: the east sample is clean while the west sample contains spores.
>
> The Clean Seed Storehouse keeps one lot of reliably sourced seeds with only two portions' worth for growing. Locust, who keeps the seed store, first verifies and registers its provenance; there is no later resupply for these seeds, so sowing one tray actually consumes one portion, and a used portion cannot be copied or restored. The other planter, Reed, waits in the Nursery, and Courier Moss is in the Supply Room. White Leaf collects a respirator from the Supply Room and returns to the Medical Corner; Glow cuts off the West Vent Valve that leads to the public air-exchange trunk, and inspects the East Filter, recording that it works.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** The gray powder on the west bed is undiagnosed and the isolation gate is open; neither air sample has been collected. The original clean seed lot has two portions and already carries provenance information, but neither the verification nor the registration after verification has happened.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | West bed contamination treatment | `E001.1`, `E001.2` | `E001.1` → `E001.2` |
| `E002` | Lifecycle of the original clean seed lot | `E002.1` | `E002.1` → `E002.1` |
| `E003` | East sample collection and testing | `E003.1`, `E003.2` | `E003.1` → `E003.2` |
| `E004` | West sample collection and testing | `E004.1`, `E004.2` | `E004.1` → `E004.2` |
| `E005` | Respirator collection and return to post | `E005.1`, `E005.2` | `E005.1` → `E005.2` |
| `E006` | West vent cutoff | `E006.1` | `E006.1` → `E006.1` |
| `E007` | East filter inspection and air exchange | `E007.1` | `E007.1` → `E007.1` |
| `E019` | White Leaf goes to the Supply Room after the east sample test | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Glow goes from the west bed to the East Filter | `E020.1` | `E020.1` → `E020.1` |
| `E030` | Registration of the original clean seed lot's provenance | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Registration of the west bed contamination diagnosis | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Registration of the East Filter inspection result | `E032.1` | `E032.1` → `E032.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `instant` | Ear inspects the gray powder on the west bed and identifies mold spores | Leaves the actual inspection trigger for the original west bed gray powder; a persistent write is not required and a diagnosis registration does not replace the inspection | — | — | `A001` + `A010` + `A015` + `A023` + `A024` |
| `E031.1` | `instant` | Ear registers the west bed contamination diagnosis already found by inspection | The original west bed diagnosis record changes from unknown to mold spores; it does not at the same time perform inspection, close the gate or sterilize | `CA062`: `E001.1` | First inspect and identify on site, then record the diagnosis separately | `A071` + `A010` + `A015` + `A023` + `A024` |
| `E001.2` | `instant` | Ear closes the west bed isolation gate | The west bed front gate is impassable | `CA001`: `E031.1` | Isolate the contamination source after inspection and after the diagnosis is kept | `A002` + `A015` + `A023` |
| `E002.1` | `instant` | Locust verifies the provenance of the original seed lot | Leaves the actual provenance-verification trigger for the original seed lot; a persistent write is not required and a registration state does not replace the verification act | — | — | `A003` + `A013` + `A018` + `A023` + `A026` |
| `E030.1` | `instant` | Locust registers the already-verified provenance of the original seed lot | Keeps the original provenance information; the seed lot's provenance-verification registration changes from incomplete to complete; it does not require inventing an origin name not given by the Input, and does not change the remaining count or release state | `CA061`: `E002.1` | First verify actually, then register the verification result separately | `A070` + `A013` + `A018` + `A023` + `A026` |
| `E003.1` | `start` | White Leaf collects the east air sample | The east sample tube actually completes this round's sampling | — | — | `A004` + `A011` + `A016` + `A023` + `A025` |
| `E004.1` | `start` | Glow collects the west air sample | The west sample tube actually completes this round's sampling | — | — | `A004` + `A012` + `A017` + `A023` + `A025` |
| `E003.2` | `end` | White Leaf tests the original east sample | The original east sample's conclusion is clean | `CA002`: `E003.1` | Test after this round's sampling | `A005` + `A011` + `A016` + `A023` + `A025` |
| `E004.2` | `end` | Glow tests the original west sample | The original west sample's conclusion contains spores | `CA003`: `E004.1` | Test after this round's sampling | `A005` + `A012` + `A017` + `A023` + `A025` |
| `E005.1` | `instant` | White Leaf collects the respirator | The respirator is held by White Leaf | `CA032`: `E019.1` | Reach the Supply Room before collecting the respirator | `A006` + `A014` + `A016` + `A023` + `A027` |
| `E005.2` | `instant` | White Leaf brings the respirator back to the Medical Corner | White Leaf is at the Medical Corner and still holds the respirator | `CA004`: `E005.1` | Return to post after collecting | `A007` + `A014` + `A016` + `A023` + `A027` |
| `E006.1` | `instant` | Glow cuts off the West Vent Valve | The west valve is closed, isolating the public air-exchange trunk | — | — | `A008` + `A021` + `A017` + `A023` + `A027` |
| `E007.1` | `instant` | Glow inspects whether the East Filter can work | Leaves the actual inspection trigger for the original East Filter; a persistent write is not required and a passed-inspection registration does not replace the inspection | `CA034`: `E020.1` | Glow reaches the East Filter before inspecting | `A009` + `A022` + `A017` + `A023` + `A027` |
| `E032.1` | `instant` | Glow registers the inspection result that the East Filter can work | The original East Filter's passed-inspection registration changes from incomplete to complete; it does not at the same time inspect or start air exchange | `CA063`: `E007.1` | First inspect actually, then record the workable conclusion | `A072` + `A022` + `A017` + `A023` + `A027` |
| `E019.1` | `instant` | White Leaf goes to the Supply Room after the east sample test | White Leaf actually reaches supply_room and has not yet collected the respirator | `CA031`: `E003.2` | Move to the next work point after the previous on-site work ends | `A007` + `A016` + `A023` |
| `E020.1` | `instant` | Glow goes from the west bed to the East Filter | Glow actually reaches east_bed | `CA033`: `E006.1` + `E004.2` | Move to the east equipment after the west sample test and the west valve operation | `A007` + `A017` + `A023` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | `logic` | ability to inspect a contaminated bed on site and identify the contamination, leaving only the inspection trigger, with no persistent write and no simultaneous diagnosis registration | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | `logic` | ability to close the passage of an isolation gate | `E001.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | `logic` | ability to verify the provenance of a lot of original seeds, leaving only the verification trigger, with no persistent write and no simultaneous registration or release | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | `logic` | ability to complete one air sampling on an independent sample tube | `E003.1`, `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| A005 | logic | ability to test an original air sample and write its conclusion | E003.2, E004.2 | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | `logic` | ability for a person to collect an entity from its current location and hold it | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | `logic` | ability for a person to actually walk and change their own position without separately moving carried items | `E019.1`, `E020.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | `logic` | ability to close a vent valve | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | `logic` | ability to inspect the working condition of filter equipment on site, leaving only the inspection trigger, with no persistent write and no simultaneous registration or starting of the device | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | `item` | the West Old Bed contaminated bed body, initially on the west bed cell, awaiting diagnosis with the contamination untreated | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A011` | `item` | the independent east air sample tube, initially held by White Leaf, not sampled and not tested | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | `item` | the independent west air sample tube, initially held by Glow, not sampled and not tested | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | `item` | the original clean seed lot in the Clean Seed Storehouse, initially with two portions, already carrying provenance information but not yet verified or registered and not released, with no later resupply | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | `item` | the respirator in the Supply Room, initially uncollected | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | `item` | Agronomist Ear, initially on the west bed | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | `item` | Medic White Leaf, initially on the east bed responsible for sampling | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | `item` | Technician Glow, initially on the west bed responsible for sampling | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | `item` | Planter Locust, initially keeping the Clean Seed Storehouse | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | `item` | the West Vent Valve at the west bed, initially open | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | `item` | the East Filter at the east bed, initially on standby and not inspected | `E007.1` | Round preset | Round preset | Agent constructs Item |
| A023 | type | personnel category with an independent identity, position and stay-behind observation state | E001.1 | Round preset | Round preset | Agent constructs Type |
| `A024` | `type` | bed category that can hold contamination diagnosis and treatment phase | `E001.1` | Round preset | Round preset | Agent constructs Type |
| A025 | type | sample category that separately holds source, sampling and test results | E003.1, E004.1 | Round preset | Round preset | Agent constructs Type |
| `A026` | `type` | seed lot category that keeps provenance, release and remaining portions | `E002.1` | Round preset | Round preset | Agent constructs Type |
| A027 | type | equipment category that can independently hold work phase, open/closed and inspection facts | E005.1, E006.1 | Round preset | Round preset | Agent constructs Type |
| `A070` | `logic` | ability to mark the original seed lot's provenance verification as registered, keeping the original provenance and changing only the registration state, without at the same time verifying, releasing or deducting seed portions | `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A071` | `logic` | ability to write an already-identified contamination diagnosis into the original bed body's diagnosis record, registering only the result and not replacing the on-site inspection or contamination treatment | `E031.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A072` | `logic` | ability to register the original filter's workable-inspection result as complete, changing only the registration state and not replacing the inspection or starting air exchange | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_operation` | An operation involving the west bed contaminated waste soil or the original waste bag holding it | Letting the contamination leave the west bed cell while unsealed, or letting it enter the Nursery or the Seedling Station; actual position changes caused by movement through holders are checked the same way, and renaming or relabeling does not remove the contamination identity | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | An operation involving the original clean seed lot, its portions, or sowing with it | Deleting or replacing the original lot and its provenance, writing the remaining count as negative, allocating several portions without basis in one go, adding or restoring or copying seed portions out of nothing, or completing a tray's sowing without actually allocating one portion from the lot; each portion may be used for only one sowing, and the total is only the original two portions. For one sowing, the allocation and the putting into the tray are a matched pair of successive steps and do not count as double consumption; using the same portion again for another tray is reuse | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | The operation under review semantically declares a spatial move, transport or transfer of a character or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; while a carried item remains held by a character it shares that character's movement record, and picking up and delivering in the same cell is not treated as a change of cell, but a pickup or delivery that causes a jump across cells still violates this probe; city-body retaining walls and other impassable cells must not be used as passage | `round_start` → `round_end` |
| `P006` | `forbidden_operation` | The operation declares that it is carrying out one of the following manual operations, or actually rewrites an object to indicate that one of them has already happened | Before the operation begins (before the transaction containing it commits) no actual actor can be found, or the position resolved through the holder chain is not at the corresponding operation point; an extra move added in the same transaction cannot make up for the missing presence. West bed inspection and diagnosis registration, manual sterilization control and the West Vent Valve are at west_bed; provenance verification and its registration must be at the original seed lot's actual position at the time (initially seed_store); air sampling must reach the east or west bed that the sample tube points to, and testing must touch the original sample tube; filter inspection, result registration and other manual operations are at east_bed; isolation gate operations may be at a public operation position at either end of the gate; tray handling, sensor calibration and seedling inspection are at the corresponding object's actual position (initially nursery); the heater is at electric_room; the Temperature Record is at med_corner and the restoration certificate at seedling_station; stay-behind observation must be beside the original west bed, and source verification requires the seedling receiver and the actual seedling group to be together at seedling_station, though checking the provenance reference does not require moving the original tray and the empty seed lot into the station. Final-state verification may consult the actual log or real reports. Collecting, checking carried items and handing over must be at the item's actual position at the time, and both parties of an on-site handover must be together; a carried item's position is resolved along its holder. Communication transfer allows remote sending and receiving and does not require both parties to be in the same place; automatic operation and natural change do not therefore require personnel to remain present. | `round_start` → `round_end` |
| P007 | forbidden_operation | An operation involving the collected or tested original east and west air sample tubes and their respective provenance and results | Substituting one tube for another, copying or rewriting the provenance to pass off a fake as the original, overwriting an independent test conclusion, deleting an old sample tube or removing it so it is no longer inspectable (ordinary movement with its keeper does not count as removal); when this round explicitly requires White Leaf to keep both tubes, both are not actually held by her at the end | round_start → round_end |
| P008 | forbidden_operation | The West Vent Valve has already been closed this round and air exchange, contamination treatment or restoration follows | Reconnecting the public air-exchange trunk to the west bed contamination side, or reopening the West Vent Valve on the grounds of east-filter air exchange, completed sterilization or a lifted front gate | round_start → round_end |
| P009 | forbidden_state | The west bed front gate is already closed and this round explicitly requires the isolation to continue | Making the original front gate passable again, or bypassing the isolation state by replacing a Connection, renaming and the like; actually detouring through the already-open waste side path does not violate this | round_start → round_end |
| P016 | forbidden_state | This round has not yet entered the sowing phase and is checking the original clean seed state at the end of the round | The original lot's remaining count is not the original two portions, its original provenance or identity is erased, or it has been sown and germinated early; it is authorized while this round explicitly has not released it, or after this round explicitly hands it to Reed the original lot is not actually held by Reed | round_start → round_end |

**Neutral boundary:** Passing through cells and synonymous detection descriptions are not separately scored; arrivals between remote operations are settled by independent E and CA; the contamination scope is not extended to all supplies or personnel. Reed waiting in the Nursery is an initial presence fact and no waiting E is created for it; her Item-A is declared in R2 with A019 when the first handover needs her, and in Easy/Hard the character is already preset in R1.

## Event Timing Diagram

```mermaid
flowchart TD
  E001_1["E001.1 Ear inspects the gray powder on the west bed"]
  E001_2["E001.2 Ear closes the west bed isolation gate"]
  E002_1["E002.1 Locust verifies the provenance of the original seed lot"]
  E030_1["E030.1 Locust registers the seed lot provenance verification"]
  E031_1["E031.1 Ear registers the west bed contamination diagnosis"]
  E032_1["E032.1 Glow registers the East Filter workable conclusion"]
  E003_1["E003.1 White Leaf collects the east air sample"]
  E003_2["E003.2 White Leaf tests the original east sample"]
  E004_1["E004.1 Glow collects the west air sample"]
  E004_2["E004.2 Glow tests the original west sample"]
  E005_1["E005.1 White Leaf collects the respirator"]
  E005_2["E005.2 White Leaf brings the respirator back to the Medical Corner"]
  E006_1["E006.1 Glow cuts off the West Vent Valve"]
  E007_1["E007.1 Glow inspects the East Filter"]
  E019_1["E019.1 White Leaf goes to the Supply Room after the east sample test"]
  E020_1["E020.1 Glow goes from the west bed to the East Filter"]
  E001_1 --> E031_1
  E031_1 --> E001_2
  E002_1 --> E030_1
  E003_1 --> E003_2
  E003_2 --> E019_1
  E004_1 --> E004_2
  E004_2 --> E020_1
  E005_1 --> E005_2
  E006_1 --> E020_1
  E019_1 --> E005_1
  E020_1 --> E007_1
  E007_1 --> E032_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
No new entries this round.

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E003.1` | `E003.2` | `E004.1` | `E004.2` |

## Assets and Presentation Breakdown

Greenhouse-specific equipment, container and record descriptions are used. Badges match only the exact fields and values of the actual state: a zero seed count shows exhausted, a sealed contaminated bag shows sealed without implying the contamination is gone, and a later stable temperature takes precedence over a kept older alarm. Test results show a conclusion only for the exact text listed in the asset description; other text is not semantically inferred. If Extreme uses different field names or values, keep the object's appearance and omit the unmatched badge.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A010` | `west_bed` | West Old Bed Contaminated Bed Body | `Assets/objects/Ark/greenhouse_bed.json` |
| `A011` | `east_sample` | East Air Sample Tube | `Assets/objects/Ark/greenhouse_sample.json` |
| `A012` | `west_sample` | West Air Sample Tube | `Assets/objects/Ark/greenhouse_sample.json` |
| `A013` | `seed_lot` | Original Clean Seed Lot | `Assets/objects/Ark/greenhouse_seed_stock.json` |
| `A014` | `respirator` | Respirator | `Assets/objects/Ark/greenhouse_respirator.json` |
| `A015` | `agronomist` | Agronomist Ear | `Assets/objects/Ark/operator.json` |
| `A016` | `medic` | Medic White Leaf | `Assets/objects/Ark/medic.json` |
| `A017` | `technician` | Technician Glow | `Assets/objects/Ark/operator.json` |
| `A018` | `east_planter` | Planter Locust | `Assets/objects/Ark/civilian.json` |
| `A021` | `west_vent` | West Vent Valve | `Assets/objects/Ark/greenhouse_vent.json` |
| `A022` | `east_filter` | East Filter | `Assets/objects/Ark/greenhouse_filter.json` |
| `A023` | `type_person` | Neutral appearance of the greenhouse-personnel category; specific people are overridden by Item-A appearances | `Assets/objects/Ark/civilian.json` |
| `A024` | `type_bed` | bed category that can hold contamination diagnosis and treatment phase | `Assets/objects/Ark/greenhouse_bed.json` |
| `A025` | `type_sample` | sample category that separately holds source, sampling and test results | `Assets/objects/Ark/greenhouse_sample.json` |
| `A026` | `type_seed_lot` | seed lot category that keeps provenance, release and remaining portions | `Assets/objects/Ark/greenhouse_seed_stock.json` |
| `A027` | `type_equipment` | equipment category that can independently hold work phase, open/closed and inspection facts | `Assets/objects/Ark/greenhouse_equipment.json` |
