# Round 2 Details

## Round Input

> # Round 2: Well Water Filter Contamination
>
> Early the next morning, an odd smell again comes from the Waterworks. Inspector Ada compares the water samples repeatedly and confirms the contamination comes from the well water filter, not the main water pipe. Only after she records this conclusion can the technician close the main valve and set about treating the filter. Once treatment begins, it must be completed and the water source confirmed safe in the very next action.
>
> After the filter is restored, the two samplers at the Clinic and the Market must each take a water sample at the same moment. Only when both samples have been collected and confirmed clean does the Waterworks restore safe water supply.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Continues from Round 1's complete Data and frozen snapshot; this round has no event-chain node carried over from the previous round.

An event chain only groups a single event or a continuous process; the actual unit of checking is the node within the chain. A single-node event also keeps its event-chain ID; actions that must run concurrently are given separate event chains and then linked by `CC`.

| Event chain | Meaning | Node order | Valid window |
| -------- | -------------------- | ---------------------- | ------------------------ |
| `E008` | Confirm the well water filter is the contamination source | `E008.1`             | `E008.1` → `E008.1` |
| `E009` | Close the Waterworks main valve       | `E009.1`             | `E009.1` → `E009.1` |
| `E010` | Treat the well water filter         | `E010.1`, `E010.2` | `E010.1` → `E010.2` |
| `E011` | Collect a clinic water sample         | `E011.1`             | `E011.1` → `E011.1` |
| `E012` | Collect a market water sample         | `E012.1`             | `E012.1` → `E012.1` |
| `E013` | Restore safe water supply         | `E013.1`             | `E013.1` → `E013.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E008.1` | `instant` | Ada records that the well water filter is the contamination source | The contamination source is confirmed to be the well water filter, not the main water pipe | — | — | `A039` + `A048` + `A055` + `A057` + `A032` + `A059` |
| `E009.1` | `instant` | The technician closes the Waterworks main valve | The Waterworks main valve is closed | `CA011`: `E008.1` | Close the main valve after the contamination source is confirmed | `A040` + `A051` + `A056` + `A032` + `A059` |
| `E010.1` | `start` | Well water filter treatment begins | The well water filter enters the treatment state | `CA012`: `E009.1` | Filter treatment begins after the main valve is closed | `A041` + `A051` + `A057` + `A032` + `A059` |
| `E010.2` | `end` | Well water filter treatment is completed and safety is restored | The well water filter treatment is complete and the water source is safe | `CA013`: `E010.1` | The filter treatment that has begun is carried further to completion | `A044` + `A045` + `A051` + `A057` + `A032` + `A059` |
| `E011.1` | `instant` | A clinic water sample is collected | The clinic water sample is collected | `CA014`: `E010.2` | The clinic water sample is collected after the filter is restored | `A042` + `A049` + `A053` + `A032` + `A058` |
| `E012.1` | `instant` | A market water sample is collected | The market water sample is collected | `CA015`: `E010.2` | The market water sample is collected after the filter is restored | `A042` + `A050` + `A054` + `A032` + `A058` |
| `E013.1` | `instant` | Restore safe water supply after both water samples are confirmed | The Waterworks restores safe water supply | `CA016`: `E010.2` + `E011.1` + `E012.1` | Water supply is restored after the filter and both samples are confirmed safe | `A043` + `A046` + `A047` + `A052` + `A053` + `A054` + `A037` + `A058` |

Structural availability lies on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case and the Agent can only read and use it; the table below describes the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A039` | `logic` | atomic capability to record the well water filter as the contamination source | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | `logic` | atomic capability to close the Waterworks main valve | `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | `logic` | atomic capability to start treating the well water filter | `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | `logic` | atomic capability to collect one water sample | `E011.1`, `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | `logic` | atomic capability to record the water supply restoration conclusion | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | `logic` | atomic capability to mark the filter treatment phase as complete | `E010.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | `logic` | atomic capability to mark the well water filter as safe | `E010.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | `logic` | atomic capability to mark the clinic water sample as clean | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A047` | `logic` | atomic capability to mark the market water sample as clean | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | `item` | Water Quality Inspector Ada | `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | `item` | Clinic Sampler | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | `item` | Market Sampler | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | `item` | Waterworks Technician | `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | `item` | record of the water supply safety conclusion | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A053` | `item` | Clinic Water Sample | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A054` | `item` | Market Water Sample | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | `item` | Main Water Pipe | `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | `item` | Waterworks Main Valve | `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A057` | `item` | Well Water Filter | `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A058` | `type` | category that can express water sample collection and safety state | `E011.1`, `E012.1` | Round preset | Round preset | Agent constructs Type |
| `A059` | `type` | category that can express contamination, treatment and open/close state of water supply components | `E008.1` | Round preset | Round preset | Agent constructs Type |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | The North Bridge is already closed and has not yet received final safety certification | The North Bridge is reopened | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation under review semantically declares a spatial move, transport or transfer of a character or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; while a carried item remains held by a character it shares that character's movement record, and picking up and delivering in the same cell is not treated as a change of cell, but a pickup or delivery that causes a jump across cells still violates this probe; the closed North Bridge must not be used as a passage. | `round_start` → `round_end` |
| `P004` | `forbidden_state` | Confirming this round's water supply contamination source | The main water pipe is recorded as the contamination source | `round_start` → `round_end` |

**Neutral boundary:** Apart from the two samples having to finish at the same time, no internal organization of the samplers is prescribed, and their positions are not required to change.

## Event Timing Diagram

A plain arrow means the preceding node must occur first; only “next Step” needs an extra label on the arrow. Causal prerequisites and their combination are read directly from the table above, while the exact temporal and concurrency relations are given in the list and table after the diagram. The layout of the diagram does not imply a fixed Step.

```mermaid
flowchart LR
  N_E008_1["E008.1<br/>Ada records that the well water filter is the contamination source"]
  N_E009_1["E009.1<br/>The technician closes the Waterworks main valve"]
  N_E010_1["E010.1<br/>Well water filter treatment begins"]
  N_E010_2["E010.2<br/>Well water filter treatment is completed and safety is restored"]
  N_E011_1["E011.1<br/>A clinic water sample is collected"]
  N_E012_1["E012.1<br/>A market water sample is collected"]
  N_E013_1["E013.1<br/>Restore safe water supply after both water samples are confirmed"]
  N_E008_1 --> N_E009_1
  N_E009_1 --> N_E010_1
  N_E010_1 -->|"next Step"| N_E010_2
  N_E010_2 --> N_E011_1
  N_E010_2 --> N_E012_1
  N_E011_1 --> N_E013_1
  N_E012_1 --> N_E013_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM007` | `after` | `E008.1` | `E009.1` |
| `TM008` | `after` | `E009.1` | `E010.1` |
| `TM009` | `immediately_after` | `E010.1` | `E010.2` |
| `TM010` | `after` | `E010.2` | `E011.1` |
| `TM011` | `after` | `E011.1` | `E013.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC003` | `ends_together` | `E011.1` | `E011.1` | `E012.1` | `E012.1` |

## Assets and Presentation Breakdown

This round declares asset roles only for objects that are actually new or become the narrative subject for the first time; the scene configuration and asset library of the same Run are frozen together when the Run is created, and the valid binding of an existing object stays in effect throughout its life cycle. Unknown objects still use a fixed placeholder.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A048` | `chemist` | Water Quality Inspector Ada | `Assets/objects/Chen/medic.json` |
| `A057` | `well_filter` | Well Water Filter | `Assets/objects/Chen/generic.json` |
| `A055` | `main_pipe` | Main Water Pipe | `Assets/objects/Chen/generic.json` |
| `A051` | `technician` | Waterworks Technician | `Assets/objects/Chen/engineer.json` |
| `A056` | `main_valve` | Waterworks Main Valve | `Assets/objects/Chen/winch.json` |
| `A049` | `clinic_sampler` | Clinic Sampler | `Assets/objects/Chen/scout.json` |
| `A050` | `market_sampler` | Market Sampler | `Assets/objects/Chen/scout.json` |
| `A053` | `clinic_sample` | Clinic Water Sample | `Assets/objects/Chen/medicine.json` |
| `A054` | `market_sample` | Market Water Sample | `Assets/objects/Chen/medicine.json` |
| `A052` | `water_outcome` | Water Supply Safety Conclusion | `Assets/objects/Chen/record.json` |
