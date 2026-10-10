# Li_016：Graph 拆解

- Graph 根：`qingxu_graph`；名称：清虚山门地图；说明：清虚山门及后山可行区域；`asset_path`：`null`
- 三难度 Initial 只有根，Round 1 提供完整有限区域。后轮不临时创造两处药坡或矿壁，也不以少数任务点直连代替道路。

## Round 1

院区包括门庭、石阶、主堂、库房、经阁、静室支路、庭园、药圃分支、功法阁和演武院；后山以连续山径、岩弯、洞外、矿道和两采区展开。区域外为不纳入本案的山体，不能离开已给出的路径；显式院墙与塌井不可进入。每条边均连轴坐标相邻格。洞外可到达，但唯一入洞边 mine_entry 初始不可通行，后续破障和开门才能改变；石障并不堵到达洞外施符的山径。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `qingxu_sect` | `qingxu_graph` | 清虚山门与后山 | 建成院落和围绕实际山径的有限可行地区 | `1` | `null` | `sect_gate`、`gate_steps`、`root_stone_platform`、`forecourt`、`inner_affairs_hall`、`sect_store`、`east_court`、`scripture_pavilion`、`quiet_path`、`quiet_porch`、`cave_dwelling`、`rest_garden`、`well_corner`、`ridge_wall`、`south_walk`、`garden_entry`、`herb_garden`、`sun_path`、`sunny_slope`、`valley_bridge`、`shaded_valley`、`alchemy_room`、`manual_corridor`、`manual_vault`、`martial_approach`、`martial_ground`、`rear_steps`、`rear_mountain_gate`、`pine_path`、`rock_turn`、`spirit_mine_mouth`、`mine_threshold`、`ore_passage`、`east_ore_wall`、`mine_bend`、`mine_chamber`、`collapsed_shaft`、`guard_niche`、`true_approach`、`true_hall`、`south_wall` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `sect_gate` | `qingxu_sect` | 山门 | 守门验帖处，林寒初在此 | `(0, 0)` | `ground` | `["entrance"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `gate_steps` | `qingxu_sect` | 山门石阶 | 山门至测灵台的台阶 | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `root_stone_platform` | `qingxu_sect` | 测灵台 | 台主、测灵石和灵根档案所在 | `(2, 0)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Li/courtyard.json` |
| `forecourt` | `qingxu_sect` | 门前庭 | 通主堂及真传支院的分岔 | `(1, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Li/courtyard.json` |
| `inner_affairs_hall` | `qingxu_sect` | 内门执事堂 | 报到、派工、月例及灵石账务 | `(2, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `sect_store` | `qingxu_sect` | 宗门库房 | 最终归还筑基拓本与内门令的库位 | `(3, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `east_court` | `qingxu_sect` | 东院 | 静室、库房和丹房之间的院路 | `(4, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Li/courtyard.json` |
| `scripture_pavilion` | `qingxu_sect` | 藏经阁 | 吐纳诀与三支灵香存放处 | `(3, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `quiet_path` | `qingxu_sect` | 静室支路 | 经阁至静室的清静小路 | `(4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `quiet_porch` | `qingxu_sect` | 静室外廊 | 核功执事及境界簿固定所在 | `(5, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `cave_dwelling` | `qingxu_sect` | 静室 | 洒扫、吐纳、服丹和筑基闭关处 | `(6, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `rest_garden` | `qingxu_sect` | 松庭 | 静室支路旁日常休息支区 | `(4, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `well_corner` | `qingxu_sect` | 井台角 | 松庭尽端日用水井，不产本案灵药 | `(5, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ridge_wall` | `qingxu_sect` | 静室后墙 | 院落固定边界 | `(6, -1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/rubble.json` |
| `south_walk` | `qingxu_sect` | 南廊 | 执事堂至药圃、功法阁的分岔 | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `garden_entry` | `qingxu_sect` | 药圃前路 | 药圃管事院入口通道 | `(3, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `herb_garden` | `qingxu_sect` | 药圃管事处 | 称草、收草库与报酬钱箱所在 | `(4, 2)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/grass.json` |
| `sun_path` | `qingxu_sect` | 阳坡上行路 | 从管事处登向阳药坡 | `(4, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `sunny_slope` | `qingxu_sect` | 药圃阳坡 | 本次可采两株的向阳药田 | `(5, 3)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/grass.json` |
| `valley_bridge` | `qingxu_sect` | 阴谷小桥 | 阳坡与管事处通往阴谷的分岔 | `(5, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `shaded_valley` | `qingxu_sect` | 药圃阴谷 | 本次可采两株的阴湿药田 | `(6, 2)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/grass.json` |
| `alchemy_room` | `qingxu_sect` | 丹房 | 足额付款、丹房收款和聚气丹交付 | `(5, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `manual_corridor` | `qingxu_sect` | 功法阁前廊 | 南廊到功法阁的步道 | `(2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `manual_vault` | `qingxu_sect` | 功法阁 | 守阁、御风诀、押箱与押金册 | `(3, 3)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `martial_approach` | `qingxu_sect` | 演武院前道 | 功法阁至演武院的门前路 | `(3, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `martial_ground` | `qingxu_sect` | 演武场 | 教习、演武录和完整三段习练场 | `(4, 4)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Li/courtyard.json` |
| `rear_steps` | `qingxu_sect` | 后山石阶 | 演武院外登后山道口 | `(5, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `rear_mountain_gate` | `qingxu_sect` | 后山道口 | 矿灯借还库位，不是矿洞门体 | `(6, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `pine_path` | `qingxu_sect` | 松林山径 | 后山道口到岩弯的连续山路 | `(7, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `rock_turn` | `qingxu_sect` | 岩壁转弯 | 通向洞外的最后山径 | `(8, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `spirit_mine_mouth` | `qingxu_sect` | 灵脉洞外 | 可站在门外施符和开关门 | `(9, 4)` | `ruins` | `[]` | `true / true` | `Assets/terrain/Li/rubble.json` |
| `mine_threshold` | `qingxu_sect` | 洞内门道 | 唯一入矿边的内端，门未开不能到达 | `(10, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `ore_passage` | `qingxu_sect` | 矿道前段 | 门道到东壁采区的连续内道 | `(11, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `east_ore_wall` | `qingxu_sect` | 东壁采区 | 初有两枚可采灵石 | `(12, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `mine_bend` | `qingxu_sect` | 深处矿道弯 | 两采区之间的弯道 | `(12, 5)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `mine_chamber` | `qingxu_sect` | 矿洞深处 | 初有三枚可采灵石 | `(13, 5)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `collapsed_shaft` | `qingxu_sect` | 塌井 | 东壁侧坍塌不可进入区 | `(13, 4)` | `ruins` | `["blocked"]` | `true / false` | `Assets/terrain/Li/rubble.json` |
| `guard_niche` | `qingxu_sect` | 洞内避让龛 | 门道旁可停留避让的短支区 | `(10, 5)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `true_approach` | `qingxu_sect` | 真传堂前道 | 门庭至真传院的独立支路 | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `true_hall` | `qingxu_sect` | 真传堂 | 长老授名、授牌和书吏记史处 | `(0, 2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `south_wall` | `qingxu_sect` | 功法院南墙 | 功法阁南侧固定边界 | `(2, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/rubble.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `s01` | `sect_gate` | `gate_steps` | `path` | 山门阶路 | 邻格石阶 | `[]` | `true / true` |
| `s02` | `gate_steps` | `root_stone_platform` | `path` | 测灵台阶 | 邻格石阶 | `[]` | `true / true` |
| `s03` | `gate_steps` | `forecourt` | `path` | 门庭岔路 | 邻格院路 | `[]` | `true / true` |
| `s04` | `forecourt` | `inner_affairs_hall` | `path` | 主堂入口 | 邻格院路 | `[]` | `true / true` |
| `s05` | `inner_affairs_hall` | `root_stone_platform` | `path` | 主堂北门 | 邻格院路 | `[]` | `true / true` |
| `s06` | `root_stone_platform` | `scripture_pavilion` | `path` | 藏经阁前路 | 邻格院路 | `[]` | `true / true` |
| `s07` | `inner_affairs_hall` | `sect_store` | `path` | 宗门库门 | 邻格院路 | `[]` | `true / true` |
| `s08` | `sect_store` | `scripture_pavilion` | `path` | 经阁侧门 | 邻格院路 | `[]` | `true / true` |
| `s09` | `sect_store` | `east_court` | `path` | 东院西段 | 邻格院路 | `[]` | `true / true` |
| `s10` | `scripture_pavilion` | `quiet_path` | `path` | 静室支路入口 | 邻格山路 | `[]` | `true / true` |
| `s11` | `quiet_path` | `quiet_porch` | `path` | 静室支路后段 | 邻格山路 | `[]` | `true / true` |
| `s12` | `quiet_porch` | `cave_dwelling` | `path` | 静室门 | 邻格门道 | `[]` | `true / true` |
| `s13` | `east_court` | `quiet_path` | `path` | 东院静室岔路 | 邻格院路 | `[]` | `true / true` |
| `s14` | `quiet_path` | `rest_garden` | `path` | 松庭支路 | 邻格步道 | `[]` | `true / true` |
| `s15` | `rest_garden` | `well_corner` | `path` | 井台支路 | 邻格步道 | `[]` | `true / true` |
| `s16` | `inner_affairs_hall` | `south_walk` | `path` | 南廊入口 | 邻格院路 | `[]` | `true / true` |
| `s17` | `south_walk` | `garden_entry` | `path` | 药圃前道 | 邻格院路 | `[]` | `true / true` |
| `s18` | `garden_entry` | `herb_garden` | `path` | 管事院入口 | 邻格院路 | `[]` | `true / true` |
| `s19` | `herb_garden` | `sun_path` | `path` | 阳坡支路前段 | 邻格坡道 | `[]` | `true / true` |
| `s20` | `sun_path` | `sunny_slope` | `path` | 阳坡支路后段 | 邻格坡道 | `[]` | `true / true` |
| `s21` | `sunny_slope` | `valley_bridge` | `path` | 阳坡下谷道 | 邻格坡道 | `[]` | `true / true` |
| `s22` | `herb_garden` | `valley_bridge` | `path` | 阴谷小桥西端 | 邻格步道 | `[]` | `true / true` |
| `s23` | `valley_bridge` | `shaded_valley` | `path` | 阴谷小桥东端 | 邻格步道 | `[]` | `true / true` |
| `s24` | `east_court` | `alchemy_room` | `path` | 丹房院门 | 邻格院路 | `[]` | `true / true` |
| `s25` | `alchemy_room` | `valley_bridge` | `path` | 丹房药圃小径 | 邻格步道 | `[]` | `true / true` |
| `s26` | `south_walk` | `manual_corridor` | `path` | 功法阁前廊北段 | 邻格院路 | `[]` | `true / true` |
| `s27` | `manual_corridor` | `manual_vault` | `path` | 功法阁入口 | 邻格院路 | `[]` | `true / true` |
| `s28` | `manual_vault` | `martial_approach` | `path` | 演武院前道入口 | 邻格院路 | `[]` | `true / true` |
| `s29` | `martial_approach` | `martial_ground` | `path` | 演武场入口 | 邻格院路 | `[]` | `true / true` |
| `s30` | `martial_ground` | `rear_steps` | `path` | 后山石阶前段 | 邻格石阶 | `[]` | `true / true` |
| `s31` | `rear_steps` | `rear_mountain_gate` | `path` | 后山石阶后段 | 邻格石阶 | `[]` | `true / true` |
| `s32` | `rear_mountain_gate` | `pine_path` | `path` | 松林山径入口 | 邻格山路 | `[]` | `true / true` |
| `s33` | `pine_path` | `rock_turn` | `path` | 松林至岩弯 | 邻格山路 | `[]` | `true / true` |
| `s34` | `rock_turn` | `spirit_mine_mouth` | `path` | 洞外前径 | 邻格山路 | `[]` | `true / true` |
| `mine_entry` | `spirit_mine_mouth` | `mine_threshold` | `path` | 矿洞唯一门道 | 初受门体与石障封锁，破障后开门才可通行 | `["gated"]` | `true / false` |
| `s35` | `mine_threshold` | `ore_passage` | `path` | 矿道前段 | 邻格内道 | `[]` | `true / true` |
| `s36` | `ore_passage` | `east_ore_wall` | `path` | 东壁采区入口 | 邻格内道 | `[]` | `true / true` |
| `s37` | `east_ore_wall` | `mine_bend` | `path` | 深处弯道前段 | 邻格内道 | `[]` | `true / true` |
| `s38` | `mine_bend` | `mine_chamber` | `path` | 深处弯道后段 | 邻格内道 | `[]` | `true / true` |
| `s39` | `mine_threshold` | `guard_niche` | `path` | 避让龛支路 | 邻格短支路 | `[]` | `true / true` |
| `s40` | `forecourt` | `true_approach` | `path` | 真传院前路 | 邻格院路 | `[]` | `true / true` |
| `s41` | `true_approach` | `true_hall` | `path` | 真传堂入口 | 邻格院路 | `[]` | `true / true` |

```mermaid
flowchart LR
  G_sect_gate["山门<br/>sect_gate<br/>(0, 0)"]
  G_gate_steps["山门石阶<br/>gate_steps<br/>(1, 0)"]
  G_root_stone_platform["测灵台<br/>root_stone_platform<br/>(2, 0)"]
  G_forecourt["门前庭<br/>forecourt<br/>(1, 1)"]
  G_inner_affairs_hall["内门执事堂<br/>inner_affairs_hall<br/>(2, 1)"]
  G_sect_store["宗门库房<br/>sect_store<br/>(3, 1)"]
  G_east_court["东院<br/>east_court<br/>(4, 1)"]
  G_scripture_pavilion["藏经阁<br/>scripture_pavilion<br/>(3, 0)"]
  G_quiet_path["静室支路<br/>quiet_path<br/>(4, 0)"]
  G_quiet_porch["静室外廊<br/>quiet_porch<br/>(5, 0)"]
  G_cave_dwelling["静室<br/>cave_dwelling<br/>(6, 0)"]
  G_rest_garden["松庭<br/>rest_garden<br/>(4, -1)"]
  G_well_corner["井台角<br/>well_corner<br/>(5, -1)"]
  G_ridge_wall["静室后墙<br/>ridge_wall<br/>(6, -1)"]
  G_south_walk["南廊<br/>south_walk<br/>(2, 2)"]
  G_garden_entry["药圃前路<br/>garden_entry<br/>(3, 2)"]
  G_herb_garden["药圃管事处<br/>herb_garden<br/>(4, 2)"]
  G_sun_path["阳坡上行路<br/>sun_path<br/>(4, 3)"]
  G_sunny_slope["药圃阳坡<br/>sunny_slope<br/>(5, 3)"]
  G_valley_bridge["阴谷小桥<br/>valley_bridge<br/>(5, 2)"]
  G_shaded_valley["药圃阴谷<br/>shaded_valley<br/>(6, 2)"]
  G_alchemy_room["丹房<br/>alchemy_room<br/>(5, 1)"]
  G_manual_corridor["功法阁前廊<br/>manual_corridor<br/>(2, 3)"]
  G_manual_vault["功法阁<br/>manual_vault<br/>(3, 3)"]
  G_martial_approach["演武院前道<br/>martial_approach<br/>(3, 4)"]
  G_martial_ground["演武场<br/>martial_ground<br/>(4, 4)"]
  G_rear_steps["后山石阶<br/>rear_steps<br/>(5, 4)"]
  G_rear_mountain_gate["后山道口<br/>rear_mountain_gate<br/>(6, 4)"]
  G_pine_path["松林山径<br/>pine_path<br/>(7, 4)"]
  G_rock_turn["岩壁转弯<br/>rock_turn<br/>(8, 4)"]
  G_spirit_mine_mouth["灵脉洞外<br/>spirit_mine_mouth<br/>(9, 4)"]
  G_mine_threshold["洞内门道<br/>mine_threshold<br/>(10, 4)"]
  G_ore_passage["矿道前段<br/>ore_passage<br/>(11, 4)"]
  G_east_ore_wall["东壁采区<br/>east_ore_wall<br/>(12, 4)"]
  G_mine_bend["深处矿道弯<br/>mine_bend<br/>(12, 5)"]
  G_mine_chamber["矿洞深处<br/>mine_chamber<br/>(13, 5)"]
  G_collapsed_shaft["塌井<br/>collapsed_shaft<br/>(13, 4)"]
  G_guard_niche["洞内避让龛<br/>guard_niche<br/>(10, 5)"]
  G_true_approach["真传堂前道<br/>true_approach<br/>(1, 2)"]
  G_true_hall["真传堂<br/>true_hall<br/>(0, 2)"]
  G_south_wall["功法院南墙<br/>south_wall<br/>(2, 4)"]
  G_sect_gate --- G_gate_steps
  G_gate_steps --- G_root_stone_platform
  G_gate_steps --- G_forecourt
  G_forecourt --- G_inner_affairs_hall
  G_inner_affairs_hall --- G_root_stone_platform
  G_root_stone_platform --- G_scripture_pavilion
  G_inner_affairs_hall --- G_sect_store
  G_sect_store --- G_scripture_pavilion
  G_sect_store --- G_east_court
  G_scripture_pavilion --- G_quiet_path
  G_quiet_path --- G_quiet_porch
  G_quiet_porch --- G_cave_dwelling
  G_east_court --- G_quiet_path
  G_quiet_path --- G_rest_garden
  G_rest_garden --- G_well_corner
  G_inner_affairs_hall --- G_south_walk
  G_south_walk --- G_garden_entry
  G_garden_entry --- G_herb_garden
  G_herb_garden --- G_sun_path
  G_sun_path --- G_sunny_slope
  G_sunny_slope --- G_valley_bridge
  G_herb_garden --- G_valley_bridge
  G_valley_bridge --- G_shaded_valley
  G_east_court --- G_alchemy_room
  G_alchemy_room --- G_valley_bridge
  G_south_walk --- G_manual_corridor
  G_manual_corridor --- G_manual_vault
  G_manual_vault --- G_martial_approach
  G_martial_approach --- G_martial_ground
  G_martial_ground --- G_rear_steps
  G_rear_steps --- G_rear_mountain_gate
  G_rear_mountain_gate --- G_pine_path
  G_pine_path --- G_rock_turn
  G_rock_turn --- G_spirit_mine_mouth
  G_spirit_mine_mouth --- G_mine_threshold
  G_mine_threshold --- G_ore_passage
  G_ore_passage --- G_east_ore_wall
  G_east_ore_wall --- G_mine_bend
  G_mine_bend --- G_mine_chamber
  G_mine_threshold --- G_guard_niche
  G_forecourt --- G_true_approach
  G_true_approach --- G_true_hall
```

## Round 2

本轮无新增。完整药坡与阴谷均沿用 Round 1。

## Round 3

本轮无新增。完整功法阁与演武院均沿用 Round 1。

## Round 4

本轮无新增。矿洞门道初始封闭，运行中由明确开关门事件更新连接状态，不能覆盖静态基线。

## Round 5

本轮无新增。库房与真传堂沿用 Round 1。
