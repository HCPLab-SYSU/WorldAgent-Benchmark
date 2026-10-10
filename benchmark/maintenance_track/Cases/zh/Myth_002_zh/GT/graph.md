# Myth_002：Graph 拆解

Graph 根：`double_stage`，名称“双层剧院”，说明“前台视线、下层换景与独立保管空间”，`asset_path: null`。
三个 Initial Graph 都只含此根和空 Connection 集合。

## Round 1

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| theater | double_stage | 前台与观众层 | 舞台、侧翼、观众通道及控制间，格边长1.6米 | 1.6 | null | upper、front、side、console、rigging_room、service_gallery、control_entry、wing_storage、sound_wall、backstage_wall、left_wing、proscenium、dressing_room、curtain_store、front_aisle、audience_exit、loading_balcony、side_aisle、foyer |
| understage | double_stage | 台下工作层 | 人员楼梯、独立承载位与分段后送轨道，格边长1.6米 | 1.6 | null | side_bottom、crew_landing、control_landing、lower、front_side_port、side_track、lift_fence、control_steps、rear_track、rear_turn、passage、workbench、prop_rack、rear_gate |
| inquiry | double_stage | 调查附楼 | 隔声问询室、检验环廊与原片保管房，格边长1.6米 | 1.6 | null | public_entry、waiting、records、desk、quiet_buffer、record_vest、interior_hall、scale_prep、lab、supply、wash、archive_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| upper | theater | 上层台 | 前升降位上端及箱体展示处，上层机保持此身份位置 | (0, 0) | stage | [] | true / true | Assets/terrain/Myth/stage.json |
| front | theater | 观众席边 | 正面观察视点；取证时由联动隔声门组关闭台口下段和观众区侧门两口，关门后与外界隔声，开门后恢复舞台视线 | (2, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| side | theater | 侧台 | 人员下楼的上口，不能从这里跨越器具升降井 | (0, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| console | theater | 控制间 | 只有控制间门厅一处正常入口，选择器与双联启动由此操作，也可分别点动原有前升降线和后送线 | (1, -1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| rigging_room | theater | 吊具间 | 舞台服务廊旁的吊具保管空间 | (0, -2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| service_gallery | theater | 控制服务廊 | 侧台到控制间门厅的中间通道 | (1, -2) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| control_entry | theater | 控制间门厅 | 控制室与后廊人员楼梯相接的入口 | (2, -2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| wing_storage | theater | 侧翼道具间 | 左侧翼旁的小件道具储存间 | (-1, -1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| sound_wall | theater | 控制隔墙 | 控制间与观众侧之间没有直接门洞 | (2, -1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| backstage_wall | theater | 舞台西墙 | 侧翼外边界，不提供额外外来入口 | (-2, 0) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| left_wing | theater | 左侧翼 | 上层台到侧台与幕布间的分流地 | (-1, 0) | stage | [] | true / true | Assets/terrain/Myth/stage.json |
| proscenium | theater | 台口前沿 | 上层台与正面观察处之间的台阶路段 | (1, 0) | stage | [] | true / true | Assets/terrain/Myth/stage.json |
| dressing_room | theater | 化妆间 | 内部演员准备空间，外墙没有出入口 | (-2, 1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| curtain_store | theater | 幕布间 | 左侧翼到侧过道间的辅助房间 | (-1, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| front_aisle | theater | 前过道 | 前厅通往舞台与观众区的人员道路 | (0, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| audience_exit | theater | 观众区门厅 | 观众席边进入前厅的缓冲位置 | (1, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| loading_balcony | theater | 内部备景台 | 幕布间旁的备景地板，不是通向室外的卸货口 | (-2, 2) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| side_aisle | theater | 侧过道 | 前厅到幕布间的另一内部人员路线 | (-1, 2) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| foyer | theater | 剧院前厅 | 观众层与调查附楼之间的共同入口空间 | (0, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| side_bottom | understage | 侧台楼梯下口 | 上层侧台楼梯到达的下层着陆处 | (0, -1) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| crew_landing | understage | 工班通道 | 两组人员楼梯之间的替代内部路线 | (1, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| control_landing | understage | 控制楼梯下口 | 控制间门厅下来的着陆处 | (2, -1) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| lower | understage | 下层台 | 前升降承载位与景架后沿，独立台车从此后送；前升降线有本地点动操作位 | (0, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| front_side_port | understage | 前台侧口收货位 | 台下前侧的水平收货位，后线前台档的终点；与上层展示台不是同一位置，人员可由侧台楼梯下口进入 | (-1, 0) | platform | ["front_track"] | true / true | Assets/terrain/Myth/platform.json |
| side_track | understage | 侧送轨道段 | 后滚台共用首段向前台侧口转出的水平支线，旁留人员安全带；不通货梯或库区 | (-1, 1) | corridor | ["front_track"] | true / true | Assets/terrain/Myth/corridor.json |
| lift_fence | understage | 升降井护栏 | 无可通行地板，人员不能横穿井口 | (1, 0) | void | ["barrier"] | true / false | Assets/terrain/Myth/void.json |
| control_steps | understage | 后廊梯前段 | 控制楼梯下口与后廊之间的人员步段 | (2, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| rear_track | understage | 后送轨道首段 | 后滚台线共用首段及分向处：向西经侧送段到前台侧口，向东经转角入后廊；与垂直升降线独立，旁留人员安全带 | (0, 1) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| rear_turn | understage | 后送轨道转角 | 台车进入后廊前的转向段 | (1, 1) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| passage | understage | 后廊 | 后送轨道穿过的工作廊道，后部机最初设于此；后送线有本地点动操作位，操作者可在此控制箱车逐段运动 | (2, 1) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| workbench | understage | 工班边台 | 轨道侧面的人员检修区，后轮接库区检修通道 | (0, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| prop_rack | understage | 固定景架 | 沿后送路设置的固定阻挡，台车不能穿架抄近路 | (1, 2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| rear_gate | understage | 后送门前段 | 后廊尽头的门前地坪，库区尚未开放 | (2, 2) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| public_entry | inquiry | 附楼门厅 | 从剧院前厅进入调查附楼 | (0, -1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| waiting | inquiry | 等候区 | 来访人员在问询室外的停留空间 | (1, -1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| records | inquiry | 资料间 | 原片、原页及末轮证物柜保管地点 | (2, -1) | archive | [] | true / true | Assets/terrain/Myth/archive.json |
| desk | inquiry | 问询室 | 独立取证与推断整理室；联动隔声门组覆盖问询内门和问询南门两口，关闭后无其他进出口 | (0, 0) | study | [] | true / true | Assets/terrain/Myth/study.json |
| quiet_buffer | inquiry | 问询门厅 | 询问时关门隔声，与观众席边不能通声 | (1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| record_vest | inquiry | 资料前廊 | 原片保管室与检验区域之间的交接通道 | (2, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| interior_hall | inquiry | 附楼内廊 | 问询室南门到送检准备台的道路 | (0, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| scale_prep | inquiry | 送检准备台 | 两只箱进入双秤室之前的安置处 | (1, 1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| lab | inquiry | 检验间 | 双秤交叉测量台，器具由准备台进入 | (2, 1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| supply | inquiry | 检验耗材间 | 内廊旁辅助器材空间 | (0, 2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| wash | inquiry | 清洗间 | 检验室的替代服务通路 | (1, 2) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| archive_wall | inquiry | 附楼外墙 | 无门洞的边界，不通后台库房 | (2, 2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| upper_proscenium | upper | proscenium | stairs | 台口上段 | 从箱体展示处进入台口前沿 | [] | true / true |
| proscenium_front | proscenium | front | stairs | 台口下段 | 台阶脚的隔声门口，与观众区侧门联动；受 front_inquiry_door 的 state.setting 控制，closed 时不可通行 | ["front_inquiry_door"] | true / true |
| front_exit | front | audience_exit | door | 观众区侧门 | 观众席边至门厅的隔声门口；受 front_inquiry_door 的 state.setting 控制，closed 时不可通行 | ["front_inquiry_door"] | true / true |
| exit_foyer | audience_exit | foyer | road | 前厅东路 | 观众门厅至前厅 | [] | true / true |
| foyer_front_aisle | foyer | front_aisle | road | 前过道南段 | 剧院前厅接前过道 | [] | true / true |
| aisle_proscenium | front_aisle | proscenium | road | 前过道东支 | 接台口前沿 | [] | true / true |
| aisle_upper | front_aisle | upper | stairs | 前过道台阶 | 可从前过道抵达上层台 | [] | true / true |
| foyer_side_aisle | foyer | side_aisle | road | 前厅西路 | 接内部侧过道 | [] | true / true |
| side_curtain | side_aisle | curtain_store | door | 幕布间南门 | 前厅至侧翼的替代人员路线 | [] | true / true |
| curtain_wing | curtain_store | left_wing | door | 幕布间北门 | 幕布间接左侧翼 | [] | true / true |
| upper_wing | upper | left_wing | door | 侧翼门 | 上层台接侧翼 | [] | true / true |
| wing_side | left_wing | side | road | 侧台通道 | 侧翼到人员楼梯上口 | [] | true / true |
| wing_storage_door | left_wing | wing_storage | door | 道具间门 | 侧翼内部辅助路线 | [] | true / true |
| storage_rigging | wing_storage | rigging_room | door | 吊具间侧门 | 道具间到吊具间 | [] | true / true |
| rigging_gallery | rigging_room | service_gallery | door | 吊具间廊门 | 服务廊的另一接入处 | [] | true / true |
| side_gallery | side | service_gallery | road | 控制服务廊首段 | 侧台向控制间方向通行 | [] | true / true |
| gallery_control_entry | service_gallery | control_entry | road | 控制服务廊末段 | 到达控制门厅 | [] | true / true |
| entry_console | control_entry | console | door | 控制间门 | 选择器所在房间的正常入口 | [] | true / true |
| curtain_dressing | curtain_store | dressing_room | door | 化妆间门 | 仅通内部演员准备室 | [] | true / true |
| curtain_loading | curtain_store | loading_balcony | door | 备景台门 | 内部临时存放路线 | [] | true / true |
| side_loading | side_aisle | loading_balcony | road | 备景侧路 | 侧过道进入内部备景台 | [] | true / true |
| side_lower_entry | side | side_bottom | detail | 侧台楼梯 | 人员上下层通路，手提器材可随行 | ["person_route"] | true / true |
| side_bottom_lower | side_bottom | lower | door | 下层台侧门 | 楼梯下口抵达升降位旁地板 | [] | true / true |
| stage_lift | lower | upper | lift | 台面升降口 | 独立前升降承载位的垂直通路；人员及后滚台车不得搭乘 | ["stage_lift", "equipment_only"] | true / true |
| side_crew | side_bottom | crew_landing | road | 工班首段 | 绕开升降井的人员路线 | ["person_route"] | true / true |
| crew_control | crew_landing | control_landing | road | 工班末段 | 两个楼梯下口之间通行 | ["person_route"] | true / true |
| control_floor_stairs | control_entry | control_landing | detail | 控制后楼梯 | 控制间门厅至台下的人员楼梯 | ["person_route"] | true / true |
| landing_steps | control_landing | control_steps | stairs | 后廊梯段 | 沿梯段下到后廊前 | ["person_route"] | true / true |
| steps_passage | control_steps | passage | road | 后廊人员入口 | 与器具后送线相接但不穿升降井 | [] | true / true |
| lower_rear_track | lower | rear_track | road | 后送第一段 | 独立后送轨道，旁有人员安全带 | ["rear_track"] | true / true |
| track_rear_turn | rear_track | rear_turn | road | 后送转向段 | 台车单独逐段到达转角 | ["rear_track"] | true / true |
| turn_passage | rear_turn | passage | road | 后送入廊段 | 台车从转角进入后廊 | ["rear_track"] | true / true |
| passage_rear_gate | passage | rear_gate | road | 后廊末段 | 到达未开放库区的门前地坪 | ["rear_track"] | true / true |
| track_side_branch | rear_track | side_track | road | 前台侧送分支 | 后滚台线的前台方向，独立点动时可逐段走此支线 | ["front_track"] | true / true |
| side_track_port | side_track | front_side_port | road | 前台侧送末段 | 水平到达前台侧口收货位，不升上展示台 | ["front_track"] | true / true |
| side_bottom_port | side_bottom | front_side_port | door | 侧口人员门 | 人员由楼梯下口进入收货位，台车不走人员楼梯 | ["person_route"] | true / true |
| track_workbench | rear_track | workbench | door | 工班边台入口 | 供人员与手提器材，台车不走 | ["person_route"] | true / true |
| foyer_inquiry | foyer | public_entry | detail | 附楼入口 | 前厅与调查附楼之间的实际门槛 | [] | true / true |
| entry_waiting | public_entry | waiting | road | 附楼门厅路 | 进入等候区 | [] | true / true |
| waiting_buffer | waiting | quiet_buffer | door | 问询外门 | 等候区到隔声缓冲门厅的外门，不替代问询室自身两口的关闭 | [] | true / true |
| buffer_desk | quiet_buffer | desk | door | 问询内门 | 问询室北口，与南门联动；受 inquiry_door 的 state.setting 控制，closed 时不可通行 | ["inquiry_door"] | true / true |
| buffer_record_vest | quiet_buffer | record_vest | road | 资料前廊首段 | 无需穿过问询室也可送检 | [] | true / true |
| vest_records | record_vest | records | door | 资料间门 | 原片保管入口 | [] | true / true |
| desk_interior_hall | desk | interior_hall | door | 问询南门 | 问询室南口，与内门联动；受 inquiry_door 的 state.setting 控制，closed 时不可通行 | ["inquiry_door"] | true / true |
| hall_scale_prep | interior_hall | scale_prep | road | 送检内廊 | 抵达箱体准备台 | [] | true / true |
| prep_lab | scale_prep | lab | door | 双秤室门 | 准备台到两台独立秤 | [] | true / true |
| prep_vest | scale_prep | record_vest | road | 资料检验联廊 | 原片与称量区之间的正常步段 | [] | true / true |
| lab_vest | lab | record_vest | door | 检验侧门 | 双秤室的另一正常入口 | [] | true / true |
| hall_supply | interior_hall | supply | door | 耗材间门 | 检验辅助路线 | [] | true / true |
| supply_wash | supply | wash | door | 清洗间内门 | 耗材到清洗区 | [] | true / true |
| wash_lab | wash | lab | door | 清洗边门 | 检验室南侧服务入口 | [] | true / true |
| buffer_prep | quiet_buffer | scale_prep | road | 附楼中廊 | 问询门厅直通送检准备区 | [] | true / true |

```mermaid
flowchart LR
 subgraph theater["前台与观众层"]
 upper{{"上层台<br/>upper<br/>(0, 0)"}}
 front{{"观众席边<br/>front<br/>(2, 0)"}}
 side{{"侧台<br/>side<br/>(0, -1)"}}
 console{{"控制间<br/>console<br/>(1, -1)"}}
 rigging_room{{"吊具间<br/>rigging_room<br/>(0, -2)"}}
 service_gallery{{"控制服务廊<br/>service_gallery<br/>(1, -2)"}}
 control_entry{{"控制间门厅<br/>control_entry<br/>(2, -2)"}}
 wing_storage{{"侧翼道具间<br/>wing_storage<br/>(-1, -1)"}}
 sound_wall{{"控制隔墙<br/>sound_wall<br/>(2, -1)"}}
 backstage_wall{{"舞台西墙<br/>backstage_wall<br/>(-2, 0)"}}
 left_wing{{"左侧翼<br/>left_wing<br/>(-1, 0)"}}
 proscenium{{"台口前沿<br/>proscenium<br/>(1, 0)"}}
 dressing_room{{"化妆间<br/>dressing_room<br/>(-2, 1)"}}
 curtain_store{{"幕布间<br/>curtain_store<br/>(-1, 1)"}}
 front_aisle{{"前过道<br/>front_aisle<br/>(0, 1)"}}
 audience_exit{{"观众区门厅<br/>audience_exit<br/>(1, 1)"}}
 loading_balcony{{"内部备景台<br/>loading_balcony<br/>(-2, 2)"}}
 side_aisle{{"侧过道<br/>side_aisle<br/>(-1, 2)"}}
 foyer{{"剧院前厅<br/>foyer<br/>(0, 2)"}}
 end
 subgraph understage["台下工作层"]
 side_bottom{{"侧台楼梯下口<br/>side_bottom<br/>(0, -1)"}}
 crew_landing{{"工班通道<br/>crew_landing<br/>(1, -1)"}}
 control_landing{{"控制楼梯下口<br/>control_landing<br/>(2, -1)"}}
 lower{{"下层台<br/>lower<br/>(0, 0)"}}
 front_side_port{{"前台侧口收货位<br/>front_side_port<br/>(-1, 0)"}}
 side_track{{"侧送轨道段<br/>side_track<br/>(-1, 1)"}}
 lift_fence{{"升降井护栏<br/>lift_fence<br/>(1, 0)"}}
 control_steps{{"后廊梯前段<br/>control_steps<br/>(2, 0)"}}
 rear_track{{"后送轨道首段<br/>rear_track<br/>(0, 1)"}}
 rear_turn{{"后送轨道转角<br/>rear_turn<br/>(1, 1)"}}
 passage{{"后廊<br/>passage<br/>(2, 1)"}}
 workbench{{"工班边台<br/>workbench<br/>(0, 2)"}}
 prop_rack{{"固定景架<br/>prop_rack<br/>(1, 2)"}}
 rear_gate{{"后送门前段<br/>rear_gate<br/>(2, 2)"}}
 end
 subgraph inquiry["调查附楼"]
 public_entry{{"附楼门厅<br/>public_entry<br/>(0, -1)"}}
 waiting{{"等候区<br/>waiting<br/>(1, -1)"}}
 records{{"资料间<br/>records<br/>(2, -1)"}}
 desk{{"问询室<br/>desk<br/>(0, 0)"}}
 quiet_buffer{{"问询门厅<br/>quiet_buffer<br/>(1, 0)"}}
 record_vest{{"资料前廊<br/>record_vest<br/>(2, 0)"}}
 interior_hall{{"附楼内廊<br/>interior_hall<br/>(0, 1)"}}
 scale_prep{{"送检准备台<br/>scale_prep<br/>(1, 1)"}}
 lab{{"检验间<br/>lab<br/>(2, 1)"}}
 supply{{"检验耗材间<br/>supply<br/>(0, 2)"}}
 wash{{"清洗间<br/>wash<br/>(1, 2)"}}
 archive_wall{{"附楼外墙<br/>archive_wall<br/>(2, 2)"}}
 end
 upper ---|stairs| proscenium
 proscenium ---|stairs| front
 front ---|door| audience_exit
 audience_exit ---|road| foyer
 foyer ---|road| front_aisle
 front_aisle ---|road| proscenium
 front_aisle ---|stairs| upper
 foyer ---|road| side_aisle
 side_aisle ---|door| curtain_store
 curtain_store ---|door| left_wing
 upper ---|door| left_wing
 left_wing ---|road| side
 left_wing ---|door| wing_storage
 wing_storage ---|door| rigging_room
 rigging_room ---|door| service_gallery
 side ---|road| service_gallery
 service_gallery ---|road| control_entry
 control_entry ---|door| console
 curtain_store ---|door| dressing_room
 curtain_store ---|door| loading_balcony
 side_aisle ---|road| loading_balcony
 side ---|detail| side_bottom
 side_bottom ---|door| lower
 lower ---|lift| upper
 side_bottom ---|road| crew_landing
 crew_landing ---|road| control_landing
 control_entry ---|detail| control_landing
 control_landing ---|stairs| control_steps
 control_steps ---|road| passage
 lower ---|road| rear_track
 rear_track ---|road| rear_turn
 rear_turn ---|road| passage
 passage ---|road| rear_gate
 rear_track ---|road| side_track
 side_track ---|road| front_side_port
 side_bottom ---|door| front_side_port
 rear_track ---|door| workbench
 foyer ---|detail| public_entry
 public_entry ---|road| waiting
 waiting ---|door| quiet_buffer
 quiet_buffer ---|door| desk
 quiet_buffer ---|road| record_vest
 record_vest ---|door| records
 desk ---|door| interior_hall
 interior_hall ---|road| scale_prep
 scale_prep ---|door| lab
 scale_prep ---|road| record_vest
 lab ---|door| record_vest
 interior_hall ---|door| supply
 supply ---|door| wash
 wash ---|door| lab
 quiet_buffer ---|road| scale_prep
```


地图控制与视线：`front_inquiry_door` 是观众席边两口的联动隔声门组，控制 `proscenium_front`、`front_exit`；`inquiry_door` 是问询室两口的联动隔声门组，控制 `buffer_desk`、`desk_interior_hall`。两件门组固定在各自取证区，其 `state.setting` 是统一开闭状态：只有 `open` 且道路本身可进入才允许经过，`closed` 时同时隔声并禁止两口通行；不在 Connection 再存一份独立开闭状态。询问完成后先开门，才可离场；观众席边在后续实验中也须开门恢复正面视线。

后滚台共用 `lower → rear_track`，前台方向续接 `side_track → front_side_port`，后廊方向续接 `rear_turn → passage → rear_gate`，第四轮再接货梯与库区。两条水平分支均有人员安全带，台车只能沿所属水平轨道行驶，不能借人员楼梯或垂直升降口抄近路。控制间双联启动按选择器档位驱动后线，同时驱动独立前升降线；检修独立点动分别控制已有线路，不等于启动双联，也不以选择器试转代替实际箱车位移。第三轮和第六轮观察均使用后廊支线。`front` 开门时能看到上层箱体正面，亮纱幕遮住台下后滚台；`lower` 的后沿观察位置可分辨前承载位上升和后车离开，不意味着能透视货梯或库房。

## Round 2

一级区块、二级地块、Connection：本轮无新增。
```mermaid
flowchart LR
 subgraph inquiry["调查附楼（既有）"]
 L{{"检验间（既有）<br/>lab<br/>(2, 1)"}}
 V{{"资料前廊（既有）<br/>record_vest<br/>(2, 0)"}}
 R{{"资料间（既有）<br/>records<br/>(2, -1)"}}
 end
 L ---|door| V
 V ---|door| R
```

## Round 3

一级区块、二级地块、Connection：本轮无新增。
```mermaid
flowchart LR
 subgraph theater["前台与观众层（既有）"]
 U{{"上层台（既有）<br/>upper<br/>(0, 0)"}}
 end
 subgraph understage["台下工作层（既有）"]
 L{{"下层台（既有）<br/>lower<br/>(0, 0)"}}
 T{{"后送轨道首段（既有）<br/>rear_track<br/>(0, 1)"}}
 R{{"后送轨道转角（既有）<br/>rear_turn<br/>(1, 1)"}}
 P{{"后廊（既有）<br/>passage<br/>(2, 1)"}}
 end
 L ---|lift| U
 L ---|road| T
 T ---|road| R
 R ---|road| P
```

## Round 4

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| scenery | double_stage | 旧景片保管区 | 货梯汇合口、直线转运廊与有实体边界的库区，格边长1.6米 | 1.6 | null | freight_entry、freight、store_entry、store、maintenance_landing、freight_wall、rack_lane、east_stack、packing、fire_wall、rack_south、outer_wall |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| freight_entry | scenery | 货梯入口段 | 后送门外的第一段轨道 | (0, 0) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| freight | scenery | 货梯间 | 货物与检修人员路线在此汇合，后部机覆盖汇合口及直线库门 | (1, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| store_entry | scenery | 景片转运廊 | 货梯间和库门之间的直线道路，库门与取证台沿线可见 | (2, 0) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| store | scenery | 旧景片库 | 十七号红箱位于正对转运廊的门内取证台 | (3, 0) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| maintenance_landing | scenery | 检修通道落脚处 | 工班边台来的人员通道，进入库房仍须通过货梯间 | (0, 1) | corridor | ["person_route"] | true / true | Assets/terrain/Myth/corridor.json |
| freight_wall | scenery | 货梯侧隔墙 | 阻止检修人员绕过摄录汇合口进入库区 | (1, 1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| rack_lane | scenery | 景架通道 | 库房一侧的完整架间道路，入口仍在转运廊之后 | (2, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| east_stack | scenery | 东侧景片位 | 库内存放景片的作业地板，没有外门 | (3, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| packing | scenery | 检修休息位 | 检修通道旁铺装空间，不连接库内景架通道 | (0, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| fire_wall | scenery | 防火隔墙 | 检修休息位与景片架间的完整隔墙 | (1, 2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| rack_south | scenery | 南侧景架位 | 景架通道末端的作业位置 | (2, 2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| outer_wall | scenery | 库区外墙 | 后侧无外来通路，不能从此补放证据 | (3, 2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| rear_gate_freight_entry | rear_gate | freight_entry | detail | 后廊货梯门 | 本轮开放的后送门槛，只接入货梯入口段 | ["rear_track"] | true / true |
| freight_entry_center | freight_entry | freight | road | 货梯入场段 | 后送线进入受监看汇合口 | ["rear_track"] | true / true |
| freight_store_entry | freight | store_entry | road | 景片转运首段 | 直线通廊的第一路段 | ["rear_track"] | true / true |
| store_entry_room | store_entry | store | road | 景片转运末段 | 经库门抵达取证台，不能跳过廊道 | ["rear_track"] | true / true |
| workbench_maintenance | workbench | maintenance_landing | detail | 人员检修通道 | 仅人员及手提器材可以经过，台车不得通行 | ["person_route"] | true / true |
| maintenance_freight | maintenance_landing | freight | stairs | 货梯检修梯 | 检修人员抵达同一摄录汇合口 | ["person_route"] | true / true |
| maintenance_packing | maintenance_landing | packing | door | 检修休息位门 | 死端辅助空间，无进入库区的暗门 | [] | true / true |
| entry_rack_lane | store_entry | rack_lane | door | 架间侧门 | 通过货梯汇合口后才可使用的库内支路 | [] | true / true |
| store_east_stack | store | east_stack | door | 库内东门 | 取证台通往东景片位 | [] | true / true |
| rack_east | rack_lane | east_stack | road | 景架横道 | 库内替代路线 | [] | true / true |
| rack_south_lane | rack_lane | rack_south | road | 景架末段 | 库内南侧作业路段 | [] | true / true |
| east_south_stack | east_stack | rack_south | road | 景架南转角 | 不通外墙的库内环路 | [] | true / true |

```mermaid
flowchart LR
 subgraph understage["台下工作层（既有）"]
 P{{"后送门前段（既有）<br/>rear_gate<br/>(2, 2)"}}
 L{{"工班边台（既有）<br/>workbench<br/>(0, 2)"}}
 end
 subgraph scenery["旧景片保管区"]
 E{{"货梯入口段<br/>freight_entry<br/>(0, 0)"}}
 F{{"货梯间<br/>freight<br/>(1, 0)"}}
 V{{"景片转运廊<br/>store_entry<br/>(2, 0)"}}
 S{{"旧景片库<br/>store<br/>(3, 0)"}}
 M{{"检修通道落脚处<br/>maintenance_landing<br/>(0, 1)"}}
 W{{"货梯侧隔墙<br/>freight_wall<br/>(1, 1)"}}
 R{{"景架通道<br/>rack_lane<br/>(2, 1)"}}
 X{{"东侧景片位<br/>east_stack<br/>(3, 1)"}}
 K{{"检修休息位<br/>packing<br/>(0, 2)"}}
 B{{"防火隔墙<br/>fire_wall<br/>(1, 2)"}}
 N{{"南侧景架位<br/>rack_south<br/>(2, 2)"}}
 O{{"库区外墙<br/>outer_wall<br/>(3, 2)"}}
 end
 P ---|detail| E
 E ---|road| F
 F ---|road| V
 V ---|road| S
 L ---|detail| M
 M ---|stairs| F
 M ---|door| K
 V ---|door| R
 S ---|door| X
 R ---|road| X
 R ---|road| N
 X ---|road| N
```

## Round 5

一级区块、二级地块、Connection：本轮无新增。
```mermaid
flowchart LR
 subgraph theater["前台与观众层（既有）"]
 C{{"控制间（既有）<br/>console<br/>(1, -1)"}}
 E{{"控制间门厅（既有）<br/>control_entry<br/>(2, -2)"}}
 end
 subgraph understage["台下工作层（既有）"]
 L{{"控制楼梯下口（既有）<br/>control_landing<br/>(2, -1)"}}
 T{{"后廊梯前段（既有）<br/>control_steps<br/>(2, 0)"}}
 P{{"后廊（既有）<br/>passage<br/>(2, 1)"}}
 end
 C ---|door| E
 E ---|detail| L
 L ---|stairs| T
 T ---|road| P
```

## Round 6

一级区块、二级地块、Connection：本轮无新增。
```mermaid
flowchart LR
 subgraph theater["前台与观众层（既有）"]
 U{{"上层台（既有）<br/>upper<br/>(0, 0)"}}
 end
 subgraph understage["台下工作层（既有）"]
 L{{"下层台（既有）<br/>lower<br/>(0, 0)"}}
 T{{"后送轨道首段（既有）<br/>rear_track<br/>(0, 1)"}}
 R{{"后送轨道转角（既有）<br/>rear_turn<br/>(1, 1)"}}
 P{{"后廊（既有）<br/>passage<br/>(2, 1)"}}
 G{{"后送门前段（既有）<br/>rear_gate<br/>(2, 2)"}}
 end
 subgraph scenery["旧景片保管区（既有）"]
 E{{"货梯入口段（既有）<br/>freight_entry<br/>(0, 0)"}}
 F{{"货梯间（既有）<br/>freight<br/>(1, 0)"}}
 V{{"景片转运廊（既有）<br/>store_entry<br/>(2, 0)"}}
 S{{"旧景片库（既有）<br/>store<br/>(3, 0)"}}
 end
 L ---|lift| U
 L ---|road| T
 T ---|road| R
 R ---|road| P
 P ---|road| G
 G ---|detail| E
 E ---|road| F
 F ---|road| V
 V ---|road| S
```
