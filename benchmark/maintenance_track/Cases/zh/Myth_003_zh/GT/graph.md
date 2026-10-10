# Myth_003：Graph 拆解

Graph 根 id：`rain_archive`；name：`雨夜档案馆`；description：`围绕赠地契据展开的分室核验与原件保管现场`；asset_path：`null`。
三个难度 Initial Graph 均只含同一根，无其他初始地图。

## Round 1

园区采用连续半径4的六边形占地，后轮开放的工作翼在其预留位置补入；最终没有地面孔洞。每格边长2.4米，相邻中心约4.16米；同格厅室允许检查者与保管员近旁工作，道路须逐连接记录移动。边界墙、沟槽和关闭的修复工作间占据实体空间，border仅表示接壤，不能当作道路。庭院有顶回路与馆内主廊都可使用，不指定唯一运输路线。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `hall` | `rain_archive` | 档案馆园区 | 围墙内的阅览、检验、保管建筑与有顶庭院；格边长2.4米 | `2.4` | `null` | `desk`、`corridor`、`west`、`east`、`west_vestibule`、`east_vestibule`、`west_hall`、`east_hall`、`north_corridor`、`reference_shelves`、`north_store`、`reading_aisle`、`vault_lobby`、`foyer`、`entrance`、`cloakroom`、`courtyard`、`rain_walk`、`east_walk`、`service_turn`、`loading_bay`、`garden_path`、`garden_corner`、`west_wall`、`garden_drain`、`rain_garden`、`rear_wall`、`archive_wall`、`loading_hatch`、`loading_garden`、`wall_a`、`wall_b`、`wall_c`、`wall_d`、`wall_e`、`wall_f`、`wall_g`、`wall_h`、`wall_i`、`wall_j`、`wall_k`、`wall_l`、`wall_m`、`wall_n`、`wall_o`、`wall_p`、`wall_q`、`wall_r`、`wall_s`、`wall_t`、`wall_u`、`wall_v`、`wall_w`、`gate` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `desk` | `hall` | 阅览台 | 扣存争议页与保管现场 | `(0, 0)` | `study` | `[]` | `true / true` | `Assets/terrain/Myth/study.json` |
| `corridor` | `hall` | 中央走廊 | 阅览台北侧主廊交会点 | `(0, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west` | `hall` | 西记录室 | 单一前厅入口、实体隔音墙的独立访谈室；室内共用提示线路只传约定铃声，不传人声 | `(-2, -1)` | `study` | `["sound_isolated"]` | `true / true` | `Assets/terrain/Myth/study.json` |
| `east` | `hall` | 东校勘室 | 单一前厅入口、实体隔音墙的独立访谈室；室内共用提示线路只传约定铃声，不传人声 | `(2, -1)` | `study` | `["sound_isolated"]` | `true / true` | `Assets/terrain/Myth/study.json` |
| `west_vestibule` | `hall` | 西室前厅 | 进入西室前经过的隔音缓冲段 | `(-1, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `east_vestibule` | `hall` | 东室前厅 | 进入东室前经过的隔音缓冲段 | `(1, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west_hall` | `hall` | 西阅览廊 | 阅览台与检验翼之间的有顶通廊 | `(-1, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `east_hall` | `hall` | 东阅览廊 | 主楼与庭院回廊的连接段 | `(1, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `north_corridor` | `hall` | 北档案廊 | 前往独立记录工作翼的走廊 | `(0, -2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `reference_shelves` | `hall` | 公用目录架 | 主廊旁可查阅的普通目录区，不存涉案契据 | `(-1, -2)` | `archive` | `[]` | `true / true` | `Assets/terrain/Myth/archive.json` |
| `north_store` | `hall` | 修复工作间 | 唐仪历史炉边作业的工作间，调查时暂停进入，作业记录由馆方保管 | `(0, -3)` | `laboratory` | `["closed_workspace"]` | `true / false` | `Assets/terrain/Myth/laboratory.json` |
| `reading_aisle` | `hall` | 南阅览过道 | 阅览台、入口与密存翼的集散段 | `(0, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `vault_lobby` | `hall` | 保管翼门厅 | 密存翼开放前止于此处 | `(-1, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `foyer` | `hall` | 入馆前厅 | 避雨和交接随身物品的门厅 | `(0, 2)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `entrance` | `hall` | 门房接收区 | 门房钟与签收发生的固定区域，本轮不重演历史签收 | `(0, 3)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `cloakroom` | `hall` | 衣物暂存间 | 阅览来客的衣物寄存区域 | `(-1, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `courtyard` | `hall` | 东庭院有顶段 | 室内通行的庭院回廊，不需冒雨携纸 | `(1, 1)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `rain_walk` | `hall` | 南庭院雨廊 | 从前厅绕至东楼的有顶路线 | `(1, 2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `east_walk` | `hall` | 东庭院回廊 | 连续覆盖的东侧步行段 | `(2, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `service_turn` | `hall` | 东楼转角 | 回廊与收货区转向节点 | `(2, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `loading_bay` | `hall` | 馆内收货台 | 封存材料交入馆内后的临时接收面 | `(3, 0)` | `warehouse` | `["covered"]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `garden_path` | `hall` | 西庭院石径 | 衣物间外的有顶维护通道 | `(-2, 3)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `garden_corner` | `hall` | 西庭院维护角 | 石径尽头的排水维护落脚处 | `(-3, 3)` | `courtyard` | `[]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| west_wall | hall | 检验翼西墙 | 实体建筑侧墙，不可抄近道穿越 | (-3, 1) | wall | ["wall"] | true / false | Assets/terrain/Myth/wall.json |
| garden_drain | hall | 西排水沟 | 雨水汇集沟槽，不是步行路 | (-3, 2) | drain | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| rain_garden | hall | 下凹雨水花池 | 分隔前厅与维护石径的蓄水地面 | (-1, 3) | garden | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| rear_wall | hall | 档案翼隔墙 | 阻隔东室与北档案工作翼的实体墙 | (2, -2) | wall | ["wall"] | true / false | Assets/terrain/Myth/wall.json |
| archive_wall | hall | 档案翼外墙 | 北部工作翼的固定玻璃外墙 | (3, -3) | wall | ["wall"] | true / false | Assets/terrain/Myth/wall.json |
| loading_hatch | hall | 停用外投递口 | 已封死的旧投递口，不能进出内室 | (3, -2) | wall | ["sealed_boundary"] | true / false | Assets/terrain/Myth/wall.json |
| loading_garden | hall | 收货台隔离带 | 收货台北侧种植与排水隔离带 | (3, -1) | garden | ["barrier"] | true / false | Assets/terrain/Myth/garden.json |
| wall_a | hall | 西围墙一 | 园区边界实体围墙 | (-4, 0) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_b | hall | 西围墙二 | 园区边界实体围墙 | (-4, 1) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_c | hall | 西围墙三 | 园区边界实体围墙 | (-4, 2) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_d | hall | 西围墙四 | 园区边界实体围墙 | (-4, 3) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_e | hall | 西南围墙 | 园区边界实体围墙 | (-4, 4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_f | hall | 南围墙一 | 园区边界实体围墙 | (-3, 4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_g | hall | 南围墙二 | 园区边界实体围墙 | (-2, 4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_h | hall | 南围墙三 | 园区边界实体围墙 | (-1, 4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| `gate` | `hall` | 园区正门 | 本案唯一对外访客出入口内侧 | `(0, 4)` | `floor` | `["entrance"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| wall_i | hall | 东南围墙一 | 园区边界实体围墙 | (1, 3) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_j | hall | 东南围墙二 | 园区边界实体围墙 | (2, 2) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_k | hall | 东围墙一 | 园区边界实体围墙 | (3, 1) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_l | hall | 东围墙二 | 园区边界实体围墙 | (4, 0) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_m | hall | 东围墙三 | 园区边界实体围墙 | (4, -1) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_n | hall | 东围墙四 | 园区边界实体围墙 | (4, -2) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_o | hall | 东北围墙 | 园区边界实体围墙 | (4, -3) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_p | hall | 北围墙一 | 园区边界实体围墙 | (4, -4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_q | hall | 北围墙二 | 园区边界实体围墙 | (3, -4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_r | hall | 北围墙固定窗段 | 园区边界实体围墙中的固定玻璃窗段，邻接后轮开放的契据内室；无可开启窗扇或人员出入口 | (2, -4) | wall | ["boundary", "fixed_glass"] | true / false | Assets/terrain/Myth/wall.json |
| wall_s | hall | 北围墙四 | 园区边界实体围墙 | (1, -4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_t | hall | 西北围墙一 | 园区边界实体围墙 | (0, -4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_u | hall | 西北围墙二 | 园区边界实体围墙 | (-1, -3) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_v | hall | 西北围墙三 | 园区边界实体围墙 | (-2, -2) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_w | hall | 西北围墙四 | 园区边界实体围墙 | (-3, -1) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `desk_corridor` | `desk` | `corridor` | `road` | 阅览主廊 | 室内相邻通路 | `[]` | `true / true` |
| `corridor_west_vestibule` | `corridor` | `west_vestibule` | `road` | 西室前厅段 | 室内相邻通路 | `[]` | `true / true` |
| `west_vestibule_west` | `west_vestibule` | `west` | `door` | 西室隔音门 | 访谈时关闭，不向外传声；进出仍须经过此门 | `["sound_isolation"]` | `true / true` |
| `corridor_east_vestibule` | `corridor` | `east_vestibule` | `road` | 东室前厅段 | 室内相邻通路 | `[]` | `true / true` |
| `east_vestibule_east` | `east_vestibule` | `east` | `door` | 东室隔音门 | 访谈时关闭，不向外传声；进出仍须经过此门 | `["sound_isolation"]` | `true / true` |
| `desk_west_hall` | `desk` | `west_hall` | `road` | 西阅览廊口 | 室内相邻通路 | `[]` | `true / true` |
| `west_hall_west_vestibule` | `west_hall` | `west_vestibule` | `road` | 西廊转接 | 进入前厅的备选路线 | `[]` | `true / true` |
| `desk_east_hall` | `desk` | `east_hall` | `road` | 东阅览廊口 | 室内相邻通路 | `[]` | `true / true` |
| `east_hall_east_vestibule` | `east_hall` | `east_vestibule` | `road` | 东廊转接 | 进入前厅的备选路线 | `[]` | `true / true` |
| `corridor_north_corridor` | `corridor` | `north_corridor` | `road` | 北档案廊段 | 室内相邻通路 | `[]` | `true / true` |
| `north_corridor_reference_shelves` | `north_corridor` | `reference_shelves` | `road` | 目录架通道 | 公用查阅区入口 | `[]` | `true / true` |
| `reference_shelves_west_vestibule` | `reference_shelves` | `west_vestibule` | `road` | 目录架回路 | 主廊的另一有顶路线 | `[]` | `true / true` |
| `desk_reading_aisle` | `desk` | `reading_aisle` | `road` | 南阅览段 | 室内相邻通路 | `[]` | `true / true` |
| `reading_aisle_vault_lobby` | `reading_aisle` | `vault_lobby` | `road` | 保管翼前段 | 开放翼门前的有顶通道 | `[]` | `true / true` |
| `vault_lobby_west_hall` | `vault_lobby` | `west_hall` | `road` | 西侧回廊 | 阅览区备选路线 | `[]` | `true / true` |
| `reading_aisle_foyer` | `reading_aisle` | `foyer` | `road` | 南前厅段 | 室内相邻通路 | `[]` | `true / true` |
| `foyer_entrance` | `foyer` | `entrance` | `door` | 门房内门 | 从门房进入主馆 | `[]` | `true / true` |
| `entrance_gate` | `entrance` | `gate` | `road` | 正门内段 | 门房到访客正门 | `[]` | `true / true` |
| `foyer_cloakroom` | `foyer` | `cloakroom` | `door` | 衣物间门 | 可步行进入寄存区 | `[]` | `true / true` |
| `cloakroom_garden_path` | `cloakroom` | `garden_path` | `door` | 维护通道门 | 进入有顶石径 | `[]` | `true / true` |
| `garden_path_garden_corner` | `garden_path` | `garden_corner` | `road` | 维护石径 | 不穿越排水沟 | `[]` | `true / true` |
| `reading_aisle_courtyard` | `reading_aisle` | `courtyard` | `road` | 庭院回廊入口 | 全程有顶 | `[]` | `true / true` |
| `foyer_rain_walk` | `foyer` | `rain_walk` | `road` | 南雨廊口 | 全程有顶 | `[]` | `true / true` |
| `rain_walk_courtyard` | `rain_walk` | `courtyard` | `road` | 庭院南北段 | 全程有顶 | `[]` | `true / true` |
| `courtyard_east_walk` | `courtyard` | `east_walk` | `road` | 庭院东西段 | 全程有顶 | `[]` | `true / true` |
| `east_walk_service_turn` | `east_walk` | `service_turn` | `road` | 东回廊段 | 全程有顶 | `[]` | `true / true` |
| `service_turn_east_hall` | `service_turn` | `east_hall` | `road` | 东楼回转段 | 通回主馆，形成可选环路 | `[]` | `true / true` |
| `service_turn_loading_bay` | `service_turn` | `loading_bay` | `road` | 收货台内通道 | 材料由此送往主馆 | `[]` | `true / true` |
| `north_store_boundary` | `north_corridor` | `north_store` | `door` | 修复室关闭门 | 调查时不进入，不重演已完成的炉边作业 | `["closed"]` | `true / false` |
| `west_wall_boundary` | `garden_corner` | `garden_drain` | `border` | 维护角沟岸 | 排水沟不可跨入 | `[]` | `true / false` |
| `drain_wall_boundary` | `garden_drain` | `west_wall` | `border` | 西墙沟岸 | 物理接壤而不通行 | `[]` | `true / false` |
| `rain_garden_boundary` | `garden_path` | `rain_garden` | `border` | 下凹花池边 | 花池不可踏越 | `[]` | `true / false` |
| `rear_wall_boundary` | `east` | `rear_wall` | `border` | 北翼隔墙 | 不得从访谈室穿墙 | `[]` | `true / false` |
| `archive_wall_boundary` | `rear_wall` | `archive_wall` | `border` | 北翼墙角 | 固定建筑边界 | `[]` | `true / false` |
| `hatch_boundary` | `archive_wall` | `loading_hatch` | `border` | 封死投递口墙段 | 固定建筑边界 | `[]` | `true / false` |
| `loading_garden_boundary` | `loading_hatch` | `loading_garden` | `border` | 东墙排水边 | 固定建筑边界 | `[]` | `true / false` |
| `perimeter_ab` | `wall_a` | `wall_b` | `border` | 西围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_bc` | `wall_b` | `wall_c` | `border` | 西围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_cd` | `wall_c` | `wall_d` | `border` | 西围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_de` | `wall_d` | `wall_e` | `border` | 西南围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_ef` | `wall_e` | `wall_f` | `border` | 南围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_fg` | `wall_f` | `wall_g` | `border` | 南围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_gh` | `wall_g` | `wall_h` | `border` | 南围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_hgate` | `wall_h` | `gate` | `border` | 正门西墙 | 只能从正门道路出入 | `[]` | `true / false` |
| `perimeter_gatei` | `gate` | `wall_i` | `border` | 正门东墙 | 只能从正门道路出入 | `[]` | `true / false` |
| `perimeter_ij` | `wall_i` | `wall_j` | `border` | 东南围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_jk` | `wall_j` | `wall_k` | `border` | 东围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_kl` | `wall_k` | `wall_l` | `border` | 东围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_lm` | `wall_l` | `wall_m` | `border` | 东围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_mn` | `wall_m` | `wall_n` | `border` | 东围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_no` | `wall_n` | `wall_o` | `border` | 东围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_op` | `wall_o` | `wall_p` | `border` | 东北围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_pq` | `wall_p` | `wall_q` | `border` | 北围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_qr` | `wall_q` | `wall_r` | `border` | 北围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_rs` | `wall_r` | `wall_s` | `border` | 北围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_st` | `wall_s` | `wall_t` | `border` | 西北围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_tu` | `wall_t` | `wall_u` | `border` | 西北围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_uv` | `wall_u` | `wall_v` | `border` | 西北围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_vw` | `wall_v` | `wall_w` | `border` | 西北围墙接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_wa` | `wall_w` | `wall_a` | `border` | 西围墙闭合 | 边界接壤，不是道路 | `[]` | `true / false` |

```mermaid
flowchart LR
 subgraph hall ["档案馆园区"]
  archive_wall{{"档案翼外墙<br/>archive_wall<br/>(3, -3)"}}
  cloakroom{{"衣物暂存间<br/>cloakroom<br/>(-1, 2)"}}
  corridor{{"中央走廊<br/>corridor<br/>(0, -1)"}}
  courtyard{{"东庭院有顶段<br/>courtyard<br/>(1, 1)"}}
  desk{{"阅览台<br/>desk<br/>(0, 0)"}}
  east{{"东校勘室<br/>east<br/>(2, -1)"}}
  east_hall{{"东阅览廊<br/>east_hall<br/>(1, 0)"}}
  east_vestibule{{"东室前厅<br/>east_vestibule<br/>(1, -1)"}}
  east_walk{{"东庭院回廊<br/>east_walk<br/>(2, 1)"}}
  entrance{{"门房接收区<br/>entrance<br/>(0, 3)"}}
  foyer{{"入馆前厅<br/>foyer<br/>(0, 2)"}}
  garden_corner{{"西庭院维护角<br/>garden_corner<br/>(-3, 3)"}}
  garden_drain{{"西排水沟<br/>garden_drain<br/>(-3, 2)"}}
  garden_path{{"西庭院石径<br/>garden_path<br/>(-2, 3)"}}
  gate{{"园区正门<br/>gate<br/>(0, 4)"}}
  loading_bay{{"馆内收货台<br/>loading_bay<br/>(3, 0)"}}
  loading_garden{{"收货台隔离带<br/>loading_garden<br/>(3, -1)"}}
  loading_hatch{{"停用外投递口<br/>loading_hatch<br/>(3, -2)"}}
  north_corridor{{"北档案廊<br/>north_corridor<br/>(0, -2)"}}
  north_store{{"修复工作间<br/>north_store<br/>(0, -3)"}}
  rain_garden{{"下凹雨水花池<br/>rain_garden<br/>(-1, 3)"}}
  rain_walk{{"南庭院雨廊<br/>rain_walk<br/>(1, 2)"}}
  reading_aisle{{"南阅览过道<br/>reading_aisle<br/>(0, 1)"}}
  rear_wall{{"档案翼隔墙<br/>rear_wall<br/>(2, -2)"}}
  reference_shelves{{"公用目录架<br/>reference_shelves<br/>(-1, -2)"}}
  service_turn{{"东楼转角<br/>service_turn<br/>(2, 0)"}}
  vault_lobby{{"保管翼门厅<br/>vault_lobby<br/>(-1, 1)"}}
  wall_a{{"西围墙一<br/>wall_a<br/>(-4, 0)"}}
  wall_b{{"西围墙二<br/>wall_b<br/>(-4, 1)"}}
  wall_c{{"西围墙三<br/>wall_c<br/>(-4, 2)"}}
  wall_d{{"西围墙四<br/>wall_d<br/>(-4, 3)"}}
  wall_e{{"西南围墙<br/>wall_e<br/>(-4, 4)"}}
  wall_f{{"南围墙一<br/>wall_f<br/>(-3, 4)"}}
  wall_g{{"南围墙二<br/>wall_g<br/>(-2, 4)"}}
  wall_h{{"南围墙三<br/>wall_h<br/>(-1, 4)"}}
  wall_i{{"东南围墙一<br/>wall_i<br/>(1, 3)"}}
  wall_j{{"东南围墙二<br/>wall_j<br/>(2, 2)"}}
  wall_k{{"东围墙一<br/>wall_k<br/>(3, 1)"}}
  wall_l{{"东围墙二<br/>wall_l<br/>(4, 0)"}}
  wall_m{{"东围墙三<br/>wall_m<br/>(4, -1)"}}
  wall_n{{"东围墙四<br/>wall_n<br/>(4, -2)"}}
  wall_o{{"东北围墙<br/>wall_o<br/>(4, -3)"}}
  wall_p{{"北围墙一<br/>wall_p<br/>(4, -4)"}}
  wall_q{{"北围墙二<br/>wall_q<br/>(3, -4)"}}
  wall_r{{"北围墙固定窗段<br/>wall_r<br/>(2, -4)"}}
  wall_s{{"北围墙四<br/>wall_s<br/>(1, -4)"}}
  wall_t{{"西北围墙一<br/>wall_t<br/>(0, -4)"}}
  wall_u{{"西北围墙二<br/>wall_u<br/>(-1, -3)"}}
  wall_v{{"西北围墙三<br/>wall_v<br/>(-2, -2)"}}
  wall_w{{"西北围墙四<br/>wall_w<br/>(-3, -1)"}}
  west{{"西记录室<br/>west<br/>(-2, -1)"}}
  west_hall{{"西阅览廊<br/>west_hall<br/>(-1, 0)"}}
  west_vestibule{{"西室前厅<br/>west_vestibule<br/>(-1, -1)"}}
  west_wall{{"检验翼西墙<br/>west_wall<br/>(-3, 1)"}}
 end
 desk ---|road| corridor
 corridor ---|road| west_vestibule
 west_vestibule ---|door| west
 corridor ---|road| east_vestibule
 east_vestibule ---|door| east
 desk ---|road| west_hall
 west_hall ---|road| west_vestibule
 desk ---|road| east_hall
 east_hall ---|road| east_vestibule
 corridor ---|road| north_corridor
 north_corridor ---|road| reference_shelves
 reference_shelves ---|road| west_vestibule
 desk ---|road| reading_aisle
 reading_aisle ---|road| vault_lobby
 vault_lobby ---|road| west_hall
 reading_aisle ---|road| foyer
 foyer ---|door| entrance
 entrance ---|road| gate
 foyer ---|door| cloakroom
 cloakroom ---|door| garden_path
 garden_path ---|road| garden_corner
 reading_aisle ---|road| courtyard
 foyer ---|road| rain_walk
 rain_walk ---|road| courtyard
 courtyard ---|road| east_walk
 east_walk ---|road| service_turn
 service_turn ---|road| east_hall
 service_turn ---|road| loading_bay
 north_corridor ---|door| north_store
 garden_corner ---|border| garden_drain
 garden_drain ---|border| west_wall
 garden_path ---|border| rain_garden
 east ---|border| rear_wall
 rear_wall ---|border| archive_wall
 archive_wall ---|border| loading_hatch
 loading_hatch ---|border| loading_garden
 wall_a ---|border| wall_b
 wall_b ---|border| wall_c
 wall_c ---|border| wall_d
 wall_d ---|border| wall_e
 wall_e ---|border| wall_f
 wall_f ---|border| wall_g
 wall_g ---|border| wall_h
 wall_h ---|border| gate
 gate ---|border| wall_i
 wall_i ---|border| wall_j
 wall_j ---|border| wall_k
 wall_k ---|border| wall_l
 wall_l ---|border| wall_m
 wall_m ---|border| wall_n
 wall_n ---|border| wall_o
 wall_o ---|border| wall_p
 wall_p ---|border| wall_q
 wall_q ---|border| wall_r
 wall_r ---|border| wall_s
 wall_s ---|border| wall_t
 wall_t ---|border| wall_u
 wall_u ---|border| wall_v
 wall_v ---|border| wall_w
 wall_w ---|border| wall_a
```


隔离与共同信号：东西室的独立入口分别是 `west_vestibule_west`、`east_vestibule_east`，关闭直接令对应 Connection 不可通行；周边虽有贴邻地块，却没有其他门洞。两室共用的非语音提示线路仅传预先约定的开始铃，不形成声学串通或供述传递路线；发出信号与各自开启记录分别发生。后轮在值勤间播放的是已经留存的正门原片，当前播放位置不代替历史摄录位置，亦不要求重新开启扣封内室来拍摄。

## Round 2

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `hall` | `rain_archive` | 档案馆园区 | 围墙内的阅览、检验、保管建筑与有顶庭院；格边长2.4米 | `2.4` | `null` | `lab_entry`、`lab` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `lab_entry` | `hall` | 检验前室 | 西阅览廊末端的防雨缓冲间 | `(-2, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `lab` | `hall` | 纸张检验室 | 两光学设备同处室内，保管员可近旁看护争议页 | `(-3, 0)` | `laboratory` | `[]` | `true / true` | `Assets/terrain/Myth/laboratory.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `west_hall_lab_entry` | `west_hall` | `lab_entry` | `road` | 检验翼前段 | 沿西廊进入前室 | `[]` | `true / true` |
| `west_vestibule_lab_entry` | `west_vestibule` | `lab_entry` | `road` | 前室北接段 | 从主廊经西前厅可抵达前室，不进入访谈室 | `[]` | `true / true` |
| `lab_entry_lab` | `lab_entry` | `lab` | `door` | 检验室内门 | 通过前室后才能进检验室 | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph hall ["档案馆园区"]
  lab{{"纸张检验室<br/>lab<br/>(-3, 0)"}}
  lab_entry{{"检验前室<br/>lab_entry<br/>(-2, 0)"}}
  west_hall{{"西阅览廊（既有）<br/>west_hall<br/>(-1, 0)"}}
  west_vestibule{{"西室前厅（既有）<br/>west_vestibule<br/>(-1, -1)"}}
 end
 west_hall ---|road| lab_entry
 west_vestibule ---|road| lab_entry
 lab_entry ---|door| lab
```

## Round 3

一级区块表：本轮无新增。二级地块表：本轮无新增。Connection 表：本轮无新增。

```mermaid
flowchart LR
 subgraph hall ["档案馆园区"]
  desk{{"阅览台（既有）<br/>desk<br/>(0, 0)"}}
 end
```

## Round 4

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `hall` | `rain_archive` | 档案馆园区 | 围墙内的阅览、检验、保管建筑与有顶庭院；格边长2.4米 | `2.4` | `null` | `duty_entry`、`duty`、`inner_archive` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `duty_entry` | `hall` | 档案翼门廊 | 北廊尽头；历史摄录点正对 inner_front_sealed 门面，覆盖唯一常用出入口；当前原片在值勤间播放，不是这里的实时摄录 | `(1, -2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `duty` | `hall` | 值勤档案间 | 独立记录两桌与原片播放现场；rear_seal 固定在 inner_rear_sealed 的本室一侧，站在本室即可检查，不需开启后门 | `(2, -3)` | `archive` | `[]` | `true / true` | `Assets/terrain/Myth/archive.json` |
| `inner_archive` | `hall` | 契据保管内室 | 待核历史换页地点；调查时正后门均封闭，北侧固定玻璃窗对应 wall_r；从门廊看正门、从值勤间检视后门原封，不进入内室 | `(1, -3)` | `archive` | `["sealed_scene"]` | `true / false` | `Assets/terrain/Myth/archive.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `north_corridor_duty_entry` | `north_corridor` | `duty_entry` | `road` | 北档案翼段 | 主廊经门廊进入工作翼 | `[]` | `true / true` |
| `duty_entry_duty` | `duty_entry` | `duty` | `door` | 值勤档案间门 | 进入独立核验现场 | `[]` | `true / true` |
| `inner_front_sealed` | `duty_entry` | `inner_archive` | `door` | 内室正门 | 历史进出由此且被影片覆盖；本次调查时已封闭 | `["sealed"]` | `true / false` |
| `inner_rear_sealed` | `duty` | `inner_archive` | `door` | 内室后门 | 十七点起保持原封，封条在值勤间一侧可检查 | `["sealed"]` | `true / false` |
| `inner_fixed_window` | `inner_archive` | `wall_r` | `border` | 内室固定玻璃窗界 | 内室北侧固定窗与围墙接壤，无可开启通路；不是第三扇门 | `["fixed_glass", "sealed_boundary"]` | `true / false` |

```mermaid
flowchart LR
 subgraph hall ["档案馆园区"]
  duty{{"值勤档案间<br/>duty<br/>(2, -3)"}}
  duty_entry{{"档案翼门廊<br/>duty_entry<br/>(1, -2)"}}
  inner_archive{{"契据保管内室<br/>inner_archive<br/>(1, -3)"}}
  wall_r{{"北围墙固定窗段（既有）<br/>wall_r<br/>(2, -4)"}}
  north_corridor{{"北档案廊（既有）<br/>north_corridor<br/>(0, -2)"}}
 end
 north_corridor ---|road| duty_entry
 duty_entry ---|door| duty
 duty_entry ---|door| inner_archive
 duty ---|door| inner_archive
 inner_archive -.-|border 不通行| wall_r
```

## Round 5

一级区块表：本轮无新增。二级地块表：本轮无新增。Connection 表：本轮无新增。

```mermaid
flowchart LR
 subgraph hall ["档案馆园区"]
  desk{{"阅览台（既有）<br/>desk<br/>(0, 0)"}}
 end
```

## Round 6

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `hall` | `rain_archive` | 档案馆园区 | 围墙内的阅览、检验、保管建筑与有顶庭院；格边长2.4米 | `2.4` | `null` | `secure_passage`、`vault` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `secure_passage` | `hall` | 密存缓冲廊 | 保管翼门厅后的干燥有顶运输段 | `(-2, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `vault` | `hall` | 密存室 | 分格归档和交班现场，原纸可同批携入 | `(-2, 2)` | `archive` | `[]` | `true / true` | `Assets/terrain/Myth/archive.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `vault_lobby_secure_passage` | `vault_lobby` | `secure_passage` | `door` | 保管翼内门 | 经门厅进入缓冲廊 | `[]` | `true / true` |
| `secure_passage_vault` | `secure_passage` | `vault` | `door` | 密存室门 | 缓冲廊末端的归档入口 | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph hall ["档案馆园区"]
  secure_passage{{"密存缓冲廊<br/>secure_passage<br/>(-2, 1)"}}
  vault{{"密存室<br/>vault<br/>(-2, 2)"}}
  vault_lobby{{"保管翼门厅（既有）<br/>vault_lobby<br/>(-1, 1)"}}
 end
 vault_lobby ---|door| secure_passage
 secure_passage ---|door| vault
```
