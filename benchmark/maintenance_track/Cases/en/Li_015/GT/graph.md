# Li_015: Graph Breakdown

- Graph root: `echo_cave_graph`; name: Echo Cave Map; description: Initial empty map for the Echo Cave case; `asset_path`: `null`
- Initial: all three difficulties have only the root and empty connections.

A finite cave area with flat-top hexagonal axis coordinates and cell_size=1. All connections are between adjacent cells; narrative nodes are never directly connected over a long distance, and a blank is not a shortcut. The entrance mid passage, the end safe foothold and the sealed mud wall, the pool bank and the deep water, the two crevasse banks and the climbing section, the inner vent and the blockage, and the alcove entrance and the relic/carved-symbol depths are all kept separate. Initially sealed cells must be opened by actual work, and Graph visibility does not mean the cell has been surveyed.

## Round 1

This round adds the following adjacency expansion; existing state carries over.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | Echo Cave | Cave mouth, forks and exit | 1 | null | approach, entry_slope, cave_mouth, entrance_passage, mouth_alcove, entrance_wall |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| approach | echo_cave | Approach Trail | Actual cell of the approach trail | (0, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| entry_slope | echo_cave | Cave-Mouth Outer Slope | Actual cell of the cave-mouth outer slope | (1, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| cave_mouth | echo_cave | Cave Mouth | Actual cell of the cave mouth | (2, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| entrance_passage | echo_cave | Entrance Mid Passage | Actual cell of the entrance mid passage | (3, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| mouth_alcove | echo_cave | Cave-Mouth Antechamber | Actual cell of the cave-mouth antechamber | (4, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| entrance_wall | echo_cave | Entrance North Rock Wall | Actual cell of the entrance north rock wall | (3, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| approach_entry_slope | approach | entry_slope | path | approach to entry_slope | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| entry_slope_cave_mouth | entry_slope | cave_mouth | path | entry_slope to cave_mouth | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| cave_mouth_entrance_passage | cave_mouth | entrance_passage | path | cave_mouth to entrance_passage | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| entrance_passage_mouth_alcove | entrance_passage | mouth_alcove | path | entrance_passage to mouth_alcove | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |

```mermaid
flowchart LR
  G_approach["Approach Trail<br/>approach<br/>(0, 0)"]
  G_entry_slope["Cave-Mouth Outer Slope<br/>entry_slope<br/>(1, 0)"]
  G_cave_mouth["Cave Mouth<br/>cave_mouth<br/>(2, 0)"]
  G_entrance_passage["Entrance Mid Passage<br/>entrance_passage<br/>(3, 0)"]
  G_mouth_alcove["Cave-Mouth Antechamber<br/>mouth_alcove<br/>(4, 0)"]
  G_entrance_wall["Entrance North Rock Wall<br/>entrance_wall<br/>(3, 1)[initially inaccessible]"]
  G_approach ---|path| G_entry_slope
  G_entry_slope ---|path| G_cave_mouth
  G_cave_mouth ---|path| G_entrance_passage
  G_entrance_passage ---|path| G_mouth_alcove
```

## Round 2

This round adds the following adjacency expansion; existing state carries over.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | Echo Cave | Cave mouth, forks and exit | 1 | null | hall_lane, main_hall, east_fork, east_traces, east_end_pad, east_mud_wall, hall_wall |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| hall_lane | echo_cave | Hall Connector Passage | Actual cell of the hall connector passage | (5, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| main_hall | echo_cave | Main Hall | Actual cell of the main hall | (6, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| east_fork | echo_cave | East-Fork Entrance | Actual cell of the east-fork entrance | (7, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| east_traces | echo_cave | East-Fork Old-Traces Midway | Actual cell of the east-fork old-traces midway | (8, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| east_end_pad | echo_cave | East-Fork End Foothold | Actual cell of the east-fork end foothold | (9, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| east_mud_wall | echo_cave | Sealed Mud Wall | Actual cell of the sealed mud wall | (10, 0) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| hall_wall | echo_cave | Hall Outer Rock Wall | Actual cell of the hall outer rock wall | (6, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| mouth_alcove_hall_lane | mouth_alcove | hall_lane | path | mouth_alcove to hall_lane | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| hall_lane_main_hall | hall_lane | main_hall | path | hall_lane to main_hall | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| main_hall_east_fork | main_hall | east_fork | path | main_hall to east_fork | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| east_fork_east_traces | east_fork | east_traces | path | east_fork to east_traces | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| east_traces_east_end_pad | east_traces | east_end_pad | path | east_traces to east_end_pad | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |

```mermaid
flowchart LR
  G_hall_lane["Hall Connector Passage<br/>hall_lane<br/>(5, 0)"]
  G_main_hall["Main Hall<br/>main_hall<br/>(6, 0)"]
  G_east_fork["East-Fork Entrance<br/>east_fork<br/>(7, 0)"]
  G_east_traces["East-Fork Old-Traces Midway<br/>east_traces<br/>(8, 0)"]
  G_east_end_pad["East-Fork End Foothold<br/>east_end_pad<br/>(9, 0)"]
  G_east_mud_wall["Sealed Mud Wall<br/>east_mud_wall<br/>(10, 0)[initially inaccessible]"]
  G_hall_wall["Hall Outer Rock Wall<br/>hall_wall<br/>(6, 1)[initially inaccessible]"]
  G_mouth_alcove ---|path| G_hall_lane
  G_hall_lane ---|path| G_main_hall
  G_main_hall ---|path| G_east_fork
  G_east_fork ---|path| G_east_traces
  G_east_traces ---|path| G_east_end_pad
```

## Round 3

This round adds the following adjacency expansion; existing state carries over.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | Echo Cave | Cave mouth, forks and exit | 1 | null | west_fork, west_lane, pool_bank, drip_pool, east_ledge, crevasse_gap, west_ledge, rift_floor |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| west_fork | echo_cave | West-Fork Entrance | Actual cell of the west-fork entrance | (6, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| west_lane | echo_cave | West-Fork Midway | Actual cell of the west-fork midway | (5, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| pool_bank | echo_cave | Poolside Safe Bank | Actual cell of the poolside safe bank | (4, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| drip_pool | echo_cave | Inaccessible Deep Pool | Actual cell of the inaccessible deep pool | (4, -2) | river | [] | true / false | Assets/terrain/Li/river.json |
| east_ledge | echo_cave | Crevasse East Bank | Actual cell of the crevasse east bank | (3, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| crevasse_gap | echo_cave | Crevasse Climbing Section | Actual cell of the crevasse climbing section | (2, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| west_ledge | echo_cave | Crevasse West Bank | Actual cell of the crevasse west bank | (1, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| rift_floor | echo_cave | Pit Below the Crevasse | Actual cell of the pit below the crevasse | (2, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| main_hall_west_fork | main_hall | west_fork | path | main_hall to west_fork | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| west_fork_west_lane | west_fork | west_lane | path | west_fork to west_lane | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| west_lane_pool_bank | west_lane | pool_bank | path | west_lane to pool_bank | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| pool_bank_east_ledge | pool_bank | east_ledge | path | pool_bank to east_ledge | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| east_ledge_crevasse_gap | east_ledge | crevasse_gap | path | east_ledge to crevasse_gap | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| crevasse_gap_west_ledge | crevasse_gap | west_ledge | path | crevasse_gap to west_ledge | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |

```mermaid
flowchart LR
  G_west_fork["West-Fork Entrance<br/>west_fork<br/>(6, -1)"]
  G_west_lane["West-Fork Midway<br/>west_lane<br/>(5, -1)"]
  G_pool_bank["Poolside Safe Bank<br/>pool_bank<br/>(4, -1)"]
  G_drip_pool["Inaccessible Deep Pool<br/>drip_pool<br/>(4, -2)[initially inaccessible]"]
  G_east_ledge["Crevasse East Bank<br/>east_ledge<br/>(3, -1)"]
  G_crevasse_gap["Crevasse Climbing Section<br/>crevasse_gap<br/>(2, -1)[initially inaccessible]"]
  G_west_ledge["Crevasse West Bank<br/>west_ledge<br/>(1, -1)"]
  G_rift_floor["Pit Below the Crevasse<br/>rift_floor<br/>(2, -2)[initially inaccessible]"]
  G_main_hall ---|path| G_west_fork
  G_west_fork ---|path| G_west_lane
  G_west_lane ---|path| G_pool_bank
  G_pool_bank ---|path| G_east_ledge
  G_east_ledge ---|path| G_crevasse_gap
  G_crevasse_gap ---|path| G_west_ledge
```

## Round 4

This round adds the following adjacency expansion; existing state carries over.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | Echo Cave | Cave mouth, forks and exit | 1 | null | vent_lane, air_vent, rubble_gap, alcove_entry, vent_wall |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| vent_lane | echo_cave | West-Bank Ventilation Passage | Actual cell of the west-bank ventilation passage | (0, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| air_vent | echo_cave | Inner Air Vent | Actual cell of the inner air vent | (-1, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| rubble_gap | echo_cave | Rubble Blockage | Actual cell of the rubble blockage | (-2, -1) | rubble | [] | true / false | Assets/terrain/Li/rubble.json |
| alcove_entry | echo_cave | Alcove Branch Entrance | Actual cell of the alcove branch entrance | (-1, -2) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| vent_wall | echo_cave | Vent Side Wall | Actual cell of the vent side wall | (0, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| west_ledge_vent_lane | west_ledge | vent_lane | path | west_ledge to vent_lane | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| vent_lane_air_vent | vent_lane | air_vent | path | vent_lane to air_vent | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| air_vent_rubble_gap | air_vent | rubble_gap | path | air_vent to rubble_gap | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| air_vent_alcove_entry | air_vent | alcove_entry | path | air_vent to alcove_entry | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |

```mermaid
flowchart LR
  G_vent_lane["West-Bank Ventilation Passage<br/>vent_lane<br/>(0, -1)"]
  G_air_vent["Inner Air Vent<br/>air_vent<br/>(-1, -1)"]
  G_rubble_gap["Rubble Blockage<br/>rubble_gap<br/>(-2, -1)[initially inaccessible]"]
  G_alcove_entry["Alcove Branch Entrance<br/>alcove_entry<br/>(-1, -2)"]
  G_vent_wall["Vent Side Wall<br/>vent_wall<br/>(0, -2)[initially inaccessible]"]
  G_west_ledge ---|path| G_vent_lane
  G_vent_lane ---|path| G_air_vent
  G_air_vent ---|path| G_rubble_gap
  G_air_vent ---|path| G_alcove_entry
```

## Round 5

This round adds the following adjacency expansion; existing state carries over.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | Echo Cave | Cave mouth, forks and exit | 1 | null | alcove_lane, relic_nook, carved_wall, exit_lane, surface_exit |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| alcove_lane | echo_cave | Alcove Midway | Actual cell of the alcove midway | (-1, -3) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| relic_nook | echo_cave | Relic Nook | Actual cell of the relic nook | (-1, -4) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| carved_wall | echo_cave | Foothold Before Carved Symbols | Actual cell of the foothold before carved symbols | (-1, -5) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| exit_lane | echo_cave | Exit Path | Actual cell of the exit path | (-3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| surface_exit | echo_cave | Surface Slope | Actual cell of the surface slope | (-4, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| alcove_entry_alcove_lane | alcove_entry | alcove_lane | path | alcove_entry to alcove_lane | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| alcove_lane_relic_nook | alcove_lane | relic_nook | path | alcove_lane to relic_nook | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| relic_nook_carved_wall | relic_nook | carved_wall | path | relic_nook to carved_wall | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| rubble_gap_exit_lane | rubble_gap | exit_lane | path | rubble_gap to exit_lane | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |
| exit_lane_surface_exit | exit_lane | surface_exit | path | exit_lane to surface_exit | Real adjacent cave passage; the destination cell is inaccessible while it is sealed | [] | true / true |

```mermaid
flowchart LR
  G_alcove_lane["Alcove Midway<br/>alcove_lane<br/>(-1, -3)"]
  G_relic_nook["Relic Nook<br/>relic_nook<br/>(-1, -4)"]
  G_carved_wall["Foothold Before Carved Symbols<br/>carved_wall<br/>(-1, -5)"]
  G_exit_lane["Exit Path<br/>exit_lane<br/>(-3, -1)"]
  G_surface_exit["Surface Slope<br/>surface_exit<br/>(-4, -1)"]
  G_alcove_entry ---|path| G_alcove_lane
  G_alcove_lane ---|path| G_relic_nook
  G_relic_nook ---|path| G_carved_wall
  G_rubble_gap ---|path| G_exit_lane
  G_exit_lane ---|path| G_surface_exit
```
