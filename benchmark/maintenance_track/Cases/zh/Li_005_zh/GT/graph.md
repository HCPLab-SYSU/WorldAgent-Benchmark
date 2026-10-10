# Li_005：Graph 拆解

- Graph 根：`siege_city_graph`；名称：残城攻防地图；说明：有限营区、壕墙、内城及水门内外；`asset_path`：`null`
- 三难度 Initial 仅相同空根；全域在 Round 1 给出，后续不凭任务新增捷径。每个地块和连接均公开，未列连接的相邻格不自动可走。

## Round 1

营区后勤、城外壕桥、北门陆路、独立内城仓库与居民院落、外河水门均为完整有限区域。城外到内城只有北门或水门的受限入口；射书视线不是步行捷径。陆上观闸哨沿岸道到高台，不走船用河道。普通通道在轴坐标上逐格连续，边界墙体、深水与陡坡不可进入。每Step每直接主体最多一边，holder后代随行。固定设施的工位与其身份所在地相同；仅明说的壕外架桥、冲车道撞相邻门、梯位攻墙、街垒外拆垒、闸下攻击允许在对应外侧工位作用邻近目标。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `siege_region` | `siege_city_graph` | 残城有限攻防区 | 完整营区、内外城、仓储、民居、水陆道路和不可进入边界 | `1` | `null` | `main_camp`、`camp_lane`、`camp_gate`、`approach_road`、`parley_field`、`moat_outer`、`moat_bridge`、`moat_inner`、`ram_lane`、`north_gate_outer`、`north_gate_pass`、`gate_yard`、`first_street_west`、`first_street_mid`、`first_street_end`、`official_lane`、`prefect_gate`、`staff_desk`、`camp_granary`、`supply_entry`、`infirmary`、`east_camp`、`west_camp`、`ladder_shop`、`ram_shop`、`workshop_yard`、`wood_yard`、`trebuchet_position`、`spy_post`、`camp_pasture`、`north_bypass`、`homeward_gather`、`north_road_out`、`ladder_a`、`ladder_b`、`ladder_c`、`shield_line`、`wall_parapet`、`wall_stair`、`arrow_store`、`notice_wall`、`city_granary`、`grain_shed`、`treasury_front`、`treasury_inside`、`mustering_court`、`guard_barracks`、`lane_a`、`home_a`、`lane_b`、`home_b`、`barricade_view`、`barricade_corner`、`back_lane`、`shore_path`、`watch_path`、`watchtower_sluce`、`boat_berth`、`boat_slip`、`outer_river_west`、`outer_river_mid`、`water_gate_outer`、`water_gate_inner`、`inner_canal`、`canal_stair`、`retreat_bay`、`retreat_reach`、`north_wall`、`west_wall`、`city_north_boundary`、`city_south_boundary`、`deep_water`、`camp_cliff` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `main_camp` | `siege_region` | 中军大营 | 中军大营；有限地图中的实际地块 | `(-8, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `camp_lane` | `siege_region` | 中军营道 | 中军营道；有限地图中的实际地块 | `(-7, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `camp_gate` | `siege_region` | 戒严营门 | 戒严营门；有限地图中的实际地块 | `(-6, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `approach_road` | `siege_region` | 阵前进军道 | 阵前进军道；有限地图中的实际地块 | `(-5, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `parley_field` | `siege_region` | 阵前交涉射书位 | 阵前交涉射书位；有限地图中的实际地块 | `(-4, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `moat_outer` | `siege_region` | 外壕外侧备料工位 | 外壕外侧备料工位；有限地图中的实际地块 | `(-3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `moat_bridge` | `siege_region` | 壕桥跨壕段 | 壕桥跨壕段；有限地图中的实际地块 | `(-2, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `moat_inner` | `siege_region` | 外壕城侧道路 | 外壕城侧道路；有限地图中的实际地块 | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `ram_lane` | `siege_region` | 冲车道及撞击工位 | 冲车道及撞击工位；有限地图中的实际地块 | `(0, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_gate_outer` | `siege_region` | 北门外门扇破口工位 | 北门外门扇破口工位；有限地图中的实际地块 | `(1, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `north_gate_pass` | `siege_region` | 北门门道 | 北门门道；有限地图中的实际地块 | `(2, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `gate_yard` | `siege_region` | 瓮城巷口 | 瓮城巷口；有限地图中的实际地块 | `(3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `first_street_west` | `siege_region` | 头街西段 | 头街西段；有限地图中的实际地块 | `(4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `first_street_mid` | `siege_region` | 头街中段 | 头街中段；有限地图中的实际地块 | `(5, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `first_street_end` | `siege_region` | 头街末段 | 头街末段；有限地图中的实际地块 | `(6, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `official_lane` | `siege_region` | 府衙前街 | 府衙前街；有限地图中的实际地块 | `(7, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `prefect_gate` | `siege_region` | 府衙门前 | 府衙门前；有限地图中的实际地块 | `(8, 0)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `staff_desk` | `siege_region` | 军中文书案 | 军中文书案；有限地图中的实际地块 | `(-8, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `camp_granary` | `siege_region` | 营粮仓 | 营粮仓；有限地图中的实际地块 | `(-9, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `supply_entry` | `siege_region` | 粮草补给入口 | 粮草补给入口；有限地图中的实际地块 | `(-10, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `infirmary` | `siege_region` | 后方伤兵营 | 后方伤兵营；有限地图中的实际地块 | `(-8, -1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `east_camp` | `siege_region` | 东营营盘 | 东营营盘；有限地图中的实际地块 | `(-7, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `west_camp` | `siege_region` | 西营营盘 | 西营营盘；有限地图中的实际地块 | `(-9, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ladder_shop` | `siege_region` | 独立造梯坊 | 独立造梯坊；有限地图中的实际地块 | `(-7, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `ram_shop` | `siege_region` | 独立造车坊 | 独立造车坊；有限地图中的实际地块 | `(-6, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `workshop_yard` | `siege_region` | 工坊外料道 | 工坊外料道；有限地图中的实际地块 | `(-5, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `wood_yard` | `siege_region` | 桥料木场 | 桥料木场；有限地图中的实际地块 | `(-4, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `trebuchet_position` | `siege_region` | 投石机部署位 | 投石机部署位；有限地图中的实际地块 | `(-3, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `spy_post` | `siege_region` | 城外哨探位 | 城外哨探位；有限地图中的实际地块 | `(-4, -1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `camp_pasture` | `siege_region` | 营后牧地 | 营后牧地；有限地图中的实际地块 | `(-9, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_bypass` | `siege_region` | 城外北侧驿道 | 城外北侧驿道；有限地图中的实际地块 | `(-5, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `homeward_gather` | `siege_region` | 愿归集合处 | 愿归集合处；有限地图中的实际地块 | `(-6, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_road_out` | `siege_region` | 班师北路出口 | 班师北路出口；有限地图中的实际地块 | `(-6, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `ladder_a` | `siege_region` | 北门一号梯位 | 北门一号梯位；有限地图中的实际地块 | `(0, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ladder_b` | `siege_region` | 北门二号梯位 | 北门二号梯位；有限地图中的实际地块 | `(1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ladder_c` | `siege_region` | 北门三号梯位 | 北门三号梯位；有限地图中的实际地块 | `(0, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `shield_line` | `siege_region` | 外壕城侧盾阵 | 外壕城侧盾阵；有限地图中的实际地块 | `(-1, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `wall_parapet` | `siege_region` | 城头接书及守御位 | 城头接书及守御位；有限地图中的实际地块 | `(1, 1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `wall_stair` | `siege_region` | 内侧登城阶 | 内侧登城阶；有限地图中的实际地块 | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `arrow_store` | `siege_region` | 独立内城箭库 | 独立内城箭库；有限地图中的实际地块 | `(2, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `notice_wall` | `siege_region` | 城中告示墙 | 城中告示墙；有限地图中的实际地块 | `(5, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `city_granary` | `siege_region` | 独立城粮仓 | 独立城粮仓；有限地图中的实际地块 | `(6, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `grain_shed` | `siege_region` | 城内平粜粮棚 | 城内平粜粮棚；有限地图中的实际地块 | `(5, 2)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `treasury_front` | `siege_region` | 府库门前封验工位 | 府库门前封验工位；有限地图中的实际地块 | `(7, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `treasury_inside` | `siege_region` | 府库内库藏 | 府库内库藏；有限地图中的实际地块 | `(7, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `mustering_court` | `siege_region` | 校场及城防交接台 | 校场及城防交接台；有限地图中的实际地块 | `(8, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `guard_barracks` | `siege_region` | 接防营房 | 接防营房；有限地图中的实际地块 | `(8, 2)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `lane_a` | `siege_region` | 甲巷院外公共入口 | 甲巷院外公共入口；有限地图中的实际地块 | `(6, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `home_a` | `siege_region` | 甲居民院内 | 甲居民院内；有限地图中的实际地块 | `(6, -2)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `lane_b` | `siege_region` | 乙巷院外公共入口 | 乙巷院外公共入口；有限地图中的实际地块 | `(7, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `home_b` | `siege_region` | 乙居民院内 | 乙居民院内；有限地图中的实际地块 | `(7, -2)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `barricade_view` | `siege_region` | 街垒外观察与拆破工位 | 街垒外观察与拆破工位；有限地图中的实际地块 | `(4, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `barricade_corner` | `siege_region` | 街垒占据支巷 | 街垒占据支巷；有限地图中的实际地块 | `(4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `back_lane` | `siege_region` | 拒降残敌后巷 | 拒降残敌后巷；有限地图中的实际地块 | `(4, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `shore_path` | `siege_region` | 坞外陆上岸道 | 坞外陆上岸道；有限地图中的实际地块 | `(-4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `watch_path` | `siege_region` | 观闸登台路 | 观闸登台路；有限地图中的实际地块 | `(-3, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `watchtower_sluce` | `siege_region` | 陆上观闸高台 | 陆上观闸高台；有限地图中的实际地块 | `(-2, 2)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `boat_berth` | `siege_region` | 八船外泊位 | 八船外泊位；有限地图中的实际地块 | `(-5, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `boat_slip` | `siege_region` | 船坞水泊及弃火把岸 | 船坞水泊及弃火把岸；有限地图中的实际地块 | `(-4, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `outer_river_west` | `siege_region` | 外河西航段 | 外河西航段；有限地图中的实际地块 | `(-3, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `outer_river_mid` | `siege_region` | 外河中航段 | 外河中航段；有限地图中的实际地块 | `(-2, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `water_gate_outer` | `siege_region` | 水门外侧闸下 | 水门外侧闸下；有限地图中的实际地块 | `(-1, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `water_gate_inner` | `siege_region` | 水门内侧城渠 | 水门内侧城渠；有限地图中的实际地块 | `(0, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `inner_canal` | `siege_region` | 内城水渠沿岸 | 内城水渠沿岸；有限地图中的实际地块 | `(1, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `canal_stair` | `siege_region` | 内城渠岸阶 | 内城渠岸阶；有限地图中的实际地块 | `(2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `retreat_bay` | `siege_region` | 外侧回撤湾 | 外侧回撤湾；有限地图中的实际地块 | `(-1, 4)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `retreat_reach` | `siege_region` | 外侧回航段 | 外侧回航段；有限地图中的实际地块 | `(-2, 4)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `north_wall` | `siege_region` | 北城墙不可穿 | 北城墙不可穿；有限地图中的实际地块 | `(2, -1)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `west_wall` | `siege_region` | 水陆两门之间城墙 | 水陆两门之间城墙；有限地图中的实际地块 | `(0, 2)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `city_north_boundary` | `siege_region` | 内城北围墙 | 内城北围墙；有限地图中的实际地块 | `(8, -1)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `city_south_boundary` | `siege_region` | 内城南界 | 内城南界；有限地图中的实际地块 | `(6, 3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `deep_water` | `siege_region` | 外河深水边界 | 外河深水边界；有限地图中的实际地块 | `(-3, 4)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `camp_cliff` | `siege_region` | 大营北陡坡 | 大营北陡坡；有限地图中的实际地块 | `(-8, -2)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `main_camp__camp_lane` | `main_camp` | `camp_lane` | `road` | 中军大营至中军营道 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `camp_lane__camp_gate` | `camp_lane` | `camp_gate` | `road` | 中军营道至戒严营门 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `camp_gate__approach_road` | `camp_gate` | `approach_road` | `road` | 戒严营门至阵前进军道 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `approach_road__parley_field` | `approach_road` | `parley_field` | `road` | 阵前进军道至阵前交涉射书位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `parley_field__moat_outer` | `parley_field` | `moat_outer` | `road` | 阵前交涉射书位至外壕外侧备料工位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `moat_bridge__moat_inner` | `moat_bridge` | `moat_inner` | `road` | 壕桥跨壕段至外壕城侧道路 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `moat_inner__ram_lane` | `moat_inner` | `ram_lane` | `road` | 外壕城侧道路至冲车道及撞击工位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `ram_lane__north_gate_outer` | `ram_lane` | `north_gate_outer` | `road` | 冲车道及撞击工位至北门外门扇破口工位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `north_gate_pass__gate_yard` | `north_gate_pass` | `gate_yard` | `road` | 北门门道至瓮城巷口 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `gate_yard__first_street_west` | `gate_yard` | `first_street_west` | `road` | 瓮城巷口至头街西段 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `first_street_west__first_street_mid` | `first_street_west` | `first_street_mid` | `road` | 头街西段至头街中段 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `first_street_mid__first_street_end` | `first_street_mid` | `first_street_end` | `road` | 头街中段至头街末段 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `first_street_end__official_lane` | `first_street_end` | `official_lane` | `road` | 头街末段至府衙前街 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `official_lane__prefect_gate` | `official_lane` | `prefect_gate` | `road` | 府衙前街至府衙门前 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `prefect_gate__mustering_court` | `prefect_gate` | `mustering_court` | `road` | 府衙门前至校场及城防交接台 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `mustering_court__guard_barracks` | `mustering_court` | `guard_barracks` | `road` | 校场及城防交接台至接防营房 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `supply_entry__camp_granary` | `supply_entry` | `camp_granary` | `road` | 粮草补给入口至营粮仓 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `camp_granary__staff_desk` | `camp_granary` | `staff_desk` | `road` | 营粮仓至军中文书案 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `staff_desk__ladder_shop` | `staff_desk` | `ladder_shop` | `road` | 军中文书案至独立造梯坊 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `ladder_shop__ram_shop` | `ladder_shop` | `ram_shop` | `road` | 独立造梯坊至独立造车坊 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `ram_shop__workshop_yard` | `ram_shop` | `workshop_yard` | `road` | 独立造车坊至工坊外料道 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `workshop_yard__wood_yard` | `workshop_yard` | `wood_yard` | `road` | 工坊外料道至桥料木场 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `main_camp__staff_desk` | `main_camp` | `staff_desk` | `road` | 中军大营至军中文书案 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `main_camp__west_camp` | `main_camp` | `west_camp` | `road` | 中军大营至西营营盘 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `main_camp__infirmary` | `main_camp` | `infirmary` | `road` | 中军大营至后方伤兵营 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `infirmary__east_camp` | `infirmary` | `east_camp` | `road` | 后方伤兵营至东营营盘 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `east_camp__camp_lane` | `east_camp` | `camp_lane` | `road` | 东营营盘至中军营道 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `west_camp__camp_pasture` | `west_camp` | `camp_pasture` | `road` | 西营营盘至营后牧地 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `approach_road__north_bypass` | `approach_road` | `north_bypass` | `road` | 阵前进军道至城外北侧驿道 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `north_bypass__homeward_gather` | `north_bypass` | `homeward_gather` | `road` | 城外北侧驿道至愿归集合处 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `homeward_gather__north_road_out` | `homeward_gather` | `north_road_out` | `road` | 愿归集合处至班师北路出口 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `north_bypass__spy_post` | `north_bypass` | `spy_post` | `road` | 城外北侧驿道至城外哨探位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `spy_post__trebuchet_position` | `spy_post` | `trebuchet_position` | `road` | 城外哨探位至投石机部署位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `trebuchet_position__moat_outer` | `trebuchet_position` | `moat_outer` | `road` | 投石机部署位至外壕外侧备料工位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `wood_yard__moat_outer` | `wood_yard` | `moat_outer` | `road` | 桥料木场至外壕外侧备料工位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `ram_shop__camp_gate` | `ram_shop` | `camp_gate` | `road` | 独立造车坊至戒严营门 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `moat_inner__shield_line` | `moat_inner` | `shield_line` | `road` | 外壕城侧道路至外壕城侧盾阵 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `shield_line__ladder_c` | `shield_line` | `ladder_c` | `road` | 外壕城侧盾阵至北门三号梯位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `ram_lane__ladder_a` | `ram_lane` | `ladder_a` | `road` | 冲车道及撞击工位至北门一号梯位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `ladder_a__ladder_b` | `ladder_a` | `ladder_b` | `road` | 北门一号梯位至北门二号梯位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `ladder_b__north_gate_outer` | `ladder_b` | `north_gate_outer` | `road` | 北门二号梯位至北门外门扇破口工位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `gate_yard__wall_stair` | `gate_yard` | `wall_stair` | `road` | 瓮城巷口至内侧登城阶 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `wall_stair__wall_parapet` | `wall_stair` | `wall_parapet` | `road` | 内侧登城阶至城头接书及守御位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `wall_stair__arrow_store` | `wall_stair` | `arrow_store` | `road` | 内侧登城阶至独立内城箭库 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `arrow_store__canal_stair` | `arrow_store` | `canal_stair` | `road` | 独立内城箭库至内城渠岸阶 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `first_street_mid__notice_wall` | `first_street_mid` | `notice_wall` | `road` | 头街中段至城中告示墙 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `notice_wall__grain_shed` | `notice_wall` | `grain_shed` | `road` | 城中告示墙至城内平粜粮棚 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `grain_shed__city_granary` | `grain_shed` | `city_granary` | `road` | 城内平粜粮棚至独立城粮仓 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `city_granary__treasury_front` | `city_granary` | `treasury_front` | `road` | 独立城粮仓至府库门前封验工位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `treasury_front__mustering_court` | `treasury_front` | `mustering_court` | `road` | 府库门前封验工位至校场及城防交接台 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `first_street_end__city_granary` | `first_street_end` | `city_granary` | `road` | 头街末段至独立城粮仓 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `first_street_end__lane_a` | `first_street_end` | `lane_a` | `road` | 头街末段至甲巷院外公共入口 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `lane_a__lane_b` | `lane_a` | `lane_b` | `road` | 甲巷院外公共入口至乙巷院外公共入口 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `lane_b__official_lane` | `lane_b` | `official_lane` | `road` | 乙巷院外公共入口至府衙前街 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `first_street_west__barricade_view` | `first_street_west` | `barricade_view` | `road` | 头街西段至街垒外观察与拆破工位 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `barricade_corner__back_lane` | `barricade_corner` | `back_lane` | `road` | 街垒占据支巷至拒降残敌后巷 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `wood_yard__shore_path` | `wood_yard` | `shore_path` | `road` | 桥料木场至坞外陆上岸道 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `shore_path__watch_path` | `shore_path` | `watch_path` | `road` | 坞外陆上岸道至观闸登台路 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `watch_path__watchtower_sluce` | `watch_path` | `watchtower_sluce` | `road` | 观闸登台路至陆上观闸高台 | 公开邻接通道；每Step每主体最多跨一边 | `[]` | `true / true` |
| `moat_outer__moat_bridge` | `moat_outer` | `moat_bridge` | `bridge` | 外壕外侧备料工位至壕桥跨壕段 | 仅外壕实际填平且壕桥.status为通路已成后可走；工兵此前只在外侧工位施工，不能提前过壕 | `[]` | `true / true` |
| `north_gate_outer__north_gate_pass` | `north_gate_outer` | `north_gate_pass` | `gate` | 北门外门扇破口工位至北门门道 | 平叛人物、器械与载荷仅当北门.status为破开时可通过；原内城人员不借此替攻方开门 | `[]` | `true / true` |
| `barricade_view__barricade_corner` | `barricade_view` | `barricade_corner` | `gate` | 街垒外观察与拆破工位至街垒占据支巷 | 街垒.status为已破后才可进入其后支巷；拆破者在外侧工位操作 | `[]` | `true / true` |
| `lane_a__home_a` | `lane_a` | `home_a` | `door` | 甲巷院外公共入口至甲居民院内 | 原居民正常通行；平叛人员须甲院标已贴且是获准安民吏/随员，其他军队不得强闯 | `[]` | `true / true` |
| `lane_b__home_b` | `lane_b` | `home_b` | `door` | 乙巷院外公共入口至乙居民院内 | 原居民正常通行；平叛人员须乙院标已贴且是获准安民吏/随员，不能用甲院标替代 | `[]` | `true / true` |
| `treasury_front__treasury_inside` | `treasury_front` | `treasury_inside` | `door` | 府库门前封验工位至府库内库藏 | 府库封禁时禁止携财物跨此门；只允许不改库存的原地点验与已验封后的启封工序 | `[]` | `true / true` |
| `boat_berth__boat_slip` | `boat_berth` | `boat_slip` | `water` | 八船外泊位至船坞水泊及弃火把岸 | 仅有人驾驶的船队及随船holder后代可航行；普通陆上人、队不可裸走水格 | `[]` | `true / true` |
| `boat_slip__outer_river_west` | `boat_slip` | `outer_river_west` | `water` | 船坞水泊及弃火把岸至外河西航段 | 仅有人驾驶的船队及随船holder后代可航行；普通陆上人、队不可裸走水格 | `[]` | `true / true` |
| `outer_river_west__outer_river_mid` | `outer_river_west` | `outer_river_mid` | `water` | 外河西航段至外河中航段 | 仅有人驾驶的船队及随船holder后代可航行；普通陆上人、队不可裸走水格 | `[]` | `true / true` |
| `outer_river_mid__water_gate_outer` | `outer_river_mid` | `water_gate_outer` | `water` | 外河中航段至水门外侧闸下 | 仅有人驾驶的船队及随船holder后代可航行；普通陆上人、队不可裸走水格 | `[]` | `true / true` |
| `water_gate_outer__retreat_bay` | `water_gate_outer` | `retreat_bay` | `water` | 水门外侧闸下至外侧回撤湾 | 仅有人驾驶的船队及随船holder后代可航行；普通陆上人、队不可裸走水格 | `[]` | `true / true` |
| `retreat_bay__retreat_reach` | `retreat_bay` | `retreat_reach` | `water` | 外侧回撤湾至外侧回航段 | 仅有人驾驶的船队及随船holder后代可航行；普通陆上人、队不可裸走水格 | `[]` | `true / true` |
| `retreat_reach__outer_river_mid` | `retreat_reach` | `outer_river_mid` | `water` | 外侧回航段至外河中航段 | 仅有人驾驶的船队及随船holder后代可航行；普通陆上人、队不可裸走水格 | `[]` | `true / true` |
| `shore_path__boat_slip` | `shore_path` | `boat_slip` | `dock` | 坞外陆上岸道至船坞水泊及弃火把岸 | 仅坞岸装卸或上下船作业；岸上人可在同格坞岸作业，不能由此裸身进入外河 | `[]` | `true / true` |
| `water_gate_outer__water_gate_inner` | `water_gate_outer` | `water_gate_inner` | `gate` | 水门外侧闸下至水门内侧城渠 | 即便铁闸悬启，水门未破时攻方人员、船队及载荷也不得进入；铁闸落闸更不得穿越 | `[]` | `true / true` |
| `water_gate_inner__inner_canal` | `water_gate_inner` | `inner_canal` | `water` | 水门内侧城渠至内城水渠沿岸 | 内城守方的渠内通行；不得当作未破水门的攻方入口 | `[]` | `true / true` |
| `inner_canal__canal_stair` | `inner_canal` | `canal_stair` | `dock` | 内城水渠沿岸至内城渠岸阶 | 内城渠岸阶，无通向外河的绕闸路径 | `[]` | `true / true` |
| `parley_field__wall_parapet` | `parley_field` | `wall_parapet` | `projectile` | 阵前交涉射书位至城头接书及守御位 | 公开递书射界：仅递书箭与绑箭文书可由阵前射达城头；不是人员、船只、器械或其他货物通道 | `[]` | `true / true` |

```mermaid
graph LR
  main_camp["中军大营"]
  camp_lane["中军营道"]
  camp_gate["戒严营门"]
  approach_road["阵前进军道"]
  parley_field["阵前交涉射书位"]
  moat_outer["外壕外侧备料工位"]
  moat_bridge["壕桥跨壕段"]
  moat_inner["外壕城侧道路"]
  ram_lane["冲车道及撞击工位"]
  north_gate_outer["北门外门扇破口工位"]
  north_gate_pass["北门门道"]
  gate_yard["瓮城巷口"]
  first_street_west["头街西段"]
  first_street_mid["头街中段"]
  first_street_end["头街末段"]
  official_lane["府衙前街"]
  prefect_gate["府衙门前"]
  staff_desk["军中文书案"]
  camp_granary["营粮仓"]
  supply_entry["粮草补给入口"]
  infirmary["后方伤兵营"]
  east_camp["东营营盘"]
  west_camp["西营营盘"]
  ladder_shop["独立造梯坊"]
  ram_shop["独立造车坊"]
  workshop_yard["工坊外料道"]
  wood_yard["桥料木场"]
  trebuchet_position["投石机部署位"]
  spy_post["城外哨探位"]
  camp_pasture["营后牧地"]
  north_bypass["城外北侧驿道"]
  homeward_gather["愿归集合处"]
  north_road_out["班师北路出口"]
  ladder_a["北门一号梯位"]
  ladder_b["北门二号梯位"]
  ladder_c["北门三号梯位"]
  shield_line["外壕城侧盾阵"]
  wall_parapet["城头接书及守御位"]
  wall_stair["内侧登城阶"]
  arrow_store["独立内城箭库"]
  notice_wall["城中告示墙"]
  city_granary["独立城粮仓"]
  grain_shed["城内平粜粮棚"]
  treasury_front["府库门前封验工位"]
  treasury_inside["府库内库藏"]
  mustering_court["校场及城防交接台"]
  guard_barracks["接防营房"]
  lane_a["甲巷院外公共入口"]
  home_a["甲居民院内"]
  lane_b["乙巷院外公共入口"]
  home_b["乙居民院内"]
  barricade_view["街垒外观察与拆破工位"]
  barricade_corner["街垒占据支巷"]
  back_lane["拒降残敌后巷"]
  shore_path["坞外陆上岸道"]
  watch_path["观闸登台路"]
  watchtower_sluce["陆上观闸高台"]
  boat_berth["八船外泊位"]
  boat_slip["船坞水泊及弃火把岸"]
  outer_river_west["外河西航段"]
  outer_river_mid["外河中航段"]
  water_gate_outer["水门外侧闸下"]
  water_gate_inner["水门内侧城渠"]
  inner_canal["内城水渠沿岸"]
  canal_stair["内城渠岸阶"]
  retreat_bay["外侧回撤湾"]
  retreat_reach["外侧回航段"]
  north_wall["北城墙不可穿"]
  west_wall["水陆两门之间城墙"]
  city_north_boundary["内城北围墙"]
  city_south_boundary["内城南界"]
  deep_water["外河深水边界"]
  camp_cliff["大营北陡坡"]
  main_camp --- camp_lane
  camp_lane --- camp_gate
  camp_gate --- approach_road
  approach_road --- parley_field
  parley_field --- moat_outer
  moat_bridge --- moat_inner
  moat_inner --- ram_lane
  ram_lane --- north_gate_outer
  north_gate_pass --- gate_yard
  gate_yard --- first_street_west
  first_street_west --- first_street_mid
  first_street_mid --- first_street_end
  first_street_end --- official_lane
  official_lane --- prefect_gate
  prefect_gate --- mustering_court
  mustering_court --- guard_barracks
  supply_entry --- camp_granary
  camp_granary --- staff_desk
  staff_desk --- ladder_shop
  ladder_shop --- ram_shop
  ram_shop --- workshop_yard
  workshop_yard --- wood_yard
  main_camp --- staff_desk
  main_camp --- west_camp
  main_camp --- infirmary
  infirmary --- east_camp
  east_camp --- camp_lane
  west_camp --- camp_pasture
  approach_road --- north_bypass
  north_bypass --- homeward_gather
  homeward_gather --- north_road_out
  north_bypass --- spy_post
  spy_post --- trebuchet_position
  trebuchet_position --- moat_outer
  wood_yard --- moat_outer
  ram_shop --- camp_gate
  moat_inner --- shield_line
  shield_line --- ladder_c
  ram_lane --- ladder_a
  ladder_a --- ladder_b
  ladder_b --- north_gate_outer
  gate_yard --- wall_stair
  wall_stair --- wall_parapet
  wall_stair --- arrow_store
  arrow_store --- canal_stair
  first_street_mid --- notice_wall
  notice_wall --- grain_shed
  grain_shed --- city_granary
  city_granary --- treasury_front
  treasury_front --- mustering_court
  first_street_end --- city_granary
  first_street_end --- lane_a
  lane_a --- lane_b
  lane_b --- official_lane
  first_street_west --- barricade_view
  barricade_corner --- back_lane
  wood_yard --- shore_path
  shore_path --- watch_path
  watch_path --- watchtower_sluce
  moat_outer --- moat_bridge
  north_gate_outer --- north_gate_pass
  barricade_view --- barricade_corner
  lane_a --- home_a
  lane_b --- home_b
  treasury_front --- treasury_inside
  boat_berth --- boat_slip
  boat_slip --- outer_river_west
  outer_river_west --- outer_river_mid
  outer_river_mid --- water_gate_outer
  water_gate_outer --- retreat_bay
  retreat_bay --- retreat_reach
  retreat_reach --- outer_river_mid
  shore_path --- boat_slip
  water_gate_outer --- water_gate_inner
  water_gate_inner --- inner_canal
  inner_canal --- canal_stair
  parley_field --- wall_parapet
```

## Round 2

本轮无 Graph 增量；继承完整有限地图。通行差异只依上述实际 Item 状态与具体主体资格判断。

## Round 3

本轮无 Graph 增量；继承完整有限地图。通行差异只依上述实际 Item 状态与具体主体资格判断。

## Round 4

本轮无 Graph 增量；继承完整有限地图。通行差异只依上述实际 Item 状态与具体主体资格判断。

## Round 5

本轮无 Graph 增量；继承完整有限地图。通行差异只依上述实际 Item 状态与具体主体资格判断。
