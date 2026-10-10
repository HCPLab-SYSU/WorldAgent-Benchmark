# Li_002：Graph 拆解

- Graph 根：`flood_levee_graph`；名称：秋汛堤防地图；说明：秋汛管涌抢险的有限地区地图；`asset_path`：`null`
- Initial Graph：三个难度均只包含上述 Graph 根

## Round 1

首轮公开完整有限地区，后续行动只改变 Item 状态，不凭任务进展生成道路。四区连接都是相邻边界出口；同区连接展开为连续地块。尺柱与抛石外坡不可步行，货物装卸和抛投只按注明的接口改变 holder。管制区按人员任务类别和现场管制牌状态决定通行，渠内检修按三台泵实际状态判断，机组运行不封闭渠外岸道。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `levee_line` | `flood_levee_graph` | 堤防线 | 连续堤顶、背水抢险坡及料场河岸 | `1` | `null` | `patrol_post`、`approach_road`、`levee_head`、`levee_mid`、`back_slope`、`seepage_point`、`riverside_path`、`sand_stock`、`stone_yard`、`watch_shed`、`stone_dock`、`gauge_up`、`filter_trench`、`crest_road`、`cofferdam_site`、`repair_seg`、`sod_slope`、`shore_link`、`crest_mid`、`levee_tail`、`loading_water` |
| `river_bend` | `flood_levee_graph` | 河湾水域 | 明确分开的岸上道路、观测台、船舶航道与落石外坡 | `1` | `null` | `bend_gauge`、`stone_barge`、`overflow_ditch`、`gravel_yard`、`peak_gauge`、`barge_leave`、`river_entry`、`river_run`、`west_entry`、`shore_walk`、`bend_observation`、`peak_observation`、`riprap_zone` |
| `village_east` | `flood_levee_graph` | 东岸村 | 住区、井巷、安置医疗与田间旁路 | `1` | `null` | `village_gate`、`east_field`、`shelter_yard`、`clinic_tent`、`well_lane`、`return_lane`、`granary_check`、`village_houses`、`west_lane`、`west_field` |
| `pump_station` | `flood_levee_graph` | 泵站区 | 控制室、泵台及与渠内隔离的岸上巡查道 | `1` | `null` | `pump_pad`、`pump_house`、`drain_gate`、`outfall_channel`、`fuel_dump`、`pump_slip`、`channel_patrol_start`、`channel_patrol_mid`、`channel_patrol_end` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `patrol_post` | `levee_line` | 巡堤哨棚 | 巡堤人值守与队伍待命的哨棚 | `(0, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `approach_road` | `levee_line` | 进场便道 | 抢险队伍与料车进场的便道 | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `levee_head` | `levee_line` | 堤头段 | 堤防的堤头段落 | `(2, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `levee_mid` | `levee_line` | 堤腰段 | 堤防的堤腰段落 | `(3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `back_slope` | `levee_line` | 背水坡脚 | 堤防背水侧的坡脚 | `(3, -1)` | `grass` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `seepage_point` | `levee_line` | 管涌点 | 背水坡脚翻沙冒水的管涌群 | `(3, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `riverside_path` | `levee_line` | 滨河小道 | 沿河通往下游的小道 | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `sand_stock` | `levee_line` | 沙袋堆场 | 沙袋集中堆存的堆场 | `(0, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `stone_yard` | `levee_line` | 石料场 | 石料集中堆存的料场 | `(0, 2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `watch_shed` | `levee_line` | 观测棚 | 水情观测与值班的观测棚 | `(4, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `stone_dock` | `levee_line` | 装石码头 | 石料场的装船岸坎；船只可在码头边系泊，人员不得由此步行入水 | `(0, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `gauge_up` | `levee_line` | 上游水尺岸台 | 可站立读取上游水尺的岸侧平台 | `(4, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `filter_trench` | `levee_line` | 导滤沟口 | 导滤沟通向管涌点的沟口 | `(2, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `bend_gauge` | `river_bend` | 湾口水尺 | 水中尺柱，只能从岸侧观测台读数，不是人行道路 | `(-1, 0)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `stone_barge` | `river_bend` | 卸石驳位 | 卸石驳靠泊水域，只允许船舶航行；通过装卸边搬运货物 | `(0, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `overflow_ditch` | `river_bend` | 导流沟口 | 岸侧导流沟施工口，人员在岸上作业，不站进河水 | `(1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `gravel_yard` | `river_bend` | 砾料场 | 湾滩上的砾料堆存场 | `(0, -1)` | `ground` | `["mudflat", "no_heavy_vehicle"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `village_gate` | `village_east` | 村口 | 东岸村的村口 | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `east_field` | `village_east` | 村东田 | 村东侧的田地 | `(1, 0)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `shelter_yard` | `village_east` | 安置院 | 村民转移安置的安置院 | `(0, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `clinic_tent` | `village_east` | 医疗棚 | 安置点旁的医疗棚 | `(1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/clinic.json` |
| `well_lane` | `village_east` | 井台巷 | 村内水井所在的巷道 | `(2, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `crest_road` | `levee_line` | 堤顶道 | 堤防顶部的抢险道路 | `(4, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `cofferdam_site` | `levee_line` | 围井桩位 | 管涌点围井的桩位 | `(2, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `pump_pad` | `pump_station` | 泵机基座 | 泵机安装的基座 | `(0, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `pump_house` | `pump_station` | 泵房 | 泵站的泵房 | `(1, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `drain_gate` | `pump_station` | 排水闸 | 排水闸岸侧操作平台 | `(0, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `outfall_channel` | `pump_station` | 出水渠 | 渠内检修水槽；任一机组运行时严禁人员进入或作业 | `(0, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `fuel_dump` | `pump_station` | 油料棚 | 泵站燃油存放的油料棚 | `(1, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `peak_gauge` | `river_bend` | 洪峰水尺 | 观测洪峰位的水尺 | `(2, 0)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `repair_seg` | `levee_line` | 修复堤段 | 既有堤顶修复工段，原先可通行但尚未整平 | `(5, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `sod_slope` | `levee_line` | 植草护坡 | 既有待植草背水坡，不表示提前完成植草 | `(5, -1)` | `grass` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `return_lane` | `village_east` | 返家村道 | 村民返家通行村道 | `(-1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `granary_check` | `village_east` | 粮仓查验点 | 返家后查验粮仓的点 | `(2, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `pump_slip` | `pump_station` | 泵机撤场滑道 | 泵台外侧陆上检修滑道，不是出水渠 | `(1, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `barge_leave` | `river_bend` | 空驳回程泊位 | 空船停泊水域，只允许船舶航行 | `(1, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `shore_link` | `levee_line` | 料场滨河连接段 | 普通连续通行地块 | `(1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `crest_mid` | `levee_line` | 堤顶连续中段 | 普通连续通行地块 | `(3, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `levee_tail` | `levee_line` | 堤尾巡查段 | 完整堤线最东巡查段 | `(6, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `loading_water` | `levee_line` | 装石码头外水面 | 仅船舶可通行的装船水域 | `(0, 4)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `river_entry` | `river_bend` | 河湾入航水面 | 与装石码头外水面相接的区域边界，只允许船舶 | `(-1, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `river_run` | `river_bend` | 河湾中航水面 | 驳位与回程泊位间连续航段，只允许船舶 | `(1, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `west_entry` | `river_bend` | 西岸区界 | 与滨河小道相接的陆路边界 | `(-3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `shore_walk` | `river_bend` | 西岸连续步道 | 普通连续通行地块 | `(-2, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `bend_observation` | `river_bend` | 湾口水尺岸台 | 可在岸上读取旁侧湾口水尺 | `(-1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `peak_observation` | `river_bend` | 洪峰水尺岸台 | 可在岸上读取旁侧洪峰水尺 | `(2, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `riprap_zone` | `river_bend` | 外坡抛石落区 | 石料从相邻砾料岸坪抛入的外坡区域，禁止人员步行进入 | `(1, -2)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `village_houses` | `village_east` | 东岸村户区 | 176 人村民群体最初所在的家户区域 | `(2, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `west_lane` | `village_east` | 村西巷 | 普通连续通行地块 | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `west_field` | `village_east` | 村西田 | 普通村西耕地，非任务捷径 | `(-2, 1)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `channel_patrol_start` | `pump_station` | 渠外岸道起点 | 位于渠外，机组运行期间可正常巡查 | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `channel_patrol_mid` | `pump_station` | 渠外岸道中段 | 与渠水隔离的连续岸上道路 | `(-1, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `channel_patrol_end` | `pump_station` | 渠外岸道末端 | 渠外岸道巡查终点 | `(-1, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `patrol_post__approach_road` | `patrol_post` | `approach_road` | `path` | 巡堤哨棚至进场便道 | 哨棚接进场路 | `[]` | `true / true` |
| `approach_road__levee_head` | `approach_road` | `levee_head` | `path` | 进场便道至堤头段 | 进场路抵堤头 | `[]` | `true / true` |
| `levee_head__levee_mid` | `levee_head` | `levee_mid` | `path` | 堤头段至堤腰段 | 堤顶连续步道 | `[]` | `true / true` |
| `levee_mid__watch_shed` | `levee_mid` | `watch_shed` | `path` | 堤腰段至观测棚 | 堤顶连续步道 | `[]` | `true / true` |
| `watch_shed__repair_seg` | `watch_shed` | `repair_seg` | `path` | 观测棚至修复堤段 | 沿堤顶到修复工段 | `[]` | `true / true` |
| `repair_seg__levee_tail` | `repair_seg` | `levee_tail` | `path` | 修复堤段至堤尾巡查段 | 沿堤顶到堤尾 | `[]` | `true / true` |
| `repair_seg__sod_slope` | `repair_seg` | `sod_slope` | `path` | 修复堤段至植草护坡 | 修复段下草坡 | `[]` | `true / true` |
| `sod_slope__gauge_up` | `sod_slope` | `gauge_up` | `path` | 植草护坡至上游水尺岸台 | 草坡接水尺岸台 | `[]` | `true / true` |
| `gauge_up__back_slope` | `gauge_up` | `back_slope` | `path` | 上游水尺岸台至背水坡脚 | 上游岸台接背水坡 | `[]` | `true / true` |
| `watch_shed__gauge_up` | `watch_shed` | `gauge_up` | `path` | 观测棚至上游水尺岸台 | 更棚到读尺岸台 | `[]` | `true / true` |
| `levee_mid__back_slope` | `levee_mid` | `back_slope` | `path` | 堤腰段至背水坡脚 | 坡脚入口；管制生效时仅抢险、医疗和经核实转移人员可过 | `[]` | `true / true` |
| `back_slope__seepage_point` | `back_slope` | `seepage_point` | `path` | 背水坡脚至管涌点 | 管涌现场入口；管制生效时仅抢险、医疗和经核实转移人员可过 | `[]` | `true / true` |
| `back_slope__filter_trench` | `back_slope` | `filter_trench` | `path` | 背水坡脚至导滤沟口 | 背坡接滤沟口 | `[]` | `true / true` |
| `filter_trench__cofferdam_site` | `filter_trench` | `cofferdam_site` | `path` | 导滤沟口至围井桩位 | 滤沟口接围井桩位 | `[]` | `true / true` |
| `cofferdam_site__seepage_point` | `cofferdam_site` | `seepage_point` | `path` | 围井桩位至管涌点 | 围井桩位接管涌点 | `[]` | `true / true` |
| `patrol_post__sand_stock` | `patrol_post` | `sand_stock` | `path` | 巡堤哨棚至沙袋堆场 | 哨棚到料场 | `[]` | `true / true` |
| `sand_stock__stone_yard` | `sand_stock` | `stone_yard` | `path` | 沙袋堆场至石料场 | 相邻料场 | `[]` | `true / true` |
| `stone_yard__stone_dock` | `stone_yard` | `stone_dock` | `path` | 石料场至装石码头 | 料场通装船岸坎 | `[]` | `true / true` |
| `sand_stock__shore_link` | `sand_stock` | `shore_link` | `path` | 沙袋堆场至料场滨河连接段 | 料场接滨河支路 | `[]` | `true / true` |
| `shore_link__riverside_path` | `shore_link` | `riverside_path` | `path` | 料场滨河连接段至滨河小道 | 滨河支路连续 | `[]` | `true / true` |
| `riverside_path__levee_head` | `riverside_path` | `levee_head` | `path` | 滨河小道至堤头段 | 河岸路上堤头 | `[]` | `true / true` |
| `riverside_path__crest_mid` | `riverside_path` | `crest_mid` | `path` | 滨河小道至堤顶连续中段 | 堤顶道路西段 | `[]` | `true / true` |
| `crest_mid__crest_road` | `crest_mid` | `crest_road` | `path` | 堤顶连续中段至堤顶道 | 堤顶道路东段 | `[]` | `true / true` |
| `crest_road__watch_shed` | `crest_road` | `watch_shed` | `path` | 堤顶道至观测棚 | 堤顶路接更棚 | `[]` | `true / true` |
| `crest_road__repair_seg` | `crest_road` | `repair_seg` | `path` | 堤顶道至修复堤段 | 堤顶路接修复段 | `[]` | `true / true` |
| `riverside_path__west_entry` | `riverside_path` | `west_entry` | `path` | 滨河小道至西岸区界 | 相邻区界：滨河小道东端接河湾西岸 | `[]` | `true / true` |
| `west_entry__shore_walk` | `west_entry` | `shore_walk` | `path` | 西岸区界至西岸连续步道 | 西岸连续道路 | `[]` | `true / true` |
| `shore_walk__bend_observation` | `shore_walk` | `bend_observation` | `path` | 西岸连续步道至湾口水尺岸台 | 西岸步道接观测台 | `[]` | `true / true` |
| `bend_observation__gravel_yard` | `bend_observation` | `gravel_yard` | `path` | 湾口水尺岸台至砾料场 | 岸台接砾料施工坪 | `[]` | `true / true` |
| `gravel_yard__overflow_ditch` | `gravel_yard` | `overflow_ditch` | `path` | 砾料场至导流沟口 | 岸坪接导流沟口 | `[]` | `true / true` |
| `overflow_ditch__peak_observation` | `overflow_ditch` | `peak_observation` | `path` | 导流沟口至洪峰水尺岸台 | 沟口外侧陆路接洪峰岸台 | `[]` | `true / true` |
| `gravel_yard__village_gate` | `gravel_yard` | `village_gate` | `path` | 砾料场至村口 | 相邻区界：砾料坪东端接村口 | `[]` | `true / true` |
| `village_gate__east_field` | `village_gate` | `east_field` | `path` | 村口至村东田 | 村内东西通路 | `[]` | `true / true` |
| `east_field__well_lane` | `east_field` | `well_lane` | `path` | 村东田至井台巷 | 田边路至水井 | `[]` | `true / true` |
| `well_lane__village_houses` | `well_lane` | `village_houses` | `path` | 井台巷至东岸村户区 | 村户区入口；村道管制时仅任务人员及凭册转移/返家村民可过 | `[]` | `true / true` |
| `clinic_tent__village_houses` | `clinic_tent` | `village_houses` | `path` | 医疗棚至东岸村户区 | 住区南侧入口；村道管制时仅任务人员及凭册转移/返家村民可过 | `[]` | `true / true` |
| `village_gate__shelter_yard` | `village_gate` | `shelter_yard` | `path` | 村口至安置院 | 村口进入安置院 | `[]` | `true / true` |
| `shelter_yard__clinic_tent` | `shelter_yard` | `clinic_tent` | `path` | 安置院至医疗棚 | 院外医疗棚 | `[]` | `true / true` |
| `east_field__granary_check` | `east_field` | `granary_check` | `path` | 村东田至粮仓查验点 | 田边仓廒支路 | `[]` | `true / true` |
| `granary_check__well_lane` | `granary_check` | `well_lane` | `path` | 粮仓查验点至井台巷 | 仓廒接井台 | `[]` | `true / true` |
| `village_gate__west_lane` | `village_gate` | `west_lane` | `path` | 村口至村西巷 | 村西巷口 | `[]` | `true / true` |
| `west_lane__return_lane` | `west_lane` | `return_lane` | `path` | 村西巷至返家村道 | 西巷接返家旁路 | `[]` | `true / true` |
| `return_lane__shelter_yard` | `return_lane` | `shelter_yard` | `path` | 返家村道至安置院 | 西侧安置院入口 | `[]` | `true / true` |
| `return_lane__west_field` | `return_lane` | `west_field` | `path` | 返家村道至村西田 | 村道边普通耕地 | `[]` | `true / true` |
| `riverside_path__pump_house` | `riverside_path` | `pump_house` | `path` | 滨河小道至泵房 | 相邻区界：滨河小道旁泵站入口 | `[]` | `true / true` |
| `pump_house__pump_pad` | `pump_house` | `pump_pad` | `path` | 泵房至泵机基座 | 控制室接泵台 | `[]` | `true / true` |
| `pump_house__fuel_dump` | `pump_house` | `fuel_dump` | `path` | 泵房至油料棚 | 泵房接油料棚 | `[]` | `true / true` |
| `fuel_dump__drain_gate` | `fuel_dump` | `drain_gate` | `path` | 油料棚至排水闸 | 油棚外到闸岸台 | `[]` | `true / true` |
| `pump_pad__drain_gate` | `pump_pad` | `drain_gate` | `path` | 泵机基座至排水闸 | 泵台到闸岸台 | `[]` | `true / true` |
| `pump_pad__pump_slip` | `pump_pad` | `pump_slip` | `path` | 泵机基座至泵机撤场滑道 | 检修滑道接泵台 | `[]` | `true / true` |
| `pump_pad__channel_patrol_start` | `pump_pad` | `channel_patrol_start` | `path` | 泵机基座至渠外岸道起点 | 泵台到渠外岸道起点 | `[]` | `true / true` |
| `channel_patrol_start__channel_patrol_mid` | `channel_patrol_start` | `channel_patrol_mid` | `path` | 渠外岸道起点至渠外岸道中段 | 仅岸上巡查道 | `[]` | `true / true` |
| `channel_patrol_mid__channel_patrol_end` | `channel_patrol_mid` | `channel_patrol_end` | `path` | 渠外岸道中段至渠外岸道末端 | 仅岸上巡查道 | `[]` | `true / true` |
| `pump_pad__outfall_channel` | `pump_pad` | `outfall_channel` | `path` | 泵机基座至出水渠 | 渠内检修入口；三机全部停机才允许人员下渠 | `[]` | `true / true` |
| `stone_dock__loading_water` | `stone_dock` | `loading_water` | `path` | 装石码头至装石码头外水面 | 码头泊船进出水面；不允许人员沿此边步行 | `["boat_only"]` | `true / true` |
| `loading_water__river_entry` | `loading_water` | `river_entry` | `path` | 装石码头外水面至河湾入航水面 | 相邻区界：装石码头外水面接河湾入口 | `["boat_only"]` | `true / true` |
| `river_entry__stone_barge` | `river_entry` | `stone_barge` | `path` | 河湾入航水面至卸石驳位 | 连续水路到卸石驳位 | `["boat_only"]` | `true / true` |
| `stone_barge__river_run` | `stone_barge` | `river_run` | `path` | 卸石驳位至河湾中航水面 | 连续中航水路 | `["boat_only"]` | `true / true` |
| `river_run__barge_leave` | `river_run` | `barge_leave` | `path` | 河湾中航水面至空驳回程泊位 | 中航水路到空驳泊区 | `["boat_only"]` | `true / true` |
| `stone_barge__gravel_yard` | `stone_barge` | `gravel_yard` | `path` | 卸石驳位至砾料场 | 专用装卸接口：只允许把船载货物卸到岸坪；不是人行捷径 | `["cargo_transfer_only"]` | `true / true` |
| `gravel_yard__riprap_zone` | `gravel_yard` | `riprap_zone` | `path` | 砾料场至外坡抛石落区 | 只允许把石料从岸坪抛到外坡，不允许人物通行 | `["material_placement_only"]` | `true / true` |

```mermaid
flowchart LR
  subgraph levee_line["堤防线"]
    G_patrol_post["巡堤哨棚<br/>patrol_post<br/>(0, 0)"]
    G_approach_road["进场便道<br/>approach_road<br/>(1, 0)"]
    G_levee_head["堤头段<br/>levee_head<br/>(2, 0)"]
    G_levee_mid["堤腰段<br/>levee_mid<br/>(3, 0)"]
    G_back_slope["背水坡脚<br/>back_slope<br/>(3, -1)"]
    G_seepage_point["管涌点<br/>seepage_point<br/>(3, -2)"]
    G_riverside_path["滨河小道<br/>riverside_path<br/>(2, 1)"]
    G_sand_stock["沙袋堆场<br/>sand_stock<br/>(0, 1)"]
    G_stone_yard["石料场<br/>stone_yard<br/>(0, 2)"]
    G_watch_shed["观测棚<br/>watch_shed<br/>(4, 0)"]
    G_stone_dock["装石码头<br/>stone_dock<br/>(0, 3)"]
    G_gauge_up["上游水尺岸台<br/>gauge_up<br/>(4, -1)"]
    G_filter_trench["导滤沟口<br/>filter_trench<br/>(2, -1)"]
    G_crest_road["堤顶道<br/>crest_road<br/>(4, 1)"]
    G_cofferdam_site["围井桩位<br/>cofferdam_site<br/>(2, -2)"]
    G_repair_seg["修复堤段<br/>repair_seg<br/>(5, 0)"]
    G_sod_slope["植草护坡<br/>sod_slope<br/>(5, -1)"]
    G_shore_link["料场滨河连接段<br/>shore_link<br/>(1, 1)"]
    G_crest_mid["堤顶连续中段<br/>crest_mid<br/>(3, 1)"]
    G_levee_tail["堤尾巡查段<br/>levee_tail<br/>(6, 0)"]
    G_loading_water["装石码头外水面<br/>loading_water<br/>(0, 4)"]
  end
  subgraph river_bend["河湾水域"]
    G_bend_gauge["湾口水尺<br/>bend_gauge<br/>(-1, 0)"]
    G_stone_barge["卸石驳位<br/>stone_barge<br/>(0, 0)"]
    G_overflow_ditch["导流沟口<br/>overflow_ditch<br/>(1, -1)"]
    G_gravel_yard["砾料场<br/>gravel_yard<br/>(0, -1)"]
    G_peak_gauge["洪峰水尺<br/>peak_gauge<br/>(2, 0)"]
    G_barge_leave["空驳回程泊位<br/>barge_leave<br/>(1, 1)"]
    G_river_entry["河湾入航水面<br/>river_entry<br/>(-1, 1)"]
    G_river_run["河湾中航水面<br/>river_run<br/>(1, 0)"]
    G_west_entry["西岸区界<br/>west_entry<br/>(-3, -1)"]
    G_shore_walk["西岸连续步道<br/>shore_walk<br/>(-2, -1)"]
    G_bend_observation["湾口水尺岸台<br/>bend_observation<br/>(-1, -1)"]
    G_peak_observation["洪峰水尺岸台<br/>peak_observation<br/>(2, -1)"]
    G_riprap_zone["外坡抛石落区<br/>riprap_zone<br/>(1, -2)"]
  end
  subgraph village_east["东岸村"]
    G_village_gate["村口<br/>village_gate<br/>(0, 0)"]
    G_east_field["村东田<br/>east_field<br/>(1, 0)"]
    G_shelter_yard["安置院<br/>shelter_yard<br/>(0, 1)"]
    G_clinic_tent["医疗棚<br/>clinic_tent<br/>(1, 1)"]
    G_well_lane["井台巷<br/>well_lane<br/>(2, 0)"]
    G_return_lane["返家村道<br/>return_lane<br/>(-1, 1)"]
    G_granary_check["粮仓查验点<br/>granary_check<br/>(2, -1)"]
    G_village_houses["东岸村户区<br/>village_houses<br/>(2, 1)"]
    G_west_lane["村西巷<br/>west_lane<br/>(-1, 0)"]
    G_west_field["村西田<br/>west_field<br/>(-2, 1)"]
  end
  subgraph pump_station["泵站区"]
    G_pump_pad["泵机基座<br/>pump_pad<br/>(0, 0)"]
    G_pump_house["泵房<br/>pump_house<br/>(1, 0)"]
    G_drain_gate["排水闸<br/>drain_gate<br/>(0, 1)"]
    G_outfall_channel["出水渠<br/>outfall_channel<br/>(0, -1)"]
    G_fuel_dump["油料棚<br/>fuel_dump<br/>(1, 1)"]
    G_pump_slip["泵机撤场滑道<br/>pump_slip<br/>(1, -1)"]
    G_channel_patrol_start["渠外岸道起点<br/>channel_patrol_start<br/>(-1, 0)"]
    G_channel_patrol_mid["渠外岸道中段<br/>channel_patrol_mid<br/>(-1, -1)"]
    G_channel_patrol_end["渠外岸道末端<br/>channel_patrol_end<br/>(-1, -2)"]
  end
  G_patrol_post --- G_approach_road
  G_approach_road --- G_levee_head
  G_levee_head --- G_levee_mid
  G_levee_mid --- G_watch_shed
  G_watch_shed --- G_repair_seg
  G_repair_seg --- G_levee_tail
  G_repair_seg --- G_sod_slope
  G_sod_slope --- G_gauge_up
  G_gauge_up --- G_back_slope
  G_watch_shed --- G_gauge_up
  G_levee_mid --- G_back_slope
  G_back_slope --- G_seepage_point
  G_back_slope --- G_filter_trench
  G_filter_trench --- G_cofferdam_site
  G_cofferdam_site --- G_seepage_point
  G_patrol_post --- G_sand_stock
  G_sand_stock --- G_stone_yard
  G_stone_yard --- G_stone_dock
  G_sand_stock --- G_shore_link
  G_shore_link --- G_riverside_path
  G_riverside_path --- G_levee_head
  G_riverside_path --- G_crest_mid
  G_crest_mid --- G_crest_road
  G_crest_road --- G_watch_shed
  G_crest_road --- G_repair_seg
  G_riverside_path --- G_west_entry
  G_west_entry --- G_shore_walk
  G_shore_walk --- G_bend_observation
  G_bend_observation --- G_gravel_yard
  G_gravel_yard --- G_overflow_ditch
  G_overflow_ditch --- G_peak_observation
  G_gravel_yard --- G_village_gate
  G_village_gate --- G_east_field
  G_east_field --- G_well_lane
  G_well_lane --- G_village_houses
  G_clinic_tent --- G_village_houses
  G_village_gate --- G_shelter_yard
  G_shelter_yard --- G_clinic_tent
  G_east_field --- G_granary_check
  G_granary_check --- G_well_lane
  G_village_gate --- G_west_lane
  G_west_lane --- G_return_lane
  G_return_lane --- G_shelter_yard
  G_return_lane --- G_west_field
  G_riverside_path --- G_pump_house
  G_pump_house --- G_pump_pad
  G_pump_house --- G_fuel_dump
  G_fuel_dump --- G_drain_gate
  G_pump_pad --- G_drain_gate
  G_pump_pad --- G_pump_slip
  G_pump_pad --- G_channel_patrol_start
  G_channel_patrol_start --- G_channel_patrol_mid
  G_channel_patrol_mid --- G_channel_patrol_end
  G_pump_pad --- G_outfall_channel
  G_stone_dock --- G_loading_water
  G_loading_water --- G_river_entry
  G_river_entry --- G_stone_barge
  G_stone_barge --- G_river_run
  G_river_run --- G_barge_leave
  G_stone_barge --- G_gravel_yard
  G_gravel_yard --- G_riprap_zone
```

## Round 2

本轮不新增 Graph，沿用完整地图；新工程名称并不代表新增道路。

## Round 3

本轮不新增 Graph，沿用完整地图；新工程名称并不代表新增道路。

## Round 4

本轮不新增 Graph，沿用完整地图；新工程名称并不代表新增道路。
