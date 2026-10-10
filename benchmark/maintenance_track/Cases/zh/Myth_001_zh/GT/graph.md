# Myth_001：Graph 拆解

- Graph 根：`thirteenth_chime`；名称：钟楼旅馆；说明：原始计时记录、声学复现与钥匙保管调查；`asset_path`：`null`。
- 三个 Initial 只含相同 Graph 根，Item、Logic 为空。Easy 按首次需要轮预置 Type、Item 和原子 Logic；Hard 仅预置 Type、Item；Extreme 自行构造。地图统一逐轮追加。

## Round 1

主楼以大厅为中心，由南北走廊连接保管、接待与服务空间；两道院门接入庭院环路。北廊转角与正门门厅各设一扇固定隔声见证窗，同组问答在各自窗两侧进行，两窗不互通声音；见证窗不是通行 Connection。墙体、水池与排水沟分别使用墙、水面素材，通行仍由地块状态与实际 Connection 决定。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| hotel | thirteenth_chime | 旅馆主楼 | 接待保管空间、双侧走廊与检验翼，室内边长1.6米 | 1.6 | null | storage、upper_hall、north_wall、guest_stair、north_hall、archive、corridor、street_walk、vestibule、lobby、desk、hotel_east_wall、rain_shelter、south_hall、lounge、service_hall、front_garden、garden_door、service_exit |
| garden | thirteenth_chime | 钟庭 | 围墙内的步道环路、钟旁空地与不可穿越的水池花坛，边长3米 | 3 | null | north_entry、north_path、courtyard、tower_approach、east_path、east_turn、pond、pond_reed、garden_east_wall、south_path、south_gate、west_path、west_turn、west_gate、northwest_path、flowerbed、drain、southwest_bench、south_bed |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标`(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| lobby | hotel | 大厅 | 广播基准与汇合处 | (0, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| desk | hotel | 柜台 | 慢表与保管簿所在 | (1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| archive | hotel | 档案室 | 原纸带和失窃柜所在 | (1, -1) | archive | [] | true / true | Assets/terrain/Myth/archive.json |
| corridor | hotel | 检验走廊 | 档案侧门外走廊，东端检验翼后轮开放 | (2, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| storage | hotel | 行李间 | 接待区行李保管，不能从此穿入客房 | (0, -2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| upper_hall | hotel | 北廊转角 | 档案室北门与行李间之间的步行转角；设固定隔声见证窗，同组陈述者与听述者可分处窗两侧，与正门门厅见证窗的回答互不相闻，窗不作为通路 | (1, -2) | corridor | ["soundproof_witness_window"] | true / true | Assets/terrain/Myth/corridor.json |
| north_wall | hotel | 北翼实墙 | 没有门洞的承重墙，不能抄近路入检验翼 | (2, -2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| guest_stair | hotel | 客房楼梯前厅 | 可以停留的梯前空间，上层客房尚未开放 | (-1, -1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| north_hall | hotel | 北侧走廊 | 大厅到档案北门的替代人员通路 | (0, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| street_walk | hotel | 门前街沿 | 旅馆正门外短路段，街外不属于调查地图 | (-2, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| vestibule | hotel | 正门门厅 | 街沿进入大厅的缓冲空间；设另一扇固定隔声见证窗，同组陈述者与听述者可分处窗两侧，与北廊转角见证窗的回答互不相闻，窗不作为通路 | (-1, 0) | floor | ["soundproof_witness_window"] | true / true | Assets/terrain/Myth/floor.json |
| hotel_east_wall | hotel | 柜台东墙 | 柜台与外侧之间没有可穿行开口 | (2, 0) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| rain_shelter | hotel | 雨棚 | 街沿通往南廊的带顶步道 | (-2, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| south_hall | hotel | 南侧走廊 | 雨棚、大厅和休息区的分流处 | (-1, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| lounge | hotel | 休息区 | 南廊与院门之间的公共座席 | (0, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| service_hall | hotel | 服务走廊 | 柜台后侧的通道，静区后轮由此开放 | (1, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| front_garden | hotel | 门前花坛 | 石沿内种植区，不属于步行路面 | (-2, 2) | garden | ["barrier"] | true / false | Assets/terrain/Myth/courtyard.json |
| garden_door | hotel | 正院门厅 | 休息区通往钟庭北入口 | (-1, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| service_exit | hotel | 侧院门厅 | 服务走廊通往钟庭西侧的另一出口 | (0, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| courtyard | garden | 庭院钟旁 | 大钟、试鸣拉柄和服务铃所在的中央空地 | (0, 0) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| north_entry | garden | 钟庭北入口 | 正院门厅出来后的首段步道 | (0, -2) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| north_path | garden | 北步道 | 北入口至钟旁的中间路段 | (0, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| tower_approach | garden | 塔前步道 | 绕水池西沿通往钟楼门，塔内后轮开放 | (1, -2) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| east_path | garden | 池西步道 | 塔前至钟庭东侧的通行路面 | (1, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| east_turn | garden | 东南步道 | 围墙内的环路转弯 | (1, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| pond | garden | 北池水面 | 水池不能涉越，也不是人物停留位 | (2, -2) | water | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| pond_reed | garden | 池岸湿地 | 水池南缘无可用路面 | (2, -1) | water | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| garden_east_wall | garden | 钟庭东墙 | 封闭庭院外边界 | (2, 0) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| south_path | garden | 南步道 | 钟旁、东南转弯与西侧环路的汇合路段 | (0, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| south_gate | garden | 南门前地坪 | 封闭外门前可停留，但无通向街外的开口 | (0, 2) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| west_path | garden | 西步道 | 钟旁西侧的宽步道 | (-1, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| west_turn | garden | 西南转角 | 侧院入口与南环路连接处 | (-1, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| west_gate | garden | 钟庭侧入口 | 主楼侧院门厅接入处 | (-2, 1) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| northwest_path | garden | 西北步道 | 北步道至西步道的绕行段 | (-1, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| flowerbed | garden | 西侧花坛 | 步道之间的种植阻挡 | (-2, 0) | garden | ["barrier"] | true / false | Assets/terrain/Myth/courtyard.json |
| drain | garden | 围栏排水沟 | 有围栏的沟槽，不能作为跨院捷径 | (-2, 2) | water | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| southwest_bench | garden | 南院长椅 | 南侧环路旁可停留的铺装地 | (-1, 2) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| south_bed | garden | 东南花坛 | 环路外的不可进入种植格 | (1, 1) | garden | ["barrier"] | true / false | Assets/terrain/Myth/courtyard.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| lobby_desk | lobby | desk | door | 柜台门口 | 人员通路 | [] | true / true |
| desk_archive | desk | archive | door | 档案室门 | 取证通路 | [] | true / true |
| archive_corridor | archive | corridor | door | 档案侧门 | 检验通路 | [] | true / true |
| street_vestibule | street_walk | vestibule | door | 旅馆正门 | 街沿进入门厅 | [] | true / true |
| vestibule_lobby | vestibule | lobby | door | 内门 | 门厅进入大厅 | [] | true / true |
| lobby_north | lobby | north_hall | road | 大厅北口 | 接入北廊 | [] | true / true |
| north_upper | north_hall | upper_hall | road | 北廊折段 | 一格步行路段 | [] | true / true |
| upper_archive | upper_hall | archive | door | 档案北门 | 经北廊到档案室的替代通路 | [] | true / true |
| north_archive | north_hall | archive | door | 档案西门 | 档案室面向大厅北廊的门 | [] | true / true |
| upper_storage | upper_hall | storage | door | 行李间门 | 行李保管人员通路 | [] | true / true |
| north_guest | north_hall | guest_stair | road | 梯前通路 | 只到封闭上层楼梯前厅 | [] | true / true |
| street_rain | street_walk | rain_shelter | road | 雨棚街沿 | 正门外的步行替代段 | [] | true / true |
| rain_south | rain_shelter | south_hall | door | 南侧入口 | 带顶步道进入南廊 | [] | true / true |
| lobby_south | lobby | south_hall | road | 大厅南口 | 大厅接入南廊 | [] | true / true |
| south_lounge | south_hall | lounge | road | 休息区通道 | 南廊至公共座席 | [] | true / true |
| lounge_service | lounge | service_hall | road | 服务横廊 | 休息区至柜台后侧 | [] | true / true |
| service_desk | service_hall | desk | door | 柜台后门 | 接待和服务空间之间通行 | [] | true / true |
| lounge_garden | lounge | garden_door | door | 正院内门 | 座席区至院门厅 | [] | true / true |
| garden_service_exit | garden_door | service_exit | road | 院门联廊 | 两个院门厅间的带顶段 | [] | true / true |
| service_exit_hall | service_exit | service_hall | door | 侧院内门 | 服务走廊接侧院门厅 | [] | true / true |
| main_garden_entry | garden_door | north_entry | detail | 正院门 | 室内尺度切换至庭院北入口 | [] | true / true |
| side_garden_entry | service_exit | west_gate | detail | 侧院门 | 室内尺度切换至庭院西侧入口 | [] | true / true |
| garden_north_segment | north_entry | north_path | road | 北院首段 | 沿铺装路面逐格进入钟庭 | [] | true / true |
| north_clock | north_path | courtyard | road | 钟前北路 | 北步道抵达大钟旁 | [] | true / true |
| entry_tower | north_entry | tower_approach | road | 塔前外路 | 沿池边走向钟楼入口 | [] | true / true |
| tower_east | tower_approach | east_path | road | 池西首段 | 绕开水池 | [] | true / true |
| east_curve | east_path | east_turn | road | 池西次段 | 沿围墙内转弯 | [] | true / true |
| east_south | east_turn | south_path | road | 南环东段 | 东南转角接南步道 | [] | true / true |
| south_clock | south_path | courtyard | road | 钟前南路 | 南步道抵达大钟旁 | [] | true / true |
| north_northwest | north_path | northwest_path | road | 北环西段 | 绕花坛的西向段 | [] | true / true |
| northwest_west | northwest_path | west_path | road | 西环首段 | 沿花坛内侧行走 | [] | true / true |
| west_clock | west_path | courtyard | road | 钟前西路 | 西步道抵达大钟旁 | [] | true / true |
| west_curve | west_path | west_turn | road | 西环次段 | 西步道到侧门分流处 | [] | true / true |
| west_south | west_turn | south_path | road | 南环西段 | 西南转角接南步道 | [] | true / true |
| west_gate_path | west_gate | west_turn | road | 侧院首段 | 侧入口接入庭院环路 | [] | true / true |
| south_bench | south_path | southwest_bench | road | 长椅前路 | 通往南院铺装地 | [] | true / true |
| west_bench | west_turn | southwest_bench | road | 长椅侧路 | 南院铺装地的另一接入段 | [] | true / true |
| bench_gate | southwest_bench | south_gate | road | 南门前路 | 仅到封闭外门前，不通街外 | [] | true / true |

```mermaid
flowchart LR
 subgraph hotel ["旅馆主楼"]
  lobby{{"大厅<br/>lobby<br/>(0, 0)"}}
  desk{{"柜台<br/>desk<br/>(1, 0)"}}
  archive{{"档案室<br/>archive<br/>(1, -1)"}}
  corridor{{"检验走廊<br/>corridor<br/>(2, -1)"}}
  storage{{"行李间<br/>storage<br/>(0, -2)"}}
  upper_hall{{"北廊转角<br/>upper_hall<br/>(1, -2)"}}
  north_wall{{"北翼实墙<br/>north_wall<br/>(2, -2)"}}
  guest_stair{{"客房楼梯前厅<br/>guest_stair<br/>(-1, -1)"}}
  north_hall{{"北侧走廊<br/>north_hall<br/>(0, -1)"}}
  street_walk{{"门前街沿<br/>street_walk<br/>(-2, 0)"}}
  vestibule{{"正门门厅<br/>vestibule<br/>(-1, 0)"}}
  hotel_east_wall{{"柜台东墙<br/>hotel_east_wall<br/>(2, 0)"}}
  rain_shelter{{"雨棚<br/>rain_shelter<br/>(-2, 1)"}}
  south_hall{{"南侧走廊<br/>south_hall<br/>(-1, 1)"}}
  lounge{{"休息区<br/>lounge<br/>(0, 1)"}}
  service_hall{{"服务走廊<br/>service_hall<br/>(1, 1)"}}
  front_garden{{"门前花坛<br/>front_garden<br/>(-2, 2)"}}
  garden_door{{"正院门厅<br/>garden_door<br/>(-1, 2)"}}
  service_exit{{"侧院门厅<br/>service_exit<br/>(0, 2)"}}
 end
 subgraph garden ["钟庭"]
  courtyard{{"庭院钟旁<br/>courtyard<br/>(0, 0)"}}
  north_entry{{"钟庭北入口<br/>north_entry<br/>(0, -2)"}}
  north_path{{"北步道<br/>north_path<br/>(0, -1)"}}
  tower_approach{{"塔前步道<br/>tower_approach<br/>(1, -2)"}}
  east_path{{"池西步道<br/>east_path<br/>(1, -1)"}}
  east_turn{{"东南步道<br/>east_turn<br/>(1, 0)"}}
  pond{{"北池水面<br/>pond<br/>(2, -2)"}}
  pond_reed{{"池岸湿地<br/>pond_reed<br/>(2, -1)"}}
  garden_east_wall{{"钟庭东墙<br/>garden_east_wall<br/>(2, 0)"}}
  south_path{{"南步道<br/>south_path<br/>(0, 1)"}}
  south_gate{{"南门前地坪<br/>south_gate<br/>(0, 2)"}}
  west_path{{"西步道<br/>west_path<br/>(-1, 0)"}}
  west_turn{{"西南转角<br/>west_turn<br/>(-1, 1)"}}
  west_gate{{"钟庭侧入口<br/>west_gate<br/>(-2, 1)"}}
  northwest_path{{"西北步道<br/>northwest_path<br/>(-1, -1)"}}
  flowerbed{{"西侧花坛<br/>flowerbed<br/>(-2, 0)"}}
  drain{{"围栏排水沟<br/>drain<br/>(-2, 2)"}}
  southwest_bench{{"南院长椅<br/>southwest_bench<br/>(-1, 2)"}}
  south_bed{{"东南花坛<br/>south_bed<br/>(1, 1)"}}
 end
 lobby ---|door| desk
 desk ---|door| archive
 archive ---|door| corridor
 street_walk ---|door| vestibule
 vestibule ---|door| lobby
 lobby ---|road| north_hall
 north_hall ---|road| upper_hall
 upper_hall ---|door| archive
 north_hall ---|door| archive
 upper_hall ---|door| storage
 north_hall ---|road| guest_stair
 street_walk ---|road| rain_shelter
 rain_shelter ---|door| south_hall
 lobby ---|road| south_hall
 south_hall ---|road| lounge
 lounge ---|road| service_hall
 service_hall ---|door| desk
 lounge ---|door| garden_door
 garden_door ---|road| service_exit
 service_exit ---|door| service_hall
 garden_door ---|detail| north_entry
 service_exit ---|detail| west_gate
 north_entry ---|road| north_path
 north_path ---|road| courtyard
 north_entry ---|road| tower_approach
 tower_approach ---|road| east_path
 east_path ---|road| east_turn
 east_turn ---|road| south_path
 south_path ---|road| courtyard
 north_path ---|road| northwest_path
 northwest_path ---|road| west_path
 west_path ---|road| courtyard
 west_path ---|road| west_turn
 west_turn ---|road| south_path
 west_gate ---|road| west_turn
 south_path ---|road| southwest_bench
 west_turn ---|road| southwest_bench
 southwest_bench ---|road| south_gate
```

## Round 2

检验翼从既有检验走廊向东开放，准备间与清洗边台构成抵达检验台的两条翼内通路；耗材间是独立支路。原件与看守可沿任一开放通路共同移动，不穿北翼实墙。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| hotel | thirteenth_chime | 旅馆主楼 | 接待保管空间、双侧走廊与检验翼，室内边长1.6米 | 1.6 | null | lab_entry、preparation、lab、washing、materials |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标`(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| lab_entry | hotel | 检验翼门厅 | 旧检验走廊东端新开放的入口 | (3, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| preparation | hotel | 送检准备间 | 门厅到检验台之间整理检验套的位置 | (3, -2) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| lab | hotel | 检验室 | 纤维与原始齿样检验台 | (4, -2) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| washing | hotel | 清洗边台 | 检验室南侧清洁通道，提供同翼替代路线 | (4, -1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| materials | hotel | 耗材间 | 检验翼入口旁的空套与器材存放处 | (3, 0) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| corridor_lab_entry | corridor | lab_entry | door | 检验翼门 | 从既有走廊进入新开放翼 | [] | true / true |
| entry_preparation | lab_entry | preparation | road | 准备间通道 | 原件送检的第一内段 | [] | true / true |
| preparation_lab | preparation | lab | door | 检验北门 | 准备间进入检验台 | [] | true / true |
| lab_washing | lab | washing | door | 检验南门 | 检验台通往清洗边台 | [] | true / true |
| washing_entry | washing | lab_entry | road | 清洁回廊 | 原件可在看守随行下走此替代段 | [] | true / true |
| entry_materials | lab_entry | materials | door | 耗材间门 | 翼内辅助功能通路 | [] | true / true |

```mermaid
flowchart LR
 subgraph hotel ["旅馆主楼"]
  G_corridor{{"检验走廊（既有）<br/>corridor<br/>(2, -1)"}}
  G_lab_entry{{"检验翼门厅<br/>lab_entry<br/>(3, -1)"}}
  G_preparation{{"送检准备间<br/>preparation<br/>(3, -2)"}}
  G_lab{{"检验室<br/>lab<br/>(4, -2)"}}
  G_washing{{"清洗边台<br/>washing<br/>(4, -1)"}}
  G_materials{{"耗材间<br/>materials<br/>(3, 0)"}}
 end
 G_corridor ---|door| G_lab_entry
 G_lab_entry ---|road| G_preparation
 G_preparation ---|door| G_lab
 G_lab ---|door| G_washing
 G_washing ---|road| G_lab_entry
 G_lab_entry ---|door| G_materials
```

## Round 3

塔内通过塔前步道接入，入口间、下梯道、转角、上梯道和平台连续承载携机登塔的路程。竖井下沉显示、护笼抬高显示，二者都没有通行连接。庭院的大钟拉柄与服务铃仍在原位；声音可传播到平台，不构成人或录音机的移动通道。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| tower | thirteenth_chime | 钟楼 | 按实际行走次序展开的检修梯道与平台，边长1.6米 | 1.6 | null | workshop、stair_lower、stair_turn、stair_upper、platform、bell_shaft、gear_cage |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标`(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| workshop | tower | 钟楼检修间 | 塔前步道进入梯道的入口间，钟的拉柄仍在庭院 | (-1, 0) | tower | [] | true / true | Assets/terrain/Myth/tower.json |
| stair_lower | tower | 下段梯道 | 从入口间登向转角的第一步段 | (0, 0) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| stair_turn | tower | 梯道转角 | 竖井外侧转角，不能跨井跳到平台 | (0, -1) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| stair_upper | tower | 上段梯道 | 转角到听音平台的最后梯段 | (1, -1) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| platform | tower | 听音平台 | 平台录音位置 | (1, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| bell_shaft | tower | 中央竖井 | 楼梯旁的封栏空井，不是通行地板 | (0, 1) | void | ["barrier"] | true / false | Assets/terrain/Myth/void.json |
| gear_cage | tower | 齿轮护笼 | 入口旁的封闭机械保护空间 | (-1, 1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| approach_workshop | tower_approach | workshop | detail | 钟楼外门 | 从塔前步道切换至塔内尺度 | [] | true / true |
| workshop_lower | workshop | stair_lower | stairs | 下梯入口 | 器材可手提随人上楼 | [] | true / true |
| lower_turn | stair_lower | stair_turn | stairs | 下段楼梯 | 一次只完成一个梯段 | [] | true / true |
| turn_upper | stair_turn | stair_upper | stairs | 上段楼梯 | 沿竖井外围转弯上行 | [] | true / true |
| upper_platform | stair_upper | platform | door | 平台门 | 最后梯段抵达听音位置 | [] | true / true |

```mermaid
flowchart LR
 subgraph garden ["钟庭"]
  G_approach{{"塔前步道（既有）<br/>tower_approach<br/>(1, -2)"}}
 end
 subgraph tower ["钟楼"]
  G_workshop{{"钟楼检修间<br/>workshop<br/>(-1, 0)"}}
  G_lower{{"下段梯道<br/>stair_lower<br/>(0, 0)"}}
  G_turn{{"梯道转角<br/>stair_turn<br/>(0, -1)"}}
  G_upper{{"上段梯道<br/>stair_upper<br/>(1, -1)"}}
  G_platform{{"听音平台<br/>platform<br/>(1, 0)"}}
  G_shaft{{"中央竖井<br/>bell_shaft<br/>(0, 1)"}}
  G_cage{{"齿轮护笼<br/>gear_cage<br/>(-1, 1)"}}
 end
 G_approach ---|detail| G_workshop
 G_workshop ---|stairs| G_lower
 G_lower ---|stairs| G_turn
 G_turn ---|stairs| G_upper
 G_upper ---|door| G_platform
```

## Round 4

静区由主楼服务走廊接入，书房与餐厅各有独立前厅和后门；关闭本室两扇门后即与所有人员通路隔开。后勤环路连接修复间、厨房、配餐间和小院，不穿越两间关闭的询问室。客房层另经客房楼梯展开，客房与布草间独立开门，护窗与梯井均不能用作捷径。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| quiet_wing | thirteenth_chime | 静区与后厨 | 设独立门厅的书房餐厅、修复间及服务环路，边长1.6米 | 1.6 | null | quiet_entry、quiet_hall、study_ante、study、repair_room、quiet_wall、service_turn、dining、kitchen、dining_ante、pantry、service_yard |
| guest_floor | thirteenth_chime | 客房层 | 由客房楼梯展开的完整小型住宿层，边长1.6米 | 1.6 | null | guest_landing、guest_corridor、lu_room、other_room、linen_room、guest_window、guest_void |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标`(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| quiet_entry | quiet_wing | 静区入口 | 主楼服务走廊接入的分流门厅 | (0, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| quiet_hall | quiet_wing | 书房前廊 | 入口到书房门厅之间的独立段 | (0, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| study_ante | quiet_wing | 书房门厅 | 询问时关闭两侧门的隔声缓冲间 | (0, -2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| study | quiet_wing | 书房 | 明莜与莫芷独立询问处，询问期间各门关闭 | (1, -2) | study | [] | true / true | Assets/terrain/Myth/study.json |
| repair_room | quiet_wing | 修复间 | 影片所示昨夜作业室，如今可见但不重演历史 | (2, -2) | study | [] | true / true | Assets/terrain/Myth/study.json |
| quiet_wall | quiet_wing | 静区隔声实墙 | 书房与餐厅之间没有直接门洞 | (1, -1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| service_turn | quiet_wing | 后勤转角 | 修复间与厨房间的外侧服务通道 | (2, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dining | quiet_wing | 餐厅 | 郭安和魏冬独立询问处，原纸带可始终置于看守眼前 | (1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| kitchen | quiet_wing | 厨房 | 昨夜收条的作业地点，原收条本轮已在餐厅保管 | (2, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dining_ante | quiet_wing | 餐厅门厅 | 与书房前廊分开的隔声入口 | (0, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| pantry | quiet_wing | 配餐间 | 餐厅侧的餐具与送餐中转空间 | (1, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| service_yard | quiet_wing | 后勤小院 | 后厨外围铺装地，没有离开封闭旅馆的新出口 | (2, 1) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| guest_landing | guest_floor | 客房梯顶 | 主楼客房楼梯的上端着陆处 | (-1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| guest_corridor | guest_floor | 客房走廊 | 住宿层中央分流通道 | (0, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| lu_room | guest_floor | 陆衡客房 | 陆衡声称整晚停留的房间，地点本身不提供连续见证 | (1, -1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| other_room | guest_floor | 另一客房 | 同层另一住宿空间，不自动成为昨夜见证来源 | (1, 0) | study | [] | true / true | Assets/terrain/Myth/study.json |
| linen_room | guest_floor | 布草间 | 客房服务与清洁物的功能空间 | (0, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| guest_window | guest_floor | 外窗护墙 | 不能翻越的外窗边界，不能由此直下钟庭 | (0, -1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| guest_void | guest_floor | 楼梯井护栏 | 梯顶旁空井，不是可站立地板 | (-1, 1) | void | ["barrier"] | true / false | Assets/terrain/Myth/void.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| service_quiet_entry | service_hall | quiet_entry | detail | 静区总门 | 本轮由主楼服务走廊开放的区间门 | [] | true / true |
| quiet_entry_hall | quiet_entry | quiet_hall | road | 北支前廊 | 通往书房的独立分支 | [] | true / true |
| quiet_hall_ante | quiet_hall | study_ante | door | 书房外门 | 隔声门厅外侧 | [] | true / true |
| ante_study | study_ante | study | door | 书房内门 | 询问时关门隔声，进出须先结束隔离询问 | [] | true / true |
| study_repair | study | repair_room | door | 修复间门 | 可用的室内通路，询问时保持关闭 | [] | true / true |
| repair_service | repair_room | service_turn | door | 修复间后门 | 外侧服务路线接入处 | [] | true / true |
| turn_kitchen | service_turn | kitchen | road | 后勤直段 | 修复区至厨房的逐格通路 | [] | true / true |
| entry_dining_ante | quiet_entry | dining_ante | road | 南支前廊 | 与书房分支分开的餐厅入口 | [] | true / true |
| ante_dining | dining_ante | dining | door | 餐厅内门 | 询问时关闭，原件看守不因此中断 | [] | true / true |
| dining_kitchen | dining | kitchen | door | 厨房门 | 询问时关闭以隔开后勤动静 | [] | true / true |
| ante_pantry | dining_ante | pantry | door | 配餐间门 | 门厅到后勤环路的替代通路 | [] | true / true |
| pantry_kitchen | pantry | kitchen | door | 配餐口通道 | 可供人员通行的配餐间内门 | [] | true / true |
| pantry_yard | pantry | service_yard | door | 后勤院门 | 进入封闭小院 | [] | true / true |
| kitchen_yard | kitchen | service_yard | door | 厨房侧门 | 后勤环路的另一条接入段 | [] | true / true |
| guest_stair_landing | guest_stair | guest_landing | detail | 客房楼梯 | 本轮开放的上下层尺度切换，人在梯段内步行 | [] | true / true |
| landing_corridor | guest_landing | guest_corridor | road | 梯顶走廊段 | 着陆处进入客房走廊 | [] | true / true |
| corridor_lu_room | guest_corridor | lu_room | door | 陆衡客房门 | 客房走廊的独立房门 | [] | true / true |
| corridor_other_room | guest_corridor | other_room | door | 另一客房门 | 不穿越陆衡房间即可进出 | [] | true / true |
| corridor_linen | guest_corridor | linen_room | door | 布草间门 | 独立服务入口 | [] | true / true |

```mermaid
flowchart LR
 subgraph hotel ["旅馆主楼"]
  G_service_hall{{"服务走廊（既有）<br/>service_hall<br/>(1, 1)"}}
  G_guest_stair{{"客房楼梯前厅（既有）<br/>guest_stair<br/>(-1, -1)"}}
 end
 subgraph quiet_wing ["静区与后厨"]
  G_entry{{"静区入口<br/>quiet_entry<br/>(0, 0)"}}
  G_hall{{"书房前廊<br/>quiet_hall<br/>(0, -1)"}}
  G_study_ante{{"书房门厅<br/>study_ante<br/>(0, -2)"}}
  G_study{{"书房<br/>study<br/>(1, -2)"}}
  G_repair{{"修复间<br/>repair_room<br/>(2, -2)"}}
  G_wall{{"静区隔声实墙<br/>quiet_wall<br/>(1, -1)"}}
  G_turn{{"后勤转角<br/>service_turn<br/>(2, -1)"}}
  G_dining{{"餐厅<br/>dining<br/>(1, 0)"}}
  G_kitchen{{"厨房<br/>kitchen<br/>(2, 0)"}}
  G_dining_ante{{"餐厅门厅<br/>dining_ante<br/>(0, 1)"}}
  G_pantry{{"配餐间<br/>pantry<br/>(1, 1)"}}
  G_yard{{"后勤小院<br/>service_yard<br/>(2, 1)"}}
 end
 subgraph guest_floor ["客房层"]
  G_guest_landing{{"客房梯顶<br/>guest_landing<br/>(-1, 0)"}}
  G_guest_corridor{{"客房走廊<br/>guest_corridor<br/>(0, 0)"}}
  G_lu_room{{"陆衡客房<br/>lu_room<br/>(1, -1)"}}
  G_other_room{{"另一客房<br/>other_room<br/>(1, 0)"}}
  G_linen_room{{"布草间<br/>linen_room<br/>(0, 1)"}}
  G_guest_window{{"外窗护墙<br/>guest_window<br/>(0, -1)"}}
  G_guest_void{{"楼梯井护栏<br/>guest_void<br/>(-1, 1)"}}
 end
 G_service_hall ---|detail| G_entry
 G_entry ---|road| G_hall
 G_hall ---|door| G_study_ante
 G_study_ante ---|door| G_study
 G_study ---|door| G_repair
 G_repair ---|door| G_turn
 G_turn ---|road| G_kitchen
 G_entry ---|road| G_dining_ante
 G_dining_ante ---|door| G_dining
 G_dining ---|door| G_kitchen
 G_dining_ante ---|door| G_pantry
 G_pantry ---|door| G_kitchen
 G_pantry ---|door| G_yard
 G_kitchen ---|door| G_yard
 G_guest_stair ---|detail| G_guest_landing
 G_guest_landing ---|road| G_guest_corridor
 G_guest_corridor ---|door| G_lu_room
 G_guest_corridor ---|door| G_other_room
 G_guest_corridor ---|door| G_linen_room
```

## Round 5

本轮无新增。

```mermaid
flowchart LR
 subgraph hotel ["旅馆主楼（既有）"]
  G_lobby{{"大厅（既有）<br/>lobby<br/>(0, 0)"}}
  G_lab{{"检验室（既有）<br/>lab<br/>(3, -1)"}}
 end
```

## Round 6

本轮无新增。

```mermaid
flowchart LR
 subgraph hotel ["旅馆主楼（既有）"]
  G_lobby{{"大厅（既有）<br/>lobby<br/>(0, 0)"}}
  G_desk{{"柜台（既有）<br/>desk<br/>(1, 0)"}}
  G_archive{{"档案室（既有）<br/>archive<br/>(1, -1)"}}
 end
 G_lobby ---|door| G_desk
 G_desk ---|door| G_archive
```
