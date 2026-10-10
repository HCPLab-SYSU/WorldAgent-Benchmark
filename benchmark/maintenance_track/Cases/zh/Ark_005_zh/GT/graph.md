# Ark_005：Graph 拆解

- Graph 根：`root_greenhouse_graph`；名称：地下温室；说明：退役移动城底层的罗德岛协作温室；`asset_path`：`null`
- Initial Graph：三个难度均只包含上述 Graph 根，不预置一级区块、二级地块或 Connection。

## Round 1

地面库房和医务交接区由连续的装卸路、前场步道连接，裸露管线的配电间位于南侧支路；地下主廊把东床和育苗室接在清洁运送方向上，西床的正门与废物侧道分别通向主廊和隔离柜。 所有实际通行以 Connection 为准；外缘墙体、陡坡和封护带明确不可进入，背景地块不构成额外评分任务。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `service` | `root_greenhouse_graph` | 地面服务区 | 仓储装卸、医务交接和供暖机房由前场步道与南侧支路连成的地面区域 | `1.7` | `null` | `service_outer_w`、`seed_store`、`clean_loading`、`store_walk`、`med_corner`、`service_outer_ne`、`drain_w`、`supply_room`、`handover_hall`、`service_court`、`medical_walk`、`seedling_station`、`service_gate`、`supply_lane`、`cable_walk`、`electric_room`、`delivery_walk`、`receiving_apron`、`service_rock_w`、`cargo_apron`、`machine_entry`、`boiler_wall`、`delivery_court`、`station_veranda`、`service_outer_sw`、`south_bank`、`machinery_fence`、`maintenance_passage`、`south_walk`、`service_outer_se` |
| `cultivation` | `root_greenhouse_graph` | 地下栽培区 | 北侧入口主廊、分隔旧床、清洁育苗房与西南废物收存侧道构成的地下空间 | `1.7` | `null` | `retaining_nw`、`west_service_vestibule`、`inspection_corridor`、`lower_entry`、`east_service_bay`、`retaining_ne`、`west_wall`、`observation_niche`、`central_north`、`sample_walk`、`east_bed`、`east_walk`、`waste_wall`、`west_bed`、`central_walk`、`clean_approach`、`nursery`、`nursery_store`、`waste_alcove`、`waste_transfer`、`locker_room`、`clean_south`、`nursery_service`、`nursery_wall`、`waste_boundary`、`waste_waiting`、`service_return`、`south_corridor`、`humidity_bay`、`retaining_se` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `service_outer_w` | `service` | 地面西北挡墙 | 服务区西北外缘不可穿过的城体墙 | `(0, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `seed_store` | `service` | 净种库 | 西北仓储区保存原净种包的清洁库房 | `(1, 0)` | `warehouse` | `["clean"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `clean_loading` | `service` | 种库装卸坪 | 净种库与北侧步道之间的装卸场地 | `(2, 0)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `store_walk` | `service` | 库医步道 | 仓储区通向医务角的北侧步道 | `(3, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `med_corner` | `service` | 医务角 | 地面东北侧样本检验和温度记录地点 | `(4, 0)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `service_outer_ne` | `service` | 地面东北挡墙 | 医务角外缘不可穿行的城体墙 | `(5, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `drain_w` | `service` | 西排水坎 | 库区西侧无法通行的排水落差 | `(0, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `supply_room` | `service` | 物资间 | 净种库南侧存放呼吸防护具的房间 | `(1, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `handover_hall` | `service` | 交接厅 | 仓储前场与下层入口相接的交接大厅 | `(2, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `service_court` | `service` | 服务前庭 | 从交接厅向医务和接苗方向展开的前庭 | `(3, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `medical_walk` | `service` | 医务接苗步道 | 医务角和接苗站之间的地面步道 | `(4, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `seedling_station` | `service` | 接苗站 | 服务区东侧接收健康成苗的清洁场地 | `(5, 1)` | `plaza` | `["clean"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `service_gate` | `service` | 物资侧门坪 | 服务区西侧进入物资道路的门坪 | `(0, 2)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `supply_lane` | `service` | 物资后路 | 侧门、物资间和装卸后场之间的道路 | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `cable_walk` | `service` | 机房前路 | 交接厅至配电间的维修支路 | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `electric_room` | `service` | 配电间 | 南侧机房区的夹层供暖设备房间 | `(3, 2)` | `industrial` | `["machine_room"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `delivery_walk` | `service` | 东运送步道 | 服务前庭至接苗外围场地的步道 | `(4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `receiving_apron` | `service` | 接苗外场 | 接苗站南侧可会合的外围场地 | `(5, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `service_rock_w` | `service` | 西南城体断面 | 物资后场以西不可通行的城体断面 | `(0, 3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `cargo_apron` | `service` | 物资后场 | 物资间南侧整理和通过的后场 | `(1, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `machine_entry` | `service` | 机房支路口 | 物资后场连接配电间的路口 | `(2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `boiler_wall` | `service` | 机房隔墙 | 配电间南面不可穿过的管井隔墙 | `(3, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `delivery_court` | `service` | 东南外庭 | 东运送步道外侧的迂回场地 | `(4, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `station_veranda` | `service` | 接苗外廊 | 接苗外场南侧的可通行外廊 | `(5, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `service_outer_sw` | `service` | 西南挡墙 | 物资区外缘的封闭墙体 | `(0, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `south_bank` | `service` | 南侧落差 | 物资后场外侧不可通行的城体落差 | `(1, 4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `machinery_fence` | `service` | 管井封护带 | 机房南侧不可穿过的管井围护 | `(2, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `maintenance_passage` | `service` | 东南检修角 | 机房隔墙东侧接入外庭的检修角 | `(3, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_walk` | `service` | 南端步道 | 东南外庭与接苗外廊之间的末端步道 | `(4, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `service_outer_se` | `service` | 东南挡墙 | 接苗外围区域尽头的封闭墙体 | `(5, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `retaining_nw` | `cultivation` | 地下西北挡壁 | 旧床北方不可穿过的地下支护墙 | `(0, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `west_service_vestibule` | `cultivation` | 西巡检小厅 | 北侧巡检廊尽头的观察小厅 | `(1, 0)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `inspection_corridor` | `cultivation` | 北巡检廊 | 沿地下房间北侧铺设的巡检通道 | `(2, 0)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `lower_entry` | `cultivation` | 下层入口厅 | 地面交接厅通往地下的入口厅 | `(3, 0)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_service_bay` | `cultivation` | 东设备凹间 | 地下入口东侧的既有设备整理凹间 | `(4, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `retaining_ne` | `cultivation` | 地下东北挡壁 | 设备凹间外侧封闭支护墙 | `(5, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `west_wall` | `cultivation` | 旧床西墙 | 西侧房间外缘的封闭厚墙 | `(0, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `observation_niche` | `cultivation` | 隔墙观察间 | 仅接北巡检廊，与西床隔墙相邻而不互通 | `(1, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `central_north` | `cultivation` | 主廊北段 | 连接北巡检廊与中央通廊的通道 | `(2, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `sample_walk` | `cultivation` | 东床前廊 | 从地下入口通往东床的前廊 | `(3, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_bed` | `cultivation` | 东旧床 | 东侧无孢子的旧栽培地块 | `(4, 1)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Ark/farmland.json` |
| `east_walk` | `cultivation` | 东侧检修廊 | 东床和育苗储物间之间的检修走廊 | `(5, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `waste_wall` | `cultivation` | 废物侧墙 | 西床以西不可通行的支护墙体 | `(0, 2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `west_bed` | `cultivation` | 西旧床 | 正门接主廊、侧道接废物线的孢子污染源地块 | `(1, 2)` | `farmland` | `["contaminated_source"]` | `true / true` | `Assets/terrain/Ark/farmland.json` |
| `central_walk` | `cultivation` | 中央通廊 | 分开联系西床正门、东床和收存区的主通廊 | `(2, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `clean_approach` | `cultivation` | 育苗前廊 | 主廊与东侧育苗室之间的进入通道 | `(3, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `nursery` | `cultivation` | 育苗室 | 主廊东侧放置两只育苗盘的清洁房间 | `(4, 2)` | `farmland` | `["clean"]` | `true / true` | `Assets/terrain/Ark/farmland.json` |
| `nursery_store` | `cultivation` | 育苗储物间 | 育苗室东侧既有的基质储物小间 | `(5, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `waste_alcove` | `cultivation` | 废物凹间 | 西床侧道的首段封袋转运凹间 | `(0, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `waste_transfer` | `cultivation` | 废物转运廊 | 废物凹间至隔离柜间的连续侧道 | `(1, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `locker_room` | `cultivation` | 隔离柜间 | 西南收存区固定隔离柜所在房间 | `(2, 3)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `clean_south` | `cultivation` | 育苗南廊 | 收存区外侧通往育苗后廊的通道 | `(3, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `nursery_service` | `cultivation` | 育苗后廊 | 育苗室后方连接南廊和设备凹间的通道 | `(4, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `nursery_wall` | `cultivation` | 育苗东南墙 | 育苗工作区外缘的封闭墙体 | `(5, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `waste_boundary` | `cultivation` | 废物线外墙 | 废物凹间南面不可穿过的支护墙 | `(0, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `waste_waiting` | `cultivation` | 侧道缓冲处 | 废物转运廊南侧可停留的缓冲处 | `(1, 4)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `service_return` | `cultivation` | 收存回廊 | 隔离柜间与南部通廊之间的后勤回路 | `(2, 4)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `south_corridor` | `cultivation` | 地下南廊 | 收存后路与育苗设备区之间的南侧通廊 | `(3, 4)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `humidity_bay` | `cultivation` | 调湿设备凹间 | 育苗后廊旁既有的调湿设备空间 | `(4, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `retaining_se` | `cultivation` | 地下东南挡壁 | 调湿区外缘的封闭支护墙 | `(5, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `service_001` | `seed_store` | `clean_loading` | `road` | 净种库至种库装卸坪 | 仓储至医务接苗区的北侧主路 | `[]` | `true / true` |
| `service_002` | `clean_loading` | `store_walk` | `road` | 种库装卸坪至库医步道 | 仓储至医务接苗区的北侧主路 | `[]` | `true / true` |
| `service_003` | `store_walk` | `med_corner` | `road` | 库医步道至医务角 | 仓储至医务接苗区的北侧主路 | `[]` | `true / true` |
| `service_004` | `med_corner` | `medical_walk` | `road` | 医务角至医务接苗步道 | 仓储至医务接苗区的北侧主路 | `[]` | `true / true` |
| `service_005` | `medical_walk` | `seedling_station` | `road` | 医务接苗步道至接苗站 | 仓储至医务接苗区的北侧主路 | `[]` | `true / true` |
| `service_006` | `seed_store` | `supply_room` | `road` | 净种库至物资间 | 物资房经交接前庭接入医务方向 | `[]` | `true / true` |
| `service_007` | `supply_room` | `handover_hall` | `road` | 物资间至交接厅 | 物资房经交接前庭接入医务方向 | `[]` | `true / true` |
| `service_008` | `handover_hall` | `service_court` | `road` | 交接厅至服务前庭 | 物资房经交接前庭接入医务方向 | `[]` | `true / true` |
| `service_009` | `service_court` | `medical_walk` | `road` | 服务前庭至医务接苗步道 | 物资房经交接前庭接入医务方向 | `[]` | `true / true` |
| `service_010` | `clean_loading` | `handover_hall` | `road` | 种库装卸坪至交接厅 | 种库装卸场进入交接厅 | `[]` | `true / true` |
| `service_011` | `store_walk` | `service_court` | `road` | 库医步道至服务前庭 | 北步道与服务前庭的支路 | `[]` | `true / true` |
| `service_012` | `service_gate` | `supply_lane` | `road` | 物资侧门坪至物资后路 | 物资侧门接入物资间的道路 | `[]` | `true / true` |
| `service_013` | `supply_lane` | `supply_room` | `road` | 物资后路至物资间 | 物资侧门接入物资间的道路 | `[]` | `true / true` |
| `service_014` | `supply_lane` | `cable_walk` | `road` | 物资后路至机房前路 | 物资后路接入交接厅 | `[]` | `true / true` |
| `service_015` | `cable_walk` | `handover_hall` | `road` | 机房前路至交接厅 | 物资后路接入交接厅 | `[]` | `true / true` |
| `service_016` | `supply_lane` | `cargo_apron` | `road` | 物资后路至物资后场 | 配电间的后勤维修支路 | `[]` | `true / true` |
| `service_017` | `cargo_apron` | `machine_entry` | `road` | 物资后场至机房支路口 | 配电间的后勤维修支路 | `[]` | `true / true` |
| `service_018` | `machine_entry` | `cable_walk` | `road` | 机房支路口至机房前路 | 配电间的后勤维修支路 | `[]` | `true / true` |
| `service_019` | `cable_walk` | `electric_room` | `road` | 机房前路至配电间 | 配电间的后勤维修支路 | `[]` | `true / true` |
| `service_020` | `electric_room` | `service_court` | `road` | 配电间至服务前庭 | 配电间的后勤维修支路 | `[]` | `true / true` |
| `service_021` | `electric_room` | `delivery_walk` | `road` | 配电间至东运送步道 | 机房接入东侧步道的支路 | `[]` | `true / true` |
| `service_022` | `delivery_walk` | `medical_walk` | `road` | 东运送步道至医务接苗步道 | 机房接入东侧步道的支路 | `[]` | `true / true` |
| `service_023` | `delivery_walk` | `receiving_apron` | `road` | 东运送步道至接苗外场 | 东步道至接苗站的外场通道 | `[]` | `true / true` |
| `service_024` | `receiving_apron` | `seedling_station` | `road` | 接苗外场至接苗站 | 东步道至接苗站的外场通道 | `[]` | `true / true` |
| `service_025` | `delivery_walk` | `delivery_court` | `road` | 东运送步道至东南外庭 | 接苗区域东南外庭回路 | `[]` | `true / true` |
| `service_026` | `delivery_court` | `station_veranda` | `road` | 东南外庭至接苗外廊 | 接苗区域东南外庭回路 | `[]` | `true / true` |
| `service_027` | `station_veranda` | `receiving_apron` | `road` | 接苗外廊至接苗外场 | 接苗区域东南外庭回路 | `[]` | `true / true` |
| `service_028` | `delivery_court` | `maintenance_passage` | `road` | 东南外庭至东南检修角 | 东南检修角和末端步道回环 | `[]` | `true / true` |
| `service_029` | `maintenance_passage` | `south_walk` | `road` | 东南检修角至南端步道 | 东南检修角和末端步道回环 | `[]` | `true / true` |
| `service_030` | `south_walk` | `station_veranda` | `road` | 南端步道至接苗外廊 | 东南检修角和末端步道回环 | `[]` | `true / true` |
| `grow_001` | `lower_entry` | `inspection_corridor` | `door` | 下层入口厅至北巡检廊 | 北侧入口和巡检通道回环 | `[]` | `true / true` |
| `grow_002` | `inspection_corridor` | `west_service_vestibule` | `door` | 北巡检廊至西巡检小厅 | 北侧入口和巡检通道回环 | `[]` | `true / true` |
| `grow_003` | `west_service_vestibule` | `observation_niche` | `door` | 西巡检小厅至隔墙观察间 | 北侧入口和巡检通道回环 | `[]` | `true / true` |
| `grow_004` | `observation_niche` | `central_north` | `door` | 隔墙观察间至主廊北段 | 北侧入口和巡检通道回环 | `[]` | `true / true` |
| `grow_005` | `central_north` | `sample_walk` | `door` | 主廊北段至东床前廊 | 北侧入口和巡检通道回环 | `[]` | `true / true` |
| `grow_006` | `sample_walk` | `lower_entry` | `door` | 东床前廊至下层入口厅 | 北侧入口和巡检通道回环 | `[]` | `true / true` |
| `grow_007` | `inspection_corridor` | `central_north` | `door` | 北巡检廊至主廊北段 | 中央主廊连接东床前廊 | `[]` | `true / true` |
| `grow_008` | `central_north` | `central_walk` | `door` | 主廊北段至中央通廊 | 中央主廊连接东床前廊 | `[]` | `true / true` |
| `grow_009` | `central_walk` | `clean_approach` | `door` | 中央通廊至育苗前廊 | 中央主廊连接东床前廊 | `[]` | `true / true` |
| `grow_010` | `clean_approach` | `sample_walk` | `door` | 育苗前廊至东床前廊 | 中央主廊连接东床前廊 | `[]` | `true / true` |
| `grow_011` | `lower_entry` | `east_service_bay` | `door` | 下层入口厅至东设备凹间 | 入口和东床之间的设备侧路 | `[]` | `true / true` |
| `grow_012` | `east_service_bay` | `east_bed` | `door` | 东设备凹间至东旧床 | 入口和东床之间的设备侧路 | `[]` | `true / true` |
| `grow_013` | `east_bed` | `sample_walk` | `door` | 东旧床至东床前廊 | 入口和东床之间的设备侧路 | `[]` | `true / true` |
| `grow_014` | `east_bed` | `east_walk` | `door` | 东旧床至东侧检修廊 | 东床至育苗室及储物间的房门通道 | `[]` | `true / true` |
| `grow_015` | `east_walk` | `nursery_store` | `door` | 东侧检修廊至育苗储物间 | 东床至育苗室及储物间的房门通道 | `[]` | `true / true` |
| `grow_016` | `nursery_store` | `nursery` | `door` | 育苗储物间至育苗室 | 东床至育苗室及储物间的房门通道 | `[]` | `true / true` |
| `grow_017` | `nursery` | `east_bed` | `door` | 育苗室至东旧床 | 东床至育苗室及储物间的房门通道 | `[]` | `true / true` |
| `grow_018` | `clean_approach` | `nursery` | `door` | 育苗前廊至育苗室 | 育苗前后走廊的独立回路 | `[]` | `true / true` |
| `grow_019` | `nursery` | `nursery_service` | `door` | 育苗室至育苗后廊 | 育苗前后走廊的独立回路 | `[]` | `true / true` |
| `grow_020` | `nursery_service` | `clean_south` | `door` | 育苗后廊至育苗南廊 | 育苗前后走廊的独立回路 | `[]` | `true / true` |
| `grow_021` | `clean_south` | `clean_approach` | `door` | 育苗南廊至育苗前廊 | 育苗前后走廊的独立回路 | `[]` | `true / true` |
| `grow_022` | `central_walk` | `locker_room` | `door` | 中央通廊至隔离柜间 | 主廊至收存区及育苗南廊的通道 | `[]` | `true / true` |
| `grow_023` | `locker_room` | `clean_south` | `door` | 隔离柜间至育苗南廊 | 主廊至收存区及育苗南廊的通道 | `[]` | `true / true` |
| `grow_024` | `west_bed` | `waste_alcove` | `door` | 西旧床至废物凹间 | 封妥污染废物后通往隔离柜的侧道 | `[]` | `true / true` |
| `grow_025` | `waste_alcove` | `waste_transfer` | `door` | 废物凹间至废物转运廊 | 封妥污染废物后通往隔离柜的侧道 | `[]` | `true / true` |
| `grow_026` | `waste_transfer` | `locker_room` | `door` | 废物转运廊至隔离柜间 | 封妥污染废物后通往隔离柜的侧道 | `[]` | `true / true` |
| `grow_027` | `waste_transfer` | `waste_waiting` | `door` | 废物转运廊至侧道缓冲处 | 收存侧道与缓冲区的回路 | `[]` | `true / true` |
| `grow_028` | `waste_waiting` | `service_return` | `door` | 侧道缓冲处至收存回廊 | 收存侧道与缓冲区的回路 | `[]` | `true / true` |
| `grow_029` | `service_return` | `locker_room` | `door` | 收存回廊至隔离柜间 | 收存侧道与缓冲区的回路 | `[]` | `true / true` |
| `grow_030` | `service_return` | `south_corridor` | `door` | 收存回廊至地下南廊 | 地下南部后勤回廊 | `[]` | `true / true` |
| `grow_031` | `south_corridor` | `humidity_bay` | `door` | 地下南廊至调湿设备凹间 | 地下南部后勤回廊 | `[]` | `true / true` |
| `grow_032` | `humidity_bay` | `nursery_service` | `door` | 调湿设备凹间至育苗后廊 | 地下南部后勤回廊 | `[]` | `true / true` |
| `grow_033` | `south_corridor` | `clean_south` | `door` | 地下南廊至育苗南廊 | 南廊接回育苗南廊 | `[]` | `true / true` |
| `down_entry` | `handover_hall` | `lower_entry` | `detail` | 下层入口 | 地面交接厅经下行入口到地下入口厅 | `[]` | `true / true` |
| `isolation_gate` | `central_walk` | `west_bed` | `door` | 西床隔离门 | 可关闭的西床正门；关闭后只保留通向隔离柜的废物侧道 | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph service["地面服务区"]
 G_service_outer_w{{"地面西北挡墙<br/>service_outer_w<br/>(0, 0)"}}
 G_seed_store{{"净种库<br/>seed_store<br/>(1, 0)"}}
 G_clean_loading{{"种库装卸坪<br/>clean_loading<br/>(2, 0)"}}
 G_store_walk{{"库医步道<br/>store_walk<br/>(3, 0)"}}
 G_med_corner{{"医务角<br/>med_corner<br/>(4, 0)"}}
 G_service_outer_ne{{"地面东北挡墙<br/>service_outer_ne<br/>(5, 0)"}}
 G_drain_w{{"西排水坎<br/>drain_w<br/>(0, 1)"}}
 G_supply_room{{"物资间<br/>supply_room<br/>(1, 1)"}}
 G_handover_hall{{"交接厅<br/>handover_hall<br/>(2, 1)"}}
 G_service_court{{"服务前庭<br/>service_court<br/>(3, 1)"}}
 G_medical_walk{{"医务接苗步道<br/>medical_walk<br/>(4, 1)"}}
 G_seedling_station{{"接苗站<br/>seedling_station<br/>(5, 1)"}}
 G_service_gate{{"物资侧门坪<br/>service_gate<br/>(0, 2)"}}
 G_supply_lane{{"物资后路<br/>supply_lane<br/>(1, 2)"}}
 G_cable_walk{{"机房前路<br/>cable_walk<br/>(2, 2)"}}
 G_electric_room{{"配电间<br/>electric_room<br/>(3, 2)"}}
 G_delivery_walk{{"东运送步道<br/>delivery_walk<br/>(4, 2)"}}
 G_receiving_apron{{"接苗外场<br/>receiving_apron<br/>(5, 2)"}}
 G_service_rock_w{{"西南城体断面<br/>service_rock_w<br/>(0, 3)"}}
 G_cargo_apron{{"物资后场<br/>cargo_apron<br/>(1, 3)"}}
 G_machine_entry{{"机房支路口<br/>machine_entry<br/>(2, 3)"}}
 G_boiler_wall{{"机房隔墙<br/>boiler_wall<br/>(3, 3)"}}
 G_delivery_court{{"东南外庭<br/>delivery_court<br/>(4, 3)"}}
 G_station_veranda{{"接苗外廊<br/>station_veranda<br/>(5, 3)"}}
 G_service_outer_sw{{"西南挡墙<br/>service_outer_sw<br/>(0, 4)"}}
 G_south_bank{{"南侧落差<br/>south_bank<br/>(1, 4)"}}
 G_machinery_fence{{"管井封护带<br/>machinery_fence<br/>(2, 4)"}}
 G_maintenance_passage{{"东南检修角<br/>maintenance_passage<br/>(3, 4)"}}
 G_south_walk{{"南端步道<br/>south_walk<br/>(4, 4)"}}
 G_service_outer_se{{"东南挡墙<br/>service_outer_se<br/>(5, 4)"}}
 end
 subgraph cultivation["地下栽培区"]
 G_retaining_nw{{"地下西北挡壁<br/>retaining_nw<br/>(0, 0)"}}
 G_west_service_vestibule{{"西巡检小厅<br/>west_service_vestibule<br/>(1, 0)"}}
 G_inspection_corridor{{"北巡检廊<br/>inspection_corridor<br/>(2, 0)"}}
 G_lower_entry{{"下层入口厅<br/>lower_entry<br/>(3, 0)"}}
 G_east_service_bay{{"东设备凹间<br/>east_service_bay<br/>(4, 0)"}}
 G_retaining_ne{{"地下东北挡壁<br/>retaining_ne<br/>(5, 0)"}}
 G_west_wall{{"旧床西墙<br/>west_wall<br/>(0, 1)"}}
 G_observation_niche{{"隔墙观察间<br/>observation_niche<br/>(1, 1)"}}
 G_central_north{{"主廊北段<br/>central_north<br/>(2, 1)"}}
 G_sample_walk{{"东床前廊<br/>sample_walk<br/>(3, 1)"}}
 G_east_bed{{"东旧床<br/>east_bed<br/>(4, 1)"}}
 G_east_walk{{"东侧检修廊<br/>east_walk<br/>(5, 1)"}}
 G_waste_wall{{"废物侧墙<br/>waste_wall<br/>(0, 2)"}}
 G_west_bed{{"西旧床<br/>west_bed<br/>(1, 2)"}}
 G_central_walk{{"中央通廊<br/>central_walk<br/>(2, 2)"}}
 G_clean_approach{{"育苗前廊<br/>clean_approach<br/>(3, 2)"}}
 G_nursery{{"育苗室<br/>nursery<br/>(4, 2)"}}
 G_nursery_store{{"育苗储物间<br/>nursery_store<br/>(5, 2)"}}
 G_waste_alcove{{"废物凹间<br/>waste_alcove<br/>(0, 3)"}}
 G_waste_transfer{{"废物转运廊<br/>waste_transfer<br/>(1, 3)"}}
 G_locker_room{{"隔离柜间<br/>locker_room<br/>(2, 3)"}}
 G_clean_south{{"育苗南廊<br/>clean_south<br/>(3, 3)"}}
 G_nursery_service{{"育苗后廊<br/>nursery_service<br/>(4, 3)"}}
 G_nursery_wall{{"育苗东南墙<br/>nursery_wall<br/>(5, 3)"}}
 G_waste_boundary{{"废物线外墙<br/>waste_boundary<br/>(0, 4)"}}
 G_waste_waiting{{"侧道缓冲处<br/>waste_waiting<br/>(1, 4)"}}
 G_service_return{{"收存回廊<br/>service_return<br/>(2, 4)"}}
 G_south_corridor{{"地下南廊<br/>south_corridor<br/>(3, 4)"}}
 G_humidity_bay{{"调湿设备凹间<br/>humidity_bay<br/>(4, 4)"}}
 G_retaining_se{{"地下东南挡壁<br/>retaining_se<br/>(5, 4)"}}
 end
 G_seed_store ---|road| G_clean_loading
 G_clean_loading ---|road| G_store_walk
 G_store_walk ---|road| G_med_corner
 G_med_corner ---|road| G_medical_walk
 G_medical_walk ---|road| G_seedling_station
 G_seed_store ---|road| G_supply_room
 G_supply_room ---|road| G_handover_hall
 G_handover_hall ---|road| G_service_court
 G_service_court ---|road| G_medical_walk
 G_clean_loading ---|road| G_handover_hall
 G_store_walk ---|road| G_service_court
 G_service_gate ---|road| G_supply_lane
 G_supply_lane ---|road| G_supply_room
 G_supply_lane ---|road| G_cable_walk
 G_cable_walk ---|road| G_handover_hall
 G_supply_lane ---|road| G_cargo_apron
 G_cargo_apron ---|road| G_machine_entry
 G_machine_entry ---|road| G_cable_walk
 G_cable_walk ---|road| G_electric_room
 G_electric_room ---|road| G_service_court
 G_electric_room ---|road| G_delivery_walk
 G_delivery_walk ---|road| G_medical_walk
 G_delivery_walk ---|road| G_receiving_apron
 G_receiving_apron ---|road| G_seedling_station
 G_delivery_walk ---|road| G_delivery_court
 G_delivery_court ---|road| G_station_veranda
 G_station_veranda ---|road| G_receiving_apron
 G_delivery_court ---|road| G_maintenance_passage
 G_maintenance_passage ---|road| G_south_walk
 G_south_walk ---|road| G_station_veranda
 G_lower_entry ---|door| G_inspection_corridor
 G_inspection_corridor ---|door| G_west_service_vestibule
 G_west_service_vestibule ---|door| G_observation_niche
 G_observation_niche ---|door| G_central_north
 G_central_north ---|door| G_sample_walk
 G_sample_walk ---|door| G_lower_entry
 G_inspection_corridor ---|door| G_central_north
 G_central_north ---|door| G_central_walk
 G_central_walk ---|door| G_clean_approach
 G_clean_approach ---|door| G_sample_walk
 G_lower_entry ---|door| G_east_service_bay
 G_east_service_bay ---|door| G_east_bed
 G_east_bed ---|door| G_sample_walk
 G_east_bed ---|door| G_east_walk
 G_east_walk ---|door| G_nursery_store
 G_nursery_store ---|door| G_nursery
 G_nursery ---|door| G_east_bed
 G_clean_approach ---|door| G_nursery
 G_nursery ---|door| G_nursery_service
 G_nursery_service ---|door| G_clean_south
 G_clean_south ---|door| G_clean_approach
 G_central_walk ---|door| G_locker_room
 G_locker_room ---|door| G_clean_south
 G_west_bed ---|door| G_waste_alcove
 G_waste_alcove ---|door| G_waste_transfer
 G_waste_transfer ---|door| G_locker_room
 G_waste_transfer ---|door| G_waste_waiting
 G_waste_waiting ---|door| G_service_return
 G_service_return ---|door| G_locker_room
 G_service_return ---|door| G_south_corridor
 G_south_corridor ---|door| G_humidity_bay
 G_humidity_bay ---|door| G_nursery_service
 G_south_corridor ---|door| G_clean_south
 G_handover_hall ---|detail| G_lower_entry
 G_central_walk ---|door| G_west_bed
```

## Round 2

一级区块表、二级地块表、Connection 表：本轮无新增。Graph 邻接图沿用 Round 1。

## Round 3

一级区块表、二级地块表、Connection 表：本轮无新增。Graph 邻接图沿用 Round 1。

## Round 4

一级区块表、二级地块表、Connection 表：本轮无新增。Graph 邻接图沿用 Round 1。
