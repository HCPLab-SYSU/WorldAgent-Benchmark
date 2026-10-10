# Li_013：Graph 拆解

- Graph 根：`frostbelt_graph`；名称：白霜荒原地图；说明：白霜荒原搜救的初始空地图；`asset_path`：`null`
- Initial：三个难度只有 Graph 根与空 connections，不预置一级区块、二级地块或人物。

各区块使用局部平顶六边形轴坐标，cell_size=1。地形外侧的空白不代表可走捷径；断崖、积雪边坡与水面显式列为不可进入的区域边界。三难度使用相同逐轮 Graph。两道冰缝是并列的近岸—裂缝—远岸支路，而不是一个先跨一缝才能到第二工位的串联瓶颈；架绳前裂缝格关闭。直升机接应平台在基地谷，地面道路与空中专用航段分开。Graph 只预置地形与通行初态，不预置“已经勘探”的故事结论。

## Round 1

本轮新增如下完整子区域或既有区域的相邻展开，既有地块状态继续承接，不用新预设复位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| base_valley | frostbelt_graph | 基地谷 | 大本营、前进营地、坡地及溪岸围成的有限谷盆区域 | 1 | null | base_camp、camp_lane、forward_camp、valley_lane、valley_mouth、wall_site、tent_pad、weather_post、snow_pit、slope_path、south_slope、creek_path、creek_side、store_pad、north_cliff、upper_cliff、creek_water、drift_edge |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| base_camp | base_valley | 大本营 | 大本营；本有限区域中的真实地块 | (0, 0) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| camp_lane | base_valley | 基地营道 | 基地营道；本有限区域中的真实地块 | (1, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| forward_camp | base_valley | 前进营地 | 前进营地；本有限区域中的真实地块 | (2, 0) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| valley_lane | base_valley | 谷口小径中段 | 谷口小径中段；本有限区域中的真实地块 | (3, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| valley_mouth | base_valley | 谷口 | 谷口；本有限区域中的真实地块 | (4, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| wall_site | base_valley | 雪墙工位 | 雪墙工位；本有限区域中的真实地块 | (2, -1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| tent_pad | base_valley | 医疗帐篷工位 | 医疗帐篷工位；本有限区域中的真实地块 | (1, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| weather_post | base_valley | 气象哨 | 气象哨；本有限区域中的真实地块 | (0, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| snow_pit | base_valley | 雪层探槽 | 雪层探槽；本有限区域中的真实地块 | (2, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| slope_path | base_valley | 坡下转折路 | 坡下转折路；本有限区域中的真实地块 | (3, 1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| south_slope | base_valley | 南坡 | 南坡；本有限区域中的真实地块 | (4, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| creek_path | base_valley | 溪岸来路 | 溪岸来路；本有限区域中的真实地块 | (1, -1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| creek_side | base_valley | 溪岸取水点 | 溪岸取水点；本有限区域中的真实地块 | (2, -2) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| store_pad | base_valley | 器材库前 | 器材库前；本有限区域中的真实地块 | (-1, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| north_cliff | base_valley | 北侧峭壁 | 北侧峭壁；本有限区域中的真实地块 | (3, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| upper_cliff | base_valley | 上游岩壁 | 上游岩壁；本有限区域中的真实地块 | (3, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| creek_water | base_valley | 融雪溪水面 | 融雪溪水面；本有限区域中的真实地块 | (1, -2) | river | [] | true / false | Assets/terrain/Li/river.json |
| drift_edge | base_valley | 风积雪边坡 | 风积雪边坡；本有限区域中的真实地块 | (0, -1) | snow | [] | true / false | Assets/terrain/Li/snow.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| base_camp_camp_lane | base_camp | camp_lane | road | base_camp 至 camp_lane | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| camp_lane_forward_camp | camp_lane | forward_camp | road | camp_lane 至 forward_camp | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| forward_camp_valley_lane | forward_camp | valley_lane | road | forward_camp 至 valley_lane | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| valley_lane_valley_mouth | valley_lane | valley_mouth | road | valley_lane 至 valley_mouth | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| forward_camp_wall_site | forward_camp | wall_site | road | forward_camp 至 wall_site | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| camp_lane_tent_pad | camp_lane | tent_pad | road | camp_lane 至 tent_pad | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| tent_pad_weather_post | tent_pad | weather_post | road | tent_pad 至 weather_post | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| weather_post_base_camp | weather_post | base_camp | road | weather_post 至 base_camp | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| forward_camp_snow_pit | forward_camp | snow_pit | road | forward_camp 至 snow_pit | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| snow_pit_slope_path | snow_pit | slope_path | road | snow_pit 至 slope_path | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| slope_path_south_slope | slope_path | south_slope | road | slope_path 至 south_slope | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| south_slope_valley_mouth | south_slope | valley_mouth | road | south_slope 至 valley_mouth | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| camp_lane_creek_path | camp_lane | creek_path | road | camp_lane 至 creek_path | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| creek_path_creek_side | creek_path | creek_side | road | creek_path 至 creek_side | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| base_camp_store_pad | base_camp | store_pad | road | base_camp 至 store_pad | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| tent_pad_snow_pit | tent_pad | snow_pit | road | tent_pad 至 snow_pit | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |

```mermaid
flowchart LR
  G_base_camp["大本营<br/>base_camp<br/>(0, 0)"]
  G_camp_lane["基地营道<br/>camp_lane<br/>(1, 0)"]
  G_forward_camp["前进营地<br/>forward_camp<br/>(2, 0)"]
  G_valley_lane["谷口小径中段<br/>valley_lane<br/>(3, 0)"]
  G_valley_mouth["谷口<br/>valley_mouth<br/>(4, 0)"]
  G_wall_site["雪墙工位<br/>wall_site<br/>(2, -1)"]
  G_tent_pad["医疗帐篷工位<br/>tent_pad<br/>(1, 1)"]
  G_weather_post["气象哨<br/>weather_post<br/>(0, 1)"]
  G_snow_pit["雪层探槽<br/>snow_pit<br/>(2, 1)"]
  G_slope_path["坡下转折路<br/>slope_path<br/>(3, 1)"]
  G_south_slope["南坡<br/>south_slope<br/>(4, 1)"]
  G_creek_path["溪岸来路<br/>creek_path<br/>(1, -1)"]
  G_creek_side["溪岸取水点<br/>creek_side<br/>(2, -2)"]
  G_store_pad["器材库前<br/>store_pad<br/>(-1, 0)"]
  G_north_cliff["北侧峭壁<br/>north_cliff<br/>(3, -1)【初始封闭】"]
  G_upper_cliff["上游岩壁<br/>upper_cliff<br/>(3, -2)【初始封闭】"]
  G_creek_water["融雪溪水面<br/>creek_water<br/>(1, -2)【初始封闭】"]
  G_drift_edge["风积雪边坡<br/>drift_edge<br/>(0, -1)【初始封闭】"]
  G_base_camp ---|road| G_camp_lane
  G_camp_lane ---|road| G_forward_camp
  G_forward_camp ---|road| G_valley_lane
  G_valley_lane ---|road| G_valley_mouth
  G_forward_camp ---|road| G_wall_site
  G_camp_lane ---|road| G_tent_pad
  G_tent_pad ---|road| G_weather_post
  G_weather_post ---|road| G_base_camp
  G_forward_camp ---|road| G_snow_pit
  G_snow_pit ---|road| G_slope_path
  G_slope_path ---|road| G_south_slope
  G_south_slope ---|road| G_valley_mouth
  G_camp_lane ---|road| G_creek_path
  G_creek_path ---|road| G_creek_side
  G_base_camp ---|road| G_store_pad
  G_tent_pad ---|road| G_snow_pit
```

## Round 2

本轮新增如下完整子区域或既有区域的相邻展开，既有地块状态继续承接，不用新预设复位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| ice_pass | frostbelt_graph | 冰峡 | 西营地、两道并列冰缝和东侧避风洞与雪坡组成的有限峡段 | 1 | null | snow_entry、pass_gate、pass_camp、west_join、near_one、crevasse_one、far_one、near_two、crevasse_two、far_two、rift_wall、east_join、cave_path、ice_cave、wreck_path、wreck_slope、ice_shelf、north_ice |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| snow_entry | ice_pass | 跨谷雪径入口 | 跨谷雪径入口；本有限区域中的真实地块 | (0, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| pass_gate | ice_pass | 峡口 | 峡口；本有限区域中的真实地块 | (1, 0) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| pass_camp | ice_pass | 冰峡腹地营地 | 冰峡腹地营地；本有限区域中的真实地块 | (2, 0) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| west_join | ice_pass | 冰峡西侧汇合点 | 冰峡西侧汇合点；本有限区域中的真实地块 | (3, 0) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| near_one | ice_pass | 一号冰缝近岸 | 一号冰缝近岸；本有限区域中的真实地块 | (3, -1) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| crevasse_one | ice_pass | 一号冰缝 | 一号冰缝；本有限区域中的真实地块 | (4, -1) | ice | [] | true / false | Assets/terrain/Li/ice.json |
| far_one | ice_pass | 一号冰缝远岸 | 一号冰缝远岸；本有限区域中的真实地块 | (5, -1) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| near_two | ice_pass | 二号冰缝近岸 | 二号冰缝近岸；本有限区域中的真实地块 | (3, 1) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| crevasse_two | ice_pass | 二号冰缝 | 二号冰缝；本有限区域中的真实地块 | (4, 1) | ice | [] | true / false | Assets/terrain/Li/ice.json |
| far_two | ice_pass | 二号冰缝远岸 | 二号冰缝远岸；本有限区域中的真实地块 | (5, 1) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| rift_wall | ice_pass | 两缝间断崖 | 两缝间断崖；本有限区域中的真实地块 | (4, 0) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| east_join | ice_pass | 冰峡东侧汇合点 | 冰峡东侧汇合点；本有限区域中的真实地块 | (5, 0) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| cave_path | ice_pass | 冰洞外通路 | 冰洞外通路；本有限区域中的真实地块 | (6, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| ice_cave | ice_pass | 避风冰洞 | 避风冰洞；本有限区域中的真实地块 | (7, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| wreck_path | ice_pass | 残骸坡入口 | 残骸坡入口；本有限区域中的真实地块 | (6, 1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| wreck_slope | ice_pass | 残骸雪坡 | 残骸雪坡；本有限区域中的真实地块 | (7, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| ice_shelf | ice_pass | 峡口侧冰檐 | 峡口侧冰檐；本有限区域中的真实地块 | (2, 1) | ice | [] | true / false | Assets/terrain/Li/ice.json |
| north_ice | ice_pass | 北侧断冰 | 北侧断冰；本有限区域中的真实地块 | (4, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| valley_mouth_snow_entry | valley_mouth | snow_entry | trail | valley_mouth 至 snow_entry | 跨一级区块边界的相邻谷口—雪径入口 | [] | true / true |
| snow_entry_pass_gate | snow_entry | pass_gate | road | snow_entry 至 pass_gate | 初始积雪堵塞的雪径；一号架绳组在入口清通后才能经过 | [] | true / false |
| pass_gate_pass_camp | pass_gate | pass_camp | road | pass_gate 至 pass_camp | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| pass_camp_west_join | pass_camp | west_join | road | pass_camp 至 west_join | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| west_join_near_one | west_join | near_one | road | west_join 至 near_one | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| west_join_near_two | west_join | near_two | road | west_join 至 near_two | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| near_one_crevasse_one | near_one | crevasse_one | road | near_one 至 crevasse_one | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| crevasse_one_far_one | crevasse_one | far_one | road | crevasse_one 至 far_one | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| far_one_east_join | far_one | east_join | road | far_one 至 east_join | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| near_two_crevasse_two | near_two | crevasse_two | road | near_two 至 crevasse_two | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| crevasse_two_far_two | crevasse_two | far_two | road | crevasse_two 至 far_two | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| far_two_east_join | far_two | east_join | road | far_two 至 east_join | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| east_join_cave_path | east_join | cave_path | road | east_join 至 cave_path | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| cave_path_ice_cave | cave_path | ice_cave | road | cave_path 至 ice_cave | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| cave_path_wreck_path | cave_path | wreck_path | road | cave_path 至 wreck_path | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| wreck_path_wreck_slope | wreck_path | wreck_slope | road | wreck_path 至 wreck_slope | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| ice_cave_wreck_slope | ice_cave | wreck_slope | road | ice_cave 至 wreck_slope | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |

```mermaid
flowchart LR
  G_snow_entry["跨谷雪径入口<br/>snow_entry<br/>(0, 0)"]
  G_pass_gate["峡口<br/>pass_gate<br/>(1, 0)"]
  G_pass_camp["冰峡腹地营地<br/>pass_camp<br/>(2, 0)"]
  G_west_join["冰峡西侧汇合点<br/>west_join<br/>(3, 0)"]
  G_near_one["一号冰缝近岸<br/>near_one<br/>(3, -1)"]
  G_crevasse_one["一号冰缝<br/>crevasse_one<br/>(4, -1)【初始封闭】"]
  G_far_one["一号冰缝远岸<br/>far_one<br/>(5, -1)"]
  G_near_two["二号冰缝近岸<br/>near_two<br/>(3, 1)"]
  G_crevasse_two["二号冰缝<br/>crevasse_two<br/>(4, 1)【初始封闭】"]
  G_far_two["二号冰缝远岸<br/>far_two<br/>(5, 1)"]
  G_rift_wall["两缝间断崖<br/>rift_wall<br/>(4, 0)【初始封闭】"]
  G_east_join["冰峡东侧汇合点<br/>east_join<br/>(5, 0)"]
  G_cave_path["冰洞外通路<br/>cave_path<br/>(6, 0)"]
  G_ice_cave["避风冰洞<br/>ice_cave<br/>(7, 0)"]
  G_wreck_path["残骸坡入口<br/>wreck_path<br/>(6, 1)"]
  G_wreck_slope["残骸雪坡<br/>wreck_slope<br/>(7, 1)"]
  G_ice_shelf["峡口侧冰檐<br/>ice_shelf<br/>(2, 1)【初始封闭】"]
  G_north_ice["北侧断冰<br/>north_ice<br/>(4, -2)【初始封闭】"]
  G_valley_mouth ---|trail| G_snow_entry
  G_snow_entry ---|road 初始封闭| G_pass_gate
  G_pass_gate ---|road| G_pass_camp
  G_pass_camp ---|road| G_west_join
  G_west_join ---|road| G_near_one
  G_west_join ---|road| G_near_two
  G_near_one ---|road| G_crevasse_one
  G_crevasse_one ---|road| G_far_one
  G_far_one ---|road| G_east_join
  G_near_two ---|road| G_crevasse_two
  G_crevasse_two ---|road| G_far_two
  G_far_two ---|road| G_east_join
  G_east_join ---|road| G_cave_path
  G_cave_path ---|road| G_ice_cave
  G_cave_path ---|road| G_wreck_path
  G_wreck_path ---|road| G_wreck_slope
  G_ice_cave ---|road| G_wreck_slope
```

## Round 3

本轮新增如下完整子区域或既有区域的相邻展开，既有地块状态继续承接，不用新预设复位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| signal_ridge | frostbelt_graph | 号角山脊 | 从登山锚点到雪洞与信号塔的有限山脊区域 | 1 | null | ridge_foot、rope_anchor、ridge_climb、ridge_base、hollow_mouth、snow_hollow、ridge_lane、tower_path、signal_tower、ridge_cliff |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ridge_foot | signal_ridge | 山脊脚 | 山脊脚；本有限区域中的真实地块 | (0, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| rope_anchor | signal_ridge | 攀登锚点 | 攀登锚点；本有限区域中的真实地块 | (1, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| ridge_climb | signal_ridge | 攀登路绳段 | 攀登路绳段；本有限区域中的真实地块 | (2, 0) | ridge | [] | true / false | Assets/terrain/Li/ridge.json |
| ridge_base | signal_ridge | 号角山脊集结处 | 号角山脊集结处；本有限区域中的真实地块 | (3, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| hollow_mouth | signal_ridge | 雪洞口 | 雪洞口；本有限区域中的真实地块 | (4, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| snow_hollow | signal_ridge | 雪洞内部 | 雪洞内部安全容量为4人；与洞口分开，大队不得整体进入 | (4, 1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| ridge_lane | signal_ridge | 山脊转弯路 | 山脊转弯路；本有限区域中的真实地块 | (3, 1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| tower_path | signal_ridge | 信号塔前路 | 信号塔前路；本有限区域中的真实地块 | (2, 2) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| signal_tower | signal_ridge | 废弃信号塔 | 废弃信号塔；本有限区域中的真实地块 | (3, 2) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| ridge_cliff | signal_ridge | 山脊内侧断崖 | 山脊内侧断崖；本有限区域中的真实地块 | (2, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| wreck_slope_ridge_foot | wreck_slope | ridge_foot | trail | wreck_slope 至 ridge_foot | 相邻雪坡与山脊脚之间的跨区块攀登入口 | [] | true / true |
| ridge_foot_rope_anchor | ridge_foot | rope_anchor | road | ridge_foot 至 rope_anchor | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| rope_anchor_ridge_climb | rope_anchor | ridge_climb | road | rope_anchor 至 ridge_climb | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| ridge_climb_ridge_base | ridge_climb | ridge_base | road | ridge_climb 至 ridge_base | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| ridge_base_hollow_mouth | ridge_base | hollow_mouth | road | ridge_base 至 hollow_mouth | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| hollow_mouth_snow_hollow | hollow_mouth | snow_hollow | road | hollow_mouth 至 snow_hollow | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| hollow_mouth_ridge_lane | hollow_mouth | ridge_lane | road | hollow_mouth 至 ridge_lane | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| ridge_lane_tower_path | ridge_lane | tower_path | road | ridge_lane 至 tower_path | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| tower_path_signal_tower | tower_path | signal_tower | road | tower_path 至 signal_tower | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |

```mermaid
flowchart LR
  G_ridge_foot["山脊脚<br/>ridge_foot<br/>(0, 0)"]
  G_rope_anchor["攀登锚点<br/>rope_anchor<br/>(1, 0)"]
  G_ridge_climb["攀登路绳段<br/>ridge_climb<br/>(2, 0)【初始封闭】"]
  G_ridge_base["号角山脊集结处<br/>ridge_base<br/>(3, 0)"]
  G_hollow_mouth["雪洞口<br/>hollow_mouth<br/>(4, 0)"]
  G_snow_hollow["雪洞内部<br/>snow_hollow<br/>(4, 1)"]
  G_ridge_lane["山脊转弯路<br/>ridge_lane<br/>(3, 1)"]
  G_tower_path["信号塔前路<br/>tower_path<br/>(2, 2)"]
  G_signal_tower["废弃信号塔<br/>signal_tower<br/>(3, 2)"]
  G_ridge_cliff["山脊内侧断崖<br/>ridge_cliff<br/>(2, 1)【初始封闭】"]
  G_wreck_slope ---|trail| G_ridge_foot
  G_ridge_foot ---|road| G_rope_anchor
  G_rope_anchor ---|road| G_ridge_climb
  G_ridge_climb ---|road| G_ridge_base
  G_ridge_base ---|road| G_hollow_mouth
  G_hollow_mouth ---|road| G_snow_hollow
  G_hollow_mouth ---|road| G_ridge_lane
  G_ridge_lane ---|road| G_tower_path
  G_tower_path ---|road| G_signal_tower
```

## Round 4

本轮新增如下完整子区域或既有区域的相邻展开，既有地块状态继续承接，不用新预设复位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| base_valley | frostbelt_graph | 基地谷 | 大本营、前进营地、坡地及溪岸围成的有限谷盆区域 | 1 | null | heli_path、heli_pad、air_pickup |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| heli_path | base_valley | 接应平台地面道路 | 接应平台地面道路；本有限区域中的真实地块 | (-1, 1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| heli_pad | base_valley | 基地谷接应平台 | 基地谷接应平台；本有限区域中的真实地块 | (-2, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| air_pickup | base_valley | 平台相邻空中接应区 | 仅供直升机离场的相邻空中格；地面人员不得独立进入 | (-3, 3) | ground | [] | true / true | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| base_camp_heli_path | base_camp | heli_path | road | base_camp 至 heli_path | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| heli_path_heli_pad | heli_path | heli_pad | road | heli_path 至 heli_pad | 连接相邻地块的实地通路；只沿此连接逐步行进 | [] | true / true |
| heli_pad_air_pickup | heli_pad | air_pickup | air | heli_pad 至 air_pickup | 相邻的直升机起离航段；仅限直升机及其真实机载乘客，禁止地面步行 | [] | true / true |

```mermaid
flowchart LR
  G_heli_path["接应平台地面道路<br/>heli_path<br/>(-1, 1)"]
  G_heli_pad["基地谷接应平台<br/>heli_pad<br/>(-2, 2)"]
  G_air_pickup["平台相邻空中接应区<br/>air_pickup<br/>(-3, 3)"]
  G_base_camp ---|road| G_heli_path
  G_heli_path ---|road| G_heli_pad
  G_heli_pad ---|air| G_air_pickup
```
