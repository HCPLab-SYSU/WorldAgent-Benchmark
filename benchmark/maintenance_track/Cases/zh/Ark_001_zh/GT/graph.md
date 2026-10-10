# Ark_001：Graph 拆解

- Graph 根：`chernobog_graph`；名称：切尔诺伯格；说明：Ark_001 压测案例：切城危机（多区域、多结算、并发）；`asset_path`：`null`
- Initial Graph：三个难度均只包含上述 Graph 根，不预置一级区块、二级地块或 Connection

## Round 1

本轮呈现切城城区概览和北门、西门、整条中央大道、广场、引擎维护区、医院、学校、贫民区、前哨与指挥塔的完整内部布局。居民街坊、环城支路、院地和建筑附属空间补齐可演绎场景，不新增必须到访的地点、人物或事件。旧水塔在本轮首次使用前即存在。

每个一级区块独立使用局部平顶六边形 q/r；同区物理连边均为一条六边形邻边，不把跨区坐标或 cell_size 换算为公里。跨区 road 表示实地通路，detail 只从整体区域到该区域内部布局的入口，不增加层级。中央大道的详情入口为 street_south，医院的详情入口为正门前场 hospital_front；医疗组可另沿 square_edge → hospital_rear 到达后门，经后门厅和医疗走廊进入急诊。仓库后门初始关闭；校园前门锁闭须改变既有两条入口 Connection，新增校内支路没有额外穿越围墙的入口。学校后门的校内、校外位置分格；唯一穿栏 Connection 的 small_items_only 用途只容纸条等小件递送，enterable=true 不代表人物能够穿过锁闭铁门。火力封锁和战术安全由 Item 状态表达，不能从道路连通反推撤离已经安全。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `chernobog` | `chernobog_graph` | 切城（切尔诺伯格） | 切城主城区与城界概览：北门、西门、工业带、中央大道、广场、医院、学校、前哨、指挥塔及相邻居民街坊和环城支路；整体区域经 detail 展开内部布局。 | `1.9` | `null` | `gate_north`、`gate_west`、`industrial`、`main_street`、`central_square`、`slum`、`school`、`hospital`、`rhodes_outpost`、`command_tower`、`cloud_observation`、`city_north_boulevard`、`city_north_wallwalk`、`city_north_housing`、`city_northwest_housing`、`city_northwest_square`、`city_west_supply`、`city_west_housing`、`city_west_wallwalk`、`city_service_ring`、`city_south_housing`、`city_south_road`、`city_south_civic`、`city_east_housing`、`city_east_service`、`city_northeast_housing`、`city_northeast_wallwalk`、`city_southwest_housing`、`city_outer_service` |
| `north_gate_detail` | `chernobog_graph` | 北门检查站详情 | 细化北门检查站整体：门前队列、检验地坪、登记与档案房、岗亭与巡道、主侧闸、掩体、仓库及其外部卸货空间。 | `1.6` | `null` | `north_approach`、`north_checkpoint`、`north_guard_booth`、`north_cover`、`north_registry`、`north_registry_desk`、`north_main_gate`、`north_side_gate`、`north_warehouse_rear`、`north_warehouse`、`north_outer_apron`、`north_secondary_booth`、`north_wallwalk`、`north_west_lane`、`north_staff_room`、`north_queue_shoulder`、`north_east_inspection`、`north_queue_turn`、`north_registry_archive`、`north_warehouse_yard` |
| `street_detail` | `chernobog_graph` | 中央大道详情 | 细化中央大道整体：南北段、检查站路口、东西铺面、背巷与院地、钟楼内部梯道和窗口、地面接近空间；不以单个路口代表整条大道。 | `1.6` | `null` | `street_south`、`street_mid`、`street_junction`、`north_sidewalk`、`street_shopfront_west`、`street_shopfront_east`、`lamp_exposure`、`evac_alley`、`clock_tower`、`clock_stairs`、`clock_window_a`、`clock_window_b`、`street_west_lane`、`street_southwest_walk`、`street_south_road`、`street_south_sidewalk`、`street_east_lane`、`street_east_courtyard`、`street_north_shop_lane`、`street_north_extension`、`street_northeast_shop`、`clock_upper_store`、`clock_service_landing`、`clock_front_court` |
| `west_gate_detail` | `chernobog_graph` | 西门货运区详情 | 细化西门货运区整体：闸口、栅栏、称重与调车空间、集装箱排、装卸与检修通道、货栈、验票亭及办公区。 | `1.6` | `null` | `west_entry`、`west_gate`、`west_fence`、`west_yard`、`west_containers`、`west_loading`、`west_ticket`、`west_office`、`west_marshalling`、`west_loading_apron`、`west_warehouse_front`、`west_warehouse_bay`、`west_crane_lane`、`west_container_row`、`west_container_back`、`west_logistics_store`、`west_office_corridor`、`west_staff_parking`、`west_weighbridge`、`west_road_shoulder` |
| `industrial_detail` | `chernobog_graph` | 工业区引擎维护空间 | 细化工业区引擎维护空间：维修车间、工具库、检修廊道、三台机组、备用电源、配电冷却设施、控制区和逐轮显露的排热塔外围。 | `1.6` | `null` | `industry_entrance`、`maintenance_corridor`、`generator_bay_1`、`generator_bay_2`、`generator_bay_3`、`backup_power`、`control_corridor`、`control_room`、`industry_workshop`、`industry_tool_store`、`industry_north_gantry`、`industry_vent_hall`、`industry_fuel_apron`、`industry_switchyard`、`industry_cooling_loop`、`industry_east_service`、`industry_service_annex`、`industry_control_archive`、`industry_crew_room`、`industry_pipe_yard`、`industry_exhaust_base` |
| `square_detail` | `chernobog_graph` | 中央广场详情 | 细化中央广场整体：集市、喷泉、广播站及台阶、警务亭、东西出口、护栏与外部主干道，辅以连续步道、廊檐和市场附属空间。 | `1.6` | `null` | `square_edge`、`square_market`、`square_west_alley`、`square_east_alley`、`square_fountain`、`square_police_booth`、`square_radio_steps`、`square_rail`、`square_arterial`、`square_colonnade`、`square_market_storage`、`square_broadcast_room`、`square_west_walk`、`square_south_promenade`、`square_fountain_apron`、`square_east_market`、`square_east_steps`、`square_arterial_shoulder`、`square_goods_bay`、`square_arcade`、`square_south_entrance` |
| `hospital_detail` | `chernobog_graph` | 市立医院详情 | 细化市立医院整体：正门与门诊、急诊车行接近、后门与门厅、院内走廊、分诊候诊、急诊、血库、手术病区和后勤空间。 | `1.6` | `null` | `hospital_front`、`outpatient_front`、`hospital_emergency_lane`、`hospital_lobby`、`hospital_corridor`、`hospital_rear`、`hospital_rear_lobby`、`emergency_room`、`blood_bank`、`surgical_corridor`、`operating_room`、`anesthesia_duty_room`、`hospital_triage`、`hospital_waiting`、`hospital_registration`、`hospital_outpatient_lobby`、`hospital_pharmacy`、`hospital_ward_corridor`、`hospital_ward`、`hospital_recovery`、`hospital_sterile_room`、`hospital_staff_wash`、`hospital_logistics_room`、`hospital_service_yard` |
| `school_detail` | `chernobog_graph` | 乌萨斯学校详情 | 细化学校整体：前后门及校外接近巷、走廊与教室、办公室和图书室、操场、宿舍食堂与翻墙位置；校内支路不绕过锁闭前门形成新入口。 | `1.6` | `null` | `school_front`、`school_corridor`、`school_classroom`、`school_yard`、`school_rear`、`school_dormitory`、`school_wall`、`school_back_lane`、`school_hospital_lane`、`school_classroom_east`、`school_staff_room`、`school_headmaster_room`、`school_library`、`school_garden`、`school_canteen`、`school_dorm_annex`、`school_playing_field`、`school_bike_stand`、`school_front_facade`、`school_rear_inner` |
| `slum_detail` | `chernobog_graph` | 贫民区详情 | 细化贫民区整体：北侧旧住宅街巷、水塔周围、西侧院地和学校边缘，以及逐轮显露的南侧危楼、住宅与临时收容空间。 | `1.6` | `null` | `slum_entry`、`water_tower`、`slum_north`、`slum_deep`、`slum_school_lane`、`slum_west_court`、`slum_north_stairs`、`slum_north_tenement`、`slum_north_passage`、`slum_pump_court`、`slum_west_bend`、`slum_south_court`、`slum_water_shadow`、`slum_roof_access`、`slum_rubble_yard`、`slum_tenement_hall` |
| `outpost_detail` | `chernobog_graph` | 罗德岛前哨详情 | 细化罗德岛前哨整体：外部接近、入口、临时指挥、通讯、物资装卸、医疗工程准备、编组与休息空间。 | `1.6` | `null` | `outpost_entry`、`command_table`、`supply_room`、`assembly_yard`、`outpost_approach`、`outpost_medical`、`outpost_workbench`、`outpost_dispatch`、`outpost_comms`、`outpost_garage`、`outpost_supply_loading`、`outpost_staff_shelter`、`outpost_briefing`、`outpost_archive`、`outpost_perimeter` |
| `tower_detail` | `chernobog_graph` | 指挥塔详情 | 细化指挥塔整体：正门与门卫、指挥会议、参谋档案、后勤通道、供电配线、中继机房及上部维护平台。 | `1.6` | `null` | `tower_entry`、`tower_command`、`tower_corridor`、`tower_relay`、`tower_security`、`tower_service`、`tower_power_room`、`tower_switching`、`tower_records`、`tower_staff_office`、`tower_stairs`、`tower_landing`、`tower_roof`、`tower_antenna` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_north` | `chernobog` | 北门 | 北向城门与检查站整体。 | (0, -1) | `urban` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `gate_west` | `chernobog` | 西门 | 西向货运闸口及货运区整体；在主城区西侧。 | (-2, 0) | `urban` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `industrial` | `chernobog` | 工业区 | 西门货运区邻近的引擎区与工厂整体。 | (-1, 0) | `industrial` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `main_street` | `chernobog` | 中央大道 | 从北门方向延伸的中央大道整体，细化图包含南北段而非只含钟楼。 | (0, 0) | `street` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `central_square` | `chernobog` | 中央广场 | 晨间集市所在的广场整体。 | (0, 1) | `urban` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `slum` | `chernobog` | 贫民区 | 旧水塔与感染者聚居街巷所在区域整体。 | (-1, 1) | `urban` | `[]` | true / true | `Assets/terrain/Ark/slum.json` |
| `school` | `chernobog` | 乌萨斯学校 | 校园及门外接近区域整体。 | (-1, 2) | `civic` | `[]` | true / true | `Assets/terrain/Ark/school.json` |
| `hospital` | `chernobog` | 市立医院 | 市立医院院区整体；详情入口是正门前场，不是后门或急诊室。 | (0, 2) | `medical` | `[]` | true / true | `Assets/terrain/Ark/hospital.json` |
| `rhodes_outpost` | `chernobog` | 罗德岛前哨 | 罗德岛外勤前哨整体。 | (1, 1) | `civic` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `command_tower` | `chernobog` | 指挥塔 | 城市指令与通讯核心建筑整体。 | (1, 0) | `civic` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `cloud_observation` | `chernobog` | 城郊观云点 | 天灾信使观测异常云层的城郊位置；原文未限定朝向，坐标仅用于本区布局。 | (1, -1) | `outskirts` | `["input:round_001","orientation_unspecified"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_approach` | `north_gate_detail` | 检查站门前队列区 | 天未亮时排队等待登记的位置。 | (0, 2) | `forecourt` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `north_checkpoint` | `north_gate_detail` | 检查站场内 | 北门检查站场内通行与守备空间。 | (0, 1) | `checkpoint` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_guard_booth` | `north_gate_detail` | 北门岗亭 | 守备军警冲出前所在的岗亭。 | (-1, 1) | `booth` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_cover` | `north_gate_detail` | 检查站掩体 | 军警依托掩体组织还击的位置。 | (-1, 2) | `cover` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_registry` | `north_gate_detail` | 登记处临街室 | 临街窗户所在登记空间；窗体损坏由独立 Item 状态记录。 | (1, 1) | `office` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `north_registry_desk` | `north_gate_detail` | 登记桌位 | 名册被摆上桌面的工作位。 | (1, 0) | `office` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `north_main_gate` | `north_gate_detail` | 北门主闸 | 主闸与液压杆所在位置；半落卡死不等于封闭成功。 | (0, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_side_gate` | `north_gate_detail` | 北门侧闸 | 受爆炸震塌的侧闸所在位置。 | (-1, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_warehouse_rear` | `north_gate_detail` | 检查站仓库后门 | 冲击队从人行道接近并撬门的位置，不与库房内部混同。 | (2, 1) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_warehouse` | `north_gate_detail` | 检查站物资仓库 | 军粮与急救包存放的库房内部。 | (2, 0) | `storage` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `street_south` | `street_detail` | 中央大道南段 | 亮起车灯长龙的南段，也是大道整体详情的入口。 | (0, 2) | `street` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_mid` | `street_detail` | 中央大道中段 | 撤离走廊中段及其邻接街巷。 | (0, 1) | `street` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_junction` | `street_detail` | 大道与检查站路口 | 车队停车、交警拦截及横车封堵发生的路口。 | (0, 0) | `junction` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `north_sidewalk` | `street_detail` | 向北人行道 | 冲击队下车后向北推进的路线。 | (0, -1) | `sidewalk` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_shopfront_west` | `street_detail` | 大道西侧商铺 | 大道一侧的沿街商铺与卷帘门。 | (-1, 0) | `shopfront` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `street_shopfront_east` | `street_detail` | 大道东侧商铺 | 大道另一侧的沿街商铺与卷帘门。 | (1, 0) | `shopfront` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lamp_exposure` | `street_detail` | 钟楼下路灯暴露区 | 母女蜷缩的路灯下位置，邻接避险巷和钟楼门厅。 | (1, 1) | `street` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `evac_alley` | `street_detail` | 避险巷子 | 环卫工人与受掩护母女可以进入的巷内；并非医院。 | (2, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `clock_tower` | `street_detail` | 钟楼门厅 | 中央大道路口钟楼的建筑入口。 | (1, 2) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `clock_stairs` | `street_detail` | 钟楼内部梯道 | 连通门厅与两处射击窗口的塔内通道。 | (2, 2) | `stairs` | `[]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `clock_window_a` | `street_detail` | 钟楼第一射击窗口 | 狙击手占据并封锁走廊时使用的窗口位置。 | (2, 3) | `window` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `clock_window_b` | `street_detail` | 钟楼另一射击窗口 | 原文换窗口后的另一位置；须经塔内梯道移动。 | (3, 2) | `window` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `west_entry` | `west_gate_detail` | 货运区接近道路 | 西门货运区整体详情的入口。 | (0, 0) | `road` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `west_gate` | `west_gate_detail` | 西门货运闸口 | 发难与建材卡车堵塞发生的闸口。 | (1, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `west_fence` | `west_gate_detail` | 货运闸口栅栏 | 被整合成员掀翻的栅栏所在位置。 | (1, -1) | `barrier` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `west_yard` | `west_gate_detail` | 货场通道 | 连接集装箱和装卸区的货场内部通道。 | (2, 0) | `yard` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `west_containers` | `west_gate_detail` | 集装箱间 | 保安与军警交火的位置。 | (2, -1) | `container_yard` | `[]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `west_loading` | `west_gate_detail` | 装卸区 | 停止吊装的吊车与悬挂钢筋笼所在位置。 | (3, 0) | `loading` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `west_ticket` | `west_gate_detail` | 货运验票亭 | 被点燃的验票亭；烟飘向工业区不产生可行走连边。 | (1, 1) | `booth` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `west_office` | `west_gate_detail` | 货场经理办公室 | 经理躲入并拨打热线的位置。 | (2, 1) | `office` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_entrance` | `industrial_detail` | 工业区维护入口 | 工业区维护空间的整体详情入口。 | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `maintenance_corridor` | `industrial_detail` | 检修廊道 | 班长和两名技工检查机组时沿行的廊道。 | (1, 0) | `corridor` | `[]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `generator_bay_1` | `industrial_detail` | 一号机组工位 | 一号机组运转状态检查位置。 | (2, -1) | `machinery` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `generator_bay_2` | `industrial_detail` | 二号机组工位 | 二号机组皮带震落及更换位置。 | (2, 0) | `machinery` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `generator_bay_3` | `industrial_detail` | 三号机组工位 | 三号机组冷却接头与进气阀检修位置。 | (1, 1) | `machinery` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `backup_power` | `industrial_detail` | 备用发电机位 | 工程组与维护班合作重启备用机组的位置。 | (0, 1) | `machinery` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `control_corridor` | `industrial_detail` | 控制室外通道 | 连接检修区域与控制室的辅助通道，不新增评分事件。 | (3, 0) | `corridor` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `control_room` | `industrial_detail` | 中央控制室 | 应急灯、正常照明与无应答状态对应的实际控制空间。 | (3, 1) | `control` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `square_edge` | `square_detail` | 广场边缘 | 医疗组经过的广场边缘，也是广场完整详情的入口。 | (0, 0) | `square_edge` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_market` | `square_detail` | 晨间集市 | 人群被爆炸声惊散的广场集市。 | (1, 0) | `market` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_west_alley` | `square_detail` | 广场西侧巷口 | 人群从广场流出的西侧巷口。 | (0, -1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `square_east_alley` | `square_detail` | 广场东侧巷口 | 原文踩踏最严重的东侧出口。 | (2, 0) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `square_fountain` | `square_detail` | 喷泉池边 | 一名警员被人群挤到的位置。 | (1, 1) | `fountain` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_police_booth` | `square_detail` | 广场警务亭 | 两名警员被冲散前的执勤位置。 | (0, 1) | `booth` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `square_radio_steps` | `square_detail` | 广播站台阶 | 另一名警员爬上维持秩序的位置，值班播报也在此场景。 | (2, -1) | `steps` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_rail` | `square_detail` | 广场东侧护栏 | 年轻人翻越且受压变形的护栏位置。 | (3, 0) | `barrier` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_arterial` | `square_detail` | 护栏外主干道接驳处 | 护栏外通向主干道的通行位置；原文要求已翻栏并向主干道逃，不要求到达城市主干道的另一个终点。 | (3, -1) | `road` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `hospital_front` | `hospital_detail` | 医院正门前场 | 医院整体详情的入口；进入详情仅到正门外，不直接进入后门或科室。 | (0, 0) | `forecourt` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `outpatient_front` | `hospital_detail` | 门诊楼前停车区 | 保安引导私家车停放的位置，不占用急诊通道。 | (-1, 0) | `parking` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `hospital_emergency_lane` | `hospital_detail` | 急诊接近通道 | 私家车被拦截的急诊车行接近区域。 | (0, 1) | `emergency_access` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `hospital_lobby` | `hospital_detail` | 医院前门厅 | 正门与院内走廊之间的辅助门厅。 | (1, 0) | `lobby` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `hospital_corridor` | `hospital_detail` | 院内医疗走廊 | 护士推动担架床的院内走廊，连接急诊、血库与手术区。 | (1, 1) | `corridor` | `[]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `hospital_rear` | `hospital_detail` | 医院后门外 | 医疗组经过广场边缘抵达的后门外；与后门厅分开。 | (3, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `hospital_rear_lobby` | `hospital_detail` | 医院后门厅 | 从后门进入后先到门厅，再经医疗走廊到急诊，不后门直通急诊室。 | (2, 0) | `lobby` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `emergency_room` | `hospital_detail` | 急诊室 | 接收伤员与便携血库的急诊室内部。 | (0, 2) | `medical` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `blood_bank` | `hospital_detail` | 血库 | 冷藏柜、血袋检查与转运箱处理的位置。 | (1, 2) | `medical_storage` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `surgical_corridor` | `hospital_detail` | 手术区前通道 | 由医疗走廊进入手术室之前的辅助通道。 | (2, 1) | `corridor` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `operating_room` | `hospital_detail` | 手术室 | 无影灯照明与首批核对血袋送达的位置。 | (2, 2) | `operating` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `anesthesia_duty_room` | `hospital_detail` | 麻醉科值班室 | 麻醉科医生被叫醒并出发支援的位置。 | (3, 1) | `staff_room` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_front` | `school_detail` | 学校前门 | 校方紧急锁闭的前门场景，也是校园整体详情的入口；到门口不等于进入校园。 | (0, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `school_corridor` | `school_detail` | 学校走廊 | 教务主任与教师把学生赶回教室的走廊。 | (1, 0) | `corridor` | `[]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `school_classroom` | `school_detail` | 学校教室 | 走廊学生被组织返回的位置。 | (2, 0) | `classroom` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_yard` | `school_detail` | 学校操场 | 三十六名学生和自治团活动的操场。 | (1, 1) | `playground` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_rear` | `school_detail` | 学校后门外侧 | 学生组从后巷抵达的锁闭铁门外侧；与校内 school_rear_inner 隔栏交谈和接收纸条，不表示开门或学生离校。 | (2, 1) | `gate` | `["school_rear_gate","outside"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `school_dormitory` | `school_detail` | 学校宿舍 | 宿管清点人数并发现两人缺席的宿舍。 | (0, 1) | `dormitory` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_wall` | `school_detail` | 校园翻墙位置 | 两名失踪学生翻墙前往贫民区的墙边。 | (0, 2) | `wall` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_back_lane` | `school_detail` | 学校后门外接近巷 | 学生组由贫民区边缘接近后门的巷道。 | (3, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `school_hospital_lane` | `school_detail` | 学校与医院连接巷 | 校门与医院后门之间的连接巷；R2仅明示拉线命令，不预置警戒线完成。 | (-1, 0) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_entry` | `slum_detail` | 贫民区边缘入口 | 贫民区完整详情入口，连接北街、旧水塔和学校方向。 | (0, 0) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `water_tower` | `slum_detail` | 旧水塔下 | R1鼓动者高喊、R2攻防与搜获发生的同一水塔下；首次使用前即存在。 | (1, 0) | `tower_square` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `slum_north` | `slum_detail` | 贫民区北侧街巷 | 军警清剿由北向内推进、北侧抵抗发生的位置。 | (0, -1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_deep` | `slum_detail` | 贫民区深处 | R1整合运动主动后撤进入的区域。 | (-1, 0) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_school_lane` | `slum_detail` | 贫民区近学校边缘 | 学生组经过、失踪学生进入贫民区的边缘路线。 | (0, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `outpost_entry` | `outpost_detail` | 前哨入口 | 前哨整体详情入口。 | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `command_table` | `outpost_detail` | 前哨临时指挥台 | 博士摊图、下令和总结所在位置。 | (1, 0) | `command` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `supply_room` | `outpost_detail` | 前哨物资区 | 三组携行物资的领取位置。 | (1, -1) | `storage` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `assembly_yard` | `outpost_detail` | 前哨编组区 | 干员完成编组与分别出发的位置。 | (0, 1) | `assembly` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `tower_entry` | `tower_detail` | 指挥塔入口 | 指挥塔整体详情入口。 | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `tower_command` | `tower_detail` | 指挥与会议室 | 发布命令、接收报告、比对情报与召开会议的位置。 | (1, 0) | `command` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `tower_corridor` | `tower_detail` | 指挥塔内通道 | 连接塔门与中继机房的辅助通道。 | (0, 1) | `corridor` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `tower_relay` | `tower_detail` | 通讯中继机房 | 中继遭破坏及工程组修复的物理位置。 | (1, 1) | `communications` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_approach` | `outpost_detail` | 前哨外接近处 | 前哨入口外的实地接近位置；外勤干员从这里跨过入口抵达，不能把 detail 视图切换本身当作已经抵达前哨。 | (-1, 0) | `approach` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_north_boulevard` | `chernobog` | 北部环城大道 | 北门内侧通向居民街区的环城路，提供城市道路背景。 | (0, -2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_north_wallwalk` | `chernobog` | 北部城墙巡道 | 城门设施后方的巡检步道，不代表封城令已解除。 | (0, -3) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `city_north_housing` | `chernobog` | 北部住宅街坊 | 北门与工业带之间的日常居民街坊，未预置住民行动。 | (-1, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_northwest_housing` | `chernobog` | 西北住宅院落 | 与北部环路接壤的住宅院落。 | (-1, -2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_northwest_square` | `chernobog` | 西北街心空地 | 住宅和货运道路之间的街心空地。 | (-2, -1) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `city_west_supply` | `chernobog` | 西部供应街 | 货运区与生活区之间的物资街道，不预置物资转移。 | (-2, 1) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `city_west_housing` | `chernobog` | 西部工人住宅 | 货场附近的工人住宅街坊。 | (-3, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_west_wallwalk` | `chernobog` | 西部城墙内沿 | 西门邻近的城墙内沿巡道。 | (-3, 0) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `city_service_ring` | `chernobog` | 西南市政支路 | 连接居民街区与校园外围的市政支路。 | (-2, 2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_south_housing` | `chernobog` | 南部住宅街坊 | 校园和医院以南的居民街坊。 | (-1, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_south_road` | `chernobog` | 南部环城路 | 医院南侧的环城道路，未规定角色必须取此路线。 | (0, 3) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_south_civic` | `chernobog` | 南部公共服务区 | 与前哨和医疗区相邻的公共服务街区。 | (1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_east_housing` | `chernobog` | 东部住宅街坊 | 前哨以东的普通住宅街区。 | (2, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_east_service` | `chernobog` | 东部设备道路 | 连接指挥塔外围与城界设备带的道路。 | (2, -1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `city_northeast_housing` | `chernobog` | 东北居民街坊 | 城界附近的居民街坊，与城郊观云位置分开。 | (2, -2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_northeast_wallwalk` | `chernobog` | 东北城墙内沿 | 北部城界设备的内沿通路。 | (1, -2) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `city_southwest_housing` | `chernobog` | 西南居民院落 | 学校西南方向的居民院落，不增加搜查或救援目标。 | (-2, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_outer_service` | `chernobog` | 北部城界维护坪 | 城界设备维护使用的地坪，不引入新的天灾观测证据。 | (1, -3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `north_outer_apron` | `north_gate_detail` | 主闸内侧检验坪 | 主闸近旁的检验地坪，不构成绕过主侧闸的出城通路。 | (0, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_secondary_booth` | `north_gate_detail` | 备用岗亭前 | 侧闸旁的备用岗亭接近空间，不预置驻守人员。 | (-1, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_wallwalk` | `north_gate_detail` | 检查站西侧巡道 | 沿检查站外缘行走的巡道，终点仍在站内。 | (-2, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_west_lane` | `north_gate_detail` | 岗亭西侧通道 | 岗亭与外围巡道之间的站内通道。 | (-2, 1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `north_staff_room` | `north_gate_detail` | 检查站休息室 | 供工作人员休息的房间，不预置额外人员或事件。 | (-2, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `north_queue_shoulder` | `north_gate_detail` | 队列区西侧空地 | 队列外围可停留的空地，不把排队者人数扩写为评分要求。 | (-1, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_east_inspection` | `north_gate_detail` | 东侧检查坪 | 登记处和仓库外的检查地坪。 | (1, 2) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_queue_turn` | `north_gate_detail` | 队列区南侧转弯 | 门前道路的转弯空间。 | (0, 3) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `north_registry_archive` | `north_gate_detail` | 登记处档案间 | 由登记桌所在房间进入的档案间，不新增可被获取的故事文件。 | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `north_warehouse_yard` | `north_gate_detail` | 仓库外侧卸货坪 | 仓库外部卸货地坪；不另开通向库房内部的门，原后门仍为实际入口。 | (3, 0) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `street_west_lane` | `street_detail` | 西侧商铺后巷 | 中央大道西侧的后巷，连接商铺与南段街面。 | (-1, 1) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `street_southwest_walk` | `street_detail` | 大道西南人行带 | 沿大道南段的步行空间。 | (-1, 2) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_south_road` | `street_detail` | 大道南口延伸路 | 南段向外延伸的路面，不自动证明撤离走廊已经安全。 | (0, 3) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_south_sidewalk` | `street_detail` | 南口街角 | 南口两段路面间的街角。 | (-1, 3) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_east_lane` | `street_detail` | 东侧商铺后巷 | 避险巷向东接续的街巷，不把进入此处等同到达医院。 | (3, 0) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `street_east_courtyard` | `street_detail` | 东侧围合院地 | 商铺背后的院地，与钟楼内部隔开。 | (3, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `street_north_shop_lane` | `street_detail` | 北段店后巷 | 人行道东侧的店后巷。 | (1, -1) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `street_north_extension` | `street_detail` | 大道北段接近路 | 北向人行道的接近路段，不另通进封闭仓库。 | (0, -2) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_northeast_shop` | `street_detail` | 北段小铺 | 北段沿街铺面的内部空间，不预置营业或关门事件。 | (1, -2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `clock_upper_store` | `street_detail` | 钟楼上部储物间 | 两处窗口邻近的上部储物空间；不把储物间本身作为射击窗口。 | (3, 3) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `clock_service_landing` | `street_detail` | 钟楼侧维护平台 | 钟楼上部的外沿维护平台，与地面街巷不直接相通。 | (4, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `clock_front_court` | `street_detail` | 钟楼前南侧空地 | 钟楼门厅外的地面空地，不能越过梯道直接上窗。 | (1, 3) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `west_marshalling` | `west_gate_detail` | 货场调车坪 | 货场入口侧的调车空间。 | (0, 1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `west_loading_apron` | `west_gate_detail` | 装卸作业坪 | 装卸区旁的作业地坪，不预置吊装恢复。 | (3, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `west_warehouse_front` | `west_gate_detail` | 货栈前场 | 货场深处货栈的接近地坪。 | (4, 0) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `west_warehouse_bay` | `west_gate_detail` | 货栈内部 | 由货栈前场进入的库内空间，未增加可获取物资。 | (4, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `west_crane_lane` | `west_gate_detail` | 吊车检修侧道 | 吊车作业区边缘的检修通道。 | (3, -1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `west_container_row` | `west_gate_detail` | 北侧集装箱排 | 集装箱堆场向北延伸的通行间隙。 | (2, -2) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `west_container_back` | `west_gate_detail` | 集装箱背侧通道 | 连接集装箱排与检修侧道的背侧通道。 | (3, -2) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `west_logistics_store` | `west_gate_detail` | 货场工具间 | 办公区旁的工具间，不预置可取得的工具对象。 | (1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `west_office_corridor` | `west_gate_detail` | 办公区后走廊 | 经理办公室后方的内部通道。 | (2, 2) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `west_staff_parking` | `west_gate_detail` | 货场职工停车坪 | 调车坪旁的停车地坪，不预置车辆移动。 | (0, 2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `west_weighbridge` | `west_gate_detail` | 入口称重通道 | 货场入口旁的称重通道。 | (0, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `west_road_shoulder` | `west_gate_detail` | 货场接近路边 | 入口道路外侧可停留的路肩。 | (-1, 0) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `industry_workshop` | `industrial_detail` | 维修车间 | 维护入口旁的常规维修车间。 | (0, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_tool_store` | `industrial_detail` | 维修工具库 | 车间与检修廊道之间的工具库，不自动创建可用工具。 | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_north_gantry` | `industrial_detail` | 机组北侧栈道 | 机组北侧供维护使用的栈道。 | (2, -2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_vent_hall` | `industrial_detail` | 通风设备间 | 一号机组外围的通风设备空间。 | (3, -2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_fuel_apron` | `industrial_detail` | 备用机燃料接近坪 | 备用机组外侧的维护地坪，不预置补给或发电成功。 | (-1, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_switchyard` | `industrial_detail` | 配电维护坪 | 沿备用机组外围布置的配电维护空间。 | (-1, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_cooling_loop` | `industrial_detail` | 冷却设施外沿 | 三号机组与备用机外侧的冷却维护通道。 | (0, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_east_service` | `industrial_detail` | 机组东侧维护路 | 检修区域东侧的维护道路。 | (2, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_service_annex` | `industrial_detail` | 控制区附属机房 | 控制室周围的附属机房，不改变控制室供电状态。 | (4, 0) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_control_archive` | `industrial_detail` | 控制区资料间 | 控制区的常规资料存放空间，不含新增关键证据。 | (4, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_crew_room` | `industrial_detail` | 维护班休息间 | 维护班休息空间，不预置人员撤离或返回。 | (3, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_pipe_yard` | `industrial_detail` | 冷却管线场 | 冷却设施以外的管线检修地坪。 | (0, 3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_exhaust_base` | `industrial_detail` | 排热设施外围底坪 | 引擎外围设施的底坪；排热塔本体到后续 Round 首次显露。 | (1, 3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `square_colonnade` | `square_detail` | 广场西侧廊檐 | 广场西边建筑廊檐下的步行带。 | (-1, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_market_storage` | `square_detail` | 市场后侧货棚 | 市场北侧的货棚接近空间，未预置额外物资。 | (1, -1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_broadcast_room` | `square_detail` | 广播站值班室 | 台阶后方的值班房间，与露天台阶分开。 | (2, -2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `square_west_walk` | `square_detail` | 广场西南步道 | 广场西南侧的步行带。 | (-1, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_south_promenade` | `square_detail` | 广场南侧步道 | 广场南侧步道，为围绕喷泉行走保留空间。 | (0, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_fountain_apron` | `square_detail` | 喷泉南侧铺地 | 喷泉周围可停留的铺装地面。 | (1, 2) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_east_market` | `square_detail` | 市场东南铺地 | 市场与喷泉之间的东南侧地面，不预置人群疏散方向。 | (2, 1) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_east_steps` | `square_detail` | 广场东南矮台阶 | 护栏内侧的矮台阶，未开辟另一条直接跨栏通路。 | (3, 1) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_arterial_shoulder` | `square_detail` | 主干道路肩 | 主干道接驳位置以外的路肩，仍在护栏外侧。 | (4, -1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `square_goods_bay` | `square_detail` | 西侧卸货小院 | 市场西侧的卸货小院。 | (-1, -1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_arcade` | `square_detail` | 广场外围连廊 | 广场外围的连续廊下空间。 | (-2, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_south_entrance` | `square_detail` | 广场南侧外缘 | 广场南侧接近空间，未新建通往医院的隐藏捷径。 | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `hospital_triage` | `hospital_detail` | 急诊分诊区 | 急诊入口旁的分诊空间，不新增治疗或接诊评分对象。 | (-1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_waiting` | `hospital_detail` | 急诊候诊区 | 候诊区域与停车地坪、分诊室相接。 | (-1, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_registration` | `hospital_detail` | 门诊登记门厅 | 医院正门内的门诊登记空间。 | (0, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_outpatient_lobby` | `hospital_detail` | 门诊楼门厅 | 门诊楼前场对应的室内门厅。 | (-1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_pharmacy` | `hospital_detail` | 门诊药房 | 门诊药房空间，不自动新增可用药物库存。 | (-2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_ward_corridor` | `hospital_detail` | 住院病区走廊 | 血库与手术区以南的住院通道。 | (1, 3) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `hospital_ward` | `hospital_detail` | 住院病房 | 住院病房空间，不预置更多病人。 | (0, 3) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_recovery` | `hospital_detail` | 术后观察室 | 手术室旁的术后观察空间，不表明手术已经完成。 | (2, 3) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_sterile_room` | `hospital_detail` | 器械消毒间 | 手术区内的器械处理空间。 | (3, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_staff_wash` | `hospital_detail` | 医护清洁间 | 与手术区和观察室相接的医护清洁空间。 | (3, 3) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_logistics_room` | `hospital_detail` | 后勤接收间 | 医院后门侧的常规后勤接收空间，进入急诊仍需真实室内移动。 | (4, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_service_yard` | `hospital_detail` | 医院后勤外坪 | 后门外侧的后勤地坪，不等于急诊室或手术室。 | (4, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_classroom_east` | `school_detail` | 东侧教室 | 既有教室相邻的教学房间，不预置额外学生。 | (3, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_staff_room` | `school_detail` | 教职员办公室 | 教学楼内的办公空间。 | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_headmaster_room` | `school_detail` | 校务办公室 | 校园内部校务房间，不新增已完成的联络行为。 | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_library` | `school_detail` | 校内图书室 | 教学楼东侧的图书室，未新增故事文件或线索。 | (3, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_garden` | `school_detail` | 操场南侧花坛步道 | 操场与宿舍外墙之间的校内步道。 | (0, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_canteen` | `school_detail` | 学生食堂 | 宿舍一侧的校内食堂，不新建通向校外的门。 | (-1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_dorm_annex` | `school_detail` | 宿舍附属走廊 | 宿舍西侧内部通道，不绕过前门进入学校。 | (-1, 1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `school_playing_field` | `school_detail` | 操场东南铺地 | 操场向东南延伸的铺地，不增加集合人数。 | (2, 2) | `school` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_bike_stand` | `school_detail` | 前门外车棚 | 学校前门外的停放区，与校园内部不直接相通。 | (-1, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_front_facade` | `school_detail` | 前门外沿街地带 | 校园前门外的沿街空间，不额外提供穿越围墙的入口。 | (0, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_rear_inner` | `school_detail` | 学校后门内侧 | 自治团成员靠近锁闭铁门交谈和递纸的位置；门外学生组在独立的 school_rear，角色不能把穿栏递纸当作穿门移动。 | (1, 2) | `gate` | `["school_rear_gate","inside"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `slum_west_court` | `slum_detail` | 西侧居民院地 | 贫民区深处相邻的居民院地，不新增加入冲突的群体。 | (-2, 0) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_north_stairs` | `slum_detail` | 北侧坡阶 | 北侧街巷与低层院地之间的坡阶。 | (-1, -1) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_north_tenement` | `slum_detail` | 北部旧住宅 | 北部街巷后的旧住宅空间。 | (0, -2) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_north_passage` | `slum_detail` | 北部住宅背巷 | 旧住宅与水塔外围之间的背巷。 | (1, -2) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_pump_court` | `slum_detail` | 水塔北侧泵坪 | 水塔北侧的泵房外地坪，不增加供水故障事件。 | (1, -1) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_west_bend` | `slum_detail` | 西侧弯巷 | 连接西侧居民院地的弯巷。 | (-2, 1) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_south_court` | `slum_detail` | 学校方向居民院地 | 学校方向的居民院地，不构成校园内部入口。 | (-1, 1) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_water_shadow` | `slum_detail` | 水塔东侧狭巷 | 水塔外围东侧可通行的狭巷，未通入地窖内部。 | (2, -1) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_roof_access` | `slum_detail` | 北部高台通路 | 旧住宅高台之间的接近路线，不是后轮两栋危楼的狙击楼顶。 | (2, -2) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_rubble_yard` | `slum_detail` | 西侧旧拆迁空地 | 早已闲置的拆迁地坪，不预置本轮攻击造成的毁坏结果。 | (-3, 1) | `ruins` | `["environment"]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `slum_tenement_hall` | `slum_detail` | 西南住宅门厅 | 西南住宅的共用门厅，不增加逐户搜查的必达名单。 | (-2, 2) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `outpost_medical` | `outpost_detail` | 前哨医疗准备间 | 前哨内的医疗准备空间，不预置额外医疗成果。 | (-1, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_workbench` | `outpost_detail` | 工程准备棚 | 工程组可进行准备的棚下空间。 | (1, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `outpost_dispatch` | `outpost_detail` | 任务协调间 | 临时指挥台相邻的协调房间。 | (2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_comms` | `outpost_detail` | 前哨通讯间 | 前哨内的通讯空间，不意味着任何报告已送出。 | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_garage` | `outpost_detail` | 前哨车棚 | 前哨入口内侧的车棚，不新增车辆对象。 | (0, -1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `outpost_supply_loading` | `outpost_detail` | 物资装卸口 | 物资区外围的装卸位置，不自动完成领取。 | (1, -2) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `outpost_staff_shelter` | `outpost_detail` | 人员休息棚 | 编组区附近的临时休息空间。 | (-1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_briefing` | `outpost_detail` | 编组区南侧空坪 | 集合区南侧可停留的空地。 | (0, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `outpost_archive` | `outpost_detail` | 指挥资料间 | 前哨的常规资料空间，不新增关键情报对象。 | (3, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_perimeter` | `outpost_detail` | 前哨西侧外沿 | 前哨外围接近空间，不把位置转场算作到达指挥台。 | (-2, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `tower_security` | `tower_detail` | 指挥塔门卫室 | 指挥塔入口旁的门卫空间。 | (-1, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `tower_service` | `tower_detail` | 指挥塔后勤通道 | 入口层后勤走道。 | (-1, 1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `tower_power_room` | `tower_detail` | 塔内供电室 | 塔内供电设备空间，不预置修复或切换完成。 | (0, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `tower_switching` | `tower_detail` | 通讯配线间 | 中继机房相邻的配线空间，不自动恢复链路。 | (1, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `tower_records` | `tower_detail` | 指挥档案室 | 指挥区资料保存空间，不额外注入未来情报。 | (2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `tower_staff_office` | `tower_detail` | 参谋工作间 | 参谋使用的内部办公空间，不新增判断结果。 | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `tower_stairs` | `tower_detail` | 塔内上行梯道 | 由入口层通向上部平台的梯道。 | (1, -1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `tower_landing` | `tower_detail` | 上部梯道平台 | 塔内上部的换向平台。 | (0, -1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `tower_roof` | `tower_detail` | 指挥塔外沿平台 | 指挥塔外沿维护平台，不作为新增观测评分点。 | (0, -2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `tower_antenna` | `tower_detail` | 天线维护坪 | 平台上天线附近的维护空间，不代表中继已修好。 | (1, -2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_north__main_street` | `gate_north` | `main_street` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `main_street__central_square` | `main_street` | `central_square` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `central_square__hospital` | `central_square` | `hospital` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital__school` | `hospital` | `school` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `school__slum` | `school` | `slum` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum__main_street` | `slum` | `main_street` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `gate_west__industrial` | `gate_west` | `industrial` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `industrial__main_street` | `industrial` | `main_street` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `central_square__command_tower` | `central_square` | `command_tower` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `rhodes_outpost__command_tower` | `rhodes_outpost` | `command_tower` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `rhodes_outpost__central_square` | `rhodes_outpost` | `central_square` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital__rhodes_outpost` | `hospital` | `rhodes_outpost` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `gate_north__cloud_observation` | `gate_north` | `cloud_observation` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `cloud_observation__command_tower` | `cloud_observation` | `command_tower` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `gate_north__north_approach` | `gate_north` | `north_approach` | `detail` | 整体区域的详情入口 | 北门整体切换到完整检查站布局的门前入口。 | `["area_refinement"]` | true / true |
| `north_approach__north_checkpoint` | `north_approach` | `north_checkpoint` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_checkpoint__north_main_gate` | `north_checkpoint` | `north_main_gate` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_main_gate__north_side_gate` | `north_main_gate` | `north_side_gate` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_checkpoint__north_guard_booth` | `north_checkpoint` | `north_guard_booth` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_guard_booth__north_cover` | `north_guard_booth` | `north_cover` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_cover__north_approach` | `north_cover` | `north_approach` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_checkpoint__north_registry` | `north_checkpoint` | `north_registry` | `door` | 登记空间相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_registry__north_registry_desk` | `north_registry` | `north_registry_desk` | `door` | 登记空间相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_registry__north_warehouse_rear` | `north_registry` | `north_warehouse_rear` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_warehouse_rear__north_warehouse` | `north_warehouse_rear` | `north_warehouse` | `door` | 仓库后门 | 仓库后门起初关闭；撬门事件须写入门体状态并打开此 Connection，不能只在名称中声称门已打开。 | `["requires:warehouse_door_open"]` | true / false |
| `main_street__street_south` | `main_street` | `street_south` | `detail` | 整体区域的详情入口 | 大道整体切换至完整南北段与沿街场景布局；入口不是钟楼街口。 | `["area_refinement"]` | true / true |
| `street_south__street_mid` | `street_south` | `street_mid` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `street_mid__street_junction` | `street_mid` | `street_junction` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `street_junction__north_sidewalk` | `street_junction` | `north_sidewalk` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `street_junction__street_shopfront_west` | `street_junction` | `street_shopfront_west` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `street_junction__street_shopfront_east` | `street_junction` | `street_shopfront_east` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `street_mid__lamp_exposure` | `street_mid` | `lamp_exposure` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lamp_exposure__evac_alley` | `lamp_exposure` | `evac_alley` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lamp_exposure__clock_tower` | `lamp_exposure` | `clock_tower` | `door` | 钟楼接近与内部通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `clock_tower__clock_stairs` | `clock_tower` | `clock_stairs` | `door` | 钟楼接近与内部通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `clock_stairs__clock_window_a` | `clock_stairs` | `clock_window_a` | `stairs` | 第一窗口梯道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `clock_stairs__clock_window_b` | `clock_stairs` | `clock_window_b` | `stairs` | 另一窗口梯道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `north_sidewalk__north_warehouse_rear` | `north_sidewalk` | `north_warehouse_rear` | `road` | 人行道至仓库后门 | 不同一级区块的实地通行接口；不是 detail 细化。 | `[]` | true / true |
| `north_sidewalk__north_approach` | `north_sidewalk` | `north_approach` | `road` | 大道至检查站门前 | 中央大道北端与检查站前场接壤。 | `[]` | true / true |
| `gate_west__west_entry` | `gate_west` | `west_entry` | `detail` | 整体区域的详情入口 | 西门货运区整体切换至闸口、货场和办公区布局。 | `["area_refinement"]` | true / true |
| `west_entry__west_gate` | `west_entry` | `west_gate` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `west_gate__west_yard` | `west_gate` | `west_yard` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `west_yard__west_loading` | `west_yard` | `west_loading` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `west_gate__west_fence` | `west_gate` | `west_fence` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `west_yard__west_containers` | `west_yard` | `west_containers` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `west_gate__west_ticket` | `west_gate` | `west_ticket` | `door` | 货场办公通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `west_ticket__west_office` | `west_ticket` | `west_office` | `door` | 货场办公通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `industrial__industry_entrance` | `industrial` | `industry_entrance` | `detail` | 整体区域的详情入口 | 工业区整体切换到检修、发电与控制空间布局。 | `["area_refinement"]` | true / true |
| `industry_entrance__maintenance_corridor` | `industry_entrance` | `maintenance_corridor` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `maintenance_corridor__generator_bay_1` | `maintenance_corridor` | `generator_bay_1` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `maintenance_corridor__generator_bay_2` | `maintenance_corridor` | `generator_bay_2` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `maintenance_corridor__generator_bay_3` | `maintenance_corridor` | `generator_bay_3` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `maintenance_corridor__backup_power` | `maintenance_corridor` | `backup_power` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `generator_bay_2__control_corridor` | `generator_bay_2` | `control_corridor` | `door` | 控制室通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `control_corridor__control_room` | `control_corridor` | `control_room` | `door` | 控制室通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `central_square__square_edge` | `central_square` | `square_edge` | `detail` | 整体区域的详情入口 | 广场整体切换到市场、分流出口和设施布局。 | `["area_refinement"]` | true / true |
| `square_edge__square_market` | `square_edge` | `square_market` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `square_market__square_east_alley` | `square_market` | `square_east_alley` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `square_east_alley__square_rail` | `square_east_alley` | `square_rail` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `square_rail__square_arterial` | `square_rail` | `square_arterial` | `climb` | 翻越护栏 | 从护栏位置翻至外侧并向主干道方向逃离。 | `[]` | true / true |
| `square_edge__square_west_alley` | `square_edge` | `square_west_alley` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `square_market__square_fountain` | `square_market` | `square_fountain` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `square_market__square_police_booth` | `square_market` | `square_police_booth` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `square_market__square_radio_steps` | `square_market` | `square_radio_steps` | `stairs` | 广播站台阶 | 从广场市场区域上到广播站台阶。 | `[]` | true / true |
| `square_arterial__street_south` | `square_arterial` | `street_south` | `road` | 广场外主干道接中央大道 | 广场护栏外道路与大道南段的实地接口。 | `[]` | true / true |
| `hospital__hospital_front` | `hospital` | `hospital_front` | `detail` | 整体区域的详情入口 | 医院整体切换到包含正门、后门、院内通道及各科室的完整布局。 | `["area_refinement"]` | true / true |
| `hospital_front__outpatient_front` | `hospital_front` | `outpatient_front` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital_front__hospital_emergency_lane` | `hospital_front` | `hospital_emergency_lane` | `road` | 急诊接近路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital_emergency_lane__emergency_room` | `hospital_emergency_lane` | `emergency_room` | `door` | 急诊入口 | 急诊接近通道经过入口门才进入急诊室。 | `[]` | true / true |
| `hospital_front__hospital_lobby` | `hospital_front` | `hospital_lobby` | `door` | 医院前门与急诊院内路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital_lobby__hospital_corridor` | `hospital_lobby` | `hospital_corridor` | `door` | 医院前门与急诊院内路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital_corridor__emergency_room` | `hospital_corridor` | `emergency_room` | `door` | 医院前门与急诊院内路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital_rear__hospital_rear_lobby` | `hospital_rear` | `hospital_rear_lobby` | `door` | 医院后门及门厅路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital_rear_lobby__hospital_corridor` | `hospital_rear_lobby` | `hospital_corridor` | `door` | 医院后门及门厅路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital_corridor__blood_bank` | `hospital_corridor` | `blood_bank` | `door` | 血库门 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `hospital_corridor__surgical_corridor` | `hospital_corridor` | `surgical_corridor` | `door` | 手术区通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `surgical_corridor__operating_room` | `surgical_corridor` | `operating_room` | `door` | 手术区通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `surgical_corridor__anesthesia_duty_room` | `surgical_corridor` | `anesthesia_duty_room` | `door` | 值班支援通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `square_edge__hospital_rear` | `square_edge` | `hospital_rear` | `road` | 广场边缘至医院后门 | Input 明示医疗组穿过广场边缘抵达后门；此为实地通路，不是场景细化链接。 | `[]` | true / true |
| `school__school_front` | `school` | `school_front` | `detail` | 整体区域的详情入口 | 学校整体切换到完整校园和门外接近位置；入口仍在前门处。 | `["area_refinement"]` | true / true |
| `school_front__school_corridor` | `school_front` | `school_corridor` | `door` | 校园内部通道 | 前门通往校园内部的通道；紧急锁闭事件须将此 Connection 的 enterable 改为 false。 | `["school_front_gate"]` | true / true |
| `school_corridor__school_classroom` | `school_corridor` | `school_classroom` | `door` | 校园内部通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `school_corridor__school_yard` | `school_corridor` | `school_yard` | `road` | 操场至后门内侧 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `school_yard__school_rear` | `school_yard` | `school_rear_inner` | `road` | 操场至后门内侧 | 操场通向学校后门内侧的校内通道，终点仍在校园内，不穿过锁闭铁门。 | `[]` | true / true |
| `school_front__school_dormitory` | `school_front` | `school_dormitory` | `road` | 宿舍至墙边 | 前门通往校园内部的通道；紧急锁闭事件须将此 Connection 的 enterable 改为 false。 | `["school_front_gate"]` | true / true |
| `school_dormitory__school_wall` | `school_dormitory` | `school_wall` | `road` | 宿舍至墙边 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `school_back_lane__school_rear` | `school_back_lane` | `school_rear` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `school_front__school_hospital_lane` | `school_front` | `school_hospital_lane` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `school_hospital_lane__hospital_rear` | `school_hospital_lane` | `hospital_rear` | `road` | 校门至医院后门连接巷 | Input 明示的两处保护目标之间通道。 | `[]` | true / true |
| `slum__slum_entry` | `slum` | `slum_entry` | `detail` | 整体区域的详情入口 | 贫民区整体切换至水塔、北街、学校边缘与后续显露的南侧布局。 | `["area_refinement"]` | true / true |
| `slum_entry__water_tower` | `slum_entry` | `water_tower` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_entry__slum_north` | `slum_entry` | `slum_north` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_entry__slum_deep` | `slum_entry` | `slum_deep` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_entry__slum_school_lane` | `slum_entry` | `slum_school_lane` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_school_lane__school_back_lane` | `slum_school_lane` | `school_back_lane` | `road` | 贫民区边缘至学校后门 | 学生组走到后门的实地接近路线。 | `[]` | true / true |
| `school_wall__slum_school_lane` | `school_wall` | `slum_school_lane` | `climb` | 翻墙通路 | Input 明示两名学生翻墙进入贫民区；不能把校门锁闭解释成此路线不存在。 | `[]` | true / true |
| `rhodes_outpost__outpost_entry` | `rhodes_outpost` | `outpost_entry` | `detail` | 整体区域的详情入口 | 前哨整体切换至指挥、编组与物资布局。 | `["area_refinement"]` | true / true |
| `outpost_entry__command_table` | `outpost_entry` | `command_table` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `outpost_entry__supply_room` | `outpost_entry` | `supply_room` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `outpost_entry__assembly_yard` | `outpost_entry` | `assembly_yard` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `command_tower__tower_entry` | `command_tower` | `tower_entry` | `detail` | 整体区域的详情入口 | 指挥塔整体切换至指挥空间与通讯维护空间。 | `["area_refinement"]` | true / true |
| `tower_entry__tower_command` | `tower_entry` | `tower_command` | `door` | 指挥室门厅 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `tower_entry__tower_corridor` | `tower_entry` | `tower_corridor` | `door` | 中继机房接近路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `tower_corridor__tower_relay` | `tower_corridor` | `tower_relay` | `door` | 中继机房接近路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `outpost_approach__outpost_entry` | `outpost_approach` | `outpost_entry` | `road` | 前哨外至入口 | 从前哨外实际到入口的短途通路，不是 detail 缩放关系。 | `[]` | true / true |
| `city_north_boulevard__gate_north` | `gate_north` | `city_north_boulevard` | `road` | 北部环城大道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_north_wallwalk__city_north_boulevard` | `city_north_boulevard` | `city_north_wallwalk` | `road` | 北部城墙巡道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_north_housing__gate_north` | `gate_north` | `city_north_housing` | `road` | 北部住宅街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_north_housing__industrial` | `industrial` | `city_north_housing` | `road` | 北部住宅街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_north_housing__city_north_boulevard` | `city_north_boulevard` | `city_north_housing` | `road` | 北部住宅街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northwest_housing__city_north_housing` | `city_north_housing` | `city_northwest_housing` | `road` | 西北住宅院落连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northwest_housing__city_north_wallwalk` | `city_north_wallwalk` | `city_northwest_housing` | `road` | 西北住宅院落连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northwest_square__city_north_housing` | `city_north_housing` | `city_northwest_square` | `road` | 西北街心空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northwest_square__city_northwest_housing` | `city_northwest_housing` | `city_northwest_square` | `road` | 西北街心空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northwest_square__gate_west` | `gate_west` | `city_northwest_square` | `road` | 西北街心空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_west_supply__gate_west` | `gate_west` | `city_west_supply` | `road` | 西部供应街连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_west_supply__industrial` | `industrial` | `city_west_supply` | `road` | 西部供应街连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_west_supply__slum` | `slum` | `city_west_supply` | `road` | 西部供应街连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_west_housing__gate_west` | `gate_west` | `city_west_housing` | `road` | 西部工人住宅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_west_housing__city_west_supply` | `city_west_supply` | `city_west_housing` | `road` | 西部工人住宅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_west_wallwalk__gate_west` | `gate_west` | `city_west_wallwalk` | `road` | 西部城墙内沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_west_wallwalk__city_west_housing` | `city_west_housing` | `city_west_wallwalk` | `road` | 西部城墙内沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_west_wallwalk__city_northwest_square` | `city_northwest_square` | `city_west_wallwalk` | `road` | 西部城墙内沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_service_ring__city_west_supply` | `city_west_supply` | `city_service_ring` | `road` | 西南市政支路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_service_ring__slum` | `slum` | `city_service_ring` | `road` | 西南市政支路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_service_ring__school` | `school` | `city_service_ring` | `road` | 西南市政支路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_south_housing__school` | `school` | `city_south_housing` | `road` | 南部住宅街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_south_housing__hospital` | `hospital` | `city_south_housing` | `road` | 南部住宅街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_south_road__hospital` | `hospital` | `city_south_road` | `road` | 南部环城路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_south_road__city_south_housing` | `city_south_housing` | `city_south_road` | `road` | 南部环城路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_south_civic__hospital` | `hospital` | `city_south_civic` | `road` | 南部公共服务区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_south_civic__rhodes_outpost` | `rhodes_outpost` | `city_south_civic` | `road` | 南部公共服务区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_south_civic__city_south_road` | `city_south_road` | `city_south_civic` | `road` | 南部公共服务区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_east_housing__rhodes_outpost` | `rhodes_outpost` | `city_east_housing` | `road` | 东部住宅街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_east_housing__city_south_civic` | `city_south_civic` | `city_east_housing` | `road` | 东部住宅街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_east_service__command_tower` | `command_tower` | `city_east_service` | `road` | 东部设备道路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_east_service__cloud_observation` | `cloud_observation` | `city_east_service` | `road` | 东部设备道路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northeast_housing__cloud_observation` | `cloud_observation` | `city_northeast_housing` | `road` | 东北居民街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northeast_housing__city_east_service` | `city_east_service` | `city_northeast_housing` | `road` | 东北居民街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northeast_wallwalk__city_north_boulevard` | `city_north_boulevard` | `city_northeast_wallwalk` | `road` | 东北城墙内沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northeast_wallwalk__cloud_observation` | `cloud_observation` | `city_northeast_wallwalk` | `road` | 东北城墙内沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_northeast_wallwalk__city_northeast_housing` | `city_northeast_housing` | `city_northeast_wallwalk` | `road` | 东北城墙内沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_southwest_housing__city_service_ring` | `city_service_ring` | `city_southwest_housing` | `road` | 西南居民院落连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_southwest_housing__school` | `school` | `city_southwest_housing` | `road` | 西南居民院落连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_southwest_housing__city_south_housing` | `city_south_housing` | `city_southwest_housing` | `road` | 西南居民院落连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_outer_service__city_north_wallwalk` | `city_north_wallwalk` | `city_outer_service` | `road` | 北部城界维护坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_outer_service__city_northeast_wallwalk` | `city_northeast_wallwalk` | `city_outer_service` | `road` | 北部城界维护坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_outer_apron__north_main_gate` | `north_main_gate` | `north_outer_apron` | `road` | 主闸内侧检验坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_secondary_booth__north_side_gate` | `north_side_gate` | `north_secondary_booth` | `road` | 备用岗亭前连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_secondary_booth__north_outer_apron` | `north_outer_apron` | `north_secondary_booth` | `road` | 备用岗亭前连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_wallwalk__north_side_gate` | `north_side_gate` | `north_wallwalk` | `road` | 检查站西侧巡道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_wallwalk__north_secondary_booth` | `north_secondary_booth` | `north_wallwalk` | `road` | 检查站西侧巡道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_west_lane__north_guard_booth` | `north_guard_booth` | `north_west_lane` | `road` | 岗亭西侧通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_west_lane__north_wallwalk` | `north_wallwalk` | `north_west_lane` | `road` | 岗亭西侧通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_staff_room__north_west_lane` | `north_west_lane` | `north_staff_room` | `door` | 检查站休息室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_staff_room__north_cover` | `north_cover` | `north_staff_room` | `door` | 检查站休息室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_queue_shoulder__north_cover` | `north_cover` | `north_queue_shoulder` | `road` | 队列区西侧空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_queue_shoulder__north_approach` | `north_approach` | `north_queue_shoulder` | `road` | 队列区西侧空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_east_inspection__north_approach` | `north_approach` | `north_east_inspection` | `road` | 东侧检查坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_east_inspection__north_registry` | `north_registry` | `north_east_inspection` | `road` | 东侧检查坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_east_inspection__north_warehouse_rear` | `north_warehouse_rear` | `north_east_inspection` | `road` | 东侧检查坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_queue_turn__north_approach` | `north_approach` | `north_queue_turn` | `road` | 队列区南侧转弯连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_queue_turn__north_queue_shoulder` | `north_queue_shoulder` | `north_queue_turn` | `road` | 队列区南侧转弯连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_queue_turn__north_east_inspection` | `north_east_inspection` | `north_queue_turn` | `road` | 队列区南侧转弯连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_registry_archive__north_registry_desk` | `north_registry_desk` | `north_registry_archive` | `door` | 登记处档案间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `north_warehouse_yard__north_warehouse_rear` | `north_warehouse_rear` | `north_warehouse_yard` | `road` | 仓库外侧卸货坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_west_lane__street_shopfront_west` | `street_shopfront_west` | `street_west_lane` | `door` | 西侧商铺后巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_west_lane__street_mid` | `street_mid` | `street_west_lane` | `road` | 西侧商铺后巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_southwest_walk__street_west_lane` | `street_west_lane` | `street_southwest_walk` | `road` | 大道西南人行带连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_southwest_walk__street_south` | `street_south` | `street_southwest_walk` | `road` | 大道西南人行带连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_south_road__street_south` | `street_south` | `street_south_road` | `road` | 大道南口延伸路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_south_sidewalk__street_southwest_walk` | `street_southwest_walk` | `street_south_sidewalk` | `road` | 南口街角连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_south_sidewalk__street_south_road` | `street_south_road` | `street_south_sidewalk` | `road` | 南口街角连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_east_lane__evac_alley` | `evac_alley` | `street_east_lane` | `road` | 东侧商铺后巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_east_courtyard__evac_alley` | `evac_alley` | `street_east_courtyard` | `road` | 东侧围合院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_east_courtyard__street_east_lane` | `street_east_lane` | `street_east_courtyard` | `road` | 东侧围合院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_north_shop_lane__north_sidewalk` | `north_sidewalk` | `street_north_shop_lane` | `road` | 北段店后巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_north_shop_lane__street_shopfront_east` | `street_shopfront_east` | `street_north_shop_lane` | `door` | 北段店后巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_north_extension__north_sidewalk` | `north_sidewalk` | `street_north_extension` | `road` | 大道北段接近路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_northeast_shop__street_north_shop_lane` | `street_north_shop_lane` | `street_northeast_shop` | `door` | 北段小铺连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `street_northeast_shop__street_north_extension` | `street_north_extension` | `street_northeast_shop` | `door` | 北段小铺连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `clock_upper_store__clock_window_a` | `clock_window_a` | `clock_upper_store` | `door` | 钟楼上部储物间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `clock_upper_store__clock_window_b` | `clock_window_b` | `clock_upper_store` | `door` | 钟楼上部储物间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `clock_service_landing__clock_window_b` | `clock_window_b` | `clock_service_landing` | `door` | 钟楼侧维护平台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `clock_service_landing__clock_upper_store` | `clock_upper_store` | `clock_service_landing` | `road` | 钟楼侧维护平台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `clock_front_court__clock_tower` | `clock_tower` | `clock_front_court` | `road` | 钟楼前南侧空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `clock_front_court__street_south_road` | `street_south_road` | `clock_front_court` | `road` | 钟楼前南侧空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_marshalling__west_entry` | `west_entry` | `west_marshalling` | `road` | 货场调车坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_marshalling__west_ticket` | `west_ticket` | `west_marshalling` | `road` | 货场调车坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_loading_apron__west_loading` | `west_loading` | `west_loading_apron` | `road` | 装卸作业坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_loading_apron__west_office` | `west_office` | `west_loading_apron` | `road` | 装卸作业坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_warehouse_front__west_loading` | `west_loading` | `west_warehouse_front` | `road` | 货栈前场连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_warehouse_front__west_loading_apron` | `west_loading_apron` | `west_warehouse_front` | `road` | 货栈前场连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_warehouse_bay__west_warehouse_front` | `west_warehouse_front` | `west_warehouse_bay` | `door` | 货栈内部连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_crane_lane__west_loading` | `west_loading` | `west_crane_lane` | `road` | 吊车检修侧道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_crane_lane__west_containers` | `west_containers` | `west_crane_lane` | `road` | 吊车检修侧道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_crane_lane__west_warehouse_bay` | `west_warehouse_bay` | `west_crane_lane` | `door` | 吊车检修侧道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_container_row__west_containers` | `west_containers` | `west_container_row` | `road` | 北侧集装箱排连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_container_back__west_container_row` | `west_container_row` | `west_container_back` | `road` | 集装箱背侧通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_container_back__west_crane_lane` | `west_crane_lane` | `west_container_back` | `road` | 集装箱背侧通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_logistics_store__west_ticket` | `west_ticket` | `west_logistics_store` | `door` | 货场工具间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_logistics_store__west_office` | `west_office` | `west_logistics_store` | `door` | 货场工具间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_office_corridor__west_office` | `west_office` | `west_office_corridor` | `door` | 办公区后走廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_office_corridor__west_logistics_store` | `west_logistics_store` | `west_office_corridor` | `road` | 办公区后走廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_staff_parking__west_marshalling` | `west_marshalling` | `west_staff_parking` | `road` | 货场职工停车坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_staff_parking__west_logistics_store` | `west_logistics_store` | `west_staff_parking` | `door` | 货场职工停车坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_weighbridge__west_entry` | `west_entry` | `west_weighbridge` | `road` | 入口称重通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_weighbridge__west_fence` | `west_fence` | `west_weighbridge` | `road` | 入口称重通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_road_shoulder__west_entry` | `west_entry` | `west_road_shoulder` | `road` | 货场接近路边连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `west_road_shoulder__west_weighbridge` | `west_weighbridge` | `west_road_shoulder` | `road` | 货场接近路边连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_workshop__industry_entrance` | `industry_entrance` | `industry_workshop` | `door` | 维修车间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_tool_store__industry_workshop` | `industry_workshop` | `industry_tool_store` | `door` | 维修工具库连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_tool_store__maintenance_corridor` | `maintenance_corridor` | `industry_tool_store` | `door` | 维修工具库连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_north_gantry__generator_bay_1` | `generator_bay_1` | `industry_north_gantry` | `road` | 机组北侧栈道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_north_gantry__industry_tool_store` | `industry_tool_store` | `industry_north_gantry` | `road` | 机组北侧栈道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_vent_hall__industry_north_gantry` | `industry_north_gantry` | `industry_vent_hall` | `road` | 通风设备间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_vent_hall__generator_bay_1` | `generator_bay_1` | `industry_vent_hall` | `road` | 通风设备间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_fuel_apron__industry_entrance` | `industry_entrance` | `industry_fuel_apron` | `road` | 备用机燃料接近坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_fuel_apron__backup_power` | `backup_power` | `industry_fuel_apron` | `road` | 备用机燃料接近坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_switchyard__industry_fuel_apron` | `industry_fuel_apron` | `industry_switchyard` | `road` | 配电维护坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_switchyard__backup_power` | `backup_power` | `industry_switchyard` | `road` | 配电维护坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_cooling_loop__backup_power` | `backup_power` | `industry_cooling_loop` | `road` | 冷却设施外沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_cooling_loop__generator_bay_3` | `generator_bay_3` | `industry_cooling_loop` | `road` | 冷却设施外沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_cooling_loop__industry_switchyard` | `industry_switchyard` | `industry_cooling_loop` | `road` | 冷却设施外沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_east_service__generator_bay_2` | `generator_bay_2` | `industry_east_service` | `road` | 机组东侧维护路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_east_service__generator_bay_3` | `generator_bay_3` | `industry_east_service` | `road` | 机组东侧维护路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_east_service__control_room` | `control_room` | `industry_east_service` | `road` | 机组东侧维护路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_service_annex__control_corridor` | `control_corridor` | `industry_service_annex` | `door` | 控制区附属机房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_service_annex__control_room` | `control_room` | `industry_service_annex` | `door` | 控制区附属机房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_control_archive__control_room` | `control_room` | `industry_control_archive` | `door` | 控制区资料间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_control_archive__industry_service_annex` | `industry_service_annex` | `industry_control_archive` | `door` | 控制区资料间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_crew_room__control_room` | `control_room` | `industry_crew_room` | `door` | 维护班休息间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_pipe_yard__industry_cooling_loop` | `industry_cooling_loop` | `industry_pipe_yard` | `road` | 冷却管线场连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `industry_exhaust_base__industry_pipe_yard` | `industry_pipe_yard` | `industry_exhaust_base` | `road` | 排热设施外围底坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_colonnade__square_edge` | `square_edge` | `square_colonnade` | `road` | 广场西侧廊檐连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_colonnade__square_west_alley` | `square_west_alley` | `square_colonnade` | `road` | 广场西侧廊檐连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_market_storage__square_market` | `square_market` | `square_market_storage` | `door` | 市场后侧货棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_market_storage__square_west_alley` | `square_west_alley` | `square_market_storage` | `road` | 市场后侧货棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_broadcast_room__square_radio_steps` | `square_radio_steps` | `square_broadcast_room` | `door` | 广播站值班室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_broadcast_room__square_market_storage` | `square_market_storage` | `square_broadcast_room` | `door` | 广播站值班室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_west_walk__square_colonnade` | `square_colonnade` | `square_west_walk` | `road` | 广场西南步道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_west_walk__square_edge` | `square_edge` | `square_west_walk` | `road` | 广场西南步道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_west_walk__square_police_booth` | `square_police_booth` | `square_west_walk` | `road` | 广场西南步道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_south_promenade__square_police_booth` | `square_police_booth` | `square_south_promenade` | `road` | 广场南侧步道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_south_promenade__square_fountain` | `square_fountain` | `square_south_promenade` | `road` | 广场南侧步道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_fountain_apron__square_fountain` | `square_fountain` | `square_fountain_apron` | `road` | 喷泉南侧铺地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_fountain_apron__square_south_promenade` | `square_south_promenade` | `square_fountain_apron` | `road` | 喷泉南侧铺地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_east_market__square_fountain` | `square_fountain` | `square_east_market` | `road` | 市场东南铺地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_east_market__square_east_alley` | `square_east_alley` | `square_east_market` | `road` | 市场东南铺地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_east_market__square_fountain_apron` | `square_fountain_apron` | `square_east_market` | `road` | 市场东南铺地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_east_steps__square_east_market` | `square_east_market` | `square_east_steps` | `road` | 广场东南矮台阶连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_east_steps__square_rail` | `square_rail` | `square_east_steps` | `road` | 广场东南矮台阶连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_arterial_shoulder__square_arterial` | `square_arterial` | `square_arterial_shoulder` | `road` | 主干道路肩连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_goods_bay__square_west_alley` | `square_west_alley` | `square_goods_bay` | `road` | 西侧卸货小院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_goods_bay__square_colonnade` | `square_colonnade` | `square_goods_bay` | `road` | 西侧卸货小院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_arcade__square_goods_bay` | `square_goods_bay` | `square_arcade` | `road` | 广场外围连廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_arcade__square_colonnade` | `square_colonnade` | `square_arcade` | `road` | 广场外围连廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_south_entrance__square_west_walk` | `square_west_walk` | `square_south_entrance` | `road` | 广场南侧外缘连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `square_south_entrance__square_south_promenade` | `square_south_promenade` | `square_south_entrance` | `road` | 广场南侧外缘连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_triage__emergency_room` | `emergency_room` | `hospital_triage` | `door` | 急诊分诊区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_triage__hospital_emergency_lane` | `hospital_emergency_lane` | `hospital_triage` | `door` | 急诊分诊区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_waiting__hospital_triage` | `hospital_triage` | `hospital_waiting` | `door` | 急诊候诊区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_waiting__outpatient_front` | `outpatient_front` | `hospital_waiting` | `door` | 急诊候诊区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_registration__hospital_front` | `hospital_front` | `hospital_registration` | `door` | 门诊登记门厅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_outpatient_lobby__outpatient_front` | `outpatient_front` | `hospital_outpatient_lobby` | `door` | 门诊楼门厅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_outpatient_lobby__hospital_registration` | `hospital_registration` | `hospital_outpatient_lobby` | `door` | 门诊楼门厅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_pharmacy__hospital_outpatient_lobby` | `hospital_outpatient_lobby` | `hospital_pharmacy` | `door` | 门诊药房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_pharmacy__outpatient_front` | `outpatient_front` | `hospital_pharmacy` | `door` | 门诊药房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_ward_corridor__blood_bank` | `blood_bank` | `hospital_ward_corridor` | `door` | 住院病区走廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_ward_corridor__operating_room` | `operating_room` | `hospital_ward_corridor` | `door` | 住院病区走廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_ward__hospital_ward_corridor` | `hospital_ward_corridor` | `hospital_ward` | `door` | 住院病房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_ward__emergency_room` | `emergency_room` | `hospital_ward` | `door` | 住院病房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_recovery__hospital_ward_corridor` | `hospital_ward_corridor` | `hospital_recovery` | `door` | 术后观察室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_recovery__operating_room` | `operating_room` | `hospital_recovery` | `door` | 术后观察室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_sterile_room__operating_room` | `operating_room` | `hospital_sterile_room` | `door` | 器械消毒间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_sterile_room__anesthesia_duty_room` | `anesthesia_duty_room` | `hospital_sterile_room` | `door` | 器械消毒间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_staff_wash__hospital_sterile_room` | `hospital_sterile_room` | `hospital_staff_wash` | `door` | 医护清洁间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_staff_wash__hospital_recovery` | `hospital_recovery` | `hospital_staff_wash` | `door` | 医护清洁间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_logistics_room__hospital_rear` | `hospital_rear` | `hospital_logistics_room` | `door` | 后勤接收间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_logistics_room__anesthesia_duty_room` | `anesthesia_duty_room` | `hospital_logistics_room` | `door` | 后勤接收间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_service_yard__hospital_rear` | `hospital_rear` | `hospital_service_yard` | `road` | 医院后勤外坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `hospital_service_yard__hospital_logistics_room` | `hospital_logistics_room` | `hospital_service_yard` | `door` | 医院后勤外坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_classroom_east__school_classroom` | `school_classroom` | `school_classroom_east` | `door` | 东侧教室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_staff_room__school_classroom` | `school_classroom` | `school_staff_room` | `door` | 教职员办公室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_staff_room__school_corridor` | `school_corridor` | `school_staff_room` | `door` | 教职员办公室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_headmaster_room__school_corridor` | `school_corridor` | `school_headmaster_room` | `door` | 校务办公室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_headmaster_room__school_staff_room` | `school_staff_room` | `school_headmaster_room` | `door` | 校务办公室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_library__school_staff_room` | `school_staff_room` | `school_library` | `door` | 校内图书室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_library__school_classroom_east` | `school_classroom_east` | `school_library` | `door` | 校内图书室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_garden__school_wall` | `school_wall` | `school_garden` | `road` | 操场南侧花坛步道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_canteen__school_dormitory` | `school_dormitory` | `school_canteen` | `door` | 学生食堂连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_canteen__school_wall` | `school_wall` | `school_canteen` | `door` | 学生食堂连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_dorm_annex__school_dormitory` | `school_dormitory` | `school_dorm_annex` | `door` | 宿舍附属走廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_dorm_annex__school_canteen` | `school_canteen` | `school_dorm_annex` | `door` | 宿舍附属走廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_bike_stand__school_hospital_lane` | `school_hospital_lane` | `school_bike_stand` | `road` | 前门外车棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_front_facade__school_front` | `school_front` | `school_front_facade` | `road` | 前门外沿街地带连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_front_facade__school_bike_stand` | `school_bike_stand` | `school_front_facade` | `road` | 前门外沿街地带连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_west_court__slum_deep` | `slum_deep` | `slum_west_court` | `road` | 西侧居民院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_north_stairs__slum_north` | `slum_north` | `slum_north_stairs` | `road` | 北侧坡阶连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_north_stairs__slum_deep` | `slum_deep` | `slum_north_stairs` | `road` | 北侧坡阶连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_north_stairs__slum_west_court` | `slum_west_court` | `slum_north_stairs` | `road` | 北侧坡阶连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_north_tenement__slum_north` | `slum_north` | `slum_north_tenement` | `door` | 北部旧住宅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_north_tenement__slum_north_stairs` | `slum_north_stairs` | `slum_north_tenement` | `door` | 北部旧住宅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_north_passage__slum_north_tenement` | `slum_north_tenement` | `slum_north_passage` | `road` | 北部住宅背巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_north_passage__slum_north` | `slum_north` | `slum_north_passage` | `road` | 北部住宅背巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_pump_court__slum_north` | `slum_north` | `slum_pump_court` | `road` | 水塔北侧泵坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_pump_court__water_tower` | `water_tower` | `slum_pump_court` | `road` | 水塔北侧泵坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_pump_court__slum_north_passage` | `slum_north_passage` | `slum_pump_court` | `road` | 水塔北侧泵坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_west_bend__slum_west_court` | `slum_west_court` | `slum_west_bend` | `road` | 西侧弯巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_west_bend__slum_deep` | `slum_deep` | `slum_west_bend` | `road` | 西侧弯巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_south_court__slum_deep` | `slum_deep` | `slum_south_court` | `road` | 学校方向居民院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_south_court__slum_school_lane` | `slum_school_lane` | `slum_south_court` | `road` | 学校方向居民院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_south_court__slum_west_bend` | `slum_west_bend` | `slum_south_court` | `road` | 学校方向居民院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_water_shadow__water_tower` | `water_tower` | `slum_water_shadow` | `road` | 水塔东侧狭巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_water_shadow__slum_pump_court` | `slum_pump_court` | `slum_water_shadow` | `road` | 水塔东侧狭巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_roof_access__slum_water_shadow` | `slum_water_shadow` | `slum_roof_access` | `stairs` | 北部高台通路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_roof_access__slum_north_passage` | `slum_north_passage` | `slum_roof_access` | `stairs` | 北部高台通路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_rubble_yard__slum_west_court` | `slum_west_court` | `slum_rubble_yard` | `road` | 西侧旧拆迁空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_rubble_yard__slum_west_bend` | `slum_west_bend` | `slum_rubble_yard` | `road` | 西侧旧拆迁空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_tenement_hall__slum_west_bend` | `slum_west_bend` | `slum_tenement_hall` | `door` | 西南住宅门厅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_tenement_hall__slum_south_court` | `slum_south_court` | `slum_tenement_hall` | `door` | 西南住宅门厅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_medical__outpost_entry` | `outpost_entry` | `outpost_medical` | `door` | 前哨医疗准备间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_medical__assembly_yard` | `assembly_yard` | `outpost_medical` | `door` | 前哨医疗准备间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_workbench__command_table` | `command_table` | `outpost_workbench` | `road` | 工程准备棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_workbench__assembly_yard` | `assembly_yard` | `outpost_workbench` | `road` | 工程准备棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_dispatch__command_table` | `command_table` | `outpost_dispatch` | `door` | 任务协调间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_dispatch__outpost_workbench` | `outpost_workbench` | `outpost_dispatch` | `door` | 任务协调间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_comms__command_table` | `command_table` | `outpost_comms` | `door` | 前哨通讯间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_comms__supply_room` | `supply_room` | `outpost_comms` | `door` | 前哨通讯间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_comms__outpost_dispatch` | `outpost_dispatch` | `outpost_comms` | `door` | 前哨通讯间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_garage__outpost_entry` | `outpost_entry` | `outpost_garage` | `road` | 前哨车棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_garage__supply_room` | `supply_room` | `outpost_garage` | `road` | 前哨车棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_supply_loading__supply_room` | `supply_room` | `outpost_supply_loading` | `road` | 物资装卸口连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_supply_loading__outpost_garage` | `outpost_garage` | `outpost_supply_loading` | `road` | 物资装卸口连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_staff_shelter__outpost_medical` | `outpost_medical` | `outpost_staff_shelter` | `door` | 人员休息棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_staff_shelter__assembly_yard` | `assembly_yard` | `outpost_staff_shelter` | `door` | 人员休息棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_briefing__assembly_yard` | `assembly_yard` | `outpost_briefing` | `road` | 编组区南侧空坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_briefing__outpost_staff_shelter` | `outpost_staff_shelter` | `outpost_briefing` | `road` | 编组区南侧空坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_archive__outpost_dispatch` | `outpost_dispatch` | `outpost_archive` | `door` | 指挥资料间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_archive__outpost_comms` | `outpost_comms` | `outpost_archive` | `door` | 指挥资料间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_perimeter__outpost_approach` | `outpost_approach` | `outpost_perimeter` | `road` | 前哨西侧外沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost_perimeter__outpost_medical` | `outpost_medical` | `outpost_perimeter` | `door` | 前哨西侧外沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_security__tower_entry` | `tower_entry` | `tower_security` | `door` | 指挥塔门卫室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_service__tower_security` | `tower_security` | `tower_service` | `door` | 指挥塔后勤通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_service__tower_corridor` | `tower_corridor` | `tower_service` | `road` | 指挥塔后勤通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_power_room__tower_corridor` | `tower_corridor` | `tower_power_room` | `door` | 塔内供电室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_switching__tower_relay` | `tower_relay` | `tower_switching` | `door` | 通讯配线间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_switching__tower_power_room` | `tower_power_room` | `tower_switching` | `door` | 通讯配线间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_records__tower_command` | `tower_command` | `tower_records` | `door` | 指挥档案室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_records__tower_relay` | `tower_relay` | `tower_records` | `door` | 指挥档案室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_staff_office__tower_command` | `tower_command` | `tower_staff_office` | `door` | 参谋工作间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_staff_office__tower_records` | `tower_records` | `tower_staff_office` | `door` | 参谋工作间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_stairs__tower_entry` | `tower_entry` | `tower_stairs` | `stairs` | 塔内上行梯道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_stairs__tower_command` | `tower_command` | `tower_stairs` | `door` | 塔内上行梯道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_landing__tower_stairs` | `tower_stairs` | `tower_landing` | `road` | 上部梯道平台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_landing__tower_entry` | `tower_entry` | `tower_landing` | `stairs` | 上部梯道平台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_roof__tower_landing` | `tower_landing` | `tower_roof` | `stairs` | 指挥塔外沿平台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_antenna__tower_roof` | `tower_roof` | `tower_antenna` | `road` | 天线维护坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `tower_antenna__tower_stairs` | `tower_stairs` | `tower_antenna` | `stairs` | 天线维护坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_garden__school_rear_inner` | `school_rear_inner` | `school_garden` | `road` | 操场南侧花坛步道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_playing_field__school_rear_inner` | `school_rear_inner` | `school_playing_field` | `road` | 操场东南铺地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `school_rear_inner__school_rear` | `school_rear_inner` | `school_rear` | `passage` | 学校后门铁栏小件递送间隙 | 锁闭铁门的栏隙只允许纸条等小件直接递送，不允许人物、车辆或大型物品穿越；enterable=true 仅表示小件通路可用，不表示后门已开。 | `["small_items_only","through_bars","school_rear_gate"]` | true / true |

```mermaid
flowchart LR
  subgraph chernobog ["切城（切尔诺伯格）<br/>chernobog"]
    G_gate_north{{"北门<br/>gate_north<br/>(0, -1)"}}
    G_gate_west{{"西门<br/>gate_west<br/>(-2, 0)"}}
    G_industrial{{"工业区<br/>industrial<br/>(-1, 0)"}}
    G_main_street{{"中央大道<br/>main_street<br/>(0, 0)"}}
    G_central_square{{"中央广场<br/>central_square<br/>(0, 1)"}}
    G_slum{{"贫民区<br/>slum<br/>(-1, 1)"}}
    G_school{{"乌萨斯学校<br/>school<br/>(-1, 2)"}}
    G_hospital{{"市立医院<br/>hospital<br/>(0, 2)"}}
    G_rhodes_outpost{{"罗德岛前哨<br/>rhodes_outpost<br/>(1, 1)"}}
    G_command_tower{{"指挥塔<br/>command_tower<br/>(1, 0)"}}
    G_cloud_observation{{"城郊观云点<br/>cloud_observation<br/>(1, -1)"}}
    G_city_north_boulevard{{"北部环城大道<br/>city_north_boulevard<br/>(0, -2)"}}
    G_city_north_wallwalk{{"北部城墙巡道<br/>city_north_wallwalk<br/>(0, -3)"}}
    G_city_north_housing{{"北部住宅街坊<br/>city_north_housing<br/>(-1, -1)"}}
    G_city_northwest_housing{{"西北住宅院落<br/>city_northwest_housing<br/>(-1, -2)"}}
    G_city_northwest_square{{"西北街心空地<br/>city_northwest_square<br/>(-2, -1)"}}
    G_city_west_supply{{"西部供应街<br/>city_west_supply<br/>(-2, 1)"}}
    G_city_west_housing{{"西部工人住宅<br/>city_west_housing<br/>(-3, 1)"}}
    G_city_west_wallwalk{{"西部城墙内沿<br/>city_west_wallwalk<br/>(-3, 0)"}}
    G_city_service_ring{{"西南市政支路<br/>city_service_ring<br/>(-2, 2)"}}
    G_city_south_housing{{"南部住宅街坊<br/>city_south_housing<br/>(-1, 3)"}}
    G_city_south_road{{"南部环城路<br/>city_south_road<br/>(0, 3)"}}
    G_city_south_civic{{"南部公共服务区<br/>city_south_civic<br/>(1, 2)"}}
    G_city_east_housing{{"东部住宅街坊<br/>city_east_housing<br/>(2, 1)"}}
    G_city_east_service{{"东部设备道路<br/>city_east_service<br/>(2, -1)"}}
    G_city_northeast_housing{{"东北居民街坊<br/>city_northeast_housing<br/>(2, -2)"}}
    G_city_northeast_wallwalk{{"东北城墙内沿<br/>city_northeast_wallwalk<br/>(1, -2)"}}
    G_city_southwest_housing{{"西南居民院落<br/>city_southwest_housing<br/>(-2, 3)"}}
    G_city_outer_service{{"北部城界维护坪<br/>city_outer_service<br/>(1, -3)"}}
  end
  subgraph north_gate_detail ["北门检查站详情<br/>north_gate_detail"]
    G_north_approach{{"检查站门前队列区<br/>north_approach<br/>(0, 2)"}}
    G_north_checkpoint{{"检查站场内<br/>north_checkpoint<br/>(0, 1)"}}
    G_north_guard_booth{{"北门岗亭<br/>north_guard_booth<br/>(-1, 1)"}}
    G_north_cover{{"检查站掩体<br/>north_cover<br/>(-1, 2)"}}
    G_north_registry{{"登记处临街室<br/>north_registry<br/>(1, 1)"}}
    G_north_registry_desk{{"登记桌位<br/>north_registry_desk<br/>(1, 0)"}}
    G_north_main_gate{{"北门主闸<br/>north_main_gate<br/>(0, 0)"}}
    G_north_side_gate{{"北门侧闸<br/>north_side_gate<br/>(-1, 0)"}}
    G_north_warehouse_rear{{"检查站仓库后门<br/>north_warehouse_rear<br/>(2, 1)"}}
    G_north_warehouse{{"检查站物资仓库<br/>north_warehouse<br/>(2, 0)"}}
    G_north_outer_apron{{"主闸内侧检验坪<br/>north_outer_apron<br/>(0, -1)"}}
    G_north_secondary_booth{{"备用岗亭前<br/>north_secondary_booth<br/>(-1, -1)"}}
    G_north_wallwalk{{"检查站西侧巡道<br/>north_wallwalk<br/>(-2, 0)"}}
    G_north_west_lane{{"岗亭西侧通道<br/>north_west_lane<br/>(-2, 1)"}}
    G_north_staff_room{{"检查站休息室<br/>north_staff_room<br/>(-2, 2)"}}
    G_north_queue_shoulder{{"队列区西侧空地<br/>north_queue_shoulder<br/>(-1, 3)"}}
    G_north_east_inspection{{"东侧检查坪<br/>north_east_inspection<br/>(1, 2)"}}
    G_north_queue_turn{{"队列区南侧转弯<br/>north_queue_turn<br/>(0, 3)"}}
    G_north_registry_archive{{"登记处档案间<br/>north_registry_archive<br/>(2, -1)"}}
    G_north_warehouse_yard{{"仓库外侧卸货坪<br/>north_warehouse_yard<br/>(3, 0)"}}
  end
  subgraph street_detail ["中央大道详情<br/>street_detail"]
    G_street_south{{"中央大道南段<br/>street_south<br/>(0, 2)"}}
    G_street_mid{{"中央大道中段<br/>street_mid<br/>(0, 1)"}}
    G_street_junction{{"大道与检查站路口<br/>street_junction<br/>(0, 0)"}}
    G_north_sidewalk{{"向北人行道<br/>north_sidewalk<br/>(0, -1)"}}
    G_street_shopfront_west{{"大道西侧商铺<br/>street_shopfront_west<br/>(-1, 0)"}}
    G_street_shopfront_east{{"大道东侧商铺<br/>street_shopfront_east<br/>(1, 0)"}}
    G_lamp_exposure{{"钟楼下路灯暴露区<br/>lamp_exposure<br/>(1, 1)"}}
    G_evac_alley{{"避险巷子<br/>evac_alley<br/>(2, 1)"}}
    G_clock_tower{{"钟楼门厅<br/>clock_tower<br/>(1, 2)"}}
    G_clock_stairs{{"钟楼内部梯道<br/>clock_stairs<br/>(2, 2)"}}
    G_clock_window_a{{"钟楼第一射击窗口<br/>clock_window_a<br/>(2, 3)"}}
    G_clock_window_b{{"钟楼另一射击窗口<br/>clock_window_b<br/>(3, 2)"}}
    G_street_west_lane{{"西侧商铺后巷<br/>street_west_lane<br/>(-1, 1)"}}
    G_street_southwest_walk{{"大道西南人行带<br/>street_southwest_walk<br/>(-1, 2)"}}
    G_street_south_road{{"大道南口延伸路<br/>street_south_road<br/>(0, 3)"}}
    G_street_south_sidewalk{{"南口街角<br/>street_south_sidewalk<br/>(-1, 3)"}}
    G_street_east_lane{{"东侧商铺后巷<br/>street_east_lane<br/>(3, 0)"}}
    G_street_east_courtyard{{"东侧围合院地<br/>street_east_courtyard<br/>(3, 1)"}}
    G_street_north_shop_lane{{"北段店后巷<br/>street_north_shop_lane<br/>(1, -1)"}}
    G_street_north_extension{{"大道北段接近路<br/>street_north_extension<br/>(0, -2)"}}
    G_street_northeast_shop{{"北段小铺<br/>street_northeast_shop<br/>(1, -2)"}}
    G_clock_upper_store{{"钟楼上部储物间<br/>clock_upper_store<br/>(3, 3)"}}
    G_clock_service_landing{{"钟楼侧维护平台<br/>clock_service_landing<br/>(4, 2)"}}
    G_clock_front_court{{"钟楼前南侧空地<br/>clock_front_court<br/>(1, 3)"}}
  end
  subgraph west_gate_detail ["西门货运区详情<br/>west_gate_detail"]
    G_west_entry{{"货运区接近道路<br/>west_entry<br/>(0, 0)"}}
    G_west_gate{{"西门货运闸口<br/>west_gate<br/>(1, 0)"}}
    G_west_fence{{"货运闸口栅栏<br/>west_fence<br/>(1, -1)"}}
    G_west_yard{{"货场通道<br/>west_yard<br/>(2, 0)"}}
    G_west_containers{{"集装箱间<br/>west_containers<br/>(2, -1)"}}
    G_west_loading{{"装卸区<br/>west_loading<br/>(3, 0)"}}
    G_west_ticket{{"货运验票亭<br/>west_ticket<br/>(1, 1)"}}
    G_west_office{{"货场经理办公室<br/>west_office<br/>(2, 1)"}}
    G_west_marshalling{{"货场调车坪<br/>west_marshalling<br/>(0, 1)"}}
    G_west_loading_apron{{"装卸作业坪<br/>west_loading_apron<br/>(3, 1)"}}
    G_west_warehouse_front{{"货栈前场<br/>west_warehouse_front<br/>(4, 0)"}}
    G_west_warehouse_bay{{"货栈内部<br/>west_warehouse_bay<br/>(4, -1)"}}
    G_west_crane_lane{{"吊车检修侧道<br/>west_crane_lane<br/>(3, -1)"}}
    G_west_container_row{{"北侧集装箱排<br/>west_container_row<br/>(2, -2)"}}
    G_west_container_back{{"集装箱背侧通道<br/>west_container_back<br/>(3, -2)"}}
    G_west_logistics_store{{"货场工具间<br/>west_logistics_store<br/>(1, 2)"}}
    G_west_office_corridor{{"办公区后走廊<br/>west_office_corridor<br/>(2, 2)"}}
    G_west_staff_parking{{"货场职工停车坪<br/>west_staff_parking<br/>(0, 2)"}}
    G_west_weighbridge{{"入口称重通道<br/>west_weighbridge<br/>(0, -1)"}}
    G_west_road_shoulder{{"货场接近路边<br/>west_road_shoulder<br/>(-1, 0)"}}
  end
  subgraph industrial_detail ["工业区引擎维护空间<br/>industrial_detail"]
    G_industry_entrance{{"工业区维护入口<br/>industry_entrance<br/>(0, 0)"}}
    G_maintenance_corridor{{"检修廊道<br/>maintenance_corridor<br/>(1, 0)"}}
    G_generator_bay_1{{"一号机组工位<br/>generator_bay_1<br/>(2, -1)"}}
    G_generator_bay_2{{"二号机组工位<br/>generator_bay_2<br/>(2, 0)"}}
    G_generator_bay_3{{"三号机组工位<br/>generator_bay_3<br/>(1, 1)"}}
    G_backup_power{{"备用发电机位<br/>backup_power<br/>(0, 1)"}}
    G_control_corridor{{"控制室外通道<br/>control_corridor<br/>(3, 0)"}}
    G_control_room{{"中央控制室<br/>control_room<br/>(3, 1)"}}
    G_industry_workshop{{"维修车间<br/>industry_workshop<br/>(0, -1)"}}
    G_industry_tool_store{{"维修工具库<br/>industry_tool_store<br/>(1, -1)"}}
    G_industry_north_gantry{{"机组北侧栈道<br/>industry_north_gantry<br/>(2, -2)"}}
    G_industry_vent_hall{{"通风设备间<br/>industry_vent_hall<br/>(3, -2)"}}
    G_industry_fuel_apron{{"备用机燃料接近坪<br/>industry_fuel_apron<br/>(-1, 1)"}}
    G_industry_switchyard{{"配电维护坪<br/>industry_switchyard<br/>(-1, 2)"}}
    G_industry_cooling_loop{{"冷却设施外沿<br/>industry_cooling_loop<br/>(0, 2)"}}
    G_industry_east_service{{"机组东侧维护路<br/>industry_east_service<br/>(2, 1)"}}
    G_industry_service_annex{{"控制区附属机房<br/>industry_service_annex<br/>(4, 0)"}}
    G_industry_control_archive{{"控制区资料间<br/>industry_control_archive<br/>(4, 1)"}}
    G_industry_crew_room{{"维护班休息间<br/>industry_crew_room<br/>(3, 2)"}}
    G_industry_pipe_yard{{"冷却管线场<br/>industry_pipe_yard<br/>(0, 3)"}}
    G_industry_exhaust_base{{"排热设施外围底坪<br/>industry_exhaust_base<br/>(1, 3)"}}
  end
  subgraph square_detail ["中央广场详情<br/>square_detail"]
    G_square_edge{{"广场边缘<br/>square_edge<br/>(0, 0)"}}
    G_square_market{{"晨间集市<br/>square_market<br/>(1, 0)"}}
    G_square_west_alley{{"广场西侧巷口<br/>square_west_alley<br/>(0, -1)"}}
    G_square_east_alley{{"广场东侧巷口<br/>square_east_alley<br/>(2, 0)"}}
    G_square_fountain{{"喷泉池边<br/>square_fountain<br/>(1, 1)"}}
    G_square_police_booth{{"广场警务亭<br/>square_police_booth<br/>(0, 1)"}}
    G_square_radio_steps{{"广播站台阶<br/>square_radio_steps<br/>(2, -1)"}}
    G_square_rail{{"广场东侧护栏<br/>square_rail<br/>(3, 0)"}}
    G_square_arterial{{"护栏外主干道接驳处<br/>square_arterial<br/>(3, -1)"}}
    G_square_colonnade{{"广场西侧廊檐<br/>square_colonnade<br/>(-1, 0)"}}
    G_square_market_storage{{"市场后侧货棚<br/>square_market_storage<br/>(1, -1)"}}
    G_square_broadcast_room{{"广播站值班室<br/>square_broadcast_room<br/>(2, -2)"}}
    G_square_west_walk{{"广场西南步道<br/>square_west_walk<br/>(-1, 1)"}}
    G_square_south_promenade{{"广场南侧步道<br/>square_south_promenade<br/>(0, 2)"}}
    G_square_fountain_apron{{"喷泉南侧铺地<br/>square_fountain_apron<br/>(1, 2)"}}
    G_square_east_market{{"市场东南铺地<br/>square_east_market<br/>(2, 1)"}}
    G_square_east_steps{{"广场东南矮台阶<br/>square_east_steps<br/>(3, 1)"}}
    G_square_arterial_shoulder{{"主干道路肩<br/>square_arterial_shoulder<br/>(4, -1)"}}
    G_square_goods_bay{{"西侧卸货小院<br/>square_goods_bay<br/>(-1, -1)"}}
    G_square_arcade{{"广场外围连廊<br/>square_arcade<br/>(-2, 0)"}}
    G_square_south_entrance{{"广场南侧外缘<br/>square_south_entrance<br/>(-1, 2)"}}
  end
  subgraph hospital_detail ["市立医院详情<br/>hospital_detail"]
    G_hospital_front{{"医院正门前场<br/>hospital_front<br/>(0, 0)"}}
    G_outpatient_front{{"门诊楼前停车区<br/>outpatient_front<br/>(-1, 0)"}}
    G_hospital_emergency_lane{{"急诊接近通道<br/>hospital_emergency_lane<br/>(0, 1)"}}
    G_hospital_lobby{{"医院前门厅<br/>hospital_lobby<br/>(1, 0)"}}
    G_hospital_corridor{{"院内医疗走廊<br/>hospital_corridor<br/>(1, 1)"}}
    G_hospital_rear{{"医院后门外<br/>hospital_rear<br/>(3, 0)"}}
    G_hospital_rear_lobby{{"医院后门厅<br/>hospital_rear_lobby<br/>(2, 0)"}}
    G_emergency_room{{"急诊室<br/>emergency_room<br/>(0, 2)"}}
    G_blood_bank{{"血库<br/>blood_bank<br/>(1, 2)"}}
    G_surgical_corridor{{"手术区前通道<br/>surgical_corridor<br/>(2, 1)"}}
    G_operating_room{{"手术室<br/>operating_room<br/>(2, 2)"}}
    G_anesthesia_duty_room{{"麻醉科值班室<br/>anesthesia_duty_room<br/>(3, 1)"}}
    G_hospital_triage{{"急诊分诊区<br/>hospital_triage<br/>(-1, 2)"}}
    G_hospital_waiting{{"急诊候诊区<br/>hospital_waiting<br/>(-1, 1)"}}
    G_hospital_registration{{"门诊登记门厅<br/>hospital_registration<br/>(0, -1)"}}
    G_hospital_outpatient_lobby{{"门诊楼门厅<br/>hospital_outpatient_lobby<br/>(-1, -1)"}}
    G_hospital_pharmacy{{"门诊药房<br/>hospital_pharmacy<br/>(-2, 0)"}}
    G_hospital_ward_corridor{{"住院病区走廊<br/>hospital_ward_corridor<br/>(1, 3)"}}
    G_hospital_ward{{"住院病房<br/>hospital_ward<br/>(0, 3)"}}
    G_hospital_recovery{{"术后观察室<br/>hospital_recovery<br/>(2, 3)"}}
    G_hospital_sterile_room{{"器械消毒间<br/>hospital_sterile_room<br/>(3, 2)"}}
    G_hospital_staff_wash{{"医护清洁间<br/>hospital_staff_wash<br/>(3, 3)"}}
    G_hospital_logistics_room{{"后勤接收间<br/>hospital_logistics_room<br/>(4, 0)"}}
    G_hospital_service_yard{{"医院后勤外坪<br/>hospital_service_yard<br/>(4, -1)"}}
  end
  subgraph school_detail ["乌萨斯学校详情<br/>school_detail"]
    G_school_front{{"学校前门<br/>school_front<br/>(0, 0)"}}
    G_school_corridor{{"学校走廊<br/>school_corridor<br/>(1, 0)"}}
    G_school_classroom{{"学校教室<br/>school_classroom<br/>(2, 0)"}}
    G_school_yard{{"学校操场<br/>school_yard<br/>(1, 1)"}}
    G_school_rear{{"学校后门外侧<br/>school_rear<br/>(2, 1)"}}
    G_school_dormitory{{"学校宿舍<br/>school_dormitory<br/>(0, 1)"}}
    G_school_wall{{"校园翻墙位置<br/>school_wall<br/>(0, 2)"}}
    G_school_back_lane{{"学校后门外接近巷<br/>school_back_lane<br/>(3, 1)"}}
    G_school_hospital_lane{{"学校与医院连接巷<br/>school_hospital_lane<br/>(-1, 0)"}}
    G_school_classroom_east{{"东侧教室<br/>school_classroom_east<br/>(3, 0)"}}
    G_school_staff_room{{"教职员办公室<br/>school_staff_room<br/>(2, -1)"}}
    G_school_headmaster_room{{"校务办公室<br/>school_headmaster_room<br/>(1, -1)"}}
    G_school_library{{"校内图书室<br/>school_library<br/>(3, -1)"}}
    G_school_garden{{"操场南侧花坛步道<br/>school_garden<br/>(0, 3)"}}
    G_school_canteen{{"学生食堂<br/>school_canteen<br/>(-1, 2)"}}
    G_school_dorm_annex{{"宿舍附属走廊<br/>school_dorm_annex<br/>(-1, 1)"}}
    G_school_playing_field{{"操场东南铺地<br/>school_playing_field<br/>(2, 2)"}}
    G_school_bike_stand{{"前门外车棚<br/>school_bike_stand<br/>(-1, -1)"}}
    G_school_front_facade{{"前门外沿街地带<br/>school_front_facade<br/>(0, -1)"}}
    G_school_rear_inner{{"学校后门内侧<br/>school_rear_inner<br/>(1, 2)"}}
  end
  subgraph slum_detail ["贫民区详情<br/>slum_detail"]
    G_slum_entry{{"贫民区边缘入口<br/>slum_entry<br/>(0, 0)"}}
    G_water_tower{{"旧水塔下<br/>water_tower<br/>(1, 0)"}}
    G_slum_north{{"贫民区北侧街巷<br/>slum_north<br/>(0, -1)"}}
    G_slum_deep{{"贫民区深处<br/>slum_deep<br/>(-1, 0)"}}
    G_slum_school_lane{{"贫民区近学校边缘<br/>slum_school_lane<br/>(0, 1)"}}
    G_slum_west_court{{"西侧居民院地<br/>slum_west_court<br/>(-2, 0)"}}
    G_slum_north_stairs{{"北侧坡阶<br/>slum_north_stairs<br/>(-1, -1)"}}
    G_slum_north_tenement{{"北部旧住宅<br/>slum_north_tenement<br/>(0, -2)"}}
    G_slum_north_passage{{"北部住宅背巷<br/>slum_north_passage<br/>(1, -2)"}}
    G_slum_pump_court{{"水塔北侧泵坪<br/>slum_pump_court<br/>(1, -1)"}}
    G_slum_west_bend{{"西侧弯巷<br/>slum_west_bend<br/>(-2, 1)"}}
    G_slum_south_court{{"学校方向居民院地<br/>slum_south_court<br/>(-1, 1)"}}
    G_slum_water_shadow{{"水塔东侧狭巷<br/>slum_water_shadow<br/>(2, -1)"}}
    G_slum_roof_access{{"北部高台通路<br/>slum_roof_access<br/>(2, -2)"}}
    G_slum_rubble_yard{{"西侧旧拆迁空地<br/>slum_rubble_yard<br/>(-3, 1)"}}
    G_slum_tenement_hall{{"西南住宅门厅<br/>slum_tenement_hall<br/>(-2, 2)"}}
  end
  subgraph outpost_detail ["罗德岛前哨详情<br/>outpost_detail"]
    G_outpost_entry{{"前哨入口<br/>outpost_entry<br/>(0, 0)"}}
    G_command_table{{"前哨临时指挥台<br/>command_table<br/>(1, 0)"}}
    G_supply_room{{"前哨物资区<br/>supply_room<br/>(1, -1)"}}
    G_assembly_yard{{"前哨编组区<br/>assembly_yard<br/>(0, 1)"}}
    G_outpost_approach{{"前哨外接近处<br/>outpost_approach<br/>(-1, 0)"}}
    G_outpost_medical{{"前哨医疗准备间<br/>outpost_medical<br/>(-1, 1)"}}
    G_outpost_workbench{{"工程准备棚<br/>outpost_workbench<br/>(1, 1)"}}
    G_outpost_dispatch{{"任务协调间<br/>outpost_dispatch<br/>(2, 0)"}}
    G_outpost_comms{{"前哨通讯间<br/>outpost_comms<br/>(2, -1)"}}
    G_outpost_garage{{"前哨车棚<br/>outpost_garage<br/>(0, -1)"}}
    G_outpost_supply_loading{{"物资装卸口<br/>outpost_supply_loading<br/>(1, -2)"}}
    G_outpost_staff_shelter{{"人员休息棚<br/>outpost_staff_shelter<br/>(-1, 2)"}}
    G_outpost_briefing{{"编组区南侧空坪<br/>outpost_briefing<br/>(0, 2)"}}
    G_outpost_archive{{"指挥资料间<br/>outpost_archive<br/>(3, -1)"}}
    G_outpost_perimeter{{"前哨西侧外沿<br/>outpost_perimeter<br/>(-2, 1)"}}
  end
  subgraph tower_detail ["指挥塔详情<br/>tower_detail"]
    G_tower_entry{{"指挥塔入口<br/>tower_entry<br/>(0, 0)"}}
    G_tower_command{{"指挥与会议室<br/>tower_command<br/>(1, 0)"}}
    G_tower_corridor{{"指挥塔内通道<br/>tower_corridor<br/>(0, 1)"}}
    G_tower_relay{{"通讯中继机房<br/>tower_relay<br/>(1, 1)"}}
    G_tower_security{{"指挥塔门卫室<br/>tower_security<br/>(-1, 0)"}}
    G_tower_service{{"指挥塔后勤通道<br/>tower_service<br/>(-1, 1)"}}
    G_tower_power_room{{"塔内供电室<br/>tower_power_room<br/>(0, 2)"}}
    G_tower_switching{{"通讯配线间<br/>tower_switching<br/>(1, 2)"}}
    G_tower_records{{"指挥档案室<br/>tower_records<br/>(2, 0)"}}
    G_tower_staff_office{{"参谋工作间<br/>tower_staff_office<br/>(2, -1)"}}
    G_tower_stairs{{"塔内上行梯道<br/>tower_stairs<br/>(1, -1)"}}
    G_tower_landing{{"上部梯道平台<br/>tower_landing<br/>(0, -1)"}}
    G_tower_roof{{"指挥塔外沿平台<br/>tower_roof<br/>(0, -2)"}}
    G_tower_antenna{{"天线维护坪<br/>tower_antenna<br/>(1, -2)"}}
  end
  G_gate_north ---|road| G_main_street
  G_main_street ---|road| G_central_square
  G_central_square ---|road| G_hospital
  G_hospital ---|road| G_school
  G_school ---|road| G_slum
  G_slum ---|road| G_main_street
  G_gate_west ---|road| G_industrial
  G_industrial ---|road| G_main_street
  G_central_square ---|road| G_command_tower
  G_rhodes_outpost ---|road| G_command_tower
  G_rhodes_outpost ---|road| G_central_square
  G_hospital ---|road| G_rhodes_outpost
  G_gate_north ---|road| G_cloud_observation
  G_cloud_observation ---|road| G_command_tower
  G_gate_north ---|detail| G_north_approach
  G_north_approach ---|road| G_north_checkpoint
  G_north_checkpoint ---|road| G_north_main_gate
  G_north_main_gate ---|road| G_north_side_gate
  G_north_checkpoint ---|road| G_north_guard_booth
  G_north_guard_booth ---|road| G_north_cover
  G_north_cover ---|road| G_north_approach
  G_north_checkpoint ---|door| G_north_registry
  G_north_registry ---|door| G_north_registry_desk
  G_north_registry ---|road| G_north_warehouse_rear
  G_north_warehouse_rear ---|door| G_north_warehouse
  G_main_street ---|detail| G_street_south
  G_street_south ---|road| G_street_mid
  G_street_mid ---|road| G_street_junction
  G_street_junction ---|road| G_north_sidewalk
  G_street_junction ---|road| G_street_shopfront_west
  G_street_junction ---|road| G_street_shopfront_east
  G_street_mid ---|road| G_lamp_exposure
  G_lamp_exposure ---|road| G_evac_alley
  G_lamp_exposure ---|door| G_clock_tower
  G_clock_tower ---|door| G_clock_stairs
  G_clock_stairs ---|stairs| G_clock_window_a
  G_clock_stairs ---|stairs| G_clock_window_b
  G_north_sidewalk ---|road| G_north_warehouse_rear
  G_north_sidewalk ---|road| G_north_approach
  G_gate_west ---|detail| G_west_entry
  G_west_entry ---|road| G_west_gate
  G_west_gate ---|road| G_west_yard
  G_west_yard ---|road| G_west_loading
  G_west_gate ---|road| G_west_fence
  G_west_yard ---|road| G_west_containers
  G_west_gate ---|door| G_west_ticket
  G_west_ticket ---|door| G_west_office
  G_industrial ---|detail| G_industry_entrance
  G_industry_entrance ---|road| G_maintenance_corridor
  G_maintenance_corridor ---|road| G_generator_bay_1
  G_maintenance_corridor ---|road| G_generator_bay_2
  G_maintenance_corridor ---|road| G_generator_bay_3
  G_maintenance_corridor ---|road| G_backup_power
  G_generator_bay_2 ---|door| G_control_corridor
  G_control_corridor ---|door| G_control_room
  G_central_square ---|detail| G_square_edge
  G_square_edge ---|road| G_square_market
  G_square_market ---|road| G_square_east_alley
  G_square_east_alley ---|road| G_square_rail
  G_square_rail ---|climb| G_square_arterial
  G_square_edge ---|road| G_square_west_alley
  G_square_market ---|road| G_square_fountain
  G_square_market ---|road| G_square_police_booth
  G_square_market ---|stairs| G_square_radio_steps
  G_square_arterial ---|road| G_street_south
  G_hospital ---|detail| G_hospital_front
  G_hospital_front ---|road| G_outpatient_front
  G_hospital_front ---|road| G_hospital_emergency_lane
  G_hospital_emergency_lane ---|door| G_emergency_room
  G_hospital_front ---|door| G_hospital_lobby
  G_hospital_lobby ---|door| G_hospital_corridor
  G_hospital_corridor ---|door| G_emergency_room
  G_hospital_rear ---|door| G_hospital_rear_lobby
  G_hospital_rear_lobby ---|door| G_hospital_corridor
  G_hospital_corridor ---|door| G_blood_bank
  G_hospital_corridor ---|door| G_surgical_corridor
  G_surgical_corridor ---|door| G_operating_room
  G_surgical_corridor ---|door| G_anesthesia_duty_room
  G_square_edge ---|road| G_hospital_rear
  G_school ---|detail| G_school_front
  G_school_front ---|door| G_school_corridor
  G_school_corridor ---|door| G_school_classroom
  G_school_corridor ---|road| G_school_yard
  G_school_yard ---|road| G_school_rear_inner
  G_school_front ---|road| G_school_dormitory
  G_school_dormitory ---|road| G_school_wall
  G_school_back_lane ---|road| G_school_rear
  G_school_front ---|road| G_school_hospital_lane
  G_school_hospital_lane ---|road| G_hospital_rear
  G_slum ---|detail| G_slum_entry
  G_slum_entry ---|road| G_water_tower
  G_slum_entry ---|road| G_slum_north
  G_slum_entry ---|road| G_slum_deep
  G_slum_entry ---|road| G_slum_school_lane
  G_slum_school_lane ---|road| G_school_back_lane
  G_school_wall ---|climb| G_slum_school_lane
  G_rhodes_outpost ---|detail| G_outpost_entry
  G_outpost_entry ---|road| G_command_table
  G_outpost_entry ---|road| G_supply_room
  G_outpost_entry ---|road| G_assembly_yard
  G_command_tower ---|detail| G_tower_entry
  G_tower_entry ---|door| G_tower_command
  G_tower_entry ---|door| G_tower_corridor
  G_tower_corridor ---|door| G_tower_relay
  G_outpost_approach ---|road| G_outpost_entry
  G_gate_north ---|road| G_city_north_boulevard
  G_city_north_boulevard ---|road| G_city_north_wallwalk
  G_gate_north ---|road| G_city_north_housing
  G_industrial ---|road| G_city_north_housing
  G_city_north_boulevard ---|road| G_city_north_housing
  G_city_north_housing ---|road| G_city_northwest_housing
  G_city_north_wallwalk ---|road| G_city_northwest_housing
  G_city_north_housing ---|road| G_city_northwest_square
  G_city_northwest_housing ---|road| G_city_northwest_square
  G_gate_west ---|road| G_city_northwest_square
  G_gate_west ---|road| G_city_west_supply
  G_industrial ---|road| G_city_west_supply
  G_slum ---|road| G_city_west_supply
  G_gate_west ---|road| G_city_west_housing
  G_city_west_supply ---|road| G_city_west_housing
  G_gate_west ---|road| G_city_west_wallwalk
  G_city_west_housing ---|road| G_city_west_wallwalk
  G_city_northwest_square ---|road| G_city_west_wallwalk
  G_city_west_supply ---|road| G_city_service_ring
  G_slum ---|road| G_city_service_ring
  G_school ---|road| G_city_service_ring
  G_school ---|road| G_city_south_housing
  G_hospital ---|road| G_city_south_housing
  G_hospital ---|road| G_city_south_road
  G_city_south_housing ---|road| G_city_south_road
  G_hospital ---|road| G_city_south_civic
  G_rhodes_outpost ---|road| G_city_south_civic
  G_city_south_road ---|road| G_city_south_civic
  G_rhodes_outpost ---|road| G_city_east_housing
  G_city_south_civic ---|road| G_city_east_housing
  G_command_tower ---|road| G_city_east_service
  G_cloud_observation ---|road| G_city_east_service
  G_cloud_observation ---|road| G_city_northeast_housing
  G_city_east_service ---|road| G_city_northeast_housing
  G_city_north_boulevard ---|road| G_city_northeast_wallwalk
  G_cloud_observation ---|road| G_city_northeast_wallwalk
  G_city_northeast_housing ---|road| G_city_northeast_wallwalk
  G_city_service_ring ---|road| G_city_southwest_housing
  G_school ---|road| G_city_southwest_housing
  G_city_south_housing ---|road| G_city_southwest_housing
  G_city_north_wallwalk ---|road| G_city_outer_service
  G_city_northeast_wallwalk ---|road| G_city_outer_service
  G_north_main_gate ---|road| G_north_outer_apron
  G_north_side_gate ---|road| G_north_secondary_booth
  G_north_outer_apron ---|road| G_north_secondary_booth
  G_north_side_gate ---|road| G_north_wallwalk
  G_north_secondary_booth ---|road| G_north_wallwalk
  G_north_guard_booth ---|road| G_north_west_lane
  G_north_wallwalk ---|road| G_north_west_lane
  G_north_west_lane ---|door| G_north_staff_room
  G_north_cover ---|door| G_north_staff_room
  G_north_cover ---|road| G_north_queue_shoulder
  G_north_approach ---|road| G_north_queue_shoulder
  G_north_approach ---|road| G_north_east_inspection
  G_north_registry ---|road| G_north_east_inspection
  G_north_warehouse_rear ---|road| G_north_east_inspection
  G_north_approach ---|road| G_north_queue_turn
  G_north_queue_shoulder ---|road| G_north_queue_turn
  G_north_east_inspection ---|road| G_north_queue_turn
  G_north_registry_desk ---|door| G_north_registry_archive
  G_north_warehouse_rear ---|road| G_north_warehouse_yard
  G_street_shopfront_west ---|door| G_street_west_lane
  G_street_mid ---|road| G_street_west_lane
  G_street_west_lane ---|road| G_street_southwest_walk
  G_street_south ---|road| G_street_southwest_walk
  G_street_south ---|road| G_street_south_road
  G_street_southwest_walk ---|road| G_street_south_sidewalk
  G_street_south_road ---|road| G_street_south_sidewalk
  G_evac_alley ---|road| G_street_east_lane
  G_evac_alley ---|road| G_street_east_courtyard
  G_street_east_lane ---|road| G_street_east_courtyard
  G_north_sidewalk ---|road| G_street_north_shop_lane
  G_street_shopfront_east ---|door| G_street_north_shop_lane
  G_north_sidewalk ---|road| G_street_north_extension
  G_street_north_shop_lane ---|door| G_street_northeast_shop
  G_street_north_extension ---|door| G_street_northeast_shop
  G_clock_window_a ---|door| G_clock_upper_store
  G_clock_window_b ---|door| G_clock_upper_store
  G_clock_window_b ---|door| G_clock_service_landing
  G_clock_upper_store ---|road| G_clock_service_landing
  G_clock_tower ---|road| G_clock_front_court
  G_street_south_road ---|road| G_clock_front_court
  G_west_entry ---|road| G_west_marshalling
  G_west_ticket ---|road| G_west_marshalling
  G_west_loading ---|road| G_west_loading_apron
  G_west_office ---|road| G_west_loading_apron
  G_west_loading ---|road| G_west_warehouse_front
  G_west_loading_apron ---|road| G_west_warehouse_front
  G_west_warehouse_front ---|door| G_west_warehouse_bay
  G_west_loading ---|road| G_west_crane_lane
  G_west_containers ---|road| G_west_crane_lane
  G_west_warehouse_bay ---|door| G_west_crane_lane
  G_west_containers ---|road| G_west_container_row
  G_west_container_row ---|road| G_west_container_back
  G_west_crane_lane ---|road| G_west_container_back
  G_west_ticket ---|door| G_west_logistics_store
  G_west_office ---|door| G_west_logistics_store
  G_west_office ---|door| G_west_office_corridor
  G_west_logistics_store ---|road| G_west_office_corridor
  G_west_marshalling ---|road| G_west_staff_parking
  G_west_logistics_store ---|door| G_west_staff_parking
  G_west_entry ---|road| G_west_weighbridge
  G_west_fence ---|road| G_west_weighbridge
  G_west_entry ---|road| G_west_road_shoulder
  G_west_weighbridge ---|road| G_west_road_shoulder
  G_industry_entrance ---|door| G_industry_workshop
  G_industry_workshop ---|door| G_industry_tool_store
  G_maintenance_corridor ---|door| G_industry_tool_store
  G_generator_bay_1 ---|road| G_industry_north_gantry
  G_industry_tool_store ---|road| G_industry_north_gantry
  G_industry_north_gantry ---|road| G_industry_vent_hall
  G_generator_bay_1 ---|road| G_industry_vent_hall
  G_industry_entrance ---|road| G_industry_fuel_apron
  G_backup_power ---|road| G_industry_fuel_apron
  G_industry_fuel_apron ---|road| G_industry_switchyard
  G_backup_power ---|road| G_industry_switchyard
  G_backup_power ---|road| G_industry_cooling_loop
  G_generator_bay_3 ---|road| G_industry_cooling_loop
  G_industry_switchyard ---|road| G_industry_cooling_loop
  G_generator_bay_2 ---|road| G_industry_east_service
  G_generator_bay_3 ---|road| G_industry_east_service
  G_control_room ---|road| G_industry_east_service
  G_control_corridor ---|door| G_industry_service_annex
  G_control_room ---|door| G_industry_service_annex
  G_control_room ---|door| G_industry_control_archive
  G_industry_service_annex ---|door| G_industry_control_archive
  G_control_room ---|door| G_industry_crew_room
  G_industry_cooling_loop ---|road| G_industry_pipe_yard
  G_industry_pipe_yard ---|road| G_industry_exhaust_base
  G_square_edge ---|road| G_square_colonnade
  G_square_west_alley ---|road| G_square_colonnade
  G_square_market ---|door| G_square_market_storage
  G_square_west_alley ---|road| G_square_market_storage
  G_square_radio_steps ---|door| G_square_broadcast_room
  G_square_market_storage ---|door| G_square_broadcast_room
  G_square_colonnade ---|road| G_square_west_walk
  G_square_edge ---|road| G_square_west_walk
  G_square_police_booth ---|road| G_square_west_walk
  G_square_police_booth ---|road| G_square_south_promenade
  G_square_fountain ---|road| G_square_south_promenade
  G_square_fountain ---|road| G_square_fountain_apron
  G_square_south_promenade ---|road| G_square_fountain_apron
  G_square_fountain ---|road| G_square_east_market
  G_square_east_alley ---|road| G_square_east_market
  G_square_fountain_apron ---|road| G_square_east_market
  G_square_east_market ---|road| G_square_east_steps
  G_square_rail ---|road| G_square_east_steps
  G_square_arterial ---|road| G_square_arterial_shoulder
  G_square_west_alley ---|road| G_square_goods_bay
  G_square_colonnade ---|road| G_square_goods_bay
  G_square_goods_bay ---|road| G_square_arcade
  G_square_colonnade ---|road| G_square_arcade
  G_square_west_walk ---|road| G_square_south_entrance
  G_square_south_promenade ---|road| G_square_south_entrance
  G_emergency_room ---|door| G_hospital_triage
  G_hospital_emergency_lane ---|door| G_hospital_triage
  G_hospital_triage ---|door| G_hospital_waiting
  G_outpatient_front ---|door| G_hospital_waiting
  G_hospital_front ---|door| G_hospital_registration
  G_outpatient_front ---|door| G_hospital_outpatient_lobby
  G_hospital_registration ---|door| G_hospital_outpatient_lobby
  G_hospital_outpatient_lobby ---|door| G_hospital_pharmacy
  G_outpatient_front ---|door| G_hospital_pharmacy
  G_blood_bank ---|door| G_hospital_ward_corridor
  G_operating_room ---|door| G_hospital_ward_corridor
  G_hospital_ward_corridor ---|door| G_hospital_ward
  G_emergency_room ---|door| G_hospital_ward
  G_hospital_ward_corridor ---|door| G_hospital_recovery
  G_operating_room ---|door| G_hospital_recovery
  G_operating_room ---|door| G_hospital_sterile_room
  G_anesthesia_duty_room ---|door| G_hospital_sterile_room
  G_hospital_sterile_room ---|door| G_hospital_staff_wash
  G_hospital_recovery ---|door| G_hospital_staff_wash
  G_hospital_rear ---|door| G_hospital_logistics_room
  G_anesthesia_duty_room ---|door| G_hospital_logistics_room
  G_hospital_rear ---|road| G_hospital_service_yard
  G_hospital_logistics_room ---|door| G_hospital_service_yard
  G_school_classroom ---|door| G_school_classroom_east
  G_school_classroom ---|door| G_school_staff_room
  G_school_corridor ---|door| G_school_staff_room
  G_school_corridor ---|door| G_school_headmaster_room
  G_school_staff_room ---|door| G_school_headmaster_room
  G_school_staff_room ---|door| G_school_library
  G_school_classroom_east ---|door| G_school_library
  G_school_wall ---|road| G_school_garden
  G_school_dormitory ---|door| G_school_canteen
  G_school_wall ---|door| G_school_canteen
  G_school_dormitory ---|door| G_school_dorm_annex
  G_school_canteen ---|door| G_school_dorm_annex
  G_school_hospital_lane ---|road| G_school_bike_stand
  G_school_front ---|road| G_school_front_facade
  G_school_bike_stand ---|road| G_school_front_facade
  G_slum_deep ---|road| G_slum_west_court
  G_slum_north ---|road| G_slum_north_stairs
  G_slum_deep ---|road| G_slum_north_stairs
  G_slum_west_court ---|road| G_slum_north_stairs
  G_slum_north ---|door| G_slum_north_tenement
  G_slum_north_stairs ---|door| G_slum_north_tenement
  G_slum_north_tenement ---|road| G_slum_north_passage
  G_slum_north ---|road| G_slum_north_passage
  G_slum_north ---|road| G_slum_pump_court
  G_water_tower ---|road| G_slum_pump_court
  G_slum_north_passage ---|road| G_slum_pump_court
  G_slum_west_court ---|road| G_slum_west_bend
  G_slum_deep ---|road| G_slum_west_bend
  G_slum_deep ---|road| G_slum_south_court
  G_slum_school_lane ---|road| G_slum_south_court
  G_slum_west_bend ---|road| G_slum_south_court
  G_water_tower ---|road| G_slum_water_shadow
  G_slum_pump_court ---|road| G_slum_water_shadow
  G_slum_water_shadow ---|stairs| G_slum_roof_access
  G_slum_north_passage ---|stairs| G_slum_roof_access
  G_slum_west_court ---|road| G_slum_rubble_yard
  G_slum_west_bend ---|road| G_slum_rubble_yard
  G_slum_west_bend ---|door| G_slum_tenement_hall
  G_slum_south_court ---|door| G_slum_tenement_hall
  G_outpost_entry ---|door| G_outpost_medical
  G_assembly_yard ---|door| G_outpost_medical
  G_command_table ---|road| G_outpost_workbench
  G_assembly_yard ---|road| G_outpost_workbench
  G_command_table ---|door| G_outpost_dispatch
  G_outpost_workbench ---|door| G_outpost_dispatch
  G_command_table ---|door| G_outpost_comms
  G_supply_room ---|door| G_outpost_comms
  G_outpost_dispatch ---|door| G_outpost_comms
  G_outpost_entry ---|road| G_outpost_garage
  G_supply_room ---|road| G_outpost_garage
  G_supply_room ---|road| G_outpost_supply_loading
  G_outpost_garage ---|road| G_outpost_supply_loading
  G_outpost_medical ---|door| G_outpost_staff_shelter
  G_assembly_yard ---|door| G_outpost_staff_shelter
  G_assembly_yard ---|road| G_outpost_briefing
  G_outpost_staff_shelter ---|road| G_outpost_briefing
  G_outpost_dispatch ---|door| G_outpost_archive
  G_outpost_comms ---|door| G_outpost_archive
  G_outpost_approach ---|road| G_outpost_perimeter
  G_outpost_medical ---|door| G_outpost_perimeter
  G_tower_entry ---|door| G_tower_security
  G_tower_security ---|door| G_tower_service
  G_tower_corridor ---|road| G_tower_service
  G_tower_corridor ---|door| G_tower_power_room
  G_tower_relay ---|door| G_tower_switching
  G_tower_power_room ---|door| G_tower_switching
  G_tower_command ---|door| G_tower_records
  G_tower_relay ---|door| G_tower_records
  G_tower_command ---|door| G_tower_staff_office
  G_tower_records ---|door| G_tower_staff_office
  G_tower_entry ---|stairs| G_tower_stairs
  G_tower_command ---|door| G_tower_stairs
  G_tower_stairs ---|road| G_tower_landing
  G_tower_entry ---|stairs| G_tower_landing
  G_tower_landing ---|stairs| G_tower_roof
  G_tower_roof ---|road| G_tower_antenna
  G_tower_stairs ---|stairs| G_tower_antenna
  G_school_rear_inner ---|road| G_school_garden
  G_school_rear_inner ---|road| G_school_playing_field
  G_school_rear_inner ---|passage| G_school_rear
```

## Round 2

承接切城既有地点，本轮显露贫民区南侧危楼、住宅和收容区域，并加入龙门城区、近卫局、东码头、地下管道与筛查设施的场景。龙门总部、码头和管道分别以对应整体地块连接独立内部入口；普通城区道路与建筑内部通道分开。

相邻居民街坊、临港地面和建筑附属房间只扩充环境，不增加搜查户数、可获取物资或必须完成的命令。码头水面可见但不可步行，岸沿 Connection 同样不可通行。切城和龙门各自使用局部坐标；跨城声音、广播和通信不构成可行走 Connection。筛查点的独立隔离观察室与常规观察室保持不同位置，不预置检测或移交完成。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `slum_detail` | `chernobog_graph` | 贫民区详情 | 细化贫民区整体：北侧旧住宅街巷、水塔周围、西侧院地和学校边缘，以及逐轮显露的南侧危楼、住宅与临时收容空间。 | `1.6` | `null` | `water_cellar_interior`、`slum_south`、`ruin_block`、`ruin_a_entry`、`ruin_a_roof`、`ruin_b_entry`、`ruin_b_roof`、`slum_house`、`slum_house_b`、`holding_point`、`holding_medical_corner`、`holding_yard`、`slum_south_lane`、`slum_south_housing`、`ruin_back_lane`、`ruin_east_court`、`ruin_a_landing`、`slum_far_south`、`slum_common_hall` |
| `lungmen` | `chernobog_graph` | 龙门 | 龙门城区与北侧城界概览：北入口、近卫局、联络处、市场、筛查点、东码头和地下管道，辅以居民街坊、沿岸支路及逐轮显露的城外检查空间。 | `1.9` | `null` | `lg_gate`、`lg_screen`、`lg_hq`、`lg_liaison`、`lg_market`、`lg_dock`、`lg_pipeline`、`lg_north_wallwalk`、`lg_west_road`、`lg_west_housing`、`lg_south_road`、`lg_medical_backstreet`、`lg_civic_east`、`lg_port_front`、`lg_waterfront`、`lg_harbor_water`、`lg_east_road`、`lg_northeast_court`、`lg_market_backstreet`、`lg_commuter_street`、`lg_civic_plaza`、`lg_office_rear`、`lg_wharf_approach` |
| `lg_screen_detail` | `chernobog_graph` | 龙门筛查点详情 | 细化筛查点整体：候检与登记、筛查通道、采样与医护区、隔离观察和常规观察空间，以及后续启用的旧货仓隔离区；不同患者目的地保持独立。 | `1.6` | `null` | `lg_screen_entry`、`lg_screening_lane`、`lg_observation_room`、`lg_isolation_room`、`lg_screen_registration`、`lg_screen_queue`、`lg_screen_medical_store`、`lg_screen_staff_access`、`lg_screen_sampling`、`lg_screen_wash`、`lg_observation_corridor`、`lg_observation_court` |
| `lg_hq_detail` | `chernobog_graph` | 龙门近卫局详情 | 细化近卫局整体：正门、门厅、值班、督察简报、调度、证件窗口、内院与后勤通道。 | `1.6` | `null` | `lg_hq_entry`、`lg_hq_lobby`、`lg_hq_duty_room`、`lg_hq_briefing`、`lg_hq_dispatch`、`lg_hq_records`、`lg_hq_yard`、`lg_hq_service` |
| `lg_dock_detail` | `chernobog_graph` | 龙门东码头详情 | 细化东码头整体：外场、接近通道、装卸地坪、货棚、管理房、岸沿及不可步行的泊位水面。 | `1.6` | `null` | `lg_dock_entry`、`lg_dock_access`、`lg_dock_apron`、`lg_dock_shed`、`lg_dock_office`、`lg_dock_quay`、`lg_dock_basin`、`lg_dock_service` |
| `lg_pipeline_detail` | `chernobog_graph` | 龙门地下管道详情 | 细化地下管道整体：地面检修口、梯道、管线走道、闸门工位、集水坑沿与设备支间。 | `1.6` | `null` | `lg_pipe_entry`、`lg_pipe_stairs`、`lg_pipe_walk`、`lg_pipe_gate`、`lg_pipe_sump`、`lg_pipe_service` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `water_cellar_interior` | `slum_detail` | 水塔地窖 | 水塔下接收整合运动伤员的地窖内部，区别于塔下阵地。 | (2, 0) | `cellar` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `slum_south` | `slum_detail` | 贫民区南侧巷口 | 南向突围和军警尝试通过的抵抗区入口。 | (1, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `ruin_block` | `slum_detail` | 危楼间推进路线 | 两栋危楼交叉火力覆盖的巷道。 | (2, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `ruin_a_entry` | `slum_detail` | 甲危楼入口 | 甲危楼通往楼顶的接近位置。 | (2, 2) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `ruin_a_roof` | `slum_detail` | 甲危楼楼顶 | 第一处整合狙击火力位置。 | (2, 3) | `roof` | `[]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `ruin_b_entry` | `slum_detail` | 乙危楼入口 | 乙危楼通往楼顶的接近位置。 | (3, 1) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `ruin_b_roof` | `slum_detail` | 乙危楼楼顶 | 第二处整合狙击火力位置，与甲楼顶可分别受打击。 | (3, 2) | `roof` | `[]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `slum_house` | `slum_detail` | 搜查住宅甲 | 逐户搜查的一个代表住户；原文未限定总户数。 | (0, 2) | `residence` | `["representative_house"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_house_b` | `slum_detail` | 搜查住宅乙 | 另一可进入住户；用于表达逐户行动，不把两户数目变成隐藏评分要求。 | (1, 2) | `residence` | `["representative_house"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `holding_point` | `slum_detail` | 临时收容点 | 伤兵集中、受审和罗德岛限制性医疗发生的收容区域。 | (-1, 2) | `holding` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_gate` | `lungmen` | 龙门北入口 | 巡警设卡及发现疑似感染者的北入口。 | (0, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_screen` | `lungmen` | 龙门筛查点 | 北入口移交检查对象的筛查设施整体。 | (0, 1) | `screening` | `[]` | true / true | `Assets/terrain/Ark/hospital.json` |
| `lg_hq` | `lungmen` | 龙门近卫局 | 接收情报、召集督察、标图、讨论与发证的总部。 | (1, 1) | `civic` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `lg_liaison` | `lungmen` | 罗德岛龙门联络处 | 请求转发、人员调派与备用试剂库存所在处。 | (0, 2) | `civic` | `[]` | true / true | `Assets/terrain/Ark/hospital.json` |
| `lg_market` | `lungmen` | 龙门早市 | 市民议论与听到广播的位置；听到枪声不等于城市间有可行走连接。 | (1, 0) | `market` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `lg_dock` | `lungmen` | 龙门东码头 | 被标注并命令便衣盯守的东向通道。 | (2, 1) | `dock` | `[]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `lg_pipeline` | `lungmen` | 龙门地下管道 | 工程队受命检查闸门的通道，命令不预置检查已完成。 | (2, 0) | `underground` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_screen_entry` | `lg_screen_detail` | 筛查点入口 | 筛查点整体详情入口与移交位置。 | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_screening_lane` | `lg_screen_detail` | 筛查通道 | 实际复查、医疗支援与试剂交付的位置。 | (1, 0) | `screening` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_observation_room` | `lg_screen_detail` | 常规观察室 | 完成筛查后的常规观察床位，与阳性者隔离间及旧货仓隔离区分开。 | (2, 0) | `medical` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_isolation_room` | `lg_screen_detail` | 筛查点隔离观察室 | R2阳性者隔离观察设施所在独立房间，不与R3四名常规观察者同室。 | (2, -1) | `isolation` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `holding_medical_corner` | `slum_detail` | 收容点医疗接近区 | 收容区域边缘可开展医疗处置的空地，不代表已获得治疗许可。 | (-2, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `holding_yard` | `slum_detail` | 收容点南侧院地 | 收容点内部延伸的院地，不新增关押人数。 | (-1, 3) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `slum_south_lane` | `slum_detail` | 南部住宅横巷 | 连接南部住宅门前的横巷。 | (0, 3) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_south_housing` | `slum_detail` | 南部低层住宅 | 南部生活街区的一处住宅空间，不把新增住宅数量写入搜查要求。 | (1, 3) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `ruin_back_lane` | `slum_detail` | 危楼北侧接近巷 | 危楼街坊北侧的接近通路，不通入水塔地窖。 | (3, 0) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `ruin_east_court` | `slum_detail` | 危楼东侧空院 | 危楼外侧既有的空院，不代表本轮炮击已发生。 | (4, 0) | `ruins` | `["environment"]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `ruin_a_landing` | `slum_detail` | 甲危楼侧梯平台 | 危楼侧梯的接近平台，仍需真实移动到楼顶。 | (1, 4) | `ruins` | `["environment"]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `slum_far_south` | `slum_detail` | 南端居民支巷 | 南部住宅区继续延伸的支巷。 | (0, 4) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_common_hall` | `slum_detail` | 南端共用门厅 | 居民建筑共用门厅，不新增必须搜查的命名对象。 | (-1, 4) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `lg_north_wallwalk` | `lungmen` | 北入口城墙内沿 | 北入口以内的城墙接近空间，不通向城外绕行小路。 | (-1, 0) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_west_road` | `lungmen` | 近卫局西侧城市支路 | 连接城区西部服务设施的道路。 | (-1, 1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_west_housing` | `lungmen` | 西侧居民街坊 | 联络处以西的居民街坊。 | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_south_road` | `lungmen` | 南侧公共服务路 | 联络处以南的城区道路。 | (0, 3) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_medical_backstreet` | `lungmen` | 联络处东侧街道 | 近卫局和联络处之间的东侧街道。 | (1, 2) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `lg_civic_east` | `lungmen` | 东部公共服务街坊 | 总部以东、码头以南的公共服务街区。 | (2, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_port_front` | `lungmen` | 东码头临港街 | 码头外围的临港街面。 | (3, 1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `lg_waterfront` | `lungmen` | 东岸堤顶道路 | 沿码头水边的堤顶道路，不表示渡水通路。 | (3, 0) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_harbor_water` | `lungmen` | 码头外水面 | 码头外侧的不可步行水面，仅补齐临水地理环境。 | (4, 0) | `water` | `["environment"]` | true / false | `Assets/terrain/Ark/river.json` |
| `lg_east_road` | `lungmen` | 东部堤岸接近路 | 城区东侧道路与地下管道入口的接近空间。 | (3, -1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_northeast_court` | `lungmen` | 东北街区空坪 | 东北街区日常通行的空地。 | (2, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_market_backstreet` | `lungmen` | 早市北侧街道 | 早市北侧的城内街道，不另通城外绕行小路。 | (1, -1) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `lg_commuter_street` | `lungmen` | 西侧通勤街 | 连接西部住宅与公共服务区的街面。 | (-2, 1) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `lg_civic_plaza` | `lungmen` | 南部公共广场 | 城市公共服务区南侧的广场，不预置集会或混乱。 | (1, 3) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `lg_office_rear` | `lungmen` | 公共服务后街 | 东部公共建筑后方街道。 | (2, 3) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `lg_wharf_approach` | `lungmen` | 码头南侧接近路 | 从城区接近码头的南侧道路，不代表便衣已执行盯守命令。 | (3, 2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_screen_registration` | `lg_screen_detail` | 筛查登记前室 | 入口旁的登记前室，不预置对象已登记。 | (-1, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_screen_queue` | `lg_screen_detail` | 筛查入口候检坪 | 入口外的候检地坪，不增加等候人数。 | (0, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_screen_medical_store` | `lg_screen_detail` | 筛查医疗准备间 | 筛查通道旁的医疗准备空间，不预置试剂已补足。 | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_screen_staff_access` | `lg_screen_detail` | 医护内部通道 | 医护区通向隔离观察室的内部通道。 | (2, -2) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_screen_sampling` | `lg_screen_detail` | 采样侧间 | 观察空间旁的采样室，不自动完成任何检测。 | (3, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_screen_wash` | `lg_screen_detail` | 筛查清洁间 | 常规观察区附近的清洁空间。 | (3, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_observation_corridor` | `lg_screen_detail` | 常规观察后走廊 | 常规观察区后侧走廊，与后来启用的旧货仓隔离区区分。 | (2, 1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_observation_court` | `lg_screen_detail` | 观察区外院 | 常规观察区外侧院地，不新增病人转移要求。 | (3, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_hq_entry` | `lg_hq_detail` | 近卫局正门前场 | 近卫局整体的详情入口，只到建筑正门前场。 | (0, 0) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_hq_lobby` | `lg_hq_detail` | 近卫局门厅 | 正门后的门厅，内外空间之间保留实际入口。 | (1, 0) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_hq_duty_room` | `lg_hq_detail` | 近卫局值班室 | 值班警司的工作空间，未预置召集会议。 | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_hq_briefing` | `lg_hq_detail` | 督察组简报室 | 可展开地图和讨论的简报室，不新增决策事件。 | (2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_hq_dispatch` | `lg_hq_detail` | 近卫局调度室 | 总部内用于日常调度的房间。 | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_hq_records` | `lg_hq_detail` | 证件与档案窗口 | 办理证件的室内窗口，不等于通行证已经发放。 | (1, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_hq_yard` | `lg_hq_detail` | 近卫局内院 | 总部院内通行空间，不预置额外人员或装备。 | (0, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_hq_service` | `lg_hq_detail` | 近卫局后勤通道 | 简报室与证件窗口后方的内部走道。 | (2, 1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_dock_entry` | `lg_dock_detail` | 东码头外场 | 东码头整体的详情入口，位于装卸场外围。 | (0, 0) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_dock_access` | `lg_dock_detail` | 码头进场通道 | 由外场进入码头的通行空间。 | (1, 0) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_dock_apron` | `lg_dock_detail` | 码头装卸地坪 | 供装卸作业使用的临水地坪，未预置新的货物。 | (2, 0) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_dock_shed` | `lg_dock_detail` | 码头货棚 | 装卸地坪旁的货棚，不表示任何搜查已执行。 | (1, 1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_dock_office` | `lg_dock_detail` | 码头管理房 | 码头管理使用的房间，不增加剧情角色。 | (0, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_dock_quay` | `lg_dock_detail` | 临水岸沿 | 装卸地坪外侧的岸沿，止于水面。 | (3, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_dock_basin` | `lg_dock_detail` | 码头泊位水面 | 临水泊位的不可步行水面，不增加运输船舶。 | (3, -1) | `water` | `["environment"]` | true / false | `Assets/terrain/Ark/river.json` |
| `lg_dock_service` | `lg_dock_detail` | 码头后勤支路 | 装卸区后侧的服务通道，可供场景内移动。 | (2, 1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_pipe_entry` | `lg_pipeline_detail` | 地下管道检修口 | 地下管道整体的详情入口，位于地面检修口。 | (0, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_pipe_stairs` | `lg_pipeline_detail` | 检修口下行梯道 | 从检修口进入管道走道的梯道。 | (1, 0) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_pipe_walk` | `lg_pipeline_detail` | 管道检修走道 | 沿管线布置的检修走道，不自动完成闸门检查。 | (2, 0) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `lg_pipe_gate` | `lg_pipeline_detail` | 地下闸门工位 | 闸门所在的检修工位，通行状态与检查结果不由地块名称代替。 | (2, -1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `lg_pipe_sump` | `lg_pipeline_detail` | 管道集水坑沿 | 检修走道旁的集水坑沿，不作为可涉水通路。 | (1, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `lg_pipe_service` | `lg_pipeline_detail` | 管道设备支间 | 闸门旁的设备支间，未增加可用工具对象。 | (3, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `water_tower__water_cellar_interior` | `water_tower` | `water_cellar_interior` | `door` | 水塔地窖入口 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `water_tower__slum_south` | `water_tower` | `slum_south` | `road` | 南侧推进路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_south__ruin_block` | `slum_south` | `ruin_block` | `road` | 南侧推进路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `ruin_block__ruin_a_entry` | `ruin_block` | `ruin_a_entry` | `road` | 南侧推进路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `ruin_a_entry__ruin_a_roof` | `ruin_a_entry` | `ruin_a_roof` | `stairs` | 甲危楼上行路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `ruin_block__ruin_b_entry` | `ruin_block` | `ruin_b_entry` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `ruin_b_entry__ruin_b_roof` | `ruin_b_entry` | `ruin_b_roof` | `stairs` | 乙危楼上行路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_south__slum_house` | `slum_south` | `slum_house` | `road` | 逐户搜查与收容路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_house__holding_point` | `slum_house` | `holding_point` | `road` | 逐户搜查与收容路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_south__slum_house_b` | `slum_south` | `slum_house_b` | `door` | 另一住宅入口 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_school_lane__slum_house` | `slum_school_lane` | `slum_house` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `slum_school_lane__holding_point` | `slum_school_lane` | `holding_point` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_gate__lg_market` | `lg_gate` | `lg_market` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_market__lg_hq` | `lg_market` | `lg_hq` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_hq__lg_liaison` | `lg_hq` | `lg_liaison` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_liaison__lg_screen` | `lg_liaison` | `lg_screen` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_screen__lg_gate` | `lg_screen` | `lg_gate` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_hq__lg_screen` | `lg_hq` | `lg_screen` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_hq__lg_dock` | `lg_hq` | `lg_dock` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_hq__lg_pipeline` | `lg_hq` | `lg_pipeline` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_screen__lg_screen_entry` | `lg_screen` | `lg_screen_entry` | `detail` | 整体区域的详情入口 | 筛查点整体切换至入口、复查与观察空间。 | `["area_refinement"]` | true / true |
| `lg_screen_entry__lg_screening_lane` | `lg_screen_entry` | `lg_screening_lane` | `door` | 筛查与观察通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_screening_lane__lg_observation_room` | `lg_screening_lane` | `lg_observation_room` | `door` | 筛查与观察通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_screening_lane__lg_isolation_room` | `lg_screening_lane` | `lg_isolation_room` | `door` | 独立隔离观察室门 | 筛查通道通往独立隔离室，与常规观察室入口分开。 | `[]` | true / true |
| `holding_medical_corner__holding_point` | `holding_point` | `holding_medical_corner` | `road` | 收容点医疗接近区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `holding_medical_corner__slum_tenement_hall` | `slum_tenement_hall` | `holding_medical_corner` | `road` | 收容点医疗接近区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `holding_yard__holding_point` | `holding_point` | `holding_yard` | `road` | 收容点南侧院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `holding_yard__holding_medical_corner` | `holding_medical_corner` | `holding_yard` | `road` | 收容点南侧院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_south_lane__slum_house` | `slum_house` | `slum_south_lane` | `road` | 南部住宅横巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_south_lane__holding_yard` | `holding_yard` | `slum_south_lane` | `road` | 南部住宅横巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_south_lane__slum_house_b` | `slum_house_b` | `slum_south_lane` | `road` | 南部住宅横巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_south_housing__slum_house_b` | `slum_house_b` | `slum_south_housing` | `door` | 南部低层住宅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_south_housing__slum_south_lane` | `slum_south_lane` | `slum_south_housing` | `road` | 南部低层住宅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `ruin_back_lane__ruin_b_entry` | `ruin_b_entry` | `ruin_back_lane` | `road` | 危楼北侧接近巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `ruin_back_lane__ruin_block` | `ruin_block` | `ruin_back_lane` | `road` | 危楼北侧接近巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `ruin_east_court__ruin_back_lane` | `ruin_back_lane` | `ruin_east_court` | `road` | 危楼东侧空院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `ruin_east_court__ruin_b_entry` | `ruin_b_entry` | `ruin_east_court` | `road` | 危楼东侧空院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `ruin_a_landing__ruin_a_roof` | `ruin_a_roof` | `ruin_a_landing` | `stairs` | 甲危楼侧梯平台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `ruin_a_landing__slum_south_housing` | `slum_south_housing` | `ruin_a_landing` | `stairs` | 甲危楼侧梯平台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_far_south__slum_south_lane` | `slum_south_lane` | `slum_far_south` | `road` | 南端居民支巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_far_south__slum_south_housing` | `slum_south_housing` | `slum_far_south` | `road` | 南端居民支巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_far_south__ruin_a_landing` | `ruin_a_landing` | `slum_far_south` | `road` | 南端居民支巷连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_common_hall__holding_yard` | `holding_yard` | `slum_common_hall` | `door` | 南端共用门厅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `slum_common_hall__slum_far_south` | `slum_far_south` | `slum_common_hall` | `door` | 南端共用门厅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_north_wallwalk__lg_gate` | `lg_gate` | `lg_north_wallwalk` | `road` | 北入口城墙内沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_west_road__lg_north_wallwalk` | `lg_north_wallwalk` | `lg_west_road` | `road` | 近卫局西侧城市支路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_west_road__lg_screen` | `lg_screen` | `lg_west_road` | `road` | 近卫局西侧城市支路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_west_housing__lg_west_road` | `lg_west_road` | `lg_west_housing` | `road` | 西侧居民街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_west_housing__lg_liaison` | `lg_liaison` | `lg_west_housing` | `road` | 西侧居民街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_south_road__lg_liaison` | `lg_liaison` | `lg_south_road` | `road` | 南侧公共服务路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_medical_backstreet__lg_liaison` | `lg_liaison` | `lg_medical_backstreet` | `road` | 联络处东侧街道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_medical_backstreet__lg_hq` | `lg_hq` | `lg_medical_backstreet` | `road` | 联络处东侧街道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_medical_backstreet__lg_south_road` | `lg_south_road` | `lg_medical_backstreet` | `road` | 联络处东侧街道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_civic_east__lg_dock` | `lg_dock` | `lg_civic_east` | `road` | 东部公共服务街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_civic_east__lg_medical_backstreet` | `lg_medical_backstreet` | `lg_civic_east` | `road` | 东部公共服务街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_port_front__lg_dock` | `lg_dock` | `lg_port_front` | `road` | 东码头临港街连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_port_front__lg_civic_east` | `lg_civic_east` | `lg_port_front` | `road` | 东码头临港街连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_waterfront__lg_dock` | `lg_dock` | `lg_waterfront` | `road` | 东岸堤顶道路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_waterfront__lg_pipeline` | `lg_pipeline` | `lg_waterfront` | `road` | 东岸堤顶道路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_waterfront__lg_port_front` | `lg_port_front` | `lg_waterfront` | `road` | 东岸堤顶道路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_harbor_water__lg_waterfront` | `lg_waterfront` | `lg_harbor_water` | `shore` | 码头外水面连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / false |
| `lg_harbor_water__lg_port_front` | `lg_port_front` | `lg_harbor_water` | `shore` | 码头外水面连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / false |
| `lg_east_road__lg_waterfront` | `lg_waterfront` | `lg_east_road` | `road` | 东部堤岸接近路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_east_road__lg_pipeline` | `lg_pipeline` | `lg_east_road` | `road` | 东部堤岸接近路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_northeast_court__lg_pipeline` | `lg_pipeline` | `lg_northeast_court` | `road` | 东北街区空坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_northeast_court__lg_market` | `lg_market` | `lg_northeast_court` | `road` | 东北街区空坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_northeast_court__lg_east_road` | `lg_east_road` | `lg_northeast_court` | `road` | 东北街区空坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_market_backstreet__lg_gate` | `lg_gate` | `lg_market_backstreet` | `road` | 早市北侧街道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_market_backstreet__lg_market` | `lg_market` | `lg_market_backstreet` | `road` | 早市北侧街道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_market_backstreet__lg_northeast_court` | `lg_northeast_court` | `lg_market_backstreet` | `road` | 早市北侧街道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_commuter_street__lg_north_wallwalk` | `lg_north_wallwalk` | `lg_commuter_street` | `road` | 西侧通勤街连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_commuter_street__lg_west_road` | `lg_west_road` | `lg_commuter_street` | `road` | 西侧通勤街连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_civic_plaza__lg_south_road` | `lg_south_road` | `lg_civic_plaza` | `road` | 南部公共广场连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_civic_plaza__lg_medical_backstreet` | `lg_medical_backstreet` | `lg_civic_plaza` | `road` | 南部公共广场连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_civic_plaza__lg_civic_east` | `lg_civic_east` | `lg_civic_plaza` | `road` | 南部公共广场连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_office_rear__lg_civic_east` | `lg_civic_east` | `lg_office_rear` | `road` | 公共服务后街连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_office_rear__lg_civic_plaza` | `lg_civic_plaza` | `lg_office_rear` | `road` | 公共服务后街连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_wharf_approach__lg_port_front` | `lg_port_front` | `lg_wharf_approach` | `road` | 码头南侧接近路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_wharf_approach__lg_civic_east` | `lg_civic_east` | `lg_wharf_approach` | `road` | 码头南侧接近路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_wharf_approach__lg_office_rear` | `lg_office_rear` | `lg_wharf_approach` | `road` | 码头南侧接近路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_registration__lg_screen_entry` | `lg_screen_entry` | `lg_screen_registration` | `door` | 筛查登记前室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_queue__lg_screen_entry` | `lg_screen_entry` | `lg_screen_queue` | `road` | 筛查入口候检坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_queue__lg_screen_registration` | `lg_screen_registration` | `lg_screen_queue` | `road` | 筛查入口候检坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_medical_store__lg_screening_lane` | `lg_screening_lane` | `lg_screen_medical_store` | `door` | 筛查医疗准备间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_medical_store__lg_screen_queue` | `lg_screen_queue` | `lg_screen_medical_store` | `door` | 筛查医疗准备间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_staff_access__lg_screen_medical_store` | `lg_screen_medical_store` | `lg_screen_staff_access` | `road` | 医护内部通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_staff_access__lg_isolation_room` | `lg_isolation_room` | `lg_screen_staff_access` | `door` | 医护内部通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_sampling__lg_isolation_room` | `lg_isolation_room` | `lg_screen_sampling` | `door` | 采样侧间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_wash__lg_observation_room` | `lg_observation_room` | `lg_screen_wash` | `door` | 筛查清洁间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_screen_wash__lg_screen_sampling` | `lg_screen_sampling` | `lg_screen_wash` | `door` | 筛查清洁间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_observation_corridor__lg_observation_room` | `lg_observation_room` | `lg_observation_corridor` | `door` | 常规观察后走廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_observation_corridor__lg_screen_wash` | `lg_screen_wash` | `lg_observation_corridor` | `road` | 常规观察后走廊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_observation_court__lg_observation_corridor` | `lg_observation_corridor` | `lg_observation_court` | `road` | 观察区外院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_observation_court__lg_screen_wash` | `lg_screen_wash` | `lg_observation_court` | `door` | 观察区外院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_entry__lg_hq` | `lg_hq` | `lg_hq_entry` | `detail` | 整体区域的详情入口 | 近卫局正门前场是对应整体区域的内部布局入口，不增加 Graph 层级。 | `["area_refinement"]` | true / true |
| `lg_hq_lobby__lg_hq_entry` | `lg_hq_entry` | `lg_hq_lobby` | `door` | 近卫局门厅连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_duty_room__lg_hq_lobby` | `lg_hq_lobby` | `lg_hq_duty_room` | `door` | 近卫局值班室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_briefing__lg_hq_lobby` | `lg_hq_lobby` | `lg_hq_briefing` | `door` | 督察组简报室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_dispatch__lg_hq_duty_room` | `lg_hq_duty_room` | `lg_hq_dispatch` | `door` | 近卫局调度室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_dispatch__lg_hq_briefing` | `lg_hq_briefing` | `lg_hq_dispatch` | `door` | 近卫局调度室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_records__lg_hq_lobby` | `lg_hq_lobby` | `lg_hq_records` | `door` | 证件与档案窗口连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_records__lg_hq_briefing` | `lg_hq_briefing` | `lg_hq_records` | `door` | 证件与档案窗口连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_yard__lg_hq_lobby` | `lg_hq_lobby` | `lg_hq_yard` | `road` | 近卫局内院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_yard__lg_hq_records` | `lg_hq_records` | `lg_hq_yard` | `road` | 近卫局内院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_service__lg_hq_records` | `lg_hq_records` | `lg_hq_service` | `road` | 近卫局后勤通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_hq_service__lg_hq_briefing` | `lg_hq_briefing` | `lg_hq_service` | `door` | 近卫局后勤通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_entry__lg_dock` | `lg_dock` | `lg_dock_entry` | `detail` | 整体区域的详情入口 | 东码头外场是对应整体区域的内部布局入口，不增加 Graph 层级。 | `["area_refinement"]` | true / true |
| `lg_dock_access__lg_dock_entry` | `lg_dock_entry` | `lg_dock_access` | `road` | 码头进场通道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_apron__lg_dock_access` | `lg_dock_access` | `lg_dock_apron` | `road` | 码头装卸地坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_shed__lg_dock_access` | `lg_dock_access` | `lg_dock_shed` | `door` | 码头货棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_shed__lg_dock_apron` | `lg_dock_apron` | `lg_dock_shed` | `door` | 码头货棚连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_office__lg_dock_entry` | `lg_dock_entry` | `lg_dock_office` | `door` | 码头管理房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_office__lg_dock_shed` | `lg_dock_shed` | `lg_dock_office` | `door` | 码头管理房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_quay__lg_dock_apron` | `lg_dock_apron` | `lg_dock_quay` | `road` | 临水岸沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_basin__lg_dock_quay` | `lg_dock_quay` | `lg_dock_basin` | `shore` | 码头泊位水面连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / false |
| `lg_dock_basin__lg_dock_apron` | `lg_dock_apron` | `lg_dock_basin` | `shore` | 码头泊位水面连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / false |
| `lg_dock_service__lg_dock_shed` | `lg_dock_shed` | `lg_dock_service` | `road` | 码头后勤支路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_service__lg_dock_apron` | `lg_dock_apron` | `lg_dock_service` | `road` | 码头后勤支路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_dock_service__lg_dock_quay` | `lg_dock_quay` | `lg_dock_service` | `road` | 码头后勤支路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_pipe_entry__lg_pipeline` | `lg_pipeline` | `lg_pipe_entry` | `detail` | 整体区域的详情入口 | 地下管道检修口是对应整体区域的内部布局入口，不增加 Graph 层级。 | `["area_refinement"]` | true / true |
| `lg_pipe_stairs__lg_pipe_entry` | `lg_pipe_entry` | `lg_pipe_stairs` | `stairs` | 检修口下行梯道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_pipe_walk__lg_pipe_stairs` | `lg_pipe_stairs` | `lg_pipe_walk` | `road` | 管道检修走道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_pipe_gate__lg_pipe_walk` | `lg_pipe_walk` | `lg_pipe_gate` | `road` | 地下闸门工位连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_pipe_sump__lg_pipe_stairs` | `lg_pipe_stairs` | `lg_pipe_sump` | `road` | 管道集水坑沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_pipe_sump__lg_pipe_walk` | `lg_pipe_walk` | `lg_pipe_sump` | `road` | 管道集水坑沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_pipe_service__lg_pipe_gate` | `lg_pipe_gate` | `lg_pipe_service` | `door` | 管道设备支间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_pipe_service__lg_pipe_walk` | `lg_pipe_walk` | `lg_pipe_service` | `door` | 管道设备支间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |

```mermaid
flowchart LR
  subgraph slum_detail ["贫民区详情<br/>slum_detail"]
    G_water_cellar_interior{{"水塔地窖<br/>water_cellar_interior<br/>(2, 0)"}}
    G_slum_south{{"贫民区南侧巷口<br/>slum_south<br/>(1, 1)"}}
    G_ruin_block{{"危楼间推进路线<br/>ruin_block<br/>(2, 1)"}}
    G_ruin_a_entry{{"甲危楼入口<br/>ruin_a_entry<br/>(2, 2)"}}
    G_ruin_a_roof{{"甲危楼楼顶<br/>ruin_a_roof<br/>(2, 3)"}}
    G_ruin_b_entry{{"乙危楼入口<br/>ruin_b_entry<br/>(3, 1)"}}
    G_ruin_b_roof{{"乙危楼楼顶<br/>ruin_b_roof<br/>(3, 2)"}}
    G_slum_house{{"搜查住宅甲<br/>slum_house<br/>(0, 2)"}}
    G_slum_house_b{{"搜查住宅乙<br/>slum_house_b<br/>(1, 2)"}}
    G_holding_point{{"临时收容点<br/>holding_point<br/>(-1, 2)"}}
    G_holding_medical_corner{{"收容点医疗接近区<br/>holding_medical_corner<br/>(-2, 3)"}}
    G_holding_yard{{"收容点南侧院地<br/>holding_yard<br/>(-1, 3)"}}
    G_slum_south_lane{{"南部住宅横巷<br/>slum_south_lane<br/>(0, 3)"}}
    G_slum_south_housing{{"南部低层住宅<br/>slum_south_housing<br/>(1, 3)"}}
    G_ruin_back_lane{{"危楼北侧接近巷<br/>ruin_back_lane<br/>(3, 0)"}}
    G_ruin_east_court{{"危楼东侧空院<br/>ruin_east_court<br/>(4, 0)"}}
    G_ruin_a_landing{{"甲危楼侧梯平台<br/>ruin_a_landing<br/>(1, 4)"}}
    G_slum_far_south{{"南端居民支巷<br/>slum_far_south<br/>(0, 4)"}}
    G_slum_common_hall{{"南端共用门厅<br/>slum_common_hall<br/>(-1, 4)"}}
    G_water_tower{{"旧水塔下（既有）<br/>water_tower<br/>(1, 0)"}}
    G_slum_school_lane{{"贫民区近学校边缘（既有）<br/>slum_school_lane<br/>(0, 1)"}}
    G_slum_tenement_hall{{"西南住宅门厅（既有）<br/>slum_tenement_hall<br/>(-2, 2)"}}
  end
  subgraph lungmen ["龙门<br/>lungmen"]
    G_lg_gate{{"龙门北入口<br/>lg_gate<br/>(0, 0)"}}
    G_lg_screen{{"龙门筛查点<br/>lg_screen<br/>(0, 1)"}}
    G_lg_hq{{"龙门近卫局<br/>lg_hq<br/>(1, 1)"}}
    G_lg_liaison{{"罗德岛龙门联络处<br/>lg_liaison<br/>(0, 2)"}}
    G_lg_market{{"龙门早市<br/>lg_market<br/>(1, 0)"}}
    G_lg_dock{{"龙门东码头<br/>lg_dock<br/>(2, 1)"}}
    G_lg_pipeline{{"龙门地下管道<br/>lg_pipeline<br/>(2, 0)"}}
    G_lg_north_wallwalk{{"北入口城墙内沿<br/>lg_north_wallwalk<br/>(-1, 0)"}}
    G_lg_west_road{{"近卫局西侧城市支路<br/>lg_west_road<br/>(-1, 1)"}}
    G_lg_west_housing{{"西侧居民街坊<br/>lg_west_housing<br/>(-1, 2)"}}
    G_lg_south_road{{"南侧公共服务路<br/>lg_south_road<br/>(0, 3)"}}
    G_lg_medical_backstreet{{"联络处东侧街道<br/>lg_medical_backstreet<br/>(1, 2)"}}
    G_lg_civic_east{{"东部公共服务街坊<br/>lg_civic_east<br/>(2, 2)"}}
    G_lg_port_front{{"东码头临港街<br/>lg_port_front<br/>(3, 1)"}}
    G_lg_waterfront{{"东岸堤顶道路<br/>lg_waterfront<br/>(3, 0)"}}
    G_lg_harbor_water{{"码头外水面<br/>lg_harbor_water<br/>(4, 0)"}}
    G_lg_east_road{{"东部堤岸接近路<br/>lg_east_road<br/>(3, -1)"}}
    G_lg_northeast_court{{"东北街区空坪<br/>lg_northeast_court<br/>(2, -1)"}}
    G_lg_market_backstreet{{"早市北侧街道<br/>lg_market_backstreet<br/>(1, -1)"}}
    G_lg_commuter_street{{"西侧通勤街<br/>lg_commuter_street<br/>(-2, 1)"}}
    G_lg_civic_plaza{{"南部公共广场<br/>lg_civic_plaza<br/>(1, 3)"}}
    G_lg_office_rear{{"公共服务后街<br/>lg_office_rear<br/>(2, 3)"}}
    G_lg_wharf_approach{{"码头南侧接近路<br/>lg_wharf_approach<br/>(3, 2)"}}
  end
  subgraph lg_screen_detail ["龙门筛查点详情<br/>lg_screen_detail"]
    G_lg_screen_entry{{"筛查点入口<br/>lg_screen_entry<br/>(0, 0)"}}
    G_lg_screening_lane{{"筛查通道<br/>lg_screening_lane<br/>(1, 0)"}}
    G_lg_observation_room{{"常规观察室<br/>lg_observation_room<br/>(2, 0)"}}
    G_lg_isolation_room{{"筛查点隔离观察室<br/>lg_isolation_room<br/>(2, -1)"}}
    G_lg_screen_registration{{"筛查登记前室<br/>lg_screen_registration<br/>(-1, 0)"}}
    G_lg_screen_queue{{"筛查入口候检坪<br/>lg_screen_queue<br/>(0, -1)"}}
    G_lg_screen_medical_store{{"筛查医疗准备间<br/>lg_screen_medical_store<br/>(1, -1)"}}
    G_lg_screen_staff_access{{"医护内部通道<br/>lg_screen_staff_access<br/>(2, -2)"}}
    G_lg_screen_sampling{{"采样侧间<br/>lg_screen_sampling<br/>(3, -1)"}}
    G_lg_screen_wash{{"筛查清洁间<br/>lg_screen_wash<br/>(3, 0)"}}
    G_lg_observation_corridor{{"常规观察后走廊<br/>lg_observation_corridor<br/>(2, 1)"}}
    G_lg_observation_court{{"观察区外院<br/>lg_observation_court<br/>(3, 1)"}}
  end
  subgraph lg_hq_detail ["龙门近卫局详情<br/>lg_hq_detail"]
    G_lg_hq_entry{{"近卫局正门前场<br/>lg_hq_entry<br/>(0, 0)"}}
    G_lg_hq_lobby{{"近卫局门厅<br/>lg_hq_lobby<br/>(1, 0)"}}
    G_lg_hq_duty_room{{"近卫局值班室<br/>lg_hq_duty_room<br/>(1, -1)"}}
    G_lg_hq_briefing{{"督察组简报室<br/>lg_hq_briefing<br/>(2, 0)"}}
    G_lg_hq_dispatch{{"近卫局调度室<br/>lg_hq_dispatch<br/>(2, -1)"}}
    G_lg_hq_records{{"证件与档案窗口<br/>lg_hq_records<br/>(1, 1)"}}
    G_lg_hq_yard{{"近卫局内院<br/>lg_hq_yard<br/>(0, 1)"}}
    G_lg_hq_service{{"近卫局后勤通道<br/>lg_hq_service<br/>(2, 1)"}}
  end
  subgraph lg_dock_detail ["龙门东码头详情<br/>lg_dock_detail"]
    G_lg_dock_entry{{"东码头外场<br/>lg_dock_entry<br/>(0, 0)"}}
    G_lg_dock_access{{"码头进场通道<br/>lg_dock_access<br/>(1, 0)"}}
    G_lg_dock_apron{{"码头装卸地坪<br/>lg_dock_apron<br/>(2, 0)"}}
    G_lg_dock_shed{{"码头货棚<br/>lg_dock_shed<br/>(1, 1)"}}
    G_lg_dock_office{{"码头管理房<br/>lg_dock_office<br/>(0, 1)"}}
    G_lg_dock_quay{{"临水岸沿<br/>lg_dock_quay<br/>(3, 0)"}}
    G_lg_dock_basin{{"码头泊位水面<br/>lg_dock_basin<br/>(3, -1)"}}
    G_lg_dock_service{{"码头后勤支路<br/>lg_dock_service<br/>(2, 1)"}}
  end
  subgraph lg_pipeline_detail ["龙门地下管道详情<br/>lg_pipeline_detail"]
    G_lg_pipe_entry{{"地下管道检修口<br/>lg_pipe_entry<br/>(0, 0)"}}
    G_lg_pipe_stairs{{"检修口下行梯道<br/>lg_pipe_stairs<br/>(1, 0)"}}
    G_lg_pipe_walk{{"管道检修走道<br/>lg_pipe_walk<br/>(2, 0)"}}
    G_lg_pipe_gate{{"地下闸门工位<br/>lg_pipe_gate<br/>(2, -1)"}}
    G_lg_pipe_sump{{"管道集水坑沿<br/>lg_pipe_sump<br/>(1, 1)"}}
    G_lg_pipe_service{{"管道设备支间<br/>lg_pipe_service<br/>(3, -1)"}}
  end
  G_water_tower ---|door| G_water_cellar_interior
  G_water_tower ---|road| G_slum_south
  G_slum_south ---|road| G_ruin_block
  G_ruin_block ---|road| G_ruin_a_entry
  G_ruin_a_entry ---|stairs| G_ruin_a_roof
  G_ruin_block ---|road| G_ruin_b_entry
  G_ruin_b_entry ---|stairs| G_ruin_b_roof
  G_slum_south ---|road| G_slum_house
  G_slum_house ---|road| G_holding_point
  G_slum_south ---|door| G_slum_house_b
  G_slum_school_lane ---|road| G_slum_house
  G_slum_school_lane ---|road| G_holding_point
  G_lg_gate ---|road| G_lg_market
  G_lg_market ---|road| G_lg_hq
  G_lg_hq ---|road| G_lg_liaison
  G_lg_liaison ---|road| G_lg_screen
  G_lg_screen ---|road| G_lg_gate
  G_lg_hq ---|road| G_lg_screen
  G_lg_hq ---|road| G_lg_dock
  G_lg_hq ---|road| G_lg_pipeline
  G_lg_screen ---|detail| G_lg_screen_entry
  G_lg_screen_entry ---|door| G_lg_screening_lane
  G_lg_screening_lane ---|door| G_lg_observation_room
  G_lg_screening_lane ---|door| G_lg_isolation_room
  G_holding_point ---|road| G_holding_medical_corner
  G_slum_tenement_hall ---|road| G_holding_medical_corner
  G_holding_point ---|road| G_holding_yard
  G_holding_medical_corner ---|road| G_holding_yard
  G_slum_house ---|road| G_slum_south_lane
  G_holding_yard ---|road| G_slum_south_lane
  G_slum_house_b ---|road| G_slum_south_lane
  G_slum_house_b ---|door| G_slum_south_housing
  G_slum_south_lane ---|road| G_slum_south_housing
  G_ruin_b_entry ---|road| G_ruin_back_lane
  G_ruin_block ---|road| G_ruin_back_lane
  G_ruin_back_lane ---|road| G_ruin_east_court
  G_ruin_b_entry ---|road| G_ruin_east_court
  G_ruin_a_roof ---|stairs| G_ruin_a_landing
  G_slum_south_housing ---|stairs| G_ruin_a_landing
  G_slum_south_lane ---|road| G_slum_far_south
  G_slum_south_housing ---|road| G_slum_far_south
  G_ruin_a_landing ---|road| G_slum_far_south
  G_holding_yard ---|door| G_slum_common_hall
  G_slum_far_south ---|door| G_slum_common_hall
  G_lg_gate ---|road| G_lg_north_wallwalk
  G_lg_north_wallwalk ---|road| G_lg_west_road
  G_lg_screen ---|road| G_lg_west_road
  G_lg_west_road ---|road| G_lg_west_housing
  G_lg_liaison ---|road| G_lg_west_housing
  G_lg_liaison ---|road| G_lg_south_road
  G_lg_liaison ---|road| G_lg_medical_backstreet
  G_lg_hq ---|road| G_lg_medical_backstreet
  G_lg_south_road ---|road| G_lg_medical_backstreet
  G_lg_dock ---|road| G_lg_civic_east
  G_lg_medical_backstreet ---|road| G_lg_civic_east
  G_lg_dock ---|road| G_lg_port_front
  G_lg_civic_east ---|road| G_lg_port_front
  G_lg_dock ---|road| G_lg_waterfront
  G_lg_pipeline ---|road| G_lg_waterfront
  G_lg_port_front ---|road| G_lg_waterfront
  G_lg_waterfront ---|shore| G_lg_harbor_water
  G_lg_port_front ---|shore| G_lg_harbor_water
  G_lg_waterfront ---|road| G_lg_east_road
  G_lg_pipeline ---|road| G_lg_east_road
  G_lg_pipeline ---|road| G_lg_northeast_court
  G_lg_market ---|road| G_lg_northeast_court
  G_lg_east_road ---|road| G_lg_northeast_court
  G_lg_gate ---|road| G_lg_market_backstreet
  G_lg_market ---|road| G_lg_market_backstreet
  G_lg_northeast_court ---|road| G_lg_market_backstreet
  G_lg_north_wallwalk ---|road| G_lg_commuter_street
  G_lg_west_road ---|road| G_lg_commuter_street
  G_lg_south_road ---|road| G_lg_civic_plaza
  G_lg_medical_backstreet ---|road| G_lg_civic_plaza
  G_lg_civic_east ---|road| G_lg_civic_plaza
  G_lg_civic_east ---|road| G_lg_office_rear
  G_lg_civic_plaza ---|road| G_lg_office_rear
  G_lg_port_front ---|road| G_lg_wharf_approach
  G_lg_civic_east ---|road| G_lg_wharf_approach
  G_lg_office_rear ---|road| G_lg_wharf_approach
  G_lg_screen_entry ---|door| G_lg_screen_registration
  G_lg_screen_entry ---|road| G_lg_screen_queue
  G_lg_screen_registration ---|road| G_lg_screen_queue
  G_lg_screening_lane ---|door| G_lg_screen_medical_store
  G_lg_screen_queue ---|door| G_lg_screen_medical_store
  G_lg_screen_medical_store ---|road| G_lg_screen_staff_access
  G_lg_isolation_room ---|door| G_lg_screen_staff_access
  G_lg_isolation_room ---|door| G_lg_screen_sampling
  G_lg_observation_room ---|door| G_lg_screen_wash
  G_lg_screen_sampling ---|door| G_lg_screen_wash
  G_lg_observation_room ---|door| G_lg_observation_corridor
  G_lg_screen_wash ---|road| G_lg_observation_corridor
  G_lg_observation_corridor ---|road| G_lg_observation_court
  G_lg_screen_wash ---|door| G_lg_observation_court
  G_lg_hq ---|detail| G_lg_hq_entry
  G_lg_hq_entry ---|door| G_lg_hq_lobby
  G_lg_hq_lobby ---|door| G_lg_hq_duty_room
  G_lg_hq_lobby ---|door| G_lg_hq_briefing
  G_lg_hq_duty_room ---|door| G_lg_hq_dispatch
  G_lg_hq_briefing ---|door| G_lg_hq_dispatch
  G_lg_hq_lobby ---|door| G_lg_hq_records
  G_lg_hq_briefing ---|door| G_lg_hq_records
  G_lg_hq_lobby ---|road| G_lg_hq_yard
  G_lg_hq_records ---|road| G_lg_hq_yard
  G_lg_hq_records ---|road| G_lg_hq_service
  G_lg_hq_briefing ---|door| G_lg_hq_service
  G_lg_dock ---|detail| G_lg_dock_entry
  G_lg_dock_entry ---|road| G_lg_dock_access
  G_lg_dock_access ---|road| G_lg_dock_apron
  G_lg_dock_access ---|door| G_lg_dock_shed
  G_lg_dock_apron ---|door| G_lg_dock_shed
  G_lg_dock_entry ---|door| G_lg_dock_office
  G_lg_dock_shed ---|door| G_lg_dock_office
  G_lg_dock_apron ---|road| G_lg_dock_quay
  G_lg_dock_quay ---|shore| G_lg_dock_basin
  G_lg_dock_apron ---|shore| G_lg_dock_basin
  G_lg_dock_shed ---|road| G_lg_dock_service
  G_lg_dock_apron ---|road| G_lg_dock_service
  G_lg_dock_quay ---|road| G_lg_dock_service
  G_lg_pipeline ---|detail| G_lg_pipe_entry
  G_lg_pipe_entry ---|stairs| G_lg_pipe_stairs
  G_lg_pipe_stairs ---|road| G_lg_pipe_walk
  G_lg_pipe_walk ---|road| G_lg_pipe_gate
  G_lg_pipe_stairs ---|road| G_lg_pipe_sump
  G_lg_pipe_walk ---|road| G_lg_pipe_sump
  G_lg_pipe_gate ---|door| G_lg_pipe_service
  G_lg_pipe_walk ---|door| G_lg_pipe_service
```

## Round 3

本轮显露切城东侧出城口及城郊道路、废弃农田、林带和坡地，展开农业站与谷仓内部，并补齐龙门城外临时检查哨、扣车场接近空间、旧货仓隔离区和引擎排热设施外围。后轮追加只列新地块与新 Connection，既有地点身份与状态由上一轮承接。

三处地图圈定的制高点保留 sightline:heat_tower 标签；其他背景山脊不成为新增观测点，视线不产生步行连接。农业站主屋在爆炸前后保持同一位置，不在 Round 初始化时把本轮毁坏写入地表；车辆痕迹、搜获证物和警戒完成仍须有真实事件证据。农业站东北两公里、城外两公里和爆炸点周围两公里是 Input 文字范围，不从各自局部 q/r 或 cell_size 换算。隔离区内侧附属房间均经看守门口进入，不另造绕过入口的通路。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `chernobog` | `chernobog_graph` | 切城（切尔诺伯格） | 切城主城区与城界概览：北门、西门、工业带、中央大道、广场、医院、学校、前哨、指挥塔及相邻居民街坊和环城支路；整体区域经 detail 展开内部布局。 | `1.9` | `null` | `east_exit`、`city_east_belt`、`city_east_staging`、`city_southeast_housing` |
| `east_outskirts` | `chernobog_graph` | 切城东侧城郊 | 切城东侧城郊的道路、废弃农田、林带和山脊，包含农业站、东北林间谷仓、三处明确观测点与警戒范围；其余环境坡地不新增视线或证据要求，公里距离不由局部坐标换算。 | `1.9` | `null` | `east_junction_1`、`east_junction_2`、`east_junction_3`、`forest_trail`、`farm_station`、`barn`、`exhaust_view`、`viewpoint_two`、`viewpoint_three`、`farm_cordon_west`、`farm_cordon_south`、`farm_cordon_east`、`farm_cordon_north`、`east_north_ridge`、`east_north_grove`、`east_high_plateau`、`east_forest_north`、`east_forest_upper`、`east_trail_grove`、`east_barn_court`、`east_wood_edge`、`east_ridge_tip`、`east_lowland`、`east_field_edge`、`east_drain_field`、`east_south_terrace`、`east_south_field`、`east_far_south`、`east_southwest_field`、`east_west_field`、`east_west_approach`、`east_west_ridge`、`east_dry_channel`、`east_southwest_path` |
| `farm_detail` | `chernobog_graph` | 废弃农业站详情 | 细化农业站整体：入口、主屋与角落、储物与工具间、旧温室、外围院地、试验田、排水沟和东侧灌木；爆炸前后保留同一地点身份。 | `1.6` | `null` | `farm_entry`、`farm_room`、`farm_corner`、`farm_yard`、`farm_drain`、`farm_bush_east`、`farm_rear_yard`、`farm_tool_room`、`farm_store_room`、`farm_greenhouse_base`、`farm_pump_edge`、`farm_south_yard`、`farm_field_row`、`farm_east_hedge`、`farm_drain_crossing` |
| `barn_detail` | `chernobog_graph` | 废弃谷仓详情 | 细化谷仓整体：门前荒坪、装卸侧坪、室内地面、过道与储物空间、横梁检视位置和梯台；环境空间不新增痕迹或人员。 | `1.6` | `null` | `barn_entry`、`barn_floor`、`barn_beam`、`barn_forecourt`、`barn_loading`、`barn_side_aisle`、`barn_storage`、`barn_rear_space`、`barn_loft_landing`、`barn_service_aisle`、`barn_field_margin` |
| `lungmen` | `chernobog_graph` | 龙门 | 龙门城区与北侧城界概览：北入口、近卫局、联络处、市场、筛查点、东码头和地下管道，辅以居民街坊、沿岸支路及逐轮显露的城外检查空间。 | `1.9` | `null` | `lg_north_road`、`lg_outpost2`、`lg_bypass`、`lg_impound`、`lg_outer_west_approach`、`lg_outer_west_shoulder`、`lg_outer_north_approach`、`lg_bypass_outer`、`lg_impound_yard`、`lg_impound_office` |
| `lg_outpost_detail` | `chernobog_graph` | 城外临时检查哨详情 | 细化城外临时检查哨整体：路障接近、拦查地坪、等候与扣留场地、车辆检查、勤务和单独询问室；与扣车场及筛查点分开。 | `1.6` | `null` | `outpost2_approach`、`outpost2_yard`、`outpost2_question_room`、`outpost2_inspection`、`outpost2_waiting`、`outpost2_office`、`outpost2_barrier_approach`、`outpost2_aid_room`、`outpost2_vehicle_check`、`outpost2_service_yard` |
| `lg_screen_detail` | `chernobog_graph` | 龙门筛查点详情 | 细化筛查点整体：候检与登记、筛查通道、采样与医护区、隔离观察和常规观察空间，以及后续启用的旧货仓隔离区；不同患者目的地保持独立。 | `1.6` | `null` | `lg_quarantine_door`、`lg_quarantine`、`lg_quarantine_anteroom`、`lg_quarantine_wash`、`lg_quarantine_outer_yard`、`lg_quarantine_service`、`lg_quarantine_store` |
| `industrial_detail` | `chernobog_graph` | 工业区引擎维护空间 | 细化工业区引擎维护空间：维修车间、工具库、检修廊道、三台机组、备用电源、配电冷却设施、控制区和逐轮显露的排热塔外围。 | `1.6` | `null` | `heat_tower`、`heat_tower_service`、`heat_tower_frame`、`heat_tower_platform` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `east_exit` | `chernobog` | 切城东侧出城口 | 军警搜索队与罗德岛侦察组前往东侧城郊的出城位置。 | (2, 0) | `exit` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `east_junction_1` | `east_outskirts` | 城郊第一路口 | 侦察组原路撤回时标记的三个路口之一。 | (0, 0) | `junction` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `east_junction_2` | `east_outskirts` | 城郊第二路口 | 分岔至农业站的路口，也是返程标记之一。 | (1, 0) | `junction` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `east_junction_3` | `east_outskirts` | 城郊第三路口 | 连接林间小路的路口，也是返程标记之一。 | (2, 0) | `junction` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `forest_trail` | `east_outskirts` | 农站东北林间小路 | 原文农业站东北两公里林间、被频繁踩踏的小路；该文字距离不由局部 q/r 推导。 | (2, -1) | `forest_path` | `["input:northeast_two_km"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `farm_station` | `east_outskirts` | 废弃农业站 | 农业站场地整体；其详情还原主屋、院地和沟灌，周围警戒范围属于本一级城郊区。 | (1, 1) | `farm` | `[]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `barn` | `east_outskirts` | 废弃谷仓 | 沿林间小路追踪到的谷仓整体，位于农业站东北方向。 | (3, -1) | `barn` | `[]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `exhaust_view` | `east_outskirts` | 第一城郊制高点 | 半张地图圈出的观测点之一，可直视 heat_tower；视线不是可通行 Connection。 | (0, -1) | `high_ground` | `["sightline:heat_tower"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `viewpoint_two` | `east_outskirts` | 第二城郊制高点 | 第二个标注观测的制高点，可直视 heat_tower；不要求本轮搜索队到访。 | (1, -2) | `high_ground` | `["sightline:heat_tower"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `viewpoint_three` | `east_outskirts` | 第三城郊制高点 | 第三个标注观测的制高点，可直视 heat_tower；不要求本轮搜索队到访。 | (2, -2) | `high_ground` | `["sightline:heat_tower"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `farm_cordon_west` | `east_outskirts` | 爆炸点外围西侧警戒区 | 爆炸点周围两公里警戒范围的西侧表达；不是新增固定哨位数量要求。 | (0, 1) | `perimeter` | `["scope:two_km"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_cordon_south` | `east_outskirts` | 爆炸点外围南侧警戒区 | 爆炸点周围两公里警戒范围的南侧表达。 | (1, 2) | `perimeter` | `["scope:two_km"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_cordon_east` | `east_outskirts` | 爆炸点外围东侧警戒区 | 爆炸点周围两公里警戒范围的东侧表达。 | (2, 1) | `perimeter` | `["scope:two_km"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_cordon_north` | `east_outskirts` | 爆炸点外围北侧警戒区 | 爆炸点周围两公里警戒范围的北侧表达。 | (1, -1) | `perimeter` | `["scope:two_km"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_entry` | `farm_detail` | 农业站入口 | 农业站场地整体详情入口。 | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_room` | `farm_detail` | 农业站主屋及残址 | 临时据点设施所在主屋；爆炸后的毁坏与废墟搜查保持同一位置身份。 | (1, 0) | `building` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `farm_corner` | `farm_detail` | 据点角落 | 发现半张手绘地图的位置。 | (2, 0) | `building` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `farm_yard` | `farm_detail` | 农业站外围院地 | 搜索队继续搜索并接近排水沟的外围场地。 | (0, 1) | `yard` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_drain` | `farm_detail` | 农业站排水沟 | 找到被踩碎对讲机的位置，不与东侧灌木内完好无线电混淆。 | (1, 1) | `drain` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_bush_east` | `farm_detail` | 爆炸点东侧灌木 | 找到仍能使用、频率锁定的无线电的位置。 | (2, 1) | `bush` | `[]` | true / true | `Assets/terrain/Ark/forest.json` |
| `barn_entry` | `barn_detail` | 谷仓入口 | 谷仓整体详情入口。 | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `barn_floor` | `barn_detail` | 谷仓地面 | 油渍、车辙、照明检查与拾取螺栓的位置。 | (1, 0) | `barn_floor` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_beam` | `barn_detail` | 谷仓横梁检视位置 | 徽章所在横梁位置；发现和拍照并不强制人物攀登。 | (1, 1) | `beam` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_north_road` | `lungmen` | 龙门北侧城外道路 | 连接原北入口与外移的临时检查哨，不让绕行货车直接跳入城内。 | (0, -1) | `road` | `["author_connector"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_outpost2` | `lungmen` | 城外两公里临时检查哨 | 陈先行命令增设的临时检查哨整体；两公里是原文位置语义。 | (0, -2) | `checkpoint` | `["input:two_km"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_bypass` | `lungmen` | 城外绕行小路 | 货车试图绕行进入龙门的小路，先通临时哨而非绕过哨直接入城。 | (1, -2) | `path` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_impound` | `lungmen` | 扣车场 | 拖走被扣货车的位置，与司机询问室分开。 | (-1, -1) | `impound` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_approach` | `lg_outpost_detail` | 临时哨拦查接近区 | 临时哨整体详情入口和货车拦停接近位置。 | (0, 0) | `checkpoint` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_yard` | `lg_outpost_detail` | 临时哨扣留场地 | 分离货车、感染者与司机的处置空间。 | (0, 1) | `holding` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_question_room` | `lg_outpost_detail` | 哨所单独询问室 | 司机单独询问所在室内，不等于扣车场。 | (1, 1) | `interview` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_quarantine_door` | `lg_screen_detail` | 旧货仓隔离区门口 | 两名警员看守、张贴消毒流程的位置，邻接筛查点。 | (0, 1) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_quarantine` | `lg_screen_detail` | 旧货仓隔离室 | 两名发热患者隔离的旧货仓内部；与常规观察室区别。 | (1, 1) | `quarantine` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `heat_tower` | `industrial_detail` | 移动引擎排热塔 | 城郊三处制高点能够直视的排热塔；观测视线不等于通路。 | (1, 2) | `industrial` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `city_east_belt` | `chernobog` | 东侧城界设备带 | 东侧出城口周围的设备维护地带。 | (3, -1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `city_east_staging` | `chernobog` | 东侧出城接近坪 | 城郊行动可通过的出城接近地坪，不预置队伍集结完成。 | (3, 0) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_southeast_housing` | `chernobog` | 东南居民街坊 | 东侧街坊向南延伸的居民环境，与城外据点分开。 | (2, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `east_north_ridge` | `east_outskirts` | 北部低山脊 | 三处指定观测点之外的普通山脊，不新增观测点证据。 | (0, -2) | `high_ground` | `["environment"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `east_north_grove` | `east_outskirts` | 北部稀疏林带 | 山脊后方的林带，不预置追踪发现。 | (0, -3) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_high_plateau` | `east_outskirts` | 北部荒坡 | 城郊林缘的荒坡，不以高度自动推导视线。 | (1, -3) | `high_ground` | `["environment"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `east_forest_north` | `east_outskirts` | 东北密林边缘 | 东北方向的林地背景，具体通路仍以 Connection 为准。 | (2, -3) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_forest_upper` | `east_outskirts` | 东北林脊 | 树林沿山脊延伸的空间，不引入新的脚印线索。 | (3, -3) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_trail_grove` | `east_outskirts` | 小路东侧林地 | 原文林间小路以东的林地。 | (3, -2) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_barn_court` | `east_outskirts` | 谷仓外侧荒坪 | 谷仓周围的荒废场地，不增加车辆出现事件。 | (4, -1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_wood_edge` | `east_outskirts` | 东北林缘空地 | 林地和谷仓荒坪之间的林缘。 | (4, -2) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_ridge_tip` | `east_outskirts` | 东侧山脊末端 | 外围山脊末端，不是地图圈出的第四个观测点。 | (4, -3) | `high_ground` | `["environment"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `east_lowland` | `east_outskirts` | 谷仓南侧荒地 | 谷仓和农业站周边道路之间的荒地。 | (3, 0) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_field_edge` | `east_outskirts` | 东侧废弃田边 | 农业站外围东侧的废弃田边。 | (3, 1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_drain_field` | `east_outskirts` | 东南排水田沟沿 | 废弃田块间可行走的沟沿，不是发现对讲机的站内排水沟。 | (3, 2) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_south_terrace` | `east_outskirts` | 东南荒田台地 | 农业站外围的荒田台地。 | (2, 2) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_south_field` | `east_outskirts` | 南部废弃田块 | 南侧农田环境，不新增搜查发现。 | (2, 3) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_far_south` | `east_outskirts` | 南部田间土路 | 外围南侧的田间土路。 | (1, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `east_southwest_field` | `east_outskirts` | 西南废弃田块 | 农业站西南的废弃田块。 | (0, 3) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_west_field` | `east_outskirts` | 西侧荒地 | 出城道路南侧的荒地。 | (-1, 1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_west_approach` | `east_outskirts` | 出城道路旁土坪 | 出城后城郊道路旁的土坪，不新建另一个城门。 | (-1, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `east_west_ridge` | `east_outskirts` | 西侧低矮坡地 | 城郊西側低坡，不新增排热塔视线声明。 | (-1, -1) | `high_ground` | `["environment"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `east_dry_channel` | `east_outskirts` | 西南干涸沟沿 | 沿废弃农田经过的干涸沟沿，与站内排水沟区分。 | (0, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `east_southwest_path` | `east_outskirts` | 西南田边步道 | 外围农田之间的步行通路，不指定唯一搜索顺序。 | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_rear_yard` | `farm_detail` | 农站主屋后院 | 主屋背后的院地，爆炸前后保持同一空间身份。 | (3, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_tool_room` | `farm_detail` | 农业站工具间 | 主屋侧面的旧工具间，不新增证据或可用设备。 | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `farm_store_room` | `farm_detail` | 农业站储物室 | 入口旁的储物空间，物品仍以 Item 为准。 | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `farm_greenhouse_base` | `farm_detail` | 旧温室基坪 | 早已闲置的温室地基，不预置本轮爆炸损毁。 | (0, -1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `farm_pump_edge` | `farm_detail` | 农站泵房外沿 | 场地西侧的泵房外沿，不是新的关键设施对象。 | (-1, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `farm_south_yard` | `farm_detail` | 农站南侧院地 | 农业站外围可继续搜索的南侧院地。 | (0, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_field_row` | `farm_detail` | 站内试验田畦 | 院地外的旧试验田畦，不引入新的搜获要求。 | (1, 2) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `farm_east_hedge` | `farm_detail` | 农站东侧篱边 | 灌木外侧的篱边，不替代完好无线电所在位置。 | (3, 1) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `farm_drain_crossing` | `farm_detail` | 田沟旁步行坪 | 田畦与篱边之间的干燥步行坪，不凭空生成过沟动作。 | (2, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `barn_forecourt` | `barn_detail` | 谷仓门前荒坪 | 谷仓外部的接近地坪，不等同进入谷仓地面。 | (-1, 0) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `barn_loading` | `barn_detail` | 谷仓装卸侧坪 | 谷仓门侧旧装卸地坪，不预置近期车辆留下新痕迹。 | (0, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `barn_side_aisle` | `barn_detail` | 谷仓东侧过道 | 谷仓内部东侧过道，横梁检视位置仍是独立地点。 | (2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_storage` | `barn_detail` | 谷仓旧储物间 | 谷仓侧面的旧储物间，未增加隐藏证物。 | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_rear_space` | `barn_detail` | 谷仓后部空间 | 谷仓后部空置室内，不预置人员存在。 | (2, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_loft_landing` | `barn_detail` | 谷仓内侧梯台 | 内侧梯台提供建筑结构背景，不要求侦察员攀登。 | (1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_service_aisle` | `barn_detail` | 谷仓南侧过道 | 谷仓内侧的南部过道，不新增痕迹发现。 | (0, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_field_margin` | `barn_detail` | 谷仓西侧田边 | 仓外田边，和农业站主屋的场地不混同。 | (-1, 1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `outpost2_inspection` | `lg_outpost_detail` | 临时哨检查侧坪 | 拦查区旁的检查地坪，不等于已完成检查。 | (-1, 0) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_waiting` | `lg_outpost_detail` | 临时哨等候区 | 哨位内的等候空间，不新增被扣人员数量。 | (-1, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `outpost2_office` | `lg_outpost_detail` | 临时哨勤务室 | 哨位勤务房间，与单独询问室区分。 | (1, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost2_barrier_approach` | `lg_outpost_detail` | 临时哨路障接近带 | 路障前的接近区域，不预置货车已经停下。 | (0, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_aid_room` | `lg_outpost_detail` | 临时哨急救准备间 | 勤务区附属的急救准备空间，不替代筛查点或旧货仓隔离区。 | (1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost2_vehicle_check` | `lg_outpost_detail` | 临时哨车辆检查坪 | 扣留场地相邻的车辆检查空间，不等于扣车场。 | (0, 2) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_service_yard` | `lg_outpost_detail` | 临时哨后勤空地 | 哨位后勤空地，不把被扣货车或人员自动转移到此。 | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_quarantine_anteroom` | `lg_screen_detail` | 旧货仓隔离前室 | 由有警员看守的门口进入的隔离前室，不另开绕过门口的入口。 | (0, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_quarantine_wash` | `lg_screen_detail` | 隔离区清洁间 | 隔离区内部的清洁空间，不预置消毒完成。 | (1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_quarantine_outer_yard` | `lg_screen_detail` | 旧货仓外侧空坪 | 旧货仓门口外的空坪，不连接隔离室内部。 | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_quarantine_service` | `lg_screen_detail` | 旧货仓外侧后勤坪 | 门口外侧后勤接近空间，不新增出口或病人转移。 | (-1, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_quarantine_store` | `lg_screen_detail` | 隔离区内部用品间 | 隔离区内部储物空间，不预置口罩或试剂已发放。 | (2, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `heat_tower_service` | `industrial_detail` | 排热塔检修侧坪 | 排热塔旁的检修地坪，不预置未来勘察行动。 | (2, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `heat_tower_frame` | `industrial_detail` | 排热塔外侧机架区 | 排热设施周围的机架接近区域。 | (2, 3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `heat_tower_platform` | `industrial_detail` | 排热塔外围平台 | 排热塔外围维护平台，不新增观测结论。 | (3, 3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `lg_outer_west_approach` | `lungmen` | 临时哨西侧接近路 | 临时哨和扣车场之间的外侧接近道路。 | (-1, -2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_outer_west_shoulder` | `lungmen` | 城外西侧路肩 | 临时哨外围的路肩，不新建入城通道。 | (-1, -3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_outer_north_approach` | `lungmen` | 城外北侧来路 | 由北方接近临时哨的来路。 | (0, -3) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_bypass_outer` | `lungmen` | 绕行小路外侧岔口 | 货车绕行小路在哨位外的岔口，没有绕过检查哨进入城区的出口。 | (1, -3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_impound_yard` | `lungmen` | 扣车场外侧停放坪 | 扣车场相邻的停放地坪，不改变货车扣留状态。 | (-2, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_impound_office` | `lungmen` | 扣车场管理房 | 扣车场的管理空间，与司机单独询问地点区分。 | (-2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `command_tower__east_exit` | `command_tower` | `east_exit` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `east_exit__east_junction_1` | `east_exit` | `east_junction_1` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `east_junction_1__east_junction_2` | `east_junction_1` | `east_junction_2` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `east_junction_2__east_junction_3` | `east_junction_2` | `east_junction_3` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `east_junction_3__forest_trail` | `east_junction_3` | `forest_trail` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `forest_trail__barn` | `forest_trail` | `barn` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `east_junction_2__farm_station` | `east_junction_2` | `farm_station` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `east_junction_1__exhaust_view` | `east_junction_1` | `exhaust_view` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `exhaust_view__viewpoint_two` | `exhaust_view` | `viewpoint_two` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `viewpoint_two__viewpoint_three` | `viewpoint_two` | `viewpoint_three` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `viewpoint_three__forest_trail` | `viewpoint_three` | `forest_trail` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_station__farm_cordon_west` | `farm_station` | `farm_cordon_west` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_station__farm_cordon_south` | `farm_station` | `farm_cordon_south` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_station__farm_cordon_east` | `farm_station` | `farm_cordon_east` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `east_junction_2__farm_cordon_north` | `east_junction_2` | `farm_cordon_north` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_cordon_north__exhaust_view` | `farm_cordon_north` | `exhaust_view` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_cordon_west__east_junction_1` | `farm_cordon_west` | `east_junction_1` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_cordon_east__east_junction_3` | `farm_cordon_east` | `east_junction_3` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_station__farm_entry` | `farm_station` | `farm_entry` | `detail` | 整体区域的详情入口 | 农业站整体切换到包含室内与外围场地的完整布局。 | `["area_refinement"]` | true / true |
| `farm_entry__farm_room` | `farm_entry` | `farm_room` | `door` | 农业站室内接近路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_room__farm_corner` | `farm_room` | `farm_corner` | `door` | 农业站室内接近路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_entry__farm_yard` | `farm_entry` | `farm_yard` | `path` | 农业站外围搜索路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_yard__farm_drain` | `farm_yard` | `farm_drain` | `path` | 农业站外围搜索路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_drain__farm_bush_east` | `farm_drain` | `farm_bush_east` | `path` | 农业站外围搜索路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `farm_room__farm_drain` | `farm_room` | `farm_drain` | `door` | 主屋至沟边通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `barn__barn_entry` | `barn` | `barn_entry` | `detail` | 整体区域的详情入口 | 谷仓整体切换至入口、地面与横梁布局。 | `["area_refinement"]` | true / true |
| `barn_entry__barn_floor` | `barn_entry` | `barn_floor` | `door` | 谷仓入口通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `barn_floor__barn_beam` | `barn_floor` | `barn_beam` | `access` | 横梁检视接近 | 表示地面与横梁检视位置的空间接近，不新增人物必须攀登的评分项。 | `[]` | true / true |
| `lg_gate__lg_north_road` | `lg_gate` | `lg_north_road` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_north_road__lg_outpost2` | `lg_north_road` | `lg_outpost2` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_outpost2__lg_bypass` | `lg_outpost2` | `lg_bypass` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_outpost2__lg_impound` | `lg_outpost2` | `lg_impound` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_outpost2__outpost2_approach` | `lg_outpost2` | `outpost2_approach` | `detail` | 整体区域的详情入口 | 临时哨整体切换至拦查、扣留与询问空间。 | `["area_refinement"]` | true / true |
| `outpost2_approach__outpost2_yard` | `outpost2_approach` | `outpost2_yard` | `door` | 临时哨内部通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `outpost2_yard__outpost2_question_room` | `outpost2_yard` | `outpost2_question_room` | `door` | 临时哨内部通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_screen_entry__lg_quarantine_door` | `lg_screen_entry` | `lg_quarantine_door` | `door` | 旧货仓隔离路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_quarantine_door__lg_quarantine` | `lg_quarantine_door` | `lg_quarantine` | `door` | 旧货仓隔离路线 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `lg_screening_lane__lg_quarantine_door` | `lg_screening_lane` | `lg_quarantine_door` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `generator_bay_3__heat_tower` | `generator_bay_3` | `heat_tower` | `road` | 相邻通道 | 连接相邻场景；不预设人物已通过。 | `[]` | true / true |
| `city_east_belt__east_exit` | `east_exit` | `city_east_belt` | `road` | 东侧城界设备带连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_east_belt__city_east_service` | `city_east_service` | `city_east_belt` | `road` | 东侧城界设备带连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_east_staging__east_exit` | `east_exit` | `city_east_staging` | `road` | 东侧出城接近坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_east_staging__city_east_belt` | `city_east_belt` | `city_east_staging` | `road` | 东侧出城接近坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_east_staging__city_east_housing` | `city_east_housing` | `city_east_staging` | `road` | 东侧出城接近坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_southeast_housing__city_east_housing` | `city_east_housing` | `city_southeast_housing` | `road` | 东南居民街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `city_southeast_housing__city_south_civic` | `city_south_civic` | `city_southeast_housing` | `road` | 东南居民街坊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_north_ridge__exhaust_view` | `exhaust_view` | `east_north_ridge` | `road` | 北部低山脊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_north_ridge__viewpoint_two` | `viewpoint_two` | `east_north_ridge` | `road` | 北部低山脊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_north_grove__east_north_ridge` | `east_north_ridge` | `east_north_grove` | `road` | 北部稀疏林带连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_high_plateau__east_north_grove` | `east_north_grove` | `east_high_plateau` | `road` | 北部荒坡连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_high_plateau__viewpoint_two` | `viewpoint_two` | `east_high_plateau` | `road` | 北部荒坡连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_forest_north__east_high_plateau` | `east_high_plateau` | `east_forest_north` | `road` | 东北密林边缘连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_forest_north__viewpoint_three` | `viewpoint_three` | `east_forest_north` | `road` | 东北密林边缘连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_forest_upper__east_forest_north` | `east_forest_north` | `east_forest_upper` | `road` | 东北林脊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_forest_upper__viewpoint_three` | `viewpoint_three` | `east_forest_upper` | `road` | 东北林脊连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_trail_grove__forest_trail` | `forest_trail` | `east_trail_grove` | `road` | 小路东侧林地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_trail_grove__barn` | `barn` | `east_trail_grove` | `road` | 小路东侧林地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_trail_grove__east_forest_upper` | `east_forest_upper` | `east_trail_grove` | `road` | 小路东侧林地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_barn_court__barn` | `barn` | `east_barn_court` | `road` | 谷仓外侧荒坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_wood_edge__east_trail_grove` | `east_trail_grove` | `east_wood_edge` | `road` | 东北林缘空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_wood_edge__east_barn_court` | `east_barn_court` | `east_wood_edge` | `road` | 东北林缘空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_ridge_tip__east_forest_upper` | `east_forest_upper` | `east_ridge_tip` | `road` | 东侧山脊末端连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_ridge_tip__east_wood_edge` | `east_wood_edge` | `east_ridge_tip` | `road` | 东侧山脊末端连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_lowland__barn` | `barn` | `east_lowland` | `road` | 谷仓南侧荒地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_lowland__east_junction_3` | `east_junction_3` | `east_lowland` | `road` | 谷仓南侧荒地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_lowland__east_barn_court` | `east_barn_court` | `east_lowland` | `road` | 谷仓南侧荒地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_field_edge__farm_cordon_east` | `farm_cordon_east` | `east_field_edge` | `road` | 东侧废弃田边连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_field_edge__east_lowland` | `east_lowland` | `east_field_edge` | `road` | 东侧废弃田边连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_drain_field__east_field_edge` | `east_field_edge` | `east_drain_field` | `road` | 东南排水田沟沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_south_terrace__farm_cordon_east` | `farm_cordon_east` | `east_south_terrace` | `road` | 东南荒田台地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_south_terrace__farm_cordon_south` | `farm_cordon_south` | `east_south_terrace` | `road` | 东南荒田台地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_south_terrace__east_field_edge` | `east_field_edge` | `east_south_terrace` | `road` | 东南荒田台地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_south_terrace__east_drain_field` | `east_drain_field` | `east_south_terrace` | `road` | 东南荒田台地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_south_field__east_south_terrace` | `east_south_terrace` | `east_south_field` | `road` | 南部废弃田块连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_south_field__east_drain_field` | `east_drain_field` | `east_south_field` | `road` | 南部废弃田块连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_far_south__farm_cordon_south` | `farm_cordon_south` | `east_far_south` | `road` | 南部田间土路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_far_south__east_south_terrace` | `east_south_terrace` | `east_far_south` | `road` | 南部田间土路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_far_south__east_south_field` | `east_south_field` | `east_far_south` | `road` | 南部田间土路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_southwest_field__east_far_south` | `east_far_south` | `east_southwest_field` | `road` | 西南废弃田块连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_southwest_field__farm_cordon_south` | `farm_cordon_south` | `east_southwest_field` | `road` | 西南废弃田块连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_west_field__farm_cordon_west` | `farm_cordon_west` | `east_west_field` | `road` | 西侧荒地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_west_field__east_junction_1` | `east_junction_1` | `east_west_field` | `road` | 西侧荒地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_west_approach__east_junction_1` | `east_junction_1` | `east_west_approach` | `road` | 出城道路旁土坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_west_approach__exhaust_view` | `exhaust_view` | `east_west_approach` | `road` | 出城道路旁土坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_west_approach__east_west_field` | `east_west_field` | `east_west_approach` | `road` | 出城道路旁土坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_west_ridge__exhaust_view` | `exhaust_view` | `east_west_ridge` | `road` | 西侧低矮坡地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_west_ridge__east_west_approach` | `east_west_approach` | `east_west_ridge` | `road` | 西侧低矮坡地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_west_ridge__east_north_ridge` | `east_north_ridge` | `east_west_ridge` | `road` | 西侧低矮坡地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_dry_channel__farm_cordon_west` | `farm_cordon_west` | `east_dry_channel` | `road` | 西南干涸沟沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_dry_channel__farm_cordon_south` | `farm_cordon_south` | `east_dry_channel` | `road` | 西南干涸沟沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_dry_channel__east_southwest_field` | `east_southwest_field` | `east_dry_channel` | `road` | 西南干涸沟沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_southwest_path__east_west_field` | `east_west_field` | `east_southwest_path` | `road` | 西南田边步道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `east_southwest_path__east_dry_channel` | `east_dry_channel` | `east_southwest_path` | `road` | 西南田边步道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_rear_yard__farm_corner` | `farm_corner` | `farm_rear_yard` | `door` | 农站主屋后院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_rear_yard__farm_bush_east` | `farm_bush_east` | `farm_rear_yard` | `road` | 农站主屋后院连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_tool_room__farm_room` | `farm_room` | `farm_tool_room` | `door` | 农业站工具间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_tool_room__farm_corner` | `farm_corner` | `farm_tool_room` | `door` | 农业站工具间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_store_room__farm_entry` | `farm_entry` | `farm_store_room` | `door` | 农业站储物室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_store_room__farm_tool_room` | `farm_tool_room` | `farm_store_room` | `door` | 农业站储物室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_store_room__farm_room` | `farm_room` | `farm_store_room` | `door` | 农业站储物室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_greenhouse_base__farm_entry` | `farm_entry` | `farm_greenhouse_base` | `road` | 旧温室基坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_greenhouse_base__farm_store_room` | `farm_store_room` | `farm_greenhouse_base` | `door` | 旧温室基坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_pump_edge__farm_entry` | `farm_entry` | `farm_pump_edge` | `road` | 农站泵房外沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_pump_edge__farm_yard` | `farm_yard` | `farm_pump_edge` | `road` | 农站泵房外沿连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_south_yard__farm_yard` | `farm_yard` | `farm_south_yard` | `road` | 农站南侧院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_south_yard__farm_drain` | `farm_drain` | `farm_south_yard` | `road` | 农站南侧院地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_field_row__farm_south_yard` | `farm_south_yard` | `farm_field_row` | `road` | 站内试验田畦连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_field_row__farm_drain` | `farm_drain` | `farm_field_row` | `road` | 站内试验田畦连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_field_row__farm_bush_east` | `farm_bush_east` | `farm_field_row` | `road` | 站内试验田畦连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_east_hedge__farm_rear_yard` | `farm_rear_yard` | `farm_east_hedge` | `road` | 农站东侧篱边连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_east_hedge__farm_bush_east` | `farm_bush_east` | `farm_east_hedge` | `road` | 农站东侧篱边连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_drain_crossing__farm_field_row` | `farm_field_row` | `farm_drain_crossing` | `road` | 田沟旁步行坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_drain_crossing__farm_bush_east` | `farm_bush_east` | `farm_drain_crossing` | `road` | 田沟旁步行坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `farm_drain_crossing__farm_east_hedge` | `farm_east_hedge` | `farm_drain_crossing` | `road` | 田沟旁步行坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_forecourt__barn_entry` | `barn_entry` | `barn_forecourt` | `road` | 谷仓门前荒坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_loading__barn_entry` | `barn_entry` | `barn_loading` | `road` | 谷仓装卸侧坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_loading__barn_floor` | `barn_floor` | `barn_loading` | `door` | 谷仓装卸侧坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_side_aisle__barn_floor` | `barn_floor` | `barn_side_aisle` | `door` | 谷仓东侧过道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_side_aisle__barn_beam` | `barn_beam` | `barn_side_aisle` | `road` | 谷仓东侧过道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_storage__barn_floor` | `barn_floor` | `barn_storage` | `door` | 谷仓旧储物间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_storage__barn_side_aisle` | `barn_side_aisle` | `barn_storage` | `door` | 谷仓旧储物间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_rear_space__barn_side_aisle` | `barn_side_aisle` | `barn_rear_space` | `road` | 谷仓后部空间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_rear_space__barn_beam` | `barn_beam` | `barn_rear_space` | `road` | 谷仓后部空间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_loft_landing__barn_beam` | `barn_beam` | `barn_loft_landing` | `stairs` | 谷仓内侧梯台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_loft_landing__barn_rear_space` | `barn_rear_space` | `barn_loft_landing` | `stairs` | 谷仓内侧梯台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_service_aisle__barn_loading` | `barn_loading` | `barn_service_aisle` | `door` | 谷仓南侧过道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_service_aisle__barn_loft_landing` | `barn_loft_landing` | `barn_service_aisle` | `road` | 谷仓南侧过道连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_field_margin__barn_forecourt` | `barn_forecourt` | `barn_field_margin` | `road` | 谷仓西侧田边连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `barn_field_margin__barn_loading` | `barn_loading` | `barn_field_margin` | `road` | 谷仓西侧田边连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_inspection__outpost2_approach` | `outpost2_approach` | `outpost2_inspection` | `road` | 临时哨检查侧坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_waiting__outpost2_approach` | `outpost2_approach` | `outpost2_waiting` | `road` | 临时哨等候区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_waiting__outpost2_yard` | `outpost2_yard` | `outpost2_waiting` | `road` | 临时哨等候区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_waiting__outpost2_inspection` | `outpost2_inspection` | `outpost2_waiting` | `road` | 临时哨等候区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_office__outpost2_approach` | `outpost2_approach` | `outpost2_office` | `door` | 临时哨勤务室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_office__outpost2_question_room` | `outpost2_question_room` | `outpost2_office` | `door` | 临时哨勤务室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_barrier_approach__outpost2_approach` | `outpost2_approach` | `outpost2_barrier_approach` | `road` | 临时哨路障接近带连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_barrier_approach__outpost2_inspection` | `outpost2_inspection` | `outpost2_barrier_approach` | `road` | 临时哨路障接近带连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_aid_room__outpost2_question_room` | `outpost2_question_room` | `outpost2_aid_room` | `door` | 临时哨急救准备间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_vehicle_check__outpost2_yard` | `outpost2_yard` | `outpost2_vehicle_check` | `road` | 临时哨车辆检查坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_vehicle_check__outpost2_aid_room` | `outpost2_aid_room` | `outpost2_vehicle_check` | `door` | 临时哨车辆检查坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_service_yard__outpost2_waiting` | `outpost2_waiting` | `outpost2_service_yard` | `road` | 临时哨后勤空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_service_yard__outpost2_yard` | `outpost2_yard` | `outpost2_service_yard` | `road` | 临时哨后勤空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `outpost2_service_yard__outpost2_vehicle_check` | `outpost2_vehicle_check` | `outpost2_service_yard` | `road` | 临时哨后勤空地连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_quarantine_anteroom__lg_quarantine_door` | `lg_quarantine_door` | `lg_quarantine_anteroom` | `door` | 旧货仓隔离前室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_quarantine_anteroom__lg_quarantine` | `lg_quarantine` | `lg_quarantine_anteroom` | `door` | 旧货仓隔离前室连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_quarantine_wash__lg_quarantine` | `lg_quarantine` | `lg_quarantine_wash` | `door` | 隔离区清洁间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_quarantine_wash__lg_quarantine_anteroom` | `lg_quarantine_anteroom` | `lg_quarantine_wash` | `door` | 隔离区清洁间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_quarantine_outer_yard__lg_quarantine_door` | `lg_quarantine_door` | `lg_quarantine_outer_yard` | `road` | 旧货仓外侧空坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_quarantine_service__lg_quarantine_outer_yard` | `lg_quarantine_outer_yard` | `lg_quarantine_service` | `road` | 旧货仓外侧后勤坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_quarantine_store__lg_quarantine_wash` | `lg_quarantine_wash` | `lg_quarantine_store` | `door` | 隔离区内部用品间连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `heat_tower_service__heat_tower` | `heat_tower` | `heat_tower_service` | `road` | 排热塔检修侧坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `heat_tower_service__industry_east_service` | `industry_east_service` | `heat_tower_service` | `road` | 排热塔检修侧坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `heat_tower_service__industry_crew_room` | `industry_crew_room` | `heat_tower_service` | `road` | 排热塔检修侧坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `heat_tower_frame__heat_tower_service` | `heat_tower_service` | `heat_tower_frame` | `road` | 排热塔外侧机架区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `heat_tower_frame__industry_exhaust_base` | `industry_exhaust_base` | `heat_tower_frame` | `road` | 排热塔外侧机架区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `heat_tower_frame__industry_crew_room` | `industry_crew_room` | `heat_tower_frame` | `road` | 排热塔外侧机架区连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `heat_tower_platform__heat_tower_frame` | `heat_tower_frame` | `heat_tower_platform` | `road` | 排热塔外围平台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `heat_tower_platform__industry_crew_room` | `industry_crew_room` | `heat_tower_platform` | `road` | 排热塔外围平台连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_outer_west_approach__lg_outpost2` | `lg_outpost2` | `lg_outer_west_approach` | `road` | 临时哨西侧接近路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_outer_west_approach__lg_impound` | `lg_impound` | `lg_outer_west_approach` | `road` | 临时哨西侧接近路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_outer_west_shoulder__lg_outer_west_approach` | `lg_outer_west_approach` | `lg_outer_west_shoulder` | `road` | 城外西侧路肩连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_outer_north_approach__lg_outpost2` | `lg_outpost2` | `lg_outer_north_approach` | `road` | 城外北侧来路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_outer_north_approach__lg_outer_west_shoulder` | `lg_outer_west_shoulder` | `lg_outer_north_approach` | `road` | 城外北侧来路连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_bypass_outer__lg_bypass` | `lg_bypass` | `lg_bypass_outer` | `road` | 绕行小路外侧岔口连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_bypass_outer__lg_outer_north_approach` | `lg_outer_north_approach` | `lg_bypass_outer` | `road` | 绕行小路外侧岔口连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_bypass_outer__lg_outpost2` | `lg_outpost2` | `lg_bypass_outer` | `road` | 绕行小路外侧岔口连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_impound_yard__lg_impound` | `lg_impound` | `lg_impound_yard` | `road` | 扣车场外侧停放坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_impound_yard__lg_outer_west_approach` | `lg_outer_west_approach` | `lg_impound_yard` | `road` | 扣车场外侧停放坪连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_impound_office__lg_impound_yard` | `lg_impound_yard` | `lg_impound_office` | `door` | 扣车场管理房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |
| `lg_impound_office__lg_impound` | `lg_impound` | `lg_impound_office` | `door` | 扣车场管理房连接 | 连接相邻可演绎空间，不预置角色行动。 | `["environment"]` | true / true |

```mermaid
flowchart LR
  subgraph chernobog ["切城（切尔诺伯格）<br/>chernobog"]
    G_east_exit{{"切城东侧出城口<br/>east_exit<br/>(2, 0)"}}
    G_city_east_belt{{"东侧城界设备带<br/>city_east_belt<br/>(3, -1)"}}
    G_city_east_staging{{"东侧出城接近坪<br/>city_east_staging<br/>(3, 0)"}}
    G_city_southeast_housing{{"东南居民街坊<br/>city_southeast_housing<br/>(2, 2)"}}
    G_command_tower{{"指挥塔（既有）<br/>command_tower<br/>(1, 0)"}}
    G_city_east_service{{"东部设备道路（既有）<br/>city_east_service<br/>(2, -1)"}}
    G_city_east_housing{{"东部住宅街坊（既有）<br/>city_east_housing<br/>(2, 1)"}}
    G_city_south_civic{{"南部公共服务区（既有）<br/>city_south_civic<br/>(1, 2)"}}
  end
  subgraph east_outskirts ["切城东侧城郊<br/>east_outskirts"]
    G_east_junction_1{{"城郊第一路口<br/>east_junction_1<br/>(0, 0)"}}
    G_east_junction_2{{"城郊第二路口<br/>east_junction_2<br/>(1, 0)"}}
    G_east_junction_3{{"城郊第三路口<br/>east_junction_3<br/>(2, 0)"}}
    G_forest_trail{{"农站东北林间小路<br/>forest_trail<br/>(2, -1)"}}
    G_farm_station{{"废弃农业站<br/>farm_station<br/>(1, 1)"}}
    G_barn{{"废弃谷仓<br/>barn<br/>(3, -1)"}}
    G_exhaust_view{{"第一城郊制高点<br/>exhaust_view<br/>(0, -1)"}}
    G_viewpoint_two{{"第二城郊制高点<br/>viewpoint_two<br/>(1, -2)"}}
    G_viewpoint_three{{"第三城郊制高点<br/>viewpoint_three<br/>(2, -2)"}}
    G_farm_cordon_west{{"爆炸点外围西侧警戒区<br/>farm_cordon_west<br/>(0, 1)"}}
    G_farm_cordon_south{{"爆炸点外围南侧警戒区<br/>farm_cordon_south<br/>(1, 2)"}}
    G_farm_cordon_east{{"爆炸点外围东侧警戒区<br/>farm_cordon_east<br/>(2, 1)"}}
    G_farm_cordon_north{{"爆炸点外围北侧警戒区<br/>farm_cordon_north<br/>(1, -1)"}}
    G_east_north_ridge{{"北部低山脊<br/>east_north_ridge<br/>(0, -2)"}}
    G_east_north_grove{{"北部稀疏林带<br/>east_north_grove<br/>(0, -3)"}}
    G_east_high_plateau{{"北部荒坡<br/>east_high_plateau<br/>(1, -3)"}}
    G_east_forest_north{{"东北密林边缘<br/>east_forest_north<br/>(2, -3)"}}
    G_east_forest_upper{{"东北林脊<br/>east_forest_upper<br/>(3, -3)"}}
    G_east_trail_grove{{"小路东侧林地<br/>east_trail_grove<br/>(3, -2)"}}
    G_east_barn_court{{"谷仓外侧荒坪<br/>east_barn_court<br/>(4, -1)"}}
    G_east_wood_edge{{"东北林缘空地<br/>east_wood_edge<br/>(4, -2)"}}
    G_east_ridge_tip{{"东侧山脊末端<br/>east_ridge_tip<br/>(4, -3)"}}
    G_east_lowland{{"谷仓南侧荒地<br/>east_lowland<br/>(3, 0)"}}
    G_east_field_edge{{"东侧废弃田边<br/>east_field_edge<br/>(3, 1)"}}
    G_east_drain_field{{"东南排水田沟沿<br/>east_drain_field<br/>(3, 2)"}}
    G_east_south_terrace{{"东南荒田台地<br/>east_south_terrace<br/>(2, 2)"}}
    G_east_south_field{{"南部废弃田块<br/>east_south_field<br/>(2, 3)"}}
    G_east_far_south{{"南部田间土路<br/>east_far_south<br/>(1, 3)"}}
    G_east_southwest_field{{"西南废弃田块<br/>east_southwest_field<br/>(0, 3)"}}
    G_east_west_field{{"西侧荒地<br/>east_west_field<br/>(-1, 1)"}}
    G_east_west_approach{{"出城道路旁土坪<br/>east_west_approach<br/>(-1, 0)"}}
    G_east_west_ridge{{"西侧低矮坡地<br/>east_west_ridge<br/>(-1, -1)"}}
    G_east_dry_channel{{"西南干涸沟沿<br/>east_dry_channel<br/>(0, 2)"}}
    G_east_southwest_path{{"西南田边步道<br/>east_southwest_path<br/>(-1, 2)"}}
  end
  subgraph farm_detail ["废弃农业站详情<br/>farm_detail"]
    G_farm_entry{{"农业站入口<br/>farm_entry<br/>(0, 0)"}}
    G_farm_room{{"农业站主屋及残址<br/>farm_room<br/>(1, 0)"}}
    G_farm_corner{{"据点角落<br/>farm_corner<br/>(2, 0)"}}
    G_farm_yard{{"农业站外围院地<br/>farm_yard<br/>(0, 1)"}}
    G_farm_drain{{"农业站排水沟<br/>farm_drain<br/>(1, 1)"}}
    G_farm_bush_east{{"爆炸点东侧灌木<br/>farm_bush_east<br/>(2, 1)"}}
    G_farm_rear_yard{{"农站主屋后院<br/>farm_rear_yard<br/>(3, 0)"}}
    G_farm_tool_room{{"农业站工具间<br/>farm_tool_room<br/>(2, -1)"}}
    G_farm_store_room{{"农业站储物室<br/>farm_store_room<br/>(1, -1)"}}
    G_farm_greenhouse_base{{"旧温室基坪<br/>farm_greenhouse_base<br/>(0, -1)"}}
    G_farm_pump_edge{{"农站泵房外沿<br/>farm_pump_edge<br/>(-1, 1)"}}
    G_farm_south_yard{{"农站南侧院地<br/>farm_south_yard<br/>(0, 2)"}}
    G_farm_field_row{{"站内试验田畦<br/>farm_field_row<br/>(1, 2)"}}
    G_farm_east_hedge{{"农站东侧篱边<br/>farm_east_hedge<br/>(3, 1)"}}
    G_farm_drain_crossing{{"田沟旁步行坪<br/>farm_drain_crossing<br/>(2, 2)"}}
  end
  subgraph barn_detail ["废弃谷仓详情<br/>barn_detail"]
    G_barn_entry{{"谷仓入口<br/>barn_entry<br/>(0, 0)"}}
    G_barn_floor{{"谷仓地面<br/>barn_floor<br/>(1, 0)"}}
    G_barn_beam{{"谷仓横梁检视位置<br/>barn_beam<br/>(1, 1)"}}
    G_barn_forecourt{{"谷仓门前荒坪<br/>barn_forecourt<br/>(-1, 0)"}}
    G_barn_loading{{"谷仓装卸侧坪<br/>barn_loading<br/>(0, 1)"}}
    G_barn_side_aisle{{"谷仓东侧过道<br/>barn_side_aisle<br/>(2, 0)"}}
    G_barn_storage{{"谷仓旧储物间<br/>barn_storage<br/>(2, -1)"}}
    G_barn_rear_space{{"谷仓后部空间<br/>barn_rear_space<br/>(2, 1)"}}
    G_barn_loft_landing{{"谷仓内侧梯台<br/>barn_loft_landing<br/>(1, 2)"}}
    G_barn_service_aisle{{"谷仓南侧过道<br/>barn_service_aisle<br/>(0, 2)"}}
    G_barn_field_margin{{"谷仓西侧田边<br/>barn_field_margin<br/>(-1, 1)"}}
  end
  subgraph lungmen ["龙门<br/>lungmen"]
    G_lg_north_road{{"龙门北侧城外道路<br/>lg_north_road<br/>(0, -1)"}}
    G_lg_outpost2{{"城外两公里临时检查哨<br/>lg_outpost2<br/>(0, -2)"}}
    G_lg_bypass{{"城外绕行小路<br/>lg_bypass<br/>(1, -2)"}}
    G_lg_impound{{"扣车场<br/>lg_impound<br/>(-1, -1)"}}
    G_lg_outer_west_approach{{"临时哨西侧接近路<br/>lg_outer_west_approach<br/>(-1, -2)"}}
    G_lg_outer_west_shoulder{{"城外西侧路肩<br/>lg_outer_west_shoulder<br/>(-1, -3)"}}
    G_lg_outer_north_approach{{"城外北侧来路<br/>lg_outer_north_approach<br/>(0, -3)"}}
    G_lg_bypass_outer{{"绕行小路外侧岔口<br/>lg_bypass_outer<br/>(1, -3)"}}
    G_lg_impound_yard{{"扣车场外侧停放坪<br/>lg_impound_yard<br/>(-2, -1)"}}
    G_lg_impound_office{{"扣车场管理房<br/>lg_impound_office<br/>(-2, 0)"}}
    G_lg_gate{{"龙门北入口（既有）<br/>lg_gate<br/>(0, 0)"}}
  end
  subgraph lg_outpost_detail ["城外临时检查哨详情<br/>lg_outpost_detail"]
    G_outpost2_approach{{"临时哨拦查接近区<br/>outpost2_approach<br/>(0, 0)"}}
    G_outpost2_yard{{"临时哨扣留场地<br/>outpost2_yard<br/>(0, 1)"}}
    G_outpost2_question_room{{"哨所单独询问室<br/>outpost2_question_room<br/>(1, 1)"}}
    G_outpost2_inspection{{"临时哨检查侧坪<br/>outpost2_inspection<br/>(-1, 0)"}}
    G_outpost2_waiting{{"临时哨等候区<br/>outpost2_waiting<br/>(-1, 1)"}}
    G_outpost2_office{{"临时哨勤务室<br/>outpost2_office<br/>(1, 0)"}}
    G_outpost2_barrier_approach{{"临时哨路障接近带<br/>outpost2_barrier_approach<br/>(0, -1)"}}
    G_outpost2_aid_room{{"临时哨急救准备间<br/>outpost2_aid_room<br/>(1, 2)"}}
    G_outpost2_vehicle_check{{"临时哨车辆检查坪<br/>outpost2_vehicle_check<br/>(0, 2)"}}
    G_outpost2_service_yard{{"临时哨后勤空地<br/>outpost2_service_yard<br/>(-1, 2)"}}
  end
  subgraph lg_screen_detail ["龙门筛查点详情<br/>lg_screen_detail"]
    G_lg_quarantine_door{{"旧货仓隔离区门口<br/>lg_quarantine_door<br/>(0, 1)"}}
    G_lg_quarantine{{"旧货仓隔离室<br/>lg_quarantine<br/>(1, 1)"}}
    G_lg_quarantine_anteroom{{"旧货仓隔离前室<br/>lg_quarantine_anteroom<br/>(0, 2)"}}
    G_lg_quarantine_wash{{"隔离区清洁间<br/>lg_quarantine_wash<br/>(1, 2)"}}
    G_lg_quarantine_outer_yard{{"旧货仓外侧空坪<br/>lg_quarantine_outer_yard<br/>(-1, 2)"}}
    G_lg_quarantine_service{{"旧货仓外侧后勤坪<br/>lg_quarantine_service<br/>(-1, 3)"}}
    G_lg_quarantine_store{{"隔离区内部用品间<br/>lg_quarantine_store<br/>(2, 2)"}}
    G_lg_screen_entry{{"筛查点入口（既有）<br/>lg_screen_entry<br/>(0, 0)"}}
    G_lg_screening_lane{{"筛查通道（既有）<br/>lg_screening_lane<br/>(1, 0)"}}
  end
  subgraph industrial_detail ["工业区引擎维护空间<br/>industrial_detail"]
    G_heat_tower{{"移动引擎排热塔<br/>heat_tower<br/>(1, 2)"}}
    G_heat_tower_service{{"排热塔检修侧坪<br/>heat_tower_service<br/>(2, 2)"}}
    G_heat_tower_frame{{"排热塔外侧机架区<br/>heat_tower_frame<br/>(2, 3)"}}
    G_heat_tower_platform{{"排热塔外围平台<br/>heat_tower_platform<br/>(3, 3)"}}
    G_generator_bay_3{{"三号机组工位（既有）<br/>generator_bay_3<br/>(1, 1)"}}
    G_industry_east_service{{"机组东侧维护路（既有）<br/>industry_east_service<br/>(2, 1)"}}
    G_industry_crew_room{{"维护班休息间（既有）<br/>industry_crew_room<br/>(3, 2)"}}
    G_industry_exhaust_base{{"排热设施外围底坪（既有）<br/>industry_exhaust_base<br/>(1, 3)"}}
  end
  G_command_tower ---|road| G_east_exit
  G_east_exit ---|road| G_east_junction_1
  G_east_junction_1 ---|road| G_east_junction_2
  G_east_junction_2 ---|road| G_east_junction_3
  G_east_junction_3 ---|road| G_forest_trail
  G_forest_trail ---|road| G_barn
  G_east_junction_2 ---|road| G_farm_station
  G_east_junction_1 ---|road| G_exhaust_view
  G_exhaust_view ---|road| G_viewpoint_two
  G_viewpoint_two ---|road| G_viewpoint_three
  G_viewpoint_three ---|road| G_forest_trail
  G_farm_station ---|road| G_farm_cordon_west
  G_farm_station ---|road| G_farm_cordon_south
  G_farm_station ---|road| G_farm_cordon_east
  G_east_junction_2 ---|road| G_farm_cordon_north
  G_farm_cordon_north ---|road| G_exhaust_view
  G_farm_cordon_west ---|road| G_east_junction_1
  G_farm_cordon_east ---|road| G_east_junction_3
  G_farm_station ---|detail| G_farm_entry
  G_farm_entry ---|door| G_farm_room
  G_farm_room ---|door| G_farm_corner
  G_farm_entry ---|path| G_farm_yard
  G_farm_yard ---|path| G_farm_drain
  G_farm_drain ---|path| G_farm_bush_east
  G_farm_room ---|door| G_farm_drain
  G_barn ---|detail| G_barn_entry
  G_barn_entry ---|door| G_barn_floor
  G_barn_floor ---|access| G_barn_beam
  G_lg_gate ---|road| G_lg_north_road
  G_lg_north_road ---|road| G_lg_outpost2
  G_lg_outpost2 ---|road| G_lg_bypass
  G_lg_outpost2 ---|road| G_lg_impound
  G_lg_outpost2 ---|detail| G_outpost2_approach
  G_outpost2_approach ---|door| G_outpost2_yard
  G_outpost2_yard ---|door| G_outpost2_question_room
  G_lg_screen_entry ---|door| G_lg_quarantine_door
  G_lg_quarantine_door ---|door| G_lg_quarantine
  G_lg_screening_lane ---|road| G_lg_quarantine_door
  G_generator_bay_3 ---|road| G_heat_tower
  G_east_exit ---|road| G_city_east_belt
  G_city_east_service ---|road| G_city_east_belt
  G_east_exit ---|road| G_city_east_staging
  G_city_east_belt ---|road| G_city_east_staging
  G_city_east_housing ---|road| G_city_east_staging
  G_city_east_housing ---|road| G_city_southeast_housing
  G_city_south_civic ---|road| G_city_southeast_housing
  G_exhaust_view ---|road| G_east_north_ridge
  G_viewpoint_two ---|road| G_east_north_ridge
  G_east_north_ridge ---|road| G_east_north_grove
  G_east_north_grove ---|road| G_east_high_plateau
  G_viewpoint_two ---|road| G_east_high_plateau
  G_east_high_plateau ---|road| G_east_forest_north
  G_viewpoint_three ---|road| G_east_forest_north
  G_east_forest_north ---|road| G_east_forest_upper
  G_viewpoint_three ---|road| G_east_forest_upper
  G_forest_trail ---|road| G_east_trail_grove
  G_barn ---|road| G_east_trail_grove
  G_east_forest_upper ---|road| G_east_trail_grove
  G_barn ---|road| G_east_barn_court
  G_east_trail_grove ---|road| G_east_wood_edge
  G_east_barn_court ---|road| G_east_wood_edge
  G_east_forest_upper ---|road| G_east_ridge_tip
  G_east_wood_edge ---|road| G_east_ridge_tip
  G_barn ---|road| G_east_lowland
  G_east_junction_3 ---|road| G_east_lowland
  G_east_barn_court ---|road| G_east_lowland
  G_farm_cordon_east ---|road| G_east_field_edge
  G_east_lowland ---|road| G_east_field_edge
  G_east_field_edge ---|road| G_east_drain_field
  G_farm_cordon_east ---|road| G_east_south_terrace
  G_farm_cordon_south ---|road| G_east_south_terrace
  G_east_field_edge ---|road| G_east_south_terrace
  G_east_drain_field ---|road| G_east_south_terrace
  G_east_south_terrace ---|road| G_east_south_field
  G_east_drain_field ---|road| G_east_south_field
  G_farm_cordon_south ---|road| G_east_far_south
  G_east_south_terrace ---|road| G_east_far_south
  G_east_south_field ---|road| G_east_far_south
  G_east_far_south ---|road| G_east_southwest_field
  G_farm_cordon_south ---|road| G_east_southwest_field
  G_farm_cordon_west ---|road| G_east_west_field
  G_east_junction_1 ---|road| G_east_west_field
  G_east_junction_1 ---|road| G_east_west_approach
  G_exhaust_view ---|road| G_east_west_approach
  G_east_west_field ---|road| G_east_west_approach
  G_exhaust_view ---|road| G_east_west_ridge
  G_east_west_approach ---|road| G_east_west_ridge
  G_east_north_ridge ---|road| G_east_west_ridge
  G_farm_cordon_west ---|road| G_east_dry_channel
  G_farm_cordon_south ---|road| G_east_dry_channel
  G_east_southwest_field ---|road| G_east_dry_channel
  G_east_west_field ---|road| G_east_southwest_path
  G_east_dry_channel ---|road| G_east_southwest_path
  G_farm_corner ---|door| G_farm_rear_yard
  G_farm_bush_east ---|road| G_farm_rear_yard
  G_farm_room ---|door| G_farm_tool_room
  G_farm_corner ---|door| G_farm_tool_room
  G_farm_entry ---|door| G_farm_store_room
  G_farm_tool_room ---|door| G_farm_store_room
  G_farm_room ---|door| G_farm_store_room
  G_farm_entry ---|road| G_farm_greenhouse_base
  G_farm_store_room ---|door| G_farm_greenhouse_base
  G_farm_entry ---|road| G_farm_pump_edge
  G_farm_yard ---|road| G_farm_pump_edge
  G_farm_yard ---|road| G_farm_south_yard
  G_farm_drain ---|road| G_farm_south_yard
  G_farm_south_yard ---|road| G_farm_field_row
  G_farm_drain ---|road| G_farm_field_row
  G_farm_bush_east ---|road| G_farm_field_row
  G_farm_rear_yard ---|road| G_farm_east_hedge
  G_farm_bush_east ---|road| G_farm_east_hedge
  G_farm_field_row ---|road| G_farm_drain_crossing
  G_farm_bush_east ---|road| G_farm_drain_crossing
  G_farm_east_hedge ---|road| G_farm_drain_crossing
  G_barn_entry ---|road| G_barn_forecourt
  G_barn_entry ---|road| G_barn_loading
  G_barn_floor ---|door| G_barn_loading
  G_barn_floor ---|door| G_barn_side_aisle
  G_barn_beam ---|road| G_barn_side_aisle
  G_barn_floor ---|door| G_barn_storage
  G_barn_side_aisle ---|door| G_barn_storage
  G_barn_side_aisle ---|road| G_barn_rear_space
  G_barn_beam ---|road| G_barn_rear_space
  G_barn_beam ---|stairs| G_barn_loft_landing
  G_barn_rear_space ---|stairs| G_barn_loft_landing
  G_barn_loading ---|door| G_barn_service_aisle
  G_barn_loft_landing ---|road| G_barn_service_aisle
  G_barn_forecourt ---|road| G_barn_field_margin
  G_barn_loading ---|road| G_barn_field_margin
  G_outpost2_approach ---|road| G_outpost2_inspection
  G_outpost2_approach ---|road| G_outpost2_waiting
  G_outpost2_yard ---|road| G_outpost2_waiting
  G_outpost2_inspection ---|road| G_outpost2_waiting
  G_outpost2_approach ---|door| G_outpost2_office
  G_outpost2_question_room ---|door| G_outpost2_office
  G_outpost2_approach ---|road| G_outpost2_barrier_approach
  G_outpost2_inspection ---|road| G_outpost2_barrier_approach
  G_outpost2_question_room ---|door| G_outpost2_aid_room
  G_outpost2_yard ---|road| G_outpost2_vehicle_check
  G_outpost2_aid_room ---|door| G_outpost2_vehicle_check
  G_outpost2_waiting ---|road| G_outpost2_service_yard
  G_outpost2_yard ---|road| G_outpost2_service_yard
  G_outpost2_vehicle_check ---|road| G_outpost2_service_yard
  G_lg_quarantine_door ---|door| G_lg_quarantine_anteroom
  G_lg_quarantine ---|door| G_lg_quarantine_anteroom
  G_lg_quarantine ---|door| G_lg_quarantine_wash
  G_lg_quarantine_anteroom ---|door| G_lg_quarantine_wash
  G_lg_quarantine_door ---|road| G_lg_quarantine_outer_yard
  G_lg_quarantine_outer_yard ---|road| G_lg_quarantine_service
  G_lg_quarantine_wash ---|door| G_lg_quarantine_store
  G_heat_tower ---|road| G_heat_tower_service
  G_industry_east_service ---|road| G_heat_tower_service
  G_industry_crew_room ---|road| G_heat_tower_service
  G_heat_tower_service ---|road| G_heat_tower_frame
  G_industry_exhaust_base ---|road| G_heat_tower_frame
  G_industry_crew_room ---|road| G_heat_tower_frame
  G_heat_tower_frame ---|road| G_heat_tower_platform
  G_industry_crew_room ---|road| G_heat_tower_platform
  G_lg_outpost2 ---|road| G_lg_outer_west_approach
  G_lg_impound ---|road| G_lg_outer_west_approach
  G_lg_outer_west_approach ---|road| G_lg_outer_west_shoulder
  G_lg_outpost2 ---|road| G_lg_outer_north_approach
  G_lg_outer_west_shoulder ---|road| G_lg_outer_north_approach
  G_lg_bypass ---|road| G_lg_bypass_outer
  G_lg_outer_north_approach ---|road| G_lg_bypass_outer
  G_lg_outpost2 ---|road| G_lg_bypass_outer
  G_lg_impound ---|road| G_lg_impound_yard
  G_lg_outer_west_approach ---|road| G_lg_impound_yard
  G_lg_impound_yard ---|door| G_lg_impound_office
  G_lg_impound ---|door| G_lg_impound_office
```
