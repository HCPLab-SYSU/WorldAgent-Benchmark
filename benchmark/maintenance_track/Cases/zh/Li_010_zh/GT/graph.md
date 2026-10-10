# Li_010：Graph 拆解

- Graph 根：`granite_reach_graph`；名称：灰岩驿站地图；说明：从山林采石坡到驿道边界的完整驿站地区；`asset_path`：`null`
- Initial Graph：三个难度只预置 Graph 根。下列作者表为道路与场地权威，Connection 是逐格移动的唯一通行依据；河道与墙体是可见不可入的障碍，不凭坐标近邻自动通行。

## Round 1
灰岩驿周边地形与道路先展开；采石、采柴不在料场远程发生，主路外缘为商队实际进出地点。山洪河沟截断废场通林地的直线捷径，须绕井侧山路。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | 灰岩驿 | 山林、采石坡、驿站院落及进出驿道 | `1` | `null` | `gate_road`、`forecourt`、`stock_yard`、`ruined_yard`、`quarry_approach`、`quarry_face`、`well_court`、`well_point`、`tool_shed`、`woodland_path`、`woodland`、`flood_channel`、`north_road`、`outer_road`、`road_boundary`、`west_wall`、`pasture`、`stable_path` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_road` | `granite_reach` | 站前道路 | 商队停靠及招牌所在的站前空地 | `(0, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `forecourt` | `granite_reach` | 东前院 | 站前通往料场的货运分流院落 | `(1, 0)` | `yard` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `stock_yard` | `granite_reach` | 料场 | 已运达建材的集中保管处 | `(2, 0)` | `yard` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ruined_yard` | `granite_reach` | 塌棚废场 | 洪后待清拆棚址与旧木所在地 | `(3, 0)` | `ruin` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `quarry_approach` | `granite_reach` | 采石坡道 | 绕河沟上行的石料运输坡道 | `(4, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `quarry_face` | `granite_reach` | 采石场 | 石料在此开采，不在料场凭空增加 | `(5, -2)` | `quarry` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `well_court` | `granite_reach` | 井西院 | 井台与马厩方向的公共院道 | `(1, 1)` | `yard` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `well_point` | `granite_reach` | 井台 | 井设施与通林地道路的分岔处 | `(2, 1)` | `well` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `tool_shed` | `granite_reach` | 工具棚 | 锯凿维修及工坊前通路 | `(2, -1)` | `shed` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `woodland_path` | `granite_reach` | 林地山路 | 河沟南侧砍柴运输通路 | `(3, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `woodland` | `granite_reach` | 砍拾山林 | 窑柴实际砍拾的林地 | `(4, 1)` | `woodland` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `flood_channel` | `granite_reach` | 山洪河沟 | 洪水冲开的深沟，无渡桥不可进入 | `(4, 0)` | `water` | `["obstacle"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `north_road` | `granite_reach` | 北驿道 | 站前通向外界的第一段驿道 | `(0, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `outer_road` | `granite_reach` | 外驿道 | 进出商队经过的外段道路 | `(0, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `road_boundary` | `granite_reach` | 驿道外缘 | 商队来前与离站后的实际停留位置 | `(0, -3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `west_wall` | `granite_reach` | 西侧旧墙 | 站前西侧连续墙体，没有穿墙捷径 | `(-1, 0)` | `wall` | `["obstacle"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `pasture` | `granite_reach` | 西侧放牧地 | 马厩外的既有放牧院地 | `(-1, 2)` | `pasture` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `stable_path` | `granite_reach` | 厩前院道 | 站前向正堂和马厩分岔的道路 | `(0, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_court` | `gate_road` | `forecourt` | `road` | 站前至东院 | 货运院道 | `[]` | `true / true` |
| `court_stock` | `forecourt` | `stock_yard` | `road` | 东院至料场 | 货运院道 | `[]` | `true / true` |
| `stock_ruin` | `stock_yard` | `ruined_yard` | `road` | 料场至废场 | 清废运输道 | `[]` | `true / true` |
| `ruin_slope` | `ruined_yard` | `quarry_approach` | `road` | 废场至坡道 | 沿河沟北侧上坡 | `[]` | `true / true` |
| `slope_quarry` | `quarry_approach` | `quarry_face` | `road` | 坡道至采石场 | 采石运输坡道 | `[]` | `true / true` |
| `stock_well` | `stock_yard` | `well_point` | `road` | 料场至井台 | 井侧道路 | `[]` | `true / true` |
| `well_to_court` | `well_point` | `well_court` | `road` | 井台至井西院 | 院道 | `[]` | `true / true` |
| `wellcourt_forecourt` | `well_court` | `forecourt` | `road` | 井西院至东前院 | 院道 | `[]` | `true / true` |
| `stock_tools` | `stock_yard` | `tool_shed` | `road` | 料场至工具棚 | 工坊前道 | `[]` | `true / true` |
| `well_forestpath` | `well_point` | `woodland_path` | `road` | 井台至林地山路 | 河沟南侧绕行道路 | `[]` | `true / true` |
| `forestpath_forest` | `woodland_path` | `woodland` | `road` | 山路至林地 | 砍柴运输道 | `[]` | `true / true` |
| `gate_north` | `gate_road` | `north_road` | `road` | 站前至北驿道 | 进出主道 | `[]` | `true / true` |
| `north_outer` | `north_road` | `outer_road` | `road` | 北驿道至外驿道 | 进出主道 | `[]` | `true / true` |
| `outer_boundary` | `outer_road` | `road_boundary` | `road` | 外驿道至边界 | 进出主道 | `[]` | `true / true` |
| `gate_stablepath` | `gate_road` | `stable_path` | `road` | 站前至厩前院道 | 庄内南向道路 | `[]` | `true / true` |
| `stablepath_wellcourt` | `stable_path` | `well_court` | `road` | 厩前院道至井西院 | 院落横道 | `[]` | `true / true` |
| `stablepath_pasture` | `stable_path` | `pasture` | `road` | 厩前院道至放牧地 | 放牧道路 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["一级区块：灰岩驿"]
    G_flood_channel{{"山洪河沟<br/>flood_channel<br/>(4, 0)"}}
    G_forecourt{{"东前院<br/>forecourt<br/>(1, 0)"}}
    G_gate_road{{"站前道路<br/>gate_road<br/>(0, 0)"}}
    G_north_road{{"北驿道<br/>north_road<br/>(0, -1)"}}
    G_outer_road{{"外驿道<br/>outer_road<br/>(0, -2)"}}
    G_pasture{{"西侧放牧地<br/>pasture<br/>(-1, 2)"}}
    G_quarry_approach{{"采石坡道<br/>quarry_approach<br/>(4, -1)"}}
    G_quarry_face{{"采石场<br/>quarry_face<br/>(5, -2)"}}
    G_road_boundary{{"驿道外缘<br/>road_boundary<br/>(0, -3)"}}
    G_ruined_yard{{"塌棚废场<br/>ruined_yard<br/>(3, 0)"}}
    G_stable_path{{"厩前院道<br/>stable_path<br/>(0, 1)"}}
    G_stock_yard{{"料场<br/>stock_yard<br/>(2, 0)"}}
    G_tool_shed{{"工具棚<br/>tool_shed<br/>(2, -1)"}}
    G_well_court{{"井西院<br/>well_court<br/>(1, 1)"}}
    G_well_point{{"井台<br/>well_point<br/>(2, 1)"}}
    G_west_wall{{"西侧旧墙<br/>west_wall<br/>(-1, 0)"}}
    G_woodland{{"砍拾山林<br/>woodland<br/>(4, 1)"}}
    G_woodland_path{{"林地山路<br/>woodland_path<br/>(3, 1)"}}
  end
  G_gate_road ---|road| G_forecourt
  G_forecourt ---|road| G_stock_yard
  G_stock_yard ---|road| G_ruined_yard
  G_ruined_yard ---|road| G_quarry_approach
  G_quarry_approach ---|road| G_quarry_face
  G_stock_yard ---|road| G_well_point
  G_well_point ---|road| G_well_court
  G_well_court ---|road| G_forecourt
  G_stock_yard ---|road| G_tool_shed
  G_well_point ---|road| G_woodland_path
  G_woodland_path ---|road| G_woodland
  G_gate_road ---|road| G_north_road
  G_north_road ---|road| G_outer_road
  G_outer_road ---|road| G_road_boundary
  G_gate_road ---|road| G_stable_path
  G_stable_path ---|road| G_well_court
  G_stable_path ---|road| G_pasture
```

## Round 2
工坊、窑务与货栈沿既有物流院道展开，不以任务点间的长距离直边代替道路。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | 灰岩驿 | 山林、采石坡、驿站院落及进出驿道 | `1` | `null` | `sawmill`、`mill_approach`、`kiln_path`、`kiln`、`freight_depot` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `sawmill` | `granite_reach` | 锯木坊 | 旧木加工和木器产地 | `(2, -2)` | `workshop` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `mill_approach` | `granite_reach` | 坊东运输道 | 工坊与窑务坡道的接续道路 | `(3, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `kiln_path` | `granite_reach` | 窑务坡道 | 砖窑与采石运输路交汇处 | `(4, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `kiln` | `granite_reach` | 砖窑 | 燃料实际消耗和成砖产地 | `(4, -3)` | `kiln` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `freight_depot` | `granite_reach` | 货栈 | 货栈容量三十件的实际存放地点 | `(1, -1)` | `depot` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `tools_mill` | `tool_shed` | `sawmill` | `road` | 工具棚至锯木坊 | 工坊道路 | `[]` | `true / true` |
| `mill_to_approach` | `sawmill` | `mill_approach` | `road` | 锯木坊至坊东道 | 工坊道路 | `[]` | `true / true` |
| `approach_kilnpath` | `mill_approach` | `kiln_path` | `road` | 坊东道至窑务坡道 | 建材运输道 | `[]` | `true / true` |
| `kilnpath_quarrypath` | `kiln_path` | `quarry_approach` | `road` | 窑务坡道至采石坡道 | 坡道连接段 | `[]` | `true / true` |
| `kilnpath_kiln` | `kiln_path` | `kiln` | `road` | 窑务坡道至砖窑 | 窑前道路 | `[]` | `true / true` |
| `depot_court` | `freight_depot` | `forecourt` | `road` | 货栈至东院 | 卸货运输道 | `[]` | `true / true` |
| `depot_gate` | `freight_depot` | `gate_road` | `road` | 货栈至站前 | 卸货运输道 | `[]` | `true / true` |
| `depot_tools` | `freight_depot` | `tool_shed` | `road` | 货栈至工具棚 | 物流横道 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["一级区块：灰岩驿"]
    G_forecourt{{"东前院（既有）<br/>forecourt<br/>(1, 0)"}}
    G_freight_depot{{"货栈<br/>freight_depot<br/>(1, -1)"}}
    G_gate_road{{"站前道路（既有）<br/>gate_road<br/>(0, 0)"}}
    G_kiln{{"砖窑<br/>kiln<br/>(4, -3)"}}
    G_kiln_path{{"窑务坡道<br/>kiln_path<br/>(4, -2)"}}
    G_mill_approach{{"坊东运输道<br/>mill_approach<br/>(3, -2)"}}
    G_quarry_approach{{"采石坡道（既有）<br/>quarry_approach<br/>(4, -1)"}}
    G_sawmill{{"锯木坊<br/>sawmill<br/>(2, -2)"}}
    G_tool_shed{{"工具棚（既有）<br/>tool_shed<br/>(2, -1)"}}
  end
  G_tool_shed ---|road| G_sawmill
  G_sawmill ---|road| G_mill_approach
  G_mill_approach ---|road| G_kiln_path
  G_kiln_path ---|road| G_quarry_approach
  G_kiln_path ---|road| G_kiln
  G_freight_depot ---|road| G_forecourt
  G_freight_depot ---|road| G_gate_road
  G_freight_depot ---|road| G_tool_shed
```

## Round 3
马厩与正堂在既有南院道路上展开。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | 灰岩驿 | 山林、采石坡、驿站院落及进出驿道 | `1` | `null` | `stable`、`hall_front`、`east_stable_lane` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `stable` | `granite_reach` | 新马厩 | 容纳六匹马的工地与厩舍 | `(0, 2)` | `stable` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `hall_front` | `granite_reach` | 正堂门面 | 重新开张与设宴地点 | `(-1, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `east_stable_lane` | `granite_reach` | 厩东料道 | 马厩向料场与后续棚址的运输道路 | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `stablepath_stable` | `stable_path` | `stable` | `road` | 厩前院道至马厩 | 牵马入厩道路 | `[]` | `true / true` |
| `stable_pasture` | `stable` | `pasture` | `road` | 马厩至放牧地 | 放牧道路 | `[]` | `true / true` |
| `stable_wellcourt` | `stable` | `well_court` | `road` | 马厩至井西院 | 厩舍院道 | `[]` | `true / true` |
| `stablepath_hall` | `stable_path` | `hall_front` | `road` | 厩前院道至正堂 | 绕西墙南端进入正堂 | `[]` | `true / true` |
| `hall_pasture` | `hall_front` | `pasture` | `road` | 正堂至放牧地 | 西院通道 | `[]` | `true / true` |
| `stable_eastlane` | `stable` | `east_stable_lane` | `road` | 马厩至厩东料道 | 建材道路 | `[]` | `true / true` |
| `eastlane_well` | `east_stable_lane` | `well_point` | `road` | 厩东料道至井台 | 建材道路 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["一级区块：灰岩驿"]
    G_east_stable_lane{{"厩东料道<br/>east_stable_lane<br/>(1, 2)"}}
    G_hall_front{{"正堂门面<br/>hall_front<br/>(-1, 1)"}}
    G_pasture{{"西侧放牧地（既有）<br/>pasture<br/>(-1, 2)"}}
    G_stable{{"新马厩<br/>stable<br/>(0, 2)"}}
    G_stable_path{{"厩前院道（既有）<br/>stable_path<br/>(0, 1)"}}
    G_well_court{{"井西院（既有）<br/>well_court<br/>(1, 1)"}}
    G_well_point{{"井台（既有）<br/>well_point<br/>(2, 1)"}}
  end
  G_stable_path ---|road| G_stable
  G_stable ---|road| G_pasture
  G_stable ---|road| G_well_court
  G_stable_path ---|road| G_hall_front
  G_hall_front ---|road| G_pasture
  G_stable ---|road| G_east_stable_lane
  G_east_stable_lane ---|road| G_well_point
```

## Round 4
灶房位于货栈后院，冬粮沿后院道路送达。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | 灰岩驿 | 山林、采石坡、驿站院落及进出驿道 | `1` | `null` | `kitchen_yard` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `kitchen_yard` | `granite_reach` | 灶房后院 | 与货栈隔一道后院的独立备冬存粮处 | `(1, -2)` | `yard` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `depot_kitchen` | `freight_depot` | `kitchen_yard` | `road` | 货栈至灶房后院 | 备冬粮专用后院道路 | `[]` | `true / true` |
| `kitchen_mill` | `kitchen_yard` | `sawmill` | `road` | 灶房后院至锯木坊 | 后院通路 | `[]` | `true / true` |
| `kitchen_outerroad` | `kitchen_yard` | `outer_road` | `road` | 灶房后院至外驿道 | 后院外侧道路 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["一级区块：灰岩驿"]
    G_freight_depot{{"货栈（既有）<br/>freight_depot<br/>(1, -1)"}}
    G_kitchen_yard{{"灶房后院<br/>kitchen_yard<br/>(1, -2)"}}
    G_outer_road{{"外驿道（既有）<br/>outer_road<br/>(0, -2)"}}
    G_sawmill{{"锯木坊（既有）<br/>sawmill<br/>(2, -2)"}}
  end
  G_freight_depot ---|road| G_kitchen_yard
  G_kitchen_yard ---|road| G_sawmill
  G_kitchen_yard ---|road| G_outer_road
```

## Round 5
草料棚在厩东运输道尽头、井台南侧，沿现有道路配送，不直连远处料场。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | 灰岩驿 | 山林、采石坡、驿站院落及进出驿道 | `1` | `null` | `fodder_shed` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `fodder_shed` | `granite_reach` | 草料棚址 | 厩东的草料棚石砖铁三作施工地点 | `(2, 2)` | `shed` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `eastlane_fodder` | `east_stable_lane` | `fodder_shed` | `road` | 厩东料道至棚址 | 草料建材运输道 | `[]` | `true / true` |
| `well_fodder` | `well_point` | `fodder_shed` | `road` | 井台至棚址 | 工地北侧道路 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["一级区块：灰岩驿"]
    G_east_stable_lane{{"厩东料道（既有）<br/>east_stable_lane<br/>(1, 2)"}}
    G_fodder_shed{{"草料棚址<br/>fodder_shed<br/>(2, 2)"}}
    G_well_point{{"井台（既有）<br/>well_point<br/>(2, 1)"}}
  end
  G_east_stable_lane ---|road| G_fodder_shed
  G_well_point ---|road| G_fodder_shed
```
