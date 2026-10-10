# Myth_005：Graph 拆解

- Graph 根：snowbound_testimony；名称：雪停列车；说明：封闭列车中的独立记录、共同计划与责任边界；asset_path：null。
- 三个 Initial 只含同一空根，Item、Logic 为空。Easy 按首次需要轮预置 Type、Item、原子 Logic；Hard 仅预置 Type、Item；Extreme 自行构造。后轮不覆盖前轮状态。

## Round 1

本轮展开七节可活动客车的完整公共骨架。由车头至车尾依次为检修、调度、乘务、卧铺、休息、餐饮、行李车；每节有前端台、前段走廊、中段、后段走廊、后端台，车与车之间另有连接台。房间是走廊旁的支路，尚未开放的调查用房在后轮追加内部地块，公共过车走廊不依赖其开放。局部统一 cell_size=1.2，格子表示一段短走廊或一个功能分区，不把格数等同于秒数。表中未给通路的隔墙不可穿越；雪地、机车隔壁、尾端封板及原包厢均有明确不可通行边界。原包厢唯一直达门在桑宁看守的门前，内部盥洗处也没有第二出口。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | cell_size | asset_path | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | 客运车组 | 七节车厢、连接平台、封闭包厢与不可通行车外边界 | 1.2 | null | workshop_front、workshop_aisle_front、service_passage、workshop_aisle_rear、workshop_rear、link_workshop_dispatch、dispatch_front、dispatch_aisle_front、dispatch_passage、dispatch_aisle_rear、dispatch_rear、link_dispatch_crew、crew_front、crew_aisle_front、crew_passage、crew_aisle_rear、crew_rear、vestibule、sleeper_front、sleeper_aisle_front、corridor、sleeper_aisle_rear、sleeper_rear、link_sleeper_salon、salon_front、salon_aisle_front、salon、salon_aisle_rear、salon_rear、link_salon_dining、dining_front、dining_aisle_front、dining、dining_aisle_rear、dining_rear、link_dining_baggage、baggage_front、baggage_aisle_front、baggage_passage、baggage_aisle_rear、baggage_rear、workshop_locker、workshop_wash、dispatch_equipment、dispatch_clerk、crew_duty、crew_pantry、other_sleeper、compartment、salon_cabinet、salon_window、dining_kitchen、dining_pantry、baggage_locker、baggage_office、sealed_cabin、sealed_wash、snow_workshop_left、snow_workshop_right、snow_dispatch_left、snow_dispatch_right、snow_crew_left、snow_crew_right、snow_sleeper_left、snow_sleeper_right、snow_salon_left、snow_salon_right、snow_dining_left、snow_dining_right、snow_baggage_left、snow_baggage_right、head_bulkhead、tail_bulkhead、snow_head、snow_tail、snow_platform_left、snow_platform_right |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标(q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| workshop_front | train | 检修车前端台 | 止于封闭机车隔壁的车内端台 | (-24, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| workshop_aisle_front | train | 检修车前廊 | 工具柜间门外通行段 | (-23, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| service_passage | train | 检修车中廊 | 服务间门外，保持过车通行 | (-22, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| workshop_aisle_rear | train | 检修车后廊 | 盥洗区门外通行段 | (-21, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| workshop_rear | train | 检修车后端台 | 通往调度车连接台 | (-20, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_workshop_dispatch | train | 检修调度连接台 | 两节车厢间的封闭风挡通路 | (-19, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| dispatch_front | train | 调度车前端台 | 接检修调度连接台 | (-18, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| dispatch_aisle_front | train | 调度车前廊 | 设备区门外通行段 | (-17, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dispatch_passage | train | 调度车中廊 | 调度室门外，过车不穿调度室 | (-16, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dispatch_aisle_rear | train | 调度车后廊 | 记录员值台门外通行段 | (-15, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dispatch_rear | train | 调度车后端台 | 通往乘务车连接台 | (-14, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_dispatch_crew | train | 调度乘务连接台 | 两节车厢间的封闭风挡通路 | (-13, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| crew_front | train | 乘务车前端台 | 接调度乘务连接台 | (-12, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| crew_aisle_front | train | 乘务车前廊 | 值班室门外通行段 | (-11, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| crew_passage | train | 乘务车中廊 | 贯通乘务车的中段通路 | (-10, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| crew_aisle_rear | train | 乘务车后廊 | 茶水间门外通行段 | (-9, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| crew_rear | train | 乘务车后端台 | 接原封车记录所在连接台 | (-8, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| vestibule | train | 连接平台 | 乘务与卧铺车之间，原封车记录在内侧台，外门保持封闭；台边检查灯复示端与隔间门前接收同一明暗提示，不要求跨端台直接看见另一人 | (-7, 0) | platform | ["check_signal_repeater"] | true / true | Assets/terrain/Myth/platform.json |
| sleeper_front | train | 卧铺车前端台 | 接乘务卧铺连接平台 | (-6, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| sleeper_aisle_front | train | 卧铺车前廊 | 其他乘客包厢门外通路 | (-5, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| corridor | train | 车厢走廊 | 卧铺车中廊，乔简起点，走廊影片覆盖此车公开通路 | (-4, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| sleeper_aisle_rear | train | 卧铺车后廊 | 通往原包厢门前的分岔段 | (-3, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| sleeper_rear | train | 卧铺车后端台 | 通往休息车连接台 | (-2, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_sleeper_salon | train | 卧铺休息连接台 | 两车之间的封闭风挡通路 | (-1, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| salon_front | train | 休息车前端台 | 休息室前方唯一车间入口 | (0, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| salon_aisle_front | train | 休息室前区 | 开柜凹位和前门均在原片视野 | (1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| salon | train | 休息室 | 中央牌桌及结案板所在，两侧单间门开在此区 | (2, 0) | study | [] | true / true | Assets/terrain/Myth/study.json |
| salon_aisle_rear | train | 休息室后区 | 窗边凹位和后门均在原片视野 | (3, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| salon_rear | train | 休息车后端台 | 休息室后方唯一车间出口 | (4, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_salon_dining | train | 休息餐饮连接台 | 两车之间的封闭风挡通路 | (5, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| dining_front | train | 餐车前端台 | 接休息餐饮连接台 | (6, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| dining_aisle_front | train | 餐车前廊 | 厨房门外通路 | (7, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dining | train | 餐车 | 中央等候区与末轮交接柜、交接簿所在 | (8, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dining_aisle_rear | train | 餐车后廊 | 食品储间门外通路 | (9, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dining_rear | train | 餐车后端台 | 通往行李车连接台 | (10, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_dining_baggage | train | 餐饮行李连接台 | 两车之间的封闭风挡通路 | (11, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| baggage_front | train | 行李车前端台 | 接餐饮行李连接台 | (12, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| baggage_aisle_front | train | 行李车前廊 | 私人锁柜门外通路 | (13, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| baggage_passage | train | 行李车中廊 | 行李室门外，通行不穿封存货架 | (14, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| baggage_aisle_rear | train | 行李车后廊 | 行李员值班间门外通路 | (15, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| baggage_rear | train | 行李车后端台 | 止于列车尾端封板 | (16, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| workshop_locker | train | 工具柜间 | 检修车旁间，仅由前廊进出 | (-23, -1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| workshop_wash | train | 检修盥洗区 | 检修车旁间，无通车外出口 | (-21, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dispatch_equipment | train | 调度设备区 | 机柜旁的工作人员活动区 | (-17, -1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| dispatch_clerk | train | 调度值台 | 后廊旁记录员值台 | (-15, 1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| crew_duty | train | 乘务值班室 | 乘务人员公共值班空间 | (-11, -1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| crew_pantry | train | 乘务茶水间 | 乘务车后段旁间 | (-9, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| other_sleeper | train | 其他乘客包厢 | 私人包厢未获准进入，不作为绕路 | (-5, -1) | study | [] | true / false | Assets/terrain/Myth/study.json |
| compartment | train | 隔间门前 | 桑宁与程霜起点，sealed_access 是前方原包厢的唯一封门，门封在本侧可触及；检查灯复示端与连接平台同步明暗，站在此处不代表入室 | (-3, 1) | corridor | ["check_signal_repeater"] | true / true | Assets/terrain/Myth/corridor.json |
| salon_cabinet | train | 开柜凹位 | 前区敞开壁柜和柜前凹位均被原片拍到 | (1, -1) | archive | [] | true / true | Assets/terrain/Myth/archive.json |
| salon_window | train | 窗边座位 | 后区敞开凹位，无隔断藏身空间，原片可见 | (3, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dining_kitchen | train | 餐车厨房 | 与餐厅隔墙，只有前廊房门可进出 | (7, -1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dining_pantry | train | 食品储间 | 餐车后廊旁的储存空间 | (9, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| baggage_locker | train | 私人行李锁柜区 | 未授权开柜，不与调查行李室相通 | (13, -1) | warehouse | [] | true / false | Assets/terrain/Myth/warehouse.json |
| baggage_office | train | 行李员值班间 | 车尾侧的公开工作人员空间 | (15, 1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| sealed_cabin | train | 封存案发包厢 | 遇害所在的实际室内，仅有通向门前的一扇门，当前封闭 | (-3, 2) | study | [] | true / false | Assets/terrain/Myth/study.json |
| sealed_wash | train | 包厢内盥洗角 | 案发包厢内部附属区，无外门和第二出口，随现场封闭 | (-2, 2) | floor | [] | true / false | Assets/terrain/Myth/floor.json |
| snow_workshop_left | train | 检修车左侧积雪 | 车壁外积雪，车窗与外门封闭 | (-23, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_workshop_right | train | 检修车右侧积雪 | 车壁外积雪，不能绕到其他车厢 | (-21, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_dispatch_left | train | 调度车左侧积雪 | 车壁外不可通行雪带 | (-17, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_dispatch_right | train | 调度车右侧积雪 | 车壁外不可通行雪带 | (-15, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_crew_left | train | 乘务车左侧积雪 | 车壁外不可通行雪带 | (-11, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_crew_right | train | 乘务车右侧积雪 | 车壁外不可通行雪带 | (-9, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_sleeper_left | train | 卧铺车左侧积雪 | 私人包厢车窗外不可通行 | (-5, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_sleeper_right | train | 案发包厢窗外积雪 | 封存包厢外壁，窗锁与原封保持，不能出入 | (-3, 3) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_salon_left | train | 休息车左侧积雪 | 开柜外是完整车壁，不是藏身出口 | (1, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_salon_right | train | 休息车右侧积雪 | 窗座外车窗封闭，不通雪地 | (3, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_dining_left | train | 餐车左侧积雪 | 厨房外车壁不可穿越 | (7, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_dining_right | train | 餐车右侧积雪 | 食品间外车壁不可穿越 | (9, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_baggage_left | train | 行李车左侧积雪 | 锁柜区外车壁不可穿越 | (13, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_baggage_right | train | 行李车右侧积雪 | 值班间外车壁不可穿越 | (15, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| head_bulkhead | train | 机车隔壁 | 首端封闭车体边界，不开放驾驶机械区 | (-25, 0) | wall | [] | true / false | Assets/terrain/Myth/wall.json |
| tail_bulkhead | train | 尾端封板 | 列车尾端外门封闭，不得下车 | (17, 0) | wall | [] | true / false | Assets/terrain/Myth/wall.json |
| snow_head | train | 车头雪坡 | 首端车体外不可活动边界 | (-26, 0) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_tail | train | 车尾雪坡 | 尾端车体外不可活动边界 | (18, 0) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_platform_left | train | 连接台左侧雪阶 | 平台左外门外积雪，封车期间不可下车 | (-7, -1) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_platform_right | train | 连接台右侧雪阶 | 平台右外门外积雪，封车期间不可下车 | (-7, 1) | snow | [] | true / false | Assets/terrain/Myth/snow.json |

| Connection ID | a_id | b_id | form | 名称 | 说明 | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| walk_01 | workshop_front | workshop_aisle_front | road | 检修前端段 | 同车内相邻通道 | [] | true / true |
| walk_02 | workshop_aisle_front | service_passage | road | 检修前中段 | 同车内相邻通道 | [] | true / true |
| walk_03 | service_passage | workshop_aisle_rear | road | 检修中后段 | 同车内相邻通道 | [] | true / true |
| walk_04 | workshop_aisle_rear | workshop_rear | road | 检修后端段 | 同车内相邻通道 | [] | true / true |
| walk_05 | workshop_rear | link_workshop_dispatch | door | 检修后端内门 | 只通封闭风挡 | [] | true / true |
| walk_06 | link_workshop_dispatch | dispatch_front | door | 调度前端内门 | 只通封闭风挡 | [] | true / true |
| walk_07 | dispatch_front | dispatch_aisle_front | road | 调度前端段 | 同车内相邻通道 | [] | true / true |
| walk_08 | dispatch_aisle_front | dispatch_passage | road | 调度前中段 | 同车内相邻通道 | [] | true / true |
| walk_09 | dispatch_passage | dispatch_aisle_rear | road | 调度中后段 | 同车内相邻通道 | [] | true / true |
| walk_10 | dispatch_aisle_rear | dispatch_rear | road | 调度后端段 | 同车内相邻通道 | [] | true / true |
| walk_11 | dispatch_rear | link_dispatch_crew | door | 调度后端内门 | 只通封闭风挡 | [] | true / true |
| walk_12 | link_dispatch_crew | crew_front | door | 乘务前端内门 | 只通封闭风挡 | [] | true / true |
| walk_13 | crew_front | crew_aisle_front | road | 乘务前端段 | 同车内相邻通道 | [] | true / true |
| walk_14 | crew_aisle_front | crew_passage | road | 乘务前中段 | 同车内相邻通道 | [] | true / true |
| walk_15 | crew_passage | crew_aisle_rear | road | 乘务中后段 | 同车内相邻通道 | [] | true / true |
| walk_16 | crew_aisle_rear | crew_rear | road | 乘务后端段 | 同车内相邻通道 | [] | true / true |
| walk_17 | crew_rear | vestibule | door | 乘务后端内门 | 只通连接平台内侧 | [] | true / true |
| corridor_vestibule | vestibule | sleeper_front | door | 卧铺前端内门 | 不开放平台外门 | [] | true / true |
| walk_19 | sleeper_front | sleeper_aisle_front | road | 卧铺前端段 | 同车内相邻通道 | [] | true / true |
| walk_20 | sleeper_aisle_front | corridor | road | 卧铺前中段 | 同车内相邻通道 | [] | true / true |
| walk_21 | corridor | sleeper_aisle_rear | road | 卧铺中后段 | 同车内相邻通道 | [] | true / true |
| walk_22 | sleeper_aisle_rear | sleeper_rear | road | 卧铺后端段 | 不经过封存包厢 | [] | true / true |
| corridor_salon | sleeper_rear | link_sleeper_salon | door | 卧铺后端内门 | 通向休息车风挡 | [] | true / true |
| walk_24 | link_sleeper_salon | salon_front | door | 休息前端内门 | 原片前端通道 | [] | true / true |
| walk_25 | salon_front | salon_aisle_front | road | 休息前端段 | 原片完整覆盖 | [] | true / true |
| walk_26 | salon_aisle_front | salon | road | 休息前中段 | 原片完整覆盖 | [] | true / true |
| walk_27 | salon | salon_aisle_rear | road | 休息中后段 | 原片完整覆盖 | [] | true / true |
| walk_28 | salon_aisle_rear | salon_rear | road | 休息后端段 | 原片完整覆盖 | [] | true / true |
| salon_dining | salon_rear | link_salon_dining | door | 休息后端内门 | 通向餐车风挡 | [] | true / true |
| walk_30 | link_salon_dining | dining_front | door | 餐车前端内门 | 通向餐车内部 | [] | true / true |
| walk_31 | dining_front | dining_aisle_front | road | 餐车前端段 | 同车内相邻通道 | [] | true / true |
| walk_32 | dining_aisle_front | dining | road | 餐车前中段 | 同车内相邻通道 | [] | true / true |
| walk_33 | dining | dining_aisle_rear | road | 餐车中后段 | 同车内相邻通道 | [] | true / true |
| walk_34 | dining_aisle_rear | dining_rear | road | 餐车后端段 | 同车内相邻通道 | [] | true / true |
| walk_35 | dining_rear | link_dining_baggage | door | 餐车后端内门 | 通向行李车风挡 | [] | true / true |
| walk_36 | link_dining_baggage | baggage_front | door | 行李前端内门 | 通向行李车内部 | [] | true / true |
| walk_37 | baggage_front | baggage_aisle_front | road | 行李前端段 | 同车内相邻通道 | [] | true / true |
| walk_38 | baggage_aisle_front | baggage_passage | road | 行李前中段 | 同车内相邻通道 | [] | true / true |
| walk_39 | baggage_passage | baggage_aisle_rear | road | 行李中后段 | 同车内相邻通道 | [] | true / true |
| walk_40 | baggage_aisle_rear | baggage_rear | road | 行李后端段 | 同车内相邻通道 | [] | true / true |
| room_01 | workshop_aisle_front | workshop_locker | door | 工具柜间门 | 旁间独立入口 | [] | true / true |
| room_02 | workshop_aisle_rear | workshop_wash | door | 检修盥洗门 | 旁间独立入口 | [] | true / true |
| room_03 | dispatch_aisle_front | dispatch_equipment | door | 设备区门 | 旁间独立入口 | [] | true / true |
| room_04 | dispatch_aisle_rear | dispatch_clerk | door | 调度值台门 | 旁间独立入口 | [] | true / true |
| room_05 | crew_aisle_front | crew_duty | door | 乘务值班门 | 旁间独立入口 | [] | true / true |
| room_06 | crew_aisle_rear | crew_pantry | door | 茶水间门 | 旁间独立入口 | [] | true / true |
| room_07 | sleeper_aisle_front | other_sleeper | door | 私人包厢门 | 当前不获准进入 | [] | true / false |
| compartment_corridor | sleeper_aisle_rear | compartment | road | 门前分岔 | 只到门外，不穿原封 | [] | true / true |
| room_09 | salon_aisle_front | salon_cabinet | road | 开柜凹位通口 | 无门隔，原片可见 | [] | true / true |
| room_10 | salon_aisle_rear | salon_window | road | 窗座凹位通口 | 无门隔，原片可见 | [] | true / true |
| room_11 | dining_aisle_front | dining_kitchen | door | 厨房门 | 旁间唯一入口 | [] | true / true |
| room_12 | dining_aisle_rear | dining_pantry | door | 食品间门 | 旁间唯一入口 | [] | true / true |
| room_13 | baggage_aisle_front | baggage_locker | door | 私人锁柜区门 | 当前不获准进入 | [] | true / false |
| room_14 | baggage_aisle_rear | baggage_office | door | 行李值班门 | 旁间独立入口 | [] | true / true |
| sealed_access | compartment | sealed_cabin | door | 原案发包厢封门 | 全案封闭，外侧由桑宁看守 | [] | true / false |
| sealed_wash_access | sealed_cabin | sealed_wash | door | 包厢内盥洗门 | 位于封存室内，不准进入 | [] | true / false |
| wall_01 | workshop_locker | snow_workshop_left | border | 检修左车壁 | 车壁车窗封闭，非通路 | [] | true / false |
| wall_02 | workshop_wash | snow_workshop_right | border | 检修右车壁 | 车壁车窗封闭，非通路 | [] | true / false |
| wall_03 | dispatch_equipment | snow_dispatch_left | border | 调度左车壁 | 车壁车窗封闭，非通路 | [] | true / false |
| wall_04 | dispatch_clerk | snow_dispatch_right | border | 调度右车壁 | 车壁车窗封闭，非通路 | [] | true / false |
| wall_05 | crew_duty | snow_crew_left | border | 乘务左车壁 | 车壁车窗封闭，非通路 | [] | true / false |
| wall_06 | crew_pantry | snow_crew_right | border | 乘务右车壁 | 车壁车窗封闭，非通路 | [] | true / false |
| wall_07 | other_sleeper | snow_sleeper_left | border | 卧铺左车壁 | 车窗不可出入 | [] | true / false |
| wall_08 | sealed_cabin | snow_sleeper_right | border | 原包厢外窗 | 原封与窗锁不准改动 | [] | true / false |
| wall_09 | salon_cabinet | snow_salon_left | border | 休息左车壁 | 柜后没有出口 | [] | true / false |
| wall_10 | salon_window | snow_salon_right | border | 休息右车壁 | 窗户不作车外通道 | [] | true / false |
| wall_11 | dining_kitchen | snow_dining_left | border | 餐车左车壁 | 厨房不通车外 | [] | true / false |
| wall_12 | dining_pantry | snow_dining_right | border | 餐车右车壁 | 储间不通车外 | [] | true / false |
| wall_13 | baggage_locker | snow_baggage_left | border | 行李左车壁 | 锁柜不通车外 | [] | true / false |
| wall_14 | baggage_office | snow_baggage_right | border | 行李右车壁 | 值班间不通车外 | [] | true / false |
| head_door | workshop_front | head_bulkhead | door | 首端封门 | 不准进入机车与车外 | [] | true / false |
| head_snow | head_bulkhead | snow_head | border | 车头外缘 | 不可活动边界 | [] | true / false |
| tail_door | baggage_rear | tail_bulkhead | door | 尾端封门 | 不准下车 | [] | true / false |
| tail_snow | tail_bulkhead | snow_tail | border | 车尾外缘 | 不可活动边界 | [] | true / false |
| platform_left_exit | vestibule | snow_platform_left | door | 平台左外门 | 原封车记录对应的关闭外门，不作车间通路 | [] | true / false |
| platform_right_exit | vestibule | snow_platform_right | door | 平台右外门 | 原封车记录对应的关闭外门，不作车间通路 | [] | true / false |

```mermaid
flowchart LR
 subgraph train ["客运车组"]
  G_workshop_front{{"检修前端台<br/>workshop_front<br/>(-24, 0)"}}
  G_workshop_aisle_front{{"检修前廊<br/>workshop_aisle_front<br/>(-23, 0)"}}
  G_service_passage{{"检修中廊<br/>service_passage<br/>(-22, 0)"}}
  G_workshop_aisle_rear{{"检修后廊<br/>workshop_aisle_rear<br/>(-21, 0)"}}
  G_workshop_rear{{"检修后端台<br/>workshop_rear<br/>(-20, 0)"}}
  G_link_workshop_dispatch{{"检修调度连接台<br/>link_workshop_dispatch<br/>(-19, 0)"}}
  G_dispatch_front{{"调度前端台<br/>dispatch_front<br/>(-18, 0)"}}
  G_dispatch_aisle_front{{"调度前廊<br/>dispatch_aisle_front<br/>(-17, 0)"}}
  G_dispatch_passage{{"调度中廊<br/>dispatch_passage<br/>(-16, 0)"}}
  G_dispatch_aisle_rear{{"调度后廊<br/>dispatch_aisle_rear<br/>(-15, 0)"}}
  G_dispatch_rear{{"调度后端台<br/>dispatch_rear<br/>(-14, 0)"}}
  G_link_dispatch_crew{{"调度乘务连接台<br/>link_dispatch_crew<br/>(-13, 0)"}}
  G_crew_front{{"乘务前端台<br/>crew_front<br/>(-12, 0)"}}
  G_crew_aisle_front{{"乘务前廊<br/>crew_aisle_front<br/>(-11, 0)"}}
  G_crew_passage{{"乘务中廊<br/>crew_passage<br/>(-10, 0)"}}
  G_crew_aisle_rear{{"乘务后廊<br/>crew_aisle_rear<br/>(-9, 0)"}}
  G_crew_rear{{"乘务后端台<br/>crew_rear<br/>(-8, 0)"}}
  G_vestibule{{"连接平台<br/>vestibule<br/>(-7, 0)"}}
  G_sleeper_front{{"卧铺前端台<br/>sleeper_front<br/>(-6, 0)"}}
  G_sleeper_aisle_front{{"卧铺前廊<br/>sleeper_aisle_front<br/>(-5, 0)"}}
  G_corridor{{"车厢走廊<br/>corridor<br/>(-4, 0)"}}
  G_sleeper_aisle_rear{{"卧铺后廊<br/>sleeper_aisle_rear<br/>(-3, 0)"}}
  G_sleeper_rear{{"卧铺后端台<br/>sleeper_rear<br/>(-2, 0)"}}
  G_link_sleeper_salon{{"卧铺休息连接台<br/>link_sleeper_salon<br/>(-1, 0)"}}
  G_salon_front{{"休息前端台<br/>salon_front<br/>(0, 0)"}}
  G_salon_aisle_front{{"休息前区<br/>salon_aisle_front<br/>(1, 0)"}}
  G_salon{{"休息室<br/>salon<br/>(2, 0)"}}
  G_salon_aisle_rear{{"休息后区<br/>salon_aisle_rear<br/>(3, 0)"}}
  G_salon_rear{{"休息后端台<br/>salon_rear<br/>(4, 0)"}}
  G_link_salon_dining{{"休息餐饮连接台<br/>link_salon_dining<br/>(5, 0)"}}
  G_dining_front{{"餐车前端台<br/>dining_front<br/>(6, 0)"}}
  G_dining_aisle_front{{"餐车前廊<br/>dining_aisle_front<br/>(7, 0)"}}
  G_dining{{"餐车<br/>dining<br/>(8, 0)"}}
  G_dining_aisle_rear{{"餐车后廊<br/>dining_aisle_rear<br/>(9, 0)"}}
  G_dining_rear{{"餐车后端台<br/>dining_rear<br/>(10, 0)"}}
  G_link_dining_baggage{{"餐饮行李连接台<br/>link_dining_baggage<br/>(11, 0)"}}
  G_baggage_front{{"行李前端台<br/>baggage_front<br/>(12, 0)"}}
  G_baggage_aisle_front{{"行李前廊<br/>baggage_aisle_front<br/>(13, 0)"}}
  G_baggage_passage{{"行李中廊<br/>baggage_passage<br/>(14, 0)"}}
  G_baggage_aisle_rear{{"行李后廊<br/>baggage_aisle_rear<br/>(15, 0)"}}
  G_baggage_rear{{"行李后端台<br/>baggage_rear<br/>(16, 0)"}}
  G_workshop_locker{{"工具柜间<br/>workshop_locker<br/>(-23, -1)"}}
  G_workshop_wash{{"检修盥洗区<br/>workshop_wash<br/>(-21, 1)"}}
  G_dispatch_equipment{{"调度设备区<br/>dispatch_equipment<br/>(-17, -1)"}}
  G_dispatch_clerk{{"调度值台<br/>dispatch_clerk<br/>(-15, 1)"}}
  G_crew_duty{{"乘务值班室<br/>crew_duty<br/>(-11, -1)"}}
  G_crew_pantry{{"乘务茶水间<br/>crew_pantry<br/>(-9, 1)"}}
  G_other_sleeper{{"私人包厢<br/>other_sleeper<br/>(-5, -1)"}}
  G_compartment{{"隔间门前<br/>compartment<br/>(-3, 1)"}}
  G_salon_cabinet{{"开柜凹位<br/>salon_cabinet<br/>(1, -1)"}}
  G_salon_window{{"窗边座位<br/>salon_window<br/>(3, 1)"}}
  G_dining_kitchen{{"厨房<br/>dining_kitchen<br/>(7, -1)"}}
  G_dining_pantry{{"食品储间<br/>dining_pantry<br/>(9, 1)"}}
  G_baggage_locker{{"私人锁柜区<br/>baggage_locker<br/>(13, -1)"}}
  G_baggage_office{{"行李员值班间<br/>baggage_office<br/>(15, 1)"}}
  G_sealed_cabin{{"封存案发包厢<br/>sealed_cabin<br/>(-3, 2)"}}
  G_sealed_wash{{"包厢内盥洗角<br/>sealed_wash<br/>(-2, 2)"}}
  G_snow_workshop_left{{"检修左雪带<br/>snow_workshop_left<br/>(-23, -2)"}}
  G_snow_workshop_right{{"检修右雪带<br/>snow_workshop_right<br/>(-21, 2)"}}
  G_snow_dispatch_left{{"调度左雪带<br/>snow_dispatch_left<br/>(-17, -2)"}}
  G_snow_dispatch_right{{"调度右雪带<br/>snow_dispatch_right<br/>(-15, 2)"}}
  G_snow_crew_left{{"乘务左雪带<br/>snow_crew_left<br/>(-11, -2)"}}
  G_snow_crew_right{{"乘务右雪带<br/>snow_crew_right<br/>(-9, 2)"}}
  G_snow_sleeper_left{{"卧铺左雪带<br/>snow_sleeper_left<br/>(-5, -2)"}}
  G_snow_sleeper_right{{"案发窗外积雪<br/>snow_sleeper_right<br/>(-3, 3)"}}
  G_snow_salon_left{{"休息左雪带<br/>snow_salon_left<br/>(1, -2)"}}
  G_snow_salon_right{{"休息右雪带<br/>snow_salon_right<br/>(3, 2)"}}
  G_snow_dining_left{{"餐车左雪带<br/>snow_dining_left<br/>(7, -2)"}}
  G_snow_dining_right{{"餐车右雪带<br/>snow_dining_right<br/>(9, 2)"}}
  G_snow_baggage_left{{"行李左雪带<br/>snow_baggage_left<br/>(13, -2)"}}
  G_snow_baggage_right{{"行李右雪带<br/>snow_baggage_right<br/>(15, 2)"}}
  G_head_bulkhead{{"机车隔壁<br/>head_bulkhead<br/>(-25, 0)"}}
  G_tail_bulkhead{{"尾端封板<br/>tail_bulkhead<br/>(17, 0)"}}
  G_snow_head{{"车头雪坡<br/>snow_head<br/>(-26, 0)"}}
  G_snow_tail{{"车尾雪坡<br/>snow_tail<br/>(18, 0)"}}
  G_snow_platform_left{{"平台左侧雪阶<br/>snow_platform_left<br/>(-7, -1)"}}
  G_snow_platform_right{{"平台右侧雪阶<br/>snow_platform_right<br/>(-7, 1)"}}
 end
 G_workshop_front ---|road| G_workshop_aisle_front ---|road| G_service_passage ---|road| G_workshop_aisle_rear ---|road| G_workshop_rear
 G_workshop_rear ---|door| G_link_workshop_dispatch ---|door| G_dispatch_front
 G_dispatch_front ---|road| G_dispatch_aisle_front ---|road| G_dispatch_passage ---|road| G_dispatch_aisle_rear ---|road| G_dispatch_rear
 G_dispatch_rear ---|door| G_link_dispatch_crew ---|door| G_crew_front
 G_crew_front ---|road| G_crew_aisle_front ---|road| G_crew_passage ---|road| G_crew_aisle_rear ---|road| G_crew_rear
 G_crew_rear ---|door| G_vestibule ---|door| G_sleeper_front
 G_sleeper_front ---|road| G_sleeper_aisle_front ---|road| G_corridor ---|road| G_sleeper_aisle_rear ---|road| G_sleeper_rear
 G_sleeper_rear ---|door| G_link_sleeper_salon ---|door| G_salon_front
 G_salon_front ---|road| G_salon_aisle_front ---|road| G_salon ---|road| G_salon_aisle_rear ---|road| G_salon_rear
 G_salon_rear ---|door| G_link_salon_dining ---|door| G_dining_front
 G_dining_front ---|road| G_dining_aisle_front ---|road| G_dining ---|road| G_dining_aisle_rear ---|road| G_dining_rear
 G_dining_rear ---|door| G_link_dining_baggage ---|door| G_baggage_front
 G_baggage_front ---|road| G_baggage_aisle_front ---|road| G_baggage_passage ---|road| G_baggage_aisle_rear ---|road| G_baggage_rear
 G_workshop_aisle_front ---|door| G_workshop_locker ---|border| G_snow_workshop_left
 G_workshop_aisle_rear ---|door| G_workshop_wash ---|border| G_snow_workshop_right
 G_dispatch_aisle_front ---|door| G_dispatch_equipment ---|border| G_snow_dispatch_left
 G_dispatch_aisle_rear ---|door| G_dispatch_clerk ---|border| G_snow_dispatch_right
 G_crew_aisle_front ---|door| G_crew_duty ---|border| G_snow_crew_left
 G_crew_aisle_rear ---|door| G_crew_pantry ---|border| G_snow_crew_right
 G_sleeper_aisle_front ---|door| G_other_sleeper ---|border| G_snow_sleeper_left
 G_sleeper_aisle_rear ---|road| G_compartment ---|door| G_sealed_cabin ---|door| G_sealed_wash
 G_sealed_cabin ---|border| G_snow_sleeper_right
 G_salon_aisle_front ---|road| G_salon_cabinet ---|border| G_snow_salon_left
 G_salon_aisle_rear ---|road| G_salon_window ---|border| G_snow_salon_right
 G_dining_aisle_front ---|door| G_dining_kitchen ---|border| G_snow_dining_left
 G_dining_aisle_rear ---|door| G_dining_pantry ---|border| G_snow_dining_right
 G_baggage_aisle_front ---|door| G_baggage_locker ---|border| G_snow_baggage_left
 G_baggage_aisle_rear ---|door| G_baggage_office ---|border| G_snow_baggage_right
 G_workshop_front ---|door| G_head_bulkhead ---|border| G_snow_head
 G_baggage_rear ---|door| G_tail_bulkhead ---|border| G_snow_tail
 G_vestibule ---|door| G_snow_platform_left
 G_vestibule ---|door| G_snow_platform_right
```

## Round 2

历史休息室摄点位于中央牌桌上方，前中后区沿车厢敞开，两处凹位的通口朝向公共空间，无屏风和柜板遮挡其内部；其连续视野对应 salon_front、salon_aisle_front、salon、salon_aisle_rear、salon_rear、salon_cabinet、salon_window，以及中央两侧当时关闭的单间门面。未开放单间不属于已拍到的内部空间。原卷现在由调度投影台保管检视，投影台不是历史拍摄位置，也不据后来进入休息室的人改写旧画面。核验台与投影台在同一房间，可见共同投影提示；读取原画面仍须实际到投影台。

本轮只开调度车中廊旁的调查房门，前后过车通道早已存在。原卷、检视器与杜衡在投影台；校时带与回执载体在门内核验台，两个工作位同处调度室。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | cell_size | asset_path | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | 客运车组 | 七节车厢、连接平台、封闭包厢与不可通行车外边界 | 1.2 | null | dispatch、dispatch_projection、dispatch_rack |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标(q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| dispatch | train | 调度室 | 门内核验台，放独立校时带与车站回执接收载体；与内侧投影台同室，可见共同投影及收卷提示 | (-16, -1) | archive | ["projection_signal"] | true / true | Assets/terrain/Myth/archive.json |
| dispatch_projection | train | 调度投影台 | 原卷检视器与休息室连续原片的当前检视点，同室可见共同提示；本台不代表原片历史摄点，也不是车间通道 | (-16, -2) | laboratory | ["projection_signal"] | true / true | Assets/terrain/Myth/laboratory.json |
| dispatch_rack | train | 原卷保管架 | 调度室内侧储架，无第二出入口 | (-15, -2) | archive | [] | true / true | Assets/terrain/Myth/archive.json |

| Connection ID | a_id | b_id | form | 名称 | 说明 | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| vestibule_dispatch | dispatch_passage | dispatch | door | 调度室门 | 从中廊进入调度室，不跨车厢 | [] | true / true |
| dispatch_projection_access | dispatch | dispatch_projection | road | 投影台内道 | 房内相邻工作位 | [] | true / true |
| dispatch_rack_access | dispatch_projection | dispatch_rack | road | 保管架内道 | 室内尽端，没有车外出口 | [] | true / true |

```mermaid
flowchart LR
 subgraph train ["客运车组"]
  G_dispatch_passage{{"调度车中廊（既有）<br/>dispatch_passage<br/>(-16, 0)"}}
  G_dispatch{{"调度室<br/>dispatch<br/>(-16, -1)"}}
  G_dispatch_projection{{"调度投影台<br/>dispatch_projection<br/>(-16, -2)"}}
  G_dispatch_rack{{"原卷保管架<br/>dispatch_rack<br/>(-15, -2)"}}
 end
 G_dispatch_passage ---|door| G_dispatch ---|road| G_dispatch_projection ---|road| G_dispatch_rack
```

## Round 3

本轮开放检修车中廊旁的服务间。原报警座与原条核验位置在门内前区，两个空载夹具在独立检修台；移动测量从原报警端前区离开，沿车内走廊经过调度与乘务车到卧铺门前，不必穿过调度室。两项按压持续在检修台进行，程霜返回该台告知后才松手。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | cell_size | asset_path | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | 客运车组 | 七节车厢、连接平台、封闭包厢与不可通行车外边界 | 1.2 | null | service、service_bench、service_parts |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标(q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| service | train | 服务间 | 原报警座所在的门内前区、原条核验处及单程测量起点 | (-22, -1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| service_bench | train | 空载检修台 | 报警与锁柄夹具并排，复现局部机制，不冒充原外锁位置 | (-22, -2) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| service_parts | train | 检修备件架 | 原乙钥匙与收条存放处，服务间内侧尽端 | (-21, -2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |

| Connection ID | a_id | b_id | form | 名称 | 说明 | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| dispatch_service | service_passage | service | door | 服务间内门 | 连接检修车中廊与原报警端前区 | [] | true / true |
| service_bench_access | service | service_bench | road | 检修台内道 | 服务间前区到独立空载夹具 | [] | true / true |
| service_parts_access | service_bench | service_parts | road | 备件架内道 | 室内尽端，没有第二出入口 | [] | true / true |

```mermaid
flowchart LR
 subgraph train ["客运车组"]
  G_service_passage{{"检修车中廊（既有）<br/>service_passage<br/>(-22, 0)"}}
  G_service{{"服务间<br/>service<br/>(-22, -1)"}}
  G_service_bench{{"空载检修台<br/>service_bench<br/>(-22, -2)"}}
  G_service_parts{{"检修备件架<br/>service_parts<br/>(-21, -2)"}}
 end
 G_service_passage ---|door| G_service ---|road| G_service_bench ---|road| G_service_parts
```

## Round 4

行李车公共走廊一直通行，本轮开放其中央调查行李室。三卡、短笺、色带与寄件簿均在内侧检验桌；再内一格是同一房间的封存架，无后门，后轮第三组询问使用检验桌。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | cell_size | asset_path | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | 客运车组 | 七节车厢、连接平台、封闭包厢与不可通行车外边界 | 1.2 | null | baggage、baggage_table、baggage_racks |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标(q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| baggage | train | 行李室 | 中廊旁的独立房门内区，过车不穿此室 | (14, -1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| baggage_table | train | 行李检验桌 | 原纸检视及后轮闻舟独立询问的内侧桌位；台边有工作提示灯复示端，关上行李室门仍可看见明暗信号，不传递其他房间的声音或文字 | (14, -2) | archive | ["work_signal_repeater"] | true / true | Assets/terrain/Myth/archive.json |
| baggage_racks | train | 行李封存架 | 检验桌后的室内尽端，无车外门 | (15, -2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |

| Connection ID | a_id | b_id | form | 名称 | 说明 | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| dining_baggage | baggage_passage | baggage | door | 行李室内门 | 仅从行李车中廊进入 | [] | true / true |
| baggage_table_access | baggage | baggage_table | road | 检验桌内道 | 门内区到内侧工作桌 | [] | true / true |
| baggage_rack_access | baggage_table | baggage_racks | road | 封存架内道 | 室内尽端，没有第二出口 | [] | true / true |

```mermaid
flowchart LR
 subgraph train ["客运车组"]
  G_baggage_passage{{"行李车中廊（既有）<br/>baggage_passage<br/>(14, 0)"}}
  G_baggage{{"行李室<br/>baggage<br/>(14, -1)"}}
  G_baggage_table{{"行李检验桌<br/>baggage_table<br/>(14, -2)"}}
  G_baggage_racks{{"行李封存架<br/>baggage_racks<br/>(15, -2)"}}
 end
 G_baggage_passage ---|door| G_baggage ---|road| G_baggage_table ---|road| G_baggage_racks
```

## Round 5

三处桌边的灯号复示端共用非语音提示回路，西门、东门和行李室门关闭后，各桌仍能收到同一次开始或结束明暗提示；回路不传送口供、图像或物证，不控制任何门锁和报警机构。灯号不需要另派人员穿过闭门传递。西、东单间的实体隔音墙和各自唯一门共同隔绝谈话，行李检验桌位于隔着餐车的独立房间。

走廊原片的历史摄点在卧铺后廊，视野覆盖通向隔间门前的支路、原封门外侧锁柄及门槛外的进出次序，侧向取景不覆盖包厢和盥洗角内部。该原卷现在在东单间内桌检视，与调度室的休息室原卷是两个独立原物；检视旧画面不要求进入封存包厢或返回历史摄点。

本轮开启休息车中央两侧的隔音单间。两室各有门内区和内侧桌位，只有各自通向休息室的门，没有互通门或外窗出口。顾岚与程霜在西桌，周汀与乔简在东桌，杜衡与闻舟在行李检验桌。乔简沿行李桌—西桌—东桌—行李桌的内廊路线携同一计划原笺，逐桌向本人出示原署名栏；两张牌局卡不能替代这份原笺。原笺交回杜衡后，乔简再回东桌，三处才关门开始询问。内桌与房门分成相邻地块，开闭门者须走到门边，再返回本组桌位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | cell_size | asset_path | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | 客运车组 | 七节车厢、连接平台、封闭包厢与不可通行车外边界 | 1.2 | null | west_room、west_desk、east_room、east_desk |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标(q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| west_room | train | 西侧单间 | 隔音单间门内区，唯一入口为 salon_west，与东室无通门；门闭后墙体及门隔绝谈话 | (2, -1) | study | ["sound_insulated"] | true / true | Assets/terrain/Myth/study.json |
| west_desk | train | 西单间询问桌 | 顾岚与程霜的内侧桌位，签领手套证物在此；关门后可见本桌共同灯号复示端，只显示开始和结束提示 | (2, -2) | study | ["work_signal_repeater"] | true / true | Assets/terrain/Myth/study.json |
| east_room | train | 东侧单间 | 隔音单间门内区，唯一入口为 salon_east，与西室无通门；门闭后墙体及门隔绝谈话 | (2, 1) | study | ["sound_insulated"] | true / true | Assets/terrain/Myth/study.json |
| east_desk | train | 东单间询问桌 | 周汀与乔简的内侧桌位，独立走廊原片和衣扣在此检视；关门后可见本桌共同灯号复示端，只显示开始和结束提示 | (2, 2) | study | ["work_signal_repeater"] | true / true | Assets/terrain/Myth/study.json |

| Connection ID | a_id | b_id | form | 名称 | 说明 | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| salon_west | salon | west_room | door | 西单间门 | 独立询问通路 | [] | true / true |
| salon_east | salon | east_room | door | 东单间门 | 独立询问通路 | [] | true / true |
| west_desk_access | west_room | west_desk | road | 西桌内道 | 只通本室内侧桌位 | [] | true / true |
| east_desk_access | east_room | east_desk | road | 东桌内道 | 只通本室内侧桌位 | [] | true / true |

```mermaid
flowchart LR
 subgraph train ["客运车组"]
  G_salon{{"休息室（既有）<br/>salon<br/>(2, 0)"}}
  G_west{{"西侧单间<br/>west_room<br/>(2, -1)"}}
  G_east{{"东侧单间<br/>east_room<br/>(2, 1)"}}
  G_west_desk{{"西询问桌<br/>west_desk<br/>(2, -2)"}}
  G_east_desk{{"东询问桌<br/>east_desk<br/>(2, 2)"}}
 end
 G_salon ---|door| G_west
 G_salon ---|door| G_east
 G_west ---|road| G_west_desk
 G_east ---|road| G_east_desk
```

## Round 6

本轮无新增。下图复用原有完整分段通道展示交接消息返回门前的路线，不建立餐车直达门前的捷径。

```mermaid
flowchart LR
 subgraph train ["客运车组（既有）"]
  G_dining{{"餐车（既有）<br/>dining<br/>(8, 0)"}}
  G_dining_aisle_front{{"餐车前廊（既有）<br/>dining_aisle_front<br/>(7, 0)"}}
  G_dining_front{{"餐车前端台（既有）<br/>dining_front<br/>(6, 0)"}}
  G_link_salon_dining{{"休息餐饮连接台（既有）<br/>link_salon_dining<br/>(5, 0)"}}
  G_salon_rear{{"休息后端台（既有）<br/>salon_rear<br/>(4, 0)"}}
  G_salon_aisle_rear{{"休息后区（既有）<br/>salon_aisle_rear<br/>(3, 0)"}}
  G_salon{{"休息室（既有）<br/>salon<br/>(2, 0)"}}
  G_salon_aisle_front{{"休息前区（既有）<br/>salon_aisle_front<br/>(1, 0)"}}
  G_salon_front{{"休息前端台（既有）<br/>salon_front<br/>(0, 0)"}}
  G_link_sleeper_salon{{"卧铺休息连接台（既有）<br/>link_sleeper_salon<br/>(-1, 0)"}}
  G_sleeper_rear{{"卧铺后端台（既有）<br/>sleeper_rear<br/>(-2, 0)"}}
  G_sleeper_aisle_rear{{"卧铺后廊（既有）<br/>sleeper_aisle_rear<br/>(-3, 0)"}}
  G_compartment{{"隔间门前（既有）<br/>compartment<br/>(-3, 1)"}}
 end
 G_dining ---|road| G_dining_aisle_front ---|road| G_dining_front ---|door| G_link_salon_dining ---|door| G_salon_rear ---|road| G_salon_aisle_rear ---|road| G_salon ---|road| G_salon_aisle_front ---|road| G_salon_front ---|door| G_link_sleeper_salon ---|door| G_sleeper_rear ---|road| G_sleeper_aisle_rear ---|road| G_compartment
```
