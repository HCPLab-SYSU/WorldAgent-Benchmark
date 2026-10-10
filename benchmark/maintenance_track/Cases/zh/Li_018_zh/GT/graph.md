# Li_018：Graph 拆解

- Graph 根：`machine_shop_graph`；名称：机修车间地图；说明：车间点亮案例的初始空地图；`asset_path`：`null`
- Initial Graph：三个难度均只含相同的空 Graph 根。

## Round 1

厂区以西侧厂门为界，装卸院与料库在西，主车间在东，发电与水务沿北侧检修带布置。一级区块采用同一尺度；步行和推车都经实际通道逐段移动。成品库和计量室有独立门口；油罐围堰与北墙根仅为可见不可进入的边界。中央搬运道服务天车，南侧步行廊绕开搬运跨间，两条路线均连到机床开间。三路配电开关集中于配电室，照明后的下一 Step 可以并行合机床与天车回路。冷却泵有机组旁本地合闸钮，也可从配电室远控合闸；实际启泵在发电机位。装刀与测件在机床工位，计量室用于恒温和量块比对。厂门交接位是本故事的交付边界，不模拟厂外运输。

装卸台至机组最短两次移动，至机床区最短四次。途中地块记录真实行程，不逐格增设 E。厂区全部空间在本轮公开，后续只增加设备与故事。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `machine_shop` | `machine_shop_graph` | 机修车间 | 围墙内装卸院、生产开间、检修带与库房 | `1` | `null` | `loading_dock`、`gen_set`、`control_room`、`light_grid`、`lathe_bay`、`crane_lane`、`coolant_gallery`、`tool_bench`、`gauge_room`、`material_yard`、`finished_store`、`dispatch_gate`、`logistics_aisle`、`east_walk`、`utility_lane`、`service_court`、`cooling_return`、`yard_parking`、`supply_aisle`、`staff_rest`、`lathe_rear`、`tank_bund`、`north_wall` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `loading_dock` | `machine_shop` | 装卸台 | 柴油桶与刀具料架所在中央装卸院 | `(0, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `gen_set` | `machine_shop` | 发电机位 | 机组油箱水箱与泵本地开关的检修平台 | `(2, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `control_room` | `machine_shop` | 配电室 | 主柜及三路配电开关集中操作点，量具柜所在房间，泵合闸可在此远控 | `(1, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `light_grid` | `machine_shop` | 照明区 | 照明检修开间与南侧步行廊入口 | `(0, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `lathe_bay` | `machine_shop` | 机床区 | 切削返修装刀测件工位，含工件台与近机料架 | `(3, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `crane_lane` | `machine_shop` | 天车道 | 主车间中央搬运跨间 | `(2, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `coolant_gallery` | `machine_shop` | 冷却通廊 | 阀组接头与压力表的实际操作点 | `(3, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `tool_bench` | `machine_shop` | 工装台 | 机床东侧备料和工具维护空间 | `(4, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `gauge_room` | `machine_shop` | 计量室 | 恒温和量块比对的封闭房间 | `(1, 2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `material_yard` | `machine_shop` | 料区 | 西侧原料库存与退料点 | `(-1, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `finished_store` | `machine_shop` | 成品库 | 西北侧成品收发库房 | `(-1, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `dispatch_gate` | `machine_shop` | 出厂交接位 | 厂门内库外交货位置，是厂内运输的边界 | `(-2, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `logistics_aisle` | `machine_shop` | 搬运通道西段 | 装卸台至天车跨间的运料行程 | `(1, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `east_walk` | `machine_shop` | 南廊东段 | 配电室通往机床工位的步行廊 | `(2, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `utility_lane` | `machine_shop` | 北检修道 | 机组检修与液料推车通道 | `(1, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `service_court` | `machine_shop` | 库前服务院 | 装卸院与成品库前的收发回转空间 | `(0, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `cooling_return` | `machine_shop` | 管路回廊 | 冷却通廊至机床开间的连续检修路线 | `(3, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `yard_parking` | `machine_shop` | 厂门等候湾 | 车辆等候与库门前回转空间 | `(-2, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `supply_aisle` | `machine_shop` | 南库侧道 | 料区通往照明检修开间的人员支路 | `(-1, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `staff_rest` | `machine_shop` | 休息间 | 南廊旁的非生产空间 | `(0, 2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `lathe_rear` | `machine_shop` | 机床后检修侧道 | 通往工装台的设备背面维护支路 | `(3, 2)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `tank_bund` | `machine_shop` | 油罐围堰 | 机组北侧安全围堰不可进入 | `(2, -2)` | `industrial` | `["barrier"]` | `true / false` | `Assets/terrain/Li/workshop.json` |
| `north_wall` | `machine_shop` | 北墙根 | 库房北侧围墙不可作为绕行路线 | `(-1, -2)` | `industrial` | `["barrier"]` | `true / false` | `Assets/terrain/Li/workshop.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `dock_material` | `loading_dock` | `material_yard` | `road` | 料区入口 | 装卸院西侧入料道 | `[]` | `true / true` |
| `dock_logistics` | `loading_dock` | `logistics_aisle` | `road` | 运料道入口 | 装卸台进入搬运通道 | `[]` | `true / true` |
| `logistics_crane` | `logistics_aisle` | `crane_lane` | `road` | 搬运道东段 | 搬运通道通天车跨间 | `[]` | `true / true` |
| `crane_return` | `crane_lane` | `cooling_return` | `road` | 跨间东道 | 天车跨间到回廊 | `[]` | `true / true` |
| `return_lathe` | `cooling_return` | `lathe_bay` | `road` | 机床北入口 | 回廊进入切削开间 | `[]` | `true / true` |
| `dock_light` | `loading_dock` | `light_grid` | `road` | 南廊入口 | 装卸台至照明开间 | `[]` | `true / true` |
| `light_control` | `light_grid` | `control_room` | `door` | 配电室西门 | 照明开间进入配电室 | `[]` | `true / true` |
| `control_walk` | `control_room` | `east_walk` | `door` | 配电室东门 | 配电室进入南廊 | `[]` | `true / true` |
| `walk_lathe` | `east_walk` | `lathe_bay` | `road` | 机床南入口 | 南廊进入切削开间 | `[]` | `true / true` |
| `dock_service` | `loading_dock` | `service_court` | `road` | 库前院口 | 装卸院到服务院 | `[]` | `true / true` |
| `service_utility` | `service_court` | `utility_lane` | `road` | 北道西段 | 服务院至机组检修道 | `[]` | `true / true` |
| `logistics_utility` | `logistics_aisle` | `utility_lane` | `road` | 北道联络口 | 搬运道与检修道交叉口 | `[]` | `true / true` |
| `utility_gen` | `utility_lane` | `gen_set` | `road` | 机组入口 | 检修道抵机组平台 | `[]` | `true / true` |
| `logistics_gen` | `logistics_aisle` | `gen_set` | `road` | 机组南入口 | 推送液料的侧向坡道 | `[]` | `true / true` |
| `gen_gallery` | `gen_set` | `coolant_gallery` | `road` | 管廊西口 | 机组平台通阀组平台 | `[]` | `true / true` |
| `gallery_return` | `coolant_gallery` | `cooling_return` | `road` | 管廊转角 | 阀组平台通机床回廊 | `[]` | `true / true` |
| `lathe_tools` | `lathe_bay` | `tool_bench` | `road` | 工装台通道 | 工位通东侧工具空间 | `[]` | `true / true` |
| `lathe_rear_link` | `lathe_bay` | `lathe_rear` | `road` | 后检修入口 | 工位通后侧维护通道 | `[]` | `true / true` |
| `rear_tools` | `lathe_rear` | `tool_bench` | `road` | 工装维护口 | 后侧检修通道通工装台 | `[]` | `true / true` |
| `control_gauge` | `control_room` | `gauge_room` | `door` | 计量室门 | 配电室旁进入恒温房 | `[]` | `true / true` |
| `light_rest` | `light_grid` | `staff_rest` | `door` | 休息间门 | 照明开间旁进入休息房 | `[]` | `true / true` |
| `material_south` | `material_yard` | `supply_aisle` | `road` | 料库侧门 | 料区南侧人员支路 | `[]` | `true / true` |
| `south_light` | `supply_aisle` | `light_grid` | `road` | 南侧联络道 | 库侧道连接照明开间 | `[]` | `true / true` |
| `service_store` | `service_court` | `finished_store` | `door` | 成品库收发门 | 服务院进入成品库 | `[]` | `true / true` |
| `store_parking` | `finished_store` | `yard_parking` | `door` | 成品库外门 | 库房通厂门等候湾 | `[]` | `true / true` |
| `parking_dispatch` | `yard_parking` | `dispatch_gate` | `road` | 交接侧道 | 等候湾进入交接位 | `[]` | `true / true` |
| `material_dispatch` | `material_yard` | `dispatch_gate` | `road` | 厂门主道 | 料区通交接位 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph machine_shop ["一级区块：机修车间"]
    G_loading_dock{{"装卸台<br/>loading_dock<br/>(0, 0)"}}
    G_gen_set{{"发电机位<br/>gen_set<br/>(2, -1)"}}
    G_control_room{{"配电室<br/>control_room<br/>(1, 1)"}}
    G_light_grid{{"照明区<br/>light_grid<br/>(0, 1)"}}
    G_lathe_bay{{"机床区<br/>lathe_bay<br/>(3, 1)"}}
    G_crane_lane{{"天车道<br/>crane_lane<br/>(2, 0)"}}
    G_coolant_gallery{{"冷却通廊<br/>coolant_gallery<br/>(3, -1)"}}
    G_tool_bench{{"工装台<br/>tool_bench<br/>(4, 1)"}}
    G_gauge_room{{"计量室<br/>gauge_room<br/>(1, 2)"}}
    G_material_yard{{"料区<br/>material_yard<br/>(-1, 0)"}}
    G_finished_store{{"成品库<br/>finished_store<br/>(-1, -1)"}}
    G_dispatch_gate{{"出厂交接位<br/>dispatch_gate<br/>(-2, 0)"}}
    G_logistics_aisle{{"搬运通道西段<br/>logistics_aisle<br/>(1, 0)"}}
    G_east_walk{{"南廊东段<br/>east_walk<br/>(2, 1)"}}
    G_utility_lane{{"北检修道<br/>utility_lane<br/>(1, -1)"}}
    G_service_court{{"库前服务院<br/>service_court<br/>(0, -1)"}}
    G_cooling_return{{"管路回廊<br/>cooling_return<br/>(3, 0)"}}
    G_yard_parking{{"厂门等候湾<br/>yard_parking<br/>(-2, -1)"}}
    G_supply_aisle{{"南库侧道<br/>supply_aisle<br/>(-1, 1)"}}
    G_staff_rest{{"休息间<br/>staff_rest<br/>(0, 2)"}}
    G_lathe_rear{{"机床后检修侧道<br/>lathe_rear<br/>(3, 2)"}}
    G_tank_bund{{"油罐围堰<br/>tank_bund<br/>(2, -2)"}}
    G_north_wall{{"北墙根<br/>north_wall<br/>(-1, -2)"}}
  end
  G_loading_dock ---|road| G_material_yard
  G_loading_dock ---|road| G_logistics_aisle
  G_logistics_aisle ---|road| G_crane_lane
  G_crane_lane ---|road| G_cooling_return
  G_cooling_return ---|road| G_lathe_bay
  G_loading_dock ---|road| G_light_grid
  G_light_grid ---|door| G_control_room
  G_control_room ---|door| G_east_walk
  G_east_walk ---|road| G_lathe_bay
  G_loading_dock ---|road| G_service_court
  G_service_court ---|road| G_utility_lane
  G_logistics_aisle ---|road| G_utility_lane
  G_utility_lane ---|road| G_gen_set
  G_logistics_aisle ---|road| G_gen_set
  G_gen_set ---|road| G_coolant_gallery
  G_coolant_gallery ---|road| G_cooling_return
  G_lathe_bay ---|road| G_tool_bench
  G_lathe_bay ---|road| G_lathe_rear
  G_lathe_rear ---|road| G_tool_bench
  G_control_room ---|door| G_gauge_room
  G_light_grid ---|door| G_staff_rest
  G_material_yard ---|road| G_supply_aisle
  G_supply_aisle ---|road| G_light_grid
  G_service_court ---|door| G_finished_store
  G_finished_store ---|door| G_yard_parking
  G_yard_parking ---|road| G_dispatch_gate
  G_material_yard ---|road| G_dispatch_gate
```

## Round 2

本轮无新增。沿用已公开的完整厂区。

## Round 3

本轮无新增。沿用已公开的完整厂区。

## Round 4

本轮无新增。沿用已公开的完整厂区。

## Round 5

本轮无新增。沿用已公开的完整厂区。
