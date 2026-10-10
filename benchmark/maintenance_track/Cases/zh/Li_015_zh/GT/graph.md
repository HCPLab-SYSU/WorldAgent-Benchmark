# Li_015：Graph 拆解

- Graph 根：`echo_cave_graph`；名称：回声洞窟地图；说明：回声洞窟案例的初始空地图；`asset_path`：`null`
- Initial：三个难度只有根与空 connections。

一个有限洞窟区域，平顶六边形轴坐标、cell_size=1。所有连接为相邻格，不以叙事节点远距离直连；空白不是捷径。中段洞道、尽头安全落脚处与封死泥壁、潭岸与深水、裂隙两岸与攀行段、风口内侧与堵段、支洞入口与遗物/刻符深处均分开。初始封闭地块必须由实际工作开通，Graph 可见不代表已调查。

## Round 1

本轮追加如下邻接展开；既有状态继续承接。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | 回声洞窟 | 洞口、分岔和出口 | 1 | null | approach、entry_slope、cave_mouth、entrance_passage、mouth_alcove、entrance_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| approach | echo_cave | 上山来路 | 上山来路的真实地块 | (0, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| entry_slope | echo_cave | 洞口外坡 | 洞口外坡的真实地块 | (1, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| cave_mouth | echo_cave | 洞口 | 洞口的真实地块 | (2, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| entrance_passage | echo_cave | 入口中段洞道 | 入口中段洞道的真实地块 | (3, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| mouth_alcove | echo_cave | 洞口前厅 | 洞口前厅的真实地块 | (4, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| entrance_wall | echo_cave | 入口北侧岩壁 | 入口北侧岩壁的真实地块 | (3, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| approach_entry_slope | approach | entry_slope | path | approach 至 entry_slope | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| entry_slope_cave_mouth | entry_slope | cave_mouth | path | entry_slope 至 cave_mouth | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| cave_mouth_entrance_passage | cave_mouth | entrance_passage | path | cave_mouth 至 entrance_passage | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| entrance_passage_mouth_alcove | entrance_passage | mouth_alcove | path | entrance_passage 至 mouth_alcove | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |

```mermaid
flowchart LR
  G_approach["上山来路<br/>approach<br/>(0, 0)"]
  G_entry_slope["洞口外坡<br/>entry_slope<br/>(1, 0)"]
  G_cave_mouth["洞口<br/>cave_mouth<br/>(2, 0)"]
  G_entrance_passage["入口中段洞道<br/>entrance_passage<br/>(3, 0)"]
  G_mouth_alcove["洞口前厅<br/>mouth_alcove<br/>(4, 0)"]
  G_entrance_wall["入口北侧岩壁<br/>entrance_wall<br/>(3, 1)【初始不可进入】"]
  G_approach ---|path| G_entry_slope
  G_entry_slope ---|path| G_cave_mouth
  G_cave_mouth ---|path| G_entrance_passage
  G_entrance_passage ---|path| G_mouth_alcove
```

## Round 2

本轮追加如下邻接展开；既有状态继续承接。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | 回声洞窟 | 洞口、分岔和出口 | 1 | null | hall_lane、main_hall、east_fork、east_traces、east_end_pad、east_mud_wall、hall_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| hall_lane | echo_cave | 厅间洞道 | 厅间洞道的真实地块 | (5, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| main_hall | echo_cave | 大厅 | 大厅的真实地块 | (6, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| east_fork | echo_cave | 东岔入口 | 东岔入口的真实地块 | (7, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| east_traces | echo_cave | 东岔旧迹中段 | 东岔旧迹中段的真实地块 | (8, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| east_end_pad | echo_cave | 东岔尽头落脚处 | 东岔尽头落脚处的真实地块 | (9, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| east_mud_wall | echo_cave | 封死泥壁 | 封死泥壁的真实地块 | (10, 0) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| hall_wall | echo_cave | 大厅外岩壁 | 大厅外岩壁的真实地块 | (6, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| mouth_alcove_hall_lane | mouth_alcove | hall_lane | path | mouth_alcove 至 hall_lane | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| hall_lane_main_hall | hall_lane | main_hall | path | hall_lane 至 main_hall | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| main_hall_east_fork | main_hall | east_fork | path | main_hall 至 east_fork | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| east_fork_east_traces | east_fork | east_traces | path | east_fork 至 east_traces | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| east_traces_east_end_pad | east_traces | east_end_pad | path | east_traces 至 east_end_pad | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |

```mermaid
flowchart LR
  G_hall_lane["厅间洞道<br/>hall_lane<br/>(5, 0)"]
  G_main_hall["大厅<br/>main_hall<br/>(6, 0)"]
  G_east_fork["东岔入口<br/>east_fork<br/>(7, 0)"]
  G_east_traces["东岔旧迹中段<br/>east_traces<br/>(8, 0)"]
  G_east_end_pad["东岔尽头落脚处<br/>east_end_pad<br/>(9, 0)"]
  G_east_mud_wall["封死泥壁<br/>east_mud_wall<br/>(10, 0)【初始不可进入】"]
  G_hall_wall["大厅外岩壁<br/>hall_wall<br/>(6, 1)【初始不可进入】"]
  G_mouth_alcove ---|path| G_hall_lane
  G_hall_lane ---|path| G_main_hall
  G_main_hall ---|path| G_east_fork
  G_east_fork ---|path| G_east_traces
  G_east_traces ---|path| G_east_end_pad
```

## Round 3

本轮追加如下邻接展开；既有状态继续承接。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | 回声洞窟 | 洞口、分岔和出口 | 1 | null | west_fork、west_lane、pool_bank、drip_pool、east_ledge、crevasse_gap、west_ledge、rift_floor |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| west_fork | echo_cave | 西岔入口 | 西岔入口的真实地块 | (6, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| west_lane | echo_cave | 西岔中段 | 西岔中段的真实地块 | (5, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| pool_bank | echo_cave | 潭边安全岸台 | 潭边安全岸台的真实地块 | (4, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| drip_pool | echo_cave | 不可进入的深潭 | 不可进入的深潭的真实地块 | (4, -2) | river | [] | true / false | Assets/terrain/Li/river.json |
| east_ledge | echo_cave | 裂隙东岸 | 裂隙东岸的真实地块 | (3, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| crevasse_gap | echo_cave | 裂隙攀行段 | 裂隙攀行段的真实地块 | (2, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| west_ledge | echo_cave | 裂隙西岸 | 裂隙西岸的真实地块 | (1, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| rift_floor | echo_cave | 裂隙下方深坑 | 裂隙下方深坑的真实地块 | (2, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| main_hall_west_fork | main_hall | west_fork | path | main_hall 至 west_fork | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| west_fork_west_lane | west_fork | west_lane | path | west_fork 至 west_lane | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| west_lane_pool_bank | west_lane | pool_bank | path | west_lane 至 pool_bank | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| pool_bank_east_ledge | pool_bank | east_ledge | path | pool_bank 至 east_ledge | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| east_ledge_crevasse_gap | east_ledge | crevasse_gap | path | east_ledge 至 crevasse_gap | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| crevasse_gap_west_ledge | crevasse_gap | west_ledge | path | crevasse_gap 至 west_ledge | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |

```mermaid
flowchart LR
  G_west_fork["西岔入口<br/>west_fork<br/>(6, -1)"]
  G_west_lane["西岔中段<br/>west_lane<br/>(5, -1)"]
  G_pool_bank["潭边安全岸台<br/>pool_bank<br/>(4, -1)"]
  G_drip_pool["不可进入的深潭<br/>drip_pool<br/>(4, -2)【初始不可进入】"]
  G_east_ledge["裂隙东岸<br/>east_ledge<br/>(3, -1)"]
  G_crevasse_gap["裂隙攀行段<br/>crevasse_gap<br/>(2, -1)【初始不可进入】"]
  G_west_ledge["裂隙西岸<br/>west_ledge<br/>(1, -1)"]
  G_rift_floor["裂隙下方深坑<br/>rift_floor<br/>(2, -2)【初始不可进入】"]
  G_main_hall ---|path| G_west_fork
  G_west_fork ---|path| G_west_lane
  G_west_lane ---|path| G_pool_bank
  G_pool_bank ---|path| G_east_ledge
  G_east_ledge ---|path| G_crevasse_gap
  G_crevasse_gap ---|path| G_west_ledge
```

## Round 4

本轮追加如下邻接展开；既有状态继续承接。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | 回声洞窟 | 洞口、分岔和出口 | 1 | null | vent_lane、air_vent、rubble_gap、alcove_entry、vent_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| vent_lane | echo_cave | 西岸通风道 | 西岸通风道的真实地块 | (0, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| air_vent | echo_cave | 风口内侧 | 风口内侧的真实地块 | (-1, -1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| rubble_gap | echo_cave | 乱石堵段 | 乱石堵段的真实地块 | (-2, -1) | rubble | [] | true / false | Assets/terrain/Li/rubble.json |
| alcove_entry | echo_cave | 壁龛支洞入口 | 壁龛支洞入口的真实地块 | (-1, -2) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| vent_wall | echo_cave | 风口侧壁 | 风口侧壁的真实地块 | (0, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| west_ledge_vent_lane | west_ledge | vent_lane | path | west_ledge 至 vent_lane | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| vent_lane_air_vent | vent_lane | air_vent | path | vent_lane 至 air_vent | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| air_vent_rubble_gap | air_vent | rubble_gap | path | air_vent 至 rubble_gap | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| air_vent_alcove_entry | air_vent | alcove_entry | path | air_vent 至 alcove_entry | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |

```mermaid
flowchart LR
  G_vent_lane["西岸通风道<br/>vent_lane<br/>(0, -1)"]
  G_air_vent["风口内侧<br/>air_vent<br/>(-1, -1)"]
  G_rubble_gap["乱石堵段<br/>rubble_gap<br/>(-2, -1)【初始不可进入】"]
  G_alcove_entry["壁龛支洞入口<br/>alcove_entry<br/>(-1, -2)"]
  G_vent_wall["风口侧壁<br/>vent_wall<br/>(0, -2)【初始不可进入】"]
  G_west_ledge ---|path| G_vent_lane
  G_vent_lane ---|path| G_air_vent
  G_air_vent ---|path| G_rubble_gap
  G_air_vent ---|path| G_alcove_entry
```

## Round 5

本轮追加如下邻接展开；既有状态继续承接。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| echo_cave | echo_cave_graph | 回声洞窟 | 洞口、分岔和出口 | 1 | null | alcove_lane、relic_nook、carved_wall、exit_lane、surface_exit |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| alcove_lane | echo_cave | 壁龛中段 | 壁龛中段的真实地块 | (-1, -3) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| relic_nook | echo_cave | 遗物龛 | 遗物龛的真实地块 | (-1, -4) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| carved_wall | echo_cave | 刻符前落脚处 | 刻符前落脚处的真实地块 | (-1, -5) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| exit_lane | echo_cave | 出口道路 | 出口道路的真实地块 | (-3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| surface_exit | echo_cave | 洞外坡地 | 洞外坡地的真实地块 | (-4, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| alcove_entry_alcove_lane | alcove_entry | alcove_lane | path | alcove_entry 至 alcove_lane | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| alcove_lane_relic_nook | alcove_lane | relic_nook | path | alcove_lane 至 relic_nook | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| relic_nook_carved_wall | relic_nook | carved_wall | path | relic_nook 至 carved_wall | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| rubble_gap_exit_lane | rubble_gap | exit_lane | path | rubble_gap 至 exit_lane | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |
| exit_lane_surface_exit | exit_lane | surface_exit | path | exit_lane 至 surface_exit | 真实相邻洞道；目的格封闭时不可进入 | [] | true / true |

```mermaid
flowchart LR
  G_alcove_lane["壁龛中段<br/>alcove_lane<br/>(-1, -3)"]
  G_relic_nook["遗物龛<br/>relic_nook<br/>(-1, -4)"]
  G_carved_wall["刻符前落脚处<br/>carved_wall<br/>(-1, -5)"]
  G_exit_lane["出口道路<br/>exit_lane<br/>(-3, -1)"]
  G_surface_exit["洞外坡地<br/>surface_exit<br/>(-4, -1)"]
  G_alcove_entry ---|path| G_alcove_lane
  G_alcove_lane ---|path| G_relic_nook
  G_relic_nook ---|path| G_carved_wall
  G_rubble_gap ---|path| G_exit_lane
  G_exit_lane ---|path| G_surface_exit
```
