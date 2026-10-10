# Li_014：Graph 拆解

- Graph 根：`dune_caravan_graph`；名称：沙海补水线地图；说明：沙海补水线案例的初始空地图；`asset_path`：`null`
- Initial Graph：三个难度仅包含根及空 connections。

四个局部平顶六边形区域，cell_size=1。区域内所有连接直接邻接，跨区域边仅接合边界道路，绝不当作从区域中心直达另一中心的捷径。沙路已展开中段与支路，井岸/水脉岸台可以作业而水体本身不可踏入，岩窝和涵洞是不同避险支路，独立医帐不是谷口外岔。图外空白、岩壁、深水、流沙洼不可穿越。

路标许可、正午禁行、风暴避险和验收前禁卸是依故事条件检查的行为规则，不通过凭空关闭所有地块来代替；Graph只提供可能的物理通路和自然障碍，不预先写“已设标”“已探水”或任务完成。当前故事为旱季，干谷通路开放，雨季不可入为地理说明，不虚构本轮降雨。

## Round 1

本轮新增完整子区域与其边界接合；此前区域持续保留。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| caravan_camp | dune_caravan_graph | 商队营地 | 编组、取水与出发的完整营地及外缘 | 1 | null | camp_court、ration_shed、log_tent、well_row、camel_pen、saddle_rack、guide_hut、camp_gate_lane、gate_mound、sand_approach、sand_edge、edge_camp、marker_lane、marker_first、well_depth、camp_dune、camp_fence |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| camp_court | caravan_camp | 编组场 | 编组场的真实空间地块 | (0, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| ration_shed | caravan_camp | 配给棚 | 配给棚的真实空间地块 | (1, 1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| log_tent | caravan_camp | 日志帐 | 日志帐的真实空间地块 | (-1, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| well_row | caravan_camp | 水井排岸台 | 水井排岸台的真实空间地块 | (0, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| camel_pen | caravan_camp | 驼圈 | 驼圈的真实空间地块 | (0, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| saddle_rack | caravan_camp | 鞍架 | 鞍架的真实空间地块 | (1, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| guide_hut | caravan_camp | 向导棚 | 向导棚的真实空间地块 | (-1, 1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| camp_gate_lane | caravan_camp | 出营内道 | 出营内道的真实空间地块 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| gate_mound | caravan_camp | 出发土丘 | 出发土丘的真实空间地块 | (2, 0) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| sand_approach | caravan_camp | 沙缘前道 | 沙缘前道的真实空间地块 | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| sand_edge | caravan_camp | 沙缘 | 沙缘的真实空间地块 | (4, 0) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| edge_camp | caravan_camp | 沙缘营地 | 沙缘营地的真实空间地块 | (4, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| marker_lane | caravan_camp | 首标接近道 | 首标接近道的真实空间地块 | (5, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| marker_first | caravan_camp | 首段路标与甲缸地 | 首段路标与甲缸地的真实空间地块 | (6, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| well_depth | caravan_camp | 井排水体 | 井排水体的真实空间地块 | (0, 2) | river | [] | true / false | Assets/terrain/Li/river.json |
| camp_dune | caravan_camp | 沙缘不可入陡沙坡 | 沙缘不可入陡沙坡的真实空间地块 | (3, 1) | ridge | [] | true / false | Assets/terrain/Li/ridge.json |
| camp_fence | caravan_camp | 驼圈外围栏 | 驼圈外围栏的真实空间地块 | (0, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| camp_court_log_tent | camp_court | log_tent | road | camp_court 至 log_tent | 相邻地块间真实通路 | [] | true / true |
| camp_court_well_row | camp_court | well_row | road | camp_court 至 well_row | 相邻地块间真实通路 | [] | true / true |
| camp_court_camel_pen | camp_court | camel_pen | road | camp_court 至 camel_pen | 相邻地块间真实通路 | [] | true / true |
| camp_court_saddle_rack | camp_court | saddle_rack | road | camp_court 至 saddle_rack | 相邻地块间真实通路 | [] | true / true |
| camp_court_guide_hut | camp_court | guide_hut | road | camp_court 至 guide_hut | 相邻地块间真实通路 | [] | true / true |
| camp_court_camp_gate_lane | camp_court | camp_gate_lane | road | camp_court 至 camp_gate_lane | 相邻地块间真实通路 | [] | true / true |
| well_row_ration_shed | well_row | ration_shed | road | well_row 至 ration_shed | 相邻地块间真实通路 | [] | true / true |
| camp_gate_lane_ration_shed | camp_gate_lane | ration_shed | road | camp_gate_lane 至 ration_shed | 相邻地块间真实通路 | [] | true / true |
| camp_gate_lane_gate_mound | camp_gate_lane | gate_mound | road | camp_gate_lane 至 gate_mound | 相邻地块间真实通路 | [] | true / true |
| gate_mound_sand_approach | gate_mound | sand_approach | road | gate_mound 至 sand_approach | 相邻地块间真实通路 | [] | true / true |
| sand_approach_sand_edge | sand_approach | sand_edge | road | sand_approach 至 sand_edge | 相邻地块间真实通路 | [] | true / true |
| sand_edge_edge_camp | sand_edge | edge_camp | road | sand_edge 至 edge_camp | 相邻地块间真实通路 | [] | true / true |
| sand_edge_marker_lane | sand_edge | marker_lane | road | sand_edge 至 marker_lane | 相邻地块间真实通路 | [] | true / true |
| marker_lane_marker_first | marker_lane | marker_first | road | marker_lane 至 marker_first | 相邻地块间真实通路 | [] | true / true |

```mermaid
flowchart LR
  G_camp_court["编组场<br/>camp_court<br/>(0, 0)"]
  G_ration_shed["配给棚<br/>ration_shed<br/>(1, 1)"]
  G_log_tent["日志帐<br/>log_tent<br/>(-1, 0)"]
  G_well_row["水井排岸台<br/>well_row<br/>(0, 1)"]
  G_camel_pen["驼圈<br/>camel_pen<br/>(0, -1)"]
  G_saddle_rack["鞍架<br/>saddle_rack<br/>(1, -1)"]
  G_guide_hut["向导棚<br/>guide_hut<br/>(-1, 1)"]
  G_camp_gate_lane["出营内道<br/>camp_gate_lane<br/>(1, 0)"]
  G_gate_mound["出发土丘<br/>gate_mound<br/>(2, 0)"]
  G_sand_approach["沙缘前道<br/>sand_approach<br/>(3, 0)"]
  G_sand_edge["沙缘<br/>sand_edge<br/>(4, 0)"]
  G_edge_camp["沙缘营地<br/>edge_camp<br/>(4, 1)"]
  G_marker_lane["首标接近道<br/>marker_lane<br/>(5, 0)"]
  G_marker_first["首段路标与甲缸地<br/>marker_first<br/>(6, 0)"]
  G_well_depth["井排水体<br/>well_depth<br/>(0, 2)【不可进入】"]
  G_camp_dune["沙缘不可入陡沙坡<br/>camp_dune<br/>(3, 1)【不可进入】"]
  G_camp_fence["驼圈外围栏<br/>camp_fence<br/>(0, -2)【不可进入】"]
  G_camp_court ---|road| G_log_tent
  G_camp_court ---|road| G_well_row
  G_camp_court ---|road| G_camel_pen
  G_camp_court ---|road| G_saddle_rack
  G_camp_court ---|road| G_guide_hut
  G_camp_court ---|road| G_camp_gate_lane
  G_well_row ---|road| G_ration_shed
  G_camp_gate_lane ---|road| G_ration_shed
  G_camp_gate_lane ---|road| G_gate_mound
  G_gate_mound ---|road| G_sand_approach
  G_sand_approach ---|road| G_sand_edge
  G_sand_edge ---|road| G_edge_camp
  G_sand_edge ---|road| G_marker_lane
  G_marker_lane ---|road| G_marker_first
```

## Round 2

本轮新增完整子区域与其边界接合；此前区域持续保留。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| dune_belt | dune_caravan_graph | 沙丘带 | 主路、午歇、瞭望与补水支路 | 1 | null | dune_gate、dune_entry_lane、noon_rest、night_approach、night_lane_a、night_mid、night_lane_b、tank_lane、tank_yi、ruin_lane、lookout_ruin、crest_lane、dune_crest、camel_lane、star_path、star_flat、south_lane、dune_south、south_link、quicksand、dune_face |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| dune_gate | dune_belt | 沙丘口 | 沙丘口的真实空间地块 | (0, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| dune_entry_lane | dune_belt | 沙丘口内道 | 沙丘口内道的真实空间地块 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| noon_rest | dune_belt | 午歇凹地 | 午歇凹地的真实空间地块 | (2, 0) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| night_approach | dune_belt | 夜行前段 | 夜行前段的真实空间地块 | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_lane_a | dune_belt | 夜行道一段 | 夜行道一段的真实空间地块 | (4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_mid | dune_belt | 夜行中段 | 夜行中段的真实空间地块 | (5, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_lane_b | dune_belt | 夜行道二段 | 夜行道二段的真实空间地块 | (6, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| tank_lane | dune_belt | 乙缸接近道 | 乙缸接近道的真实空间地块 | (5, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| tank_yi | dune_belt | 补水点乙岸台 | 补水点乙岸台的真实空间地块 | (4, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| ruin_lane | dune_belt | 旧址接近道 | 旧址接近道的真实空间地块 | (4, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| lookout_ruin | dune_belt | 瞭望塔旧址 | 瞭望塔旧址的真实空间地块 | (4, -2) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| crest_lane | dune_belt | 登棱线沙径 | 登棱线沙径的真实空间地块 | (3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| dune_crest | dune_belt | 沙丘棱线 | 沙丘棱线的真实空间地块 | (3, -2) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| camel_lane | dune_belt | 夜行道旁驼道 | 夜行道旁驼道的真实空间地块 | (6, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| star_path | dune_belt | 观星坪小径 | 观星坪小径的真实空间地块 | (1, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| star_flat | dune_belt | 观星坪 | 观星坪的真实空间地块 | (1, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| south_lane | dune_belt | 南绕接近道 | 南绕接近道的真实空间地块 | (2, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| dune_south | dune_belt | 南绕道 | 南绕道的真实空间地块 | (2, 2) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| south_link | dune_belt | 南绕道回接 | 南绕道回接的真实空间地块 | (3, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| quicksand | dune_belt | 棱线北侧流沙洼 | 棱线北侧流沙洼的真实空间地块 | (3, -3) | sand | [] | true / false | Assets/terrain/Li/sand.json |
| dune_face | dune_belt | 不可攀行陡沙面 | 不可攀行陡沙面的真实空间地块 | (5, -2) | ridge | [] | true / false | Assets/terrain/Li/ridge.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| dune_gate_dune_entry_lane | dune_gate | dune_entry_lane | road | dune_gate 至 dune_entry_lane | 相邻地块间真实通路 | [] | true / true |
| dune_entry_lane_noon_rest | dune_entry_lane | noon_rest | road | dune_entry_lane 至 noon_rest | 相邻地块间真实通路 | [] | true / true |
| noon_rest_night_approach | noon_rest | night_approach | road | noon_rest 至 night_approach | 相邻地块间真实通路 | [] | true / true |
| night_approach_night_lane_a | night_approach | night_lane_a | road | night_approach 至 night_lane_a | 相邻地块间真实通路 | [] | true / true |
| night_lane_a_night_mid | night_lane_a | night_mid | road | night_lane_a 至 night_mid | 相邻地块间真实通路 | [] | true / true |
| night_mid_night_lane_b | night_mid | night_lane_b | road | night_mid 至 night_lane_b | 相邻地块间真实通路 | [] | true / true |
| night_lane_b_camel_lane | night_lane_b | camel_lane | road | night_lane_b 至 camel_lane | 相邻地块间真实通路 | [] | true / true |
| night_lane_b_tank_lane | night_lane_b | tank_lane | road | night_lane_b 至 tank_lane | 相邻地块间真实通路 | [] | true / true |
| tank_lane_tank_yi | tank_lane | tank_yi | road | tank_lane 至 tank_yi | 相邻地块间真实通路 | [] | true / true |
| night_lane_a_ruin_lane | night_lane_a | ruin_lane | road | night_lane_a 至 ruin_lane | 相邻地块间真实通路 | [] | true / true |
| ruin_lane_lookout_ruin | ruin_lane | lookout_ruin | road | ruin_lane 至 lookout_ruin | 相邻地块间真实通路 | [] | true / true |
| night_approach_crest_lane | night_approach | crest_lane | road | night_approach 至 crest_lane | 相邻地块间真实通路 | [] | true / true |
| crest_lane_dune_crest | crest_lane | dune_crest | road | crest_lane 至 dune_crest | 相邻地块间真实通路 | [] | true / true |
| dune_crest_lookout_ruin | dune_crest | lookout_ruin | road | dune_crest 至 lookout_ruin | 相邻地块间真实通路 | [] | true / true |
| dune_gate_star_path | dune_gate | star_path | road | dune_gate 至 star_path | 相邻地块间真实通路 | [] | true / true |
| star_path_star_flat | star_path | star_flat | road | star_path 至 star_flat | 相邻地块间真实通路 | [] | true / true |
| noon_rest_south_lane | noon_rest | south_lane | road | noon_rest 至 south_lane | 相邻地块间真实通路 | [] | true / true |
| south_lane_dune_south | south_lane | dune_south | road | south_lane 至 dune_south | 相邻地块间真实通路 | [] | true / true |
| dune_south_south_link | dune_south | south_link | road | dune_south 至 south_link | 相邻地块间真实通路 | [] | true / true |
| south_link_tank_yi | south_link | tank_yi | road | south_link 至 tank_yi | 相邻地块间真实通路 | [] | true / true |
| marker_first_dune_gate | marker_first | dune_gate | road | marker_first 至 dune_gate | 营地外缘与沙丘口的唯一跨区域边界接合；先走到首标地，不从营地腹地跳到沙丘深处 | [] | true / true |

```mermaid
flowchart LR
  G_dune_gate["沙丘口<br/>dune_gate<br/>(0, 0)"]
  G_dune_entry_lane["沙丘口内道<br/>dune_entry_lane<br/>(1, 0)"]
  G_noon_rest["午歇凹地<br/>noon_rest<br/>(2, 0)"]
  G_night_approach["夜行前段<br/>night_approach<br/>(3, 0)"]
  G_night_lane_a["夜行道一段<br/>night_lane_a<br/>(4, 0)"]
  G_night_mid["夜行中段<br/>night_mid<br/>(5, 0)"]
  G_night_lane_b["夜行道二段<br/>night_lane_b<br/>(6, 0)"]
  G_tank_lane["乙缸接近道<br/>tank_lane<br/>(5, 1)"]
  G_tank_yi["补水点乙岸台<br/>tank_yi<br/>(4, 2)"]
  G_ruin_lane["旧址接近道<br/>ruin_lane<br/>(4, -1)"]
  G_lookout_ruin["瞭望塔旧址<br/>lookout_ruin<br/>(4, -2)"]
  G_crest_lane["登棱线沙径<br/>crest_lane<br/>(3, -1)"]
  G_dune_crest["沙丘棱线<br/>dune_crest<br/>(3, -2)"]
  G_camel_lane["夜行道旁驼道<br/>camel_lane<br/>(6, 1)"]
  G_star_path["观星坪小径<br/>star_path<br/>(1, -1)"]
  G_star_flat["观星坪<br/>star_flat<br/>(1, -2)"]
  G_south_lane["南绕接近道<br/>south_lane<br/>(2, 1)"]
  G_dune_south["南绕道<br/>dune_south<br/>(2, 2)"]
  G_south_link["南绕道回接<br/>south_link<br/>(3, 2)"]
  G_quicksand["棱线北侧流沙洼<br/>quicksand<br/>(3, -3)【不可进入】"]
  G_dune_face["不可攀行陡沙面<br/>dune_face<br/>(5, -2)【不可进入】"]
  G_dune_gate ---|road| G_dune_entry_lane
  G_dune_entry_lane ---|road| G_noon_rest
  G_noon_rest ---|road| G_night_approach
  G_night_approach ---|road| G_night_lane_a
  G_night_lane_a ---|road| G_night_mid
  G_night_mid ---|road| G_night_lane_b
  G_night_lane_b ---|road| G_camel_lane
  G_night_lane_b ---|road| G_tank_lane
  G_tank_lane ---|road| G_tank_yi
  G_night_lane_a ---|road| G_ruin_lane
  G_ruin_lane ---|road| G_lookout_ruin
  G_night_approach ---|road| G_crest_lane
  G_crest_lane ---|road| G_dune_crest
  G_dune_crest ---|road| G_lookout_ruin
  G_dune_gate ---|road| G_star_path
  G_star_path ---|road| G_star_flat
  G_noon_rest ---|road| G_south_lane
  G_south_lane ---|road| G_dune_south
  G_dune_south ---|road| G_south_link
  G_south_link ---|road| G_tank_yi
  G_marker_first ---|road| G_dune_gate
```

## Round 3

本轮新增完整子区域与其边界接合；此前区域持续保留。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| dry_canyon | dune_caravan_graph | 干谷 | 分头避险、探水、寻踪和医帐的旱谷 | 1 | null | canyon_mouth、shelter_fork、rock_path、rock_niche、culvert_path、culvert_hole、vein_path、vein_bend、tank_bing、trace_path、lost_track、canyon_exit、buried_path、buried_row、wind_record、canyon_gather、med_path、med_camp、canyon_wall、vein_water、storm_scour |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| canyon_mouth | dry_canyon | 谷口 | 谷口的真实空间地块 | (0, 0) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| shelter_fork | dry_canyon | 避险分岔 | 避险分岔的真实空间地块 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| rock_path | dry_canyon | 岩窝近路 | 岩窝近路的真实空间地块 | (2, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| rock_niche | dry_canyon | 驮货岩窝 | 驮货岩窝的真实空间地块 | (3, -2) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| culvert_path | dry_canyon | 涵洞近路 | 涵洞近路的真实空间地块 | (1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| culvert_hole | dry_canyon | 水驮涵洞 | 水驮涵洞的真实空间地块 | (1, 2) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| vein_path | dry_canyon | 探水溪床 | 探水溪床的真实空间地块 | (2, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| vein_bend | dry_canyon | 水脉湾岸台 | 水脉湾岸台的真实空间地块 | (3, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| tank_bing | dry_canyon | 补水点丙岸台 | 补水点丙岸台的真实空间地块 | (4, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| trace_path | dry_canyon | 寻踪接近线 | 寻踪接近线的真实空间地块 | (3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| lost_track | dry_canyon | 走失踪线 | 走失踪线的真实空间地块 | (4, -1) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| canyon_exit | dry_canyon | 谷口外岔 | 谷口外岔的真实空间地块 | (5, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| buried_path | dry_canyon | 沙埋货近路 | 沙埋货近路的真实空间地块 | (1, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| buried_row | dry_canyon | 沙埋货列 | 沙埋货列的真实空间地块 | (2, -2) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| wind_record | dry_canyon | 测风桩 | 测风桩的真实空间地块 | (0, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| canyon_gather | dry_canyon | 谷内重整台 | 谷内重整台的真实空间地块 | (2, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| med_path | dry_canyon | 医帐接近路 | 医帐接近路的真实空间地块 | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| med_camp | dry_canyon | 干谷独立医帐 | 干谷独立医帐的真实空间地块 | (4, 0) | clinic | [] | true / true | Assets/terrain/Li/clinic.json |
| canyon_wall | dry_canyon | 谷内不可入崖壁 | 谷内不可入崖壁的真实空间地块 | (2, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| vein_water | dry_canyon | 水脉开放水体 | 水脉开放水体的真实空间地块 | (3, 3) | river | [] | true / false | Assets/terrain/Li/river.json |
| storm_scour | dry_canyon | 冲刷塌陷沟 | 冲刷塌陷沟的真实空间地块 | (0, 2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| canyon_mouth_shelter_fork | canyon_mouth | shelter_fork | road | canyon_mouth 至 shelter_fork | 相邻地块间真实通路 | [] | true / true |
| shelter_fork_rock_path | shelter_fork | rock_path | road | shelter_fork 至 rock_path | 相邻地块间真实通路 | [] | true / true |
| rock_path_rock_niche | rock_path | rock_niche | road | rock_path 至 rock_niche | 相邻地块间真实通路 | [] | true / true |
| shelter_fork_culvert_path | shelter_fork | culvert_path | road | shelter_fork 至 culvert_path | 相邻地块间真实通路 | [] | true / true |
| culvert_path_culvert_hole | culvert_path | culvert_hole | road | culvert_path 至 culvert_hole | 相邻地块间真实通路 | [] | true / true |
| culvert_hole_vein_path | culvert_hole | vein_path | road | culvert_hole 至 vein_path | 相邻地块间真实通路 | [] | true / true |
| vein_path_vein_bend | vein_path | vein_bend | road | vein_path 至 vein_bend | 相邻地块间真实通路 | [] | true / true |
| vein_bend_tank_bing | vein_bend | tank_bing | road | vein_bend 至 tank_bing | 相邻地块间真实通路 | [] | true / true |
| rock_path_trace_path | rock_path | trace_path | road | rock_path 至 trace_path | 相邻地块间真实通路 | [] | true / true |
| trace_path_lost_track | trace_path | lost_track | road | trace_path 至 lost_track | 相邻地块间真实通路 | [] | true / true |
| lost_track_canyon_exit | lost_track | canyon_exit | road | lost_track 至 canyon_exit | 相邻地块间真实通路 | [] | true / true |
| canyon_mouth_buried_path | canyon_mouth | buried_path | road | canyon_mouth 至 buried_path | 相邻地块间真实通路 | [] | true / true |
| buried_path_buried_row | buried_path | buried_row | road | buried_path 至 buried_row | 相邻地块间真实通路 | [] | true / true |
| canyon_mouth_wind_record | canyon_mouth | wind_record | road | canyon_mouth 至 wind_record | 相邻地块间真实通路 | [] | true / true |
| shelter_fork_canyon_gather | shelter_fork | canyon_gather | road | shelter_fork 至 canyon_gather | 相邻地块间真实通路 | [] | true / true |
| canyon_gather_med_path | canyon_gather | med_path | road | canyon_gather 至 med_path | 相邻地块间真实通路 | [] | true / true |
| med_path_med_camp | med_path | med_camp | road | med_path 至 med_camp | 相邻地块间真实通路 | [] | true / true |
| med_camp_canyon_exit | med_camp | canyon_exit | road | med_camp 至 canyon_exit | 相邻地块间真实通路 | [] | true / true |
| night_lane_b_canyon_mouth | night_lane_b | canyon_mouth | road | night_lane_b 至 canyon_mouth | 夜行道末端与干谷入口的跨区边界接合，进入谷口后仍须沿分岔走到岩窝或涵洞 | [] | true / true |

```mermaid
flowchart LR
  G_canyon_mouth["谷口<br/>canyon_mouth<br/>(0, 0)"]
  G_shelter_fork["避险分岔<br/>shelter_fork<br/>(1, 0)"]
  G_rock_path["岩窝近路<br/>rock_path<br/>(2, -1)"]
  G_rock_niche["驮货岩窝<br/>rock_niche<br/>(3, -2)"]
  G_culvert_path["涵洞近路<br/>culvert_path<br/>(1, 1)"]
  G_culvert_hole["水驮涵洞<br/>culvert_hole<br/>(1, 2)"]
  G_vein_path["探水溪床<br/>vein_path<br/>(2, 2)"]
  G_vein_bend["水脉湾岸台<br/>vein_bend<br/>(3, 2)"]
  G_tank_bing["补水点丙岸台<br/>tank_bing<br/>(4, 2)"]
  G_trace_path["寻踪接近线<br/>trace_path<br/>(3, -1)"]
  G_lost_track["走失踪线<br/>lost_track<br/>(4, -1)"]
  G_canyon_exit["谷口外岔<br/>canyon_exit<br/>(5, -1)"]
  G_buried_path["沙埋货近路<br/>buried_path<br/>(1, -1)"]
  G_buried_row["沙埋货列<br/>buried_row<br/>(2, -2)"]
  G_wind_record["测风桩<br/>wind_record<br/>(0, 1)"]
  G_canyon_gather["谷内重整台<br/>canyon_gather<br/>(2, 0)"]
  G_med_path["医帐接近路<br/>med_path<br/>(3, 0)"]
  G_med_camp["干谷独立医帐<br/>med_camp<br/>(4, 0)"]
  G_canyon_wall["谷内不可入崖壁<br/>canyon_wall<br/>(2, 1)【不可进入】"]
  G_vein_water["水脉开放水体<br/>vein_water<br/>(3, 3)【不可进入】"]
  G_storm_scour["冲刷塌陷沟<br/>storm_scour<br/>(0, 2)【不可进入】"]
  G_canyon_mouth ---|road| G_shelter_fork
  G_shelter_fork ---|road| G_rock_path
  G_rock_path ---|road| G_rock_niche
  G_shelter_fork ---|road| G_culvert_path
  G_culvert_path ---|road| G_culvert_hole
  G_culvert_hole ---|road| G_vein_path
  G_vein_path ---|road| G_vein_bend
  G_vein_bend ---|road| G_tank_bing
  G_rock_path ---|road| G_trace_path
  G_trace_path ---|road| G_lost_track
  G_lost_track ---|road| G_canyon_exit
  G_canyon_mouth ---|road| G_buried_path
  G_buried_path ---|road| G_buried_row
  G_canyon_mouth ---|road| G_wind_record
  G_shelter_fork ---|road| G_canyon_gather
  G_canyon_gather ---|road| G_med_path
  G_med_path ---|road| G_med_camp
  G_med_camp ---|road| G_canyon_exit
  G_night_lane_b ---|road| G_canyon_mouth
```

## Round 4

本轮新增完整子区域与其边界接合；此前区域持续保留。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| oasis_green | dune_caravan_graph | 绿洲 | 到埠点交、验收、入库与结案区域 | 1 | null | marker_end、oasis_approach、oasis_gate、palm_rows、yard_lane、trade_yard、storage_lane、stash_row、weigh_dune、tax_lane、tax_desk、archive_lane、archive_box、guild_lane、guild_hall、oasis_pool、palm_thicket、warehouse_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| marker_end | oasis_green | 末段路标 | 末段路标的真实空间地块 | (0, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| oasis_approach | oasis_green | 绿洲接近道 | 绿洲接近道的真实空间地块 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| oasis_gate | oasis_green | 绿洲门 | 绿洲门的真实空间地块 | (2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| palm_rows | oasis_green | 椰枣林缘 | 椰枣林缘的真实空间地块 | (3, 0) | grass | [] | true / true | Assets/terrain/Li/grass.json |
| yard_lane | oasis_green | 商栈外路 | 商栈外路的真实空间地块 | (3, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| trade_yard | oasis_green | 商栈栈场 | 商栈栈场的真实空间地块 | (3, 2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| storage_lane | oasis_green | 卸货入库通路 | 卸货入库通路的真实空间地块 | (4, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| stash_row | oasis_green | 栈库房 | 栈库房的真实空间地块 | (5, 2) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| weigh_dune | oasis_green | 过秤沙台 | 过秤沙台的真实空间地块 | (2, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| tax_lane | oasis_green | 税务接近道 | 税务接近道的真实空间地块 | (4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| tax_desk | oasis_green | 税例桌所在公厅 | 税例桌所在公厅的真实空间地块 | (5, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| archive_lane | oasis_green | 档案外廊 | 档案外廊的真实空间地块 | (4, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| archive_box | oasis_green | 行程档匣柜处 | 行程档匣柜处的真实空间地块 | (5, 1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| guild_lane | oasis_green | 公所前路 | 公所前路的真实空间地块 | (2, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| guild_hall | oasis_green | 商队公所 | 商队公所的真实空间地块 | (1, 3) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| oasis_pool | oasis_green | 绿洲水池 | 绿洲水池的真实空间地块 | (2, -1) | river | [] | true / false | Assets/terrain/Li/river.json |
| palm_thicket | oasis_green | 不可穿行密林 | 不可穿行密林的真实空间地块 | (3, -1) | grass | [] | true / false | Assets/terrain/Li/grass.json |
| warehouse_wall | oasis_green | 库房外墙 | 库房外墙的真实空间地块 | (6, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| marker_end_oasis_approach | marker_end | oasis_approach | road | marker_end 至 oasis_approach | 相邻地块间真实通路 | [] | true / true |
| oasis_approach_oasis_gate | oasis_approach | oasis_gate | road | oasis_approach 至 oasis_gate | 相邻地块间真实通路 | [] | true / true |
| oasis_gate_palm_rows | oasis_gate | palm_rows | road | oasis_gate 至 palm_rows | 相邻地块间真实通路 | [] | true / true |
| palm_rows_yard_lane | palm_rows | yard_lane | road | palm_rows 至 yard_lane | 相邻地块间真实通路 | [] | true / true |
| yard_lane_trade_yard | yard_lane | trade_yard | road | yard_lane 至 trade_yard | 相邻地块间真实通路 | [] | true / true |
| oasis_gate_weigh_dune | oasis_gate | weigh_dune | road | oasis_gate 至 weigh_dune | 相邻地块间真实通路 | [] | true / true |
| weigh_dune_yard_lane | weigh_dune | yard_lane | road | weigh_dune 至 yard_lane | 相邻地块间真实通路 | [] | true / true |
| trade_yard_storage_lane | trade_yard | storage_lane | road | trade_yard 至 storage_lane | 相邻地块间真实通路 | [] | true / true |
| storage_lane_stash_row | storage_lane | stash_row | road | storage_lane 至 stash_row | 相邻地块间真实通路 | [] | true / true |
| palm_rows_tax_lane | palm_rows | tax_lane | road | palm_rows 至 tax_lane | 相邻地块间真实通路 | [] | true / true |
| tax_lane_tax_desk | tax_lane | tax_desk | road | tax_lane 至 tax_desk | 相邻地块间真实通路 | [] | true / true |
| yard_lane_archive_lane | yard_lane | archive_lane | road | yard_lane 至 archive_lane | 相邻地块间真实通路 | [] | true / true |
| archive_lane_archive_box | archive_lane | archive_box | road | archive_lane 至 archive_box | 相邻地块间真实通路 | [] | true / true |
| trade_yard_guild_lane | trade_yard | guild_lane | road | trade_yard 至 guild_lane | 相邻地块间真实通路 | [] | true / true |
| guild_lane_guild_hall | guild_lane | guild_hall | road | guild_lane 至 guild_hall | 相邻地块间真实通路 | [] | true / true |
| canyon_exit_marker_end | canyon_exit | marker_end | road | canyon_exit 至 marker_end | 干谷外岔与绿洲末标的跨区边界接合；末标之后还须走接近道才到城门 | [] | true / true |

```mermaid
flowchart LR
  G_marker_end["末段路标<br/>marker_end<br/>(0, 0)"]
  G_oasis_approach["绿洲接近道<br/>oasis_approach<br/>(1, 0)"]
  G_oasis_gate["绿洲门<br/>oasis_gate<br/>(2, 0)"]
  G_palm_rows["椰枣林缘<br/>palm_rows<br/>(3, 0)"]
  G_yard_lane["商栈外路<br/>yard_lane<br/>(3, 1)"]
  G_trade_yard["商栈栈场<br/>trade_yard<br/>(3, 2)"]
  G_storage_lane["卸货入库通路<br/>storage_lane<br/>(4, 2)"]
  G_stash_row["栈库房<br/>stash_row<br/>(5, 2)"]
  G_weigh_dune["过秤沙台<br/>weigh_dune<br/>(2, 1)"]
  G_tax_lane["税务接近道<br/>tax_lane<br/>(4, 0)"]
  G_tax_desk["税例桌所在公厅<br/>tax_desk<br/>(5, 0)"]
  G_archive_lane["档案外廊<br/>archive_lane<br/>(4, 1)"]
  G_archive_box["行程档匣柜处<br/>archive_box<br/>(5, 1)"]
  G_guild_lane["公所前路<br/>guild_lane<br/>(2, 2)"]
  G_guild_hall["商队公所<br/>guild_hall<br/>(1, 3)"]
  G_oasis_pool["绿洲水池<br/>oasis_pool<br/>(2, -1)【不可进入】"]
  G_palm_thicket["不可穿行密林<br/>palm_thicket<br/>(3, -1)【不可进入】"]
  G_warehouse_wall["库房外墙<br/>warehouse_wall<br/>(6, 1)【不可进入】"]
  G_marker_end ---|road| G_oasis_approach
  G_oasis_approach ---|road| G_oasis_gate
  G_oasis_gate ---|road| G_palm_rows
  G_palm_rows ---|road| G_yard_lane
  G_yard_lane ---|road| G_trade_yard
  G_oasis_gate ---|road| G_weigh_dune
  G_weigh_dune ---|road| G_yard_lane
  G_trade_yard ---|road| G_storage_lane
  G_storage_lane ---|road| G_stash_row
  G_palm_rows ---|road| G_tax_lane
  G_tax_lane ---|road| G_tax_desk
  G_yard_lane ---|road| G_archive_lane
  G_archive_lane ---|road| G_archive_box
  G_trade_yard ---|road| G_guild_lane
  G_guild_lane ---|road| G_guild_hall
  G_canyon_exit ---|road| G_marker_end
```
