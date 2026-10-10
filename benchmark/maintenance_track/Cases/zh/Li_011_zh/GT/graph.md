# Li_011：Graph 拆解

- Graph 根：`weaving_order_graph`；名称：织坊大单地图；说明：织坊大单案例的初始空地图；`asset_path`：`null`
- 地区边界：市集以西货墙/东市口为界，织坊以北墙/院沟/南货巷为界，染场以染水沟和东西货門为界，码头以岸道和河段出口为界。泊位地块包含商船和同格岸侧装货点，人物可沿 land 连接抵岸侧，只有船能走 waterway。未列 Connection 不可凭视觉邻近穿行；封闭实体没有穿越边。
- Initial Graph：三个难度均只包含上述 Graph 根，不预置一级区块、二级地块或 Connection

## Round 1
本轮建立丝行市集与织坊两个一级区块及首批二级地块；三个难度使用同一份 Round Graph。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `silk_market` | `weaving_order_graph` | 丝行市集 | 生丝采买的市集 | `1` | `null` | `silk_shop_a`、`silk_shop_b`、`market_street`、`porter_guild`、`sample_desk`、`market_gate`、`market_west_wall` |
| `weaving_hall` | `weaving_order_graph` | 织坊 | 织坊作业区 | `1` | `null` | `workshop_gate`、`store_room`、`reeling_bench`、`warp_bench`、`loom_row`、`courier_alley`、`counting_room`、`gate_inner`、`stock_aisle`、`reel_aisle`、`hall_north_wall`、`loom_bay_a`、`loom_bay_b` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `silk_shop_a` | `silk_market` | 丝行甲铺 | 先采买的丝行甲铺 | `(0, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `silk_shop_b` | `silk_market` | 丝行乙铺 | 补采的丝行乙铺 | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `market_street` | `silk_market` | 市街 | 市集主街 | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `porter_guild` | `silk_market` | 脚夫行 | 扛包脚夫的行会 | `(-1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `sample_desk` | `silk_market` | 样票桌 | 画押换样票的桌案 | `(1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `workshop_gate` | `weaving_hall` | 织坊门 | 织坊的大门 | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `store_room` | `weaving_hall` | 库房 | 织坊库房 | `(1, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `reeling_bench` | `weaving_hall` | 络丝位 | 络丝作业位 | `(2, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `warp_bench` | `weaving_hall` | 牵经位 | 牵经作业位 | `(3, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `loom_row` | `weaving_hall` | 织机列 | 六台织机排布处 | `(4, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `courier_alley` | `weaving_hall` | 传信巷 | 传递消息的巷道 | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `counting_room` | `weaving_hall` | 账房 | 织坊账房 | `(2, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `market_gate` | `silk_market` | 东市口 | 市街通往织坊的有界出入口 | `(2, 0)` | `town` | `["road","boundary"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `market_west_wall` | `silk_market` | 西货墙 | 甲铺和脚夫行外缘实墙，不可穿行 | `(-1, -1)` | `wall` | `["barrier"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `gate_inner` | `weaving_hall` | 门内卸货道 | 坊门内至库南搬运路 | `(0, 1)` | `town` | `["road"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `stock_aisle` | `weaving_hall` | 库南通道 | 不穿库存的后院搬运通道 | `(1, 1)` | `indoor` | `["aisle"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `reel_aisle` | `weaving_hall` | 工位南通道 | 络丝牵经南侧的连续搬运通道 | `(2, 1)` | `indoor` | `["aisle"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `hall_north_wall` | `weaving_hall` | 北机房墙 | 账房和甲机位外缘实墙 | `(3, -2)` | `wall` | `["barrier"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `loom_bay_a` | `weaving_hall` | 织机位甲 | 一至三号机工位 | `(4, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `loom_bay_b` | `weaving_hall` | 织机位乙 | 四至六号机工位 | `(4, 1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `store_room__workshop_gate` | `store_room` | `workshop_gate` | `path` | store_room 至 workshop_gate | 坊内通路 | `[]` | `true / true` |
| `reeling_bench__store_room` | `reeling_bench` | `store_room` | `path` | reeling_bench 至 store_room | 坊内通路 | `[]` | `true / true` |
| `reeling_bench__warp_bench` | `reeling_bench` | `warp_bench` | `path` | reeling_bench 至 warp_bench | 坊内通路 | `[]` | `true / true` |
| `loom_row__warp_bench` | `loom_row` | `warp_bench` | `path` | loom_row 至 warp_bench | 坊内通路 | `[]` | `true / true` |
| `courier_alley__workshop_gate` | `courier_alley` | `workshop_gate` | `path` | courier_alley 至 workshop_gate | 坊内通路 | `[]` | `true / true` |
| `counting_room__store_room` | `counting_room` | `store_room` | `path` | counting_room 至 store_room | 坊内通路 | `[]` | `true / true` |
| `loom_bay_a__loom_row` | `loom_bay_a` | `loom_row` | `path` | loom_bay_a 至 loom_row | 坊内通路（既有端点） | `[]` | `true / true` |
| `loom_bay_b__loom_row` | `loom_bay_b` | `loom_row` | `path` | loom_bay_b 至 loom_row | 坊内通路（既有端点） | `[]` | `true / true` |
| `street_to_a` | `market_street` | `silk_shop_a` | `road` | 市街至甲铺 | 甲铺临街支路 | `[]` | `true / true` |
| `street_to_b` | `market_street` | `silk_shop_b` | `road` | 市街至乙铺 | 乙铺临街支路 | `[]` | `true / true` |
| `guild_to_street` | `porter_guild` | `market_street` | `road` | 脚夫行至市街 | 供货主路，货墙方向无捷径 | `[]` | `true / true` |
| `street_to_samples` | `market_street` | `sample_desk` | `road` | 市街至样票桌 | 市街东段 | `[]` | `true / true` |
| `samples_to_b` | `sample_desk` | `silk_shop_b` | `path` | 样票桌至乙铺 | 店前可选支路 | `[]` | `true / true` |
| `samples_to_market_gate` | `sample_desk` | `market_gate` | `road` | 样票桌至东市口 | 东出口前实际路段 | `[]` | `true / true` |
| `market_gate_to_workshop` | `market_gate` | `workshop_gate` | `gate` | 东市口至织坊门 | 两相邻地区边界门段 | `[]` | `true / true` |
| `gate_to_inner` | `workshop_gate` | `gate_inner` | `path` | 坊门至门内道 | 门内卸货通道 | `[]` | `true / true` |
| `inner_to_stock_aisle` | `gate_inner` | `stock_aisle` | `path` | 门内道至库南道 | 连续搬运通道 | `[]` | `true / true` |
| `stock_aisle_to_store` | `stock_aisle` | `store_room` | `door` | 库房南门 | 库房南向装卸门 | `[]` | `true / true` |
| `stock_to_reel_aisle` | `stock_aisle` | `reel_aisle` | `path` | 库南道至工位南道 | 不穿库存的连续走道 | `[]` | `true / true` |
| `reel_aisle_to_reel` | `reel_aisle` | `reeling_bench` | `path` | 工位南道至络丝位 | 络丝位南向工作入口 | `[]` | `true / true` |
| `courier_to_accounts` | `courier_alley` | `counting_room` | `door` | 传信巷至账房 | 坊内原单递送门 | `[]` | `true / true` |
| `accounts_to_reel` | `counting_room` | `reeling_bench` | `door` | 账房至络丝位 | 坊内工作联系小门 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph silk_market ["一级区块：丝行市集"]
    G_market_gate{{"东市口<br/>market_gate<br/>(2, 0)"}}
    G_market_street{{"市街<br/>market_street<br/>(0, 0)"}}
    G_market_west_wall{{"西货墙<br/>market_west_wall<br/>(-1, -1)"}}
    G_porter_guild{{"脚夫行<br/>porter_guild<br/>(-1, 0)"}}
    G_sample_desk{{"样票桌<br/>sample_desk<br/>(1, 0)"}}
    G_silk_shop_a{{"丝行甲铺<br/>silk_shop_a<br/>(0, -1)"}}
    G_silk_shop_b{{"丝行乙铺<br/>silk_shop_b<br/>(1, -1)"}}
  end
  subgraph weaving_hall ["一级区块：织坊"]
    G_counting_room{{"账房<br/>counting_room<br/>(2, -1)"}}
    G_courier_alley{{"传信巷<br/>courier_alley<br/>(1, -1)"}}
    G_gate_inner{{"门内卸货道<br/>gate_inner<br/>(0, 1)"}}
    G_hall_north_wall{{"北机房墙<br/>hall_north_wall<br/>(3, -2)"}}
    G_loom_bay_a{{"织机位甲<br/>loom_bay_a<br/>(4, -1)"}}
    G_loom_bay_b{{"织机位乙<br/>loom_bay_b<br/>(4, 1)"}}
    G_loom_row{{"织机列<br/>loom_row<br/>(4, 0)"}}
    G_reel_aisle{{"工位南通道<br/>reel_aisle<br/>(2, 1)"}}
    G_reeling_bench{{"络丝位<br/>reeling_bench<br/>(2, 0)"}}
    G_stock_aisle{{"库南通道<br/>stock_aisle<br/>(1, 1)"}}
    G_store_room{{"库房<br/>store_room<br/>(1, 0)"}}
    G_warp_bench{{"牵经位<br/>warp_bench<br/>(3, 0)"}}
    G_workshop_gate{{"织坊门<br/>workshop_gate<br/>(0, 0)"}}
  end
  G_store_room ---|path| G_workshop_gate
  G_reeling_bench ---|path| G_store_room
  G_reeling_bench ---|path| G_warp_bench
  G_loom_row ---|path| G_warp_bench
  G_courier_alley ---|path| G_workshop_gate
  G_counting_room ---|path| G_store_room
  G_loom_bay_a ---|path| G_loom_row
  G_loom_bay_b ---|path| G_loom_row
  G_market_street ---|road| G_silk_shop_a
  G_market_street ---|road| G_silk_shop_b
  G_porter_guild ---|road| G_market_street
  G_market_street ---|road| G_sample_desk
  G_sample_desk ---|path| G_silk_shop_b
  G_sample_desk ---|road| G_market_gate
  G_market_gate ---|gate| G_workshop_gate
  G_workshop_gate ---|path| G_gate_inner
  G_gate_inner ---|path| G_stock_aisle
  G_stock_aisle ---|door| G_store_room
  G_stock_aisle ---|path| G_reel_aisle
  G_reel_aisle ---|path| G_reeling_bench
  G_courier_alley ---|door| G_counting_room
  G_counting_room ---|door| G_reeling_bench
```

## Round 2
本轮继续公开织坊东侧验布、次布、过秤与后院道路；两机位已在首轮用于六机查验。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `weaving_hall` | `weaving_order_graph` | 织坊 | 织坊作业区 | `1` | `null` | `inspect_bench`、`sub_rack`、`hall_yard`、`weigh_post`、`service_walk`、`yard_drain` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `inspect_bench` | `weaving_hall` | 验布案 | 逐匹验布的案台 | `(5, 0)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `sub_rack` | `weaving_hall` | 次布架 | 次布存放架 | `(5, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `hall_yard` | `weaving_hall` | 坊院 | 织坊院落 | `(3, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `weigh_post` | `weaving_hall` | 秤位 | 过秤称量位 | `(3, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `service_walk` | `weaving_hall` | 验案南通道 | 验布案外实际搬运过道，与两机位形成回路 | `(5, 1)` | `indoor` | `["aisle"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `yard_drain` | `weaving_hall` | 坊院排水沟 | 后院南缘敞沟，不能跨沟抄近路 | `(3, 2)` | `ditch` | `["barrier","drain"]` | `true / false` | `Assets/terrain/Li/river.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `inspect_bench__loom_bay_b` | `inspect_bench` | `loom_bay_b` | `path` | inspect_bench 至 loom_bay_b | 坊内通路 | `[]` | `true / true` |
| `inspect_bench__sub_rack` | `inspect_bench` | `sub_rack` | `path` | inspect_bench 至 sub_rack | 坊内通路 | `[]` | `true / true` |
| `loom_row__hall_yard` | `loom_row` | `hall_yard` | `path` | loom_row 至 hall_yard | 坊内通路（既有端点） | `[]` | `true / true` |
| `reel_aisle_to_yard` | `reel_aisle` | `hall_yard` | `path` | 工位南道至坊院 | 库房至后院逐段通路 | `[]` | `true / true` |
| `yard_to_warp` | `hall_yard` | `warp_bench` | `door` | 坊院至牵经位 | 牵经间南门 | `[]` | `true / true` |
| `yard_to_bay_b` | `hall_yard` | `loom_bay_b` | `path` | 坊院至乙机位 | 南侧连续搬运路 | `[]` | `true / true` |
| `accounts_to_weigh` | `counting_room` | `weigh_post` | `path` | 账房至秤位 | 北侧称量通道 | `[]` | `true / true` |
| `weigh_to_warp` | `weigh_post` | `warp_bench` | `path` | 秤位至牵经位 | 北侧工位入口 | `[]` | `true / true` |
| `weigh_to_bay_a` | `weigh_post` | `loom_bay_a` | `path` | 秤位至甲机位 | 北机房墙内侧道路 | `[]` | `true / true` |
| `bay_a_to_subrack` | `loom_bay_a` | `sub_rack` | `path` | 甲机位至次布架 | 甲机位东侧连续通路 | `[]` | `true / true` |
| `loom_row_to_inspect` | `loom_row` | `inspect_bench` | `path` | 布架至验布案 | 中央通道向东接验案 | `[]` | `true / true` |
| `inspect_to_service` | `inspect_bench` | `service_walk` | `path` | 验布案至南过道 | 验案南侧搬运通道 | `[]` | `true / true` |
| `bay_b_to_service` | `loom_bay_b` | `service_walk` | `path` | 乙机位至南过道 | 与验案形成实际回路 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph weaving_hall ["一级区块：织坊"]
    G_counting_room{{"账房（既有）<br/>counting_room<br/>(2, -1)"}}
    G_hall_yard{{"坊院<br/>hall_yard<br/>(3, 1)"}}
    G_inspect_bench{{"验布案<br/>inspect_bench<br/>(5, 0)"}}
    G_loom_bay_a{{"织机位甲（既有）<br/>loom_bay_a<br/>(4, -1)"}}
    G_loom_bay_b{{"织机位乙（既有）<br/>loom_bay_b<br/>(4, 1)"}}
    G_loom_row{{"织机列（既有）<br/>loom_row<br/>(4, 0)"}}
    G_reel_aisle{{"工位南通道（既有）<br/>reel_aisle<br/>(2, 1)"}}
    G_service_walk{{"验案南通道<br/>service_walk<br/>(5, 1)"}}
    G_sub_rack{{"次布架<br/>sub_rack<br/>(5, -1)"}}
    G_warp_bench{{"牵经位（既有）<br/>warp_bench<br/>(3, 0)"}}
    G_weigh_post{{"秤位<br/>weigh_post<br/>(3, -1)"}}
    G_yard_drain{{"坊院排水沟<br/>yard_drain<br/>(3, 2)"}}
  end
  G_inspect_bench ---|path| G_loom_bay_b
  G_inspect_bench ---|path| G_sub_rack
  G_loom_row ---|path| G_hall_yard
  G_reel_aisle ---|path| G_hall_yard
  G_hall_yard ---|door| G_warp_bench
  G_hall_yard ---|path| G_loom_bay_b
  G_counting_room ---|path| G_weigh_post
  G_weigh_post ---|path| G_warp_bench
  G_weigh_post ---|path| G_loom_bay_a
  G_loom_bay_a ---|path| G_sub_rack
  G_loom_row ---|path| G_inspect_bench
  G_inspect_bench ---|path| G_service_walk
  G_loom_bay_b ---|path| G_service_walk
```

## Round 3
本轮新增染晒场一级区块及染缸晾架各地块。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `dye_yard` | `weaving_order_graph` | 染晒场 | 雇定的染晒场 | `1` | `null` | `dye_vat_row`、`vat_one`、`vat_two`、`dry_rack_row`、`rain_shed`、`rain_lane`、`dye_office`、`sunny_yard`、`dye_entrance`、`rack_west_walk`、`dye_drain`、`dye_east_gate`、`wharf_approach` |
| `weaving_hall` | `weaving_order_graph` | 织坊 | 织坊作业区 | `1` | `null` | `hall_side_gate`、`south_lane` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `dye_vat_row` | `dye_yard` | 染缸列 | 染缸排布处 | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `vat_one` | `dye_yard` | 一号缸 | 一号染缸位（容 4 匹） | `(1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `vat_two` | `dye_yard` | 二号缸 | 二号染缸位（容 4 匹） | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `dry_rack_row` | `dye_yard` | 晾架列 | 晾晒晾架（容 24 匹） | `(2, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `rain_shed` | `dye_yard` | 苫棚 | 苫盖避雨的棚 | `(2, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `rain_lane` | `dye_yard` | 避雨巷 | 避雨的巷道 | `(-1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `dye_office` | `dye_yard` | 染场账房 | 染场对账的账房 | `(0, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `sunny_yard` | `dye_yard` | 晒场 | 复晒的场院 | `(1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `hall_side_gate` | `weaving_hall` | 坊南侧门 | 门内卸货道南端通往染场的侧门 | `(0, 2)` | `town` | `["road","boundary"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_lane` | `weaving_hall` | 坊南货巷 | 侧门外接染场西巷的实际路段 | `(0, 3)` | `town` | `["road"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `dye_entrance` | `dye_yard` | 染场西巷口 | 从坊南货巷进入染场后还须沿巷到分料台 | `(-2, 0)` | `town` | `["road","boundary"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `rack_west_walk` | `dye_yard` | 架西通道 | 二号缸通往晾架和苫棚的转运通道 | `(2, -1)` | `town` | `["road"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `dye_drain` | `dye_yard` | 北染水沟 | 二号缸与苫棚外缘敞沟，须绕架西通道 | `(1, -2)` | `ditch` | `["barrier","drain"]` | `true / false` | `Assets/terrain/Li/river.json` |
| `dye_east_gate` | `dye_yard` | 染场东货门 | 晾架外通往码头的货门 | `(3, 0)` | `town` | `["road","boundary"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `wharf_approach` | `dye_yard` | 沿河货路 | 东货门外到码头的实际货运路段 | `(4, 0)` | `town` | `["road"]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `dye_vat_row__vat_one` | `dye_vat_row` | `vat_one` | `path` | dye_vat_row 至 vat_one | 染场通路 | `[]` | `true / true` |
| `dye_vat_row__vat_two` | `dye_vat_row` | `vat_two` | `path` | dye_vat_row 至 vat_two | 染场通路 | `[]` | `true / true` |
| `dry_rack_row__vat_one` | `dry_rack_row` | `vat_one` | `path` | dry_rack_row 至 vat_one | 染场通路 | `[]` | `true / true` |
| `dye_vat_row__rain_lane` | `dye_vat_row` | `rain_lane` | `path` | dye_vat_row 至 rain_lane | 染场通路 | `[]` | `true / true` |
| `dye_office__dye_vat_row` | `dye_office` | `dye_vat_row` | `path` | dye_office 至 dye_vat_row | 染场通路 | `[]` | `true / true` |
| `dry_rack_row__sunny_yard` | `dry_rack_row` | `sunny_yard` | `path` | dry_rack_row 至 sunny_yard | 染场通路 | `[]` | `true / true` |
| `inner_to_side_gate` | `gate_inner` | `hall_side_gate` | `path` | 门内道至南侧门 | 沿库西出入，不越院沟 | `[]` | `true / true` |
| `side_gate_to_lane` | `hall_side_gate` | `south_lane` | `gate` | 南侧门至货巷 | 门外一段实体货巷 | `[]` | `true / true` |
| `lane_to_dye_entrance` | `south_lane` | `dye_entrance` | `road` | 坊南货巷至染场西口 | 相邻地区接壤路段 | `[]` | `true / true` |
| `dye_entrance_to_rain_lane` | `dye_entrance` | `rain_lane` | `road` | 染场西口至避雨巷 | 西侧连续货运路 | `[]` | `true / true` |
| `vat_two_to_rack_walk` | `vat_two` | `rack_west_walk` | `path` | 二号缸至架西通道 | 二缸出布先过架西通道 | `[]` | `true / true` |
| `rack_walk_to_racks` | `rack_west_walk` | `dry_rack_row` | `path` | 架西通道至晾架 | 上架抢收的进出路 | `[]` | `true / true` |
| `rack_walk_to_shed` | `rack_west_walk` | `rain_shed` | `path` | 架西通道至苫棚 | 绕染水沟的避雨通道 | `[]` | `true / true` |
| `office_to_sunny` | `dye_office` | `sunny_yard` | `path` | 染场账房至晒场 | 南侧作业通道 | `[]` | `true / true` |
| `racks_to_east_gate` | `dry_rack_row` | `dye_east_gate` | `path` | 晾架至东货门 | 干布外运货道 | `[]` | `true / true` |
| `east_gate_to_approach` | `dye_east_gate` | `wharf_approach` | `road` | 东货门至沿河货路 | 染场至码头中间路段 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph weaving_hall ["一级区块：织坊"]
    G_gate_inner{{"门内卸货道（既有）<br/>gate_inner<br/>(0, 1)"}}
    G_hall_side_gate{{"坊南侧门<br/>hall_side_gate<br/>(0, 2)"}}
    G_south_lane{{"坊南货巷<br/>south_lane<br/>(0, 3)"}}
  end
  subgraph dye_yard ["一级区块：染晒场"]
    G_dry_rack_row{{"晾架列<br/>dry_rack_row<br/>(2, 0)"}}
    G_dye_drain{{"北染水沟<br/>dye_drain<br/>(1, -2)"}}
    G_dye_east_gate{{"染场东货门<br/>dye_east_gate<br/>(3, 0)"}}
    G_dye_entrance{{"染场西巷口<br/>dye_entrance<br/>(-2, 0)"}}
    G_dye_office{{"染场账房<br/>dye_office<br/>(0, 1)"}}
    G_dye_vat_row{{"染缸列<br/>dye_vat_row<br/>(0, 0)"}}
    G_rack_west_walk{{"架西通道<br/>rack_west_walk<br/>(2, -1)"}}
    G_rain_lane{{"避雨巷<br/>rain_lane<br/>(-1, 0)"}}
    G_rain_shed{{"苫棚<br/>rain_shed<br/>(2, -2)"}}
    G_sunny_yard{{"晒场<br/>sunny_yard<br/>(1, 1)"}}
    G_vat_one{{"一号缸<br/>vat_one<br/>(1, 0)"}}
    G_vat_two{{"二号缸<br/>vat_two<br/>(1, -1)"}}
    G_wharf_approach{{"沿河货路<br/>wharf_approach<br/>(4, 0)"}}
  end
  G_dye_vat_row ---|path| G_vat_one
  G_dye_vat_row ---|path| G_vat_two
  G_dry_rack_row ---|path| G_vat_one
  G_dye_vat_row ---|path| G_rain_lane
  G_dye_office ---|path| G_dye_vat_row
  G_dry_rack_row ---|path| G_sunny_yard
  G_gate_inner ---|path| G_hall_side_gate
  G_hall_side_gate ---|gate| G_south_lane
  G_south_lane ---|road| G_dye_entrance
  G_dye_entrance ---|road| G_rain_lane
  G_vat_two ---|path| G_rack_west_walk
  G_rack_west_walk ---|path| G_dry_rack_row
  G_rack_west_walk ---|path| G_rain_shed
  G_dye_office ---|path| G_sunny_yard
  G_dry_rack_row ---|path| G_dye_east_gate
  G_dye_east_gate ---|road| G_wharf_approach
```

## Round 4
本轮新增商号码头一级区块及验色画押各地块。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `merchant_wharf` | `weaving_order_graph` | 商号码头 | 交割装船的码头 | `1` | `null` | `wharf_gate`、`berth_ship`、`verify_shed`、`sign_desk`、`return_desk`、`sub_wash`、`quay_walk`、`cargo_ramp`、`river_channel`、`river_exit`、`quay_bank` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `wharf_gate` | `merchant_wharf` | 码头门 | 码头的大门 | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `berth_ship` | `merchant_wharf` | 商船泊位 | 商船靠泊位 | `(3, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `verify_shed` | `merchant_wharf` | 验色棚 | 验色的棚屋 | `(1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `sign_desk` | `merchant_wharf` | 画押案 | 画押交割的案台 | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `return_desk` | `merchant_wharf` | 回单案 | 回单归档的案台 | `(1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `sub_wash` | `merchant_wharf` | 拆洗场 | 次布拆洗场 | `(0, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `quay_walk` | `merchant_wharf` | 岸侧货道 | 验色棚与泊位之间的货运通道 | `(2, 0)` | `town` | `["quay","road"]` | `true / true` | `Assets/terrain/Li/road.json` |
| `cargo_ramp` | `merchant_wharf` | 北装卸坡 | 画押案到岸侧的北支路，绕开验色棚 | `(2, -1)` | `town` | `["quay","road"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `river_channel` | `merchant_wharf` | 离泊航道 | 泊位外船行水路，人物不能踏水通行 | `(4, 0)` | `river` | `["waterway"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `river_exit` | `merchant_wharf` | 河段出口 | 商船载本批货驶离本段地区的边界水路 | `(5, 0)` | `river` | `["waterway","boundary"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `quay_bank` | `merchant_wharf` | 泊外深水 | 航道南侧无栈桥的深水岸缘 | `(4, 1)` | `river` | `["barrier","deep_water"]` | `true / false` | `Assets/terrain/Li/river.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `verify_shed__wharf_gate` | `verify_shed` | `wharf_gate` | `path` | verify_shed 至 wharf_gate | 码头通路 | `[]` | `true / true` |
| `sign_desk__verify_shed` | `sign_desk` | `verify_shed` | `path` | sign_desk 至 verify_shed | 码头通路 | `[]` | `true / true` |
| `return_desk__verify_shed` | `return_desk` | `verify_shed` | `path` | return_desk 至 verify_shed | 码头通路 | `[]` | `true / true` |
| `sub_wash__wharf_gate` | `sub_wash` | `wharf_gate` | `path` | sub_wash 至 wharf_gate | 码头通路 | `[]` | `true / true` |
| `approach_to_wharf` | `wharf_approach` | `wharf_gate` | `gate` | 沿河货路至码头门 | 货路到达的地区边界 | `[]` | `true / true` |
| `verify_to_quay` | `verify_shed` | `quay_walk` | `path` | 验色棚至岸道 | 棚外连续搬运路 | `[]` | `true / true` |
| `quay_to_berth` | `quay_walk` | `berth_ship` | `path` | 岸道至首船泊位 | 人车可到同格岸侧，不能继续入航道 | `["land"]` | `true / true` |
| `sign_to_ramp` | `sign_desk` | `cargo_ramp` | `path` | 画押案至北坡 | 岸边北支路 | `[]` | `true / true` |
| `ramp_to_quay` | `cargo_ramp` | `quay_walk` | `path` | 北坡至岸道 | 绕过验色作业棚的支路 | `[]` | `true / true` |
| `return_to_quay` | `return_desk` | `quay_walk` | `path` | 回单案至岸道 | 码头南侧支路 | `[]` | `true / true` |
| `first_berth_to_channel` | `berth_ship` | `river_channel` | `waterway` | 首船泊位至航道 | 只供商船实际离泊 | `["ship_only"]` | `true / true` |
| `channel_to_exit` | `river_channel` | `river_exit` | `waterway` | 航道至河段出口 | 只供船实际驶离本地区 | `["ship_only"]` | `true / true` |

```mermaid
flowchart LR
  subgraph dye_yard ["一级区块：染晒场"]
    G_wharf_approach{{"沿河货路（既有）<br/>wharf_approach<br/>(4, 0)"}}
  end
  subgraph merchant_wharf ["一级区块：商号码头"]
    G_berth_ship{{"商船泊位<br/>berth_ship<br/>(3, 0)"}}
    G_cargo_ramp{{"北装卸坡<br/>cargo_ramp<br/>(2, -1)"}}
    G_quay_bank{{"泊外深水<br/>quay_bank<br/>(4, 1)"}}
    G_quay_walk{{"岸侧货道<br/>quay_walk<br/>(2, 0)"}}
    G_return_desk{{"回单案<br/>return_desk<br/>(1, 1)"}}
    G_river_channel{{"离泊航道<br/>river_channel<br/>(4, 0)"}}
    G_river_exit{{"河段出口<br/>river_exit<br/>(5, 0)"}}
    G_sign_desk{{"画押案<br/>sign_desk<br/>(1, -1)"}}
    G_sub_wash{{"拆洗场<br/>sub_wash<br/>(0, -1)"}}
    G_verify_shed{{"验色棚<br/>verify_shed<br/>(1, 0)"}}
    G_wharf_gate{{"码头门<br/>wharf_gate<br/>(0, 0)"}}
  end
  G_verify_shed ---|path| G_wharf_gate
  G_sign_desk ---|path| G_verify_shed
  G_return_desk ---|path| G_verify_shed
  G_sub_wash ---|path| G_wharf_gate
  G_wharf_approach ---|gate| G_wharf_gate
  G_verify_shed ---|path| G_quay_walk
  G_quay_walk ---|path| G_berth_ship
  G_sign_desk ---|path| G_cargo_ramp
  G_cargo_ramp ---|path| G_quay_walk
  G_return_desk ---|path| G_quay_walk
  G_berth_ship ---|waterway| G_river_channel
  G_river_channel ---|waterway| G_river_exit
```

## Round 5
本轮新增尾批棚与织坊收尾地块。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `merchant_wharf` | `weaving_order_graph` | 商号码头 | 交割装船的码头 | `1` | `null` | `final_shed`、`berth_two`、`berth_three`、`north_channel` |
| `weaving_hall` | `weaving_order_graph` | 织坊 | 织坊作业区 | `1` | `null` | `ledger_room`、`idle_rack`、`receipt_desk`、`east_passage` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `final_shed` | `merchant_wharf` | 尾批棚 | 尾批交割的棚屋 | `(2, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `ledger_room` | `weaving_hall` | 账房阁 | 账册归档的阁屋 | `(6, -1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `idle_rack` | `weaving_hall` | 停机架 | 停机后器具架 | `(6, 1)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `receipt_desk` | `weaving_hall` | 回执案 | 回执收存的案台 | `(5, -2)` | `indoor` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `berth_two` | `merchant_wharf` | 第二船泊位 | 第二只商船独立泊位及同格岸侧装卸点 | `(3, -1)` | `river` | `["berth","quay"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `north_channel` | `merchant_wharf` | 北泊位出航弯 | 第二泊位驶向主航道前实际经过的一段北侧水路 | `(4, -1)` | `river` | `["waterway"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `berth_three` | `merchant_wharf` | 第三船泊位 | 第三只商船独立泊位及同格岸侧装卸点 | `(3, 1)` | `river` | `["berth","quay"]` | `true / true` | `Assets/terrain/Li/river.json` |
| `east_passage` | `weaving_hall` | 东廊 | 验布案东侧至归档阁和器具架的连续走廊 | `(6, 0)` | `indoor` | `["aisle"]` | `true / true` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `berth_ship__final_shed` | `berth_ship` | `final_shed` | `path` | berth_ship 至 final_shed | 码头通路（既有端点） | `[]` | `true / true` |
| `quay_to_second_berth` | `quay_walk` | `berth_two` | `path` | 岸道至第二船泊位 | 二批装船岸侧入口 | `["land"]` | `true / true` |
| `ramp_to_second_berth` | `cargo_ramp` | `berth_two` | `path` | 北坡至第二船泊位 | 北侧装卸支路 | `["land"]` | `true / true` |
| `second_berth_to_north_channel` | `berth_two` | `north_channel` | `waterway` | 第二船泊位至北出航弯 | 第二船先驶离北泊位 | `["ship_only"]` | `true / true` |
| `north_channel_to_main` | `north_channel` | `river_channel` | `waterway` | 北出航弯至主航道 | 转入可驶出本河段的连续主航道 | `["ship_only"]` | `true / true` |
| `quay_to_final_shed` | `quay_walk` | `final_shed` | `path` | 岸道至尾批棚 | 码头南侧连续货道 | `[]` | `true / true` |
| `final_shed_to_third_berth` | `final_shed` | `berth_three` | `path` | 尾批棚至第三船泊位 | 三批装船岸侧入口 | `["land"]` | `true / true` |
| `third_berth_to_channel` | `berth_three` | `river_channel` | `waterway` | 第三船泊位至航道 | 三船实际离泊水路 | `["ship_only"]` | `true / true` |
| `inspect_to_east_passage` | `inspect_bench` | `east_passage` | `path` | 验案至东廊 | 归档沿既有坊内道路实际到东廊 | `[]` | `true / true` |
| `east_passage_to_ledger` | `east_passage` | `ledger_room` | `door` | 东廊至账房阁 | 阁屋入口，不与账房隔格直连 | `[]` | `true / true` |
| `subrack_to_ledger` | `sub_rack` | `ledger_room` | `path` | 次布架至账房阁 | 北侧替代通路 | `[]` | `true / true` |
| `bay_a_to_receipt` | `loom_bay_a` | `receipt_desk` | `path` | 甲机位至回执案 | 沿北侧过道逐格到案 | `[]` | `true / true` |
| `subrack_to_receipt` | `sub_rack` | `receipt_desk` | `path` | 次布架至回执案 | 回执案与北道形成回路 | `[]` | `true / true` |
| `service_to_idle` | `service_walk` | `idle_rack` | `path` | 南过道至器具架 | 归位器具的搬运路 | `[]` | `true / true` |
| `east_passage_to_idle` | `east_passage` | `idle_rack` | `path` | 东廊至器具架 | 阁外南侧工作通道 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph weaving_hall ["一级区块：织坊"]
    G_east_passage{{"东廊<br/>east_passage<br/>(6, 0)"}}
    G_idle_rack{{"停机架<br/>idle_rack<br/>(6, 1)"}}
    G_inspect_bench{{"验布案（既有）<br/>inspect_bench<br/>(5, 0)"}}
    G_ledger_room{{"账房阁<br/>ledger_room<br/>(6, -1)"}}
    G_loom_bay_a{{"织机位甲（既有）<br/>loom_bay_a<br/>(4, -1)"}}
    G_receipt_desk{{"回执案<br/>receipt_desk<br/>(5, -2)"}}
    G_service_walk{{"验案南通道（既有）<br/>service_walk<br/>(5, 1)"}}
    G_sub_rack{{"次布架（既有）<br/>sub_rack<br/>(5, -1)"}}
  end
  subgraph merchant_wharf ["一级区块：商号码头"]
    G_berth_ship{{"商船泊位（既有）<br/>berth_ship<br/>(3, 0)"}}
    G_berth_three{{"第三船泊位<br/>berth_three<br/>(3, 1)"}}
    G_berth_two{{"第二船泊位<br/>berth_two<br/>(3, -1)"}}
    G_cargo_ramp{{"北装卸坡（既有）<br/>cargo_ramp<br/>(2, -1)"}}
    G_final_shed{{"尾批棚<br/>final_shed<br/>(2, 1)"}}
    G_north_channel{{"北泊位出航弯<br/>north_channel<br/>(4, -1)"}}
    G_quay_walk{{"岸侧货道（既有）<br/>quay_walk<br/>(2, 0)"}}
    G_river_channel{{"离泊航道（既有）<br/>river_channel<br/>(4, 0)"}}
  end
  G_berth_ship ---|path| G_final_shed
  G_quay_walk ---|path| G_berth_two
  G_cargo_ramp ---|path| G_berth_two
  G_berth_two ---|waterway| G_north_channel
  G_north_channel ---|waterway| G_river_channel
  G_quay_walk ---|path| G_final_shed
  G_final_shed ---|path| G_berth_three
  G_berth_three ---|waterway| G_river_channel
  G_inspect_bench ---|path| G_east_passage
  G_east_passage ---|door| G_ledger_room
  G_sub_rack ---|path| G_ledger_room
  G_loom_bay_a ---|path| G_receipt_desk
  G_sub_rack ---|path| G_receipt_desk
  G_service_walk ---|path| G_idle_rack
  G_east_passage ---|path| G_idle_rack
```
