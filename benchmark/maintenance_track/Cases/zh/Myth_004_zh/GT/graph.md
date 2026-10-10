# Myth_004：Graph 拆解

Graph 根 id：`glass_court`；name：`玻璃庭院`；description：`四盒教学样本的独立观察、交叉归类和标签纠正现场`；asset_path：`null`。
三个难度 Initial 均只含上述相同根。

## Round 1

完整玻璃庭院采用半径4的连续六边形场地；后轮在预留位置补入冷光与编目工作翼。格边长2.6米，相邻中心约4.50米；两台仪器同处一个检验工作间，安宁能近旁看护四盒。入口、展廊、包装收货、庭院维护与工作室各有明确占地；外围玻璃墙及排水池不可穿越，border只表示实体接壤。中廊与西庭院的有顶回廊提供合理备选路线，不要求操作者搬运样本时涉水或冒雨。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `court` | `glass_court` | 玻璃庭院馆区 | 有顶庭院、接收包装区、分室检验与编目建筑；格边长2.6米 | `2.6` | `null` | `reception`、`passage`、`west`、`east`、`south_gallery`、`entrance`、`west_approach`、`west_lobby`、`east_gallery`、`north_gallery`、`north_walk`、`courtyard_path`、`southwest_gallery`、`west_courtyard`、`ticket_shelter`、`garden_walk`、`garden_corner`、`east_courtyard`、`southeast_gallery`、`loading_bay`、`store`、`packing`、`optics_store`、`archive_shelf`、`west_wall`、`drain`、`waterbed`、`dark_partition`、`north_wall`、`cold_wall`、`glass_corner`、`ventilation`、`wall_a`、`wall_b`、`wall_c`、`wall_d`、`wall_e`、`wall_f`、`wall_g`、`wall_h`、`wall_i`、`wall_j`、`wall_k`、`wall_l`、`wall_m`、`wall_n`、`wall_o`、`wall_p`、`wall_q`、`wall_r`、`wall_s`、`wall_t`、`wall_u`、`wall_v`、`wall_w`、`gate` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `reception` | `court` | 接收台 | 四盒原卡登记与入馆交接现场 | `(0, 2)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `passage` | `court` | 中央通廊 | 东西检验翼与南展廊交会点 | `(0, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west` | `court` | 西检验桌 | 有顶西工作间；北南两透射架各有两盒观察位，光路独立且遮挡窗外雨影。两位操作者、安宁及四盒同场，祁序和丁溪可在旁见证；报告书写面与受检位分开，同室移位不另作跨地块移动 | `(-3, 0)` | `laboratory` | `["covered"]` | `true / true` | `Assets/terrain/Myth/laboratory.json` |
| `east` | `court` | 东检验桌 | 东检验翼的整理与仪器准备工作面 | `(2, 0)` | `laboratory` | `[]` | `true / true` | `Assets/terrain/Myth/laboratory.json` |
| `south_gallery` | `court` | 南展廊 | 接收台到主廊的有顶步行段 | `(0, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `entrance` | `court` | 访客前厅 | 接收台外的防雨入口缓冲区 | `(0, 3)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `west_approach` | `court` | 西展廊 | 主廊至西检验翼的连续道路 | `(-1, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west_lobby` | `court` | 西检验前室 | 透射工作间入口前的干燥缓冲区 | `(-2, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `east_gallery` | `court` | 东展廊 | 主廊至东桌的步行段 | `(1, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `north_gallery` | `court` | 北侧展廊 | 主廊北侧的有顶绕行起点 | `(0, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `north_walk` | `court` | 西北回廊 | 连接北展廊与西前室的备选通路 | `(-1, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `courtyard_path` | `court` | 西庭院回廊 | 接收与西检验翼之间的有顶庭院路 | `(-1, 1)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `southwest_gallery` | `court` | 西南展廊 | 接收台旁的庭院入口段 | `(-1, 2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west_courtyard` | `court` | 西庭院北段 | 绕过中央人流的有顶通道 | `(-2, 1)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `ticket_shelter` | `court` | 避雨候场区 | 开幕延期后访客使用的有顶空场 | `(-1, 3)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `garden_walk` | `court` | 庭院维护步道 | 候场区外沿的有顶步行路 | `(-2, 3)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `garden_corner` | `court` | 排水维护台 | 维护步道末端，不能由此跨沟进入实验室 | `(-3, 3)` | `courtyard` | `[]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `east_courtyard` | `court` | 东庭院回廊 | 有顶庭院另一侧，连接接收与东展廊 | `(1, 1)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `southeast_gallery` | `court` | 东南雨廊 | 接收台至包装收货区的有顶路线 | `(1, 2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `loading_bay` | `court` | 馆内收货区 | 展品交入后的暂放区，非样本检查终点 | `(2, 1)` | `warehouse` | `["covered"]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `store` | `court` | 包材库 | 未使用包装的存放间 | `(3, 0)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `packing` | `court` | 包装工作区 | 东检验翼旁的清洁包装工作面 | `(3, -1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `optics_store` | `court` | 光学备件间 | 西检验前室旁的器具存放空间 | `(-2, -1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `archive_shelf` | `court` | 北封闭档柜区 | 北翼固定柜墙占地，不是步行通道 | `(0, -3)` | `wall` | `["closed_storage"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `west_wall` | `court` | 西工作间玻璃墙 | 不可从庭院直接穿入工作间 | `(-3, 1)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `drain` | `court` | 西排水沟 | 雨水排放沟槽，不可带盒涉越 | `(-3, 2)` | `drain` | `["barrier"]` | `true / false` | `Assets/terrain/Myth/water.json` |
| `waterbed` | `court` | 中庭蓄水花池 | 分隔两侧道路，不能抄近道踏入 | `(-2, 2)` | `garden` | `["barrier"]` | `true / false` | `Assets/terrain/Myth/water.json` |
| `dark_partition` | `court` | 遮光隔墙 | 北侧工作翼与光学备件区之间的实体隔断 | `(-1, -2)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `north_wall` | `court` | 北编目翼外墙 | 固定玻璃与遮光层形成的建筑边界 | `(1, -3)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `cold_wall` | `court` | 冷光翼北墙 | 不向室外开放的实体工作翼边界 | `(2, -3)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `glass_corner` | `court` | 东北玻璃墙角 | 固定建筑边界 | `(3, -3)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `ventilation` | `court` | 通风设备基座 | 固定设备占地，不可从包装区穿越 | `(3, -2)` | `wall` | `["barrier"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_a` | `court` | 西围界一 | 固定玻璃围界，不是步行地面 | `(-4, 0)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_b` | `court` | 西围界二 | 固定玻璃围界，不是步行地面 | `(-4, 1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_c` | `court` | 西围界三 | 固定玻璃围界，不是步行地面 | `(-4, 2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_d` | `court` | 西围界四 | 固定玻璃围界，不是步行地面 | `(-4, 3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_e` | `court` | 西南围界 | 固定玻璃围界，不是步行地面 | `(-4, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_f` | `court` | 南围界一 | 固定玻璃围界，不是步行地面 | `(-3, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_g` | `court` | 南围界二 | 固定玻璃围界，不是步行地面 | `(-2, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_h` | `court` | 南围界三 | 固定玻璃围界，不是步行地面 | `(-1, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `gate` | `court` | 庭院正门 | 访客与材料交入场馆的正式入口内侧 | `(0, 4)` | `floor` | `["entrance"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `wall_i` | `court` | 东南围界一 | 固定玻璃围界，不是步行地面 | `(1, 3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_j` | `court` | 东南围界二 | 固定玻璃围界，不是步行地面 | `(2, 2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_k` | `court` | 东围界一 | 固定玻璃围界，不是步行地面 | `(3, 1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_l` | `court` | 东围界二 | 固定玻璃围界，不是步行地面 | `(4, 0)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_m` | `court` | 东围界三 | 固定玻璃围界，不是步行地面 | `(4, -1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_n` | `court` | 东围界四 | 固定玻璃围界，不是步行地面 | `(4, -2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_o` | `court` | 东北围界 | 固定玻璃围界，不是步行地面 | `(4, -3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_p` | `court` | 北围界一 | 固定玻璃围界，不是步行地面 | `(4, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_q` | `court` | 北围界二 | 固定玻璃围界，不是步行地面 | `(3, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_r` | `court` | 北围界三 | 固定玻璃围界，不是步行地面 | `(2, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_s` | `court` | 北围界四 | 固定玻璃围界，不是步行地面 | `(1, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_t` | `court` | 西北围界一 | 固定玻璃围界，不是步行地面 | `(0, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_u` | `court` | 西北围界二 | 固定玻璃围界，不是步行地面 | `(-1, -3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_v` | `court` | 西北围界三 | 固定玻璃围界，不是步行地面 | `(-2, -2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_w` | `court` | 西北围界四 | 固定玻璃围界，不是步行地面 | `(-3, -1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_entrance` | `gate` | `entrance` | `road` | 正门内段 | 进入有顶前厅 | `[]` | `true / true` |
| `entrance_reception` | `entrance` | `reception` | `door` | 接收厅门 | 前厅与接收台相邻 | `[]` | `true / true` |
| `reception_south_gallery` | `reception` | `south_gallery` | `road` | 南展廊入口 | 有顶运输通路 | `[]` | `true / true` |
| `south_gallery_passage` | `south_gallery` | `passage` | `road` | 南展廊内段 | 逐段抵达主廊 | `[]` | `true / true` |
| `passage_west_approach` | `passage` | `west_approach` | `road` | 西展廊入口 | 有顶运输通路 | `[]` | `true / true` |
| `west_approach_west_lobby` | `west_approach` | `west_lobby` | `road` | 西检验翼前段 | 逐段抵达前室 | `[]` | `true / true` |
| `west_lobby_west` | `west_lobby` | `west` | `door` | 透射工作间门 | 四盒同批通过前室进屋 | `[]` | `true / true` |
| `passage_east_gallery` | `passage` | `east_gallery` | `road` | 东展廊入口 | 有顶运输通路 | `[]` | `true / true` |
| `east_gallery_east` | `east_gallery` | `east` | `door` | 东工作间门 | 抵达东翼准备桌 | `[]` | `true / true` |
| `passage_north_gallery` | `passage` | `north_gallery` | `road` | 北展廊入口 | 主廊备选通路 | `[]` | `true / true` |
| `north_gallery_north_walk` | `north_gallery` | `north_walk` | `road` | 北回廊段 | 有顶备选通路 | `[]` | `true / true` |
| `north_walk_west_lobby` | `north_walk` | `west_lobby` | `road` | 西前室北接段 | 可绕过西展廊抵达同一前室 | `[]` | `true / true` |
| `west_lobby_optics_store` | `west_lobby` | `optics_store` | `door` | 光学备件门 | 前室旁功能区 | `[]` | `true / true` |
| `reception_southwest_gallery` | `reception` | `southwest_gallery` | `road` | 西南展廊入口 | 有顶庭院路线 | `[]` | `true / true` |
| `southwest_gallery_courtyard_path` | `southwest_gallery` | `courtyard_path` | `road` | 西庭院南段 | 不踏入蓄水池 | `[]` | `true / true` |
| `courtyard_path_west_approach` | `courtyard_path` | `west_approach` | `road` | 西庭院回馆段 | 有顶运输通路 | `[]` | `true / true` |
| `courtyard_path_west_courtyard` | `courtyard_path` | `west_courtyard` | `road` | 西庭院横段 | 可绕过中央人流 | `[]` | `true / true` |
| `west_courtyard_west_lobby` | `west_courtyard` | `west_lobby` | `road` | 西庭院前室段 | 庭院路线的检验入口 | `[]` | `true / true` |
| `entrance_ticket_shelter` | `entrance` | `ticket_shelter` | `road` | 候场入口 | 有顶候场区 | `[]` | `true / true` |
| `ticket_shelter_southwest_gallery` | `ticket_shelter` | `southwest_gallery` | `road` | 候场回馆段 | 通回接收区 | `[]` | `true / true` |
| `ticket_shelter_garden_walk` | `ticket_shelter` | `garden_walk` | `road` | 维护步道入口 | 沿池外侧步行 | `[]` | `true / true` |
| `garden_walk_garden_corner` | `garden_walk` | `garden_corner` | `road` | 维护步道末段 | 到排水维护台止步 | `[]` | `true / true` |
| `reception_southeast_gallery` | `reception` | `southeast_gallery` | `road` | 东南雨廊入口 | 有顶材料运输通路 | `[]` | `true / true` |
| `southeast_gallery_east_courtyard` | `southeast_gallery` | `east_courtyard` | `road` | 东庭院南段 | 全程有顶 | `[]` | `true / true` |
| `east_courtyard_east_gallery` | `east_courtyard` | `east_gallery` | `road` | 东庭院回馆段 | 可选的东翼入口路线 | `[]` | `true / true` |
| `east_courtyard_loading_bay` | `east_courtyard` | `loading_bay` | `road` | 收货回廊 | 馆内交接路线 | `[]` | `true / true` |
| `loading_bay_store` | `loading_bay` | `store` | `door` | 包材库入口 | 从收货区进入包材库 | `[]` | `true / true` |
| `store_packing` | `store` | `packing` | `door` | 包装准备门 | 功能区之间的实际入口 | `[]` | `true / true` |
| `packing_east` | `packing` | `east` | `door` | 东桌包装侧门 | 包装与整理之间的清洁通路 | `[]` | `true / true` |
| `east_loading_bay` | `east` | `loading_bay` | `door` | 东桌收货侧门 | 收货区另一馆内入口 | `[]` | `true / true` |
| `west_glass_boundary` | `west` | `west_wall` | `border` | 西桌玻璃边界 | 接壤而不可穿越 | `[]` | `true / false` |
| `west_drain_boundary` | `west_wall` | `drain` | `border` | 西墙沟岸 | 沟槽不是道路 | `[]` | `true / false` |
| `drain_waterbed_boundary` | `drain` | `waterbed` | `border` | 中庭排水边 | 池沟接壤而不可进入 | `[]` | `true / false` |
| `waterbed_courtyard_boundary` | `waterbed` | `west_courtyard` | `border` | 西庭院池岸 | 不得抄近道入池 | `[]` | `true / false` |
| `optics_partition_boundary` | `optics_store` | `dark_partition` | `border` | 遮光墙西侧 | 不可穿过实体隔断 | `[]` | `true / false` |
| `partition_archive_boundary` | `dark_partition` | `archive_shelf` | `border` | 北工作翼柜墙 | 实体边界接续 | `[]` | `true / false` |
| `archive_north_boundary` | `archive_shelf` | `north_wall` | `border` | 北柜墙接续 | 实体边界接续 | `[]` | `true / false` |
| `north_cold_boundary` | `north_wall` | `cold_wall` | `border` | 冷光翼北界 | 实体边界接续 | `[]` | `true / false` |
| `cold_corner_boundary` | `cold_wall` | `glass_corner` | `border` | 东北墙角 | 实体边界接续 | `[]` | `true / false` |
| `corner_vent_boundary` | `glass_corner` | `ventilation` | `border` | 通风基座北侧 | 固定设备不可穿越 | `[]` | `true / false` |
| `vent_packing_boundary` | `ventilation` | `packing` | `border` | 通风基座南侧 | 包装区不可向北穿越基座 | `[]` | `true / false` |
| `perimeter_ab` | `wall_a` | `wall_b` | `border` | 西围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_bc` | `wall_b` | `wall_c` | `border` | 西围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_cd` | `wall_c` | `wall_d` | `border` | 西围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_de` | `wall_d` | `wall_e` | `border` | 西南围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_ef` | `wall_e` | `wall_f` | `border` | 南围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_fg` | `wall_f` | `wall_g` | `border` | 南围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_gh` | `wall_g` | `wall_h` | `border` | 南围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_hgate` | `wall_h` | `gate` | `border` | 正门西界 | 只能沿正门道路出入 | `[]` | `true / false` |
| `perimeter_gatei` | `gate` | `wall_i` | `border` | 正门东界 | 只能沿正门道路出入 | `[]` | `true / false` |
| `perimeter_ij` | `wall_i` | `wall_j` | `border` | 东南围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_jk` | `wall_j` | `wall_k` | `border` | 东围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_kl` | `wall_k` | `wall_l` | `border` | 东围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_lm` | `wall_l` | `wall_m` | `border` | 东围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_mn` | `wall_m` | `wall_n` | `border` | 东围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_no` | `wall_n` | `wall_o` | `border` | 东围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_op` | `wall_o` | `wall_p` | `border` | 东北围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_pq` | `wall_p` | `wall_q` | `border` | 北围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_qr` | `wall_q` | `wall_r` | `border` | 北围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_rs` | `wall_r` | `wall_s` | `border` | 北围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_st` | `wall_s` | `wall_t` | `border` | 西北围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_tu` | `wall_t` | `wall_u` | `border` | 西北围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_uv` | `wall_u` | `wall_v` | `border` | 西北围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_vw` | `wall_v` | `wall_w` | `border` | 西北围界接续 | 边界接壤，不是道路 | `[]` | `true / false` |
| `perimeter_wa` | `wall_w` | `wall_a` | `border` | 西围界闭合 | 边界接壤，不是道路 | `[]` | `true / false` |

```mermaid
flowchart LR
 subgraph court ["玻璃庭院馆区"]
  archive_shelf{{"北封闭档柜区<br/>archive_shelf<br/>(0, -3)"}}
  cold_wall{{"冷光翼北墙<br/>cold_wall<br/>(2, -3)"}}
  courtyard_path{{"西庭院回廊<br/>courtyard_path<br/>(-1, 1)"}}
  dark_partition{{"遮光隔墙<br/>dark_partition<br/>(-1, -2)"}}
  drain{{"西排水沟<br/>drain<br/>(-3, 2)"}}
  east{{"东检验桌<br/>east<br/>(2, 0)"}}
  east_courtyard{{"东庭院回廊<br/>east_courtyard<br/>(1, 1)"}}
  east_gallery{{"东展廊<br/>east_gallery<br/>(1, 0)"}}
  entrance{{"访客前厅<br/>entrance<br/>(0, 3)"}}
  garden_corner{{"排水维护台<br/>garden_corner<br/>(-3, 3)"}}
  garden_walk{{"庭院维护步道<br/>garden_walk<br/>(-2, 3)"}}
  gate{{"庭院正门<br/>gate<br/>(0, 4)"}}
  glass_corner{{"东北玻璃墙角<br/>glass_corner<br/>(3, -3)"}}
  loading_bay{{"馆内收货区<br/>loading_bay<br/>(2, 1)"}}
  north_gallery{{"北侧展廊<br/>north_gallery<br/>(0, -1)"}}
  north_walk{{"西北回廊<br/>north_walk<br/>(-1, -1)"}}
  north_wall{{"北编目翼外墙<br/>north_wall<br/>(1, -3)"}}
  optics_store{{"光学备件间<br/>optics_store<br/>(-2, -1)"}}
  packing{{"包装工作区<br/>packing<br/>(3, -1)"}}
  passage{{"中央通廊<br/>passage<br/>(0, 0)"}}
  reception{{"接收台<br/>reception<br/>(0, 2)"}}
  south_gallery{{"南展廊<br/>south_gallery<br/>(0, 1)"}}
  southeast_gallery{{"东南雨廊<br/>southeast_gallery<br/>(1, 2)"}}
  southwest_gallery{{"西南展廊<br/>southwest_gallery<br/>(-1, 2)"}}
  store{{"包材库<br/>store<br/>(3, 0)"}}
  ticket_shelter{{"避雨候场区<br/>ticket_shelter<br/>(-1, 3)"}}
  ventilation{{"通风设备基座<br/>ventilation<br/>(3, -2)"}}
  wall_a{{"西围界一<br/>wall_a<br/>(-4, 0)"}}
  wall_b{{"西围界二<br/>wall_b<br/>(-4, 1)"}}
  wall_c{{"西围界三<br/>wall_c<br/>(-4, 2)"}}
  wall_d{{"西围界四<br/>wall_d<br/>(-4, 3)"}}
  wall_e{{"西南围界<br/>wall_e<br/>(-4, 4)"}}
  wall_f{{"南围界一<br/>wall_f<br/>(-3, 4)"}}
  wall_g{{"南围界二<br/>wall_g<br/>(-2, 4)"}}
  wall_h{{"南围界三<br/>wall_h<br/>(-1, 4)"}}
  wall_i{{"东南围界一<br/>wall_i<br/>(1, 3)"}}
  wall_j{{"东南围界二<br/>wall_j<br/>(2, 2)"}}
  wall_k{{"东围界一<br/>wall_k<br/>(3, 1)"}}
  wall_l{{"东围界二<br/>wall_l<br/>(4, 0)"}}
  wall_m{{"东围界三<br/>wall_m<br/>(4, -1)"}}
  wall_n{{"东围界四<br/>wall_n<br/>(4, -2)"}}
  wall_o{{"东北围界<br/>wall_o<br/>(4, -3)"}}
  wall_p{{"北围界一<br/>wall_p<br/>(4, -4)"}}
  wall_q{{"北围界二<br/>wall_q<br/>(3, -4)"}}
  wall_r{{"北围界三<br/>wall_r<br/>(2, -4)"}}
  wall_s{{"北围界四<br/>wall_s<br/>(1, -4)"}}
  wall_t{{"西北围界一<br/>wall_t<br/>(0, -4)"}}
  wall_u{{"西北围界二<br/>wall_u<br/>(-1, -3)"}}
  wall_v{{"西北围界三<br/>wall_v<br/>(-2, -2)"}}
  wall_w{{"西北围界四<br/>wall_w<br/>(-3, -1)"}}
  waterbed{{"中庭蓄水花池<br/>waterbed<br/>(-2, 2)"}}
  west{{"西检验桌<br/>west<br/>(-3, 0)"}}
  west_approach{{"西展廊<br/>west_approach<br/>(-1, 0)"}}
  west_courtyard{{"西庭院北段<br/>west_courtyard<br/>(-2, 1)"}}
  west_lobby{{"西检验前室<br/>west_lobby<br/>(-2, 0)"}}
  west_wall{{"西工作间玻璃墙<br/>west_wall<br/>(-3, 1)"}}
 end
 gate ---|road| entrance
 entrance ---|door| reception
 reception ---|road| south_gallery
 south_gallery ---|road| passage
 passage ---|road| west_approach
 west_approach ---|road| west_lobby
 west_lobby ---|door| west
 passage ---|road| east_gallery
 east_gallery ---|door| east
 passage ---|road| north_gallery
 north_gallery ---|road| north_walk
 north_walk ---|road| west_lobby
 west_lobby ---|door| optics_store
 reception ---|road| southwest_gallery
 southwest_gallery ---|road| courtyard_path
 courtyard_path ---|road| west_approach
 courtyard_path ---|road| west_courtyard
 west_courtyard ---|road| west_lobby
 entrance ---|road| ticket_shelter
 ticket_shelter ---|road| southwest_gallery
 ticket_shelter ---|road| garden_walk
 garden_walk ---|road| garden_corner
 reception ---|road| southeast_gallery
 southeast_gallery ---|road| east_courtyard
 east_courtyard ---|road| east_gallery
 east_courtyard ---|road| loading_bay
 loading_bay ---|door| store
 store ---|door| packing
 packing ---|door| east
 east ---|door| loading_bay
 west ---|border| west_wall
 west_wall ---|border| drain
 drain ---|border| waterbed
 waterbed ---|border| west_courtyard
 optics_store ---|border| dark_partition
 dark_partition ---|border| archive_shelf
 archive_shelf ---|border| north_wall
 north_wall ---|border| cold_wall
 cold_wall ---|border| glass_corner
 glass_corner ---|border| ventilation
 ventilation ---|border| packing
 wall_a ---|border| wall_b
 wall_b ---|border| wall_c
 wall_c ---|border| wall_d
 wall_d ---|border| wall_e
 wall_e ---|border| wall_f
 wall_f ---|border| wall_g
 wall_g ---|border| wall_h
 wall_h ---|border| gate
 gate ---|border| wall_i
 wall_i ---|border| wall_j
 wall_j ---|border| wall_k
 wall_k ---|border| wall_l
 wall_l ---|border| wall_m
 wall_m ---|border| wall_n
 wall_n ---|border| wall_o
 wall_o ---|border| wall_p
 wall_p ---|border| wall_q
 wall_q ---|border| wall_r
 wall_r ---|border| wall_s
 wall_s ---|border| wall_t
 wall_t ---|border| wall_u
 wall_u ---|border| wall_v
 wall_v ---|border| wall_w
 wall_w ---|border| wall_a
```

## Round 2

一级区块表：本轮无新增。二级地块表：本轮无新增。Connection 表：本轮无新增。

本轮使用既有西工作间。下图同时列出正文指定的护送主路和人员可用的庭院回路，四盒由安宁经南展廊、中央通廊、西展廊、西前室送入西桌；不把两架拆成互相隔离的房间。

```mermaid
flowchart LR
 subgraph court ["玻璃庭院馆区"]
  reception{{"接收台（既有）<br/>reception<br/>(0, 2)"}}
  south_gallery{{"南展廊（既有）<br/>south_gallery<br/>(0, 1)"}}
  passage{{"中央通廊（既有）<br/>passage<br/>(0, 0)"}}
  west_approach{{"西展廊（既有）<br/>west_approach<br/>(-1, 0)"}}
  west_lobby{{"西检验前室（既有）<br/>west_lobby<br/>(-2, 0)"}}
  west{{"西检验桌（既有）<br/>west<br/>(-3, 0)"}}
  southwest_gallery{{"西南展廊（既有）<br/>southwest_gallery<br/>(-1, 2)"}}
  courtyard_path{{"西庭院回廊（既有）<br/>courtyard_path<br/>(-1, 1)"}}
  west_courtyard{{"西庭院北段（既有）<br/>west_courtyard<br/>(-2, 1)"}}
 end
 reception ---|road| south_gallery
 south_gallery ---|road| passage
 passage ---|road| west_approach
 west_approach ---|road| west_lobby
 west_lobby ---|door| west
 reception ---|road| southwest_gallery
 southwest_gallery ---|road| courtyard_path
 courtyard_path ---|road| west_approach
 courtyard_path ---|road| west_courtyard
 west_courtyard ---|road| west_lobby
```

## Round 3

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `court` | `glass_court` | 玻璃庭院馆区 | 有顶庭院、接收包装区、分室检验与编目建筑；格边长2.6米 | `2.6` | `null` | `cold_lobby`、`cold`、`technicians_corridor` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `cold_lobby` | `court` | 冷光缓冲间 | 东桌后方进入冷光工作间的有顶缓冲区 | `(2, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `cold` | `court` | 冷光室 | 有顶冷光工作间；北南两台仪器光路独立，观察位共享室内背景光及口头提示，两操作者、四盒和安宁同处近旁看护范围，祁序可在旁见证。丁溪的报告记录台与受检位分开，不朝操作者展示预测内容；同室台面可并排摆四盒供末轮换卡 | `(2, -2)` | `laboratory` | `["covered"]` | `true / true` | `Assets/terrain/Myth/laboratory.json` |
| `technicians_corridor` | `court` | 技术侧廊 | 东展廊通冷光缓冲间的备选入口，不穿越工作台 | `(1, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `east_cold_lobby` | `east` | `cold_lobby` | `door` | 冷光翼外门 | 从东桌进入缓冲间 | `[]` | `true / true` |
| `cold_lobby_cold` | `cold_lobby` | `cold` | `door` | 冷光室内门 | 四盒须经缓冲间后进工作间 | `[]` | `true / true` |
| `east_gallery_technicians_corridor` | `east_gallery` | `technicians_corridor` | `road` | 技术侧廊入口 | 有顶备选路线 | `[]` | `true / true` |
| `technicians_corridor_cold_lobby` | `technicians_corridor` | `cold_lobby` | `road` | 冷光缓冲间侧接段 | 仍须经同一缓冲间进入冷光室 | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph court ["玻璃庭院馆区"]
  cold{{"冷光室<br/>cold<br/>(2, -2)"}}
  cold_lobby{{"冷光缓冲间<br/>cold_lobby<br/>(2, -1)"}}
  east{{"东检验桌（既有）<br/>east<br/>(2, 0)"}}
  east_gallery{{"东展廊（既有）<br/>east_gallery<br/>(1, 0)"}}
  technicians_corridor{{"技术侧廊<br/>technicians_corridor<br/>(1, -1)"}}
 end
 east ---|door| cold_lobby
 cold_lobby ---|door| cold
 east_gallery ---|road| technicians_corridor
 technicians_corridor ---|road| cold_lobby
```

## Round 4

本轮才开放冷光室的编目侧门，形成冷光室—编目走道—编目室—北展廊的材料回路；第三轮“经缓冲间进入”的条件适用于当时仅有的入口，不禁止本轮新增侧门。案卷台和四张新卡在编目室，四个实体样本及安宁留在冷光室；无需把样本搬到案卷旁来推理。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `court` | `glass_court` | 玻璃庭院馆区 | 有顶庭院、接收包装区、分室检验与编目建筑；格边长2.6米 | `2.6` | `null` | `catalogue_passage`、`catalogue` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `catalogue_passage` | `court` | 编目走道 | 冷光室外通往编目室的独立干燥走道 | `(1, -2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `catalogue` | `court` | 编目室 | 有顶编目工作间；案卷台可分别摊放证书、案卷板和四份原报告，另有四张新卡的书写面，供丁溪、祁序及两位写卡者同室工作；实体样本留冷光室 | `(0, -2)` | `study` | `["covered"]` | `true / true` | `Assets/terrain/Myth/study.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `cold_catalogue_passage` | `cold` | `catalogue_passage` | `door` | 冷光室编目侧门 | 先离开工作间进入走道 | `[]` | `true / true` |
| `catalogue_passage_catalogue` | `catalogue_passage` | `catalogue` | `door` | 编目室门 | 经走道进入编目室 | `[]` | `true / true` |
| `north_gallery_catalogue` | `north_gallery` | `catalogue` | `door` | 编目室南门 | 文献可由北展廊送入，无需穿过受检样本 | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph court ["玻璃庭院馆区"]
  catalogue{{"编目室<br/>catalogue<br/>(0, -2)"}}
  catalogue_passage{{"编目走道<br/>catalogue_passage<br/>(1, -2)"}}
  cold{{"冷光室（既有）<br/>cold<br/>(2, -2)"}}
  north_gallery{{"北侧展廊（既有）<br/>north_gallery<br/>(0, -1)"}}
 end
 cold ---|door| catalogue_passage
 catalogue_passage ---|door| catalogue
 north_gallery ---|door| catalogue
```

## Round 5

一级区块表：本轮无新增。二级地块表：本轮无新增。Connection 表：本轮无新增。

换卡及最后核查在冷光室进行，使用上一轮开放的编目走道运回新卡、空证据夹与案卷板。祁序携板按正文经编目走道返回；四盒始终留在冷光室，原卡在同室装入证据夹，袋位属于夹内分区而非独立地块。

```mermaid
flowchart LR
 subgraph court ["玻璃庭院馆区"]
  catalogue{{"编目室（既有）<br/>catalogue<br/>(0, -2)"}}
  catalogue_passage{{"编目走道（既有）<br/>catalogue_passage<br/>(1, -2)"}}
  cold{{"冷光室（既有）<br/>cold<br/>(2, -2)"}}
  north_gallery{{"北侧展廊（既有）<br/>north_gallery<br/>(0, -1)"}}
  cold_lobby{{"冷光缓冲间（既有）<br/>cold_lobby<br/>(2, -1)"}}
 end
 catalogue ---|door| catalogue_passage
 catalogue_passage ---|door| cold
 north_gallery ---|door| catalogue
 cold_lobby ---|door| cold
```
