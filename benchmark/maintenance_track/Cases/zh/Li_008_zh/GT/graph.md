# Li_008：Graph 拆解

- Graph 根：`tide_wharf_graph`；名称：潮夜码头地图；说明：潮夜货栈疑案案例的初始空地图；`asset_path`：`null`
- Initial：三个难度仅根与空connections。

四个区域内均为有限平顶六边格，cell_size=1；连接只接相邻格，跨区边连接边界道路。首轮实际使用的前后门外侧、巡更道和证物房提前提供，第二轮实际使用的更鼓与泥滩提前提供，不等待后轮才出现。墙、深水不可进入且无穿越连接。潮尺与泊位使用可站立岸台，不把水体本身当道路。调查期间处于退潮窗口，未叙述涨潮时不擅自增加封路事件。

货栈真正内区为 inner_entry、stack_inner、stack_store、back_inner，仅有 front_search_entry（seal_door→inner_entry）、back_search_entry（back_gate→back_inner）两条出入口，初态开放供货主盘库；官差首轮在外侧分别封闭，获准开拆后才可逐条开放再进入。seal_door、back_gate、stack_front 与绕行巷均是外部，不因贴封禁止外部勘验。押所门外和 gaol_inner 内室分格；暗棚 hidden_shed 不再借整个泥滩冒充。

## Round 1

本轮新增 43 个格位、42 条连接；既有地理与动态封控状态保留，不重置。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| wharf_quay | tide_wharf_graph | 码头泊位区 | 码头泊位区的有限邻接道路与功能房间 | 1 | null | stack_front、front_quay_lane、quay_lane、berth_row、crane_lane、crane_deck、office_entry、tally_office、statement_a、statement_b、statement_c、office_road、yamen_post、gauge_lane、tide_gauge、mooring_stones、plank_way、fish_lane、fish_stalls、gate_lane、gate_house、lantern_post、quay_wall、quay_water |
| warehouse_row | tide_wharf_graph | 货栈街 | 货栈街的有限邻接道路与功能房间 | 1 | null | seal_door、inner_entry、stack_inner、back_inner、stack_store、back_gate、front_out_lane、stack_alley、outer_mid、back_lane、patrol_start、night_beat、night_mid、watch_nook、shrine_step、stack_wall |
| ferry_cross | tide_wharf_graph | 渡口与证物衙舍 | 渡口与证物衙舍的有限邻接道路与功能房间 | 1 | null | justice_entry、evidence_entry、evidence_room |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| stack_front | wharf_quay | 货栈前庭 | 货栈前庭的实际空间格位 | (0, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| front_quay_lane | wharf_quay | 栈前接泊位路 | 栈前接泊位路的实际空间格位 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| quay_lane | wharf_quay | 泊位前路 | 泊位前路的实际空间格位 | (2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| berth_row | wharf_quay | 泊位排 | 泊位排的实际空间格位 | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| crane_lane | wharf_quay | 吊台接近道 | 吊台接近道的实际空间格位 | (4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| crane_deck | wharf_quay | 桥吊作业台 | 桥吊作业台的实际空间格位 | (5, 0) | workshop | [] | true / true | Assets/terrain/Li/workshop.json |
| office_entry | wharf_quay | 账房前廊 | 账房前廊的实际空间格位 | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| tally_office | wharf_quay | 账房 | 账房的实际空间格位 | (0, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| statement_a | wharf_quay | 独立录供甲室 | 独立录供甲室的实际空间格位 | (1, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| statement_b | wharf_quay | 独立录供乙室 | 独立录供乙室的实际空间格位 | (0, 3) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| statement_c | wharf_quay | 独立录供丙室 | 独立录供丙室的实际空间格位 | (-1, 3) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| office_road | wharf_quay | 岗亭接近路 | 岗亭接近路的实际空间格位 | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| yamen_post | wharf_quay | 衙署岗亭 | 衙署岗亭的实际空间格位 | (-2, 0) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| gauge_lane | wharf_quay | 潮尺岸道 | 潮尺岸道的实际空间格位 | (3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| tide_gauge | wharf_quay | 潮位尺岸台 | 潮位尺岸台的实际空间格位 | (3, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| mooring_stones | wharf_quay | 系船石岸台 | 系船石岸台的实际空间格位 | (5, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| plank_way | wharf_quay | 跳板道 | 跳板道的实际空间格位 | (3, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| fish_lane | wharf_quay | 鱼市接近道 | 鱼市接近道的实际空间格位 | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| fish_stalls | wharf_quay | 鱼市摊 | 鱼市摊的实际空间格位 | (0, -2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| gate_lane | wharf_quay | 闸口前路 | 闸口前路的实际空间格位 | (-1, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| gate_house | wharf_quay | 闸口房 | 闸口房的实际空间格位 | (-2, -1) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| lantern_post | wharf_quay | 灯杆位 | 灯杆位的实际空间格位 | (-1, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| quay_wall | wharf_quay | 不可翻越码头石墙 | 不可翻越码头石墙的实际空间格位 | (-3, 0) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| quay_water | wharf_quay | 潮尺外深水 | 潮尺外深水的实际空间格位 | (4, -2) | river | [] | true / false | Assets/terrain/Li/river.json |
| seal_door | warehouse_row | 货栈前门外封门庭 | 货栈前门外封门庭的实际空间格位 | (-3, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| inner_entry | warehouse_row | 货栈前门内廊 | 货栈前门内廊的实际空间格位 | (-2, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| stack_inner | warehouse_row | 货栈内部货台 | 货栈内部货台的实际空间格位 | (-1, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| back_inner | warehouse_row | 货栈后门内廊 | 货栈后门内廊的实际空间格位 | (0, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| stack_store | warehouse_row | 货栈内部存箱位 | 货栈内部存箱位的实际空间格位 | (-1, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| back_gate | warehouse_row | 货栈后门外侧 | 货栈后门外侧的实际空间格位 | (1, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| front_out_lane | warehouse_row | 前门外绕行道 | 前门外绕行道的实际空间格位 | (-3, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| stack_alley | warehouse_row | 货栈巷 | 货栈巷的实际空间格位 | (-2, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| outer_mid | warehouse_row | 栈侧绕行道 | 栈侧绕行道的实际空间格位 | (-1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| back_lane | warehouse_row | 后门外接近路 | 后门外接近路的实际空间格位 | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| patrol_start | warehouse_row | 巡更接近段 | 巡更接近段的实际空间格位 | (0, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_beat | warehouse_row | 巡更道 | 巡更道的实际空间格位 | (1, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_mid | warehouse_row | 巡更中段 | 巡更中段的实际空间格位 | (2, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| watch_nook | warehouse_row | 更夫歇脚处 | 更夫歇脚处的实际空间格位 | (3, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| shrine_step | warehouse_row | 石阶小庙 | 石阶小庙的实际空间格位 | (3, 1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| stack_wall | warehouse_row | 货栈外墙 | 货栈外墙的实际空间格位 | (-2, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| justice_entry | ferry_cross | 证物衙舍外路 | 证物衙舍外路的实际空间格位 | (-2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| evidence_entry | ferry_cross | 证物房门廊 | 证物房门廊的实际空间格位 | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| evidence_room | ferry_cross | 独立证物房 | 独立证物房的实际空间格位 | (0, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| stack_front__front_quay_lane | stack_front | front_quay_lane | path | stack_front 至 front_quay_lane | 区域内相邻通路 | [] | true / true |
| front_quay_lane__quay_lane | front_quay_lane | quay_lane | path | front_quay_lane 至 quay_lane | 区域内相邻通路 | [] | true / true |
| quay_lane__berth_row | quay_lane | berth_row | path | quay_lane 至 berth_row | 区域内相邻通路 | [] | true / true |
| berth_row__crane_lane | berth_row | crane_lane | path | berth_row 至 crane_lane | 区域内相邻通路 | [] | true / true |
| crane_lane__crane_deck | crane_lane | crane_deck | path | crane_lane 至 crane_deck | 区域内相邻通路 | [] | true / true |
| crane_deck__mooring_stones | crane_deck | mooring_stones | path | crane_deck 至 mooring_stones | 区域内相邻通路 | [] | true / true |
| stack_front__office_entry | stack_front | office_entry | path | stack_front 至 office_entry | 区域内相邻通路 | [] | true / true |
| office_entry__tally_office | office_entry | tally_office | path | office_entry 至 tally_office | 区域内相邻通路 | [] | true / true |
| stack_front__office_road | stack_front | office_road | path | stack_front 至 office_road | 区域内相邻通路 | [] | true / true |
| office_road__yamen_post | office_road | yamen_post | path | office_road 至 yamen_post | 区域内相邻通路 | [] | true / true |
| berth_row__gauge_lane | berth_row | gauge_lane | path | berth_row 至 gauge_lane | 区域内相邻通路 | [] | true / true |
| gauge_lane__tide_gauge | gauge_lane | tide_gauge | path | gauge_lane 至 tide_gauge | 区域内相邻通路 | [] | true / true |
| berth_row__plank_way | berth_row | plank_way | path | berth_row 至 plank_way | 区域内相邻通路 | [] | true / true |
| stack_front__fish_lane | stack_front | fish_lane | path | stack_front 至 fish_lane | 区域内相邻通路 | [] | true / true |
| fish_lane__fish_stalls | fish_lane | fish_stalls | path | fish_lane 至 fish_stalls | 区域内相邻通路 | [] | true / true |
| fish_stalls__gate_lane | fish_stalls | gate_lane | path | fish_stalls 至 gate_lane | 区域内相邻通路 | [] | true / true |
| gate_lane__gate_house | gate_lane | gate_house | path | gate_lane 至 gate_house | 区域内相邻通路 | [] | true / true |
| gate_house__yamen_post | gate_house | yamen_post | path | gate_house 至 yamen_post | 区域内相邻通路 | [] | true / true |
| stack_front__lantern_post | stack_front | lantern_post | path | stack_front 至 lantern_post | 区域内相邻通路 | [] | true / true |
| lantern_post__office_road | lantern_post | office_road | path | lantern_post 至 office_road | 区域内相邻通路 | [] | true / true |
| seal_door__front_out_lane | seal_door | front_out_lane | path | seal_door 至 front_out_lane | 区域内相邻通路 | [] | true / true |
| front_out_lane__stack_alley | front_out_lane | stack_alley | path | front_out_lane 至 stack_alley | 区域内相邻通路 | [] | true / true |
| stack_alley__outer_mid | stack_alley | outer_mid | path | stack_alley 至 outer_mid | 区域内相邻通路 | [] | true / true |
| outer_mid__back_lane | outer_mid | back_lane | path | outer_mid 至 back_lane | 区域内相邻通路 | [] | true / true |
| back_lane__back_gate | back_lane | back_gate | path | back_lane 至 back_gate | 区域内相邻通路 | [] | true / true |
| inner_entry__stack_inner | inner_entry | stack_inner | path | inner_entry 至 stack_inner | 区域内相邻通路 | [] | true / true |
| stack_inner__back_inner | stack_inner | back_inner | path | stack_inner 至 back_inner | 区域内相邻通路 | [] | true / true |
| stack_inner__stack_store | stack_inner | stack_store | path | stack_inner 至 stack_store | 区域内相邻通路 | [] | true / true |
| back_lane__patrol_start | back_lane | patrol_start | path | back_lane 至 patrol_start | 区域内相邻通路 | [] | true / true |
| patrol_start__night_beat | patrol_start | night_beat | path | patrol_start 至 night_beat | 区域内相邻通路 | [] | true / true |
| night_beat__night_mid | night_beat | night_mid | path | night_beat 至 night_mid | 区域内相邻通路 | [] | true / true |
| night_mid__watch_nook | night_mid | watch_nook | path | night_mid 至 watch_nook | 区域内相邻通路 | [] | true / true |
| watch_nook__shrine_step | watch_nook | shrine_step | path | watch_nook 至 shrine_step | 区域内相邻通路 | [] | true / true |
| justice_entry__evidence_entry | justice_entry | evidence_entry | path | justice_entry 至 evidence_entry | 区域内相邻通路 | [] | true / true |
| evidence_entry__evidence_room | evidence_entry | evidence_room | path | evidence_entry 至 evidence_room | 区域内相邻通路 | [] | true / true |
| tally_office__statement_a | tally_office | statement_a | path | tally_office 至 statement_a | 区域内相邻通路 | [] | true / true |
| tally_office__statement_b | tally_office | statement_b | path | tally_office 至 statement_b | 区域内相邻通路 | [] | true / true |
| tally_office__statement_c | tally_office | statement_c | path | tally_office 至 statement_c | 区域内相邻通路 | [] | true / true |
| front_search_entry | seal_door | inner_entry | gate | seal_door 至 inner_entry | 区域内相邻通路 | [] | true / true |
| back_search_entry | back_gate | back_inner | gate | back_gate 至 back_inner | 区域内相邻通路 | [] | true / true |
| stack_front__seal_door | stack_front | seal_door | path | stack_front 至 seal_door | 区域边界道路接合 | [] | true / true |
| yamen_post__justice_entry | yamen_post | justice_entry | path | yamen_post 至 justice_entry | 区域边界道路接合 | [] | true / true |

```mermaid
flowchart LR
  G_stack_front["货栈前庭<br/>stack_front<br/>(0, 0)"]
  G_front_quay_lane["栈前接泊位路<br/>front_quay_lane<br/>(1, 0)"]
  G_quay_lane["泊位前路<br/>quay_lane<br/>(2, 0)"]
  G_berth_row["泊位排<br/>berth_row<br/>(3, 0)"]
  G_crane_lane["吊台接近道<br/>crane_lane<br/>(4, 0)"]
  G_crane_deck["桥吊作业台<br/>crane_deck<br/>(5, 0)"]
  G_office_entry["账房前廊<br/>office_entry<br/>(0, 1)"]
  G_tally_office["账房<br/>tally_office<br/>(0, 2)"]
  G_statement_a["独立录供甲室<br/>statement_a<br/>(1, 2)"]
  G_statement_b["独立录供乙室<br/>statement_b<br/>(0, 3)"]
  G_statement_c["独立录供丙室<br/>statement_c<br/>(-1, 3)"]
  G_office_road["岗亭接近路<br/>office_road<br/>(-1, 0)"]
  G_yamen_post["衙署岗亭<br/>yamen_post<br/>(-2, 0)"]
  G_gauge_lane["潮尺岸道<br/>gauge_lane<br/>(3, -1)"]
  G_tide_gauge["潮位尺岸台<br/>tide_gauge<br/>(3, -2)"]
  G_mooring_stones["系船石岸台<br/>mooring_stones<br/>(5, -1)"]
  G_plank_way["跳板道<br/>plank_way<br/>(3, 1)"]
  G_fish_lane["鱼市接近道<br/>fish_lane<br/>(0, -1)"]
  G_fish_stalls["鱼市摊<br/>fish_stalls<br/>(0, -2)"]
  G_gate_lane["闸口前路<br/>gate_lane<br/>(-1, -1)"]
  G_gate_house["闸口房<br/>gate_house<br/>(-2, -1)"]
  G_lantern_post["灯杆位<br/>lantern_post<br/>(-1, 1)"]
  G_quay_wall["不可翻越码头石墙<br/>quay_wall<br/>(-3, 0)"]
  G_quay_water["潮尺外深水<br/>quay_water<br/>(4, -2)"]
  G_seal_door["货栈前门外封门庭<br/>seal_door<br/>(-3, 0)"]
  G_inner_entry["货栈前门内廊<br/>inner_entry<br/>(-2, 0)"]
  G_stack_inner["货栈内部货台<br/>stack_inner<br/>(-1, 0)"]
  G_back_inner["货栈后门内廊<br/>back_inner<br/>(0, 0)"]
  G_stack_store["货栈内部存箱位<br/>stack_store<br/>(-1, -1)"]
  G_back_gate["货栈后门外侧<br/>back_gate<br/>(1, 0)"]
  G_front_out_lane["前门外绕行道<br/>front_out_lane<br/>(-3, 1)"]
  G_stack_alley["货栈巷<br/>stack_alley<br/>(-2, 1)"]
  G_outer_mid["栈侧绕行道<br/>outer_mid<br/>(-1, 1)"]
  G_back_lane["后门外接近路<br/>back_lane<br/>(0, 1)"]
  G_patrol_start["巡更接近段<br/>patrol_start<br/>(0, 2)"]
  G_night_beat["巡更道<br/>night_beat<br/>(1, 2)"]
  G_night_mid["巡更中段<br/>night_mid<br/>(2, 2)"]
  G_watch_nook["更夫歇脚处<br/>watch_nook<br/>(3, 2)"]
  G_shrine_step["石阶小庙<br/>shrine_step<br/>(3, 1)"]
  G_stack_wall["货栈外墙<br/>stack_wall<br/>(-2, -1)"]
  G_justice_entry["证物衙舍外路<br/>justice_entry<br/>(-2, 0)"]
  G_evidence_entry["证物房门廊<br/>evidence_entry<br/>(-1, 0)"]
  G_evidence_room["独立证物房<br/>evidence_room<br/>(0, 0)"]
  G_stack_front ---|path| G_front_quay_lane
  G_front_quay_lane ---|path| G_quay_lane
  G_quay_lane ---|path| G_berth_row
  G_berth_row ---|path| G_crane_lane
  G_crane_lane ---|path| G_crane_deck
  G_crane_deck ---|path| G_mooring_stones
  G_stack_front ---|path| G_office_entry
  G_office_entry ---|path| G_tally_office
  G_stack_front ---|path| G_office_road
  G_office_road ---|path| G_yamen_post
  G_berth_row ---|path| G_gauge_lane
  G_gauge_lane ---|path| G_tide_gauge
  G_berth_row ---|path| G_plank_way
  G_stack_front ---|path| G_fish_lane
  G_fish_lane ---|path| G_fish_stalls
  G_fish_stalls ---|path| G_gate_lane
  G_gate_lane ---|path| G_gate_house
  G_gate_house ---|path| G_yamen_post
  G_stack_front ---|path| G_lantern_post
  G_lantern_post ---|path| G_office_road
  G_seal_door ---|path| G_front_out_lane
  G_front_out_lane ---|path| G_stack_alley
  G_stack_alley ---|path| G_outer_mid
  G_outer_mid ---|path| G_back_lane
  G_back_lane ---|path| G_back_gate
  G_inner_entry ---|path| G_stack_inner
  G_stack_inner ---|path| G_back_inner
  G_stack_inner ---|path| G_stack_store
  G_back_lane ---|path| G_patrol_start
  G_patrol_start ---|path| G_night_beat
  G_night_beat ---|path| G_night_mid
  G_night_mid ---|path| G_watch_nook
  G_watch_nook ---|path| G_shrine_step
  G_justice_entry ---|path| G_evidence_entry
  G_evidence_entry ---|path| G_evidence_room
  G_tally_office ---|path| G_statement_a
  G_tally_office ---|path| G_statement_b
  G_tally_office ---|path| G_statement_c
  G_seal_door ---|path| G_inner_entry
  G_back_gate ---|path| G_back_inner
  G_stack_front ---|path| G_seal_door
  G_yamen_post ---|path| G_justice_entry
```

## Round 2

本轮新增 15 个格位、16 条连接；既有地理与动态封控状态保留，不重置。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| warehouse_row | tide_wharf_graph | 货栈街 | 货栈街的有限邻接道路与功能房间 | 1 | null | row_gate、cart_stand、well_alley、key_lane、key_closet |
| clock_quarter | tide_wharf_graph | 钟楼坊 | 钟楼坊的有限邻接道路与功能房间 | 1 | null | drum_entry、drum_bench、tower_lane、clock_tower、yamen_lane、river_lane、riverside_step、mud_near、mud_flat、river_water |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| row_gate | warehouse_row | 街栅门 | 街栅门的实际空间格位 | (-4, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| cart_stand | warehouse_row | 货车位 | 货车位的实际空间格位 | (-5, 1) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| well_alley | warehouse_row | 水井巷 | 水井巷的实际空间格位 | (-2, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| key_lane | warehouse_row | 管钥柜房前道 | 管钥柜房前道的实际空间格位 | (-2, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| key_closet | warehouse_row | 管钥柜房 | 管钥柜房的实际空间格位 | (-1, 3) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| drum_entry | clock_quarter | 更鼓接近道 | 更鼓接近道的实际空间格位 | (0, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| drum_bench | clock_quarter | 更鼓台 | 更鼓台的实际空间格位 | (0, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| tower_lane | clock_quarter | 钟楼下路 | 钟楼下路的实际空间格位 | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| clock_tower | clock_quarter | 钟楼 | 钟楼的实际空间格位 | (0, 0) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| yamen_lane | clock_quarter | 衙署巷 | 衙署巷的实际空间格位 | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| river_lane | clock_quarter | 河滩接近路 | 河滩接近路的实际空间格位 | (1, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| riverside_step | clock_quarter | 河滩石阶岸台 | 河滩石阶岸台的实际空间格位 | (2, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| mud_near | clock_quarter | 近岸退潮泥滩 | 近岸退潮泥滩的实际空间格位 | (3, -1) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| mud_flat | clock_quarter | 车辙与纤绳泥滩 | 车辙与纤绳泥滩的实际空间格位 | (4, -1) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| river_water | clock_quarter | 河槽深水 | 河槽深水的实际空间格位 | (3, -2) | river | [] | true / false | Assets/terrain/Li/river.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| front_out_lane__row_gate | front_out_lane | row_gate | path | front_out_lane 至 row_gate | 区域内相邻通路 | [] | true / true |
| row_gate__cart_stand | row_gate | cart_stand | path | row_gate 至 cart_stand | 区域内相邻通路 | [] | true / true |
| stack_alley__well_alley | stack_alley | well_alley | path | stack_alley 至 well_alley | 区域内相邻通路 | [] | true / true |
| well_alley__key_lane | well_alley | key_lane | path | well_alley 至 key_lane | 区域内相邻通路 | [] | true / true |
| key_lane__key_closet | key_lane | key_closet | path | key_lane 至 key_closet | 区域内相邻通路 | [] | true / true |
| drum_entry__drum_bench | drum_entry | drum_bench | path | drum_entry 至 drum_bench | 区域内相邻通路 | [] | true / true |
| drum_bench__tower_lane | drum_bench | tower_lane | path | drum_bench 至 tower_lane | 区域内相邻通路 | [] | true / true |
| tower_lane__clock_tower | tower_lane | clock_tower | path | tower_lane 至 clock_tower | 区域内相邻通路 | [] | true / true |
| clock_tower__yamen_lane | clock_tower | yamen_lane | path | clock_tower 至 yamen_lane | 区域内相邻通路 | [] | true / true |
| yamen_lane__river_lane | yamen_lane | river_lane | path | yamen_lane 至 river_lane | 区域内相邻通路 | [] | true / true |
| river_lane__riverside_step | river_lane | riverside_step | path | river_lane 至 riverside_step | 区域内相邻通路 | [] | true / true |
| riverside_step__mud_near | riverside_step | mud_near | path | riverside_step 至 mud_near | 区域内相邻通路 | [] | true / true |
| mud_near__mud_flat | mud_near | mud_flat | path | mud_near 至 mud_flat | 区域内相邻通路 | [] | true / true |
| gate_house__cart_stand | gate_house | cart_stand | path | gate_house 至 cart_stand | 区域边界道路接合 | [] | true / true |
| watch_nook__drum_entry | watch_nook | drum_entry | path | watch_nook 至 drum_entry | 区域边界道路接合 | [] | true / true |
| yamen_post__yamen_lane | yamen_post | yamen_lane | path | yamen_post 至 yamen_lane | 区域边界道路接合 | [] | true / true |

```mermaid
flowchart LR
  G_row_gate["街栅门<br/>row_gate<br/>(-4, 1)"]
  G_cart_stand["货车位<br/>cart_stand<br/>(-5, 1)"]
  G_well_alley["水井巷<br/>well_alley<br/>(-2, 2)"]
  G_key_lane["管钥柜房前道<br/>key_lane<br/>(-2, 3)"]
  G_key_closet["管钥柜房<br/>key_closet<br/>(-1, 3)"]
  G_drum_entry["更鼓接近道<br/>drum_entry<br/>(0, 3)"]
  G_drum_bench["更鼓台<br/>drum_bench<br/>(0, 2)"]
  G_tower_lane["钟楼下路<br/>tower_lane<br/>(0, 1)"]
  G_clock_tower["钟楼<br/>clock_tower<br/>(0, 0)"]
  G_yamen_lane["衙署巷<br/>yamen_lane<br/>(0, -1)"]
  G_river_lane["河滩接近路<br/>river_lane<br/>(1, -1)"]
  G_riverside_step["河滩石阶岸台<br/>riverside_step<br/>(2, -1)"]
  G_mud_near["近岸退潮泥滩<br/>mud_near<br/>(3, -1)"]
  G_mud_flat["车辙与纤绳泥滩<br/>mud_flat<br/>(4, -1)"]
  G_river_water["河槽深水<br/>river_water<br/>(3, -2)"]
  G_front_out_lane ---|path| G_row_gate
  G_row_gate ---|path| G_cart_stand
  G_stack_alley ---|path| G_well_alley
  G_well_alley ---|path| G_key_lane
  G_key_lane ---|path| G_key_closet
  G_drum_entry ---|path| G_drum_bench
  G_drum_bench ---|path| G_tower_lane
  G_tower_lane ---|path| G_clock_tower
  G_clock_tower ---|path| G_yamen_lane
  G_yamen_lane ---|path| G_river_lane
  G_river_lane ---|path| G_riverside_step
  G_riverside_step ---|path| G_mud_near
  G_mud_near ---|path| G_mud_flat
  G_gate_house ---|path| G_cart_stand
  G_watch_nook ---|path| G_drum_entry
  G_yamen_post ---|path| G_yamen_lane
```

## Round 3

本轮新增 6 个格位、7 条连接；既有地理与动态封控状态保留，不重置。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| clock_quarter | tide_wharf_graph | 钟楼坊 | 钟楼坊的有限邻接道路与功能房间 | 1 | null | borrow_lane、borrow_office、pawn_lane、pawn_row、court_lane、court_yard |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| borrow_lane | clock_quarter | 出借铺前巷 | 出借铺前巷的实际空间格位 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| borrow_office | clock_quarter | 出借铺 | 出借铺的实际空间格位 | (2, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| pawn_lane | clock_quarter | 当铺接近巷 | 当铺接近巷的实际空间格位 | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| pawn_row | clock_quarter | 当铺排 | 当铺排的实际空间格位 | (4, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| court_lane | clock_quarter | 会审接近路 | 会审接近路的实际空间格位 | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| court_yard | clock_quarter | 会审场与核准处 | 会审场与核准处的实际空间格位 | (-2, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| clock_tower__borrow_lane | clock_tower | borrow_lane | path | clock_tower 至 borrow_lane | 区域内相邻通路 | [] | true / true |
| borrow_lane__borrow_office | borrow_lane | borrow_office | path | borrow_lane 至 borrow_office | 区域内相邻通路 | [] | true / true |
| borrow_office__pawn_lane | borrow_office | pawn_lane | path | borrow_office 至 pawn_lane | 区域内相邻通路 | [] | true / true |
| pawn_lane__pawn_row | pawn_lane | pawn_row | path | pawn_lane 至 pawn_row | 区域内相邻通路 | [] | true / true |
| pawn_row__mud_flat | pawn_row | mud_flat | path | pawn_row 至 mud_flat | 区域内相邻通路 | [] | true / true |
| clock_tower__court_lane | clock_tower | court_lane | path | clock_tower 至 court_lane | 区域内相邻通路 | [] | true / true |
| court_lane__court_yard | court_lane | court_yard | path | court_lane 至 court_yard | 区域内相邻通路 | [] | true / true |

```mermaid
flowchart LR
  G_borrow_lane["出借铺前巷<br/>borrow_lane<br/>(1, 0)"]
  G_borrow_office["出借铺<br/>borrow_office<br/>(2, 0)"]
  G_pawn_lane["当铺接近巷<br/>pawn_lane<br/>(3, 0)"]
  G_pawn_row["当铺排<br/>pawn_row<br/>(4, 0)"]
  G_court_lane["会审接近路<br/>court_lane<br/>(-1, 0)"]
  G_court_yard["会审场与核准处<br/>court_yard<br/>(-2, 0)"]
  G_clock_tower ---|path| G_borrow_lane
  G_borrow_lane ---|path| G_borrow_office
  G_borrow_office ---|path| G_pawn_lane
  G_pawn_lane ---|path| G_pawn_row
  G_pawn_row ---|path| G_mud_flat
  G_clock_tower ---|path| G_court_lane
  G_court_lane ---|path| G_court_yard
```

## Round 4

本轮新增 19 个格位、20 条连接；既有地理与动态封控状态保留，不重置。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| clock_quarter | tide_wharf_graph | 钟楼坊 | 钟楼坊的有限邻接道路与功能房间 | 1 | null | shed_approach、hidden_shed |
| ferry_cross | tide_wharf_graph | 渡口与证物衙舍 | 渡口与证物衙舍的有限邻接道路与功能房间 | 1 | null | quay_justice_lane、ferry_steps、ferry_slip、return_lane、return_wharf、merchant_lane1、merchant_lane2、merchant_house、evidence_side、justice_lane、gaol_gate、gaol_inner、archive_steps、archive_hall、archive_loft、gaol_wall、ferry_water |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| shed_approach | clock_quarter | 暗棚接近泥径 | 暗棚接近泥径的实际空间格位 | (5, -1) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| hidden_shed | clock_quarter | 渡口泥滩暗棚 | 渡口泥滩暗棚的实际空间格位 | (6, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| quay_justice_lane | ferry_cross | 泊位至衙舍路 | 泊位至衙舍路的实际空间格位 | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| ferry_steps | ferry_cross | 渡船接近岸道 | 渡船接近岸道的实际空间格位 | (0, -2) | road | [] | true / true | Assets/terrain/Li/road.json |
| ferry_slip | ferry_cross | 渡船靠泊岸台 | 渡船靠泊岸台的实际空间格位 | (0, -3) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| return_lane | ferry_cross | 交还泊位接近道 | 交还泊位接近道的实际空间格位 | (1, -3) | road | [] | true / true | Assets/terrain/Li/road.json |
| return_wharf | ferry_cross | 交还泊位 | 交还泊位的实际空间格位 | (2, -3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| merchant_lane1 | ferry_cross | 商号外路 | 商号外路的实际空间格位 | (2, -2) | road | [] | true / true | Assets/terrain/Li/road.json |
| merchant_lane2 | ferry_cross | 商号门前道 | 商号门前道的实际空间格位 | (2, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| merchant_house | ferry_cross | 货主商号宅 | 货主商号宅的实际空间格位 | (2, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| evidence_side | ferry_cross | 证物房侧廊 | 证物房侧廊的实际空间格位 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| justice_lane | ferry_cross | 押所外廊 | 押所外廊的实际空间格位 | (-2, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| gaol_gate | ferry_cross | 押所门外检查位 | 押所门外检查位的实际空间格位 | (-2, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| gaol_inner | ferry_cross | 押所拘押内室 | 押所拘押内室的实际空间格位 | (-3, -2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| archive_steps | ferry_cross | 案卷阁楼梯 | 案卷阁楼梯的实际空间格位 | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| archive_hall | ferry_cross | 案卷阁前廊 | 案卷阁前廊的实际空间格位 | (0, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| archive_loft | ferry_cross | 案卷阁 | 案卷阁的实际空间格位 | (0, 3) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| gaol_wall | ferry_cross | 押所不可穿越外墙 | 押所不可穿越外墙的实际空间格位 | (-3, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| ferry_water | ferry_cross | 渡口深水 | 渡口深水的实际空间格位 | (1, -4) | river | [] | true / false | Assets/terrain/Li/river.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| mud_flat__shed_approach | mud_flat | shed_approach | path | mud_flat 至 shed_approach | 区域内相邻通路 | [] | true / true |
| shed_approach__hidden_shed | shed_approach | hidden_shed | path | shed_approach 至 hidden_shed | 区域内相邻通路 | [] | true / true |
| evidence_room__quay_justice_lane | evidence_room | quay_justice_lane | path | evidence_room 至 quay_justice_lane | 区域内相邻通路 | [] | true / true |
| quay_justice_lane__ferry_steps | quay_justice_lane | ferry_steps | path | quay_justice_lane 至 ferry_steps | 区域内相邻通路 | [] | true / true |
| ferry_steps__ferry_slip | ferry_steps | ferry_slip | path | ferry_steps 至 ferry_slip | 区域内相邻通路 | [] | true / true |
| ferry_slip__return_lane | ferry_slip | return_lane | path | ferry_slip 至 return_lane | 区域内相邻通路 | [] | true / true |
| return_lane__return_wharf | return_lane | return_wharf | path | return_lane 至 return_wharf | 区域内相邻通路 | [] | true / true |
| return_wharf__merchant_lane1 | return_wharf | merchant_lane1 | path | return_wharf 至 merchant_lane1 | 区域内相邻通路 | [] | true / true |
| merchant_lane1__merchant_lane2 | merchant_lane1 | merchant_lane2 | path | merchant_lane1 至 merchant_lane2 | 区域内相邻通路 | [] | true / true |
| merchant_lane2__merchant_house | merchant_lane2 | merchant_house | path | merchant_lane2 至 merchant_house | 区域内相邻通路 | [] | true / true |
| merchant_house__evidence_side | merchant_house | evidence_side | path | merchant_house 至 evidence_side | 区域内相邻通路 | [] | true / true |
| evidence_side__evidence_room | evidence_side | evidence_room | path | evidence_side 至 evidence_room | 区域内相邻通路 | [] | true / true |
| justice_entry__justice_lane | justice_entry | justice_lane | path | justice_entry 至 justice_lane | 区域内相邻通路 | [] | true / true |
| justice_lane__gaol_gate | justice_lane | gaol_gate | path | justice_lane 至 gaol_gate | 区域内相邻通路 | [] | true / true |
| gaol_gate__gaol_inner | gaol_gate | gaol_inner | path | gaol_gate 至 gaol_inner | 区域内相邻通路 | [] | true / true |
| evidence_room__archive_steps | evidence_room | archive_steps | path | evidence_room 至 archive_steps | 区域内相邻通路 | [] | true / true |
| archive_steps__archive_hall | archive_steps | archive_hall | path | archive_steps 至 archive_hall | 区域内相邻通路 | [] | true / true |
| archive_hall__archive_loft | archive_hall | archive_loft | path | archive_hall 至 archive_loft | 区域内相邻通路 | [] | true / true |
| berth_row__return_wharf | berth_row | return_wharf | path | berth_row 至 return_wharf | 区域边界道路接合 | [] | true / true |
| mud_flat__ferry_slip | mud_flat | ferry_slip | path | mud_flat 至 ferry_slip | 区域边界道路接合 | [] | true / true |

```mermaid
flowchart LR
  G_shed_approach["暗棚接近泥径<br/>shed_approach<br/>(5, -1)"]
  G_hidden_shed["渡口泥滩暗棚<br/>hidden_shed<br/>(6, -1)"]
  G_quay_justice_lane["泊位至衙舍路<br/>quay_justice_lane<br/>(0, -1)"]
  G_ferry_steps["渡船接近岸道<br/>ferry_steps<br/>(0, -2)"]
  G_ferry_slip["渡船靠泊岸台<br/>ferry_slip<br/>(0, -3)"]
  G_return_lane["交还泊位接近道<br/>return_lane<br/>(1, -3)"]
  G_return_wharf["交还泊位<br/>return_wharf<br/>(2, -3)"]
  G_merchant_lane1["商号外路<br/>merchant_lane1<br/>(2, -2)"]
  G_merchant_lane2["商号门前道<br/>merchant_lane2<br/>(2, -1)"]
  G_merchant_house["货主商号宅<br/>merchant_house<br/>(2, 0)"]
  G_evidence_side["证物房侧廊<br/>evidence_side<br/>(1, 0)"]
  G_justice_lane["押所外廊<br/>justice_lane<br/>(-2, -1)"]
  G_gaol_gate["押所门外检查位<br/>gaol_gate<br/>(-2, -2)"]
  G_gaol_inner["押所拘押内室<br/>gaol_inner<br/>(-3, -2)"]
  G_archive_steps["案卷阁楼梯<br/>archive_steps<br/>(0, 1)"]
  G_archive_hall["案卷阁前廊<br/>archive_hall<br/>(0, 2)"]
  G_archive_loft["案卷阁<br/>archive_loft<br/>(0, 3)"]
  G_gaol_wall["押所不可穿越外墙<br/>gaol_wall<br/>(-3, -1)"]
  G_ferry_water["渡口深水<br/>ferry_water<br/>(1, -4)"]
  G_mud_flat ---|path| G_shed_approach
  G_shed_approach ---|path| G_hidden_shed
  G_evidence_room ---|path| G_quay_justice_lane
  G_quay_justice_lane ---|path| G_ferry_steps
  G_ferry_steps ---|path| G_ferry_slip
  G_ferry_slip ---|path| G_return_lane
  G_return_lane ---|path| G_return_wharf
  G_return_wharf ---|path| G_merchant_lane1
  G_merchant_lane1 ---|path| G_merchant_lane2
  G_merchant_lane2 ---|path| G_merchant_house
  G_merchant_house ---|path| G_evidence_side
  G_evidence_side ---|path| G_evidence_room
  G_justice_entry ---|path| G_justice_lane
  G_justice_lane ---|path| G_gaol_gate
  G_gaol_gate ---|path| G_gaol_inner
  G_evidence_room ---|path| G_archive_steps
  G_archive_steps ---|path| G_archive_hall
  G_archive_hall ---|path| G_archive_loft
  G_berth_row ---|path| G_return_wharf
  G_mud_flat ---|path| G_ferry_slip
```
