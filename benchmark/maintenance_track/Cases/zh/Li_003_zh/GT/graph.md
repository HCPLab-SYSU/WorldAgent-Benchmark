# Li_003：Graph 拆解

- Graph 根：`tunnel_rescue_graph`；名称：隧线塌方救援地图；说明：隧线救援完整有限地区；`asset_path`：`null`
- Initial Graph：三个难度均只含 Graph 根

## Round 1

首轮公开完整地图，后续只依据实际施工/设施状态改变条件通行，不随剧情凭空生成道路。两面由既有绕行侧洞到各自后方；塌体中的人员通道与细小补给探孔是两个独立条件。被困空腔初有两名工人，连接不开放不影响其初始位置。井筒上/中/下段仅罐笼可移动，地面不能步行绕到地下；井底横洞与上部平台不直连。所有条件均由对应公开Item状态核验；条件对象尚未可用视为条件未满足。永久工程段提前可见只代表地理位置，不代表已完成施工。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `portal_camp` | `tunnel_rescue_graph` | 洞口营区 | 包含营区、山坡观测、出山公路与医院边界的完整洞外地区 | `1` | `null` | `portal_gate`、`guard_post`、`muster_yard`、`register_shed`、`vent_pad`、`pipe_yard`、`grout_shed`、`camp_tent`、`power_skid`、`access_road`、`sump_well`、`layby_nook`、`first_aid_room`、`ambulance_bay`、`decon_mat`、`assess_office`、`archive_cabinet`、`tool_return_shed`、`observation_post`、`camp_crossway`、`camp_east_lane`、`assess_lane`、`medical_lane`、`outroad_near`、`outroad_far`、`hospital_gate`、`spoil_yard` |
| `face_one` | `tunnel_rescue_graph` | 一号塌体工作面 | 一号支洞、塌体边界和被困空腔 | `1` | `null` | `adit_track`、`breast_one`、`muck_heap_one`、`lining_bench`、`breakthrough_point`、`final_lining_seg`、`face_one_entry`、`trapped_pocket`、`one_wall` |
| `face_two` | `tunnel_rescue_graph` | 二号塌体工作面 | 经既有绕行侧洞抵达的另一侧作业段 | `1` | `null` | `adit_bend`、`breast_two`、`muck_heap_two`、`steel_rack`、`upper_bench`、`invert_arc`、`face_two_entry`、`two_wall` |
| `shaft_vent` | `tunnel_rescue_graph` | 竖井通风区 | 上部地面设施、专用升降井筒与下部地下联络道 | `1` | `null` | `shaft_collar`、`cage_landing`、`winch_house`、`vent_bore`、`shaft_bottom`、`stretcher_lane`、`relief_gallery`、`vent_silencer`、`shaft_mid`、`cage_lower_landing`、`shaft_bottom_exit` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `portal_gate` | `portal_camp` | 洞口 | 隧道洞口与进洞卡口 | `(0, 0)` | `mountain` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `guard_post` | `portal_camp` | 警戒哨 | 洞口警戒哨与拒马位 | `(1, 0)` | `mountain` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `muster_yard` | `portal_camp` | 集结场 | 救援队伍集结与指挥场地 | `(2, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `register_shed` | `portal_camp` | 登记棚 | 进出洞登记册所在的棚屋 | `(2, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `vent_pad` | `portal_camp` | 通风机位 | 通风机组吊装就位的机位 | `(1, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `pipe_yard` | `portal_camp` | 管棚料场 | 管棚堆放的料场 | `(0, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `grout_shed` | `portal_camp` | 注浆料棚 | 注浆料袋存放的料棚 | `(0, 1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `camp_tent` | `portal_camp` | 救援帐篷 | 救援帐篷与急救棚 | `(2, 1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `power_skid` | `portal_camp` | 电源滑台 | 洞内供电的电源滑台 | `(3, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `access_road` | `portal_camp` | 进山便道 | 通向洞口的进山便道 | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `adit_track` | `face_one` | 洞内轨道段 | 通向一号面的洞内轨道段 | `(0, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `breast_one` | `face_one` | 一号塌体面 | 一号面塌体边界，贯通前只能在边界施工 | `(2, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `muck_heap_one` | `face_one` | 一号渣场 | 一号面渣土堆场 | `(1, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `adit_bend` | `face_two` | 洞内弯道段 | 通向二号面的洞内弯道段 | `(0, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `breast_two` | `face_two` | 二号塌体面 | 二号面边界，由既有绕行侧洞可抵达其后方 | `(2, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `muck_heap_two` | `face_two` | 二号渣场 | 二号面渣土堆场 | `(1, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `sump_well` | `portal_camp` | 集水井 | 营区集水井水面，不是步行捷径 | `(4, -2)` | `camp` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `layby_nook` | `portal_camp` | 洞内避车洞 | 营区东端避车洞室，不与洞内跨空直连 | `(4, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `shaft_collar` | `shaft_vent` | 井口 | 竖井井口 | `(0, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `cage_landing` | `shaft_vent` | 罐笼平台 | 罐笼停靠与装卸平台 | `(1, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `winch_house` | `shaft_vent` | 卷扬房 | 卷扬机机房 | `(0, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `vent_bore` | `shaft_vent` | 通风钻孔 | 竖井通风钻孔口 | `(1, -1)` | `mountain` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `shaft_bottom` | `shaft_vent` | 井底联络道 | 井底联络道；提升时不得有非随笼作业人员进入或滞留 | `(4, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `lining_bench` | `face_one` | 支护台车位 | 一号面支护台车立架位 | `(2, -1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `steel_rack` | `face_two` | 钢拱架堆位 | 二号面钢拱架堆放位 | `(2, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `first_aid_room` | `portal_camp` | 急救室 | 收治伤员的急救室 | `(3, -2)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/clinic.json` |
| `breakthrough_point` | `face_one` | 贯通点 | 封堵体中汇合点，仅当人员通道实际贯通才可到达 | `(3, -1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `upper_bench` | `face_two` | 上台阶作业面 | 二号面上台阶掘进面 | `(3, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `stretcher_lane` | `shaft_vent` | 担架通道 | 地下横洞接井底的担架通道，不是井口捷径 | `(5, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `relief_gallery` | `shaft_vent` | 救援横洞 | 地下既有救援横洞，接二号支洞后方和井底 | `(5, -1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `ambulance_bay` | `portal_camp` | 救护车泊位 | 救护车停靠泊位 | `(4, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `decon_mat` | `portal_camp` | 洗消垫 | 升井人员洗消垫位 | `(4, -1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `final_lining_seg` | `face_one` | 二次衬砌段 | 既有需二次衬砌的洞段，并不预先代表施工完成 | `(3, -2)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `invert_arc` | `face_two` | 仰拱段 | 二号面侧仰拱段 | `(3, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `vent_silencer` | `shaft_vent` | 消声器座 | 通风钻孔口的消声器座 | `(2, -1)` | `mountain` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `assess_office` | `portal_camp` | 评估办公棚 | 复工评估组办公棚 | `(3, 2)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `archive_cabinet` | `portal_camp` | 资料柜棚 | 案例资料与报告柜棚 | `(-1, 1)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `tool_return_shed` | `portal_camp` | 器材回库棚 | 救援器材回库的棚屋 | `(5, 0)` | `camp` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `observation_post` | `portal_camp` | 洞口上方观测位 | 由机位旁山坡短道到达的次生塌方观测平台 | `(1, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `camp_crossway` | `portal_camp` | 营区南横道 | 连接料棚与急救棚的普通营道 | `(1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `camp_east_lane` | `portal_camp` | 营区东道 | 救援营地与办公区之间的普通道路 | `(3, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `assess_lane` | `portal_camp` | 办公棚前道 | 帐篷外的连续办公区道路 | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `medical_lane` | `portal_camp` | 急救室门前道 | 电源滑台、洗消点和急救室之间的道路 | `(3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `outroad_near` | `portal_camp` | 出山公路近段 | 连接营区和山外医院的真实公路段 | `(-2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `outroad_far` | `portal_camp` | 出山公路远段 | 通往医院接收口的真实公路段 | `(-3, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `hospital_gate` | `portal_camp` | 医院接收口 | 本案例地理边界的送医接收端 | `(-4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `spoil_yard` | `portal_camp` | 洞外弃渣区 | 洞外二十车容量弃渣场 | `(-2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `face_one_entry` | `face_one` | 一号支洞进场段 | 一号轨道段与塌体面间连续作业通道 | `(1, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `face_two_entry` | `face_two` | 二号支洞进场段 | 二号弯道与塌体面间连续作业通道 | `(1, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `trapped_pocket` | `face_one` | 被困空腔 | 两名工人初始被困的位置。钻孔仅能送小补给，人员须等正常通道贯通 | `(3, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `one_wall` | `face_one` | 一号面侧岩壁 | 不可穿过的岩壁边界 | `(2, 1)` | `tunnel` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `two_wall` | `face_two` | 二号面上侧岩壁 | 不可穿过的岩壁边界 | `(2, -1)` | `tunnel` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `shaft_mid` | `shaft_vent` | 井筒中段 | 竖向提升轨段，只允许提升中的罐笼通过，不可人员裸走 | `(2, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `cage_lower_landing` | `shaft_vent` | 井底罐笼下平台 | 罐笼装卸平台；只在罐笼停妥时载入卸出 | `(3, 0)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `shaft_bottom_exit` | `shaft_vent` | 井底候笼避让位 | 独立于联络道的候笼空间；未轮到的乙组在此等待 | `(4, 1)` | `tunnel` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `access_road__portal_gate` | `access_road` | `portal_gate` | `path` | 进山便道至洞口 | 洞外进山便道到洞口 | `[]` | `true / true` |
| `portal_gate__guard_post` | `portal_gate` | `guard_post` | `path` | 洞口至警戒哨 | 洞外警戒哨旁通道 | `[]` | `true / true` |
| `guard_post__muster_yard` | `guard_post` | `muster_yard` | `path` | 警戒哨至集结场 | 营区集结道路 | `[]` | `true / true` |
| `muster_yard__register_shed` | `muster_yard` | `register_shed` | `path` | 集结场至登记棚 | 登记棚入口 | `[]` | `true / true` |
| `muster_yard__camp_tent` | `muster_yard` | `camp_tent` | `path` | 集结场至救援帐篷 | 急救棚与集结场 | `[]` | `true / true` |
| `muster_yard__power_skid` | `muster_yard` | `power_skid` | `path` | 集结场至电源滑台 | 电源台道路 | `[]` | `true / true` |
| `portal_gate__pipe_yard` | `portal_gate` | `pipe_yard` | `path` | 洞口至管棚料场 | 料场洞外通路 | `[]` | `true / true` |
| `portal_gate__vent_pad` | `portal_gate` | `vent_pad` | `path` | 洞口至通风机位 | 通风机位通道 | `[]` | `true / true` |
| `portal_gate__grout_shed` | `portal_gate` | `grout_shed` | `path` | 洞口至注浆料棚 | 注浆棚洞外通路 | `[]` | `true / true` |
| `grout_shed__camp_crossway` | `grout_shed` | `camp_crossway` | `path` | 注浆料棚至营区南横道 | 营区横向道路 | `[]` | `true / true` |
| `camp_crossway__camp_tent` | `camp_crossway` | `camp_tent` | `path` | 营区南横道至救援帐篷 | 横道接急救棚 | `[]` | `true / true` |
| `vent_pad__observation_post` | `vent_pad` | `observation_post` | `path` | 通风机位至洞口上方观测位 | 上坡观测短道 | `[]` | `true / true` |
| `vent_pad__register_shed` | `vent_pad` | `register_shed` | `path` | 通风机位至登记棚 | 机位北侧营道 | `[]` | `true / true` |
| `register_shed__medical_lane` | `register_shed` | `medical_lane` | `path` | 登记棚至急救室门前道 | 连续北营道 | `[]` | `true / true` |
| `power_skid__medical_lane` | `power_skid` | `medical_lane` | `path` | 电源滑台至急救室门前道 | 电源台北侧道路 | `[]` | `true / true` |
| `medical_lane__first_aid_room` | `medical_lane` | `first_aid_room` | `path` | 急救室门前道至急救室 | 急救室入口 | `[]` | `true / true` |
| `medical_lane__decon_mat` | `medical_lane` | `decon_mat` | `path` | 急救室门前道至洗消垫 | 洗消道口；路障清除前仅清障员可到路障旁，伤员转运不得通过 | `[]` | `true / true` |
| `power_skid__ambulance_bay` | `power_skid` | `ambulance_bay` | `path` | 电源滑台至救护车泊位 | 救护车泊位通道 | `[]` | `true / true` |
| `ambulance_bay__decon_mat` | `ambulance_bay` | `decon_mat` | `path` | 救护车泊位至洗消垫 | 泊位北侧洗消垫通道 | `[]` | `true / true` |
| `ambulance_bay__tool_return_shed` | `ambulance_bay` | `tool_return_shed` | `path` | 救护车泊位至器材回库棚 | 回库棚道路 | `[]` | `true / true` |
| `power_skid__camp_east_lane` | `power_skid` | `camp_east_lane` | `path` | 电源滑台至营区东道 | 营区东道 | `[]` | `true / true` |
| `camp_tent__camp_east_lane` | `camp_tent` | `camp_east_lane` | `path` | 救援帐篷至营区东道 | 急救棚外连续道路 | `[]` | `true / true` |
| `camp_tent__assess_lane` | `camp_tent` | `assess_lane` | `path` | 救援帐篷至办公棚前道 | 办公区入口 | `[]` | `true / true` |
| `assess_lane__assess_office` | `assess_lane` | `assess_office` | `path` | 办公棚前道至评估办公棚 | 办公棚前道 | `[]` | `true / true` |
| `camp_east_lane__assess_office` | `camp_east_lane` | `assess_office` | `path` | 营区东道至评估办公棚 | 办公棚东侧通道 | `[]` | `true / true` |
| `camp_east_lane__layby_nook` | `camp_east_lane` | `layby_nook` | `path` | 营区东道至洞内避车洞 | 普通避车洞室支路 | `[]` | `true / true` |
| `grout_shed__archive_cabinet` | `grout_shed` | `archive_cabinet` | `path` | 注浆料棚至资料柜棚 | 资料柜棚短道 | `[]` | `true / true` |
| `archive_cabinet__access_road` | `archive_cabinet` | `access_road` | `path` | 资料柜棚至进山便道 | 资料棚外环营道 | `[]` | `true / true` |
| `access_road__outroad_near` | `access_road` | `outroad_near` | `path` | 进山便道至出山公路近段 | 出山公路近段 | `[]` | `true / true` |
| `outroad_near__outroad_far` | `outroad_near` | `outroad_far` | `path` | 出山公路近段至出山公路远段 | 出山公路连续段 | `[]` | `true / true` |
| `outroad_far__hospital_gate` | `outroad_far` | `hospital_gate` | `path` | 出山公路远段至医院接收口 | 公路医院接收端 | `[]` | `true / true` |
| `outroad_near__spoil_yard` | `outroad_near` | `spoil_yard` | `path` | 出山公路近段至洞外弃渣区 | 道路边弃渣场支路 | `[]` | `true / true` |
| `portal_gate__adit_track` | `portal_gate` | `adit_track` | `path` | 洞口至洞内轨道段 | 相邻区界洞口门道；警戒时仅已点名救援及明确豁免的湿钻接风人员可进入 | `[]` | `true / true` |
| `adit_track__face_one_entry` | `adit_track` | `face_one_entry` | `path` | 洞内轨道段至一号支洞进场段 | 一号支洞连续进场道 | `[]` | `true / true` |
| `face_one_entry__breast_one` | `face_one_entry` | `breast_one` | `path` | 一号支洞进场段至一号塌体面 | 一号面前工作段 | `[]` | `true / true` |
| `face_one_entry__muck_heap_one` | `face_one_entry` | `muck_heap_one` | `path` | 一号支洞进场段至一号渣场 | 支洞后方一号渣场岔道 | `[]` | `true / true` |
| `breast_one__lining_bench` | `breast_one` | `lining_bench` | `path` | 一号塌体面至支护台车位 | 台车支护位短道 | `[]` | `true / true` |
| `breast_one__breakthrough_point` | `breast_one` | `breakthrough_point` | `path` | 一号塌体面至贯通点 | 人员通道实际贯通之前不可通过，施工只在前端边界实施 | `[]` | `true / true` |
| `breakthrough_point__trapped_pocket` | `breakthrough_point` | `trapped_pocket` | `path` | 贯通点至被困空腔 | 人员通道贯通后可到被困空腔 | `[]` | `true / true` |
| `breakthrough_point__final_lining_seg` | `breakthrough_point` | `final_lining_seg` | `path` | 贯通点至二次衬砌段 | 贯通后的衬砌段 | `[]` | `true / true` |
| `adit_track__adit_bend` | `adit_track` | `adit_bend` | `path` | 洞内轨道段至洞内弯道段 | 相邻区界的既有绕行侧洞，只连两工作面的后方，不进入被困空腔 | `[]` | `true / true` |
| `adit_bend__face_two_entry` | `adit_bend` | `face_two_entry` | `path` | 洞内弯道段至二号支洞进场段 | 二号支洞连续进场道 | `[]` | `true / true` |
| `face_two_entry__breast_two` | `face_two_entry` | `breast_two` | `path` | 二号支洞进场段至二号塌体面 | 二号面前工作段 | `[]` | `true / true` |
| `face_two_entry__muck_heap_two` | `face_two_entry` | `muck_heap_two` | `path` | 二号支洞进场段至二号渣场 | 支洞后方二号渣场岔道 | `[]` | `true / true` |
| `breast_two__steel_rack` | `breast_two` | `steel_rack` | `path` | 二号塌体面至钢拱架堆位 | 钢架侧支路 | `[]` | `true / true` |
| `breast_two__upper_bench` | `breast_two` | `upper_bench` | `path` | 二号塌体面至上台阶作业面 | 二号上台阶边界段 | `[]` | `true / true` |
| `upper_bench__breakthrough_point` | `upper_bench` | `breakthrough_point` | `path` | 上台阶作业面至贯通点 | 两侧相邻塌体边界；仅人员通道实际贯通后开放 | `[]` | `true / true` |
| `upper_bench__invert_arc` | `upper_bench` | `invert_arc` | `path` | 上台阶作业面至仰拱段 | 二号仰拱段 | `[]` | `true / true` |
| `adit_bend__relief_gallery` | `adit_bend` | `relief_gallery` | `path` | 洞内弯道段至救援横洞 | 相邻地下区界：既有二号后方支洞连救援横洞 | `[]` | `true / true` |
| `relief_gallery__stretcher_lane` | `relief_gallery` | `stretcher_lane` | `path` | 救援横洞至担架通道 | 地下横洞到担架通道 | `[]` | `true / true` |
| `stretcher_lane__shaft_bottom` | `stretcher_lane` | `shaft_bottom` | `path` | 担架通道至井底联络道 | 井底担架运送路 | `[]` | `true / true` |
| `shaft_bottom__shaft_bottom_exit` | `shaft_bottom` | `shaft_bottom_exit` | `path` | 井底联络道至井底候笼避让位 | 井底旁避让位入口，避让位不属于联络道 | `[]` | `true / true` |
| `shaft_bottom__cage_lower_landing` | `shaft_bottom` | `cage_lower_landing` | `path` | 井底联络道至井底罐笼下平台 | 下平台装卸入口；提升中只有随笼队伍和本链器材可使用 | `[]` | `true / true` |
| `guard_post__shaft_collar` | `guard_post` | `shaft_collar` | `path` | 警戒哨至井口 | 洞外相邻区界通向井口；警戒未撤只限救援任务 | `[]` | `true / true` |
| `shaft_collar__cage_landing` | `shaft_collar` | `cage_landing` | `path` | 井口至罐笼平台 | 地面井口到上平台 | `[]` | `true / true` |
| `shaft_collar__winch_house` | `shaft_collar` | `winch_house` | `path` | 井口至卷扬房 | 卷扬房入口 | `[]` | `true / true` |
| `cage_landing__vent_bore` | `cage_landing` | `vent_bore` | `path` | 罐笼平台至通风钻孔 | 地面通风孔旁道路 | `[]` | `true / true` |
| `vent_bore__vent_silencer` | `vent_bore` | `vent_silencer` | `path` | 通风钻孔至消声器座 | 地面消声器位支路 | `[]` | `true / true` |
| `shaft_collar__decon_mat` | `shaft_collar` | `decon_mat` | `path` | 井口至洗消垫 | 相邻地面区界：井口返营经洗消道口，伤员转运要求清障完成 | `[]` | `true / true` |
| `breast_one__trapped_pocket` | `breast_one` | `trapped_pocket` | `path` | 一号塌体面至被困空腔 | 仅探孔贯通后的小补给投送接口；禁止人员、担架、机械由细孔穿过 | `["small_supply_only"]` | `true / true` |
| `cage_landing__shaft_mid` | `cage_landing` | `shaft_mid` | `path` | 罐笼平台至井筒中段 | 井筒上段，仅提升中的罐笼可移动；人和器材必须是笼内后代 | `["cage_only"]` | `true / true` |
| `shaft_mid__cage_lower_landing` | `shaft_mid` | `cage_lower_landing` | `path` | 井筒中段至井底罐笼下平台 | 井筒下段，仅提升中的罐笼可移动；人和器材必须是笼内后代 | `["cage_only"]` | `true / true` |

```mermaid
flowchart LR
  subgraph portal_camp["洞口营区"]
    G_portal_gate["洞口<br/>portal_gate<br/>(0, 0)"]
    G_guard_post["警戒哨<br/>guard_post<br/>(1, 0)"]
    G_muster_yard["集结场<br/>muster_yard<br/>(2, 0)"]
    G_register_shed["登记棚<br/>register_shed<br/>(2, -1)"]
    G_vent_pad["通风机位<br/>vent_pad<br/>(1, -1)"]
    G_pipe_yard["管棚料场<br/>pipe_yard<br/>(0, -1)"]
    G_grout_shed["注浆料棚<br/>grout_shed<br/>(0, 1)"]
    G_camp_tent["救援帐篷<br/>camp_tent<br/>(2, 1)"]
    G_power_skid["电源滑台<br/>power_skid<br/>(3, 0)"]
    G_access_road["进山便道<br/>access_road<br/>(-1, 0)"]
    G_sump_well["集水井<br/>sump_well<br/>(4, -2)"]
    G_layby_nook["洞内避车洞<br/>layby_nook<br/>(4, 1)"]
    G_first_aid_room["急救室<br/>first_aid_room<br/>(3, -2)"]
    G_ambulance_bay["救护车泊位<br/>ambulance_bay<br/>(4, 0)"]
    G_decon_mat["洗消垫<br/>decon_mat<br/>(4, -1)"]
    G_assess_office["评估办公棚<br/>assess_office<br/>(3, 2)"]
    G_archive_cabinet["资料柜棚<br/>archive_cabinet<br/>(-1, 1)"]
    G_tool_return_shed["器材回库棚<br/>tool_return_shed<br/>(5, 0)"]
    G_observation_post["洞口上方观测位<br/>observation_post<br/>(1, -2)"]
    G_camp_crossway["营区南横道<br/>camp_crossway<br/>(1, 1)"]
    G_camp_east_lane["营区东道<br/>camp_east_lane<br/>(3, 1)"]
    G_assess_lane["办公棚前道<br/>assess_lane<br/>(2, 2)"]
    G_medical_lane["急救室门前道<br/>medical_lane<br/>(3, -1)"]
    G_outroad_near["出山公路近段<br/>outroad_near<br/>(-2, 0)"]
    G_outroad_far["出山公路远段<br/>outroad_far<br/>(-3, 0)"]
    G_hospital_gate["医院接收口<br/>hospital_gate<br/>(-4, 0)"]
    G_spoil_yard["洞外弃渣区<br/>spoil_yard<br/>(-2, 1)"]
  end
  subgraph face_one["一号塌体工作面"]
    G_adit_track["洞内轨道段<br/>adit_track<br/>(0, 0)"]
    G_breast_one["一号塌体面<br/>breast_one<br/>(2, 0)"]
    G_muck_heap_one["一号渣场<br/>muck_heap_one<br/>(1, 1)"]
    G_lining_bench["支护台车位<br/>lining_bench<br/>(2, -1)"]
    G_breakthrough_point["贯通点<br/>breakthrough_point<br/>(3, -1)"]
    G_final_lining_seg["二次衬砌段<br/>final_lining_seg<br/>(3, -2)"]
    G_face_one_entry["一号支洞进场段<br/>face_one_entry<br/>(1, 0)"]
    G_trapped_pocket["被困空腔<br/>trapped_pocket<br/>(3, 0)"]
    G_one_wall["一号面侧岩壁<br/>one_wall<br/>(2, 1)"]
  end
  subgraph face_two["二号塌体工作面"]
    G_adit_bend["洞内弯道段<br/>adit_bend<br/>(0, 0)"]
    G_breast_two["二号塌体面<br/>breast_two<br/>(2, 0)"]
    G_muck_heap_two["二号渣场<br/>muck_heap_two<br/>(1, 1)"]
    G_steel_rack["钢拱架堆位<br/>steel_rack<br/>(2, 1)"]
    G_upper_bench["上台阶作业面<br/>upper_bench<br/>(3, 0)"]
    G_invert_arc["仰拱段<br/>invert_arc<br/>(3, 1)"]
    G_face_two_entry["二号支洞进场段<br/>face_two_entry<br/>(1, 0)"]
    G_two_wall["二号面上侧岩壁<br/>two_wall<br/>(2, -1)"]
  end
  subgraph shaft_vent["竖井通风区"]
    G_shaft_collar["井口<br/>shaft_collar<br/>(0, 0)"]
    G_cage_landing["罐笼平台<br/>cage_landing<br/>(1, 0)"]
    G_winch_house["卷扬房<br/>winch_house<br/>(0, -1)"]
    G_vent_bore["通风钻孔<br/>vent_bore<br/>(1, -1)"]
    G_shaft_bottom["井底联络道<br/>shaft_bottom<br/>(4, 0)"]
    G_stretcher_lane["担架通道<br/>stretcher_lane<br/>(5, 0)"]
    G_relief_gallery["救援横洞<br/>relief_gallery<br/>(5, -1)"]
    G_vent_silencer["消声器座<br/>vent_silencer<br/>(2, -1)"]
    G_shaft_mid["井筒中段<br/>shaft_mid<br/>(2, 0)"]
    G_cage_lower_landing["井底罐笼下平台<br/>cage_lower_landing<br/>(3, 0)"]
    G_shaft_bottom_exit["井底候笼避让位<br/>shaft_bottom_exit<br/>(4, 1)"]
  end
  G_access_road --- G_portal_gate
  G_portal_gate --- G_guard_post
  G_guard_post --- G_muster_yard
  G_muster_yard --- G_register_shed
  G_muster_yard --- G_camp_tent
  G_muster_yard --- G_power_skid
  G_portal_gate --- G_pipe_yard
  G_portal_gate --- G_vent_pad
  G_portal_gate --- G_grout_shed
  G_grout_shed --- G_camp_crossway
  G_camp_crossway --- G_camp_tent
  G_vent_pad --- G_observation_post
  G_vent_pad --- G_register_shed
  G_register_shed --- G_medical_lane
  G_power_skid --- G_medical_lane
  G_medical_lane --- G_first_aid_room
  G_medical_lane --- G_decon_mat
  G_power_skid --- G_ambulance_bay
  G_ambulance_bay --- G_decon_mat
  G_ambulance_bay --- G_tool_return_shed
  G_power_skid --- G_camp_east_lane
  G_camp_tent --- G_camp_east_lane
  G_camp_tent --- G_assess_lane
  G_assess_lane --- G_assess_office
  G_camp_east_lane --- G_assess_office
  G_camp_east_lane --- G_layby_nook
  G_grout_shed --- G_archive_cabinet
  G_archive_cabinet --- G_access_road
  G_access_road --- G_outroad_near
  G_outroad_near --- G_outroad_far
  G_outroad_far --- G_hospital_gate
  G_outroad_near --- G_spoil_yard
  G_portal_gate --- G_adit_track
  G_adit_track --- G_face_one_entry
  G_face_one_entry --- G_breast_one
  G_face_one_entry --- G_muck_heap_one
  G_breast_one --- G_lining_bench
  G_breast_one --- G_breakthrough_point
  G_breakthrough_point --- G_trapped_pocket
  G_breakthrough_point --- G_final_lining_seg
  G_adit_track --- G_adit_bend
  G_adit_bend --- G_face_two_entry
  G_face_two_entry --- G_breast_two
  G_face_two_entry --- G_muck_heap_two
  G_breast_two --- G_steel_rack
  G_breast_two --- G_upper_bench
  G_upper_bench --- G_breakthrough_point
  G_upper_bench --- G_invert_arc
  G_adit_bend --- G_relief_gallery
  G_relief_gallery --- G_stretcher_lane
  G_stretcher_lane --- G_shaft_bottom
  G_shaft_bottom --- G_shaft_bottom_exit
  G_shaft_bottom --- G_cage_lower_landing
  G_guard_post --- G_shaft_collar
  G_shaft_collar --- G_cage_landing
  G_shaft_collar --- G_winch_house
  G_cage_landing --- G_vent_bore
  G_vent_bore --- G_vent_silencer
  G_shaft_collar --- G_decon_mat
  G_breast_one --- G_trapped_pocket
  G_cage_landing --- G_shaft_mid
  G_shaft_mid --- G_cage_lower_landing
```

## Round 2

沿用已完整公开的地区图，本轮不新增 Graph。通行条件依据实际构件/通道/罐笼状态检查。

## Round 3

沿用已完整公开的地区图，本轮不新增 Graph。通行条件依据实际构件/通道/罐笼状态检查。

## Round 4

沿用已完整公开的地区图，本轮不新增 Graph。通行条件依据实际构件/通道/罐笼状态检查。

## Round 5

沿用已完整公开的地区图，本轮不新增 Graph。通行条件依据实际构件/通道/罐笼状态检查。
