# Ark_006：Graph 拆解

- Graph 根：`grey_ridge`；名称：灰脊编组场；说明：移动城边缘的脱离编组场与避风诊疗支线；`asset_path`：`null`。
- Initial Graph：三个难度均只含根，Round 1 追加全部场地；后轮不新增 Graph。

## Round 1

本轮一次展开整备场、外缘轨道走廊和避风接收区。地图包含作业路、闲置场坪、连续轨段及不可进入的明沟和围挡；普通经过地点不新增 E。西道岔为三向轨道节点，诊疗侧线到避风干线必须经过它。人员步道独立贯穿三个区块，主线闸门关闭后仍可绕行到避风台。跨区 Connection 只接边界入口，实际途中路程由轨廊内的连续地块表达，不压成地点间的长距离跳转。

道岔的公共进路是 `rail_inlet__switch`；西道岔设施的当前岔向为 `loading` 时选通 `loading__switch`，为 `refuge` 时选通 `main_gate`。这两条 Connection 的 `enterable` 表示通路本身是否开放，车辆经过道岔还须符合当前岔向；人员使用轨旁安全带不受岔向限制。主线闸门就是 `switch` 与 `throat` 之间的 `main_gate`，现场操作端在两端地块，关闭只阻断这一段，不切断经南侧盖沟、独立巡检步道通往避风区和诊所的人员路线。道岔状态与闸门开闭分别保留，不以扳辙自动开闸，也不把关闭主线解释为关闭整个区域。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `yard` | `grey_ridge` | 灰脊编组场 | 整备钢轨、仓库和维修棚嵌入连续作业场区，明沟与围挡界定人员通路 | `1.7` | `null` | `north_apron`、`scrap_bay`、`north_wall`、`ridge_yard`、`end_wall`、`buffer_heap`、`tower`、`control_yard`、`loading_apron`、`loading`、`loading_end`、`perimeter_road`、`store`、`siding`、`rail_inlet`、`switch`、`throat`、`east_exit`、`west_gate`、`store_front`、`shed`、`service_yard`、`drainage`、`walkway`、`yard_foot_east`、`supply_court`、`fuel_pad`、`cable_lane`、`drain_cover`、`south_edge` |
| `rail_corridor` | `grey_ridge` | 外缘轨道走廊 | 连接整备场与避风区的多段露天钢轨及独立巡检步道 | `1.7` | `null` | `cinder_west`、`retaining_north`、`embankment_north`、`signal_hut`、`observation_toe`、`track_west`、`wind_cut`、`relay`、`track_east`、`refuge_approach`、`path_west`、`path_drain`、`path_relay`、`path_east`、`path_border`、`gully`、`ash_slope` |
| `refuge` | `grey_ridge` | 避风设施 | 停靠钢轨、接收院落、诊所和防风边界组成的完整接收区 | `1.7` | `null` | `refuge_ridge`、`wind_wall`、`stop_wall`、`north_fence`、`entry_boundary`、`entry_rail`、`platform`、`buffer_end`、`yard_corner`、`entry_walk`、`unload`、`shelter_path`、`clinic`、`retaining_toe`、`forecourt`、`water_store`、`rest_yard`、`clinic_back`、`south_slope`、`shelter_exit` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `north_apron` | `yard` | 北侧压实场 | 控制塔背后的压实空地，可供人员临时集结 | `(-1, -2)` | `ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `scrap_bay` | `yard` | 旧轨料堆场 | 收存废轨的装卸空地，与作业侧线分开 | `(0, -2)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `north_wall` | `yard` | 北围挡 | 堆场外侧的封闭钢板围挡 | `(1, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `ridge_yard` | `yard` | 灰脊岩坎 | 编组场北侧高差边界，不能翻越 | `(2, -2)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `end_wall` | `yard` | 装卸端防撞墙 | 装卸线尽端北侧的固定防撞墙 | `(3, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `buffer_heap` | `yard` | 旧枕木封存垛 | 捆扎枕木封存区，不作为通路 | `(-2, -1)` | `warehouse` | `[]` | `true / false` | `Assets/terrain/Ark/warehouse.json` |
| `tower` | `yard` | 控制塔 | 调度通信所在，面向整备场和西道岔 | `(-1, -1)` | `tower` | `["foot"]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `control_yard` | `yard` | 调度前坪 | 控制塔与检修线之间的人员集散地 | `(0, -1)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `loading_apron` | `yard` | 装卸前坪 | 装卸支线旁的地面作业坪 | `(1, -1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `loading` | `yard` | 装卸线 | 西道岔另一岔向的装卸钢轨，不通向避风台 | `(2, -1)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `loading_end` | `yard` | 装卸线尽端 | 有止挡的支线末端，允许静置空车但不能驶出场区 | `(3, -1)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `perimeter_road` | `yard` | 西围场路 | 仓库外侧的巡检路 | `(-3, 0)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `store` | `yard` | 仓库 | 联结销与医用品保管处，出库后接入地面作业路 | `(-2, 0)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `siding` | `yard` | 诊疗侧线 | 诊疗车与牵引车整备、联挂和登车的起点 | `(-1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `rail_inlet` | `yard` | 侧线咽喉 | 诊疗侧线通往西道岔的连续钢轨段 | `(0, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `switch` | `yard` | 西道岔 | 三向转辙中心：rail_inlet__switch 为公共进路；初始 loading 选通 loading__switch，人工转为 refuge 后选通 main_gate，闸门开闭另行约束；轨旁安全带不受岔向限制 | `(1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `throat` | `yard` | 出站轨段 | 西道岔避风岔向之后的钢轨，入口由主线闸门控制 | `(2, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `east_exit` | `yard` | 编组场轨道出口 | 由整备场接入外缘轨廊的边界轨段 | `(3, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `west_gate` | `yard` | 西侧人员门 | 仓库人员出入及围场巡检入口 | `(-3, 1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `store_front` | `yard` | 仓库前院 | 人员与手提物资在此分流，不供车组行驶 | `(-2, 1)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `shed` | `yard` | 维修棚 | 备用机组、冷却管和备件保管点 | `(-1, 1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `service_yard` | `yard` | 检修作业坪 | 维修棚与侧线之间的步行作业场地 | `(0, 1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `drainage` | `yard` | 排水明沟 | 切断作业坪直穿东侧的明沟，只能由南侧盖沟通路绕行 | `(1, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `walkway` | `yard` | 东侧检修步道 | 轨道南侧的人员通路，不能承载车辆 | `(2, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `yard_foot_east` | `yard` | 步道出场口 | 人员接入外缘巡检步道的出口，与钢轨出口独立 | `(3, 1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `supply_court` | `yard` | 备用物资院 | 未参与本轮任务的物资周转空地 | `(-2, 2)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `fuel_pad` | `yard` | 机组后坪 | 维修棚背面的维护空间 | `(-1, 2)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `cable_lane` | `yard` | 电缆巡检路 | 绕过明沟的南侧检修路线 | `(0, 2)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `drain_cover` | `yard` | 盖沟便道 | 人员从作业坪绕至东检修步道的盖沟路 | `(1, 2)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_edge` | `yard` | 南场缘围挡 | 移动城外缘护挡，不是可出入地点 | `(2, 2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `cinder_west` | `rail_corridor` | 西侧道床空地 | 轨廊入口旁的人员巡检停留地 | `(0, -1)` | `ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `retaining_north` | `rail_corridor` | 西段挡土坡 | 高出道床的陡坡，不能直接穿越 | `(1, -1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `embankment_north` | `rail_corridor` | 中段防风基座 | 隔开钢轨与北侧场外的固定墙基 | `(2, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `signal_hut` | `rail_corridor` | 信号维护亭 | 供人员停留的信号维护点，不承担列车通行 | `(3, -1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `observation_toe` | `rail_corridor` | 东侧瞭望坪 | 轨廊边缘可步行抵达的安全平台 | `(4, -1)` | `high_ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/high_ground.json` |
| `track_west` | `rail_corridor` | 外缘西轨段 | 出场后第一段露天钢轨 | `(0, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `wind_cut` | `rail_corridor` | 切风轨段 | 两侧风障之间的连续钢轨段 | `(1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `relay` | `rail_corridor` | 中继轨台 | 信号旗所在的中途暂停地，前后均有连续钢轨 | `(2, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `track_east` | `rail_corridor` | 外缘东轨段 | 中继轨台通往避风入口的钢轨段 | `(3, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `refuge_approach` | `rail_corridor` | 避风前进场轨 | 外缘轨廊的末段，连接避风区入口轨 | `(4, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `path_west` | `rail_corridor` | 西巡检步道 | 独立于钢轨的人员出场通路 | `(0, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `path_drain` | `rail_corridor` | 涵沟巡检段 | 沿南侧排水沟盖板设置的人员便道 | `(1, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `path_relay` | `rail_corridor` | 中继旁步道 | 中继轨台南侧的人员绕行空间 | `(2, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `path_east` | `rail_corridor` | 东巡检步道 | 继续通往避风区的窄步道，不允许车辆使用 | `(3, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `path_border` | `rail_corridor` | 避风区步行入口 | 人员从轨廊进入避风区的独立入口 | `(4, 1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `gully` | `rail_corridor` | 露天排水沟 | 步道外侧的深沟，不可进入 | `(1, 2)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `ash_slope` | `rail_corridor` | 场外积灰坡 | 移动城外缘裸坡，不构成捷径 | `(2, 2)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `refuge_ridge` | `refuge` | 避风墙西基 | 避风区的固定高差边界 | `(-1, -1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `wind_wall` | `refuge` | 北防风墙 | 保护停靠轨的高墙，不可翻越 | `(0, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `stop_wall` | `refuge` | 尽端防撞墙 | 终端止挡后的禁入墙基 | `(1, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_fence` | `refuge` | 北东围栏 | 隔开避风台与外缘坡地 | `(2, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `entry_boundary` | `refuge` | 进场轨西侧挡墙 | 区分进场轨与下方人员通路的固定挡墙 | `(-2, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `entry_rail` | `refuge` | 避风入口轨 | 从露天轨廊接入避风台的缓冲钢轨 | `(-1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `platform` | `refuge` | 避风台 | 列车停靠与止轮夹所在，钢轨旁有下车平台 | `(0, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `buffer_end` | `refuge` | 避风终端轨 | 停靠区之后的短钢轨，末端止挡处不可继续前行 | `(1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `yard_corner` | `refuge` | 东侧站坪 | 末端轨旁的人员集散空地 | `(2, 0)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `entry_walk` | `refuge` | 避风接收门 | 巡检步道接入避风区的人员入口 | `(-2, 1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `unload` | `refuge` | 卸车前坪 | 接收人员和手提物资的地面场地 | `(-1, 1)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `shelter_path` | `refuge` | 诊所步道 | 停靠区与诊所前门之间的主步行通道 | `(0, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `clinic` | `refuge` | 避风诊所 | 临时接诊地点，车辆不能驶入诊所 | `(1, 1)` | `hospital` | `["foot"]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `retaining_toe` | `refuge` | 诊所东挡墙 | 诊所与场外之间的固定边界 | `(2, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `forecourt` | `refuge` | 接收外院 | 避风接收区的备用人员集散空间 | `(-2, 2)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `water_store` | `refuge` | 后勤水料坪 | 存放日常水料的诊所后勤周转空地 | `(-1, 2)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `rest_yard` | `refuge` | 值守休息院 | 诊所外侧可步行通行与停留的院落 | `(0, 2)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `clinic_back` | `refuge` | 诊所后门路 | 绕过前门的备用人员路线 | `(1, 2)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_slope` | `refuge` | 南侧外缘坡 | 不可进入的场外边界 | `(-1, 3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `shelter_exit` | `refuge` | 后院巡检口 | 休息院通向本区巡检终点的出口 | `(0, 3)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `rail_inlet__siding` | `siding` | `rail_inlet` | `rail` | 诊疗侧线—侧线咽喉 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `rail_inlet__switch` | `rail_inlet` | `switch` | `rail` | 侧线咽喉—西道岔 | 西道岔公共进路，车辆在 switch 按当前岔向进入 loading__switch 或 main_gate；轨旁安全带供人员通行 | `["rail","foot"]` | `true / true` |
| `main_gate` | `switch` | `throat` | `rail` | 主线闸门：西道岔—出站轨段 | 避风干线入口；车辆通过须西道岔当前 direction 为 refuge 且本闸 enterable 为 true。现场操作端在 switch 或 throat，关闭只阻断本段，独立人员步道和诊所通路不受影响 | `["rail","foot"]` | `true / true` |
| `east_exit__throat` | `throat` | `east_exit` | `rail` | 出站轨段—编组场轨道出口 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `east_exit__track_west` | `east_exit` | `track_west` | `rail` | 编组场轨道出口—外缘西轨段 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `track_west__wind_cut` | `track_west` | `wind_cut` | `rail` | 外缘西轨段—切风轨段 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `relay__wind_cut` | `wind_cut` | `relay` | `rail` | 切风轨段—中继轨台 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `relay__track_east` | `relay` | `track_east` | `rail` | 中继轨台—外缘东轨段 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `refuge_approach__track_east` | `track_east` | `refuge_approach` | `rail` | 外缘东轨段—避风前进场轨 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `entry_rail__refuge_approach` | `refuge_approach` | `entry_rail` | `rail` | 避风前进场轨—避风入口轨 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `entry_rail__platform` | `entry_rail` | `platform` | `rail` | 避风入口轨—避风台 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `buffer_end__platform` | `platform` | `buffer_end` | `rail` | 避风台—避风终端轨 | 诊疗侧线至避风终端的连续钢轨，轨旁设人员安全带 | `["rail","foot"]` | `true / true` |
| `loading__switch` | `switch` | `loading` | `rail` | 西道岔—装卸线 | 车辆通过须西道岔当前 direction 为 loading 且本段 enterable 为 true；止于装卸尽端，不通避风台；轨旁安全带不受岔向限制 | `["rail","foot"]` | `true / true` |
| `loading__loading_end` | `loading` | `loading_end` | `rail` | 装卸线—装卸线尽端 | 西道岔装卸岔向的钢轨支线，止于装卸尽端 | `["rail","foot"]` | `true / true` |
| `perimeter_road__west_gate` | `perimeter_road` | `west_gate` | `road` | 西围场路—西侧人员门 | 仓库外围人员巡检与物资周转路 | `["foot"]` | `true / true` |
| `store_front__west_gate` | `west_gate` | `store_front` | `road` | 西侧人员门—仓库前院 | 仓库外围人员巡检与物资周转路 | `["foot"]` | `true / true` |
| `store_front__supply_court` | `store_front` | `supply_court` | `road` | 仓库前院—备用物资院 | 仓库外围人员巡检与物资周转路 | `["foot"]` | `true / true` |
| `fuel_pad__supply_court` | `supply_court` | `fuel_pad` | `road` | 备用物资院—机组后坪 | 仓库外围人员巡检与物资周转路 | `["foot"]` | `true / true` |
| `cable_lane__fuel_pad` | `fuel_pad` | `cable_lane` | `road` | 机组后坪—电缆巡检路 | 仓库外围人员巡检与物资周转路 | `["foot"]` | `true / true` |
| `cable_lane__drain_cover` | `cable_lane` | `drain_cover` | `road` | 电缆巡检路—盖沟便道 | 仓库外围人员巡检与物资周转路 | `["foot"]` | `true / true` |
| `drain_cover__walkway` | `drain_cover` | `walkway` | `road` | 盖沟便道—东侧检修步道 | 仓库外围人员巡检与物资周转路 | `["foot"]` | `true / true` |
| `walkway__yard_foot_east` | `walkway` | `yard_foot_east` | `road` | 东侧检修步道—步道出场口 | 仓库外围人员巡检与物资周转路 | `["foot"]` | `true / true` |
| `north_apron__scrap_bay` | `north_apron` | `scrap_bay` | `road` | 北侧压实场—旧轨料堆场 | 控制塔与装卸前坪的人员作业路 | `["foot"]` | `true / true` |
| `control_yard__scrap_bay` | `scrap_bay` | `control_yard` | `road` | 旧轨料堆场—调度前坪 | 控制塔与装卸前坪的人员作业路 | `["foot"]` | `true / true` |
| `control_yard__loading_apron` | `control_yard` | `loading_apron` | `road` | 调度前坪—装卸前坪 | 控制塔与装卸前坪的人员作业路 | `["foot"]` | `true / true` |
| `loading__loading_apron` | `loading_apron` | `loading` | `road` | 装卸前坪—装卸线 | 控制塔与装卸前坪的人员作业路 | `["foot"]` | `true / true` |
| `east_exit__loading_end` | `loading_end` | `east_exit` | `road` | 装卸线尽端—编组场轨道出口 | 控制塔与装卸前坪的人员作业路 | `["foot"]` | `true / true` |
| `east_exit__yard_foot_east` | `east_exit` | `yard_foot_east` | `road` | 编组场轨道出口—步道出场口 | 控制塔与装卸前坪的人员作业路 | `["foot"]` | `true / true` |
| `north_apron__tower` | `north_apron` | `tower` | `road` | 北侧压实场—控制塔 | 控制塔与维修棚前后的地面通路 | `["foot"]` | `true / true` |
| `siding__tower` | `tower` | `siding` | `road` | 控制塔—诊疗侧线 | 控制塔与维修棚前后的地面通路 | `["foot"]` | `true / true` |
| `shed__siding` | `siding` | `shed` | `road` | 诊疗侧线—维修棚 | 控制塔与维修棚前后的地面通路 | `["foot"]` | `true / true` |
| `fuel_pad__shed` | `shed` | `fuel_pad` | `road` | 维修棚—机组后坪 | 控制塔与维修棚前后的地面通路 | `["foot"]` | `true / true` |
| `perimeter_road__store` | `perimeter_road` | `store` | `road` | 西围场路—仓库 | 仓库内外的人员装卸通路 | `["foot"]` | `true / true` |
| `store__store_front` | `store` | `store_front` | `road` | 仓库—仓库前院 | 仓库内外的人员装卸通路 | `["foot"]` | `true / true` |
| `shed__store_front` | `store_front` | `shed` | `road` | 仓库前院—维修棚 | 仓库内外的人员装卸通路 | `["foot"]` | `true / true` |
| `service_yard__shed` | `shed` | `service_yard` | `road` | 维修棚—检修作业坪 | 仓库内外的人员装卸通路 | `["foot"]` | `true / true` |
| `rail_inlet__service_yard` | `service_yard` | `rail_inlet` | `road` | 检修作业坪—侧线咽喉 | 仓库内外的人员装卸通路 | `["foot"]` | `true / true` |
| `control_yard__tower` | `tower` | `control_yard` | `road` | 控制塔—调度前坪 | 道岔旁检修通道 | `["foot"]` | `true / true` |
| `control_yard__rail_inlet` | `control_yard` | `rail_inlet` | `road` | 调度前坪—侧线咽喉 | 道岔旁检修通道 | `["foot"]` | `true / true` |
| `cable_lane__service_yard` | `service_yard` | `cable_lane` | `road` | 检修作业坪—电缆巡检路 | 南侧盖沟绕行与东步道接驳 | `["foot"]` | `true / true` |
| `throat__walkway` | `walkway` | `throat` | `road` | 东侧检修步道—出站轨段 | 南侧盖沟绕行与东步道接驳 | `["foot"]` | `true / true` |
| `siding__store` | `store` | `siding` | `road` | 仓库—诊疗侧线 | 仓库至侧线的人员进货通路 | `["foot"]` | `true / true` |
| `path_west__yard_foot_east` | `yard_foot_east` | `path_west` | `road` | 步道出场口—西巡检步道 | 编组场与外缘轨廊之间的独立人员入口 | `["foot"]` | `true / true` |
| `path_drain__path_west` | `path_west` | `path_drain` | `road` | 西巡检步道—涵沟巡检段 | 贯穿外缘轨廊的人员步道，不能承载车组 | `["foot"]` | `true / true` |
| `path_drain__path_relay` | `path_drain` | `path_relay` | `road` | 涵沟巡检段—中继旁步道 | 贯穿外缘轨廊的人员步道，不能承载车组 | `["foot"]` | `true / true` |
| `path_east__path_relay` | `path_relay` | `path_east` | `road` | 中继旁步道—东巡检步道 | 贯穿外缘轨廊的人员步道，不能承载车组 | `["foot"]` | `true / true` |
| `path_border__path_east` | `path_east` | `path_border` | `road` | 东巡检步道—避风区步行入口 | 贯穿外缘轨廊的人员步道，不能承载车组 | `["foot"]` | `true / true` |
| `entry_walk__path_border` | `path_border` | `entry_walk` | `road` | 避风区步行入口—避风接收门 | 贯穿外缘轨廊的人员步道，不能承载车组 | `["foot"]` | `true / true` |
| `cinder_west__track_west` | `cinder_west` | `track_west` | `road` | 西侧道床空地—外缘西轨段 | 巡检人员接近西轨段的侧路 | `["foot"]` | `true / true` |
| `path_west__track_west` | `track_west` | `path_west` | `road` | 外缘西轨段—西巡检步道 | 巡检人员接近西轨段的侧路 | `["foot"]` | `true / true` |
| `path_west__wind_cut` | `path_west` | `wind_cut` | `road` | 西巡检步道—切风轨段 | 巡检人员接近西轨段的侧路 | `["foot"]` | `true / true` |
| `path_drain__wind_cut` | `wind_cut` | `path_drain` | `road` | 切风轨段—涵沟巡检段 | 巡检人员接近西轨段的侧路 | `["foot"]` | `true / true` |
| `path_relay__relay` | `path_relay` | `relay` | `road` | 中继旁步道—中继轨台 | 中继信号与东轨段的巡检侧路 | `["foot"]` | `true / true` |
| `relay__signal_hut` | `relay` | `signal_hut` | `road` | 中继轨台—信号维护亭 | 中继信号与东轨段的巡检侧路 | `["foot"]` | `true / true` |
| `observation_toe__signal_hut` | `signal_hut` | `observation_toe` | `road` | 信号维护亭—东侧瞭望坪 | 中继信号与东轨段的巡检侧路 | `["foot"]` | `true / true` |
| `observation_toe__track_east` | `observation_toe` | `track_east` | `road` | 东侧瞭望坪—外缘东轨段 | 中继信号与东轨段的巡检侧路 | `["foot"]` | `true / true` |
| `path_east__track_east` | `track_east` | `path_east` | `road` | 外缘东轨段—东巡检步道 | 中继信号与东轨段的巡检侧路 | `["foot"]` | `true / true` |
| `path_east__refuge_approach` | `path_east` | `refuge_approach` | `road` | 东巡检步道—避风前进场轨 | 中继信号与东轨段的巡检侧路 | `["foot"]` | `true / true` |
| `path_border__refuge_approach` | `refuge_approach` | `path_border` | `road` | 避风前进场轨—避风区步行入口 | 中继信号与东轨段的巡检侧路 | `["foot"]` | `true / true` |
| `entry_walk__unload` | `entry_walk` | `unload` | `road` | 避风接收门—卸车前坪 | 避风区接收前院与诊所的主步行通路 | `["foot"]` | `true / true` |
| `shelter_path__unload` | `unload` | `shelter_path` | `road` | 卸车前坪—诊所步道 | 避风区接收前院与诊所的主步行通路 | `["foot"]` | `true / true` |
| `clinic__shelter_path` | `shelter_path` | `clinic` | `road` | 诊所步道—避风诊所 | 避风区接收前院与诊所的主步行通路 | `["foot"]` | `true / true` |
| `clinic__clinic_back` | `clinic` | `clinic_back` | `road` | 避风诊所—诊所后门路 | 避风区接收前院与诊所的主步行通路 | `["foot"]` | `true / true` |
| `clinic_back__rest_yard` | `clinic_back` | `rest_yard` | `road` | 诊所后门路—值守休息院 | 避风区接收前院与诊所的主步行通路 | `["foot"]` | `true / true` |
| `rest_yard__water_store` | `rest_yard` | `water_store` | `road` | 值守休息院—后勤水料坪 | 避风区接收前院与诊所的主步行通路 | `["foot"]` | `true / true` |
| `forecourt__water_store` | `water_store` | `forecourt` | `road` | 后勤水料坪—接收外院 | 避风区接收前院与诊所的主步行通路 | `["foot"]` | `true / true` |
| `entry_walk__forecourt` | `forecourt` | `entry_walk` | `road` | 接收外院—避风接收门 | 避风区接收前院与诊所的主步行通路 | `["foot"]` | `true / true` |
| `unload__water_store` | `unload` | `water_store` | `road` | 卸车前坪—后勤水料坪 | 避风区后院和备用诊所通路 | `["foot"]` | `true / true` |
| `rest_yard__shelter_path` | `rest_yard` | `shelter_path` | `road` | 值守休息院—诊所步道 | 避风区后院和备用诊所通路 | `["foot"]` | `true / true` |
| `platform__shelter_path` | `shelter_path` | `platform` | `road` | 诊所步道—避风台 | 避风区后院和备用诊所通路 | `["foot"]` | `true / true` |
| `buffer_end__yard_corner` | `buffer_end` | `yard_corner` | `road` | 避风终端轨—东侧站坪 | 避风区后院和备用诊所通路 | `["foot"]` | `true / true` |
| `clinic__yard_corner` | `yard_corner` | `clinic` | `road` | 东侧站坪—避风诊所 | 避风区后院和备用诊所通路 | `["foot"]` | `true / true` |
| `entry_rail__unload` | `entry_rail` | `unload` | `road` | 避风入口轨—卸车前坪 | 停靠轨下车后进入接收前坪的地面通道 | `["foot"]` | `true / true` |
| `platform__unload` | `unload` | `platform` | `road` | 卸车前坪—避风台 | 停靠轨下车后进入接收前坪的地面通道 | `["foot"]` | `true / true` |
| `rest_yard__shelter_exit` | `rest_yard` | `shelter_exit` | `road` | 值守休息院—后院巡检口 | 休息院至后侧巡检终点的步道 | `["foot"]` | `true / true` |

```mermaid
flowchart LR
  subgraph yard ["灰脊编组场"]
    G_north_apron{{"北侧压实场<br/>north_apron<br/>(-1, -2)"}}
    G_scrap_bay{{"旧轨料堆场<br/>scrap_bay<br/>(0, -2)"}}
    G_north_wall{{"北围挡<br/>north_wall<br/>(1, -2)"}}
    G_ridge_yard{{"灰脊岩坎<br/>ridge_yard<br/>(2, -2)"}}
    G_end_wall{{"装卸端防撞墙<br/>end_wall<br/>(3, -2)"}}
    G_buffer_heap{{"旧枕木封存垛<br/>buffer_heap<br/>(-2, -1)"}}
    G_tower{{"控制塔<br/>tower<br/>(-1, -1)"}}
    G_control_yard{{"调度前坪<br/>control_yard<br/>(0, -1)"}}
    G_loading_apron{{"装卸前坪<br/>loading_apron<br/>(1, -1)"}}
    G_loading{{"装卸线<br/>loading<br/>(2, -1)"}}
    G_loading_end{{"装卸线尽端<br/>loading_end<br/>(3, -1)"}}
    G_perimeter_road{{"西围场路<br/>perimeter_road<br/>(-3, 0)"}}
    G_store{{"仓库<br/>store<br/>(-2, 0)"}}
    G_siding{{"诊疗侧线<br/>siding<br/>(-1, 0)"}}
    G_rail_inlet{{"侧线咽喉<br/>rail_inlet<br/>(0, 0)"}}
    G_switch{{"西道岔<br/>switch<br/>(1, 0)"}}
    G_throat{{"出站轨段<br/>throat<br/>(2, 0)"}}
    G_east_exit{{"编组场轨道出口<br/>east_exit<br/>(3, 0)"}}
    G_west_gate{{"西侧人员门<br/>west_gate<br/>(-3, 1)"}}
    G_store_front{{"仓库前院<br/>store_front<br/>(-2, 1)"}}
    G_shed{{"维修棚<br/>shed<br/>(-1, 1)"}}
    G_service_yard{{"检修作业坪<br/>service_yard<br/>(0, 1)"}}
    G_drainage{{"排水明沟<br/>drainage<br/>(1, 1)"}}
    G_walkway{{"东侧检修步道<br/>walkway<br/>(2, 1)"}}
    G_yard_foot_east{{"步道出场口<br/>yard_foot_east<br/>(3, 1)"}}
    G_supply_court{{"备用物资院<br/>supply_court<br/>(-2, 2)"}}
    G_fuel_pad{{"机组后坪<br/>fuel_pad<br/>(-1, 2)"}}
    G_cable_lane{{"电缆巡检路<br/>cable_lane<br/>(0, 2)"}}
    G_drain_cover{{"盖沟便道<br/>drain_cover<br/>(1, 2)"}}
    G_south_edge{{"南场缘围挡<br/>south_edge<br/>(2, 2)"}}
  end
  subgraph rail_corridor ["外缘轨道走廊"]
    G_cinder_west{{"西侧道床空地<br/>cinder_west<br/>(0, -1)"}}
    G_retaining_north{{"西段挡土坡<br/>retaining_north<br/>(1, -1)"}}
    G_embankment_north{{"中段防风基座<br/>embankment_north<br/>(2, -1)"}}
    G_signal_hut{{"信号维护亭<br/>signal_hut<br/>(3, -1)"}}
    G_observation_toe{{"东侧瞭望坪<br/>observation_toe<br/>(4, -1)"}}
    G_track_west{{"外缘西轨段<br/>track_west<br/>(0, 0)"}}
    G_wind_cut{{"切风轨段<br/>wind_cut<br/>(1, 0)"}}
    G_relay{{"中继轨台<br/>relay<br/>(2, 0)"}}
    G_track_east{{"外缘东轨段<br/>track_east<br/>(3, 0)"}}
    G_refuge_approach{{"避风前进场轨<br/>refuge_approach<br/>(4, 0)"}}
    G_path_west{{"西巡检步道<br/>path_west<br/>(0, 1)"}}
    G_path_drain{{"涵沟巡检段<br/>path_drain<br/>(1, 1)"}}
    G_path_relay{{"中继旁步道<br/>path_relay<br/>(2, 1)"}}
    G_path_east{{"东巡检步道<br/>path_east<br/>(3, 1)"}}
    G_path_border{{"避风区步行入口<br/>path_border<br/>(4, 1)"}}
    G_gully{{"露天排水沟<br/>gully<br/>(1, 2)"}}
    G_ash_slope{{"场外积灰坡<br/>ash_slope<br/>(2, 2)"}}
  end
  subgraph refuge ["避风设施"]
    G_refuge_ridge{{"避风墙西基<br/>refuge_ridge<br/>(-1, -1)"}}
    G_wind_wall{{"北防风墙<br/>wind_wall<br/>(0, -1)"}}
    G_stop_wall{{"尽端防撞墙<br/>stop_wall<br/>(1, -1)"}}
    G_north_fence{{"北东围栏<br/>north_fence<br/>(2, -1)"}}
    G_entry_boundary{{"进场轨西侧挡墙<br/>entry_boundary<br/>(-2, 0)"}}
    G_entry_rail{{"避风入口轨<br/>entry_rail<br/>(-1, 0)"}}
    G_platform{{"避风台<br/>platform<br/>(0, 0)"}}
    G_buffer_end{{"避风终端轨<br/>buffer_end<br/>(1, 0)"}}
    G_yard_corner{{"东侧站坪<br/>yard_corner<br/>(2, 0)"}}
    G_entry_walk{{"避风接收门<br/>entry_walk<br/>(-2, 1)"}}
    G_unload{{"卸车前坪<br/>unload<br/>(-1, 1)"}}
    G_shelter_path{{"诊所步道<br/>shelter_path<br/>(0, 1)"}}
    G_clinic{{"避风诊所<br/>clinic<br/>(1, 1)"}}
    G_retaining_toe{{"诊所东挡墙<br/>retaining_toe<br/>(2, 1)"}}
    G_forecourt{{"接收外院<br/>forecourt<br/>(-2, 2)"}}
    G_water_store{{"后勤水料坪<br/>water_store<br/>(-1, 2)"}}
    G_rest_yard{{"值守休息院<br/>rest_yard<br/>(0, 2)"}}
    G_clinic_back{{"诊所后门路<br/>clinic_back<br/>(1, 2)"}}
    G_south_slope{{"南侧外缘坡<br/>south_slope<br/>(-1, 3)"}}
    G_shelter_exit{{"后院巡检口<br/>shelter_exit<br/>(0, 3)"}}
  end
  G_siding ---|rail| G_rail_inlet
  G_rail_inlet ---|rail| G_switch
  G_switch ---|rail| G_throat
  G_throat ---|rail| G_east_exit
  G_east_exit ---|rail| G_track_west
  G_track_west ---|rail| G_wind_cut
  G_wind_cut ---|rail| G_relay
  G_relay ---|rail| G_track_east
  G_track_east ---|rail| G_refuge_approach
  G_refuge_approach ---|rail| G_entry_rail
  G_entry_rail ---|rail| G_platform
  G_platform ---|rail| G_buffer_end
  G_switch ---|rail| G_loading
  G_loading ---|rail| G_loading_end
  G_perimeter_road ---|road| G_west_gate
  G_west_gate ---|road| G_store_front
  G_store_front ---|road| G_supply_court
  G_supply_court ---|road| G_fuel_pad
  G_fuel_pad ---|road| G_cable_lane
  G_cable_lane ---|road| G_drain_cover
  G_drain_cover ---|road| G_walkway
  G_walkway ---|road| G_yard_foot_east
  G_north_apron ---|road| G_scrap_bay
  G_scrap_bay ---|road| G_control_yard
  G_control_yard ---|road| G_loading_apron
  G_loading_apron ---|road| G_loading
  G_loading_end ---|road| G_east_exit
  G_east_exit ---|road| G_yard_foot_east
  G_north_apron ---|road| G_tower
  G_tower ---|road| G_siding
  G_siding ---|road| G_shed
  G_shed ---|road| G_fuel_pad
  G_perimeter_road ---|road| G_store
  G_store ---|road| G_store_front
  G_store_front ---|road| G_shed
  G_shed ---|road| G_service_yard
  G_service_yard ---|road| G_rail_inlet
  G_tower ---|road| G_control_yard
  G_control_yard ---|road| G_rail_inlet
  G_service_yard ---|road| G_cable_lane
  G_walkway ---|road| G_throat
  G_store ---|road| G_siding
  G_yard_foot_east ---|road| G_path_west
  G_path_west ---|road| G_path_drain
  G_path_drain ---|road| G_path_relay
  G_path_relay ---|road| G_path_east
  G_path_east ---|road| G_path_border
  G_path_border ---|road| G_entry_walk
  G_cinder_west ---|road| G_track_west
  G_track_west ---|road| G_path_west
  G_path_west ---|road| G_wind_cut
  G_wind_cut ---|road| G_path_drain
  G_path_relay ---|road| G_relay
  G_relay ---|road| G_signal_hut
  G_signal_hut ---|road| G_observation_toe
  G_observation_toe ---|road| G_track_east
  G_track_east ---|road| G_path_east
  G_path_east ---|road| G_refuge_approach
  G_refuge_approach ---|road| G_path_border
  G_entry_walk ---|road| G_unload
  G_unload ---|road| G_shelter_path
  G_shelter_path ---|road| G_clinic
  G_clinic ---|road| G_clinic_back
  G_clinic_back ---|road| G_rest_yard
  G_rest_yard ---|road| G_water_store
  G_water_store ---|road| G_forecourt
  G_forecourt ---|road| G_entry_walk
  G_unload ---|road| G_water_store
  G_rest_yard ---|road| G_shelter_path
  G_shelter_path ---|road| G_platform
  G_buffer_end ---|road| G_yard_corner
  G_yard_corner ---|road| G_clinic
  G_entry_rail ---|road| G_unload
  G_unload ---|road| G_platform
  G_rest_yard ---|road| G_shelter_exit
```

## Round 2

一级区块、二级地块、Connection：本轮无新增，全部沿用 Round 1 邻接图。

```mermaid
flowchart LR
  G["沿用 Round 1 Graph；本轮无新增"]
```

## Round 3

一级区块、二级地块、Connection：本轮无新增，沿用既有全图。

```mermaid
flowchart LR
  G["沿用 Round 1 Graph；本轮无新增"]
```

## Round 4

一级区块、二级地块、Connection：本轮无新增；主线闸门的关闭是运行状态变化，不是替换地图。

```mermaid
flowchart LR
  G["沿用 Round 1 Graph；本轮无新增"]
```

## Round 5

一级区块、二级地块、Connection：本轮无新增，主线封闭状态从前轮保留。

```mermaid
flowchart LR
  G["沿用 Round 1 Graph；本轮无新增"]
```
