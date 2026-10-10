# Li_006：Graph 拆解

- Graph 根：`grain_route_graph`；名称：粮道护送地图；说明：粮道三百里护送案例的初始空地图；`asset_path`：`null`
- Initial：三个难度仅根与空connections。

四个有限平顶六边区域，区内边均为轴坐标距离1，跨区边只接道路边界。出仓、上岭、下渡与入营各有中间行路格；河岸与筏行水段分离。原地点ID均保留，首次需要的岭口、官道疑兵位和营内医所提前提供。

岭顶stack_hut位于塌方上游；先卸粮换装时，工组可在slide_work同时清理相邻slide_wash，后者初态不可进入，清通后才改为可通。不存在为了到堆栈先穿过未清塌方的死锁。

南岸ford_south→clear_gap→ferry_raft是上筏岸路，clear_gap初态开放；事故后若残骸堵道，必须另有实际封堵状态变化，清理完成再开放。ferry_raft仅是固定南泊位而非随行筏实体；真实筏Item循river_near→river_mid→river_far往返北泊位ford_north，水段只允许筏及真实机载内容物通行。river_sink相邻中流，仅允许事故沉没对象遗留，不是行人/正常筏的捷径。北岸堆场与医点经岸路连通。

伏兵崖口ambush_bluff是可站立作战台，旁侧bluff_wall才是不可走崖壁。偏寨与对岸不可进入的敌主寨远景不同；第五轮前线breach_zhai是另一个前线敌营，不把“可望主寨”偷改成可走捷径。

前线营门物理通路不等于获得入营许可，路引/对号/医疗特许按具体对象的P检查；营外gate_pick与营内camp_entry/medic_front分开。第四轮医疗转送可按已授权条件入医所，车队留在门外至第五轮对号放行，不借医路绕过车队门禁。

## Round 1

本轮新增20格与21边，已存在地区和动态状态不复位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| grain_depot | grain_route_graph | 起运粮仓 | 起运粮仓的有限道路与功能区域 | 1 | null | grain_yard、load_lane、wagon_line、seal_shed、depot_gate、mule_stable、fodder_barn、medic_tent、dispatch_lane、dispatch_yard、formation_lane、picket_gate、picket_lane、depot_outer、route_fork、ridge_path、official_road、depot_wall |
| ridge_road | grain_route_graph | 山脊粮道 | 山脊粮道的有限道路与功能区域 | 1 | null | entry_wait、ridge_entry |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| grain_yard | grain_depot | 起运粮场 | 起运粮场的实际空间地块 | (0, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| load_lane | grain_depot | 装车粮路 | 装车粮路的实际空间地块 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| wagon_line | grain_depot | 三十车车列场 | 三十车车列场的实际空间地块 | (2, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| seal_shed | grain_depot | 验封棚 | 验封棚的实际空间地块 | (3, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| depot_gate | grain_depot | 仓门 | 仓门的实际空间地块 | (4, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| mule_stable | grain_depot | 骡马厩 | 骡马厩的实际空间地块 | (0, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| fodder_barn | grain_depot | 草料棚 | 草料棚的实际空间地块 | (1, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| medic_tent | grain_depot | 军医帐地 | 军医帐地的实际空间地块 | (2, 1) | clinic | [] | true / true | Assets/terrain/Li/clinic.json |
| dispatch_lane | grain_depot | 传令场通道 | 传令场通道的实际空间地块 | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| dispatch_yard | grain_depot | 传令场 | 传令场的实际空间地块 | (0, 2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| formation_lane | grain_depot | 编队通道 | 编队通道的实际空间地块 | (1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| picket_gate | grain_depot | 先遣哨门 | 先遣哨门的实际空间地块 | (2, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| picket_lane | grain_depot | 哨门外路 | 哨门外路的实际空间地块 | (3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| depot_outer | grain_depot | 出仓接道 | 出仓接道的实际空间地块 | (4, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| route_fork | grain_depot | 官岭分岔 | 官岭分岔的实际空间地块 | (5, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| ridge_path | grain_depot | 向岭口接近道 | 向岭口接近道的实际空间地块 | (6, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| official_road | grain_depot | 官道疑兵位 | 官道疑兵位的实际空间地块 | (6, -2) | road | [] | true / true | Assets/terrain/Li/road.json |
| depot_wall | grain_depot | 粮仓不可穿越外墙 | 粮仓不可穿越外墙的实际空间地块 | (-1, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| entry_wait | ridge_road | 岭口外候应路 | 岭口外候应路的实际空间地块 | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| ridge_entry | ridge_road | 山脊口接应位 | 山脊口接应位的实际空间地块 | (0, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| grain_yard__load_lane | grain_yard | load_lane | path | grain_yard 至 load_lane | 同区相邻路段 | [] | true / true |
| load_lane__wagon_line | load_lane | wagon_line | path | load_lane 至 wagon_line | 同区相邻路段 | [] | true / true |
| wagon_line__seal_shed | wagon_line | seal_shed | path | wagon_line 至 seal_shed | 同区相邻路段 | [] | true / true |
| seal_shed__depot_gate | seal_shed | depot_gate | path | seal_shed 至 depot_gate | 同区相邻路段 | [] | true / true |
| depot_gate__depot_outer | depot_gate | depot_outer | path | depot_gate 至 depot_outer | 同区相邻路段 | [] | true / true |
| depot_outer__route_fork | depot_outer | route_fork | path | depot_outer 至 route_fork | 同区相邻路段 | [] | true / true |
| route_fork__ridge_path | route_fork | ridge_path | path | route_fork 至 ridge_path | 同区相邻路段 | [] | true / true |
| grain_yard__mule_stable | grain_yard | mule_stable | path | grain_yard 至 mule_stable | 同区相邻路段 | [] | true / true |
| mule_stable__fodder_barn | mule_stable | fodder_barn | path | mule_stable 至 fodder_barn | 同区相邻路段 | [] | true / true |
| fodder_barn__picket_gate | fodder_barn | picket_gate | path | fodder_barn 至 picket_gate | 同区相邻路段 | [] | true / true |
| picket_gate__picket_lane | picket_gate | picket_lane | path | picket_gate 至 picket_lane | 同区相邻路段 | [] | true / true |
| picket_lane__depot_outer | picket_lane | depot_outer | path | picket_lane 至 depot_outer | 同区相邻路段 | [] | true / true |
| grain_yard__dispatch_lane | grain_yard | dispatch_lane | path | grain_yard 至 dispatch_lane | 同区相邻路段 | [] | true / true |
| dispatch_lane__dispatch_yard | dispatch_lane | dispatch_yard | path | dispatch_lane 至 dispatch_yard | 同区相邻路段 | [] | true / true |
| dispatch_lane__formation_lane | dispatch_lane | formation_lane | path | dispatch_lane 至 formation_lane | 同区相邻路段 | [] | true / true |
| formation_lane__medic_tent | formation_lane | medic_tent | path | formation_lane 至 medic_tent | 同区相邻路段 | [] | true / true |
| medic_tent__wagon_line | medic_tent | wagon_line | path | medic_tent 至 wagon_line | 同区相邻路段 | [] | true / true |
| wagon_line__picket_gate | wagon_line | picket_gate | path | wagon_line 至 picket_gate | 同区相邻路段 | [] | true / true |
| route_fork__official_road | route_fork | official_road | path | route_fork 至 official_road | 同区相邻路段 | [] | true / true |
| entry_wait__ridge_entry | entry_wait | ridge_entry | path | entry_wait 至 ridge_entry | 同区相邻路段 | [] | true / true |
| ridge_path__entry_wait | ridge_path | entry_wait | path | ridge_path 至 entry_wait | 区域边界接合 | [] | true / true |

```mermaid
flowchart LR
  G_grain_yard["起运粮场<br/>grain_yard<br/>(0, 0)"]
  G_load_lane["装车粮路<br/>load_lane<br/>(1, 0)"]
  G_wagon_line["三十车车列场<br/>wagon_line<br/>(2, 0)"]
  G_seal_shed["验封棚<br/>seal_shed<br/>(3, 0)"]
  G_depot_gate["仓门<br/>depot_gate<br/>(4, 0)"]
  G_mule_stable["骡马厩<br/>mule_stable<br/>(0, -1)"]
  G_fodder_barn["草料棚<br/>fodder_barn<br/>(1, -1)"]
  G_medic_tent["军医帐地<br/>medic_tent<br/>(2, 1)"]
  G_dispatch_lane["传令场通道<br/>dispatch_lane<br/>(0, 1)"]
  G_dispatch_yard["传令场<br/>dispatch_yard<br/>(0, 2)"]
  G_formation_lane["编队通道<br/>formation_lane<br/>(1, 1)"]
  G_picket_gate["先遣哨门<br/>picket_gate<br/>(2, -1)"]
  G_picket_lane["哨门外路<br/>picket_lane<br/>(3, -1)"]
  G_depot_outer["出仓接道<br/>depot_outer<br/>(4, -1)"]
  G_route_fork["官岭分岔<br/>route_fork<br/>(5, -1)"]
  G_ridge_path["向岭口接近道<br/>ridge_path<br/>(6, -1)"]
  G_official_road["官道疑兵位<br/>official_road<br/>(6, -2)"]
  G_depot_wall["粮仓不可穿越外墙<br/>depot_wall<br/>(-1, -1)"]
  G_entry_wait["岭口外候应路<br/>entry_wait<br/>(-1, 0)"]
  G_ridge_entry["山脊口接应位<br/>ridge_entry<br/>(0, 0)"]
  G_grain_yard ---|path| G_load_lane
  G_load_lane ---|path| G_wagon_line
  G_wagon_line ---|path| G_seal_shed
  G_seal_shed ---|path| G_depot_gate
  G_depot_gate ---|path| G_depot_outer
  G_depot_outer ---|path| G_route_fork
  G_route_fork ---|path| G_ridge_path
  G_grain_yard ---|path| G_mule_stable
  G_mule_stable ---|path| G_fodder_barn
  G_fodder_barn ---|path| G_picket_gate
  G_picket_gate ---|path| G_picket_lane
  G_picket_lane ---|path| G_depot_outer
  G_grain_yard ---|path| G_dispatch_lane
  G_dispatch_lane ---|path| G_dispatch_yard
  G_dispatch_lane ---|path| G_formation_lane
  G_formation_lane ---|path| G_medic_tent
  G_medic_tent ---|path| G_wagon_line
  G_wagon_line ---|path| G_picket_gate
  G_route_fork ---|path| G_official_road
  G_entry_wait ---|path| G_ridge_entry
  G_ridge_path ---|path| G_entry_wait
```

## Round 2

本轮新增16格与14边，已存在地区和动态状态不复位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| ridge_road | grain_route_graph | 山脊粮道 | 山脊粮道的有限道路与功能区域 | 1 | null | ridge_rise、wind_gap、guard_post_r、stack_approach、stack_hut、guard_post_two、slide_work、slide_wash、slide_far、camp_ridge、marker_lane、marker_row、spring_lane、spring_catch、spring_water、ridge_cliff |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ridge_rise | ridge_road | 上岭路 | 上岭路的实际空间地块 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| wind_gap | ridge_road | 风口 | 风口的实际空间地块 | (2, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| guard_post_r | ridge_road | 第一险要护岗位 | 第一险要护岗位的实际空间地块 | (2, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| stack_approach | ridge_road | 堆栈接近道 | 堆栈接近道的实际空间地块 | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| stack_hut | ridge_road | 岭顶中转堆栈 | 岭顶中转堆栈的实际空间地块 | (4, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| guard_post_two | ridge_road | 第二险要护岗位 | 第二险要护岗位的实际空间地块 | (4, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| slide_work | ridge_road | 塌方上游作业点 | 塌方上游作业点的实际空间地块 | (5, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| slide_wash | ridge_road | 塌方阻塞路段 | 塌方阻塞路段的实际空间地块 | (6, 0) | rubble | [] | true / false | Assets/terrain/Li/rubble.json |
| slide_far | ridge_road | 塌方下游接路 | 塌方下游接路的实际空间地块 | (7, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| camp_ridge | ridge_road | 岭腰夜营 | 岭腰夜营的实际空间地块 | (8, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| marker_lane | ridge_road | 前行标路 | 前行标路的实际空间地块 | (9, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| marker_row | ridge_road | 下岭路标排 | 下岭路标排的实际空间地块 | (10, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| spring_lane | ridge_road | 山溪引水小径 | 山溪引水小径的实际空间地块 | (8, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| spring_catch | ridge_road | 山溪岸台取水口 | 山溪岸台取水口的实际空间地块 | (8, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| spring_water | ridge_road | 山溪水体 | 山溪水体的实际空间地块 | (9, -2) | river | [] | true / false | Assets/terrain/Li/river.json |
| ridge_cliff | ridge_road | 塌方侧绝壁 | 塌方侧绝壁的实际空间地块 | (6, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ridge_entry__ridge_rise | ridge_entry | ridge_rise | path | ridge_entry 至 ridge_rise | 同区相邻路段 | [] | true / true |
| ridge_rise__wind_gap | ridge_rise | wind_gap | path | ridge_rise 至 wind_gap | 同区相邻路段 | [] | true / true |
| wind_gap__stack_approach | wind_gap | stack_approach | path | wind_gap 至 stack_approach | 同区相邻路段 | [] | true / true |
| stack_approach__stack_hut | stack_approach | stack_hut | path | stack_approach 至 stack_hut | 同区相邻路段 | [] | true / true |
| stack_hut__slide_work | stack_hut | slide_work | path | stack_hut 至 slide_work | 同区相邻路段 | [] | true / true |
| slide_work__slide_wash | slide_work | slide_wash | path | slide_work 至 slide_wash | 同区相邻路段 | [] | true / true |
| slide_wash__slide_far | slide_wash | slide_far | path | slide_wash 至 slide_far | 同区相邻路段 | [] | true / true |
| slide_far__camp_ridge | slide_far | camp_ridge | path | slide_far 至 camp_ridge | 同区相邻路段 | [] | true / true |
| camp_ridge__marker_lane | camp_ridge | marker_lane | path | camp_ridge 至 marker_lane | 同区相邻路段 | [] | true / true |
| marker_lane__marker_row | marker_lane | marker_row | path | marker_lane 至 marker_row | 同区相邻路段 | [] | true / true |
| wind_gap__guard_post_r | wind_gap | guard_post_r | path | wind_gap 至 guard_post_r | 同区相邻路段 | [] | true / true |
| stack_hut__guard_post_two | stack_hut | guard_post_two | path | stack_hut 至 guard_post_two | 同区相邻路段 | [] | true / true |
| camp_ridge__spring_lane | camp_ridge | spring_lane | path | camp_ridge 至 spring_lane | 同区相邻路段 | [] | true / true |
| spring_lane__spring_catch | spring_lane | spring_catch | path | spring_lane 至 spring_catch | 同区相邻路段 | [] | true / true |

```mermaid
flowchart LR
  G_ridge_rise["上岭路<br/>ridge_rise<br/>(1, 0)"]
  G_wind_gap["风口<br/>wind_gap<br/>(2, 0)"]
  G_guard_post_r["第一险要护岗位<br/>guard_post_r<br/>(2, -1)"]
  G_stack_approach["堆栈接近道<br/>stack_approach<br/>(3, 0)"]
  G_stack_hut["岭顶中转堆栈<br/>stack_hut<br/>(4, 0)"]
  G_guard_post_two["第二险要护岗位<br/>guard_post_two<br/>(4, -1)"]
  G_slide_work["塌方上游作业点<br/>slide_work<br/>(5, 0)"]
  G_slide_wash["塌方阻塞路段<br/>slide_wash<br/>(6, 0)"]
  G_slide_far["塌方下游接路<br/>slide_far<br/>(7, 0)"]
  G_camp_ridge["岭腰夜营<br/>camp_ridge<br/>(8, 0)"]
  G_marker_lane["前行标路<br/>marker_lane<br/>(9, 0)"]
  G_marker_row["下岭路标排<br/>marker_row<br/>(10, 0)"]
  G_spring_lane["山溪引水小径<br/>spring_lane<br/>(8, -1)"]
  G_spring_catch["山溪岸台取水口<br/>spring_catch<br/>(8, -2)"]
  G_spring_water["山溪水体<br/>spring_water<br/>(9, -2)"]
  G_ridge_cliff["塌方侧绝壁<br/>ridge_cliff<br/>(6, -1)"]
  G_ridge_entry ---|path| G_ridge_rise
  G_ridge_rise ---|path| G_wind_gap
  G_wind_gap ---|path| G_stack_approach
  G_stack_approach ---|path| G_stack_hut
  G_stack_hut ---|path| G_slide_work
  G_slide_work ---|path| G_slide_wash
  G_slide_wash ---|path| G_slide_far
  G_slide_far ---|path| G_camp_ridge
  G_camp_ridge ---|path| G_marker_lane
  G_marker_lane ---|path| G_marker_row
  G_wind_gap ---|path| G_guard_post_r
  G_stack_hut ---|path| G_guard_post_two
  G_camp_ridge ---|path| G_spring_lane
  G_spring_lane ---|path| G_spring_catch
```

## Round 3

本轮新增16格与14边，已存在地区和动态状态不复位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| river_ford | grain_route_graph | 渡口区 | 渡口区的有限道路与功能区域 | 1 | null | ford_south、clear_gap、ferry_raft、river_near、river_mid、river_far、ford_north、stack_lane、ford_stack、medic_point_f、fight_line、ambush_bluff、bluff_wall、wreck_row、river_sink、deep_river |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ford_south | river_ford | 南岸待渡场 | 南岸待渡场的实际空间地块 | (0, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| clear_gap | river_ford | 南岸上筏清障通道 | 南岸上筏清障通道的实际空间地块 | (0, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| ferry_raft | river_ford | 南岸渡筏泊位 | 南岸渡筏泊位的实际空间地块 | (0, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| river_near | river_ford | 南半河筏行段 | 南半河筏行段的实际空间地块 | (0, -3) | river | ["raft_only"] | true / true | Assets/terrain/Li/river.json |
| river_mid | river_ford | 中流筏行段 | 中流筏行段的实际空间地块 | (0, -4) | river | ["raft_only"] | true / true | Assets/terrain/Li/river.json |
| river_far | river_ford | 北半河筏行段 | 北半河筏行段的实际空间地块 | (0, -5) | river | ["raft_only"] | true / true | Assets/terrain/Li/river.json |
| ford_north | river_ford | 北岸泊位 | 北岸泊位的实际空间地块 | (0, -6) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| stack_lane | river_ford | 北岸入堆场粮路 | 北岸入堆场粮路的实际空间地块 | (1, -6) | road | [] | true / true | Assets/terrain/Li/road.json |
| ford_stack | river_ford | 北岸渡口堆场 | 北岸渡口堆场的实际空间地块 | (2, -6) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| medic_point_f | river_ford | 北岸渡口医点 | 北岸渡口医点的实际空间地块 | (2, -7) | clinic | [] | true / true | Assets/terrain/Li/clinic.json |
| fight_line | river_ford | 南岸接战线 | 南岸接战线的实际空间地块 | (-1, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| ambush_bluff | river_ford | 伏兵崖口站立台 | 伏兵崖口站立台的实际空间地块 | (-2, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| bluff_wall | river_ford | 伏兵台外陡崖 | 伏兵台外陡崖的实际空间地块 | (-2, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| wreck_row | river_ford | 南岸残车检视滩 | 南岸残车检视滩的实际空间地块 | (1, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| river_sink | river_ford | 中流侧沉没遗留位 | 中流侧沉没遗留位的实际空间地块 | (1, -4) | river | ["sunk_objects_only"] | true / false | Assets/terrain/Li/river.json |
| deep_river | river_ford | 主航道之外深水 | 主航道之外深水的实际空间地块 | (-1, -4) | river | [] | true / false | Assets/terrain/Li/river.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ford_south__clear_gap | ford_south | clear_gap | path | ford_south 至 clear_gap | 同区相邻路段 | [] | true / true |
| clear_gap__ferry_raft | clear_gap | ferry_raft | path | clear_gap 至 ferry_raft | 同区相邻路段 | [] | true / true |
| ford_north__stack_lane | ford_north | stack_lane | path | ford_north 至 stack_lane | 同区相邻路段 | [] | true / true |
| stack_lane__ford_stack | stack_lane | ford_stack | path | stack_lane 至 ford_stack | 同区相邻路段 | [] | true / true |
| ford_stack__medic_point_f | ford_stack | medic_point_f | path | ford_stack 至 medic_point_f | 同区相邻路段 | [] | true / true |
| ford_south__fight_line | ford_south | fight_line | path | ford_south 至 fight_line | 同区相邻路段 | [] | true / true |
| fight_line__ambush_bluff | fight_line | ambush_bluff | path | fight_line 至 ambush_bluff | 同区相邻路段 | [] | true / true |
| ford_south__wreck_row | ford_south | wreck_row | path | ford_south 至 wreck_row | 同区相邻路段 | [] | true / true |
| ferry_raft__river_near | ferry_raft | river_near | waterway | ferry_raft 至 river_near | 同区相邻路段 | ["raft_only"] | true / true |
| river_near__river_mid | river_near | river_mid | waterway | river_near 至 river_mid | 同区相邻路段 | ["raft_only"] | true / true |
| river_mid__river_far | river_mid | river_far | waterway | river_mid 至 river_far | 同区相邻路段 | ["raft_only"] | true / true |
| river_far__ford_north | river_far | ford_north | waterway | river_far 至 ford_north | 同区相邻路段 | ["raft_only"] | true / true |
| river_mid__river_sink | river_mid | river_sink | accident | river_mid 至 river_sink | 同区相邻路段 | ["sunk_objects_only"] | true / true |
| marker_row__ford_south | marker_row | ford_south | path | marker_row 至 ford_south | 区域边界接合 | [] | true / true |

```mermaid
flowchart LR
  G_ford_south["南岸待渡场<br/>ford_south<br/>(0, 0)"]
  G_clear_gap["南岸上筏清障通道<br/>clear_gap<br/>(0, -1)"]
  G_ferry_raft["南岸渡筏泊位<br/>ferry_raft<br/>(0, -2)"]
  G_river_near["南半河筏行段<br/>river_near<br/>(0, -3)"]
  G_river_mid["中流筏行段<br/>river_mid<br/>(0, -4)"]
  G_river_far["北半河筏行段<br/>river_far<br/>(0, -5)"]
  G_ford_north["北岸泊位<br/>ford_north<br/>(0, -6)"]
  G_stack_lane["北岸入堆场粮路<br/>stack_lane<br/>(1, -6)"]
  G_ford_stack["北岸渡口堆场<br/>ford_stack<br/>(2, -6)"]
  G_medic_point_f["北岸渡口医点<br/>medic_point_f<br/>(2, -7)"]
  G_fight_line["南岸接战线<br/>fight_line<br/>(-1, 0)"]
  G_ambush_bluff["伏兵崖口站立台<br/>ambush_bluff<br/>(-2, 0)"]
  G_bluff_wall["伏兵台外陡崖<br/>bluff_wall<br/>(-2, -1)"]
  G_wreck_row["南岸残车检视滩<br/>wreck_row<br/>(1, 0)"]
  G_river_sink["中流侧沉没遗留位<br/>river_sink<br/>(1, -4)"]
  G_deep_river["主航道之外深水<br/>deep_river<br/>(-1, -4)"]
  G_ford_south ---|path| G_clear_gap
  G_clear_gap ---|path| G_ferry_raft
  G_ford_north ---|path| G_stack_lane
  G_stack_lane ---|path| G_ford_stack
  G_ford_stack ---|path| G_medic_point_f
  G_ford_south ---|path| G_fight_line
  G_fight_line ---|path| G_ambush_bluff
  G_ford_south ---|path| G_wreck_row
  G_ferry_raft ---|waterway| G_river_near
  G_river_near ---|waterway| G_river_mid
  G_river_mid ---|waterway| G_river_far
  G_river_far ---|waterway| G_ford_north
  G_river_mid ---|accident| G_river_sink
  G_marker_row ---|path| G_ford_south
```

## Round 4

本轮新增20格与19边，已存在地区和动态状态不复位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| river_ford | grain_route_graph | 渡口区 | 渡口区的有限道路与功能区域 | 1 | null | side_path、side_approach、side_gate、side_zhai、main_zhai |
| front_camp | grain_route_graph | 前线大营 | 前线大营的有限道路与功能区域 | 1 | null | branch_gully、gully_lane、night_camp_g、night_road、dawn_turn、outpost_pick、gate_approach、gate_pick、false_entry、false_trail、front_gate、camp_entry、med_lane、medic_front、camp_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| side_path | river_ford | 偏寨接近山径 | 偏寨接近山径的实际空间地块 | (3, -6) | road | [] | true / true | Assets/terrain/Li/road.json |
| side_approach | river_ford | 偏寨外接道 | 偏寨外接道的实际空间地块 | (3, -7) | road | [] | true / true | Assets/terrain/Li/road.json |
| side_gate | river_ford | 偏寨口 | 偏寨口的实际空间地块 | (3, -8) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| side_zhai | river_ford | 佯攻目标偏寨 | 佯攻目标偏寨的实际空间地块 | (2, -8) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| main_zhai | river_ford | 隔谷敌主寨远景 | 隔谷敌主寨远景的实际空间地块 | (5, -8) | ridge | [] | true / false | Assets/terrain/Li/ridge.json |
| branch_gully | front_camp | 干谷入口 | 干谷入口的实际空间地块 | (0, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| gully_lane | front_camp | 干谷行进段 | 干谷行进段的实际空间地块 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_camp_g | front_camp | 谷口夜营 | 谷口夜营的实际空间地块 | (2, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| night_road | front_camp | 谷口夜行路 | 谷口夜行路的实际空间地块 | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| dawn_turn | front_camp | 拂晓营外转路 | 拂晓营外转路的实际空间地块 | (4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| outpost_pick | front_camp | 前线外围验引哨 | 前线外围验引哨的实际空间地块 | (5, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| gate_approach | front_camp | 营外接近道 | 营外接近道的实际空间地块 | (6, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| gate_pick | front_camp | 营外闸道 | 营外闸道的实际空间地块 | (7, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| false_entry | front_camp | 疑道岔路 | 疑道岔路的实际空间地块 | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| false_trail | front_camp | 佯攻疑道口 | 佯攻疑道口的实际空间地块 | (0, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| front_gate | front_camp | 前线营门 | 前线营门的实际空间地块 | (8, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| camp_entry | front_camp | 营内入口廊 | 营内入口廊的实际空间地块 | (9, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| med_lane | front_camp | 营内医送道 | 营内医送道的实际空间地块 | (8, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| medic_front | front_camp | 营中医所 | 营中医所的实际空间地块 | (8, 2) | clinic | [] | true / true | Assets/terrain/Li/clinic.json |
| camp_wall | front_camp | 營墙不可穿越 | 營墙不可穿越的实际空间地块 | (7, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ford_stack__side_path | ford_stack | side_path | path | ford_stack 至 side_path | 同区相邻路段 | [] | true / true |
| side_path__side_approach | side_path | side_approach | path | side_path 至 side_approach | 同区相邻路段 | [] | true / true |
| side_approach__side_gate | side_approach | side_gate | path | side_approach 至 side_gate | 同区相邻路段 | [] | true / true |
| side_gate__side_zhai | side_gate | side_zhai | path | side_gate 至 side_zhai | 同区相邻路段 | [] | true / true |
| branch_gully__gully_lane | branch_gully | gully_lane | path | branch_gully 至 gully_lane | 同区相邻路段 | [] | true / true |
| gully_lane__night_camp_g | gully_lane | night_camp_g | path | gully_lane 至 night_camp_g | 同区相邻路段 | [] | true / true |
| night_camp_g__night_road | night_camp_g | night_road | path | night_camp_g 至 night_road | 同区相邻路段 | [] | true / true |
| night_road__dawn_turn | night_road | dawn_turn | path | night_road 至 dawn_turn | 同区相邻路段 | [] | true / true |
| dawn_turn__outpost_pick | dawn_turn | outpost_pick | path | dawn_turn 至 outpost_pick | 同区相邻路段 | [] | true / true |
| outpost_pick__gate_approach | outpost_pick | gate_approach | path | outpost_pick 至 gate_approach | 同区相邻路段 | [] | true / true |
| gate_approach__gate_pick | gate_approach | gate_pick | path | gate_approach 至 gate_pick | 同区相邻路段 | [] | true / true |
| gate_pick__front_gate | gate_pick | front_gate | path | gate_pick 至 front_gate | 同区相邻路段 | [] | true / true |
| front_gate__camp_entry | front_gate | camp_entry | path | front_gate 至 camp_entry | 同区相邻路段 | [] | true / true |
| camp_entry__med_lane | camp_entry | med_lane | path | camp_entry 至 med_lane | 同区相邻路段 | [] | true / true |
| med_lane__medic_front | med_lane | medic_front | path | med_lane 至 medic_front | 同区相邻路段 | [] | true / true |
| branch_gully__false_entry | branch_gully | false_entry | path | branch_gully 至 false_entry | 同区相邻路段 | [] | true / true |
| false_entry__false_trail | false_entry | false_trail | path | false_entry 至 false_trail | 同区相邻路段 | [] | true / true |
| ford_stack__branch_gully | ford_stack | branch_gully | path | ford_stack 至 branch_gully | 区域边界接合 | [] | true / true |
| false_trail__side_approach | false_trail | side_approach | path | false_trail 至 side_approach | 区域边界接合 | [] | true / true |

```mermaid
flowchart LR
  G_side_path["偏寨接近山径<br/>side_path<br/>(3, -6)"]
  G_side_approach["偏寨外接道<br/>side_approach<br/>(3, -7)"]
  G_side_gate["偏寨口<br/>side_gate<br/>(3, -8)"]
  G_side_zhai["佯攻目标偏寨<br/>side_zhai<br/>(2, -8)"]
  G_main_zhai["隔谷敌主寨远景<br/>main_zhai<br/>(5, -8)"]
  G_branch_gully["干谷入口<br/>branch_gully<br/>(0, 0)"]
  G_gully_lane["干谷行进段<br/>gully_lane<br/>(1, 0)"]
  G_night_camp_g["谷口夜营<br/>night_camp_g<br/>(2, 0)"]
  G_night_road["谷口夜行路<br/>night_road<br/>(3, 0)"]
  G_dawn_turn["拂晓营外转路<br/>dawn_turn<br/>(4, 0)"]
  G_outpost_pick["前线外围验引哨<br/>outpost_pick<br/>(5, 0)"]
  G_gate_approach["营外接近道<br/>gate_approach<br/>(6, 0)"]
  G_gate_pick["营外闸道<br/>gate_pick<br/>(7, 0)"]
  G_false_entry["疑道岔路<br/>false_entry<br/>(0, 1)"]
  G_false_trail["佯攻疑道口<br/>false_trail<br/>(0, 2)"]
  G_front_gate["前线营门<br/>front_gate<br/>(8, 0)"]
  G_camp_entry["营内入口廊<br/>camp_entry<br/>(9, 0)"]
  G_med_lane["营内医送道<br/>med_lane<br/>(8, 1)"]
  G_medic_front["营中医所<br/>medic_front<br/>(8, 2)"]
  G_camp_wall["營墙不可穿越<br/>camp_wall<br/>(7, -1)"]
  G_ford_stack ---|path| G_side_path
  G_side_path ---|path| G_side_approach
  G_side_approach ---|path| G_side_gate
  G_side_gate ---|path| G_side_zhai
  G_branch_gully ---|path| G_gully_lane
  G_gully_lane ---|path| G_night_camp_g
  G_night_camp_g ---|path| G_night_road
  G_night_road ---|path| G_dawn_turn
  G_dawn_turn ---|path| G_outpost_pick
  G_outpost_pick ---|path| G_gate_approach
  G_gate_approach ---|path| G_gate_pick
  G_gate_pick ---|path| G_front_gate
  G_front_gate ---|path| G_camp_entry
  G_camp_entry ---|path| G_med_lane
  G_med_lane ---|path| G_medic_front
  G_branch_gully ---|path| G_false_entry
  G_false_entry ---|path| G_false_trail
  G_ford_stack ---|path| G_branch_gully
  G_false_trail ---|path| G_side_approach
```

## Round 5

本轮新增10格与9边，已存在地区和动态状态不复位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| front_camp | grain_route_graph | 前线大营 | 前线大营的有限道路与功能区域 | 1 | null | granary_lane、front_granary、muster_field、attack_lane、forward_line、breach_zhai、camp_square、report_yard、watch_tower_f、front_cliff |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| granary_lane | front_camp | 营仓接粮道 | 营仓接粮道的实际空间地块 | (10, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| front_granary | front_camp | 前线营仓 | 前线营仓的实际空间地块 | (10, 1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| muster_field | front_camp | 反击校场 | 反击校场的实际空间地块 | (9, -1) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| attack_lane | front_camp | 反击出营路 | 反击出营路的实际空间地块 | (10, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| forward_line | front_camp | 敌前接战线 | 敌前接战线的实际空间地块 | (11, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| breach_zhai | front_camp | 前线敌营破寨场 | 前线敌营破寨场的实际空间地块 | (12, -1) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| camp_square | front_camp | 营内事务场 | 营内事务场的实际空间地块 | (9, 1) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| report_yard | front_camp | 战报编修归档场 | 战报编修归档场的实际空间地块 | (9, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| watch_tower_f | front_camp | 前线瞭望塔 | 前线瞭望塔的实际空间地块 | (9, -2) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| front_cliff | front_camp | 反击路侧绝壁 | 反击路侧绝壁的实际空间地块 | (11, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| camp_entry__granary_lane | camp_entry | granary_lane | path | camp_entry 至 granary_lane | 同区相邻路段 | [] | true / true |
| granary_lane__front_granary | granary_lane | front_granary | path | granary_lane 至 front_granary | 同区相邻路段 | [] | true / true |
| camp_entry__muster_field | camp_entry | muster_field | path | camp_entry 至 muster_field | 同区相邻路段 | [] | true / true |
| muster_field__attack_lane | muster_field | attack_lane | path | muster_field 至 attack_lane | 同区相邻路段 | [] | true / true |
| attack_lane__forward_line | attack_lane | forward_line | path | attack_lane 至 forward_line | 同区相邻路段 | [] | true / true |
| forward_line__breach_zhai | forward_line | breach_zhai | path | forward_line 至 breach_zhai | 同区相邻路段 | [] | true / true |
| camp_entry__camp_square | camp_entry | camp_square | path | camp_entry 至 camp_square | 同区相邻路段 | [] | true / true |
| camp_square__report_yard | camp_square | report_yard | path | camp_square 至 report_yard | 同区相邻路段 | [] | true / true |
| muster_field__watch_tower_f | muster_field | watch_tower_f | path | muster_field 至 watch_tower_f | 同区相邻路段 | [] | true / true |

```mermaid
flowchart LR
  G_granary_lane["营仓接粮道<br/>granary_lane<br/>(10, 0)"]
  G_front_granary["前线营仓<br/>front_granary<br/>(10, 1)"]
  G_muster_field["反击校场<br/>muster_field<br/>(9, -1)"]
  G_attack_lane["反击出营路<br/>attack_lane<br/>(10, -1)"]
  G_forward_line["敌前接战线<br/>forward_line<br/>(11, -1)"]
  G_breach_zhai["前线敌营破寨场<br/>breach_zhai<br/>(12, -1)"]
  G_camp_square["营内事务场<br/>camp_square<br/>(9, 1)"]
  G_report_yard["战报编修归档场<br/>report_yard<br/>(9, 2)"]
  G_watch_tower_f["前线瞭望塔<br/>watch_tower_f<br/>(9, -2)"]
  G_front_cliff["反击路侧绝壁<br/>front_cliff<br/>(11, -2)"]
  G_camp_entry ---|path| G_granary_lane
  G_granary_lane ---|path| G_front_granary
  G_camp_entry ---|path| G_muster_field
  G_muster_field ---|path| G_attack_lane
  G_attack_lane ---|path| G_forward_line
  G_forward_line ---|path| G_breach_zhai
  G_camp_entry ---|path| G_camp_square
  G_camp_square ---|path| G_report_yard
  G_muster_field ---|path| G_watch_tower_f
```
