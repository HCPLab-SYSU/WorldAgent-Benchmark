# Ark_002：Graph 拆解

- Graph 根：`north_medical_graph`；名称：北境医疗接力区；说明：风雪中的药仓、检疫站和城郊诊所；`asset_path`：`null`
- Initial Graph：三个难度均只含 Graph 根；全部地块在第一轮追加。

## Round 1

本轮一次性铺设整片 61 格连续雪谷，不把普通路格列作 E 或 A。主路与北侧山脊路连接药仓和中继，检疫区另有绕开患者隔离室的室外通路；诊所院落与室内验收、候诊位置分别建模。所有 Connection 均为直接相邻格，禁止把未连边的相邻雪坡或围墙当作可通行捷径。周边封闭旧屋、冰壁和冰水沟只是可见背景与真实障碍。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `north_station` | `north_medical_graph` | 北境驿站 | 连续雪谷中的药仓、山脊驿道、检疫区与城郊诊所；未列连接的雪坡、围墙和封闭旧屋不是通路 | `1.7` | `null` | `snow_west_north`、`radio`、`snow_court`、`ruined_lodge`、`south_snowdrift`、`ice_cliff`、`weather_mast`、`store`、`quarantine_approach`、`quarantine`、`boundary_snow`、`north_ice`、`ridge_watch`、`ridge`、`loading_lane`、`buffer_court`、`ward`、`ward_backwall`、`mountain_spine`、`ridge_shelter`、`bypass`、`workshop`、`service_court`、`quarantine_exit`、`south_lane`、`south_bank`、`north_peak`、`north_drift`、`ridge_pass`、`main_coldroad`、`power_yard`、`south_checkpoint`、`south_turn`、`frozen_marsh`、`ice_stream`、`cliff_field`、`abandoned_hut`、`ridge_descent`、`relay`、`relay_exit`、`clinic_approach`、`road_snowedge`、`fence_line`、`north_rock`、`northern_storeyard`、`northern_storetrail`、`northern_turn`、`clinical_hedge`、`gate`、`courtyard`、`north_forest`、`fuel_depot`、`depot`、`clinic_northdoor`、`clinic`、`garden_path`、`east_rock`、`scrap_bank`、`waste`、`clinic_utility`、`courtyard_windbreak` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `snow_west_north` | `north_station` | 西侧雪崖 | 驿站西北的陡雪崖，不能通行 | `(-4, 0)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `radio` | `north_station` | 电台 | 药仓西侧的接力协调处 | `(-4, 1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `snow_court` | `north_station` | 背风小坪 | 电台下方的步行小坪 | `(-4, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `ruined_lodge` | `north_station` | 封闭旧旅舍 | 门窗封死，屋顶积雪，不作为捷径 | `(-4, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `south_snowdrift` | `north_station` | 西南雪堆 | 堆积超过人高的封路雪堆 | `(-4, 4)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `ice_cliff` | `north_station` | 冰壁 | 山脊外缘的不可攀行冰壁 | `(-3, -1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `weather_mast` | `north_station` | 气象杆坪 | 电台与山脊入口之间的观测小坪 | `(-3, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `store` | `north_station` | 药仓 | 两批药与携药者的出发点 | `(-3, 1)` | `warehouse` | `["medical"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `quarantine_approach` | `north_station` | 检疫前路 | 药仓南面的检疫步行路 | `(-3, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `quarantine` | `north_station` | 检疫门 | 观察与检疫冷柜所在的室外检查点 | `(-3, 3)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `boundary_snow` | `north_station` | 南界雪墙 | 驿站南边连续封闭的积雪边界 | `(-3, 4)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `north_ice` | `north_station` | 北坡冰岩 | 山脊路外的陡岩，不能横穿 | `(-2, -2)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `ridge_watch` | `north_station` | 山脊瞭望坪 | 山脊入口上方的步行尽头 | `(-2, -1)` | `high_ground` | `[]` | `true / true` | `Assets/terrain/Ark/high_ground.json` |
| `ridge` | `north_station` | 山脊入口 | 药仓东北的避风支路入口 | `(-2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `loading_lane` | `north_station` | 装卸巷 | 药仓东侧通往检修棚的主路 | `(-2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `buffer_court` | `north_station` | 检疫缓冲坪 | 药仓与检疫区之间的绕行小坪 | `(-2, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `ward` | `north_station` | 隔离室 | 叶叶的隔离房；个人离室许可不限制医护通行 | `(-2, 3)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `ward_backwall` | `north_station` | 隔离室后墙 | 封闭后墙与积雪，不设通路 | `(-2, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `mountain_spine` | `north_station` | 风蚀山脊 | 可见但不可穿越的高岩 | `(-1, -3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `ridge_shelter` | `north_station` | 支路避风凹 | 山脊支路旁的露天避风点 | `(-1, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `bypass` | `north_station` | 山脊支路 | 绕过检修棚的北侧驿道 | `(-1, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `workshop` | `north_station` | 检修棚 | 故障机组与预存保险芯所在 | `(-1, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `service_court` | `north_station` | 检修外坪 | 可步行接近检修棚的工作小坪 | `(-1, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `quarantine_exit` | `north_station` | 检疫东路 | 隔离室和缓冲坪通往诊所的汇合路 | `(-1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_lane` | `north_station` | 南侧绕路 | 沿雪墙绕行的外侧驿道 | `(-1, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_bank` | `north_station` | 深雪边坡 | 南侧驿道外不可踏入的雪坡 | `(-1, 4)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `north_peak` | `north_station` | 北端岩峰 | 北部不可越过的岩峰 | `(0, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `north_drift` | `north_station` | 高处雪檐 | 覆盖山岩的悬空雪檐 | `(0, -3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `ridge_pass` | `north_station` | 山口路 | 山脊支路穿过的狭窄山口 | `(0, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `main_coldroad` | `north_station` | 冷柜主路 | 检修棚东侧通向中继站的主路 | `(0, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `power_yard` | `north_station` | 机组外场 | 检修棚的接线维护外场 | `(0, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `south_checkpoint` | `north_station` | 东行驿道 | 检疫东路通向诊所入口的路段 | `(0, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_turn` | `north_station` | 南路折角 | 南侧绕路重新接近诊所的折角 | `(0, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `frozen_marsh` | `north_station` | 冻泥洼 | 薄冰覆盖的泥洼，不能穿越 | `(0, 3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `ice_stream` | `north_station` | 冰下溪谷 | 无桥无踏石的冰水沟 | `(0, 4)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `cliff_field` | `north_station` | 北壁 | 阻隔北方补给方向的岩壁 | `(1, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `abandoned_hut` | `north_station` | 封闭山屋 | 废弃山屋，入口封闭 | `(1, -3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `ridge_descent` | `north_station` | 下山路 | 山口通往中继站的最后一段 | `(1, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `relay` | `north_station` | 中继站 | 蓝签中继冷柜所在 | `(1, -1)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `relay_exit` | `north_station` | 中继东路 | 从中继站通向诊所方向的下坡路 | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `clinic_approach` | `north_station` | 诊所前路 | 来自中继和检疫的道路汇合点 | `(1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `road_snowedge` | `north_station` | 院外小径 | 诊所院落西侧的短步行支路 | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `fence_line` | `north_station` | 雪中围栏 | 院外小径南侧的封闭围栏 | `(1, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_rock` | `north_station` | 北缘岩坡 | 北侧库路以外的陡坡 | `(2, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `northern_storeyard` | `north_station` | 储物外坪 | 北侧燃料和器材临时堆放处 | `(2, -3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `northern_storetrail` | `north_station` | 北侧库路 | 中继站通往储物廊的道路 | `(2, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `northern_turn` | `north_station` | 北门岔路 | 从库路分出的诊所北门支路 | `(2, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `clinical_hedge` | `north_station` | 封闭药园 | 围墙完整的药园，不可穿过抄近路 | `(2, 0)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `gate` | `north_station` | 城郊入口 | 诊所西侧入口与院落入口的交会处 | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `courtyard` | `north_station` | 暖灯院落 | 携药者第四轮到达的诊所室外院落；尚未进入诊所室内 | `(2, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `north_forest` | `north_station` | 北坡密林 | 无路径的密林雪地 | `(3, -4)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `fuel_depot` | `north_station` | 燃料棚 | 储物廊后方的后勤支路终点之一 | `(3, -3)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `depot` | `north_station` | 储物廊 | 诊所北侧的器材储物通道 | `(3, -2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `clinic_northdoor` | `north_station` | 诊所北门前 | 储物廊与诊所之间的门前通路 | `(3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `clinic` | `north_station` | 城郊诊所 | 接收、验收与候诊区域所在的诊所室内；与室外院落分格 | `(3, 0)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `garden_path` | `north_station` | 院内短廊 | 暖灯院落通向诊所正门的步行短廊 | `(3, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_rock` | `north_station` | 东北崖面 | 后勤区域外的不可通行岩壁 | `(4, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `scrap_bank` | `north_station` | 坍塌旧堆场 | 坍塌围栏内的废料，不作通路 | `(4, -3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `waste` | `north_station` | 后勤场 | 诊所东侧未参与评分的后勤场地 | `(4, -2)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `clinic_utility` | `north_station` | 东侧勤务路 | 连接后勤场与诊所的勤务路 | `(4, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `courtyard_windbreak` | `north_station` | 东侧背风坪 | 院内短廊外侧的开放小坪 | `(4, 0)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `c01` | `store` | `radio` | `road` | 电台路 | 药仓至西侧电台 | `[]` | `true / true` |
| `c02` | `store` | `loading_lane` | `road` | 药仓东门路 | 药仓经装卸巷向检修棚出发 | `[]` | `true / true` |
| `c03` | `store` | `ridge` | `road` | 山脊入口路 | 药仓接入北侧避风支路 | `[]` | `true / true` |
| `c04` | `ridge` | `bypass` | `road` | 山脊路 | 入口至山脊支路 | `[]` | `true / true` |
| `c05` | `bypass` | `ridge_pass` | `road` | 山口西路 | 沿支路进入山口 | `[]` | `true / true` |
| `c06` | `workshop` | `main_coldroad` | `road` | 冷柜主路西段 | 检修棚至冷柜主路 | `[]` | `true / true` |
| `c07` | `store` | `quarantine_approach` | `road` | 检疫北路 | 药仓南行进入检疫前路 | `[]` | `true / true` |
| `c08` | `quarantine` | `ward` | `door` | 隔离室门 | 医护可通行，叶叶离室受个人检疫与许可约束 | `[]` | `true / true` |
| `c09` | `ward` | `quarantine_exit` | `door` | 隔离室东门 | 隔离室至检疫东路，叶叶离室同样受个人许可约束 | `[]` | `true / true` |
| `c10` | `relay` | `relay_exit` | `road` | 中继东路 | 中继站离站下坡 | `[]` | `true / true` |
| `c11` | `gate` | `clinic` | `door` | 诊所西门 | 入口至验收和候诊区域所在室内，不能与院落位置混同 | `[]` | `true / true` |
| `c12` | `relay` | `northern_storetrail` | `road` | 北侧库路西段 | 中继站经北侧库路赴诊所 | `[]` | `true / true` |
| `c13` | `depot` | `clinic_northdoor` | `road` | 储物廊南路 | 储物廊通诊所北门前 | `[]` | `true / true` |
| `c14` | `clinic_northdoor` | `clinic` | `door` | 诊所北门 | 北门前至诊所室内 | `[]` | `true / true` |
| `c15` | `clinic` | `garden_path` | `door` | 诊所院门 | 室内与院内短廊之间的门 | `[]` | `true / true` |
| `c16` | `garden_path` | `courtyard_windbreak` | `road` | 院东步道 | 短廊通东侧背风坪 | `[]` | `true / true` |
| `c17` | `clinic` | `clinic_utility` | `door` | 诊所勤务门 | 诊所与东侧勤务路相连 | `[]` | `true / true` |
| `c18` | `loading_lane` | `workshop` | `road` | 检修路 | 装卸巷通检修棚 | `[]` | `true / true` |
| `c19` | `ridge_pass` | `ridge_descent` | `road` | 山口东路 | 山口至下山路 | `[]` | `true / true` |
| `c20` | `ridge_descent` | `relay` | `road` | 中继北路 | 下山路抵达中继站 | `[]` | `true / true` |
| `c21` | `main_coldroad` | `relay` | `road` | 冷柜主路东段 | 主路抵达中继站 | `[]` | `true / true` |
| `c22` | `quarantine_approach` | `quarantine` | `road` | 检疫南路 | 检疫前路至检查点 | `[]` | `true / true` |
| `c23` | `quarantine_exit` | `south_checkpoint` | `road` | 检疫驿道 | 检疫东路通向东行驿道 | `[]` | `true / true` |
| `c24` | `south_checkpoint` | `clinic_approach` | `road` | 东行主路 | 驿道通诊所前路 | `[]` | `true / true` |
| `c25` | `clinic_approach` | `gate` | `road` | 入口西路 | 诊所前路至城郊入口 | `[]` | `true / true` |
| `c26` | `relay_exit` | `clinic_approach` | `road` | 中继下坡路 | 中继东路通诊所前路 | `[]` | `true / true` |
| `c27` | `northern_storetrail` | `depot` | `road` | 储物西路 | 北侧库路通储物廊 | `[]` | `true / true` |
| `c28` | `garden_path` | `courtyard` | `road` | 院落短廊 | 暖灯院落通往诊所正门短廊 | `[]` | `true / true` |
| `c29` | `gate` | `courtyard` | `road` | 院落西入口 | 由城郊入口到达室外院落，尚未进入诊所室内 | `[]` | `true / true` |
| `c30` | `clinic_utility` | `waste` | `road` | 后勤南路 | 东侧勤务路通后勤场 | `[]` | `true / true` |
| `c31` | `clinic_utility` | `courtyard_windbreak` | `road` | 东侧环路 | 勤务路通东侧背风坪 | `[]` | `true / true` |
| `c32` | `waste` | `depot` | `road` | 后勤横路 | 后勤场接储物廊 | `[]` | `true / true` |
| `c33` | `northern_storetrail` | `northern_turn` | `road` | 北门支路西段 | 库路分岔至北门岔路 | `[]` | `true / true` |
| `c34` | `northern_turn` | `clinic_northdoor` | `road` | 北门支路东段 | 岔路接诊所北门前 | `[]` | `true / true` |
| `c35` | `radio` | `snow_court` | `road` | 电台坪路 | 电台通下方背风小坪 | `[]` | `true / true` |
| `c36` | `snow_court` | `store` | `road` | 仓西坪路 | 背风小坪回药仓 | `[]` | `true / true` |
| `c37` | `radio` | `weather_mast` | `road` | 观测小路 | 电台通气象杆坪 | `[]` | `true / true` |
| `c38` | `weather_mast` | `ridge` | `road` | 山脊观测路 | 观测坪接山脊入口 | `[]` | `true / true` |
| `c39` | `ridge` | `ridge_watch` | `road` | 瞭望短路 | 山脊入口通露天瞭望尽头 | `[]` | `true / true` |
| `c40` | `bypass` | `ridge_shelter` | `road` | 避风岔口 | 支路至露天避风凹 | `[]` | `true / true` |
| `c41` | `loading_lane` | `service_court` | `road` | 检修南巷 | 装卸巷通检修外坪 | `[]` | `true / true` |
| `c42` | `service_court` | `workshop` | `road` | 外坪检修门路 | 检修外坪通检修棚 | `[]` | `true / true` |
| `c43` | `service_court` | `power_yard` | `road` | 机组外场路 | 外坪通接线维护外场 | `[]` | `true / true` |
| `c44` | `power_yard` | `main_coldroad` | `road` | 外场北路 | 机组外场接冷柜主路 | `[]` | `true / true` |
| `c45` | `loading_lane` | `buffer_court` | `road` | 检疫缓冲路 | 装卸巷南接缓冲坪 | `[]` | `true / true` |
| `c46` | `buffer_court` | `quarantine` | `road` | 缓冲检查路 | 缓冲坪通检疫门 | `[]` | `true / true` |
| `c47` | `buffer_court` | `quarantine_exit` | `road` | 隔离外绕路 | 绕开隔离室的室外通路，不穿过患者房间 | `[]` | `true / true` |
| `c48` | `quarantine_exit` | `south_lane` | `road` | 南侧驿道入口 | 检疫东路接南侧绕路 | `[]` | `true / true` |
| `c49` | `south_lane` | `south_turn` | `road` | 雪墙边路 | 沿雪墙抵达南路折角 | `[]` | `true / true` |
| `c50` | `south_turn` | `clinic_approach` | `road` | 南路回接 | 南侧绕路回接诊所前路 | `[]` | `true / true` |
| `c51` | `clinic_approach` | `road_snowedge` | `road` | 院外小径北段 | 诊所前路分出院外小径 | `[]` | `true / true` |
| `c52` | `road_snowedge` | `courtyard` | `road` | 院外小径东段 | 由小径进入院落，不进入诊所室内 | `[]` | `true / true` |
| `c53` | `depot` | `fuel_depot` | `road` | 燃料棚路 | 储物廊通燃料棚 | `[]` | `true / true` |
| `c54` | `fuel_depot` | `northern_storeyard` | `road` | 储物坪横路 | 燃料棚通北侧储物外坪 | `[]` | `true / true` |
| `c55` | `northern_storeyard` | `northern_storetrail` | `road` | 库路外坪支路 | 储物外坪接库路 | `[]` | `true / true` |
| `c56` | `snow_court` | `ruined_lodge` | `door` | 封闭旅舍门 | 旅舍门已封闭，不可进入 | `[]` | `true / false` |
| `c57` | `ridge_descent` | `abandoned_hut` | `door` | 封闭山屋门 | 废弃山屋入口封闭，不可进入 | `[]` | `true / false` |

```mermaid
flowchart LR
  subgraph north_station ["北境驿站：连续雪谷地区"]
    snow_west_north{{"西侧雪崖<br/>snow_west_north<br/>(-4, 0)"}}
    radio{{"电台<br/>radio<br/>(-4, 1)"}}
    snow_court{{"背风小坪<br/>snow_court<br/>(-4, 2)"}}
    ruined_lodge{{"封闭旧旅舍<br/>ruined_lodge<br/>(-4, 3)"}}
    south_snowdrift{{"西南雪堆<br/>south_snowdrift<br/>(-4, 4)"}}
    ice_cliff{{"冰壁<br/>ice_cliff<br/>(-3, -1)"}}
    weather_mast{{"气象杆坪<br/>weather_mast<br/>(-3, 0)"}}
    store{{"药仓<br/>store<br/>(-3, 1)"}}
    quarantine_approach{{"检疫前路<br/>quarantine_approach<br/>(-3, 2)"}}
    quarantine{{"检疫门<br/>quarantine<br/>(-3, 3)"}}
    boundary_snow{{"南界雪墙<br/>boundary_snow<br/>(-3, 4)"}}
    north_ice{{"北坡冰岩<br/>north_ice<br/>(-2, -2)"}}
    ridge_watch{{"山脊瞭望坪<br/>ridge_watch<br/>(-2, -1)"}}
    ridge{{"山脊入口<br/>ridge<br/>(-2, 0)"}}
    loading_lane{{"装卸巷<br/>loading_lane<br/>(-2, 1)"}}
    buffer_court{{"检疫缓冲坪<br/>buffer_court<br/>(-2, 2)"}}
    ward{{"隔离室<br/>ward<br/>(-2, 3)"}}
    ward_backwall{{"隔离室后墙<br/>ward_backwall<br/>(-2, 4)"}}
    mountain_spine{{"风蚀山脊<br/>mountain_spine<br/>(-1, -3)"}}
    ridge_shelter{{"支路避风凹<br/>ridge_shelter<br/>(-1, -2)"}}
    bypass{{"山脊支路<br/>bypass<br/>(-1, -1)"}}
    workshop{{"检修棚<br/>workshop<br/>(-1, 0)"}}
    service_court{{"检修外坪<br/>service_court<br/>(-1, 1)"}}
    quarantine_exit{{"检疫东路<br/>quarantine_exit<br/>(-1, 2)"}}
    south_lane{{"南侧绕路<br/>south_lane<br/>(-1, 3)"}}
    south_bank{{"深雪边坡<br/>south_bank<br/>(-1, 4)"}}
    north_peak{{"北端岩峰<br/>north_peak<br/>(0, -4)"}}
    north_drift{{"高处雪檐<br/>north_drift<br/>(0, -3)"}}
    ridge_pass{{"山口路<br/>ridge_pass<br/>(0, -2)"}}
    main_coldroad{{"冷柜主路<br/>main_coldroad<br/>(0, -1)"}}
    power_yard{{"机组外场<br/>power_yard<br/>(0, 0)"}}
    south_checkpoint{{"东行驿道<br/>south_checkpoint<br/>(0, 1)"}}
    south_turn{{"南路折角<br/>south_turn<br/>(0, 2)"}}
    frozen_marsh{{"冻泥洼<br/>frozen_marsh<br/>(0, 3)"}}
    ice_stream{{"冰下溪谷<br/>ice_stream<br/>(0, 4)"}}
    cliff_field{{"北壁<br/>cliff_field<br/>(1, -4)"}}
    abandoned_hut{{"封闭山屋<br/>abandoned_hut<br/>(1, -3)"}}
    ridge_descent{{"下山路<br/>ridge_descent<br/>(1, -2)"}}
    relay{{"中继站<br/>relay<br/>(1, -1)"}}
    relay_exit{{"中继东路<br/>relay_exit<br/>(1, 0)"}}
    clinic_approach{{"诊所前路<br/>clinic_approach<br/>(1, 1)"}}
    road_snowedge{{"院外小径<br/>road_snowedge<br/>(1, 2)"}}
    fence_line{{"雪中围栏<br/>fence_line<br/>(1, 3)"}}
    north_rock{{"北缘岩坡<br/>north_rock<br/>(2, -4)"}}
    northern_storeyard{{"储物外坪<br/>northern_storeyard<br/>(2, -3)"}}
    northern_storetrail{{"北侧库路<br/>northern_storetrail<br/>(2, -2)"}}
    northern_turn{{"北门岔路<br/>northern_turn<br/>(2, -1)"}}
    clinical_hedge{{"封闭药园<br/>clinical_hedge<br/>(2, 0)"}}
    gate{{"城郊入口<br/>gate<br/>(2, 1)"}}
    courtyard{{"暖灯院落<br/>courtyard<br/>(2, 2)"}}
    north_forest{{"北坡密林<br/>north_forest<br/>(3, -4)"}}
    fuel_depot{{"燃料棚<br/>fuel_depot<br/>(3, -3)"}}
    depot{{"储物廊<br/>depot<br/>(3, -2)"}}
    clinic_northdoor{{"诊所北门前<br/>clinic_northdoor<br/>(3, -1)"}}
    clinic{{"城郊诊所<br/>clinic<br/>(3, 0)"}}
    garden_path{{"院内短廊<br/>garden_path<br/>(3, 1)"}}
    east_rock{{"东北崖面<br/>east_rock<br/>(4, -4)"}}
    scrap_bank{{"坍塌旧堆场<br/>scrap_bank<br/>(4, -3)"}}
    waste{{"后勤场<br/>waste<br/>(4, -2)"}}
    clinic_utility{{"东侧勤务路<br/>clinic_utility<br/>(4, -1)"}}
    courtyard_windbreak{{"东侧背风坪<br/>courtyard_windbreak<br/>(4, 0)"}}
    store ---|road| radio
    store ---|road| loading_lane
    store ---|road| ridge
    ridge ---|road| bypass
    bypass ---|road| ridge_pass
    workshop ---|road| main_coldroad
    store ---|road| quarantine_approach
    quarantine ---|door| ward
    ward ---|door| quarantine_exit
    relay ---|road| relay_exit
    gate ---|door| clinic
    relay ---|road| northern_storetrail
    depot ---|road| clinic_northdoor
    clinic_northdoor ---|door| clinic
    clinic ---|door| garden_path
    garden_path ---|road| courtyard_windbreak
    clinic ---|door| clinic_utility
    loading_lane ---|road| workshop
    ridge_pass ---|road| ridge_descent
    ridge_descent ---|road| relay
    main_coldroad ---|road| relay
    quarantine_approach ---|road| quarantine
    quarantine_exit ---|road| south_checkpoint
    south_checkpoint ---|road| clinic_approach
    clinic_approach ---|road| gate
    relay_exit ---|road| clinic_approach
    northern_storetrail ---|road| depot
    garden_path ---|road| courtyard
    gate ---|road| courtyard
    clinic_utility ---|road| waste
    clinic_utility ---|road| courtyard_windbreak
    waste ---|road| depot
    northern_storetrail ---|road| northern_turn
    northern_turn ---|road| clinic_northdoor
    radio ---|road| snow_court
    snow_court ---|road| store
    radio ---|road| weather_mast
    weather_mast ---|road| ridge
    ridge ---|road| ridge_watch
    bypass ---|road| ridge_shelter
    loading_lane ---|road| service_court
    service_court ---|road| workshop
    service_court ---|road| power_yard
    power_yard ---|road| main_coldroad
    loading_lane ---|road| buffer_court
    buffer_court ---|road| quarantine
    buffer_court ---|road| quarantine_exit
    quarantine_exit ---|road| south_lane
    south_lane ---|road| south_turn
    south_turn ---|road| clinic_approach
    clinic_approach ---|road| road_snowedge
    road_snowedge ---|road| courtyard
    depot ---|road| fuel_depot
    fuel_depot ---|road| northern_storeyard
    northern_storeyard ---|road| northern_storetrail
    snow_court ---|door| ruined_lodge
    ridge_descent ---|door| abandoned_hut
  end
```

## Round 2

一级区块表：本轮无新增。二级地块表：本轮无新增。Connection 表：本轮无新增。下图只显示本轮相关的既有地块与真实邻边；完整区域以首轮为准，未画的地块并未消失。

```mermaid
flowchart LR
  subgraph north_station ["北境驿站：north_station"]
    G_store{{"药仓（既有）<br/>store<br/>(-3, 1)"}}
    G_quarantine_approach{{"检疫前路（既有）<br/>quarantine_approach<br/>(-3, 2)"}}
    G_quarantine{{"检疫门（既有）<br/>quarantine<br/>(-3, 3)"}}
    G_ridge{{"山脊入口（既有）<br/>ridge<br/>(-2, 0)"}}
    G_loading_lane{{"装卸巷（既有）<br/>loading_lane<br/>(-2, 1)"}}
    G_ward{{"隔离室（既有）<br/>ward<br/>(-2, 3)"}}
    G_bypass{{"山脊支路（既有）<br/>bypass<br/>(-1, -1)"}}
    G_workshop{{"检修棚（既有）<br/>workshop<br/>(-1, 0)"}}
    G_ridge_pass{{"山口路（既有）<br/>ridge_pass<br/>(0, -2)"}}
    G_main_coldroad{{"冷柜主路（既有）<br/>main_coldroad<br/>(0, -1)"}}
    G_ridge_descent{{"下山路（既有）<br/>ridge_descent<br/>(1, -2)"}}
    G_relay{{"中继站（既有）<br/>relay<br/>(1, -1)"}}
  end
  G_store ---|road| G_loading_lane
  G_store ---|road| G_ridge
  G_ridge ---|road| G_bypass
  G_bypass ---|road| G_ridge_pass
  G_workshop ---|road| G_main_coldroad
  G_store ---|road| G_quarantine_approach
  G_quarantine ---|door| G_ward
  G_loading_lane ---|road| G_workshop
  G_ridge_pass ---|road| G_ridge_descent
  G_ridge_descent ---|road| G_relay
  G_main_coldroad ---|road| G_relay
  G_quarantine_approach ---|road| G_quarantine
```

## Round 3

一级区块表：本轮无新增。二级地块表：本轮无新增。Connection 表：本轮无新增。下图只显示本轮相关的既有地块与真实邻边；完整区域以首轮为准，未画的地块并未消失。

```mermaid
flowchart LR
  subgraph north_station ["北境驿站：north_station"]
    G_quarantine{{"检疫门（既有）<br/>quarantine<br/>(-3, 3)"}}
    G_workshop{{"检修棚（既有）<br/>workshop<br/>(-1, 0)"}}
    G_relay{{"中继站（既有）<br/>relay<br/>(1, -1)"}}
  end
```

## Round 4

一级区块表：本轮无新增。二级地块表：本轮无新增。Connection 表：本轮无新增。下图只显示本轮相关的既有地块与真实邻边；完整区域以首轮为准，未画的地块并未消失。

```mermaid
flowchart LR
  subgraph north_station ["北境驿站：north_station"]
    G_quarantine{{"检疫门（既有）<br/>quarantine<br/>(-3, 3)"}}
    G_buffer_court{{"检疫缓冲坪（既有）<br/>buffer_court<br/>(-2, 2)"}}
    G_ward{{"隔离室（既有）<br/>ward<br/>(-2, 3)"}}
    G_quarantine_exit{{"检疫东路（既有）<br/>quarantine_exit<br/>(-1, 2)"}}
    G_south_checkpoint{{"东行驿道（既有）<br/>south_checkpoint<br/>(0, 1)"}}
    G_relay{{"中继站（既有）<br/>relay<br/>(1, -1)"}}
    G_relay_exit{{"中继东路（既有）<br/>relay_exit<br/>(1, 0)"}}
    G_clinic_approach{{"诊所前路（既有）<br/>clinic_approach<br/>(1, 1)"}}
    G_gate{{"城郊入口（既有）<br/>gate<br/>(2, 1)"}}
    G_courtyard{{"暖灯院落（既有）<br/>courtyard<br/>(2, 2)"}}
    G_clinic{{"城郊诊所（既有）<br/>clinic<br/>(3, 0)"}}
    G_garden_path{{"院内短廊（既有）<br/>garden_path<br/>(3, 1)"}}
  end
  G_quarantine ---|door| G_ward
  G_ward ---|door| G_quarantine_exit
  G_relay ---|road| G_relay_exit
  G_gate ---|door| G_clinic
  G_clinic ---|door| G_garden_path
  G_quarantine_exit ---|road| G_south_checkpoint
  G_south_checkpoint ---|road| G_clinic_approach
  G_clinic_approach ---|road| G_gate
  G_relay_exit ---|road| G_clinic_approach
  G_garden_path ---|road| G_courtyard
  G_gate ---|road| G_courtyard
  G_buffer_court ---|road| G_quarantine
  G_buffer_court ---|road| G_quarantine_exit
```

## Round 5

一级区块表：本轮无新增。二级地块表：本轮无新增。Connection 表：本轮无新增。下图只显示本轮相关的既有地块与真实邻边；完整区域以首轮为准，未画的地块并未消失。

```mermaid
flowchart LR
  subgraph north_station ["北境驿站：north_station"]
    G_courtyard{{"暖灯院落（既有）<br/>courtyard<br/>(2, 2)"}}
    G_clinic{{"城郊诊所（既有）<br/>clinic<br/>(3, 0)"}}
    G_garden_path{{"院内短廊（既有）<br/>garden_path<br/>(3, 1)"}}
    G_waste{{"后勤场（既有）<br/>waste<br/>(4, -2)"}}
    G_clinic_utility{{"东侧勤务路（既有）<br/>clinic_utility<br/>(4, -1)"}}
  end
  G_clinic ---|door| G_garden_path
  G_clinic ---|door| G_clinic_utility
  G_garden_path ---|road| G_courtyard
  G_clinic_utility ---|road| G_waste
```
