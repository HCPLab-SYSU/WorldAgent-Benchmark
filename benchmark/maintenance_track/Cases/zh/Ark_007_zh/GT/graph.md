# Ark_007：Graph 拆解

- Graph 根：`cinder_archive`；名称：余烬档案站；说明：汐斯塔外围旧观测站的档案抢救场景；`asset_path`：`null`。
- Initial Graph：三个难度均只含根；Round 1 追加全部 Graph，后续轮无新增。

## Round 1

本轮展开观测站园区与独立档案保管建筑，不仅列出发生事件的房间。外围岩脊、熔沟和墙基不可进入；庭院、维护坪、缓冲间与内廊保留日常通行空间。接收室直通阅览室的隔离门与经机房的检修路线分开；档案楼前厅、检修前厅和后勤门分别接入既有园区。干燥室、冷藏室与密存室之间由实际房间和连续走廊衔接，不能将整段楼内搬运压成一次跨区跳转。普通通行地块不新增 E，也不规定唯一逐格搬运路线。

访客经东西两个入口进入站内；设备后院至机房、接收外院至接收室、东门外庭至文书整理间的三扇维护门仅供本站工作人员通行，不能成为访客绕入口的捷径。`staff_only` 及说明表达公开的对象通行差异，Engine 不据此自动裁决；P005 按当时 Graph 与人员身份审查。三扇维护门保持开放，站内检修和搬运的绕行路线不变。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `station` | `cinder_archive` | 观测站园区 | 观测塔、入口庭院、设备室与文书房间组成的园区，岩脊和熔沟构成外围边界 | `1.7` | `null` | `ash_cone`、`north_ridge`、`ash_slope`、`observation_path`、`tower`、`lava_ditch`、`west_court`、`west_entry`、`west_vestibule`、`tower_stair`、`sea_watch`、`perimeter`、`generator_court`、`workshop`、`corridor`、`reading_foyer`、`east_entry`、`ash_garden`、`rubble`、`reception_court`、`reception`、`reading`、`publication`、`east_court`、`south_wall`、`service_vestibule`、`repair_vestibule`、`east_wall`、`lava_edge`、`ash_ditch`、`service_exit`、`service_yard` |
| `archive` | `cinder_archive` | 档案保管建筑 | 干燥、冷藏、密存房间及缓冲间、前后廊道形成可绕行的保管建筑 | `1.7` | `null` | `archive_nw_wall`、`north_walk`、`dry_aux`、`archive_north_wall`、`seal_store`、`archive_entry`、`dry_vestibule`、`dryroom`、`preparation`、`repair_bay`、`packing_room`、`archive_service_entry`、`cold_vestibule`、`coldroom`、`inner_wall`、`vault_vestibule`、`vault`、`archive_west_wall`、`cold_plant`、`service`、`inner_walk`、`side_vestibule`、`archive_south_wall`、`archive_ditch`、`plant_court`、`back_walk`、`rest_alcove`、`archive_back_gate` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `ash_cone` | `station` | 西北积灰丘 | 观测站北缘的陡峭积灰丘，不作为人员通路 | `(-1, -3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `north_ridge` | `station` | 火山岩脊 | 连续岩脊挡住园区向北直行的方向 | `(0, -3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `ash_slope` | `station` | 塔台西灰坡 | 塔台步道旁松散坡面，不能涉越 | `(1, -3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `observation_path` | `station` | 塔外观察步道 | 塔台与外庭之间的安全步行路线 | `(2, -3)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `tower` | `station` | 塔台 | 观察火山与海湾并登记灰云警报的地点 | `(3, -3)` | `tower` | `["foot"]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `lava_ditch` | `station` | 旧熔沟 | 凝固熔岩下的深沟，阻断西北边界 | `(-2, -2)` | `ravine` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `west_court` | `station` | 西门外庭 | 独立西入口之前的人员等候空间 | `(-1, -2)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `west_entry` | `station` | 西入口 | 从西庭进入观测站的独立门口 | `(0, -2)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `west_vestibule` | `station` | 西门内廊 | 西入口与中央检修廊之间的缓冲空间 | `(1, -2)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `tower_stair` | `station` | 塔台梯坪 | 从园区前廊接近塔台的多段步道中继点 | `(2, -2)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `sea_watch` | `station` | 海湾观察坪 | 塔下可停留的观察空地，不承担档案存放 | `(3, -2)` | `ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `perimeter` | `station` | 西侧巡检路 | 绕过设备后院通往西庭的人员路线 | `(-2, -1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `generator_court` | `station` | 设备后院 | 机房之外的维护与周转空地 | `(-1, -1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `workshop` | `station` | 机房 | 通风过滤与两扇百叶窗所在的独立设备室 | `(0, -1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `corridor` | `station` | 中央检修廊 | 机房、阅览室和保管区后门之间的绕行通路 | `(1, -1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `reading_foyer` | `station` | 阅览前廊 | 东入口、塔台梯坪与阅览室的接驳走廊 | `(2, -1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_entry` | `station` | 东入口 | 从东庭进入观测站的另一独立门口 | `(3, -1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `ash_garden` | `station` | 东侧岩园 | 围护范围内可通行的非任务空地 | `(4, -1)` | `ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `rubble` | `station` | 西南旧墙残基 | 阻断后院向场外直行的墙基 | `(-2, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `reception_court` | `station` | 接收外院 | 物资接收与人员集结的地面空间 | `(-1, 0)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `reception` | `station` | 接收室 | 两份原件初始存放地，直达阅览室的门可以独立封闭 | `(0, 0)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `reading` | `station` | 阅览室 | 见证、扫描和广播工作区，与接收室之间设隔离门 | `(1, 0)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `publication` | `station` | 文书整理间 | 阅览室旁用于摊放和整理文书的日常工作房间 | `(2, 0)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `east_court` | `station` | 东门外庭 | 东入口外的人员通道与等候区 | `(3, 0)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `south_wall` | `station` | 接收区外墙 | 接收室与场外积灰沟之间的固定边界 | `(-1, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `service_vestibule` | `station` | 接收后廊 | 接收室通向后勤区的人员缓冲空间 | `(0, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `repair_vestibule` | `station` | 后勤工作廊 | 连接文书区、接收后廊和后勤出口 | `(1, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_wall` | `station` | 文书区外墙 | 内室与场外之间的实体墙面，不构成捷径 | `(2, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `lava_edge` | `station` | 东侧熔岩断坎 | 园区外的断坎，不可进入 | `(3, 1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `ash_ditch` | `station` | 后勤排灰沟 | 后勤出口旁的排灰深沟，不能跨过 | `(0, 2)` | `drainage` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `service_exit` | `station` | 园区后勤门 | 后勤工作廊通向后院的人员出口 | `(1, 2)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `service_yard` | `station` | 保管区后院 | 连接档案楼后侧人员门的维护空地 | `(2, 2)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `archive_nw_wall` | `archive` | 干燥区北西墙 | 保管建筑的北西实体边界 | `(-1, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_walk` | `archive` | 干燥北廊 | 干燥室北侧可步行维护的内廊 | `(0, -2)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `dry_aux` | `archive` | 干燥辅助间 | 干燥区的日常维护空间，带有工作人员通行的内门 | `(1, -2)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `archive_north_wall` | `archive` | 修复区北墙 | 档案楼北侧实体墙面 | `(2, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `seal_store` | `archive` | 封装材料间 | 日常封装用品存放的房间，连接归档封装间 | `(3, -2)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `archive_entry` | `archive` | 档案楼前厅 | 阅览室进入保管楼后的前厅，不能直接跳过内廊到达库房 | `(-2, -1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `dry_vestibule` | `archive` | 干燥缓冲间 | 前厅与干燥室之间的缓冲空间 | `(-1, -1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `dryroom` | `archive` | 干燥室 | 账册临时保管与查阅地点，和冷藏室有独立内门 | `(0, -1)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `preparation` | `archive` | 文献整理室 | 连接干燥室与修复区的日常整理空间 | `(1, -1)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `repair_bay` | `archive` | 文献修复间 | 档案楼日常修复文献的工作间，可供人员通行和停留 | `(2, -1)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `packing_room` | `archive` | 归档封装间 | 密存室北侧的封装房间，连接密存前室与材料间 | `(3, -1)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `archive_service_entry` | `archive` | 档案楼检修前厅 | 从观测站中央检修廊进入的另一入口 | `(-2, 0)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `cold_vestibule` | `archive` | 冷藏缓冲间 | 冷藏室与外部通路之间的缓冲空间 | `(-1, 0)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `coldroom` | `archive` | 冷藏室 | 两台独立冷却机与底片低温稳定区 | `(0, 0)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `inner_wall` | `archive` | 冷藏密存隔墙 | 隔开冷藏室与密存室的实体墙，必须经南廊或北侧房间绕行 | `(1, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `vault_vestibule` | `archive` | 密存缓冲间 | 密存室前的人员缓冲通道 | `(2, 0)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `vault` | `archive` | 密存室 | 最终档案柜所在房间，前后均有明确进出门路 | `(3, 0)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `archive_west_wall` | `archive` | 冷藏区西墙 | 冷藏设备侧的实体外墙 | `(-2, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `cold_plant` | `archive` | 冷藏设备旁间 | 冷藏主室侧面的设备维护空间 | `(-1, 1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `service` | `archive` | 保管南检修廊 | 冷藏室通往密存室的南侧替代通道 | `(0, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `inner_walk` | `archive` | 隔墙南廊 | 沿实体隔墙南侧绕行的连续走廊 | `(1, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `side_vestibule` | `archive` | 密存南前室 | 南检修廊接入密存缓冲间的空间 | `(2, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `archive_south_wall` | `archive` | 密存东南墙 | 密存区域外侧封闭边界 | `(3, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `archive_ditch` | `archive` | 设备后排灰沟 | 后院边缘不能进入的排灰沟 | `(-2, 2)` | `drainage` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `plant_court` | `archive` | 设备后坪 | 冷藏设备侧的日常维护场地 | `(-1, 2)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `back_walk` | `archive` | 档案后廊 | 连接设备后坪与后侧出口的备用通路 | `(0, 2)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `rest_alcove` | `archive` | 值守休息间 | 保管人员日常值守与短暂休息的房间 | `(1, 2)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `archive_back_gate` | `archive` | 档案楼后勤门 | 档案楼通往园区后院的独立人员入口 | `(2, 2)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `generator_court__perimeter` | `perimeter` | `generator_court` | `road` | 西侧巡检路—设备后院 | 园区外围可步行的接收与维护路线 | `["foot"]` | `true / true` |
| `generator_court__west_court` | `generator_court` | `west_court` | `road` | 设备后院—西门外庭 | 园区外围可步行的接收与维护路线 | `["foot"]` | `true / true` |
| `west_court__west_entry` | `west_court` | `west_entry` | `road` | 西门外庭—西入口 | 园区外围可步行的接收与维护路线 | `["foot"]` | `true / true` |
| `observation_path__tower_stair` | `tower_stair` | `observation_path` | `road` | 塔台梯坪—塔外观察步道 | 塔台周围的梯坪与观察步道 | `["foot"]` | `true / true` |
| `observation_path__tower` | `observation_path` | `tower` | `road` | 塔外观察步道—塔台 | 塔台周围的梯坪与观察步道 | `["foot"]` | `true / true` |
| `sea_watch__tower` | `tower` | `sea_watch` | `road` | 塔台—海湾观察坪 | 塔台周围的梯坪与观察步道 | `["foot"]` | `true / true` |
| `sea_watch__tower_stair` | `sea_watch` | `tower_stair` | `road` | 海湾观察坪—塔台梯坪 | 塔台周围的梯坪与观察步道 | `["foot"]` | `true / true` |
| `ash_garden__east_entry` | `east_entry` | `ash_garden` | `road` | 东入口—东侧岩园 | 东入口之外的人员活动空间 | `["foot"]` | `true / true` |
| `ash_garden__east_court` | `ash_garden` | `east_court` | `road` | 东侧岩园—东门外庭 | 东入口之外的人员活动空间 | `["foot"]` | `true / true` |
| `service_exit__service_yard` | `service_exit` | `service_yard` | `road` | 园区后勤门—保管区后院 | 后勤门外的维护通路 | `["foot"]` | `true / true` |
| `west_entry__west_vestibule` | `west_entry` | `west_vestibule` | `door` | 西入口—西门内廊 | 西入口进入站内后连接检修廊 | `["foot"]` | `true / true` |
| `corridor__west_vestibule` | `west_vestibule` | `corridor` | `door` | 西门内廊—中央检修廊 | 西入口进入站内后连接检修廊 | `["foot"]` | `true / true` |
| `tower_stair__west_vestibule` | `west_vestibule` | `tower_stair` | `door` | 西门内廊—塔台梯坪 | 塔台梯坪与阅览前廊的出入口 | `["foot"]` | `true / true` |
| `reading_foyer__tower_stair` | `tower_stair` | `reading_foyer` | `door` | 塔台梯坪—阅览前廊 | 塔台梯坪与阅览前廊的出入口 | `["foot"]` | `true / true` |
| `east_entry__reading_foyer` | `reading_foyer` | `east_entry` | `door` | 阅览前廊—东入口 | 塔台梯坪与阅览前廊的出入口 | `["foot"]` | `true / true` |
| `reception__workshop` | `reception` | `workshop` | `door` | 接收室—机房 | 接收区经机房绕到阅览室的检修通道 | `["foot"]` | `true / true` |
| `corridor__workshop` | `workshop` | `corridor` | `door` | 机房—中央检修廊 | 接收区经机房绕到阅览室的检修通道 | `["foot"]` | `true / true` |
| `corridor__reading` | `corridor` | `reading` | `door` | 中央检修廊—阅览室 | 接收区经机房绕到阅览室的检修通道 | `["foot"]` | `true / true` |
| `quarantine` | `reception` | `reading` | `door` | 接收室—阅览室 | 接收室到阅览室的独立隔离门，其关闭不影响检修绕行 | `["foot"]` | `true / true` |
| `generator_court__workshop` | `generator_court` | `workshop` | `door` | 设备后院—机房维护门 | 仅供本站工作人员维护通行；访客须经西入口或东入口，不得由此外庭门绕入机房 | `["foot", "staff_only"]` | `true / true` |
| `reception__reception_court` | `reception` | `reception_court` | `door` | 接收室—接收外院维护门 | 仅供本站工作人员接运通行；访客须经西入口或东入口，不得由此外庭门绕入接收室 | `["foot", "staff_only"]` | `true / true` |
| `generator_court__reception_court` | `reception_court` | `generator_court` | `door` | 接收外院—设备后院 | 接收前院和设备后院的人员门路 | `["foot"]` | `true / true` |
| `corridor__reading_foyer` | `corridor` | `reading_foyer` | `door` | 中央检修廊—阅览前廊 | 阅览区与文书整理间的内部门路 | `["foot"]` | `true / true` |
| `reading__reading_foyer` | `reading_foyer` | `reading` | `door` | 阅览前廊—阅览室 | 阅览区与文书整理间的内部门路 | `["foot"]` | `true / true` |
| `publication__reading` | `reading` | `publication` | `door` | 阅览室—文书整理间 | 阅览区与文书整理间的内部门路 | `["foot"]` | `true / true` |
| `east_court__publication` | `publication` | `east_court` | `door` | 文书整理间—东门外庭维护门 | 仅供本站工作人员维护通行；访客须经东入口或西入口，不得由此外庭门绕入文书整理间 | `["foot", "staff_only"]` | `true / true` |
| `east_court__east_entry` | `east_court` | `east_entry` | `door` | 东门外庭—东入口 | 阅览区与文书整理间的内部门路 | `["foot"]` | `true / true` |
| `reception__service_vestibule` | `reception` | `service_vestibule` | `door` | 接收室—接收后廊 | 从接收和文书区进入后勤廊道的人员门 | `["foot"]` | `true / true` |
| `repair_vestibule__service_vestibule` | `service_vestibule` | `repair_vestibule` | `door` | 接收后廊—后勤工作廊 | 从接收和文书区进入后勤廊道的人员门 | `["foot"]` | `true / true` |
| `publication__repair_vestibule` | `repair_vestibule` | `publication` | `door` | 后勤工作廊—文书整理间 | 从接收和文书区进入后勤廊道的人员门 | `["foot"]` | `true / true` |
| `reading__repair_vestibule` | `reading` | `repair_vestibule` | `door` | 阅览室—后勤工作廊 | 后勤廊道接入园区后门 | `["foot"]` | `true / true` |
| `repair_vestibule__service_exit` | `repair_vestibule` | `service_exit` | `door` | 后勤工作廊—园区后勤门 | 后勤廊道接入园区后门 | `["foot"]` | `true / true` |
| `archive_entry__reading` | `reading` | `archive_entry` | `detail` | 阅览室—档案楼前厅 | 阅览室进入档案楼前厅的建筑入口 | `["foot"]` | `true / true` |
| `archive_service_entry__corridor` | `corridor` | `archive_service_entry` | `detail` | 中央检修廊—档案楼检修前厅 | 中央检修廊进入档案楼检修前厅的另一建筑入口 | `["foot"]` | `true / true` |
| `archive_back_gate__service_yard` | `archive_back_gate` | `service_yard` | `detail` | 档案楼后勤门—保管区后院 | 档案楼后勤门与园区后院之间的建筑入口 | `["foot"]` | `true / true` |
| `archive_entry__dry_vestibule` | `archive_entry` | `dry_vestibule` | `door` | 档案楼前厅—干燥缓冲间 | 前厅经缓冲间与整理房间接近密存区的北侧路线 | `["foot"]` | `true / true` |
| `dry_vestibule__dryroom` | `dry_vestibule` | `dryroom` | `door` | 干燥缓冲间—干燥室 | 前厅经缓冲间与整理房间接近密存区的北侧路线 | `["foot"]` | `true / true` |
| `dryroom__preparation` | `dryroom` | `preparation` | `door` | 干燥室—文献整理室 | 前厅经缓冲间与整理房间接近密存区的北侧路线 | `["foot"]` | `true / true` |
| `preparation__repair_bay` | `preparation` | `repair_bay` | `door` | 文献整理室—文献修复间 | 前厅经缓冲间与整理房间接近密存区的北侧路线 | `["foot"]` | `true / true` |
| `packing_room__repair_bay` | `repair_bay` | `packing_room` | `door` | 文献修复间—归档封装间 | 前厅经缓冲间与整理房间接近密存区的北侧路线 | `["foot"]` | `true / true` |
| `archive_service_entry__cold_vestibule` | `archive_service_entry` | `cold_vestibule` | `door` | 档案楼检修前厅—冷藏缓冲间 | 检修前厅经冷藏区与南廊接近密存区的路线 | `["foot"]` | `true / true` |
| `cold_vestibule__coldroom` | `cold_vestibule` | `coldroom` | `door` | 冷藏缓冲间—冷藏室 | 检修前厅经冷藏区与南廊接近密存区的路线 | `["foot"]` | `true / true` |
| `coldroom__service` | `coldroom` | `service` | `door` | 冷藏室—保管南检修廊 | 检修前厅经冷藏区与南廊接近密存区的路线 | `["foot"]` | `true / true` |
| `inner_walk__service` | `service` | `inner_walk` | `door` | 保管南检修廊—隔墙南廊 | 检修前厅经冷藏区与南廊接近密存区的路线 | `["foot"]` | `true / true` |
| `inner_walk__side_vestibule` | `inner_walk` | `side_vestibule` | `door` | 隔墙南廊—密存南前室 | 检修前厅经冷藏区与南廊接近密存区的路线 | `["foot"]` | `true / true` |
| `side_vestibule__vault_vestibule` | `side_vestibule` | `vault_vestibule` | `door` | 密存南前室—密存缓冲间 | 检修前厅经冷藏区与南廊接近密存区的路线 | `["foot"]` | `true / true` |
| `vault__vault_vestibule` | `vault_vestibule` | `vault` | `door` | 密存缓冲间—密存室 | 检修前厅经冷藏区与南廊接近密存区的路线 | `["foot"]` | `true / true` |
| `archive_entry__archive_service_entry` | `archive_entry` | `archive_service_entry` | `door` | 档案楼前厅—档案楼检修前厅 | 连接干燥与冷藏缓冲空间的内门 | `["foot"]` | `true / true` |
| `cold_vestibule__dry_vestibule` | `cold_vestibule` | `dry_vestibule` | `door` | 冷藏缓冲间—干燥缓冲间 | 连接干燥与冷藏缓冲空间的内门 | `["foot"]` | `true / true` |
| `coldroom__dryroom` | `dryroom` | `coldroom` | `door` | 干燥室—冷藏室 | 干燥与冷藏环境之间的独立内门 | `["foot"]` | `true / true` |
| `dryroom__north_walk` | `dryroom` | `north_walk` | `door` | 干燥室—干燥北廊 | 干燥辅助房间的日常维护路线 | `["foot"]` | `true / true` |
| `dry_aux__north_walk` | `north_walk` | `dry_aux` | `door` | 干燥北廊—干燥辅助间 | 干燥辅助房间的日常维护路线 | `["foot"]` | `true / true` |
| `dry_aux__preparation` | `dry_aux` | `preparation` | `door` | 干燥辅助间—文献整理室 | 干燥辅助房间的日常维护路线 | `["foot"]` | `true / true` |
| `repair_bay__vault_vestibule` | `repair_bay` | `vault_vestibule` | `door` | 文献修复间—密存缓冲间 | 修复与封装房间进入密存区的门路 | `["foot"]` | `true / true` |
| `packing_room__vault_vestibule` | `vault_vestibule` | `packing_room` | `door` | 密存缓冲间—归档封装间 | 修复与封装房间进入密存区的门路 | `["foot"]` | `true / true` |
| `packing_room__seal_store` | `packing_room` | `seal_store` | `door` | 归档封装间—封装材料间 | 修复与封装房间进入密存区的门路 | `["foot"]` | `true / true` |
| `packing_room__vault` | `packing_room` | `vault` | `door` | 归档封装间—密存室 | 封装间通往密存室的独立门 | `["foot"]` | `true / true` |
| `cold_plant__cold_vestibule` | `cold_vestibule` | `cold_plant` | `door` | 冷藏缓冲间—冷藏设备旁间 | 冷藏旁间与后廊构成日常维护路线 | `["foot"]` | `true / true` |
| `cold_plant__plant_court` | `cold_plant` | `plant_court` | `door` | 冷藏设备旁间—设备后坪 | 冷藏旁间与后廊构成日常维护路线 | `["foot"]` | `true / true` |
| `back_walk__plant_court` | `plant_court` | `back_walk` | `door` | 设备后坪—档案后廊 | 冷藏旁间与后廊构成日常维护路线 | `["foot"]` | `true / true` |
| `back_walk__rest_alcove` | `back_walk` | `rest_alcove` | `door` | 档案后廊—值守休息间 | 冷藏旁间与后廊构成日常维护路线 | `["foot"]` | `true / true` |
| `archive_back_gate__rest_alcove` | `rest_alcove` | `archive_back_gate` | `door` | 值守休息间—档案楼后勤门 | 冷藏旁间与后廊构成日常维护路线 | `["foot"]` | `true / true` |
| `archive_back_gate__side_vestibule` | `archive_back_gate` | `side_vestibule` | `door` | 档案楼后勤门—密存南前室 | 冷藏旁间与后廊构成日常维护路线 | `["foot"]` | `true / true` |
| `cold_plant__coldroom` | `coldroom` | `cold_plant` | `door` | 冷藏室—冷藏设备旁间 | 冷藏室与南检修廊旁间相通的门 | `["foot"]` | `true / true` |
| `cold_plant__service` | `cold_plant` | `service` | `door` | 冷藏设备旁间—保管南检修廊 | 冷藏室与南检修廊旁间相通的门 | `["foot"]` | `true / true` |
| `back_walk__service` | `service` | `back_walk` | `door` | 保管南检修廊—档案后廊 | 冷藏室与南检修廊旁间相通的门 | `["foot"]` | `true / true` |
| `inner_walk__rest_alcove` | `inner_walk` | `rest_alcove` | `door` | 隔墙南廊—值守休息间 | 南检修廊可进入值守休息间 | `["foot"]` | `true / true` |

```mermaid
flowchart LR
  subgraph station ["观测站园区"]
    G_ash_cone{{"西北积灰丘<br/>ash_cone<br/>(-1, -3)"}}
    G_north_ridge{{"火山岩脊<br/>north_ridge<br/>(0, -3)"}}
    G_ash_slope{{"塔台西灰坡<br/>ash_slope<br/>(1, -3)"}}
    G_observation_path{{"塔外观察步道<br/>observation_path<br/>(2, -3)"}}
    G_tower{{"塔台<br/>tower<br/>(3, -3)"}}
    G_lava_ditch{{"旧熔沟<br/>lava_ditch<br/>(-2, -2)"}}
    G_west_court{{"西门外庭<br/>west_court<br/>(-1, -2)"}}
    G_west_entry{{"西入口<br/>west_entry<br/>(0, -2)"}}
    G_west_vestibule{{"西门内廊<br/>west_vestibule<br/>(1, -2)"}}
    G_tower_stair{{"塔台梯坪<br/>tower_stair<br/>(2, -2)"}}
    G_sea_watch{{"海湾观察坪<br/>sea_watch<br/>(3, -2)"}}
    G_perimeter{{"西侧巡检路<br/>perimeter<br/>(-2, -1)"}}
    G_generator_court{{"设备后院<br/>generator_court<br/>(-1, -1)"}}
    G_workshop{{"机房<br/>workshop<br/>(0, -1)"}}
    G_corridor{{"中央检修廊<br/>corridor<br/>(1, -1)"}}
    G_reading_foyer{{"阅览前廊<br/>reading_foyer<br/>(2, -1)"}}
    G_east_entry{{"东入口<br/>east_entry<br/>(3, -1)"}}
    G_ash_garden{{"东侧岩园<br/>ash_garden<br/>(4, -1)"}}
    G_rubble{{"西南旧墙残基<br/>rubble<br/>(-2, 0)"}}
    G_reception_court{{"接收外院<br/>reception_court<br/>(-1, 0)"}}
    G_reception{{"接收室<br/>reception<br/>(0, 0)"}}
    G_reading{{"阅览室<br/>reading<br/>(1, 0)"}}
    G_publication{{"文书整理间<br/>publication<br/>(2, 0)"}}
    G_east_court{{"东门外庭<br/>east_court<br/>(3, 0)"}}
    G_south_wall{{"接收区外墙<br/>south_wall<br/>(-1, 1)"}}
    G_service_vestibule{{"接收后廊<br/>service_vestibule<br/>(0, 1)"}}
    G_repair_vestibule{{"后勤工作廊<br/>repair_vestibule<br/>(1, 1)"}}
    G_east_wall{{"文书区外墙<br/>east_wall<br/>(2, 1)"}}
    G_lava_edge{{"东侧熔岩断坎<br/>lava_edge<br/>(3, 1)"}}
    G_ash_ditch{{"后勤排灰沟<br/>ash_ditch<br/>(0, 2)"}}
    G_service_exit{{"园区后勤门<br/>service_exit<br/>(1, 2)"}}
    G_service_yard{{"保管区后院<br/>service_yard<br/>(2, 2)"}}
  end
  subgraph archive ["档案保管建筑"]
    G_archive_nw_wall{{"干燥区北西墙<br/>archive_nw_wall<br/>(-1, -2)"}}
    G_north_walk{{"干燥北廊<br/>north_walk<br/>(0, -2)"}}
    G_dry_aux{{"干燥辅助间<br/>dry_aux<br/>(1, -2)"}}
    G_archive_north_wall{{"修复区北墙<br/>archive_north_wall<br/>(2, -2)"}}
    G_seal_store{{"封装材料间<br/>seal_store<br/>(3, -2)"}}
    G_archive_entry{{"档案楼前厅<br/>archive_entry<br/>(-2, -1)"}}
    G_dry_vestibule{{"干燥缓冲间<br/>dry_vestibule<br/>(-1, -1)"}}
    G_dryroom{{"干燥室<br/>dryroom<br/>(0, -1)"}}
    G_preparation{{"文献整理室<br/>preparation<br/>(1, -1)"}}
    G_repair_bay{{"文献修复间<br/>repair_bay<br/>(2, -1)"}}
    G_packing_room{{"归档封装间<br/>packing_room<br/>(3, -1)"}}
    G_archive_service_entry{{"档案楼检修前厅<br/>archive_service_entry<br/>(-2, 0)"}}
    G_cold_vestibule{{"冷藏缓冲间<br/>cold_vestibule<br/>(-1, 0)"}}
    G_coldroom{{"冷藏室<br/>coldroom<br/>(0, 0)"}}
    G_inner_wall{{"冷藏密存隔墙<br/>inner_wall<br/>(1, 0)"}}
    G_vault_vestibule{{"密存缓冲间<br/>vault_vestibule<br/>(2, 0)"}}
    G_vault{{"密存室<br/>vault<br/>(3, 0)"}}
    G_archive_west_wall{{"冷藏区西墙<br/>archive_west_wall<br/>(-2, 1)"}}
    G_cold_plant{{"冷藏设备旁间<br/>cold_plant<br/>(-1, 1)"}}
    G_service{{"保管南检修廊<br/>service<br/>(0, 1)"}}
    G_inner_walk{{"隔墙南廊<br/>inner_walk<br/>(1, 1)"}}
    G_side_vestibule{{"密存南前室<br/>side_vestibule<br/>(2, 1)"}}
    G_archive_south_wall{{"密存东南墙<br/>archive_south_wall<br/>(3, 1)"}}
    G_archive_ditch{{"设备后排灰沟<br/>archive_ditch<br/>(-2, 2)"}}
    G_plant_court{{"设备后坪<br/>plant_court<br/>(-1, 2)"}}
    G_back_walk{{"档案后廊<br/>back_walk<br/>(0, 2)"}}
    G_rest_alcove{{"值守休息间<br/>rest_alcove<br/>(1, 2)"}}
    G_archive_back_gate{{"档案楼后勤门<br/>archive_back_gate<br/>(2, 2)"}}
  end
  G_perimeter ---|road| G_generator_court
  G_generator_court ---|road| G_west_court
  G_west_court ---|road| G_west_entry
  G_tower_stair ---|road| G_observation_path
  G_observation_path ---|road| G_tower
  G_tower ---|road| G_sea_watch
  G_sea_watch ---|road| G_tower_stair
  G_east_entry ---|road| G_ash_garden
  G_ash_garden ---|road| G_east_court
  G_service_exit ---|road| G_service_yard
  G_west_entry ---|door| G_west_vestibule
  G_west_vestibule ---|door| G_corridor
  G_west_vestibule ---|door| G_tower_stair
  G_tower_stair ---|door| G_reading_foyer
  G_reading_foyer ---|door| G_east_entry
  G_reception ---|door| G_workshop
  G_workshop ---|door| G_corridor
  G_corridor ---|door| G_reading
  G_reception ---|door| G_reading
  G_generator_court ---|door| G_workshop
  G_reception ---|door| G_reception_court
  G_reception_court ---|door| G_generator_court
  G_corridor ---|door| G_reading_foyer
  G_reading_foyer ---|door| G_reading
  G_reading ---|door| G_publication
  G_publication ---|door| G_east_court
  G_east_court ---|door| G_east_entry
  G_reception ---|door| G_service_vestibule
  G_service_vestibule ---|door| G_repair_vestibule
  G_repair_vestibule ---|door| G_publication
  G_reading ---|door| G_repair_vestibule
  G_repair_vestibule ---|door| G_service_exit
  G_reading ---|detail| G_archive_entry
  G_corridor ---|detail| G_archive_service_entry
  G_archive_back_gate ---|detail| G_service_yard
  G_archive_entry ---|door| G_dry_vestibule
  G_dry_vestibule ---|door| G_dryroom
  G_dryroom ---|door| G_preparation
  G_preparation ---|door| G_repair_bay
  G_repair_bay ---|door| G_packing_room
  G_archive_service_entry ---|door| G_cold_vestibule
  G_cold_vestibule ---|door| G_coldroom
  G_coldroom ---|door| G_service
  G_service ---|door| G_inner_walk
  G_inner_walk ---|door| G_side_vestibule
  G_side_vestibule ---|door| G_vault_vestibule
  G_vault_vestibule ---|door| G_vault
  G_archive_entry ---|door| G_archive_service_entry
  G_cold_vestibule ---|door| G_dry_vestibule
  G_dryroom ---|door| G_coldroom
  G_dryroom ---|door| G_north_walk
  G_north_walk ---|door| G_dry_aux
  G_dry_aux ---|door| G_preparation
  G_repair_bay ---|door| G_vault_vestibule
  G_vault_vestibule ---|door| G_packing_room
  G_packing_room ---|door| G_seal_store
  G_packing_room ---|door| G_vault
  G_cold_vestibule ---|door| G_cold_plant
  G_cold_plant ---|door| G_plant_court
  G_plant_court ---|door| G_back_walk
  G_back_walk ---|door| G_rest_alcove
  G_rest_alcove ---|door| G_archive_back_gate
  G_archive_back_gate ---|door| G_side_vestibule
  G_coldroom ---|door| G_cold_plant
  G_cold_plant ---|door| G_service
  G_service ---|door| G_back_walk
  G_inner_walk ---|door| G_rest_alcove
```

## Round 2

一级区块、二级地块、Connection：本轮无新增，沿用首轮 Graph。

```mermaid
flowchart LR
  G["沿用 Round 1 Graph；本轮无新增"]
```

## Round 3

一级区块、二级地块、Connection：本轮无新增；密存前门首轮已开放，本轮不重复追加。

```mermaid
flowchart LR
  G["沿用 Round 1 Graph；本轮无新增"]
```

## Round 4

一级区块、二级地块、Connection：本轮无新增；原有隔离门保持关闭。

```mermaid
flowchart LR
  G["沿用 Round 1 Graph；本轮无新增"]
```
