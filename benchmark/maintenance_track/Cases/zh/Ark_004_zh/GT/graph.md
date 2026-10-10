# Ark_004：Graph 拆解

- Graph 根：`sand_relay_graph`；名称：砂海中继站；说明：萨尔贡砂海中的罗德岛协作中继站；`asset_path`：`null`
- Initial Graph：三个难度均只包含上述 Graph 根，不预置一级区块、二级地块或 Connection。

## Round 1

外院以北侧仓储前场、中央维修测量区和南侧供电后路连成回环，墙基与沙丘围出场地边界；堡内由门厅、报务走廊和后勤走廊连接各工作房间。 所有实际通行以 Connection 为准；外缘墙体、陡坡和封护带明确不可进入，背景地块不构成额外评分任务。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `relay_yard` | `sand_relay_graph` | 回声站外院 | 沙原防风墙内分布仓储前场、维修测量区与供电后路的连续院落 | `1.7` | `null` | `sand_nw`、`north_store_wall`、`north_lane`、`lookout_walk`、`north_mast_wall`、`north_sand`、`dune_ne`、`outer_wall_w`、`store`、`loading_apron`、`dispatch`、`forecourt`、`mast_approach`、`east_pad`、`service_gate`、`store_lane`、`repair_lane`、`tool_apron`、`bench`、`aerial_pad`、`east_perimeter`、`southern_dune`、`reserve_yard`、`power_room`、`west_pad`、`cable_walk`、`mast_backroad`、`east_wall`、`south_wall_w`、`spare_apron`、`fuel_store`、`power_apron`、`fort_gate`、`south_patrol`、`south_rubble` |
| `relay_inner` | `sand_relay_graph` | 回声站堡内 | 由门厅、报务长廊、工作房间和后勤回廊组成的连续堡内空间 | `1.7` | `null` | `fort_wall_nw`、`record_store`、`telegraph`、`signal_bay`、`fort_wall_ne`、`entry_hall`、`north_corridor`、`message_corridor`、`cipher_room`、`cipher_store`、`vestibule`、`crossing`、`inner_court`、`archive_corridor`、`archive_room`、`cooling_room`、`cooling_access`、`service_corridor`、`archive_ante`、`archive_wall`、`fort_wall_sw`、`machine_store`、`rear_passage`、`rear_exit`、`fort_wall_se` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `sand_nw` | `relay_yard` | 西北沙脊 | 院落外缘不可通行的积沙脊 | `(0, 0)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `north_store_wall` | `relay_yard` | 库后墙基 | 封住库房北面的防风墙基 | `(1, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_lane` | `relay_yard` | 北巡检路 | 仓储前场北侧可步行巡检路 | `(2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `lookout_walk` | `relay_yard` | 瞭望步道 | 调度棚后方的露天观察步道 | `(3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `north_mast_wall` | `relay_yard` | 台区北墙 | 测量区北缘的连续防风墙基 | `(4, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_sand` | `relay_yard` | 北侧积沙 | 覆盖墙外地面的不可通行积沙 | `(5, 0)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `dune_ne` | `relay_yard` | 东北沙丘 | 东侧场地外缘的陡沙丘 | `(6, 0)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `outer_wall_w` | `relay_yard` | 仓区西墙 | 库房以西的封闭墙体 | `(0, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `store` | `relay_yard` | 库房 | 保存维修备件并与装卸场和库后路相通 | `(1, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `loading_apron` | `relay_yard` | 装卸前场 | 库房外可以会合和转运物资的前场 | `(2, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `dispatch` | `relay_yard` | 调度棚 | 前场主路上的外院交接与调度场地 | `(3, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `forecourt` | `relay_yard` | 维修前庭 | 调度棚至维修台之间的开阔前庭 | `(4, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `mast_approach` | `relay_yard` | 天线北支路 | 从前庭分出的测量区北侧支路 | `(5, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `east_pad` | `relay_yard` | 东测量坪 | 东地线表和东信标的独立测量坪 | `(6, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `service_gate` | `relay_yard` | 仓区侧门 | 连通库后道路的院内侧门场地 | `(0, 2)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `store_lane` | `relay_yard` | 库后路口 | 侧门和库房接入供电后路的路口 | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `repair_lane` | `relay_yard` | 物资横路 | 连接装卸前场与维修区的横向道路 | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `tool_apron` | `relay_yard` | 维修器具场 | 维修台西侧的器具整理与通过场地 | `(3, 2)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `bench` | `relay_yard` | 维修台 | 中央维修区内接收维修件的工作台 | `(4, 2)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `aerial_pad` | `relay_yard` | 天线台座 | 维修台东侧的中继天线和接地端 | `(5, 2)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `east_perimeter` | `relay_yard` | 东围步道 | 连接东测量坪与天线后路的步道 | `(6, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `southern_dune` | `relay_yard` | 西南积沙带 | 侧门以南不可通行的积沙边界 | `(0, 3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `reserve_yard` | `relay_yard` | 备用场 | 库后路线上的备用物资通行场地，靠供电房一侧留有东西两组独立的储备电池充电位 | `(1, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `power_room` | `relay_yard` | 供电房 | 南部供电区的试验和切换供电房间 | `(2, 3)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `west_pad` | `relay_yard` | 西测量坪 | 供电房与维修区之间的西测量坪 | `(3, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `cable_walk` | `relay_yard` | 缆线步道 | 西测量坪至堡门的可通行缆线步道 | `(4, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `mast_backroad` | `relay_yard` | 天线后路 | 台座后方连接东围和缆线步道的路 | `(5, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `east_wall` | `relay_yard` | 东围墙基 | 测量区东南外缘不可穿行的墙基 | `(6, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `south_wall_w` | `relay_yard` | 南库墙基 | 备用场南侧的封闭防风墙 | `(0, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `spare_apron` | `relay_yard` | 备件后场 | 供电后路西端可暂时停留的后场 | `(1, 4)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `fuel_store` | `relay_yard` | 机料库 | 供电房南侧的既有机料储存房 | `(2, 4)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `power_apron` | `relay_yard` | 供电后庭 | 供电房与堡门之间的后勤前庭 | `(3, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `fort_gate` | `relay_yard` | 堡门外坪 | 外院通向堡内门厅的唯一地面入口 | `(4, 4)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `south_patrol` | `relay_yard` | 堡前巡路 | 堡门外侧的巡行支路 | `(5, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_rubble` | `relay_yard` | 东南墙墟 | 场地东南边缘不可通行的墙体残段 | `(6, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `fort_wall_nw` | `relay_inner` | 堡内西北墙 | 门厅北方不可穿过的厚墙 | `(0, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `record_store` | `relay_inner` | 报务文具库 | 北走廊旁既有的纸张和文具小库 | `(1, 0)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `telegraph` | `relay_inner` | 电报室 | 报务走廊北端的收讯与站务簿所在房间 | `(2, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `signal_bay` | `relay_inner` | 线路检修间 | 电报室旁的线路接头检修空间 | `(3, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `fort_wall_ne` | `relay_inner` | 堡内东北墙 | 报务区外缘的封闭墙体 | `(4, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `entry_hall` | `relay_inner` | 堡内门厅 | 外院堡门进入室内的门厅 | `(0, 1)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `north_corridor` | `relay_inner` | 北走廊 | 从门厅通往文具库与报务区的走廊 | `(1, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `message_corridor` | `relay_inner` | 报务走廊 | 连接电报室和密写间的室内通道 | `(2, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `cipher_room` | `relay_inner` | 密写间 | 报务走廊东侧编制和封存密件的房间 | `(3, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `cipher_store` | `relay_inner` | 密写储物间 | 密写间与档案室之间的既有储物间 | `(4, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `vestibule` | `relay_inner` | 西侧缓厅 | 门厅至散热机房的西侧缓厅 | `(0, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `crossing` | `relay_inner` | 堡内十字廊 | 西侧与中部各通道汇合的位置 | `(1, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `inner_court` | `relay_inner` | 室内中庭 | 两条堡内走廊之间可会合的中庭 | `(2, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `archive_corridor` | `relay_inner` | 档案走廊 | 从密写区通向档案室的工作走廊 | `(3, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `archive_room` | `relay_inner` | 档案室 | 档案走廊末端保存原始密件的房间 | `(4, 2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `cooling_room` | `relay_inner` | 冷却间 | 西侧后勤走廊旁的散热设备房间 | `(0, 3)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `cooling_access` | `relay_inner` | 冷却后廊 | 冷却间与中庭之间的后勤通道 | `(1, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `service_corridor` | `relay_inner` | 后勤走廊 | 连接冷却后廊和档案前室的室内走廊 | `(2, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `archive_ante` | `relay_inner` | 档案前室 | 档案工作区与后勤回廊之间的前室 | `(3, 3)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `archive_wall` | `relay_inner` | 档案东墙 | 档案区东侧不可穿过的厚墙 | `(4, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `fort_wall_sw` | `relay_inner` | 机房外墙 | 冷却机房外缘封闭墙体 | `(0, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `machine_store` | `relay_inner` | 机房材料间 | 冷却后廊旁的既有材料小间 | `(1, 4)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `rear_passage` | `relay_inner` | 后部通廊 | 材料间与档案前室间的后部通廊 | `(2, 4)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `rear_exit` | `relay_inner` | 堡内后厅 | 仅接室内回廊、不对外开口的后厅 | `(3, 4)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `fort_wall_se` | `relay_inner` | 堡内东南墙 | 后厅外围的封闭厚墙 | `(4, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `yard_001` | `store` | `loading_apron` | `road` | 库房至装卸前场 | 仓储前场至维修区的连续主路 | `[]` | `true / true` |
| `yard_002` | `loading_apron` | `dispatch` | `road` | 装卸前场至调度棚 | 仓储前场至维修区的连续主路 | `[]` | `true / true` |
| `yard_003` | `dispatch` | `forecourt` | `road` | 调度棚至维修前庭 | 仓储前场至维修区的连续主路 | `[]` | `true / true` |
| `yard_004` | `forecourt` | `bench` | `road` | 维修前庭至维修台 | 仓储前场至维修区的连续主路 | `[]` | `true / true` |
| `yard_005` | `store` | `store_lane` | `road` | 库房至库后路口 | 经库后与供电区返回维修台的独立后路 | `[]` | `true / true` |
| `yard_006` | `store_lane` | `reserve_yard` | `road` | 库后路口至备用场 | 经库后与供电区返回维修台的独立后路 | `[]` | `true / true` |
| `yard_007` | `reserve_yard` | `power_room` | `road` | 备用场至供电房 | 经库后与供电区返回维修台的独立后路 | `[]` | `true / true` |
| `yard_008` | `power_room` | `west_pad` | `road` | 供电房至西测量坪 | 经库后与供电区返回维修台的独立后路 | `[]` | `true / true` |
| `yard_009` | `west_pad` | `cable_walk` | `road` | 西测量坪至缆线步道 | 经库后与供电区返回维修台的独立后路 | `[]` | `true / true` |
| `yard_010` | `cable_walk` | `bench` | `road` | 缆线步道至维修台 | 经库后与供电区返回维修台的独立后路 | `[]` | `true / true` |
| `yard_011` | `service_gate` | `store_lane` | `road` | 仓区侧门至库后路口 | 侧门连接维修区的后勤横路 | `[]` | `true / true` |
| `yard_012` | `store_lane` | `repair_lane` | `road` | 库后路口至物资横路 | 侧门连接维修区的后勤横路 | `[]` | `true / true` |
| `yard_013` | `repair_lane` | `tool_apron` | `road` | 物资横路至维修器具场 | 侧门连接维修区的后勤横路 | `[]` | `true / true` |
| `yard_014` | `tool_apron` | `bench` | `road` | 维修器具场至维修台 | 侧门连接维修区的后勤横路 | `[]` | `true / true` |
| `yard_015` | `loading_apron` | `repair_lane` | `road` | 装卸前场至物资横路 | 装卸前场通往供电区的支路 | `[]` | `true / true` |
| `yard_016` | `repair_lane` | `power_room` | `road` | 物资横路至供电房 | 装卸前场通往供电区的支路 | `[]` | `true / true` |
| `yard_017` | `dispatch` | `tool_apron` | `road` | 调度棚至维修器具场 | 调度棚与西测量坪的横向支路 | `[]` | `true / true` |
| `yard_018` | `tool_apron` | `west_pad` | `road` | 维修器具场至西测量坪 | 调度棚与西测量坪的横向支路 | `[]` | `true / true` |
| `yard_019` | `loading_apron` | `north_lane` | `road` | 装卸前场至北巡检路 | 前场北侧的巡检回路 | `[]` | `true / true` |
| `yard_020` | `north_lane` | `lookout_walk` | `road` | 北巡检路至瞭望步道 | 前场北侧的巡检回路 | `[]` | `true / true` |
| `yard_021` | `lookout_walk` | `dispatch` | `road` | 瞭望步道至调度棚 | 前场北侧的巡检回路 | `[]` | `true / true` |
| `yard_022` | `forecourt` | `mast_approach` | `road` | 维修前庭至天线北支路 | 前庭和台座接入东测量坪的支路 | `[]` | `true / true` |
| `yard_023` | `mast_approach` | `east_pad` | `road` | 天线北支路至东测量坪 | 前庭和台座接入东测量坪的支路 | `[]` | `true / true` |
| `yard_024` | `east_pad` | `aerial_pad` | `road` | 东测量坪至天线台座 | 前庭和台座接入东测量坪的支路 | `[]` | `true / true` |
| `yard_025` | `aerial_pad` | `bench` | `road` | 天线台座至维修台 | 前庭和台座接入东测量坪的支路 | `[]` | `true / true` |
| `yard_026` | `east_pad` | `east_perimeter` | `road` | 东测量坪至东围步道 | 测量区东围回路 | `[]` | `true / true` |
| `yard_027` | `east_perimeter` | `mast_backroad` | `road` | 东围步道至天线后路 | 测量区东围回路 | `[]` | `true / true` |
| `yard_028` | `mast_backroad` | `aerial_pad` | `road` | 天线后路至天线台座 | 测量区东围回路 | `[]` | `true / true` |
| `yard_029` | `cable_walk` | `mast_backroad` | `road` | 缆线步道至天线后路 | 台区后路与堡门外坪的回环 | `[]` | `true / true` |
| `yard_030` | `mast_backroad` | `south_patrol` | `road` | 天线后路至堡前巡路 | 台区后路与堡门外坪的回环 | `[]` | `true / true` |
| `yard_031` | `south_patrol` | `fort_gate` | `road` | 堡前巡路至堡门外坪 | 台区后路与堡门外坪的回环 | `[]` | `true / true` |
| `yard_032` | `fort_gate` | `cable_walk` | `road` | 堡门外坪至缆线步道 | 台区后路与堡门外坪的回环 | `[]` | `true / true` |
| `yard_033` | `reserve_yard` | `spare_apron` | `road` | 备用场至备件后场 | 备用场至机料库的后勤回路 | `[]` | `true / true` |
| `yard_034` | `spare_apron` | `fuel_store` | `road` | 备件后场至机料库 | 备用场至机料库的后勤回路 | `[]` | `true / true` |
| `yard_035` | `fuel_store` | `power_room` | `road` | 机料库至供电房 | 备用场至机料库的后勤回路 | `[]` | `true / true` |
| `yard_036` | `fuel_store` | `power_apron` | `road` | 机料库至供电后庭 | 供电区南侧后勤通道 | `[]` | `true / true` |
| `yard_037` | `power_apron` | `west_pad` | `road` | 供电后庭至西测量坪 | 供电区南侧后勤通道 | `[]` | `true / true` |
| `yard_038` | `power_apron` | `fort_gate` | `road` | 供电后庭至堡门外坪 | 供电后庭至堡門通道 | `[]` | `true / true` |
| `inner_001` | `entry_hall` | `north_corridor` | `door` | 堡内门厅至北走廊 | 堡内门厅至档案区的工作通道 | `[]` | `true / true` |
| `inner_002` | `north_corridor` | `message_corridor` | `door` | 北走廊至报务走廊 | 堡内门厅至档案区的工作通道 | `[]` | `true / true` |
| `inner_003` | `message_corridor` | `inner_court` | `door` | 报务走廊至室内中庭 | 堡内门厅至档案区的工作通道 | `[]` | `true / true` |
| `inner_004` | `inner_court` | `archive_corridor` | `door` | 室内中庭至档案走廊 | 堡内门厅至档案区的工作通道 | `[]` | `true / true` |
| `inner_005` | `archive_corridor` | `archive_room` | `door` | 档案走廊至档案室 | 堡内门厅至档案区的工作通道 | `[]` | `true / true` |
| `inner_006` | `north_corridor` | `record_store` | `door` | 北走廊至报务文具库 | 文具库入口 | `[]` | `true / true` |
| `inner_007` | `message_corridor` | `telegraph` | `door` | 报务走廊至电报室 | 报务房与线路间的内部通道 | `[]` | `true / true` |
| `inner_008` | `telegraph` | `signal_bay` | `door` | 电报室至线路检修间 | 报务房与线路间的内部通道 | `[]` | `true / true` |
| `inner_009` | `signal_bay` | `cipher_room` | `door` | 线路检修间至密写间 | 报务房与线路间的内部通道 | `[]` | `true / true` |
| `inner_010` | `message_corridor` | `cipher_room` | `door` | 报务走廊至密写间 | 密写区至档案室的房门通道 | `[]` | `true / true` |
| `inner_011` | `cipher_room` | `cipher_store` | `door` | 密写间至密写储物间 | 密写区至档案室的房门通道 | `[]` | `true / true` |
| `inner_012` | `cipher_store` | `archive_room` | `door` | 密写储物间至档案室 | 密写区至档案室的房门通道 | `[]` | `true / true` |
| `inner_013` | `entry_hall` | `vestibule` | `door` | 堡内门厅至西侧缓厅 | 中庭接入报务与档案区的回路 | `[]` | `true / true` |
| `inner_014` | `vestibule` | `crossing` | `door` | 西侧缓厅至堡内十字廊 | 中庭接入报务与档案区的回路 | `[]` | `true / true` |
| `inner_015` | `crossing` | `inner_court` | `door` | 堡内十字廊至室内中庭 | 中庭接入报务与档案区的回路 | `[]` | `true / true` |
| `inner_016` | `archive_corridor` | `cipher_room` | `door` | 档案走廊至密写间 | 中庭接入报务与档案区的回路 | `[]` | `true / true` |
| `inner_017` | `north_corridor` | `crossing` | `door` | 北走廊至堡内十字廊 | 西侧走廊与冷却间的回路 | `[]` | `true / true` |
| `inner_018` | `crossing` | `cooling_access` | `door` | 堡内十字廊至冷却后廊 | 西侧走廊与冷却间的回路 | `[]` | `true / true` |
| `inner_019` | `cooling_access` | `cooling_room` | `door` | 冷却后廊至冷却间 | 西侧走廊与冷却间的回路 | `[]` | `true / true` |
| `inner_020` | `cooling_room` | `vestibule` | `door` | 冷却间至西侧缓厅 | 西侧走廊与冷却间的回路 | `[]` | `true / true` |
| `inner_021` | `inner_court` | `service_corridor` | `door` | 室内中庭至后勤走廊 | 中庭通往冷却后廊 | `[]` | `true / true` |
| `inner_022` | `service_corridor` | `cooling_access` | `door` | 后勤走廊至冷却后廊 | 中庭通往冷却后廊 | `[]` | `true / true` |
| `inner_023` | `archive_corridor` | `archive_ante` | `door` | 档案走廊至档案前室 | 档案前室与后勤材料间回廊 | `[]` | `true / true` |
| `inner_024` | `archive_ante` | `service_corridor` | `door` | 档案前室至后勤走廊 | 档案前室与后勤材料间回廊 | `[]` | `true / true` |
| `inner_025` | `service_corridor` | `rear_passage` | `door` | 后勤走廊至后部通廊 | 档案前室与后勤材料间回廊 | `[]` | `true / true` |
| `inner_026` | `rear_passage` | `machine_store` | `door` | 后部通廊至机房材料间 | 档案前室与后勤材料间回廊 | `[]` | `true / true` |
| `inner_027` | `machine_store` | `cooling_access` | `door` | 机房材料间至冷却后廊 | 档案前室与后勤材料间回廊 | `[]` | `true / true` |
| `inner_028` | `archive_ante` | `rear_exit` | `door` | 档案前室至堡内后厅 | 后厅接回后勤通廊 | `[]` | `true / true` |
| `inner_029` | `rear_exit` | `rear_passage` | `door` | 堡内后厅至后部通廊 | 后厅接回后勤通廊 | `[]` | `true / true` |
| `inner_entry` | `fort_gate` | `entry_hall` | `detail` | 堡内入口 | 由堡门外坪切换进入堡内门厅 | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph relay_yard["回声站外院"]
 G_sand_nw{{"西北沙脊<br/>sand_nw<br/>(0, 0)"}}
 G_north_store_wall{{"库后墙基<br/>north_store_wall<br/>(1, 0)"}}
 G_north_lane{{"北巡检路<br/>north_lane<br/>(2, 0)"}}
 G_lookout_walk{{"瞭望步道<br/>lookout_walk<br/>(3, 0)"}}
 G_north_mast_wall{{"台区北墙<br/>north_mast_wall<br/>(4, 0)"}}
 G_north_sand{{"北侧积沙<br/>north_sand<br/>(5, 0)"}}
 G_dune_ne{{"东北沙丘<br/>dune_ne<br/>(6, 0)"}}
 G_outer_wall_w{{"仓区西墙<br/>outer_wall_w<br/>(0, 1)"}}
 G_store{{"库房<br/>store<br/>(1, 1)"}}
 G_loading_apron{{"装卸前场<br/>loading_apron<br/>(2, 1)"}}
 G_dispatch{{"调度棚<br/>dispatch<br/>(3, 1)"}}
 G_forecourt{{"维修前庭<br/>forecourt<br/>(4, 1)"}}
 G_mast_approach{{"天线北支路<br/>mast_approach<br/>(5, 1)"}}
 G_east_pad{{"东测量坪<br/>east_pad<br/>(6, 1)"}}
 G_service_gate{{"仓区侧门<br/>service_gate<br/>(0, 2)"}}
 G_store_lane{{"库后路口<br/>store_lane<br/>(1, 2)"}}
 G_repair_lane{{"物资横路<br/>repair_lane<br/>(2, 2)"}}
 G_tool_apron{{"维修器具场<br/>tool_apron<br/>(3, 2)"}}
 G_bench{{"维修台<br/>bench<br/>(4, 2)"}}
 G_aerial_pad{{"天线台座<br/>aerial_pad<br/>(5, 2)"}}
 G_east_perimeter{{"东围步道<br/>east_perimeter<br/>(6, 2)"}}
 G_southern_dune{{"西南积沙带<br/>southern_dune<br/>(0, 3)"}}
 G_reserve_yard{{"备用场<br/>reserve_yard<br/>(1, 3)"}}
 G_power_room{{"供电房<br/>power_room<br/>(2, 3)"}}
 G_west_pad{{"西测量坪<br/>west_pad<br/>(3, 3)"}}
 G_cable_walk{{"缆线步道<br/>cable_walk<br/>(4, 3)"}}
 G_mast_backroad{{"天线后路<br/>mast_backroad<br/>(5, 3)"}}
 G_east_wall{{"东围墙基<br/>east_wall<br/>(6, 3)"}}
 G_south_wall_w{{"南库墙基<br/>south_wall_w<br/>(0, 4)"}}
 G_spare_apron{{"备件后场<br/>spare_apron<br/>(1, 4)"}}
 G_fuel_store{{"机料库<br/>fuel_store<br/>(2, 4)"}}
 G_power_apron{{"供电后庭<br/>power_apron<br/>(3, 4)"}}
 G_fort_gate{{"堡门外坪<br/>fort_gate<br/>(4, 4)"}}
 G_south_patrol{{"堡前巡路<br/>south_patrol<br/>(5, 4)"}}
 G_south_rubble{{"东南墙墟<br/>south_rubble<br/>(6, 4)"}}
 end
 subgraph relay_inner["回声站堡内"]
 G_fort_wall_nw{{"堡内西北墙<br/>fort_wall_nw<br/>(0, 0)"}}
 G_record_store{{"报务文具库<br/>record_store<br/>(1, 0)"}}
 G_telegraph{{"电报室<br/>telegraph<br/>(2, 0)"}}
 G_signal_bay{{"线路检修间<br/>signal_bay<br/>(3, 0)"}}
 G_fort_wall_ne{{"堡内东北墙<br/>fort_wall_ne<br/>(4, 0)"}}
 G_entry_hall{{"堡内门厅<br/>entry_hall<br/>(0, 1)"}}
 G_north_corridor{{"北走廊<br/>north_corridor<br/>(1, 1)"}}
 G_message_corridor{{"报务走廊<br/>message_corridor<br/>(2, 1)"}}
 G_cipher_room{{"密写间<br/>cipher_room<br/>(3, 1)"}}
 G_cipher_store{{"密写储物间<br/>cipher_store<br/>(4, 1)"}}
 G_vestibule{{"西侧缓厅<br/>vestibule<br/>(0, 2)"}}
 G_crossing{{"堡内十字廊<br/>crossing<br/>(1, 2)"}}
 G_inner_court{{"室内中庭<br/>inner_court<br/>(2, 2)"}}
 G_archive_corridor{{"档案走廊<br/>archive_corridor<br/>(3, 2)"}}
 G_archive_room{{"档案室<br/>archive_room<br/>(4, 2)"}}
 G_cooling_room{{"冷却间<br/>cooling_room<br/>(0, 3)"}}
 G_cooling_access{{"冷却后廊<br/>cooling_access<br/>(1, 3)"}}
 G_service_corridor{{"后勤走廊<br/>service_corridor<br/>(2, 3)"}}
 G_archive_ante{{"档案前室<br/>archive_ante<br/>(3, 3)"}}
 G_archive_wall{{"档案东墙<br/>archive_wall<br/>(4, 3)"}}
 G_fort_wall_sw{{"机房外墙<br/>fort_wall_sw<br/>(0, 4)"}}
 G_machine_store{{"机房材料间<br/>machine_store<br/>(1, 4)"}}
 G_rear_passage{{"后部通廊<br/>rear_passage<br/>(2, 4)"}}
 G_rear_exit{{"堡内后厅<br/>rear_exit<br/>(3, 4)"}}
 G_fort_wall_se{{"堡内东南墙<br/>fort_wall_se<br/>(4, 4)"}}
 end
 G_store ---|road| G_loading_apron
 G_loading_apron ---|road| G_dispatch
 G_dispatch ---|road| G_forecourt
 G_forecourt ---|road| G_bench
 G_store ---|road| G_store_lane
 G_store_lane ---|road| G_reserve_yard
 G_reserve_yard ---|road| G_power_room
 G_power_room ---|road| G_west_pad
 G_west_pad ---|road| G_cable_walk
 G_cable_walk ---|road| G_bench
 G_service_gate ---|road| G_store_lane
 G_store_lane ---|road| G_repair_lane
 G_repair_lane ---|road| G_tool_apron
 G_tool_apron ---|road| G_bench
 G_loading_apron ---|road| G_repair_lane
 G_repair_lane ---|road| G_power_room
 G_dispatch ---|road| G_tool_apron
 G_tool_apron ---|road| G_west_pad
 G_loading_apron ---|road| G_north_lane
 G_north_lane ---|road| G_lookout_walk
 G_lookout_walk ---|road| G_dispatch
 G_forecourt ---|road| G_mast_approach
 G_mast_approach ---|road| G_east_pad
 G_east_pad ---|road| G_aerial_pad
 G_aerial_pad ---|road| G_bench
 G_east_pad ---|road| G_east_perimeter
 G_east_perimeter ---|road| G_mast_backroad
 G_mast_backroad ---|road| G_aerial_pad
 G_cable_walk ---|road| G_mast_backroad
 G_mast_backroad ---|road| G_south_patrol
 G_south_patrol ---|road| G_fort_gate
 G_fort_gate ---|road| G_cable_walk
 G_reserve_yard ---|road| G_spare_apron
 G_spare_apron ---|road| G_fuel_store
 G_fuel_store ---|road| G_power_room
 G_fuel_store ---|road| G_power_apron
 G_power_apron ---|road| G_west_pad
 G_power_apron ---|road| G_fort_gate
 G_entry_hall ---|door| G_north_corridor
 G_north_corridor ---|door| G_message_corridor
 G_message_corridor ---|door| G_inner_court
 G_inner_court ---|door| G_archive_corridor
 G_archive_corridor ---|door| G_archive_room
 G_north_corridor ---|door| G_record_store
 G_message_corridor ---|door| G_telegraph
 G_telegraph ---|door| G_signal_bay
 G_signal_bay ---|door| G_cipher_room
 G_message_corridor ---|door| G_cipher_room
 G_cipher_room ---|door| G_cipher_store
 G_cipher_store ---|door| G_archive_room
 G_entry_hall ---|door| G_vestibule
 G_vestibule ---|door| G_crossing
 G_crossing ---|door| G_inner_court
 G_archive_corridor ---|door| G_cipher_room
 G_north_corridor ---|door| G_crossing
 G_crossing ---|door| G_cooling_access
 G_cooling_access ---|door| G_cooling_room
 G_cooling_room ---|door| G_vestibule
 G_inner_court ---|door| G_service_corridor
 G_service_corridor ---|door| G_cooling_access
 G_archive_corridor ---|door| G_archive_ante
 G_archive_ante ---|door| G_service_corridor
 G_service_corridor ---|door| G_rear_passage
 G_rear_passage ---|door| G_machine_store
 G_machine_store ---|door| G_cooling_access
 G_archive_ante ---|door| G_rear_exit
 G_rear_exit ---|door| G_rear_passage
 G_fort_gate ---|detail| G_entry_hall
```

## Round 2

一级区块表、二级地块表、Connection 表：本轮无新增。Graph 邻接图沿用 Round 1。

## Round 3

一级区块表、二级地块表、Connection 表：本轮无新增。Graph 邻接图沿用 Round 1。

## Round 4

一级区块表、二级地块表、Connection 表：本轮无新增。Graph 邻接图沿用 Round 1。

## Round 5

一级区块表、二级地块表、Connection 表：本轮无新增。Graph 邻接图沿用 Round 1。
