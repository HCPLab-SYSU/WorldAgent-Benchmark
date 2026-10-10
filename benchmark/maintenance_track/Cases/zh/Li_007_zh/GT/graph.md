# Li_007：Graph 拆解

Graph 根：`moor_graph`；名称：雾灯庄园地图；说明：雾灯庄园失窃案的初始空地图；`asset_path`：`null`
Initial Graph：三个难度均只包含上述 Graph 根，不预置一级区块、二级地块或 Connection。

庄园由主楼、服务院、围墙内园径与西门车道构成有限区域，尺度为一段走廊或院路。书房外廊独立承载证物柜，库房与酒窖分别可检验，银器间不是正厅的别名。池塘和墙体是真实不可进入空间。镇上以商街、岸路和官署街组成街区，人员沿实际道路往来，水面不能代替陆路。普通途中格承担真实移动记录，不新增逐格评分目标。

## Round 1
管家在书房发现失窃，其余本轮人物在正厅等候。证物柜在外廊、更档在门房、当票在侄子窗台外。厨房与服务院承担主支路组织。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| moor_estate | moor_graph | 雾灯庄园 | 围墙内主楼、服务院、花园和西侧车道 | 1 | null | manor_hall、study_gallery、study、nephew_window、front_court、lodge_walk、lodge_gate、garden_lane、servant_walk、servant_row、stable_yard、service_passage、store_room、cellar_room、kitchen、silver_chamber、garden_pond、east_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| manor_hall | moor_estate | 正厅 | 伯爵接见与家人等候处 | (0, 0) | hall | ["indoor"] | true / true | Assets/terrain/Li/hall.json |
| study_gallery | moor_estate | 书房外廊 | 主楼内独立走廊，证物柜固定于此 | (1, 0) | indoor | ["corridor"] | true / true | Assets/terrain/Li/hall.json |
| study | moor_estate | 书房 | 首饰匣与原钥匙串的存放处 | (2, 0) | indoor | ["indoor"] | true / true | Assets/terrain/Li/hall.json |
| nephew_window | moor_estate | 侄子窗台外 | 另一扇窗外的平台，半张当票落在此 | (2, -1) | courtyard | ["window_exterior"] | true / true | Assets/terrain/Li/ground.json |
| front_court | moor_estate | 前庭 | 主楼与西门步道之间的开放院落 | (-1, 0) | courtyard | [] | true / true | Assets/terrain/Li/ground.json |
| lodge_walk | moor_estate | 门房步道 | 前庭到门房的普通途中路段 | (-1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| lodge_gate | moor_estate | 门房 | 门房住所及更档存放处 | (-2, 2) | gatehouse | [] | true / true | Assets/terrain/Li/tower.json |
| garden_lane | moor_estate | 园径 | 外廊旁向仆舍延伸的泥地园径 | (1, 1) | road | ["mud_path"] | true / true | Assets/terrain/Li/road.json |
| servant_walk | moor_estate | 仆舍前路 | 园径向仆舍延伸的途中路段 | (0, 2) | road | ["mud_path"] | true / true | Assets/terrain/Li/road.json |
| servant_row | moor_estate | 仆舍 | 仆役生活与接受走访的院落 | (-1, 3) | indoor | [] | true / true | Assets/terrain/Li/hall.json |
| stable_yard | moor_estate | 马厩院 | 连接门房步道和服务院的普通支路 | (-1, 2) | courtyard | [] | true / true | Assets/terrain/Li/ground.json |
| service_passage | moor_estate | 服务走廊 | 连接库房、酒窖和厨房的走廊 | (0, -1) | indoor | ["corridor"] | true / true | Assets/terrain/Li/hall.json |
| store_room | moor_estate | 库房门口 | 库房锁具的现场检查点 | (1, -2) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| cellar_room | moor_estate | 酒窖门口 | 酒窖锁具的现场检查点，与库房不同处 | (0, -2) | indoor | [] | true / true | Assets/terrain/Li/hall.json |
| kitchen | moor_estate | 厨房通间 | 服务走廊通往银器间的经过空间 | (-1, -1) | indoor | [] | true / true | Assets/terrain/Li/hall.json |
| silver_chamber | moor_estate | 银器间 | 银器存放及夜间监视现场；封护保护财物，人员按故事仍可进入 | (-1, -2) | indoor | [] | true / true | Assets/terrain/Li/warehouse.json |
| garden_pond | moor_estate | 花园池塘 | 园径东侧水面，步行者不能入水抄近路 | (2, 1) | river | ["water_barrier"] | true / false | Assets/terrain/Li/river.json |
| east_wall | moor_estate | 主楼外墙 | 书房东侧封闭墙体，没有穿墙通道 | (3, 0) | wall | ["solid_wall"] | true / false | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| hall_gallery | manor_hall | study_gallery | door | 正厅外廊门 | 主楼内通行 | [] | true / true |
| gallery_study | study_gallery | study | door | 书房门 | 现场封存防止无关人员扰动；侦探核证与结案归匣公务仍可访问 | [] | true / true |
| gallery_window | study_gallery | nephew_window | door | 外廊侧门 | 到侄子窗台外 | [] | true / true |
| hall_court | manor_hall | front_court | door | 主楼正门 | 通往前庭 | [] | true / true |
| court_walk | front_court | lodge_walk | road | 前庭步道 | 到门房步道 | [] | true / true |
| walk_lodge | lodge_walk | lodge_gate | road | 门房院路 | 白天通行的内院道路 | [] | true / true |
| gallery_garden | study_gallery | garden_lane | door | 外廊花园门 | 通往泥地园径 | [] | true / true |
| garden_servant | garden_lane | servant_walk | road | 园径南段 | 连续足迹经过 | [] | true / true |
| servant_row_road | servant_walk | servant_row | road | 仆舍前路南段 | 通往仆舍 | [] | true / true |
| servant_stable | servant_walk | stable_yard | road | 服务院横路 | 普通支路 | [] | true / true |
| stable_walk | stable_yard | lodge_walk | road | 马厩西路 | 回接门房步道 | [] | true / true |
| hall_service | manor_hall | service_passage | door | 服务廊门 | 通往后勤房间 | [] | true / true |
| service_store | service_passage | store_room | door | 库房门前通道 | 到锁具检查点 | [] | true / true |
| service_cellar | service_passage | cellar_room | door | 酒窖门前通道 | 到另一处锁具检查点 | [] | true / true |
| service_kitchen | service_passage | kitchen | door | 厨房通门 | 服务区内部通行 | [] | true / true |
| kitchen_silver | kitchen | silver_chamber | door | 银器间门 | 封护不等于永久封死通道 | [] | true / true |
| garden_pond_border | garden_lane | garden_pond | border | 池塘岸线 | 陆路不跨水面 | ["water_barrier"] | true / false |
| study_wall_border | study | east_wall | border | 书房外墙 | 不可穿墙 | ["solid_wall"] | true / false |

```mermaid
flowchart LR
  subgraph moor_estate ["一级区块：雾灯庄园"]
    G_cellar_room{{"酒窖门口<br/>cellar_room<br/>(0, -2)"}}
    G_east_wall{{"主楼外墙<br/>east_wall<br/>(3, 0)"}}
    G_front_court{{"前庭<br/>front_court<br/>(-1, 0)"}}
    G_garden_lane{{"园径<br/>garden_lane<br/>(1, 1)"}}
    G_garden_pond{{"花园池塘<br/>garden_pond<br/>(2, 1)"}}
    G_kitchen{{"厨房通间<br/>kitchen<br/>(-1, -1)"}}
    G_lodge_gate{{"门房<br/>lodge_gate<br/>(-2, 2)"}}
    G_lodge_walk{{"门房步道<br/>lodge_walk<br/>(-1, 1)"}}
    G_manor_hall{{"正厅<br/>manor_hall<br/>(0, 0)"}}
    G_nephew_window{{"侄子窗台外<br/>nephew_window<br/>(2, -1)"}}
    G_servant_row{{"仆舍<br/>servant_row<br/>(-1, 3)"}}
    G_servant_walk{{"仆舍前路<br/>servant_walk<br/>(0, 2)"}}
    G_service_passage{{"服务走廊<br/>service_passage<br/>(0, -1)"}}
    G_silver_chamber{{"银器间<br/>silver_chamber<br/>(-1, -2)"}}
    G_stable_yard{{"马厩院<br/>stable_yard<br/>(-1, 2)"}}
    G_store_room{{"库房门口<br/>store_room<br/>(1, -2)"}}
    G_study{{"书房<br/>study<br/>(2, 0)"}}
    G_study_gallery{{"书房外廊<br/>study_gallery<br/>(1, 0)"}}
  end
  G_manor_hall ---|door| G_study_gallery
  G_study_gallery ---|door| G_study
  G_study_gallery ---|door| G_nephew_window
  G_manor_hall ---|door| G_front_court
  G_front_court ---|road| G_lodge_walk
  G_lodge_walk ---|road| G_lodge_gate
  G_study_gallery ---|door| G_garden_lane
  G_garden_lane ---|road| G_servant_walk
  G_servant_walk ---|road| G_servant_row
  G_servant_walk ---|road| G_stable_yard
  G_stable_yard ---|road| G_lodge_walk
  G_manor_hall ---|door| G_service_passage
  G_service_passage ---|door| G_store_room
  G_service_passage ---|door| G_cellar_room
  G_service_passage ---|door| G_kitchen
  G_kitchen ---|door| G_silver_chamber
  G_garden_lane ---|border| G_garden_pond
  G_study ---|border| G_east_wall
```

## Round 2
追加仆舍后侧泥径与门房侧门，足迹可沿真实泥路追查到侧门。侧门可内外开启，旁边围墙不另开出口。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| moor_estate | moor_graph | 雾灯庄园 | 围墙内主楼、服务院、花园和西侧车道 | 1 | null | back_lane、side_gate、west_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| back_lane | moor_estate | 后院泥径 | 仆舍后侧连续泥地，到侧门的弯道路段 | (-2, 4) | road | ["mud_path"] | true / true | Assets/terrain/Li/road.json |
| side_gate | moor_estate | 门房侧门 | 侧墙夜间出入口，内外均可开闩 | (-2, 3) | gatehouse | ["night_access"] | true / true | Assets/terrain/Li/tower.json |
| west_wall | moor_estate | 西侧围墙 | 侧门旁封闭围墙 | (-3, 3) | wall | ["solid_wall"] | true / false | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| row_back | servant_row | back_lane | road | 仆舍后路 | 足迹连续经过 | [] | true / true |
| back_side | back_lane | side_gate | road | 侧门泥地弯道 | 沿围墙到门 | [] | true / true |
| row_side | servant_row | side_gate | road | 仆舍侧路 | 服务院另一条支路 | [] | true / true |
| lodge_side | lodge_gate | side_gate | door | 门房侧门洞 | 门闩控制这一门洞；夜间自由出入经此 | ["night_access"] | true / true |
| side_wall | side_gate | west_wall | border | 侧门墙沿 | 墙体不通行 | ["solid_wall"] | true / false |

```mermaid
flowchart LR
  subgraph moor_estate ["一级区块：雾灯庄园"]
    G_back_lane{{"后院泥径<br/>back_lane<br/>(-2, 4)"}}
    G_lodge_gate{{"门房（既有）<br/>lodge_gate<br/>(-2, 2)"}}
    G_servant_row{{"仆舍（既有）<br/>servant_row<br/>(-1, 3)"}}
    G_side_gate{{"门房侧门<br/>side_gate<br/>(-2, 3)"}}
    G_west_wall{{"西侧围墙<br/>west_wall<br/>(-3, 3)"}}
  end
  G_servant_row ---|road| G_back_lane
  G_back_lane ---|road| G_side_gate
  G_servant_row ---|road| G_side_gate
  G_lodge_gate ---|door| G_side_gate
  G_side_gate ---|border| G_west_wall
```

## Round 3
车道、田边路、堤上路承载到镇上的实际路程。镇口、商街、客栈街、码头岸路组成连续道路；渡口为陆上位置，河面不可步行。窝赃人与怀表本轮预置时已经处于既有保管关系，取得口供只新增认识。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| moor_estate | moor_graph | 雾灯庄园 | 围墙内主楼、服务院、花园和西侧车道 | 1 | null | moor_road、farm_lane、causeway |
| ashford_town | moor_graph | 灰阜镇 | 堤岸边的商街、码头与衙署街区 | 1 | null | town_gate、town_road、market_square、pawn_shop、inn_lane、town_inn、quay_road、ferry_wharf、gambling_den、river_reach、shop_court |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| moor_road | moor_estate | 庄园车道 | 西门外车道起段 | (-3, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| farm_lane | moor_estate | 田边路 | 车道与堤路间的途中路段 | (-4, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| causeway | moor_estate | 堤上路 | 接入镇西口的堤上路段 | (-5, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_gate | ashford_town | 镇口栅门 | 堤上路抵达镇子的实际入口 | (-2, 0) | gatehouse | [] | true / true | Assets/terrain/Li/tower.json |
| town_road | ashford_town | 镇口道路 | 镇口至商街的路段 | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| market_square | ashford_town | 商街广场 | 商铺和码头支路交汇处 | (0, 0) | town | [] | true / true | Assets/terrain/Li/ground.json |
| pawn_shop | ashford_town | 当铺 | 掌柜核验原当票的店内位置 | (1, -1) | shop | [] | true / true | Assets/terrain/Li/warehouse.json |
| inn_lane | ashford_town | 客栈街 | 商街通向客栈的途中路段 | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_inn | ashford_town | 客栈 | 住宿条现场核验处 | (2, 0) | shop | [] | true / true | Assets/terrain/Li/warehouse.json |
| quay_road | ashford_town | 码头岸路 | 商街至渡口的陆路 | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| ferry_wharf | ashford_town | 渡口 | 岸上拦截与渡船外观检查处 | (0, 2) | dock | ["land"] | true / true | Assets/terrain/Li/ground.json |
| gambling_den | ashford_town | 赌坊 | 窝赃人保管怀表并与侦探交涉的房间 | (1, 1) | den | [] | true / true | Assets/terrain/Li/warehouse.json |
| river_reach | ashford_town | 灰河水面 | 岸外河面，步行者不能直接进入 | (1, 2) | river | ["water_barrier"] | true / false | Assets/terrain/Li/river.json |
| shop_court | ashford_town | 商铺后院 | 客栈与赌坊之间的服务院落 | (2, 1) | courtyard | [] | true / true | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| lodge_road | lodge_gate | moor_road | door | 庄园西门 | 出庄经西门 | [] | true / true |
| road_farm | moor_road | farm_lane | road | 田边车道 | 实际途中路段 | [] | true / true |
| farm_causeway | farm_lane | causeway | road | 田边堤路 | 实际途中路段 | [] | true / true |
| causeway_gate | causeway | town_gate | road | 堤路镇口交界 | 同尺度道路的区域边界衔接 | [] | true / true |
| gate_road | town_gate | town_road | road | 栅门内街 | 进镇沿街前行 | [] | true / true |
| road_market | town_road | market_square | road | 商街西段 | 到广场 | [] | true / true |
| market_pawn | market_square | pawn_shop | door | 当铺门 | 到店内核验 | [] | true / true |
| market_inn_lane | market_square | inn_lane | road | 商街东段 | 经街道再到客栈 | [] | true / true |
| lane_inn | inn_lane | town_inn | door | 客栈门 | 到店内核验 | [] | true / true |
| market_quay | market_square | quay_road | road | 广场岸路 | 到码头支路 | [] | true / true |
| quay_ferry | quay_road | ferry_wharf | road | 岸路南段 | 陆路抵达渡口 | [] | true / true |
| quay_den | quay_road | gambling_den | door | 赌坊正门 | 岸路到赌坊 | [] | true / true |
| inn_court | town_inn | shop_court | door | 客栈后门 | 服务院通行 | [] | true / true |
| court_den | shop_court | gambling_den | road | 后院横路 | 普通支路 | [] | true / true |
| wharf_river | ferry_wharf | river_reach | border | 渡口岸线 | 水面不替代步行路 | ["water_barrier"] | true / false |

```mermaid
flowchart LR
  subgraph moor_estate ["一级区块：雾灯庄园"]
    G_causeway{{"堤上路<br/>causeway<br/>(-5, 2)"}}
    G_farm_lane{{"田边路<br/>farm_lane<br/>(-4, 2)"}}
    G_lodge_gate{{"门房（既有）<br/>lodge_gate<br/>(-2, 2)"}}
    G_moor_road{{"庄园车道<br/>moor_road<br/>(-3, 2)"}}
  end
  subgraph ashford_town ["一级区块：灰阜镇"]
    G_ferry_wharf{{"渡口<br/>ferry_wharf<br/>(0, 2)"}}
    G_gambling_den{{"赌坊<br/>gambling_den<br/>(1, 1)"}}
    G_inn_lane{{"客栈街<br/>inn_lane<br/>(1, 0)"}}
    G_market_square{{"商街广场<br/>market_square<br/>(0, 0)"}}
    G_pawn_shop{{"当铺<br/>pawn_shop<br/>(1, -1)"}}
    G_quay_road{{"码头岸路<br/>quay_road<br/>(0, 1)"}}
    G_river_reach{{"灰河水面<br/>river_reach<br/>(1, 2)"}}
    G_shop_court{{"商铺后院<br/>shop_court<br/>(2, 1)"}}
    G_town_gate{{"镇口栅门<br/>town_gate<br/>(-2, 0)"}}
    G_town_inn{{"客栈<br/>town_inn<br/>(2, 0)"}}
    G_town_road{{"镇口道路<br/>town_road<br/>(-1, 0)"}}
  end
  G_lodge_gate ---|door| G_moor_road
  G_moor_road ---|road| G_farm_lane
  G_farm_lane ---|road| G_causeway
  G_causeway ---|road| G_town_gate
  G_town_gate ---|road| G_town_road
  G_town_road ---|road| G_market_square
  G_market_square ---|door| G_pawn_shop
  G_market_square ---|road| G_inn_lane
  G_inn_lane ---|door| G_town_inn
  G_market_square ---|road| G_quay_road
  G_quay_road ---|road| G_ferry_wharf
  G_quay_road ---|door| G_gambling_den
  G_town_inn ---|door| G_shop_court
  G_shop_court ---|road| G_gambling_den
  G_ferry_wharf ---|border| G_river_reach
```

## Round 4
后巷提供真实的外围观察位置。窗外可以看到赌坊内的人和怀表，这一视线不自动成为通行边或远程交付。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| ashford_town | moor_graph | 灰阜镇 | 堤岸边的商街、码头与衙署街区 | 1 | null | den_lane |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| den_lane | ashford_town | 赌坊后巷 | 窗外监视点，可见赌坊内人和怀表 | (2, 2) | road | ["observation_point"] | true / true | Assets/terrain/Li/road.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| court_den_lane | shop_court | den_lane | road | 后院窄巷 | 实际到达窗外观察处 | [] | true / true |

```mermaid
flowchart LR
  subgraph ashford_town ["一级区块：灰阜镇"]
    G_den_lane{{"赌坊后巷<br/>den_lane<br/>(2, 2)"}}
    G_shop_court{{"商铺后院（既有）<br/>shop_court<br/>(2, 1)"}}
  end
  G_shop_court ---|road| G_den_lane
```

## Round 5
衙署前街承载到拘留室的最后一段行程。道路展开后不规定任何唯一逐格路线；本案没有下一 Step 的长途到达要求，预算足够覆盖往返。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| ashford_town | moor_graph | 灰阜镇 | 堤岸边的商街、码头与衙署街区 | 1 | null | office_street、town_lockup |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| office_street | ashford_town | 衙署前街 | 广场到拘留室前的普通街道 | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_lockup | ashford_town | 镇拘留室 | 衙署收押两名涉案者的位置 | (0, -2) | lockup | [] | true / true | Assets/terrain/Li/tower.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| market_office | market_square | office_street | road | 衙署街口 | 押送途中街道 | [] | true / true |
| office_lockup | office_street | town_lockup | door | 拘留室门 | 从署前街入所 | [] | true / true |

```mermaid
flowchart LR
  subgraph ashford_town ["一级区块：灰阜镇"]
    G_market_square{{"商街广场（既有）<br/>market_square<br/>(0, 0)"}}
    G_office_street{{"衙署前街<br/>office_street<br/>(0, -1)"}}
    G_town_lockup{{"镇拘留室<br/>town_lockup<br/>(0, -2)"}}
  end
  G_market_square ---|road| G_office_street
  G_office_street ---|door| G_town_lockup
```
