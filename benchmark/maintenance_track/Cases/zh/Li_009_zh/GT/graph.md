# Li_009：Graph 拆解

- Graph 根：`willow_manor_graph`；名称：柳溪庄园地图；说明：午夜书房失窃案的初始空地图；`asset_path`：`null`
- Initial Graph：三个难度只有根与空 connections。

采用同一区域平顶六边形轴坐标，cell_size=1，连接均为相邻格。地块外空白不是捷径，实体墙显式禁止进入。书房只有前室一处入口；普通关闭门不等于封禁，Round 3 现场保全关闭通行、Round 4 从外侧重开。花房、窗下、暗处与室外花圃各垄是不同地块；Round 1 已有回廊，不把当轮用到的回廊拖到下一轮。所有地块的出现不代表已被调查。

## Round 1

本轮新增相邻展开如下。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| willow_manor | willow_manor_graph | 柳溪庄园 | 庄园建筑、回廊与取证庭院 | 1 | null | gate_house、gate_lane、hall_entry、manor_hall、study_lane、study_entry、study、maids_lane、maids_room、corridor、flower_lane、flower_gate、flower_window、flower_dark、study_wall、garden_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| gate_house | willow_manor | 门房 | 门房的实际空间地块 | (-3, 0) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| gate_lane | willow_manor | 门房甬道 | 门房甬道的实际空间地块 | (-2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| hall_entry | willow_manor | 正厅外廊 | 正厅外廊的实际空间地块 | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| manor_hall | willow_manor | 正厅 | 正厅的实际空间地块 | (0, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| study_lane | willow_manor | 书房回廊西段 | 书房回廊西段的实际空间地块 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| study_entry | willow_manor | 书房前室 | 书房前室的实际空间地块 | (2, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| study | willow_manor | 书房 | 书房的实际空间地块 | (3, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| maids_lane | willow_manor | 仆舍外廊 | 仆舍外廊的实际空间地块 | (-1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| maids_room | willow_manor | 仆舍 | 仆舍的实际空间地块 | (-2, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| corridor | willow_manor | 带新泥迹的回廊 | 带新泥迹的回廊的实际空间地块 | (1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| flower_lane | willow_manor | 花房连接廊 | 花房连接廊的实际空间地块 | (1, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| flower_gate | willow_manor | 花房门前 | 花房门前的实际空间地块 | (1, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| flower_window | willow_manor | 花房窗下 | 花房窗下的实际空间地块 | (2, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| flower_dark | willow_manor | 花房暗处 | 花房暗处的实际空间地块 | (2, 4) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| study_wall | willow_manor | 书房外实体墙 | 书房外实体墙的实际空间地块 | (3, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| garden_wall | willow_manor | 花房边界墙 | 花房边界墙的实际空间地块 | (3, 3) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| gate_house_gate_lane | gate_house | gate_lane | path | gate_house 至 gate_lane | 相邻地块间真实门道或小径 | [] | true / true |
| gate_lane_hall_entry | gate_lane | hall_entry | path | gate_lane 至 hall_entry | 相邻地块间真实门道或小径 | [] | true / true |
| hall_entry_manor_hall | hall_entry | manor_hall | path | hall_entry 至 manor_hall | 相邻地块间真实门道或小径 | [] | true / true |
| hall_entry_maids_lane | hall_entry | maids_lane | path | hall_entry 至 maids_lane | 相邻地块间真实门道或小径 | [] | true / true |
| maids_lane_maids_room | maids_lane | maids_room | path | maids_lane 至 maids_room | 相邻地块间真实门道或小径 | [] | true / true |
| manor_hall_study_lane | manor_hall | study_lane | path | manor_hall 至 study_lane | 相邻地块间真实门道或小径 | [] | true / true |
| study_lane_study_entry | study_lane | study_entry | path | study_lane 至 study_entry | 相邻地块间真实门道或小径 | [] | true / true |
| study_entry_study | study_entry | study | path | study_entry 至 study | 相邻地块间真实门道或小径 | [] | true / true |
| study_lane_corridor | study_lane | corridor | path | study_lane 至 corridor | 相邻地块间真实门道或小径 | [] | true / true |
| corridor_flower_lane | corridor | flower_lane | path | corridor 至 flower_lane | 相邻地块间真实门道或小径 | [] | true / true |
| flower_lane_flower_gate | flower_lane | flower_gate | path | flower_lane 至 flower_gate | 相邻地块间真实门道或小径 | [] | true / true |
| flower_gate_flower_window | flower_gate | flower_window | path | flower_gate 至 flower_window | 相邻地块间真实门道或小径 | [] | true / true |
| flower_window_flower_dark | flower_window | flower_dark | path | flower_window 至 flower_dark | 相邻地块间真实门道或小径 | [] | true / true |

```mermaid
flowchart LR
  G_gate_house["门房<br/>gate_house<br/>(-3, 0)"]
  G_gate_lane["门房甬道<br/>gate_lane<br/>(-2, 0)"]
  G_hall_entry["正厅外廊<br/>hall_entry<br/>(-1, 0)"]
  G_manor_hall["正厅<br/>manor_hall<br/>(0, 0)"]
  G_study_lane["书房回廊西段<br/>study_lane<br/>(1, 0)"]
  G_study_entry["书房前室<br/>study_entry<br/>(2, 0)"]
  G_study["书房<br/>study<br/>(3, 0)"]
  G_maids_lane["仆舍外廊<br/>maids_lane<br/>(-1, 1)"]
  G_maids_room["仆舍<br/>maids_room<br/>(-2, 2)"]
  G_corridor["带新泥迹的回廊<br/>corridor<br/>(1, 1)"]
  G_flower_lane["花房连接廊<br/>flower_lane<br/>(1, 2)"]
  G_flower_gate["花房门前<br/>flower_gate<br/>(1, 3)"]
  G_flower_window["花房窗下<br/>flower_window<br/>(2, 3)"]
  G_flower_dark["花房暗处<br/>flower_dark<br/>(2, 4)"]
  G_study_wall["书房外实体墙<br/>study_wall<br/>(3, 1)【封闭墙体】"]
  G_garden_wall["花房边界墙<br/>garden_wall<br/>(3, 3)【封闭墙体】"]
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

本轮新增相邻展开如下。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| willow_manor | willow_manor_graph | 柳溪庄园 | 庄园建筑、回廊与取证庭院 | 1 | null | courtyard、service_lane、laundry、stable_lane、stable、kitchen_lane、kitchen、garden_path、garden_row_one、garden_row_two、garden_shed |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| courtyard | willow_manor | 中庭 | 中庭的实际空间地块 | (0, 2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| service_lane | willow_manor | 杂役院过道 | 杂役院过道的实际空间地块 | (-1, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| laundry | willow_manor | 晾衣房 | 晾衣房的实际空间地块 | (-2, 4) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| stable_lane | willow_manor | 马房外路 | 马房外路的实际空间地块 | (-1, 4) | road | [] | true / true | Assets/terrain/Li/road.json |
| stable | willow_manor | 马房 | 马房的实际空间地块 | (-1, 5) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| kitchen_lane | willow_manor | 厨房外路 | 厨房外路的实际空间地块 | (0, 4) | road | [] | true / true | Assets/terrain/Li/road.json |
| kitchen | willow_manor | 厨房后门 | 厨房后门的实际空间地块 | (0, 5) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| garden_path | willow_manor | 花圃主径 | 花圃主径的实际空间地块 | (0, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| garden_row_one | willow_manor | 花圃第一垄 | 花圃第一垄的实际空间地块 | (-1, 2) | grass | [] | true / true | Assets/terrain/Li/grass.json |
| garden_row_two | willow_manor | 花圃第二垄 | 花圃第二垄的实际空间地块 | (-2, 3) | grass | [] | true / true | Assets/terrain/Li/grass.json |
| garden_shed | willow_manor | 园丁棚 | 园丁棚的实际空间地块 | (-3, 4) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| flower_lane_courtyard | flower_lane | courtyard | path | flower_lane 至 courtyard | 相邻地块间真实门道或小径 | [] | true / true |
| courtyard_service_lane | courtyard | service_lane | path | courtyard 至 service_lane | 相邻地块间真实门道或小径 | [] | true / true |
| service_lane_laundry | service_lane | laundry | path | service_lane 至 laundry | 相邻地块间真实门道或小径 | [] | true / true |
| service_lane_stable_lane | service_lane | stable_lane | path | service_lane 至 stable_lane | 相邻地块间真实门道或小径 | [] | true / true |
| stable_lane_stable | stable_lane | stable | path | stable_lane 至 stable | 相邻地块间真实门道或小径 | [] | true / true |
| stable_lane_kitchen_lane | stable_lane | kitchen_lane | path | stable_lane 至 kitchen_lane | 相邻地块间真实门道或小径 | [] | true / true |
| kitchen_lane_kitchen | kitchen_lane | kitchen | path | kitchen_lane 至 kitchen | 相邻地块间真实门道或小径 | [] | true / true |
| flower_gate_garden_path | flower_gate | garden_path | path | flower_gate 至 garden_path | 相邻地块间真实门道或小径 | [] | true / true |
| garden_path_courtyard | garden_path | courtyard | path | garden_path 至 courtyard | 相邻地块间真实门道或小径 | [] | true / true |
| courtyard_garden_row_one | courtyard | garden_row_one | path | courtyard 至 garden_row_one | 相邻地块间真实门道或小径 | [] | true / true |
| garden_row_one_garden_row_two | garden_row_one | garden_row_two | path | garden_row_one 至 garden_row_two | 相邻地块间真实门道或小径 | [] | true / true |
| garden_row_two_garden_shed | garden_row_two | garden_shed | path | garden_row_two 至 garden_shed | 相邻地块间真实门道或小径 | [] | true / true |
| laundry_garden_shed | laundry | garden_shed | path | laundry 至 garden_shed | 相邻地块间真实门道或小径 | [] | true / true |

```mermaid
flowchart LR
  G_courtyard["中庭<br/>courtyard<br/>(0, 2)"]
  G_service_lane["杂役院过道<br/>service_lane<br/>(-1, 3)"]
  G_laundry["晾衣房<br/>laundry<br/>(-2, 4)"]
  G_stable_lane["马房外路<br/>stable_lane<br/>(-1, 4)"]
  G_stable["马房<br/>stable<br/>(-1, 5)"]
  G_kitchen_lane["厨房外路<br/>kitchen_lane<br/>(0, 4)"]
  G_kitchen["厨房后门<br/>kitchen<br/>(0, 5)"]
  G_garden_path["花圃主径<br/>garden_path<br/>(0, 3)"]
  G_garden_row_one["花圃第一垄<br/>garden_row_one<br/>(-1, 2)"]
  G_garden_row_two["花圃第二垄<br/>garden_row_two<br/>(-2, 3)"]
  G_garden_shed["园丁棚<br/>garden_shed<br/>(-3, 4)"]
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

本轮新增相邻展开如下。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| willow_manor | willow_manor_graph | 柳溪庄园 | 庄园建筑、回廊与取证庭院 | 1 | null | ash_path、ash_heap |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ash_path | willow_manor | 花圃灰堆小路 | 花圃灰堆小路的实际空间地块 | (-4, 5) | road | [] | true / true | Assets/terrain/Li/road.json |
| ash_heap | willow_manor | 花圃灰堆 | 花圃灰堆的实际空间地块 | (-5, 6) | rubble | [] | true / true | Assets/terrain/Li/rubble.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| garden_shed_ash_path | garden_shed | ash_path | path | garden_shed 至 ash_path | 相邻地块间真实门道或小径 | [] | true / true |
| ash_path_ash_heap | ash_path | ash_heap | path | ash_path 至 ash_heap | 相邻地块间真实门道或小径 | [] | true / true |

```mermaid
flowchart LR
  G_ash_path["花圃灰堆小路<br/>ash_path<br/>(-4, 5)"]
  G_ash_heap["花圃灰堆<br/>ash_heap<br/>(-5, 6)"]
  G_garden_shed ---|path| G_ash_path
  G_ash_path ---|path| G_ash_heap
```

## Round 4

本轮没有新增 Graph；保留此前全部地块与运行状态。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |

```mermaid
flowchart LR
```

## Round 5

本轮新增相邻展开如下。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| willow_manor | willow_manor_graph | 柳溪庄园 | 庄园建筑、回廊与取证庭院 | 1 | null | archive_lane、archive_room、front_notice |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| archive_lane | willow_manor | 档案室外廊 | 档案室外廊的实际空间地块 | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| archive_room | willow_manor | 档案室 | 档案室的实际空间地块 | (0, -2) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| front_notice | willow_manor | 前厅公告位 | 前厅公告位的实际空间地块 | (1, -1) | hall | [] | true / true | Assets/terrain/Li/hall.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| manor_hall_archive_lane | manor_hall | archive_lane | path | manor_hall 至 archive_lane | 相邻地块间真实门道或小径 | [] | true / true |
| archive_lane_archive_room | archive_lane | archive_room | path | archive_lane 至 archive_room | 相邻地块间真实门道或小径 | [] | true / true |
| manor_hall_front_notice | manor_hall | front_notice | path | manor_hall 至 front_notice | 相邻地块间真实门道或小径 | [] | true / true |

```mermaid
flowchart LR
  G_archive_lane["档案室外廊<br/>archive_lane<br/>(0, -1)"]
  G_archive_room["档案室<br/>archive_room<br/>(0, -2)"]
  G_front_notice["前厅公告位<br/>front_notice<br/>(1, -1)"]
  G_manor_hall ---|path| G_archive_lane
  G_archive_lane ---|path| G_archive_room
  G_manor_hall ---|path| G_front_notice
```
