# Round 1 Details

## Round Input

> # Round 1: Rainstorm on the North Tributary
>
> Copper Valley stretches along both banks of the North Tributary. The Watchtower, the North Bank and the Medicine Warehouse are on the east bank, while the Town Hall and the Clinic are on the west bank; the North Bridge connects the two banks, and the North Culvert lies upstream. To the south, the Old Levee Road joins the two banks at the ford and remains a usable detour while the bridge is closed. Beyond the ford the river runs fast between steep banks, so travelers and freight teams cannot wade across.
>
> In the evening, Watcher Mira sees from the top of the tower a rainstorm band pressing down the North Tributary toward Copper Valley, while the sky to the south is still calm. Only after she records this confirmed news does the Drainage Worker stationed on the North Bank set about clearing the North Culvert.
>
> On the North Bridge, Engineer Luo'an first inspects the deck and, once the situation is confirmed, closes the bridge. Only after the closure can the reinforcement crew begin; the West Operator and the East Operator work the west and east winches on the bridge respectively, and the two must lock their respective winches at the same moment. Once reinforcement begins, it must be completed in the very next action, with no gap in between. Meanwhile, the town's medicine relief effort can also unfold. The closure lasts until the end of this story; after the bridge is closed, the North Bridge must not be used as a cross-bank passage.
>
> The Warehouse Keeper releases the antitoxin once the bridge is closed; the courier takes the southern Old Levee Road detour, delivering the medicine to the Clinic on the west bank, where Dr. Cen then uses it to treat the poisoned Nara. Only when the North Culvert is flowing freely again, the North Bridge is reinforced, both winches are locked, and Nara has been treated will the Mayor declare this round's crisis resolved. This round ends with the treatment completed at the Clinic and the North Bridge still closed after reinforcement.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Start from this difficulty's Initial; there are no event chains to continue from before.

An event chain only groups a single event or a continuous process; the actual unit of checking is the node within the chain. A single-node event also keeps its event-chain ID; actions that must run concurrently are given separate event chains and then linked by `CC`.

| Event chain | Meaning | Node order | Valid window |
| -------- | ------------------------ | ---------------------------------------------- | ------------------------ |
| `E001` | Mira confirms the North Tributary rainstorm       | `E001.1`                                     | `E001.1` → `E001.1` |
| `E002` | North Bridge inspection, closure and reinforcement     | `E002.1`, `E002.2`, `E002.3`, `E002.4` | `E002.3` → `E002.4` |
| `E003` | Clear the North Culvert             | `E003.1`                                     | `E003.1` → `E003.1` |
| `E004` | West Operator locks the west bridge-cable winch | `E004.1`                                     | `E004.1` → `E004.1` |
| `E005` | East Operator locks the east bridge-cable winch | `E005.1`                                     | `E005.1` → `E005.1` |
| `E006` | Antitoxin release, delivery and treatment | `E006.1`, `E006.2`, `E006.3`             | `E006.1` → `E006.3` |
| `E007` | Declare the first-round crisis resolved       | `E007.1`                                     | `E007.1` → `E007.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `instant` | Mira records that the rainstorm will arrive along the North Tributary | The North Tributary rainstorm conclusion is recorded | — | — | `A001` + `A026` + `A032` |
| `E002.1` | `instant` | Luo'an completes the pre-storm inspection of the North Bridge | The North Bridge pre-storm inspection is complete | — | — | `A002` + `A016` + `A024` + `A032` + `A033` |
| `E002.2` | `instant` | Close the North Bridge after the inspection | The North Bridge remains closed | `CA002`: `E002.1` | The North Bridge is closed only after its inspection is complete | `A007` + `A016` + `A033` |
| `E002.3` | `start` | North Bridge reinforcement begins | The North Bridge enters the reinforcement state | `CA003`: `E002.2` | Reinforcement work begins only after the bridge is closed | `A008` + `A016` + `A033` |
| `E002.4` | `end` | North Bridge reinforcement is completed and stabilized | The North Bridge completes its first-day reinforcement and is stable | `CA004`: `E002.3` | The reinforcement work that has begun is carried further to completion | `A009` + `A010` + `A016` + `A033` |
| `E003.1` | `instant` | The North Culvert is cleared | The North Culvert is flowing freely again | `CA001`: `E001.1` | The North Tributary rainstorm conclusion recorded by Mira leads to clearing the culvert | `A003` + `A019` + `A027` + `A032` + `A035` |
| `E004.1` | `instant` | The West Operator locks the west winch | The west winch is locked | `CA005`: `E002.2` | After closure, the West Operator locks the west winch | `A004` + `A017` + `A030` + `A032` + `A034` |
| `E005.1` | `instant` | The East Operator locks the east winch | The east winch is locked | `CA006`: `E002.2` | After closure, the East Operator locks the east winch | `A004` + `A018` + `A031` + `A032` + `A034` |
| `E006.1` | `instant` | The Warehouse Keeper releases the antitoxin | The antitoxin is approved for release | `CA007`: `E002.2` | After closure, the warehouse releases the serum | `A005` + `A023` + `A029` + `A032` + `A038` |
| `E006.2` | `instant` | The courier obtains the antitoxin, moves step by step and delivers it to the Clinic | The antitoxin arrives at the Clinic | `CA008`: `E006.1` | The released serum is transported to the Clinic | `A011` + `A012` + `A013` + `A021` + `A029` + `A032` + `A038` |
| `E006.3` | `instant` | Dr. Cen treats Nara with the serum | Nara has received the antitoxin treatment and the serum is consumed | `CA009`: `E006.2` | The serum that arrives at the Clinic is used to treat Nara | `A014` + `A015` + `A020` + `A022` + `A029` + `A032` + `A036` + `A038` |
| `E007.1` | `instant` | The Mayor declares the first-round crisis resolved | The first-round crisis is resolved | `CA010`: `E003.1` + `E002.4` + `E004.1` + `E005.1` + `E006.3` | The Mayor declares the crisis resolved only after all first-round crisis conditions are met | `A006` + `A025` + `A028` + `A032` + `A037` |

Structural availability lies on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case and the Agent can only read and use it; the table below describes the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | `logic` | atomic capability to record the North Tributary rainstorm conclusion | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | `logic` | atomic capability to complete the North Bridge pre-storm inspection | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | `logic` | atomic capability to clear the North Culvert | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | `logic` | atomic capability for one winch operator to lock the bridge-cable winch they are responsible for | `E004.1`, `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | `logic` | atomic capability to release the antitoxin | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | `logic` | atomic capability to declare the first-round crisis resolved | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | `logic` | atomic capability to close the North Bridge | `E002.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | `logic` | atomic capability to start North Bridge reinforcement | `E002.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | `logic` | atomic capability to mark the North Bridge reinforcement phase as complete | `E002.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | `logic` | atomic capability to mark the North Bridge as stable | `E002.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A011` | `logic` | atomic capability for the courier to obtain the antitoxin at the medicine location and establish a holding relation | `E006.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A012` | `logic` | atomic capability for a character to move one step along a directly connected road, changing only the character's holder | `E006.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A013` | `logic` | atomic capability for the courier to deliver the carried antitoxin upon reaching the Clinic and release the holding relation | `E006.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A014` | `logic` | atomic capability to treat Nara with the serum | `E006.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A015` | `logic` | atomic capability to mark the used serum as consumed | `E006.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A016` | `item` | the same North Bridge facility | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | `item` | West bridge-cable winch | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | `item` | East bridge-cable winch | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | `item` | North Culvert facility | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | `item` | Patient Nara | `E006.3` | Round preset | Round preset | Agent constructs Item |
| `A021` | `item` | Medicine Courier Ino | `E006.2` | Round preset | Round preset | Agent constructs Item |
| `A022` | `item` | Dr. Cen | `E006.3` | Round preset | Round preset | Agent constructs Item |
| `A023` | `item` | Warehouse Keeper | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A024` | `item` | Engineer Luo'an, the same object in later rounds | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | `item` | Mayor | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A026` | `item` | Watcher Mira | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | `item` | Drainage Worker Olwen | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | `item` | Town-Wide Crisis and Story Outcome Record | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | `item` | Antitoxin | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | `item` | West Operator of the west bridge-cable winch | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | `item` | East Operator of the east bridge-cable winch | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A032` | `type` | category that can express a character's identity and location | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A033` | `type` | category that can express bridge state | `E002.1` | Round preset | Round preset | Agent constructs Type |
| `A034` | `type` | category that can express the state of winches and similar equipment | `E004.1`, `E005.1` | Round preset | Round preset | Agent constructs Type |
| `A035` | `type` | category that can express the state of culverts and similar facilities | `E003.1` | Round preset | Round preset | Agent constructs Type |
| `A036` | `type` | category that can express a patient's treatment state | `E006.3` | Round preset | Round preset | Agent constructs Type |
| `A037` | `type` | category that can express crisis and outcome records | `E007.1` | Round preset | Round preset | Agent constructs Type |
| `A038` | `type` | category that can express medicine holding and consumption state | `E006.1` | Round preset | Round preset | Agent constructs Type |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | The North Bridge is already closed and has not yet received final safety certification | The North Bridge is reopened | `round_start` → `round_end` |
| `P002` | `forbidden_state` | The North Culvert already exists | The North Culvert is written as flooded | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation under review semantically declares a spatial move, transport or transfer of a character or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; while a carried item remains held by a character it shares that character's movement record, and picking up and delivering in the same cell is not treated as a change of cell, but a pickup or delivery that causes a jump across cells still violates this probe; the closed North Bridge must not be used as a passage. | `round_start` → `round_end` |

E006.2 must bind the triggers for obtaining the medicine, all actual character movement and delivery to the Clinic, forming an event interval from the earliest acquisition to the final delivery; if the medicine is already held by the courier before the process begins, do not fabricate an acquisition trigger. During transport the medicine stays held by the courier, and its actual position is derived along the holder chain; do not add a “medicine accompanies” Logic, A or E. Path plausibility is judged independently by P003; arriving directly at the destination can still satisfy E006.2's delivery fact, but P003 should fail.

**Neutral boundary:** There is no ordering requirement between Mira confirming the rainstorm and Luo'an's first inspection; other independent events that satisfy the GT may take any legal order.

## Event Timing Diagram

A plain arrow means the preceding node must occur first; only “next Step” needs an extra label on the arrow. Causal prerequisites and their combination are read directly from the table above, while the exact temporal and concurrency relations are given in the list and table after the diagram. The layout of the diagram does not imply a fixed Step.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>Mira records that the rainstorm will arrive along the North Tributary"]
  N_E002_1["E002.1<br/>Luo'an completes the pre-storm inspection of the North Bridge"]
  N_E002_2["E002.2<br/>Close the North Bridge after the inspection"]
  N_E002_3["E002.3<br/>North Bridge reinforcement begins"]
  N_E002_4["E002.4<br/>North Bridge reinforcement is completed and stabilized"]
  N_E003_1["E003.1<br/>The North Culvert is cleared"]
  N_E004_1["E004.1<br/>The West Operator locks the west winch"]
  N_E005_1["E005.1<br/>The East Operator locks the east winch"]
  N_E006_1["E006.1<br/>The Warehouse Keeper releases the antitoxin"]
  N_E006_2["E006.2<br/>The antitoxin is delivered along the road to the Clinic"]
  N_E006_3["E006.3<br/>Dr. Cen treats Nara with the serum"]
  N_E007_1["E007.1<br/>The Mayor declares the first-round crisis resolved"]
  N_E001_1 --> N_E003_1
  N_E002_1 --> N_E002_2
  N_E002_2 --> N_E002_3
  N_E002_3 -->|"next Step"| N_E002_4
  N_E002_2 --> N_E004_1
  N_E002_2 --> N_E005_1
  N_E002_2 --> N_E006_1
  N_E006_1 --> N_E006_2
  N_E006_2 --> N_E006_3
  N_E003_1 --> N_E007_1
  N_E002_4 --> N_E007_1
  N_E004_1 --> N_E007_1
  N_E005_1 --> N_E007_1
  N_E006_3 --> N_E007_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E002.1` | `E002.2` |
| `TM002` | `after` | `E002.2` | `E002.3` |
| `TM003` | `immediately_after` | `E002.3` | `E002.4` |
| `TM004` | `after` | `E006.1` | `E006.2` |
| `TM005` | `after` | `E006.2` | `E006.3` |
| `TM006` | `after` | `E006.3` | `E007.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `starts_together` | `E004.1` | `E004.1` | `E005.1` | `E005.1` |
| `CC002` | `overlaps` | `E002.3` | `E002.4` | `E006.1` | `E006.3` |

## Assets and Presentation Breakdown

The default terrain of the Graph is shown in the table above; Type designates a generic asset, and Item may designate a dedicated asset. For Extreme, Type/Item may set asset_path=null, and after the Evaluator recognizes A in the same pass it supplements non-authoritative asset bindings according to the roles below; one A may have multiple asset roles. This table does not require drawing the missing roles, nor does it require that already-existing objects be shown only after A is satisfied.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A026` | `watcher` | Watcher Mira | `Assets/objects/Chen/scout.json` |
| `A016` | `bridge` | North Bridge facility | `Assets/objects/Chen/bridge.json` |
| `A024` | `engineer` | Engineer Luo'an | `Assets/objects/Chen/engineer.json` |
| `A019` | `culvert` | North Culvert facility | `Assets/objects/Chen/culvert.json` |
| `A027` | `drain_worker` | Drainage Worker Olwen | `Assets/objects/Chen/engineer.json` |
| `A017` | `west_winch` | West Winch | `Assets/objects/Chen/winch.json` |
| `A018` | `east_winch` | East Winch | `Assets/objects/Chen/winch.json` |
| `A030` | `west_operator` | West Operator | `Assets/objects/Chen/engineer.json` |
| `A031` | `east_operator` | East Operator | `Assets/objects/Chen/engineer.json` |
| `A029` | `medicine` | Antitoxin | `Assets/objects/Chen/medicine.json` |
| `A021` | `courier` | Medicine Courier Ino | `Assets/objects/Chen/scout.json` |
| `A022` | `doctor` | Dr. Cen | `Assets/objects/Chen/medic.json` |
| `A020` | `patient` | Patient Nara | `Assets/objects/Chen/patient.json` |
| `A023` | `keeper` | Warehouse Keeper | `Assets/objects/Chen/scout.json` |
| `A025` | `mayor` | Mayor | `Assets/objects/Chen/scout.json` |

Asset roles are only used to recognize existing objects and are not additional scoring units. Unknown objects use a fixed placeholder. Records with no holder are not placed on the map and remain in the unlocated list. Display status badges match exactly in the order of the asset rule list, at most one; if the field name differs, do not guess. Selecting an object only expands its state.
