# Li_017：Graph 拆解

- Graph 根：`rune_hall_graph`；名称：符文工会地图；说明：有边界的工会考核院；`asset_path`：`null`
- Initial 三难度仅空 Graph 根。Round 1 一次给出完整可用考核院，后轮不按题目临时补捷径。院外不属于本案移动域。

## Round 1

西侧是门庭、考核与评审区，中部为图书、休息及工艺走廊，东部是料库、阵场和隔离支院。刻画台与评审台不直接相连，必须走厅廊；料库到封存室有连续隔离侧廊。各条 Connection 都是轴坐标邻格，不含长跳边。东、西阵角是同一阵台上的槽位，不是远隔地块；双路调谐都可在阵台中央操作。结界只罩住净化托盘，不关闭人员走廊或柱位路径。柱位东西方向与坐标相符。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `rune_hall` | `rune_hall_graph` | 符文工会考核院 | 有门庭、工作区、休息支路及隔离侧院的完整有限地区 | `1` | `null` | `gate`、`exam_lobby`、`west_hall`、`inner_hall`、`craft_corridor`、`inscribing_desk`、`tool_niche`、`stone_passage`、`elemental_vault`、`advanced_vault`、`judging_desk`、`archive_passage`、`manual_pavilion`、`rear_walk`、`array_approach`、`formation_yard`、`clean_corridor`、`isolation_gallery`、`seal_room`、`ward_west`、`west_return`、`east_approach`、`ward_east`、`side_garden`、`wash_court`、`perimeter_wall`、`sealed_north` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `gate` | `rune_hall` | 门庭 | 本案西边界入口，学徒起点 | `(-1, 0)` | `road` | `["entrance"]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `exam_lobby` | `rune_hall` | 考核大厅 | 报到和首次领令处 | `(0, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `west_hall` | `rune_hall` | 西厅廊 | 大厅到工作区及评审台的分岔 | `(1, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `inner_hall` | `rune_hall` | 中厅 | 工作廊、图书廊与庭院交汇 | `(2, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `craft_corridor` | `rune_hall` | 工艺走廊 | 刻画区前通行段 | `(3, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `inscribing_desk` | `rune_hall` | 刻画台 | 刻符、抄谱、洗晶与账册操作点 | `(4, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `tool_niche` | `rune_hall` | 刀具壁龛 | 工作台旁存放日常刻具的支路 | `(5, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `stone_passage` | `rune_hall` | 搬料通道 | 不占用刻画台的库区入口 | `(3, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `elemental_vault` | `rune_hall` | 符料柜 | 初考定额纹石存放区 | `(4, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `advanced_vault` | `rune_hall` | 进阶料库 | 纹晶、雷石、清点记录和空料容器归还区 | `(5, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `judging_desk` | `rune_hall` | 评审台 | 评审桌体、籍册印匣和封存柜均在可就地操作范围 | `(1, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `archive_passage` | `rune_hall` | 书档廊 | 评审区与图谱阁之间的书档走廊 | `(2, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `manual_pavilion` | `rune_hall` | 图谱阁 | 未参与课业的馆藏书架与阅读支区 | `(3, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `rear_walk` | `rune_hall` | 后廊 | 工作区通向阵场的后通道 | `(4, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `array_approach` | `rune_hall` | 阵场前庭 | 阵台前安全候位区 | `(4, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `formation_yard` | `rune_hall` | 符阵场 | 三槽阵台、中央控制座及回路记录 | `(5, -2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `clean_corridor` | `rune_hall` | 隔离侧廊西段 | 从料库进入隔离支院 | `(6, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `isolation_gallery` | `rune_hall` | 隔离侧廊东段 | 通往净化室及西柱位的分岔 | `(7, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `seal_room` | `rune_hall` | 封存室 | 净化托盘、净水和罩式结界控制处，不阻断人行通道 | `(8, 0)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `ward_west` | `rune_hall` | 西结界柱位 | 封存室西侧柱基，需人亲到 | `(7, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `west_return` | `rune_hall` | 西柱回廊 | 净化室到西柱的维护回路 | `(8, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `east_approach` | `rune_hall` | 东柱前廊 | 从净化室到东柱的过道 | `(8, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `ward_east` | `rune_hall` | 东结界柱位 | 封存室东侧柱基，需人亲到 | `(9, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `side_garden` | `rune_hall` | 休息庭院 | 中厅外非考核休息支区 | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `wash_court` | `rune_hall` | 盥洗院 | 日常盥洗尽端，不提供额外净化用水 | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `perimeter_wall` | `rune_hall` | 南院墙 | 固定边界，无穿墙道路 | `(3, 2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/warehouse.json` |
| `sealed_north` | `rune_hall` | 阵场北墙 | 封闭边界，不能由此跨入隔离支院 | `(6, -2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/warehouse.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `c01` | `gate` | `exam_lobby` | `path` | 门庭入口 | 开放邻格步道 | `[]` | `true / true` |
| `c02` | `exam_lobby` | `west_hall` | `path` | 大厅出口 | 开放厅廊 | `[]` | `true / true` |
| `c03` | `west_hall` | `inner_hall` | `path` | 中西厅连廊 | 开放厅廊 | `[]` | `true / true` |
| `c04` | `west_hall` | `judging_desk` | `path` | 评审台入口 | 开放厅廊 | `[]` | `true / true` |
| `c05` | `judging_desk` | `archive_passage` | `path` | 书档廊入口 | 开放厅廊 | `[]` | `true / true` |
| `c06` | `archive_passage` | `inner_hall` | `path` | 中厅侧门 | 书档廊回中厅 | `[]` | `true / true` |
| `c07` | `archive_passage` | `manual_pavilion` | `path` | 图谱阁入口 | 开放厅廊 | `[]` | `true / true` |
| `c08` | `inner_hall` | `craft_corridor` | `path` | 工艺廊西段 | 开放厅廊 | `[]` | `true / true` |
| `c09` | `craft_corridor` | `inscribing_desk` | `path` | 刻画台入口 | 开放厅廊 | `[]` | `true / true` |
| `c10` | `manual_pavilion` | `rear_walk` | `path` | 后廊西段 | 开放厅廊 | `[]` | `true / true` |
| `c11` | `rear_walk` | `inscribing_desk` | `path` | 刻画台后门 | 开放厅廊 | `[]` | `true / true` |
| `c12` | `rear_walk` | `array_approach` | `path` | 阵场前庭入口 | 开放步道 | `[]` | `true / true` |
| `c13` | `array_approach` | `formation_yard` | `path` | 阵台入口 | 开放步道 | `[]` | `true / true` |
| `c14` | `inscribing_desk` | `tool_niche` | `path` | 刀具支路 | 工作台侧门 | `[]` | `true / true` |
| `c15` | `craft_corridor` | `stone_passage` | `path` | 搬料通道入口 | 开放走廊 | `[]` | `true / true` |
| `c16` | `stone_passage` | `elemental_vault` | `path` | 符料柜入口 | 开放库门 | `[]` | `true / true` |
| `c17` | `inscribing_desk` | `elemental_vault` | `path` | 近台领料口 | 相邻库门 | `[]` | `true / true` |
| `c18` | `elemental_vault` | `advanced_vault` | `path` | 库区内部通道 | 开放库门 | `[]` | `true / true` |
| `c19` | `advanced_vault` | `clean_corridor` | `path` | 隔离支院入口 | 开放侧廊 | `[]` | `true / true` |
| `c20` | `clean_corridor` | `isolation_gallery` | `path` | 隔离侧廊连续段 | 开放侧廊 | `[]` | `true / true` |
| `c21` | `isolation_gallery` | `seal_room` | `path` | 净化室入口 | 开放侧廊 | `[]` | `true / true` |
| `c22` | `isolation_gallery` | `ward_west` | `path` | 西柱支路 | 开放维护路 | `[]` | `true / true` |
| `c23` | `ward_west` | `west_return` | `path` | 西柱回廊西段 | 开放维护路 | `[]` | `true / true` |
| `c24` | `west_return` | `seal_room` | `path` | 西柱回廊东段 | 开放维护路 | `[]` | `true / true` |
| `c25` | `seal_room` | `east_approach` | `path` | 东柱前廊入口 | 开放维护路 | `[]` | `true / true` |
| `c26` | `east_approach` | `ward_east` | `path` | 东柱支路 | 开放维护路 | `[]` | `true / true` |
| `c27` | `inner_hall` | `side_garden` | `path` | 休息庭院入口 | 开放步道 | `[]` | `true / true` |
| `c28` | `side_garden` | `wash_court` | `path` | 盥洗支路 | 开放步道 | `[]` | `true / true` |
| `c29` | `side_garden` | `stone_passage` | `path` | 庭院搬料门 | 侧路回库区 | `[]` | `true / true` |

```mermaid
flowchart LR
  G_gate["门庭<br/>gate<br/>(-1, 0)"]
  G_exam_lobby["考核大厅<br/>exam_lobby<br/>(0, 0)"]
  G_west_hall["西厅廊<br/>west_hall<br/>(1, 0)"]
  G_inner_hall["中厅<br/>inner_hall<br/>(2, 0)"]
  G_craft_corridor["工艺走廊<br/>craft_corridor<br/>(3, 0)"]
  G_inscribing_desk["刻画台<br/>inscribing_desk<br/>(4, 0)"]
  G_tool_niche["刀具壁龛<br/>tool_niche<br/>(5, -1)"]
  G_stone_passage["搬料通道<br/>stone_passage<br/>(3, 1)"]
  G_elemental_vault["符料柜<br/>elemental_vault<br/>(4, 1)"]
  G_advanced_vault["进阶料库<br/>advanced_vault<br/>(5, 1)"]
  G_judging_desk["评审台<br/>judging_desk<br/>(1, -1)"]
  G_archive_passage["书档廊<br/>archive_passage<br/>(2, -1)"]
  G_manual_pavilion["图谱阁<br/>manual_pavilion<br/>(3, -1)"]
  G_rear_walk["后廊<br/>rear_walk<br/>(4, -1)"]
  G_array_approach["阵场前庭<br/>array_approach<br/>(4, -2)"]
  G_formation_yard["符阵场<br/>formation_yard<br/>(5, -2)"]
  G_clean_corridor["隔离侧廊西段<br/>clean_corridor<br/>(6, 0)"]
  G_isolation_gallery["隔离侧廊东段<br/>isolation_gallery<br/>(7, 0)"]
  G_seal_room["封存室<br/>seal_room<br/>(8, 0)"]
  G_ward_west["西结界柱位<br/>ward_west<br/>(7, 1)"]
  G_west_return["西柱回廊<br/>west_return<br/>(8, 1)"]
  G_east_approach["东柱前廊<br/>east_approach<br/>(8, -1)"]
  G_ward_east["东结界柱位<br/>ward_east<br/>(9, -1)"]
  G_side_garden["休息庭院<br/>side_garden<br/>(2, 1)"]
  G_wash_court["盥洗院<br/>wash_court<br/>(2, 2)"]
  G_perimeter_wall["南院墙<br/>perimeter_wall<br/>(3, 2)"]
  G_sealed_north["阵场北墙<br/>sealed_north<br/>(6, -2)"]
  G_gate --- G_exam_lobby
  G_exam_lobby --- G_west_hall
  G_west_hall --- G_inner_hall
  G_west_hall --- G_judging_desk
  G_judging_desk --- G_archive_passage
  G_archive_passage --- G_inner_hall
  G_archive_passage --- G_manual_pavilion
  G_inner_hall --- G_craft_corridor
  G_craft_corridor --- G_inscribing_desk
  G_manual_pavilion --- G_rear_walk
  G_rear_walk --- G_inscribing_desk
  G_rear_walk --- G_array_approach
  G_array_approach --- G_formation_yard
  G_inscribing_desk --- G_tool_niche
  G_craft_corridor --- G_stone_passage
  G_stone_passage --- G_elemental_vault
  G_inscribing_desk --- G_elemental_vault
  G_elemental_vault --- G_advanced_vault
  G_advanced_vault --- G_clean_corridor
  G_clean_corridor --- G_isolation_gallery
  G_isolation_gallery --- G_seal_room
  G_isolation_gallery --- G_ward_west
  G_ward_west --- G_west_return
  G_west_return --- G_seal_room
  G_seal_room --- G_east_approach
  G_east_approach --- G_ward_east
  G_inner_hall --- G_side_garden
  G_side_garden --- G_wash_court
  G_side_garden --- G_stone_passage
```

## Round 2

本轮无新增。完整地图沿用 Round 1。

## Round 3

本轮无新增。完整地图沿用 Round 1。

## Round 4

本轮无新增。完整地图沿用 Round 1。

## Round 5

本轮无新增。完整地图沿用 Round 1。
