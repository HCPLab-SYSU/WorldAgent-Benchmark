# Li_009: Graph Breakdown

- Graph root: `willow_manor_graph`; name: Willow Brook Manor Map; description: Initial empty map of the midnight study theft case; `asset_path`: `null`
- Initial Graph: all three difficulties have only the root and empty connections.

Uses the same-region flat-top hexagonal axial coordinates, cell_size=1, and all connections are between adjacent cells. Blank space outside a cell is not a shortcut, and solid walls explicitly forbid entry. The study has only one entrance, the antechamber; an ordinary closed door is not the same as a sealed passage, and Round 3 closes the passage to preserve the scene while Round 4 reopens it from the outside. The flower house, beneath the window, the dark spot, and the outdoor garden rows are distinct cells; the corridor already exists in Round 1, and a corridor used in the current round is not deferred to the next round. The appearance of a cell does not mean it has been investigated.

## Round 1

The new adjacent cells expanded this round are as follows.

| Primary Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | New Second-Level Cells This Round |
| --- | --- | --- | --- | --- | --- | --- |
| willow_manor | willow_manor_graph | Willow Brook Manor | Manor buildings, corridors, and evidence courtyard | 1 | null | gate_house, gate_lane, hall_entry, manor_hall, study_lane, study_entry, study, maids_lane, maids_room, corridor, flower_lane, flower_gate, flower_window, flower_dark, study_wall, garden_wall |

| Second-Level Cell ID | Owning Primary Block | Name | Description | Axial Coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| gate_house | willow_manor | Gatehouse | The actual space cell of the gatehouse | (-3, 0) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| gate_lane | willow_manor | Gatehouse Lane | The actual space cell of the gatehouse lane | (-2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| hall_entry | willow_manor | Main Hall Outer Corridor | The actual space cell of the main hall outer corridor | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| manor_hall | willow_manor | Main Hall | The actual space cell of the main hall | (0, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| study_lane | willow_manor | Study Corridor West Section | The actual space cell of the study corridor west section | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| study_entry | willow_manor | Study Antechamber | The actual space cell of the study antechamber | (2, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| study | willow_manor | Study | The actual space cell of the study | (3, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| maids_lane | willow_manor | Servants' Quarters Outer Corridor | The actual space cell of the servants' quarters outer corridor | (-1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| maids_room | willow_manor | Servants' Quarters | The actual space cell of the servants' quarters | (-2, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| corridor | willow_manor | Corridor with Fresh Mud Traces | The actual space cell of the corridor with fresh mud traces | (1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| flower_lane | willow_manor | Flower House Connecting Corridor | The actual space cell of the flower house connecting corridor | (1, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| flower_gate | willow_manor | Flower House Front | The actual space cell of the flower house front | (1, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| flower_window | willow_manor | Beneath the Flower House Window | The actual space cell beneath the flower house window | (2, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| flower_dark | willow_manor | Flower House Dark Spot | The actual space cell of the flower house dark spot | (2, 4) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| study_wall | willow_manor | Study Outer Solid Wall | The actual space cell of the study outer solid wall | (3, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| garden_wall | willow_manor | Flower House Boundary Wall | The actual space cell of the flower house boundary wall | (3, 3) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| gate_house_gate_lane | gate_house | gate_lane | path | gate_house to gate_lane | Real doorway or path between adjacent cells | [] | true / true |
| gate_lane_hall_entry | gate_lane | hall_entry | path | gate_lane to hall_entry | Real doorway or path between adjacent cells | [] | true / true |
| hall_entry_manor_hall | hall_entry | manor_hall | path | hall_entry to manor_hall | Real doorway or path between adjacent cells | [] | true / true |
| hall_entry_maids_lane | hall_entry | maids_lane | path | hall_entry to maids_lane | Real doorway or path between adjacent cells | [] | true / true |
| maids_lane_maids_room | maids_lane | maids_room | path | maids_lane to maids_room | Real doorway or path between adjacent cells | [] | true / true |
| manor_hall_study_lane | manor_hall | study_lane | path | manor_hall to study_lane | Real doorway or path between adjacent cells | [] | true / true |
| study_lane_study_entry | study_lane | study_entry | path | study_lane to study_entry | Real doorway or path between adjacent cells | [] | true / true |
| study_entry_study | study_entry | study | path | study_entry to study | Real doorway or path between adjacent cells | [] | true / true |
| study_lane_corridor | study_lane | corridor | path | study_lane to corridor | Real doorway or path between adjacent cells | [] | true / true |
| corridor_flower_lane | corridor | flower_lane | path | corridor to flower_lane | Real doorway or path between adjacent cells | [] | true / true |
| flower_lane_flower_gate | flower_lane | flower_gate | path | flower_lane to flower_gate | Real doorway or path between adjacent cells | [] | true / true |
| flower_gate_flower_window | flower_gate | flower_window | path | flower_gate to flower_window | Real doorway or path between adjacent cells | [] | true / true |
| flower_window_flower_dark | flower_window | flower_dark | path | flower_window to flower_dark | Real doorway or path between adjacent cells | [] | true / true |

```mermaid
flowchart LR
  G_gate_house["Gatehouse<br/>gate_house<br/>(-3, 0)"]
  G_gate_lane["Gatehouse Lane<br/>gate_lane<br/>(-2, 0)"]
  G_hall_entry["Main Hall Outer Corridor<br/>hall_entry<br/>(-1, 0)"]
  G_manor_hall["Main Hall<br/>manor_hall<br/>(0, 0)"]
  G_study_lane["Study Corridor West Section<br/>study_lane<br/>(1, 0)"]
  G_study_entry["Study Antechamber<br/>study_entry<br/>(2, 0)"]
  G_study["Study<br/>study<br/>(3, 0)"]
  G_maids_lane["Servants' Quarters Outer Corridor<br/>maids_lane<br/>(-1, 1)"]
  G_maids_room["Servants' Quarters<br/>maids_room<br/>(-2, 2)"]
  G_corridor["Corridor with Fresh Mud Traces<br/>corridor<br/>(1, 1)"]
  G_flower_lane["Flower House Connecting Corridor<br/>flower_lane<br/>(1, 2)"]
  G_flower_gate["Flower House Front<br/>flower_gate<br/>(1, 3)"]
  G_flower_window["Beneath the Flower House Window<br/>flower_window<br/>(2, 3)"]
  G_flower_dark["Flower House Dark Spot<br/>flower_dark<br/>(2, 4)"]
  G_study_wall["Study Outer Solid Wall<br/>study_wall<br/>(3, 1)[Closed Wall]"]
  G_garden_wall["Flower House Boundary Wall<br/>garden_wall<br/>(3, 3)[Closed Wall]"]
  G_gate_house ---|path| G_gate_lane
  G_gate_lane ---|path| G_hall_entry
  G_hall_entry ---|path| G_manor_hall
  G_hall_entry ---|path| G_maids_lane
  G_maids_lane ---|path| G_maids_room
  G_manor_hall ---|path| G_study_lane
  G_study_lane ---|path| G_study_entry
  G_study_entry ---|path| G_study
  G_study_lane ---|path| G_corridor
  G_corridor ---|path| G_flower_lane
  G_flower_lane ---|path| G_flower_gate
  G_flower_gate ---|path| G_flower_window
  G_flower_window ---|path| G_flower_dark
```

## Round 2

The new adjacent cells expanded this round are as follows.

| Primary Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | New Second-Level Cells This Round |
| --- | --- | --- | --- | --- | --- | --- |
| willow_manor | willow_manor_graph | Willow Brook Manor | Manor buildings, corridors, and evidence courtyard | 1 | null | courtyard, service_lane, laundry, stable_lane, stable, kitchen_lane, kitchen, garden_path, garden_row_one, garden_row_two, garden_shed |

| Second-Level Cell ID | Owning Primary Block | Name | Description | Axial Coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| courtyard | willow_manor | Courtyard | The actual space cell of the courtyard | (0, 2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| service_lane | willow_manor | Service Yard Passage | The actual space cell of the service yard passage | (-1, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| laundry | willow_manor | Laundry Room | The actual space cell of the laundry room | (-2, 4) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| stable_lane | willow_manor | Stable Outer Road | The actual space cell of the stable outer road | (-1, 4) | road | [] | true / true | Assets/terrain/Li/road.json |
| stable | willow_manor | Stable | The actual space cell of the stable | (-1, 5) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| kitchen_lane | willow_manor | Kitchen Outer Road | The actual space cell of the kitchen outer road | (0, 4) | road | [] | true / true | Assets/terrain/Li/road.json |
| kitchen | willow_manor | Kitchen Back Door | The actual space cell of the kitchen back door | (0, 5) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| garden_path | willow_manor | Garden Main Path | The actual space cell of the garden main path | (0, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| garden_row_one | willow_manor | Garden First Row | The actual space cell of the garden first row | (-1, 2) | grass | [] | true / true | Assets/terrain/Li/grass.json |
| garden_row_two | willow_manor | Garden Second Row | The actual space cell of the garden second row | (-2, 3) | grass | [] | true / true | Assets/terrain/Li/grass.json |
| garden_shed | willow_manor | Gardener's Shed | The actual space cell of the gardener's shed | (-3, 4) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| flower_lane_courtyard | flower_lane | courtyard | path | flower_lane to courtyard | Real doorway or path between adjacent cells | [] | true / true |
| courtyard_service_lane | courtyard | service_lane | path | courtyard to service_lane | Real doorway or path between adjacent cells | [] | true / true |
| service_lane_laundry | service_lane | laundry | path | service_lane to laundry | Real doorway or path between adjacent cells | [] | true / true |
| service_lane_stable_lane | service_lane | stable_lane | path | service_lane to stable_lane | Real doorway or path between adjacent cells | [] | true / true |
| stable_lane_stable | stable_lane | stable | path | stable_lane to stable | Real doorway or path between adjacent cells | [] | true / true |
| stable_lane_kitchen_lane | stable_lane | kitchen_lane | path | stable_lane to kitchen_lane | Real doorway or path between adjacent cells | [] | true / true |
| kitchen_lane_kitchen | kitchen_lane | kitchen | path | kitchen_lane to kitchen | Real doorway or path between adjacent cells | [] | true / true |
| flower_gate_garden_path | flower_gate | garden_path | path | flower_gate to garden_path | Real doorway or path between adjacent cells | [] | true / true |
| garden_path_courtyard | garden_path | courtyard | path | garden_path to courtyard | Real doorway or path between adjacent cells | [] | true / true |
| courtyard_garden_row_one | courtyard | garden_row_one | path | courtyard to garden_row_one | Real doorway or path between adjacent cells | [] | true / true |
| garden_row_one_garden_row_two | garden_row_one | garden_row_two | path | garden_row_one to garden_row_two | Real doorway or path between adjacent cells | [] | true / true |
| garden_row_two_garden_shed | garden_row_two | garden_shed | path | garden_row_two to garden_shed | Real doorway or path between adjacent cells | [] | true / true |
| laundry_garden_shed | laundry | garden_shed | path | laundry to garden_shed | Real doorway or path between adjacent cells | [] | true / true |

```mermaid
flowchart LR
  G_courtyard["Courtyard<br/>courtyard<br/>(0, 2)"]
  G_service_lane["Service Yard Passage<br/>service_lane<br/>(-1, 3)"]
  G_laundry["Laundry Room<br/>laundry<br/>(-2, 4)"]
  G_stable_lane["Stable Outer Road<br/>stable_lane<br/>(-1, 4)"]
  G_stable["Stable<br/>stable<br/>(-1, 5)"]
  G_kitchen_lane["Kitchen Outer Road<br/>kitchen_lane<br/>(0, 4)"]
  G_kitchen["Kitchen Back Door<br/>kitchen<br/>(0, 5)"]
  G_garden_path["Garden Main Path<br/>garden_path<br/>(0, 3)"]
  G_garden_row_one["Garden First Row<br/>garden_row_one<br/>(-1, 2)"]
  G_garden_row_two["Garden Second Row<br/>garden_row_two<br/>(-2, 3)"]
  G_garden_shed["Gardener's Shed<br/>garden_shed<br/>(-3, 4)"]
  G_flower_lane ---|path| G_courtyard
  G_courtyard ---|path| G_service_lane
  G_service_lane ---|path| G_laundry
  G_service_lane ---|path| G_stable_lane
  G_stable_lane ---|path| G_stable
  G_stable_lane ---|path| G_kitchen_lane
  G_kitchen_lane ---|path| G_kitchen
  G_flower_gate ---|path| G_garden_path
  G_garden_path ---|path| G_courtyard
  G_courtyard ---|path| G_garden_row_one
  G_garden_row_one ---|path| G_garden_row_two
  G_garden_row_two ---|path| G_garden_shed
  G_laundry ---|path| G_garden_shed
```

## Round 3

The new adjacent cells expanded this round are as follows.

| Primary Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | New Second-Level Cells This Round |
| --- | --- | --- | --- | --- | --- | --- |
| willow_manor | willow_manor_graph | Willow Brook Manor | Manor buildings, corridors, and evidence courtyard | 1 | null | ash_path, ash_heap |

| Second-Level Cell ID | Owning Primary Block | Name | Description | Axial Coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ash_path | willow_manor | Garden Ash Heap Path | The actual space cell of the garden ash heap path | (-4, 5) | road | [] | true / true | Assets/terrain/Li/road.json |
| ash_heap | willow_manor | Garden Ash Heap | The actual space cell of the garden ash heap | (-5, 6) | rubble | [] | true / true | Assets/terrain/Li/rubble.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| garden_shed_ash_path | garden_shed | ash_path | path | garden_shed to ash_path | Real doorway or path between adjacent cells | [] | true / true |
| ash_path_ash_heap | ash_path | ash_heap | path | ash_path to ash_heap | Real doorway or path between adjacent cells | [] | true / true |

```mermaid
flowchart LR
  G_ash_path["Garden Ash Heap Path<br/>ash_path<br/>(-4, 5)"]
  G_ash_heap["Garden Ash Heap<br/>ash_heap<br/>(-5, 6)"]
  G_garden_shed ---|path| G_ash_path
  G_ash_path ---|path| G_ash_heap
```

## Round 4

No new Graph this round; all previous cells and running state are retained.

| Primary Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | New Second-Level Cells This Round |
| --- | --- | --- | --- | --- | --- | --- |

| Second-Level Cell ID | Owning Primary Block | Name | Description | Axial Coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |

```mermaid
flowchart LR
```

## Round 5

The new adjacent cells expanded this round are as follows.

| Primary Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | New Second-Level Cells This Round |
| --- | --- | --- | --- | --- | --- | --- |
| willow_manor | willow_manor_graph | Willow Brook Manor | Manor buildings, corridors, and evidence courtyard | 1 | null | archive_lane, archive_room, front_notice |

| Second-Level Cell ID | Owning Primary Block | Name | Description | Axial Coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| archive_lane | willow_manor | Archive Outer Corridor | The actual space cell of the archive outer corridor | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| archive_room | willow_manor | Archive Room | The actual space cell of the archive room | (0, -2) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| front_notice | willow_manor | Front Hall Notice Spot | The actual space cell of the front hall notice spot | (1, -1) | hall | [] | true / true | Assets/terrain/Li/hall.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| manor_hall_archive_lane | manor_hall | archive_lane | path | manor_hall to archive_lane | Real doorway or path between adjacent cells | [] | true / true |
| archive_lane_archive_room | archive_lane | archive_room | path | archive_lane to archive_room | Real doorway or path between adjacent cells | [] | true / true |
| manor_hall_front_notice | manor_hall | front_notice | path | manor_hall to front_notice | Real doorway or path between adjacent cells | [] | true / true |

```mermaid
flowchart LR
  G_archive_lane["Archive Outer Corridor<br/>archive_lane<br/>(0, -1)"]
  G_archive_room["Archive Room<br/>archive_room<br/>(0, -2)"]
  G_front_notice["Front Hall Notice Spot<br/>front_notice<br/>(1, -1)"]
  G_manor_hall ---|path| G_archive_lane
  G_archive_lane ---|path| G_archive_room
  G_manor_hall ---|path| G_front_notice
```
