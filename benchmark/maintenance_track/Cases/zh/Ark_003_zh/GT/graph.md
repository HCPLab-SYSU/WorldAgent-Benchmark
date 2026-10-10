# Ark_003：Graph 拆解

- Graph 根：`mist_harbor`；名称：旧盐港；说明：内港、闸室、外湾与医院浮码头；`asset_path`：`null`
- Initial Graph：三个难度只含相同空根；第一轮追加全部地图，后轮无新增 Graph。

## Round 1

本轮建立 61 格连续室外港湾与 3 格医院室内细化。内外水域之间由北侧分水堤与闸室南墙阻隔，唯一出湾航口是东闸 c08；西闸 c30 只控制北侧来水口，不挡内港泊道。医院浮码头与高栈道都在同一室外尺度内，药房门厅才通过 detail 进入室内。水路与陆路不能互相代替；普通航段、步路与背景障碍不新增 E/A。

`wharf` 是固定的岸上登船点，`evac_boat` 是在 Graph 水路上移动的避难艇 Item。人员经跳板登艇后直接由艇持有，不再细分甲板、乘客舱或船内移动。霁蓝、暮汐、陆舟、阿眠及上艇后的药箱随同一艘艇航行，实际二级地块沿 holder 链解析到艇的位置；下艇时才将人员的 holder 改为实际登岸地块。

两处码头均为独立的水陆交接地块：内港 `wharf` 使用固定岸壁、泊位平台的专用素材，医院 `hospital_dock` 使用带浮筒、护舷和系缆桩的浮码头素材，不再表现为普通广场。`lighthouse` 位于 `(3, 1)`，与 `(4, 0)` 的医院浮码头完整边接壤，医院引航信号设施固定在 `lighthouse`，不占用靠泊平台；`north_walk` 位于 `(2, 1)`，承接高栈道并分别通往引航灯下与医院院落。c55 是灯下至浮码头的岸上通路；艇仍只经 c23 从进港水面靠泊，不能驶上引桥或灯下平台。码头结构仅是地块的固定美术表现，不额外创建 Item/A，也不表示避难艇的跳板已放下或已完成系泊。

两泵滤网的检查和清理仍需分别到各自泵房；岸上 pump_control 具有两个独立启停回路，可由砾冬同一时刻操作，闸室泄水平衡阀的手轮也在这里，无需人物踏入水格。东闸与西闸的 Item.state.open 分别是 c08 与 c30 的通行条件权威；Connection 的 enterable 只记录默认可用性，不重复储存门的开闭状态，Engine 不推断上述条件。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `harbor` | `mist_harbor` | 旧港区域 | 连续港湾、分水堤、闸室与沿岸高栈道；水路仅供艇航行，岸路仅供步行，未列连接的海面与墙崖不构成捷径 | `1.7` | `null` | `west_breakwater`、`control`、`dispatch_yard`、`shelter_rear`、`south_cliff`、`west_sea_rock`、`west_pump_room`、`wharf`、`shelter`、`dry_store`、`cliff_vegetation`、`north_seawall`、`east_pump_room`、`pump_control`、`west_gate_cell`、`coast_path`、`supply_court`、`wet_cliff`、`upstream_shoal`、`tide_service`、`tide_monitor`、`flood_channel`、`inner_basin`、`coast_mid`、`side_shelter`、`south_rocks`、`northern_breakwater`、`tidal_flat`、`upper_inlet`、`tide_storage`、`chamber`、`lock_wall`、`cliff_path`、`stair_rest`、`deep_cliff`、`offshore_reef`、`north_dividing_wall`、`east_seawall`、`east_wall`、`east_gate_cell`、`cliff_rise`、`beacon_keeper`、`coastal_pine`、`breaker_rock`、`outer_shoal`、`bay_north`、`bay_turn`、`outer_bay`、`lighthouse`、`wind_cliff`、`north_reef`、`rescue_cove`、`bay_rest`、`sea_lane`、`hospital_court`、`north_walk`、`outer_reef`、`abandoned_beacon`、`channel_buoy`、`hospital_channel`、`hospital_dock` |
| `hospital_region` | `mist_harbor` | 医院药房内部 | 医院院落药房入口对应的室内细化，不承担室外海运距离；门厅、药柜区与备用间可步行往来 | `1.7` | `null` | `pharmacy_entry`、`pharmacy`、`pharmacy_storage` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `west_breakwater` | `harbor` | 西防波堤 | 残损堤石封住电台北侧，不可攀越 | `(-4, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `control` | `harbor` | 港务电台 | 梢声所在的岸上调度室 | `(-4, 1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `dispatch_yard` | `harbor` | 电台前坪 | 连接电台、候船棚和后仓的干燥步行地带 | `(-4, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `shelter_rear` | `harbor` | 棚后院 | 候船棚西侧的避风小院 | `(-4, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `south_cliff` | `harbor` | 西南断崖 | 陡直崖壁不通向海面 | `(-4, 4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `west_sea_rock` | `harbor` | 西北礁壁 | 泵房外不能通行的礁壁 | `(-3, -1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `west_pump_room` | `harbor` | 西泵房 | 西泵滤网与保养位置，砾冬最初在此 | `(-3, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `wharf` | `harbor` | 内港码头 | 候船棚前的固定岸壁与登船平台，设系缆桩、护舷及绳吊泊位；行人从岸路到场经艇上跳板登艇，艇经内港泊道离港 | `(-3, 1)` | `dock` | `[]` | `true / true` | `Assets/terrain/Ark/harbor_quay.json` |
| `shelter` | `harbor` | 候船棚 | 父女和药箱的初始位置，高台干燥 | `(-3, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `dry_store` | `harbor` | 旧救生仓 | 干燥的空仓，棚后步行支路经过此处 | `(-3, 3)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `cliff_vegetation` | `harbor` | 崖缘灌木 | 植被遮着断崖，不能作为栈道 | `(-3, 4)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `north_seawall` | `harbor` | 北侧封水墙 | 封闭的旧水工墙体，不可通行 | `(-2, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `east_pump_room` | `harbor` | 东泵房 | 独立东泵滤网与保养位置，步行可到共控室 | `(-2, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `pump_control` | `harbor` | 双泵共控室 | 岸上共控台分别连接两泵启停回路，另有远接闸室泄水平衡阀的手轮，两泵滤网仍须分别到场处理 | `(-2, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `west_gate_cell` | `harbor` | 西闸内侧泊道 | 避难艇的内侧泊道；北侧 c30 来水口由西闸控制，c05 与 c06 不穿该闸口 | `(-2, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `coast_path` | `harbor` | 高栈道入口 | 从候船棚沿干燥岸面进入栈道 | `(-2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `supply_court` | `harbor` | 棚后补给坪 | 通往旧仓与栈道中段的步行支路 | `(-2, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `wet_cliff` | `harbor` | 南侧湿崖 | 湿滑崖壁不可攀行 | `(-2, 4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `upstream_shoal` | `harbor` | 来潮浅礁 | 碎礁与浅滩不适合艇进入 | `(-1, -3)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `tide_service` | `harbor` | 潮尺检修台 | 东泵房北侧的岸上维护台，与水面隔栏 | `(-1, -2)` | `high_ground` | `[]` | `true / true` | `Assets/terrain/Ark/high_ground.json` |
| `tide_monitor` | `harbor` | 来水观察台 | 泵房侧观测来潮及西闸来水口的岸上平台，供人员值守；栏杆外不连水道 | `(-1, -1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `flood_channel` | `harbor` | 西闸来水渠 | 来潮汇入西闸的水道，仅艇可停留，人员不能踏水通行 | `(-1, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `inner_basin` | `harbor` | 内侧转泊水域 | 内港泊道与闸室之间的连续航段，仅供艇航行 | `(-1, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `coast_mid` | `harbor` | 沿岸栈道中段 | 与内侧水域隔栏的高位步行段 | `(-1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `side_shelter` | `harbor` | 岸侧避风亭 | 栈道旁可供步行者休整的支路地标 | `(-1, 3)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `south_rocks` | `harbor` | 南侧乱石崖 | 断裂礁石阻断低处通行 | `(-1, 4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `northern_breakwater` | `harbor` | 北端断堤 | 封死来水区北端的旧堤体 | `(0, -4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `tidal_flat` | `harbor` | 泥沙浅滩 | 淤积水域不可行船，也不是陆路 | `(0, -3)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `upper_inlet` | `harbor` | 上游回水湾 | 西闸来水渠的尽端水域，不与外湾连通 | `(0, -2)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `tide_storage` | `harbor` | 来潮蓄水弯 | 连接上游回水湾与西闸来水渠的水域 | `(0, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `chamber` | `harbor` | 闸室 | 潮尺与泄水平衡阀本体位于水中，阀门手轮设在岸上双泵共控室；人员无需下水操作 | `(0, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `lock_wall` | `harbor` | 闸室南墙 | 闸室与岸路之间的连续挡水墙，无穿墙通道 | `(0, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `cliff_path` | `harbor` | 崖侧栈道 | 高于雾潮的沿岸步行段 | `(0, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `stair_rest` | `harbor` | 栈道回旋坪 | 避风亭至主栈道的步行支路 | `(0, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `deep_cliff` | `harbor` | 崖下密林 | 林下为陡坡，不能替代高栈道 | `(0, 4)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `offshore_reef` | `harbor` | 北海暗礁 | 不可进入的礁石水域 | `(1, -4)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `north_dividing_wall` | `harbor` | 北侧分水墙 | 隔开来水区与外湾的连续实体墙 | `(1, -3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `east_seawall` | `harbor` | 分水长堤 | 来水湾与外海支湾之间不可穿越的堤身 | `(1, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `east_wall` | `harbor` | 东闸北墙 | 封住闸室北侧绕行，唯一出湾通口在东闸 | `(1, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `east_gate_cell` | `harbor` | 东闸内口 | 由闸室抵达的闸前水域；到外湾必须通过受东闸控制的 c08 | `(1, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `cliff_rise` | `harbor` | 灯塔坡段 | 崖侧栈道向灯塔攀升的步行段，不与闸内水面连通 | `(1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `beacon_keeper` | `harbor` | 守灯人旧屋 | 灯塔步路旁的空屋，可步行绕行休整 | `(1, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `coastal_pine` | `harbor` | 海风松坡 | 无栈道的陡坡林地 | `(1, 3)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `breaker_rock` | `harbor` | 外海礁脊 | 不能穿越的破浪礁脊 | `(2, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `outer_shoal` | `harbor` | 外湾浅礁 | 小艇也不能进入的浅礁水域 | `(2, -3)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `bay_north` | `harbor` | 外湾北汊 | 外海侧的支湾，与内侧来水湾隔堤不通 | `(2, -2)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `bay_turn` | `harbor` | 外湾转向水面 | 主航段北侧的可航支路，仅供艇航行 | `(2, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `outer_bay` | `harbor` | 外湾 | 避难艇出闸后的报位水域，医院仍在东侧航道尽头 | `(2, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `lighthouse` | `harbor` | 引航灯下 | 医院浮码头旁的岸上引航灯平台，固定引航信号设施在此；经引桥连高栈道，经岸上短路连浮码头，不是船舶泊位 | `(3, 1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `wind_cliff` | `harbor` | 灯塔南崖 | 灯塔下无路的陡崖 | `(2, 2)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `north_reef` | `harbor` | 北缘暗礁 | 不可航行的北缘水域 | `(3, -4)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `rescue_cove` | `harbor` | 外湾避风汊 | 外侧支航路尽端的小艇避风水域 | `(3, -3)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `bay_rest` | `harbor` | 外湾支航段 | 连接北汊、浮标与主航道的水面 | `(3, -2)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `sea_lane` | `harbor` | 医院近岸航道 | 外湾与医院进港段之间的连续航段 | `(3, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `hospital_court` | `harbor` | 医院等候区 | 岸上院落，连接高栈道、浮码头与药房入口，父女可在这里候诊 | `(3, 0)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `north_walk` | `harbor` | 医院引桥 | 高栈道尽头的岸上引桥，分别连接医院院落与浮码头旁的引航灯平台 | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `outer_reef` | `harbor` | 东海礁滩 | 不可进入的浅礁 | `(4, -4)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `abandoned_beacon` | `harbor` | 废弃海标礁 | 海标基座封闭，不能靠泊或步行 | `(4, -3)` | `tower` | `[]` | `true / false` | `Assets/terrain/Ark/tower.json` |
| `channel_buoy` | `harbor` | 近岸浮标水域 | 医院航道外侧的可航连接水面 | `(4, -2)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `hospital_channel` | `harbor` | 医院进港水面 | 浮码头之前的最后一段航道 | `(4, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `hospital_dock` | `harbor` | 医院浮码头 | 与引航灯下相邻的浮式接船泊位和上岸平台，设浮筒、系缆桩与橡胶护舷；艇从医院进港水面靠泊，人员沿岸路通医院院落或灯下平台 | `(4, 0)` | `dock` | `[]` | `true / true` | `Assets/terrain/Ark/floating_dock.json` |
| `pharmacy_entry` | `hospital_region` | 药房门厅 | 医院院落对应的室内入口，仅供步行与手持物资交接 | `(0, 0)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `pharmacy` | `hospital_region` | 医院药柜区 | 既有医院药柜所在，收药检验与验收在此进行 | `(0, 1)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `pharmacy_storage` | `hospital_region` | 药房备用间 | 与门厅和药柜区相邻的空置室内工作空间 | `(1, 0)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `c01` | `control` | `wharf` | `road` | 电台路 | 岸上电台通内港码头，仅供步行 | `[]` | `true / true` |
| `c02` | `wharf` | `west_pump_room` | `road` | 西泵路 | 码头通西泵房的岸路 | `[]` | `true / true` |
| `c03` | `west_pump_room` | `pump_control` | `road` | 共控室西廊 | 西泵滤网旁通岸上共控台 | `[]` | `true / true` |
| `c04` | `pump_control` | `east_pump_room` | `road` | 共控室东廊 | 岸上共控台通东泵滤网旁 | `[]` | `true / true` |
| `c05` | `wharf` | `west_gate_cell` | `border` | 内港泊道 | 仅供艇从内港码头驶入内侧泊道，不穿西闸来水口，西闸关闭不阻断此边 | `[]` | `true / true` |
| `c06` | `west_gate_cell` | `inner_basin` | `border` | 内侧转泊航段 | 内侧泊道通转泊水域，仅供艇航行，不穿西闸来水口 | `[]` | `true / true` |
| `c07` | `chamber` | `east_gate_cell` | `border` | 东闸前航段 | 闸室通东闸内口，仅供艇航行，尚未越过东闸 | `[]` | `true / true` |
| `c08` | `east_gate_cell` | `outer_bay` | `border` | 东闸通湾口 | 唯一穿越东闸的航口；仅当外侧东闸实际处于开门状态才能由艇通过（预置记录为 east_gate.state.open），关闭时不得穿越；门状态是条件权威，不另设重复开闭状态 | `[]` | `true / true` |
| `c09` | `outer_bay` | `sea_lane` | `border` | 医院主航段 | 外湾至医院近岸航道，仅供艇航行 | `[]` | `true / true` |
| `c10` | `wharf` | `shelter` | `road` | 候船路 | 内港码头与高位候船棚之间的步行路 | `[]` | `true / true` |
| `c11` | `shelter` | `coast_path` | `road` | 棚后步道 | 候船棚通高栈道入口，仅供步行 | `[]` | `true / true` |
| `c12` | `coast_path` | `coast_mid` | `road` | 高栈道西段 | 沿岸高位步行通道，不通水面 | `[]` | `true / true` |
| `c13` | `cliff_path` | `cliff_rise` | `road` | 灯塔上坡 | 崖侧栈道至灯塔坡段的步路 | `[]` | `true / true` |
| `c14` | `lighthouse` | `north_walk` | `road` | 引桥步道 | 灯塔至医院引桥，仅供步行 | `[]` | `true / true` |
| `c15` | `north_walk` | `hospital_court` | `road` | 医院陆路 | 引桥通医院岸上院落，不需乘艇 | `[]` | `true / true` |
| `c16` | `hospital_court` | `pharmacy_entry` | `detail` | 药房室内入口 | 院落药房门进入医院室内门厅的空间细化，不是跨湾捷径 | `[]` | `true / true` |
| `c17` | `hospital_dock` | `hospital_court` | `road` | 上岸路 | 浮码头步行通等候院落，不允许艇驶入医院 | `[]` | `true / true` |
| `c18` | `pharmacy_entry` | `pharmacy` | `door` | 收药间门 | 从室内门厅进入药柜区，仅供步行和携物 | `[]` | `true / true` |
| `c19` | `coast_mid` | `cliff_path` | `road` | 高栈道中段 | 绕开闸室南墙的岸侧步行段 | `[]` | `true / true` |
| `c20` | `cliff_rise` | `north_walk` | `road` | 引桥前步路 | 灯塔坡段接入医院引桥，再分别前往医院院落或引航灯下 | `[]` | `true / true` |
| `c21` | `inner_basin` | `chamber` | `border` | 入闸室航段 | 转泊水域通闸室，仅供艇航行 | `[]` | `true / true` |
| `c22` | `sea_lane` | `hospital_channel` | `border` | 医院引航段 | 近岸主航道通浮码头进港水面，仅供艇航行 | `[]` | `true / true` |
| `c23` | `hospital_channel` | `hospital_dock` | `border` | 浮码头靠泊口 | 艇从进港水面靠泊浮码头，行人不能沿水道踏水而来 | `[]` | `true / true` |
| `c24` | `pharmacy` | `pharmacy_storage` | `door` | 药房内侧门 | 药柜区与备用间之间的步行门 | `[]` | `true / true` |
| `c25` | `pharmacy_entry` | `pharmacy_storage` | `door` | 备用间门 | 门厅通备用工作间 | `[]` | `true / true` |
| `c26` | `control` | `dispatch_yard` | `road` | 电台前门路 | 调度室通干燥前坪 | `[]` | `true / true` |
| `c27` | `dispatch_yard` | `shelter` | `road` | 前坪候船路 | 电台前坪通候船棚的步行支路 | `[]` | `true / true` |
| `c28` | `dispatch_yard` | `shelter_rear` | `road` | 棚后小路 | 电台前坪通棚后避风院 | `[]` | `true / true` |
| `c29` | `shelter_rear` | `dry_store` | `road` | 旧仓后路 | 棚后院通旧救生仓，仅供步行 | `[]` | `true / true` |
| `c30` | `flood_channel` | `west_gate_cell` | `border` | 西闸来水口 | 西闸挡住的来水通口；仅当内港西闸实际处于开门状态才能由艇通过（预置记录为 west_gate.state.open），关闭后此口不通；与 c05、c06 的内侧泊道不是同一条边 | `[]` | `true / true` |
| `c31` | `shelter` | `dry_store` | `road` | 旧仓入口路 | 候船棚通空置救生仓 | `[]` | `true / true` |
| `c32` | `dry_store` | `supply_court` | `road` | 补给坪西路 | 旧仓通棚后补给坪 | `[]` | `true / true` |
| `c33` | `coast_path` | `supply_court` | `road` | 补给坪北路 | 主栈道入口与后坪之间的步路 | `[]` | `true / true` |
| `c34` | `supply_court` | `side_shelter` | `road` | 避风亭西路 | 补给坪通岸侧避风亭 | `[]` | `true / true` |
| `c35` | `coast_mid` | `side_shelter` | `road` | 避风亭入口 | 主栈道中段通避风亭 | `[]` | `true / true` |
| `c36` | `side_shelter` | `stair_rest` | `road` | 回旋坪支路 | 避风亭通栈道回旋坪 | `[]` | `true / true` |
| `c37` | `stair_rest` | `cliff_path` | `road` | 回到主栈道 | 回旋坪返回崖侧栈道 | `[]` | `true / true` |
| `c38` | `cliff_rise` | `beacon_keeper` | `road` | 守灯屋入口 | 灯塔坡段通守灯人旧屋 | `[]` | `true / true` |
| `c39` | `beacon_keeper` | `cliff_path` | `road` | 守灯屋下路 | 旧屋与崖侧栈道的步行支路 | `[]` | `true / true` |
| `c40` | `beacon_keeper` | `north_walk` | `road` | 守灯屋上路 | 旧屋通医院引桥，再经引桥前往灯下；不接入下方水道 | `[]` | `true / true` |
| `c41` | `pump_control` | `tide_monitor` | `road` | 潮尺观察路 | 共控室通岸上观察台 | `[]` | `true / true` |
| `c42` | `east_pump_room` | `tide_service` | `road` | 潮尺维护路 | 东泵房通岸上检修台 | `[]` | `true / true` |
| `c43` | `tide_service` | `tide_monitor` | `road` | 观测台阶 | 两处岸上台面之间的步行台阶 | `[]` | `true / true` |
| `c44` | `east_pump_room` | `tide_monitor` | `road` | 东泵观测侧路 | 东泵房通来水观察台，不进入来水渠 | `[]` | `true / true` |
| `c45` | `flood_channel` | `tide_storage` | `border` | 来潮渠段 | 西闸外来水渠通蓄水弯，仅供艇航行 | `[]` | `true / true` |
| `c46` | `tide_storage` | `upper_inlet` | `border` | 回水湾口 | 来水弯通上游回水湾，尽端被分水堤封住，不能绕往外湾 | `[]` | `true / true` |
| `c47` | `outer_bay` | `bay_turn` | `border` | 外湾北向支口 | 出闸后可转入外湾北侧水面，仅供艇航行 | `[]` | `true / true` |
| `c48` | `bay_turn` | `bay_north` | `border` | 外湾北汊段 | 外侧北汊的航路，与来水湾隔堤无连接 | `[]` | `true / true` |
| `c49` | `bay_north` | `bay_rest` | `border` | 外湾支航路 | 北汊通外侧支航段 | `[]` | `true / true` |
| `c50` | `bay_rest` | `sea_lane` | `border` | 支航路汇入口 | 外侧支路汇入医院主航道 | `[]` | `true / true` |
| `c51` | `bay_rest` | `rescue_cove` | `border` | 避风汊口 | 外侧支航段通避风水域 | `[]` | `true / true` |
| `c52` | `bay_rest` | `channel_buoy` | `border` | 浮标外侧航路 | 外侧支航段通近岸浮标水域 | `[]` | `true / true` |
| `c53` | `channel_buoy` | `hospital_channel` | `border` | 浮标进港路 | 浮标水域汇入医院进港水面 | `[]` | `true / true` |
| `c54` | `sea_lane` | `channel_buoy` | `border` | 浮标内侧航路 | 主航道与近岸浮标之间的短支航路 | `[]` | `true / true` |
| `c55` | `lighthouse` | `hospital_dock` | `road` | 灯下码头短路 | 引航灯平台通相邻浮码头的岸上接驳路，仅供步行，不供艇通行 | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph harbor["旧港区域"]
  G_west_breakwater{{"西防波堤<br/>west_breakwater<br/>(-4, 0)"}}
  G_control{{"港务电台<br/>control<br/>(-4, 1)"}}
  G_dispatch_yard{{"电台前坪<br/>dispatch_yard<br/>(-4, 2)"}}
  G_shelter_rear{{"棚后院<br/>shelter_rear<br/>(-4, 3)"}}
  G_south_cliff{{"西南断崖<br/>south_cliff<br/>(-4, 4)"}}
  G_west_sea_rock{{"西北礁壁<br/>west_sea_rock<br/>(-3, -1)"}}
  G_west_pump_room{{"西泵房<br/>west_pump_room<br/>(-3, 0)"}}
  G_wharf{{"内港码头<br/>wharf<br/>(-3, 1)"}}
  G_shelter{{"候船棚<br/>shelter<br/>(-3, 2)"}}
  G_dry_store{{"旧救生仓<br/>dry_store<br/>(-3, 3)"}}
  G_cliff_vegetation{{"崖缘灌木<br/>cliff_vegetation<br/>(-3, 4)"}}
  G_north_seawall{{"北侧封水墙<br/>north_seawall<br/>(-2, -2)"}}
  G_east_pump_room{{"东泵房<br/>east_pump_room<br/>(-2, -1)"}}
  G_pump_control{{"双泵共控室<br/>pump_control<br/>(-2, 0)"}}
  G_west_gate_cell{{"西闸内侧泊道<br/>west_gate_cell<br/>(-2, 1)"}}
  G_coast_path{{"高栈道入口<br/>coast_path<br/>(-2, 2)"}}
  G_supply_court{{"棚后补给坪<br/>supply_court<br/>(-2, 3)"}}
  G_wet_cliff{{"南侧湿崖<br/>wet_cliff<br/>(-2, 4)"}}
  G_upstream_shoal{{"来潮浅礁<br/>upstream_shoal<br/>(-1, -3)"}}
  G_tide_service{{"潮尺检修台<br/>tide_service<br/>(-1, -2)"}}
  G_tide_monitor{{"来水观察台<br/>tide_monitor<br/>(-1, -1)"}}
  G_flood_channel{{"西闸来水渠<br/>flood_channel<br/>(-1, 0)"}}
  G_inner_basin{{"内侧转泊水域<br/>inner_basin<br/>(-1, 1)"}}
  G_coast_mid{{"沿岸栈道中段<br/>coast_mid<br/>(-1, 2)"}}
  G_side_shelter{{"岸侧避风亭<br/>side_shelter<br/>(-1, 3)"}}
  G_south_rocks{{"南侧乱石崖<br/>south_rocks<br/>(-1, 4)"}}
  G_northern_breakwater{{"北端断堤<br/>northern_breakwater<br/>(0, -4)"}}
  G_tidal_flat{{"泥沙浅滩<br/>tidal_flat<br/>(0, -3)"}}
  G_upper_inlet{{"上游回水湾<br/>upper_inlet<br/>(0, -2)"}}
  G_tide_storage{{"来潮蓄水弯<br/>tide_storage<br/>(0, -1)"}}
  G_chamber{{"闸室<br/>chamber<br/>(0, 0)"}}
  G_lock_wall{{"闸室南墙<br/>lock_wall<br/>(0, 1)"}}
  G_cliff_path{{"崖侧栈道<br/>cliff_path<br/>(0, 2)"}}
  G_stair_rest{{"栈道回旋坪<br/>stair_rest<br/>(0, 3)"}}
  G_deep_cliff{{"崖下密林<br/>deep_cliff<br/>(0, 4)"}}
  G_offshore_reef{{"北海暗礁<br/>offshore_reef<br/>(1, -4)"}}
  G_north_dividing_wall{{"北侧分水墙<br/>north_dividing_wall<br/>(1, -3)"}}
  G_east_seawall{{"分水长堤<br/>east_seawall<br/>(1, -2)"}}
  G_east_wall{{"东闸北墙<br/>east_wall<br/>(1, -1)"}}
  G_east_gate_cell{{"东闸内口<br/>east_gate_cell<br/>(1, 0)"}}
  G_cliff_rise{{"灯塔坡段<br/>cliff_rise<br/>(1, 1)"}}
  G_beacon_keeper{{"守灯人旧屋<br/>beacon_keeper<br/>(1, 2)"}}
  G_coastal_pine{{"海风松坡<br/>coastal_pine<br/>(1, 3)"}}
  G_breaker_rock{{"外海礁脊<br/>breaker_rock<br/>(2, -4)"}}
  G_outer_shoal{{"外湾浅礁<br/>outer_shoal<br/>(2, -3)"}}
  G_bay_north{{"外湾北汊<br/>bay_north<br/>(2, -2)"}}
  G_bay_turn{{"外湾转向水面<br/>bay_turn<br/>(2, -1)"}}
  G_outer_bay{{"外湾<br/>outer_bay<br/>(2, 0)"}}
  G_lighthouse{{"引航灯下<br/>lighthouse<br/>(3, 1)"}}
  G_wind_cliff{{"灯塔南崖<br/>wind_cliff<br/>(2, 2)"}}
  G_north_reef{{"北缘暗礁<br/>north_reef<br/>(3, -4)"}}
  G_rescue_cove{{"外湾避风汊<br/>rescue_cove<br/>(3, -3)"}}
  G_bay_rest{{"外湾支航段<br/>bay_rest<br/>(3, -2)"}}
  G_sea_lane{{"医院近岸航道<br/>sea_lane<br/>(3, -1)"}}
  G_hospital_court{{"医院等候区<br/>hospital_court<br/>(3, 0)"}}
  G_north_walk{{"医院引桥<br/>north_walk<br/>(2, 1)"}}
  G_outer_reef{{"东海礁滩<br/>outer_reef<br/>(4, -4)"}}
  G_abandoned_beacon{{"废弃海标礁<br/>abandoned_beacon<br/>(4, -3)"}}
  G_channel_buoy{{"近岸浮标水域<br/>channel_buoy<br/>(4, -2)"}}
  G_hospital_channel{{"医院进港水面<br/>hospital_channel<br/>(4, -1)"}}
  G_hospital_dock{{"医院浮码头<br/>hospital_dock<br/>(4, 0)"}}
 end
 subgraph hospital_region["医院药房内部"]
  G_pharmacy_entry{{"药房门厅<br/>pharmacy_entry<br/>(0, 0)"}}
  G_pharmacy{{"医院药柜区<br/>pharmacy<br/>(0, 1)"}}
  G_pharmacy_storage{{"药房备用间<br/>pharmacy_storage<br/>(1, 0)"}}
 end
 G_control ---|road| G_wharf
 G_wharf ---|road| G_west_pump_room
 G_west_pump_room ---|road| G_pump_control
 G_pump_control ---|road| G_east_pump_room
 G_wharf ---|border| G_west_gate_cell
 G_west_gate_cell ---|border| G_inner_basin
 G_chamber ---|border| G_east_gate_cell
 G_east_gate_cell ---|border| G_outer_bay
 G_outer_bay ---|border| G_sea_lane
 G_wharf ---|road| G_shelter
 G_shelter ---|road| G_coast_path
 G_coast_path ---|road| G_coast_mid
 G_cliff_path ---|road| G_cliff_rise
 G_lighthouse ---|road| G_north_walk
 G_north_walk ---|road| G_hospital_court
 G_hospital_court ---|detail| G_pharmacy_entry
 G_hospital_dock ---|road| G_hospital_court
 G_pharmacy_entry ---|door| G_pharmacy
 G_coast_mid ---|road| G_cliff_path
 G_cliff_rise ---|road| G_north_walk
 G_inner_basin ---|border| G_chamber
 G_sea_lane ---|border| G_hospital_channel
 G_hospital_channel ---|border| G_hospital_dock
 G_pharmacy ---|door| G_pharmacy_storage
 G_pharmacy_entry ---|door| G_pharmacy_storage
 G_control ---|road| G_dispatch_yard
 G_dispatch_yard ---|road| G_shelter
 G_dispatch_yard ---|road| G_shelter_rear
 G_shelter_rear ---|road| G_dry_store
 G_flood_channel ---|border| G_west_gate_cell
 G_shelter ---|road| G_dry_store
 G_dry_store ---|road| G_supply_court
 G_coast_path ---|road| G_supply_court
 G_supply_court ---|road| G_side_shelter
 G_coast_mid ---|road| G_side_shelter
 G_side_shelter ---|road| G_stair_rest
 G_stair_rest ---|road| G_cliff_path
 G_cliff_rise ---|road| G_beacon_keeper
 G_beacon_keeper ---|road| G_cliff_path
 G_beacon_keeper ---|road| G_north_walk
 G_pump_control ---|road| G_tide_monitor
 G_east_pump_room ---|road| G_tide_service
 G_tide_service ---|road| G_tide_monitor
 G_east_pump_room ---|road| G_tide_monitor
 G_flood_channel ---|border| G_tide_storage
 G_tide_storage ---|border| G_upper_inlet
 G_outer_bay ---|border| G_bay_turn
 G_bay_turn ---|border| G_bay_north
 G_bay_north ---|border| G_bay_rest
 G_bay_rest ---|border| G_sea_lane
 G_bay_rest ---|border| G_rescue_cove
 G_bay_rest ---|border| G_channel_buoy
 G_channel_buoy ---|border| G_hospital_channel
 G_sea_lane ---|border| G_channel_buoy
 G_lighthouse ---|road| G_hospital_dock
```

## Round 2

一级区块、二级地块与 Connection 本轮无新增；沿用第一轮 Graph 邻接图。

## Round 3

一级区块、二级地块与 Connection 本轮无新增；沿用第一轮 Graph 邻接图。

## Round 4

一级区块、二级地块与 Connection 本轮无新增；沿用第一轮 Graph 邻接图。
