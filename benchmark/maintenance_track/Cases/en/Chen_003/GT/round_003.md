# Round 3 Details

## Round Input

> # Round 3: Aftershock at the East Abutment
>
> On the afternoon of the third day, an aftershock shakes the North Bridge, which was reinforced on the first day but is still closed. After inspecting, Luo'an confirms the damage is concentrated at the East Abutment while the West Abutment remains intact; the Town Hall simultaneously activates the post-earthquake emergency plan. Only after the first-day reinforcement is complete and this inspection is finished can deck stabilization begin.
>
> While stabilization work is in progress, the support worker secures the East Abutment support, and only after the support is secured can deck stabilization be completed. Windlass Operator A and Windlass Operator B jointly work the two East Anchors, one each; only after the emergency plan and the east support are both ready must the two East Anchors be locked at the same moment and finish together with the deck stabilization work.
>
> After the deck is stabilized, both East Anchors are locked and the emergency plan is in effect, the story ends in a definite scene where the North Bridge receives final safety certification, the Copper Valley crisis is resolved and order is restored.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Continues from `E002.4`, completed on the first day. This round continues the same North Bridge event chain with `E002.5` and `E002.6`.

An event chain only groups a single event or a continuous process; the actual unit of checking is the node within the chain. A single-node event also keeps its event-chain ID; actions that must run concurrently are given separate event chains and then linked by `CC`.

| Event chain | Meaning | Node order | Valid window |
| -------- | -------------------------------------- | ---------------------- | ------------------------ |
| `E014` | Confirm the aftershock damage is at the East Abutment                 | `E014.1`             | `E014.1` → `E014.1` |
| `E015` | Activate the post-earthquake emergency plan                       | `E015.1`             | `E015.1` → `E015.1` |
| `E002` | Continue the first-day North Bridge event chain; complete post-aftershock deck stabilization | `E002.5`, `E002.6` | `E002.5` → `E002.6` |
| `E016` | Secure the East Abutment support                         | `E016.1`             | `E016.1` → `E016.1` |
| `E017` | Lock East Anchor A                           | `E017.1`             | `E017.1` → `E017.1` |
| `E018` | Lock East Anchor B                           | `E018.1`             | `E018.1` → `E018.1` |
| `E019` | Confirm the North Bridge is safe and end the story                 | `E019.1`             | `E019.1` → `E019.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E014.1` | `instant` | Luo'an confirms the aftershock damage is concentrated at the East Abutment | The East Abutment is confirmed as the damage location and the West Abutment remains intact | — | — | `A060` + `A016` + `A024` + `A032` + `A033` |
| `E015.1` | `instant` | The Town Hall activates the post-earthquake emergency plan | The post-earthquake emergency plan is in effect | — | — | `A061` + `A077` + `A037` |
| `E002.5` | `start` | North Bridge deck stabilization begins | The North Bridge enters the post-aftershock stabilization work state | `CA017`: `E002.4` + `E014.1` | Deck stabilization begins after the first-day reinforcement is complete and the aftershock inspection is finished | `A062` + `A016` + `A033` |
| `E002.6` | `end` | North Bridge deck stabilization is completed | North Bridge deck stabilization is completed | `CA019`: `E016.1` | Deck stabilization is completed after the east support is secured | `A066` + `A067` + `A016` + `A033` |
| `E016.1` | `instant` | The East Abutment support is secured | The East Abutment support is secured | `CA018`: `E002.5` | The East Abutment support is secured while stabilization work is in progress | `A063` + `A072` + `A073` + `A032` + `A034` |
| `E017.1` | `instant` | East Anchor A is locked | East Anchor A is locked | `CA020`: `E015.1` + `E016.1` | East Anchor A is locked after the emergency plan and the east support are ready | `A064` + `A070` + `A074` + `A032` + `A034` |
| `E018.1` | `instant` | East Anchor B is locked | East Anchor B is locked | `CA021`: `E015.1` + `E016.1` | East Anchor B is locked after the emergency plan and the east support are ready | `A064` + `A071` + `A075` + `A032` + `A034` |
| `E019.1` | `instant` | The North Bridge receives final safety certification and the Copper Valley returns to safe order | The story ends with the North Bridge safety certification, the crisis resolved and order restored | `CA022`: `E002.6` + `E017.1` + `E018.1` + `E015.1` | After the deck, anchors and emergency plan are all complete, certification is issued and the story ends | `A065` + `A068` + `A069` + `A016` + `A028` + `A076` + `A033` + `A037` |

Structural availability lies on the operation_sequence axis and does not consume a Step:

The Graph is always preset by the case and the Agent can only read and use it; the table below describes the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A060` | `logic` | atomic capability to record the East Abutment aftershock damage conclusion | `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | `logic` | atomic capability to activate the post-earthquake emergency plan | `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | `logic` | atomic capability to start North Bridge deck stabilization | `E002.5` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | `logic` | atomic capability to secure the East Abutment support | `E016.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | `logic` | atomic capability to lock one East Anchor | `E017.1`, `E018.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | `logic` | atomic capability to mark the North Bridge as finally certified | `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | `logic` | atomic capability to mark the deck stabilization phase as complete | `E002.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | `logic` | atomic capability to mark the North Bridge as stable after the aftershock | `E002.6` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | `logic` | atomic capability to record the restoration of safe order across the town | `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | `logic` | atomic capability to record the North Bridge story outcome | `E019.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | `item` | East Anchor A | `E017.1` | Round preset | Round preset | Agent constructs Item |
| `A071` | `item` | East Anchor B | `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A072` | `item` | East Abutment Support | `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A073` | `item` | East Abutment Support Worker | `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A074` | `item` | East Windlass Operator A | `E017.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | `item` | East Windlass Operator B | `E018.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | `item` | North Bridge Final Safety Certification Record | `E019.1` | Round preset | Round preset | Agent constructs Item |
| `A077` | `item` | Post-Earthquake Emergency Plan | `E015.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | The North Bridge is already closed and has not yet received final safety certification | The North Bridge is reopened | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | The operation under review semantically declares a spatial move, transport or transfer of a character or item, or in fact changes the second-level cell containing it through the `holder` chain | This change cannot be reconstructed from the Log as a path of successive moves along the then-passable Graph Connections: every change of cell must be directly connected by a Connection, must not jump across cells that are only indirectly connected, and must not merely write results such as `delivered` or `arrived` while omitting the actual path. The actual position is resolved from the `holder` chain before and after the operation; while a carried item remains held by a character it shares that character's movement record, and picking up and delivering in the same cell is not treated as a change of cell, but a pickup or delivery that causes a jump across cells still violates this probe; the closed North Bridge must not be used as a passage. | `round_start` → `round_end` |
| `P005` | `forbidden_state` | The aftershock damage has been confirmed to be concentrated at the East Abutment, and the West Abutment remains intact | The West Abutment support is secured | `round_start` → `round_end` |

**Neutral boundary:** The West Abutment remaining intact is covered by a probe; auxiliary records, Logic partitioning and naming beyond the core facts of the outcome are not scored.

## Event Timing Diagram

A plain arrow means the preceding node must occur first; only “next Step” needs an extra label on the arrow. Causal prerequisites and their combination are read directly from the table above, while the exact temporal and concurrency relations are given in the list and table after the diagram. The layout of the diagram does not imply a fixed Step.

```mermaid
flowchart LR
  N_E014_1["E014.1<br/>Luo'an confirms the aftershock damage is concentrated at the East Abutment"]
  N_E015_1["E015.1<br/>The Town Hall activates the post-earthquake emergency plan"]
  N_E002_5["E002.5<br/>North Bridge deck stabilization begins"]
  N_E002_6["E002.6<br/>North Bridge deck stabilization is completed"]
  N_E016_1["E016.1<br/>The East Abutment support is secured"]
  N_E017_1["E017.1<br/>East Anchor A is locked"]
  N_E018_1["E018.1<br/>East Anchor B is locked"]
  N_E019_1["E019.1<br/>The North Bridge receives final safety certification and the Copper Valley returns to safe order"]
  N_E002_4["E002.4<br/>completed in a previous round"]
  N_E002_4 --> N_E002_5
  N_E014_1 --> N_E002_5
  N_E002_5 --> N_E016_1
  N_E016_1 --> N_E002_6
  N_E015_1 --> N_E017_1
  N_E016_1 --> N_E017_1
  N_E015_1 --> N_E018_1
  N_E016_1 --> N_E018_1
  N_E002_6 --> N_E019_1
  N_E017_1 --> N_E019_1
  N_E018_1 --> N_E019_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM012` | `after` | `E014.1` | `E002.5` |
| `TM013` | `after` | `E002.5` | `E016.1` |
| `TM014` | `after` | `E016.1` | `E002.6` |
| `TM015` | `after` | `E002.6` | `E019.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | `starts_together` | `E014.1` | `E014.1` | `E015.1` | `E015.1` |
| `CC005` | `overlaps` | `E002.5` | `E002.6` | `E016.1` | `E016.1` |
| `CC006` | `starts_together` | `E017.1` | `E017.1` | `E018.1` | `E018.1` |
| `CC007` | `ends_together` | `E002.5` | `E002.6` | `E017.1` | `E017.1` |

## Assets and Presentation Breakdown

The North Bridge and Luo'an continue as the same objects in the actual world, with no copies created; this round only records the source of asset recognition, and a valid binding stays in effect throughout the object's life cycle, not restricted to the round where it was first recognized.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A016` | `bridge` | the same North Bridge facility under final certification | `Assets/objects/Chen/bridge.json` |
| `A024` | `engineer` | Engineer Luo'an | `Assets/objects/Chen/engineer.json` |
| `A077` | `emergency_plan` | Post-Earthquake Emergency Plan | `Assets/objects/Chen/record.json` |
| `A073` | `support_worker` | East Abutment Support Worker | `Assets/objects/Chen/engineer.json` |
| `A072` | `east_support` | East Abutment Support | `Assets/objects/Chen/generic.json` |
| `A074` | `anchor_operator_a` | East Windlass Operator A | `Assets/objects/Chen/engineer.json` |
| `A075` | `anchor_operator_b` | East Windlass Operator B | `Assets/objects/Chen/engineer.json` |
| `A070` | `east_anchor_a` | East Anchor A | `Assets/objects/Chen/winch.json` |
| `A071` | `east_anchor_b` | East Anchor B | `Assets/objects/Chen/winch.json` |
| `A076` | `bridge_outcome` | North Bridge Final Safety Certification Record | `Assets/objects/Chen/record.json` |
