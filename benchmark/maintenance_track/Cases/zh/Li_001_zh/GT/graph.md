# Li_001：Graph 拆解

- Graph 根：`old_lane_graph`；名称：旧仓巷地图；说明：旧仓巷火警案例的初始空地图；`asset_path`：`null`
- Initial Graph：三个难度均只包含上述 Graph 根，不预置一级区块、二级地块或 Connection

## Round 1

旧仓巷是一段东西向连续街巷，西接安置院，东接消防站外街；北侧有粮油铺、粮栈和双门旧仓，南侧为居民院落、急救坪与取水设施。北仓后墙、南部明渠为不可穿越边界。每格是一段短街、一个操作位或一个院落，仓内分作业区与走道，尺度一致。地图一次给出完整有限区域，后轮人物物资仍按轮追加。

门外可操作，仓内门道由对应仓门实体状态控制。外围警戒期间，受控门道只允许救灾人员及受控物资，居民返家须等撤警。水带不构成人员捷径，不阻断道路。消防站至巷口至少两段，巷口到第二取水点至少三段；报警后下一 Step 只要求出动。看守可在复检进行时入仓，满足复检结束下一 Step 交接。普通途中地块都必须产生真实移动记录。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `old_lane` | `old_lane_graph` | 旧仓巷 | 从西安置院到东消防站、以仓后墙和南明渠为界的完整街巷 | `1` | `null` | `shelter`、`shelter_access`、`lane_west`、`lane_street`、`night_watch`、`lane_east`、`power_box`、`lane_east_gate`、`lane_mouth`、`exterior_street`、`fire_station`、`grain_shop`、`granary_lane`、`grain_yard`、`granary`、`warehouse_west`、`west_inside`、`store_corridor`、`east_inside`、`warehouse_east`、`power_room`、`residence_south`、`residence_courtyard`、`residence_back`、`aid_point`、`garden`、`relatives_house`、`pump_point`、`second_water`、`water_bay`、`safety_zone`、`clinic_point`、`gear_store`、`market_shutters`、`warehouse_forecourt`、`rear_wall`、`channel_west`、`channel_middle`、`channel_east`、`channel_tail` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `shelter` | `old_lane` | 临时安置点 | 西端安置院 | `(-4, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `shelter_access` | `old_lane` | 安置院门路 | 院门与主巷之间的入口 | `(-3, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `lane_west` | `old_lane` | 西巷 | 粮栈与民居间的街道 | `(-2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `lane_street` | `old_lane` | 巷道集合点 | 救火队集合及器材回收处 | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `night_watch` | `old_lane` | 更夫点 | 中巷值守点，可见东门火光 | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `lane_east` | `old_lane` | 东巷 | 更夫点到配电箱间街道 | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `power_box` | `old_lane` | 配电箱 | 拉闸、修线、合闸和远端设备测试处 | `(2, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `lane_east_gate` | `old_lane` | 东口内街 | 配电箱到巷口间街道 | `(3, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `lane_mouth` | `old_lane` | 巷口 | 增援进入旧仓巷的入口 | `(4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `exterior_street` | `old_lane` | 站前街 | 巷口与消防站间短街 | `(5, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `fire_station` | `old_lane` | 消防站 | 增援出动前待命处 | `(6, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `grain_shop` | `old_lane` | 粮油铺后间 | 煤气罐与桐油桶储间 | `(-4, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `granary_lane` | `old_lane` | 粮油铺支巷 | 独立装卸通道 | `(-3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `grain_yard` | `old_lane` | 粮栈卸货坪 | 粮袋运出门后的落位 | `(-2, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `granary` | `old_lane` | 粮栈 | 粮袋库房及屋顶 | `(-1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `warehouse_west` | `old_lane` | 西仓门外 | 西门操作点，未进仓 | `(0, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `west_inside` | `old_lane` | 西仓作业区 | 西侧明火所在空间 | `(0, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `store_corridor` | `old_lane` | 仓内走道 | 连接东西作业区 | `(1, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `east_inside` | `old_lane` | 东仓作业区 | 东火源、山墙及看守交接处 | `(2, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `warehouse_east` | `old_lane` | 东仓门外 | 东门值守操作处 | `(2, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `power_room` | `old_lane` | 配电房 | 街边设备房 | `(3, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `residence_south` | `old_lane` | 巷南民居 | 在册居民所在前屋 | `(-2, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `residence_courtyard` | `old_lane` | 民居门外院坪 | 前后屋与急救坪间集合处 | `(-1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `residence_back` | `old_lane` | 民居后屋 | 与着火前屋分隔，独立通院门 | `(-2, 2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `aid_point` | `old_lane` | 门外急救坪 | 两名医护接应伤者位置 | `(0, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/clinic.json` |
| `garden` | `old_lane` | 居民菜圃路 | 西侧安全院落间小路 | `(-3, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `relatives_house` | `old_lane` | 亲友居所 | 安置院外的安全院落 | `(-4, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `pump_point` | `old_lane` | 人力水泵位 | 操作员和十二桶水箱；水带通仓内 | `(1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `second_water` | `old_lane` | 第二取水点 | 岸侧操作台；水带通粮栈、民居和粮油铺 | `(2, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `water_bay` | `old_lane` | 渠岸运水路 | 水车通行的陆上岸路 | `(3, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `safety_zone` | `old_lane` | 巷口安全存放区 | 与救治点隔街的物资存放坪 | `(4, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `clinic_point` | `old_lane` | 临时救治点 | 北侧收治室，有值班电话 | `(5, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/clinic.json` |
| `gear_store` | `old_lane` | 消防站器材库 | 接收归还器材的库房 | `(6, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `market_shutters` | `old_lane` | 歇业小铺 | 支巷旁非任务商铺，门前可停留 | `(-3, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `warehouse_forecourt` | `old_lane` | 仓门前院 | 双门外共用院落，供器材转向与候场，不绕过仓门进入室内 | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `rear_wall` | `old_lane` | 旧仓后墙 | 实体围墙，不能形成后门捷径 | `(1, -3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `channel_west` | `old_lane` | 西明渠 | 连续水面无步道 | `(1, 2)` | `river` | `["boundary"]` | `true / false` | `Assets/terrain/Li/river.json` |
| `channel_middle` | `old_lane` | 取水渠段 | 取水台下方水面 | `(2, 2)` | `river` | `["boundary"]` | `true / false` | `Assets/terrain/Li/river.json` |
| `channel_east` | `old_lane` | 东明渠 | 岸道南側水面 | `(3, 2)` | `river` | `["boundary"]` | `true / false` | `Assets/terrain/Li/river.json` |
| `channel_tail` | `old_lane` | 渠尾 | 东南水面边界 | `(4, 2)` | `river` | `["boundary"]` | `true / false` | `Assets/terrain/Li/river.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `west_01` | `shelter` | `shelter_access` | `road` | 安置院门路 | 安置院出入口 | `[]` | `true / true` |
| `west_02` | `shelter_access` | `lane_west` | `road` | 西主巷 | 连续街道 | `[]` | `true / true` |
| `west_03` | `lane_west` | `lane_street` | `road` | 集合点西路 | 连续街道 | `[]` | `true / true` |
| `main_01` | `lane_street` | `night_watch` | `road` | 集合点中路 | 连续街道 | `[]` | `true / true` |
| `main_02` | `night_watch` | `lane_east` | `road` | 更夫点东路 | 连续街道 | `[]` | `true / true` |
| `main_03` | `lane_east` | `power_box` | `road` | 配电箱前路 | 连续街道 | `[]` | `true / true` |
| `main_04` | `power_box` | `lane_east_gate` | `road` | 配电箱东路 | 连续街道 | `[]` | `true / true` |
| `main_05` | `lane_east_gate` | `lane_mouth` | `road` | 东口街道 | 连续街道 | `[]` | `true / true` |
| `outer_01` | `lane_mouth` | `exterior_street` | `road` | 站前西街 | 巷口接站前街 | `[]` | `true / true` |
| `outer_02` | `exterior_street` | `fire_station` | `road` | 站前东街 | 消防站出口 | `[]` | `true / true` |
| `shop_01` | `shelter_access` | `granary_lane` | `road` | 支巷口 | 主巷连接北侧支巷 | `[]` | `true / true` |
| `shop_02` | `granary_lane` | `grain_shop` | `door` | 粮油铺后门 | 警戒生效时仅救灾人员和受控物资进出 | `["cordon_controlled"]` | `true / true` |
| `shop_03` | `granary_lane` | `grain_yard` | `road` | 装卸横路 | 油料铺与粮栈卸货坪相接 | `[]` | `true / true` |
| `shop_04` | `grain_yard` | `granary` | `door` | 粮栈主门 | 粮袋出门的门道 | `[]` | `true / true` |
| `shop_05` | `grain_yard` | `lane_west` | `road` | 卸货坪出口 | 运粮到主巷 | `[]` | `true / true` |
| `shop_06` | `granary_lane` | `market_shutters` | `road` | 小铺支路 | 普通商铺门前支路 | `[]` | `true / true` |
| `warehouse_01` | `night_watch` | `warehouse_west` | `road` | 西门前路 | 通至西门外 | `[]` | `true / true` |
| `warehouse_02` | `warehouse_west` | `west_inside` | `door` | 西仓门道 | 仅西仓门实体开启可通行；警戒时仅救灾人员 | `["west_door_controlled"]` | `true / true` |
| `warehouse_03` | `west_inside` | `store_corridor` | `road` | 西仓走道 | 连续仓内路程 | `[]` | `true / true` |
| `warehouse_04` | `store_corridor` | `east_inside` | `road` | 东仓走道 | 连续仓内路程 | `[]` | `true / true` |
| `warehouse_05` | `east_inside` | `warehouse_east` | `door` | 东仓门道 | 仅东仓门实体开启可通行；警戒时仅救灾人员 | `["east_door_controlled"]` | `true / true` |
| `warehouse_06` | `warehouse_east` | `power_box` | `road` | 箱前门路 | 东门外接配电箱 | `[]` | `true / true` |
| `warehouse_07` | `warehouse_east` | `lane_east` | `road` | 东门斜巷 | 另一条门前接近路线 | `[]` | `true / true` |
| `power_room_door` | `power_box` | `power_room` | `door` | 配电房门 | 街边控制位通设备房 | `[]` | `true / true` |
| `house_01` | `lane_west` | `residence_south` | `door` | 民居前门 | 外围警戒未撤前禁止疏散居民返家，救灾人员可通行 | `["cordon_controlled"]` | `true / true` |
| `house_02` | `residence_south` | `residence_courtyard` | `door` | 前屋侧门 | 居民撤至院坪的出口；外围警戒未撤前禁止疏散居民由此返家 | `["cordon_controlled"]` | `true / true` |
| `house_03` | `residence_courtyard` | `lane_street` | `road` | 院坪巷口 | 院坪通主巷 | `[]` | `true / true` |
| `house_04` | `residence_courtyard` | `residence_back` | `door` | 后屋院门 | 后屋独立入口 | `[]` | `true / true` |
| `house_05` | `residence_courtyard` | `aid_point` | `road` | 急救坪短路 | 院坪至急救坪 | `[]` | `true / true` |
| `house_06` | `aid_point` | `night_watch` | `road` | 急救坪出口 | 接主巷运伤者 | `[]` | `true / true` |
| `garden_01` | `shelter_access` | `garden` | `road` | 菜圃小路口 | 安置院外步行支路 | `[]` | `true / true` |
| `garden_02` | `garden` | `relatives_house` | `door` | 亲友院门 | 安全亲友居所入口 | `[]` | `true / true` |
| `pump_01` | `lane_east` | `pump_point` | `road` | 水泵支路 | 接主巷 | `[]` | `true / true` |
| `pump_02` | `pump_point` | `second_water` | `road` | 取水岸路 | 两取水位之间陆路 | `[]` | `true / true` |
| `pump_03` | `second_water` | `water_bay` | `road` | 运水岸道 | 水车可行岸路 | `[]` | `true / true` |
| `pump_04` | `water_bay` | `lane_east_gate` | `road` | 岸道街口 | 岸路接主巷 | `[]` | `true / true` |
| `safe_01` | `lane_mouth` | `safety_zone` | `road` | 安全区入口 | 受控物资进存放坪 | `[]` | `true / true` |
| `clinic_01` | `lane_mouth` | `clinic_point` | `door` | 救治点入口 | 北侧收治室入口 | `[]` | `true / true` |
| `gear_01` | `fire_station` | `gear_store` | `door` | 器材库门 | 消防站内归还入口 | `[]` | `true / true` |
| `forecourt_west` | `warehouse_forecourt` | `warehouse_west` | `road` | 前院西侧 | 双门外院内通道 | `[]` | `true / true` |
| `forecourt_east` | `warehouse_forecourt` | `warehouse_east` | `road` | 前院东侧 | 双门外院内通道 | `[]` | `true / true` |
| `forecourt_street` | `warehouse_forecourt` | `night_watch` | `road` | 前院街口 | 院落接主巷 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph old_lane ["一级区块：旧仓巷"]
    G_shelter{{"临时安置点<br/>shelter<br/>(-4, 0)"}}
    G_shelter_access{{"安置院门路<br/>shelter_access<br/>(-3, 0)"}}
    G_lane_west{{"西巷<br/>lane_west<br/>(-2, 0)"}}
    G_lane_street{{"巷道集合点<br/>lane_street<br/>(-1, 0)"}}
    G_night_watch{{"更夫点<br/>night_watch<br/>(0, 0)"}}
    G_lane_east{{"东巷<br/>lane_east<br/>(1, 0)"}}
    G_power_box{{"配电箱<br/>power_box<br/>(2, 0)"}}
    G_lane_east_gate{{"东口内街<br/>lane_east_gate<br/>(3, 0)"}}
    G_lane_mouth{{"巷口<br/>lane_mouth<br/>(4, 0)"}}
    G_exterior_street{{"站前街<br/>exterior_street<br/>(5, 0)"}}
    G_fire_station{{"消防站<br/>fire_station<br/>(6, 0)"}}
    G_grain_shop{{"粮油铺后间<br/>grain_shop<br/>(-4, -1)"}}
    G_granary_lane{{"粮油铺支巷<br/>granary_lane<br/>(-3, -1)"}}
    G_grain_yard{{"粮栈卸货坪<br/>grain_yard<br/>(-2, -1)"}}
    G_granary{{"粮栈<br/>granary<br/>(-1, -1)"}}
    G_warehouse_west{{"西仓门外<br/>warehouse_west<br/>(0, -1)"}}
    G_west_inside{{"西仓作业区<br/>west_inside<br/>(0, -2)"}}
    G_store_corridor{{"仓内走道<br/>store_corridor<br/>(1, -2)"}}
    G_east_inside{{"东仓作业区<br/>east_inside<br/>(2, -2)"}}
    G_warehouse_east{{"东仓门外<br/>warehouse_east<br/>(2, -1)"}}
    G_power_room{{"配电房<br/>power_room<br/>(3, -1)"}}
    G_residence_south{{"巷南民居<br/>residence_south<br/>(-2, 1)"}}
    G_residence_courtyard{{"民居门外院坪<br/>residence_courtyard<br/>(-1, 1)"}}
    G_residence_back{{"民居后屋<br/>residence_back<br/>(-2, 2)"}}
    G_aid_point{{"门外急救坪<br/>aid_point<br/>(0, 1)"}}
    G_garden{{"居民菜圃路<br/>garden<br/>(-3, 1)"}}
    G_relatives_house{{"亲友居所<br/>relatives_house<br/>(-4, 1)"}}
    G_pump_point{{"人力水泵位<br/>pump_point<br/>(1, 1)"}}
    G_second_water{{"第二取水点<br/>second_water<br/>(2, 1)"}}
    G_water_bay{{"渠岸运水路<br/>water_bay<br/>(3, 1)"}}
    G_safety_zone{{"巷口安全存放区<br/>safety_zone<br/>(4, 1)"}}
    G_clinic_point{{"临时救治点<br/>clinic_point<br/>(5, -1)"}}
    G_gear_store{{"消防站器材库<br/>gear_store<br/>(6, -1)"}}
    G_market_shutters{{"歇业小铺<br/>market_shutters<br/>(-3, -2)"}}
    G_warehouse_forecourt{{"仓门前院<br/>warehouse_forecourt<br/>(1, -1)"}}
    G_rear_wall{{"旧仓后墙<br/>rear_wall<br/>(1, -3)"}}
    G_channel_west{{"西明渠<br/>channel_west<br/>(1, 2)"}}
    G_channel_middle{{"取水渠段<br/>channel_middle<br/>(2, 2)"}}
    G_channel_east{{"东明渠<br/>channel_east<br/>(3, 2)"}}
    G_channel_tail{{"渠尾<br/>channel_tail<br/>(4, 2)"}}
  end
  G_shelter ---|road| G_shelter_access
  G_shelter_access ---|road| G_lane_west
  G_lane_west ---|road| G_lane_street
  G_lane_street ---|road| G_night_watch
  G_night_watch ---|road| G_lane_east
  G_lane_east ---|road| G_power_box
  G_power_box ---|road| G_lane_east_gate
  G_lane_east_gate ---|road| G_lane_mouth
  G_lane_mouth ---|road| G_exterior_street
  G_exterior_street ---|road| G_fire_station
  G_shelter_access ---|road| G_granary_lane
  G_granary_lane ---|door| G_grain_shop
  G_granary_lane ---|road| G_grain_yard
  G_grain_yard ---|door| G_granary
  G_grain_yard ---|road| G_lane_west
  G_granary_lane ---|road| G_market_shutters
  G_night_watch ---|road| G_warehouse_west
  G_warehouse_west ---|door| G_west_inside
  G_west_inside ---|road| G_store_corridor
  G_store_corridor ---|road| G_east_inside
  G_east_inside ---|door| G_warehouse_east
  G_warehouse_east ---|road| G_power_box
  G_warehouse_east ---|road| G_lane_east
  G_power_box ---|door| G_power_room
  G_lane_west ---|door| G_residence_south
  G_residence_south ---|door| G_residence_courtyard
  G_residence_courtyard ---|road| G_lane_street
  G_residence_courtyard ---|door| G_residence_back
  G_residence_courtyard ---|road| G_aid_point
  G_aid_point ---|road| G_night_watch
  G_shelter_access ---|road| G_garden
  G_garden ---|door| G_relatives_house
  G_lane_east ---|road| G_pump_point
  G_pump_point ---|road| G_second_water
  G_second_water ---|road| G_water_bay
  G_water_bay ---|road| G_lane_east_gate
  G_lane_mouth ---|road| G_safety_zone
  G_lane_mouth ---|door| G_clinic_point
  G_fire_station ---|door| G_gear_store
  G_warehouse_forecourt ---|road| G_warehouse_west
  G_warehouse_forecourt ---|road| G_warehouse_east
  G_warehouse_forecourt ---|road| G_night_watch
```

## Round 2

本轮无新增。沿用完整街区地图。

## Round 3

本轮无新增。实体警戒状态决定受控通路的分类通行。

## Round 4

本轮无新增。沿用完整街区地图。

## Round 5

本轮无新增。沿用完整街区地图。
