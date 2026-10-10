# Li_012：Graph 拆解

- Graph 根：`storm_inn_graph`；名称：风口客栈地图；说明：风暴夜客栈案例的初始空地图；`asset_path`：`null`
- Initial：三个难度仅根，无子区块与连接。

有限平顶六边格，所有相连端点为轴坐标距离1；没有室内直接跳到市集的长边。墙和井筒不可进入。柜台、三桌、灶间、柴房、料场、施工点、客货房分别占格；大门唯一跨门边为gate_threshold，封门时关闭它。新客房与货栈地图可查看和进入检查，能否入住储货另由设施验收状态判定。

## Round 1

本轮新增 20 个格位与 16 条连接，已有状态不重置。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | 风口客栈与附近市镇 | 连续道路与客栈院落 | 1 | null | road_outer、road_near、porch、inn_gate、entry_lane、dining_hall、table1、table2、table3、counter、room_lane、common_room、hall_east、kitchen_entry、kitchen、wood_lane、wood_shed、inn_wall、table_wall、kitchen_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| road_outer | storm_inn | 店外候客路 | 店外候客路；实物在本格定位 | (-3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| road_near | storm_inn | 近店路 | 近店路；实物在本格定位 | (-2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| porch | storm_inn | 门外廊 | 门外廊；实物在本格定位 | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| inn_gate | storm_inn | 大门内侧 | 大门内侧；实物在本格定位 | (0, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| entry_lane | storm_inn | 入堂廊 | 入堂廊；实物在本格定位 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| dining_hall | storm_inn | 堂面 | 堂面；实物在本格定位 | (2, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| table1 | storm_inn | 第一桌席位 | 第一桌席位；实物在本格定位 | (2, -1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| table2 | storm_inn | 第二桌席位 | 第二桌席位；实物在本格定位 | (3, -1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| table3 | storm_inn | 第三桌席位 | 第三桌席位；实物在本格定位 | (3, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| counter | storm_inn | 柜台 | 柜台；实物在本格定位 | (1, 1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| room_lane | storm_inn | 通铺廊 | 通铺廊；实物在本格定位 | (1, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| common_room | storm_inn | 通铺房 | 通铺房；实物在本格定位 | (0, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| hall_east | storm_inn | 堂后通道 | 堂后通道；实物在本格定位 | (2, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| kitchen_entry | storm_inn | 灶间前廊 | 灶间前廊；实物在本格定位 | (3, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| kitchen | storm_inn | 灶间 | 灶间；实物在本格定位 | (4, 0) | workshop | [] | true / true | Assets/terrain/Li/workshop.json |
| wood_lane | storm_inn | 柴房通道 | 柴房通道；实物在本格定位 | (5, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| wood_shed | storm_inn | 柴房 | 柴房；实物在本格定位 | (6, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| inn_wall | storm_inn | 客栈北墙 | 客栈北墙；实物在本格定位 | (0, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| table_wall | storm_inn | 餐区墙 | 餐区墙；实物在本格定位 | (3, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| kitchen_wall | storm_inn | 灶间隔墙 | 灶间隔墙；实物在本格定位 | (5, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| road_outer__road_near | road_outer | road_near | path | road_outer 至 road_near | 真实相邻通路 | [] | true / true |
| road_near__porch | road_near | porch | path | road_near 至 porch | 真实相邻通路 | [] | true / true |
| gate_threshold | porch | inn_gate | path | porch 至 inn_gate | 真实相邻通路 | [] | true / true |
| inn_gate__entry_lane | inn_gate | entry_lane | path | inn_gate 至 entry_lane | 真实相邻通路 | [] | true / true |
| entry_lane__dining_hall | entry_lane | dining_hall | path | entry_lane 至 dining_hall | 真实相邻通路 | [] | true / true |
| dining_hall__counter | dining_hall | counter | path | dining_hall 至 counter | 真实相邻通路 | [] | true / true |
| counter__room_lane | counter | room_lane | path | counter 至 room_lane | 真实相邻通路 | [] | true / true |
| room_lane__common_room | room_lane | common_room | path | room_lane 至 common_room | 真实相邻通路 | [] | true / true |
| dining_hall__hall_east | dining_hall | hall_east | path | dining_hall 至 hall_east | 真实相邻通路 | [] | true / true |
| hall_east__kitchen_entry | hall_east | kitchen_entry | path | hall_east 至 kitchen_entry | 真实相邻通路 | [] | true / true |
| kitchen_entry__kitchen | kitchen_entry | kitchen | path | kitchen_entry 至 kitchen | 真实相邻通路 | [] | true / true |
| kitchen__wood_lane | kitchen | wood_lane | path | kitchen 至 wood_lane | 真实相邻通路 | [] | true / true |
| wood_lane__wood_shed | wood_lane | wood_shed | path | wood_lane 至 wood_shed | 真实相邻通路 | [] | true / true |
| dining_hall__table1 | dining_hall | table1 | path | dining_hall 至 table1 | 真实相邻通路 | [] | true / true |
| dining_hall__table2 | dining_hall | table2 | path | dining_hall 至 table2 | 真实相邻通路 | [] | true / true |
| dining_hall__table3 | dining_hall | table3 | path | dining_hall 至 table3 | 真实相邻通路 | [] | true / true |

```mermaid
flowchart LR
  G_road_outer["店外候客路<br/>road_outer<br/>(-3, 0)"]
  G_road_near["近店路<br/>road_near<br/>(-2, 0)"]
  G_porch["门外廊<br/>porch<br/>(-1, 0)"]
  G_inn_gate["大门内侧<br/>inn_gate<br/>(0, 0)"]
  G_entry_lane["入堂廊<br/>entry_lane<br/>(1, 0)"]
  G_dining_hall["堂面<br/>dining_hall<br/>(2, 0)"]
  G_table1["第一桌席位<br/>table1<br/>(2, -1)"]
  G_table2["第二桌席位<br/>table2<br/>(3, -1)"]
  G_table3["第三桌席位<br/>table3<br/>(3, 0)"]
  G_counter["柜台<br/>counter<br/>(1, 1)"]
  G_room_lane["通铺廊<br/>room_lane<br/>(1, 2)"]
  G_common_room["通铺房<br/>common_room<br/>(0, 2)"]
  G_hall_east["堂后通道<br/>hall_east<br/>(2, 1)"]
  G_kitchen_entry["灶间前廊<br/>kitchen_entry<br/>(3, 1)"]
  G_kitchen["灶间<br/>kitchen<br/>(4, 0)"]
  G_wood_lane["柴房通道<br/>wood_lane<br/>(5, 0)"]
  G_wood_shed["柴房<br/>wood_shed<br/>(6, 0)"]
  G_inn_wall["客栈北墙<br/>inn_wall<br/>(0, -1)"]
  G_table_wall["餐区墙<br/>table_wall<br/>(3, -2)"]
  G_kitchen_wall["灶间隔墙<br/>kitchen_wall<br/>(5, -1)"]
  G_road_outer ---|path| G_road_near
  G_road_near ---|path| G_porch
  G_porch ---|path| G_inn_gate
  G_inn_gate ---|path| G_entry_lane
  G_entry_lane ---|path| G_dining_hall
  G_dining_hall ---|path| G_counter
  G_counter ---|path| G_room_lane
  G_room_lane ---|path| G_common_room
  G_dining_hall ---|path| G_hall_east
  G_hall_east ---|path| G_kitchen_entry
  G_kitchen_entry ---|path| G_kitchen
  G_kitchen ---|path| G_wood_lane
  G_wood_lane ---|path| G_wood_shed
  G_dining_hall ---|path| G_table1
  G_dining_hall ---|path| G_table2
  G_dining_hall ---|path| G_table3
```

## Round 2

本轮新增 4 个格位与 4 条连接，已有状态不重置。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | 风口客栈与附近市镇 | 连续道路与客栈院落 | 1 | null | town_lane1、town_lane2、town_market、grain_shop |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| town_lane1 | storm_inn | 镇路东段 | 镇路东段；实物在本格定位 | (-4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_lane2 | storm_inn | 镇路西段 | 镇路西段；实物在本格定位 | (-5, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_market | storm_inn | 柴米市集 | 柴米市集；实物在本格定位 | (-6, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| grain_shop | storm_inn | 粮行 | 粮行；实物在本格定位 | (-7, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| road_outer__town_lane1 | road_outer | town_lane1 | path | road_outer 至 town_lane1 | 真实相邻通路 | [] | true / true |
| town_lane1__town_lane2 | town_lane1 | town_lane2 | path | town_lane1 至 town_lane2 | 真实相邻通路 | [] | true / true |
| town_lane2__town_market | town_lane2 | town_market | path | town_lane2 至 town_market | 真实相邻通路 | [] | true / true |
| town_market__grain_shop | town_market | grain_shop | path | town_market 至 grain_shop | 真实相邻通路 | [] | true / true |

```mermaid
flowchart LR
  G_town_lane1["镇路东段<br/>town_lane1<br/>(-4, 0)"]
  G_town_lane2["镇路西段<br/>town_lane2<br/>(-5, 0)"]
  G_town_market["柴米市集<br/>town_market<br/>(-6, 0)"]
  G_grain_shop["粮行<br/>grain_shop<br/>(-7, 0)"]
  G_road_outer ---|path| G_town_lane1
  G_town_lane1 ---|path| G_town_lane2
  G_town_lane2 ---|path| G_town_market
  G_town_market ---|path| G_grain_shop
```

## Round 3

本轮新增 12 个格位与 13 条连接，已有状态不重置。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | 风口客栈与附近市镇 | 连续道路与客栈院落 | 1 | null | trade_lane、timber_shop、brick_shop、yard_lane、material_yard、material_lane、build_site、guest_wing、storehouse、forge、notice_board、extension_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| trade_lane | storm_inn | 料商巷 | 料商巷；实物在本格定位 | (-6, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| timber_shop | storm_inn | 木料行 | 木料行；实物在本格定位 | (-6, -2) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| brick_shop | storm_inn | 砖料行 | 砖料行；实物在本格定位 | (-7, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| yard_lane | storm_inn | 料场入口 | 料场入口；实物在本格定位 | (4, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| material_yard | storm_inn | 料场 | 料场；实物在本格定位 | (4, 2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| material_lane | storm_inn | 共用料路 | 共用料路；实物在本格定位 | (3, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| build_site | storm_inn | 连排房施工点 | 连排房施工点；实物在本格定位 | (2, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| guest_wing | storm_inn | 新客房 | 新客房；实物在本格定位 | (1, 4) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| storehouse | storm_inn | 货栈 | 货栈；实物在本格定位 | (3, 3) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| forge | storm_inn | 铁匠作坊 | 铁匠作坊；实物在本格定位 | (5, 2) | workshop | [] | true / true | Assets/terrain/Li/workshop.json |
| notice_board | storm_inn | 招工告示处 | 招工告示处；实物在本格定位 | (1, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| extension_wall | storm_inn | 新房外墙 | 新房外墙；实物在本格定位 | (2, 5) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| town_market__trade_lane | town_market | trade_lane | path | town_market 至 trade_lane | 真实相邻通路 | [] | true / true |
| trade_lane__timber_shop | trade_lane | timber_shop | path | trade_lane 至 timber_shop | 真实相邻通路 | [] | true / true |
| trade_lane__brick_shop | trade_lane | brick_shop | path | trade_lane 至 brick_shop | 真实相邻通路 | [] | true / true |
| kitchen__yard_lane | kitchen | yard_lane | path | kitchen 至 yard_lane | 真实相邻通路 | [] | true / true |
| yard_lane__material_yard | yard_lane | material_yard | path | yard_lane 至 material_yard | 真实相邻通路 | [] | true / true |
| material_yard__material_lane | material_yard | material_lane | path | material_yard 至 material_lane | 真实相邻通路 | [] | true / true |
| material_lane__build_site | material_lane | build_site | path | material_lane 至 build_site | 真实相邻通路 | [] | true / true |
| build_site__guest_wing | build_site | guest_wing | path | build_site 至 guest_wing | 真实相邻通路 | [] | true / true |
| material_lane__storehouse | material_lane | storehouse | path | material_lane 至 storehouse | 真实相邻通路 | [] | true / true |
| material_yard__forge | material_yard | forge | path | material_yard 至 forge | 真实相邻通路 | [] | true / true |
| room_lane__notice_board | room_lane | notice_board | path | room_lane 至 notice_board | 真实相邻通路 | [] | true / true |
| notice_board__build_site | notice_board | build_site | path | notice_board 至 build_site | 真实相邻通路 | [] | true / true |
| notice_board__guest_wing | notice_board | guest_wing | path | notice_board 至 guest_wing | 真实相邻通路 | [] | true / true |

```mermaid
flowchart LR
  G_trade_lane["料商巷<br/>trade_lane<br/>(-6, -1)"]
  G_timber_shop["木料行<br/>timber_shop<br/>(-6, -2)"]
  G_brick_shop["砖料行<br/>brick_shop<br/>(-7, -1)"]
  G_yard_lane["料场入口<br/>yard_lane<br/>(4, 1)"]
  G_material_yard["料场<br/>material_yard<br/>(4, 2)"]
  G_material_lane["共用料路<br/>material_lane<br/>(3, 2)"]
  G_build_site["连排房施工点<br/>build_site<br/>(2, 3)"]
  G_guest_wing["新客房<br/>guest_wing<br/>(1, 4)"]
  G_storehouse["货栈<br/>storehouse<br/>(3, 3)"]
  G_forge["铁匠作坊<br/>forge<br/>(5, 2)"]
  G_notice_board["招工告示处<br/>notice_board<br/>(1, 3)"]
  G_extension_wall["新房外墙<br/>extension_wall<br/>(2, 5)"]
  G_town_market ---|path| G_trade_lane
  G_trade_lane ---|path| G_timber_shop
  G_trade_lane ---|path| G_brick_shop
  G_kitchen ---|path| G_yard_lane
  G_yard_lane ---|path| G_material_yard
  G_material_yard ---|path| G_material_lane
  G_material_lane ---|path| G_build_site
  G_build_site ---|path| G_guest_wing
  G_material_lane ---|path| G_storehouse
  G_material_yard ---|path| G_forge
  G_room_lane ---|path| G_notice_board
  G_notice_board ---|path| G_build_site
  G_notice_board ---|path| G_guest_wing
```

## Round 4

本轮新增 3 个格位与 3 条连接，已有状态不重置。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | 风口客栈与附近市镇 | 连续道路与客栈院落 | 1 | null | cargo_lane、rear_yard、stable |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| cargo_lane | storm_inn | 后院货路 | 后院货路；实物在本格定位 | (4, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| rear_yard | storm_inn | 货车停放后院 | 货车停放后院；实物在本格定位 | (5, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| stable | storm_inn | 厩舍草棚 | 厩舍草棚；实物在本格定位 | (6, 3) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| storehouse__cargo_lane | storehouse | cargo_lane | path | storehouse 至 cargo_lane | 真实相邻通路 | [] | true / true |
| cargo_lane__rear_yard | cargo_lane | rear_yard | path | cargo_lane 至 rear_yard | 真实相邻通路 | [] | true / true |
| rear_yard__stable | rear_yard | stable | path | rear_yard 至 stable | 真实相邻通路 | [] | true / true |

```mermaid
flowchart LR
  G_cargo_lane["后院货路<br/>cargo_lane<br/>(4, 3)"]
  G_rear_yard["货车停放后院<br/>rear_yard<br/>(5, 3)"]
  G_stable["厩舍草棚<br/>stable<br/>(6, 3)"]
  G_storehouse ---|path| G_cargo_lane
  G_cargo_lane ---|path| G_rear_yard
  G_rear_yard ---|path| G_stable
```

## Round 5

本轮新增 5 个格位与 4 条连接，已有状态不重置。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | 风口客栈与附近市镇 | 连续道路与客栈院落 | 1 | null | cellar_steps、winter_cellar、water_court、well、well_depth |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| cellar_steps | storm_inn | 下窖通道 | 下窖通道；实物在本格定位 | (3, 4) | road | [] | true / true | Assets/terrain/Li/road.json |
| winter_cellar | storm_inn | 冬储窖 | 冬储窖；实物在本格定位 | (3, 5) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| water_court | storm_inn | 水缸院 | 水缸院；实物在本格定位 | (5, 1) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| well | storm_inn | 井边取水位 | 井边取水位；实物在本格定位 | (6, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| well_depth | storm_inn | 井筒不可落脚 | 井筒不可落脚；实物在本格定位 | (7, 1) | river | [] | true / false | Assets/terrain/Li/river.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| storehouse__cellar_steps | storehouse | cellar_steps | path | storehouse 至 cellar_steps | 真实相邻通路 | [] | true / true |
| cellar_steps__winter_cellar | cellar_steps | winter_cellar | path | cellar_steps 至 winter_cellar | 真实相邻通路 | [] | true / true |
| yard_lane__water_court | yard_lane | water_court | path | yard_lane 至 water_court | 真实相邻通路 | [] | true / true |
| water_court__well | water_court | well | path | water_court 至 well | 真实相邻通路 | [] | true / true |

```mermaid
flowchart LR
  G_cellar_steps["下窖通道<br/>cellar_steps<br/>(3, 4)"]
  G_winter_cellar["冬储窖<br/>winter_cellar<br/>(3, 5)"]
  G_water_court["水缸院<br/>water_court<br/>(5, 1)"]
  G_well["井边取水位<br/>well<br/>(6, 1)"]
  G_well_depth["井筒不可落脚<br/>well_depth<br/>(7, 1)"]
  G_storehouse ---|path| G_cellar_steps
  G_cellar_steps ---|path| G_winter_cellar
  G_yard_lane ---|path| G_water_court
  G_water_court ---|path| G_well
```
