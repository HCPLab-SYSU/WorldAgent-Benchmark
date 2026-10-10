# Li_004：Graph 拆解

- Graph 根：`grey_river_graph`；名称：灰河渡口地图；说明：完整有限的灰河北岸营区、唯一涉渡浅滩、南岸营区与渡堡；`asset_path`：`null`
- Initial Graph：三难度均仅预置同一 Graph 根；全域道路、河道、营区、城内外与障碍在 Round 1 一次给全，后续变化只发生在 Item 状态，不凭任务增造捷径。

## Round 1

河流将北、南营区隔开，唯有浅滩网络能够过河。北、南作战航线各有自己的河栅；中央泊岸也受两栅联合约束。渡堡只有南、北门可进，内街连接粮仓、谈判空地和仓后院，城外市场与墓地没有穿墙进仓路线。未列 Connection 的相邻格不自动连通，边界深水、城墙、山壁均不可进入。

筏舟可在岸上由后勤搬运；军事强渡必须由部队先在同格登乘，再移动筏舟，登陆时在同格卸兵。普通人员及担架队可沿浅滩涉渡，但军队战前受禁渡探针约束。每 Step 每个直接移动主体至多跨一条开放邻接边；holder 后代随载体移动不另收费。门外阵地是攻击对应门户的唯一外侧现场作业位，河栅格是该线布栅、破栅、拆栅的现场作业位。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `grey_ford` | `grey_river_graph` | 灰河两岸与渡堡 | 有限双岸营区、浅滩、城防、仓储、后勤及市场 | `1` | `null` | `north_bank`、`north_lane`、`north_road`、`north_shore`、`north_launch`、`north_shallow`、`river_islet`、`north_boom`、`north_landing`、`north_gate_outer`、`north_gate`、`north_inner`、`watchtower`、`market_street`、`granary`、`co_manage_office`、`parley_tent`、`warehouse_yard`、`relief_granary`、`guard_barracks`、`south_inner`、`south_gate`、`south_gate_outer`、`south_landing`、`south_boom`、`south_shallow`、`south_launch`、`south_shore`、`south_road`、`south_lane`、`south_bank`、`ford_crossing`、`central_shallow`、`ferry_dock`、`dock_plank`、`riverside_market`、`burial_path`、`cemetery`、`north_granary`、`north_timber`、`north_med_tent`、`south_granary`、`south_timber`、`south_med_tent`、`upstream_outer`、`upstream_reach`、`upstream_lane`、`north_woodlot`、`south_pasture`、`fort_wall`、`fort_backwall`、`deep_river_west`、`deep_river_mid`、`deep_river_far`、`north_cliff`、`east_wall` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `north_bank` | `grey_ford` | 北岸青狼大营 | 北岸营区，主力与密使的起止地 | `(-4, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_lane` | `grey_ford` | 北营营道 | 营门至临河道的连续营道 | `(-3, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_road` | `grey_ford` | 北岸号火位 | 独立号火堆位置，与粮库分隔 | `(-2, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_shore` | `grey_ford` | 北岸临河道 | 北营营道通向下水岸 | `(-2, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_launch` | `grey_ford` | 北线下水岸 | 筏具可在岸上装兵，尚未下水 | `(-1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_shallow` | `grey_ford` | 北线浅水航段 | 仅本渡浅水网络可涉渡或划行 | `(-1, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `river_islet` | `grey_ford` | 河心浅洲 | 供密使会盟的小洲，连北侧浅水 | `(0, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_boom` | `grey_ford` | 北线河栅作业位 | 栅前浅水及安装位置，封栅约束下一段航路 | `(0, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `north_landing` | `grey_ford` | 北线东侧登岸位 | 舟筏驶抵后在同格卸下部队 | `(1, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_gate_outer` | `grey_ford` | 北门外阵地 | 攻击北门及本方伤员救护位 | `(2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_gate` | `grey_ford` | 北门门道 | 守方可通过；攻方需实破门户才能进城 | `(3, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `north_inner` | `grey_ford` | 北门内巷 | 由北门进入城内街市的一段巷道 | `(4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `watchtower` | `grey_ford` | 望楼堂口 | 斥候回报和值守观察位 | `(5, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `market_street` | `grey_ford` | 城内街市 | 南北内巷会合，发生巷战 | `(4, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `granary` | `grey_ford` | 原粮仓院 | 原粮仓、交械与验粮现场，不等于北岸营粮库 | `(5, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `co_manage_office` | `grey_ford` | 共管衙署候选址 | 先勘察，后开衙；道路始终存在 | `(6, 0)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `parley_tent` | `grey_ford` | 谈判帐空地 | 粮仓旁空地，需实际搭帐才可使用 | `(6, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `warehouse_yard` | `grey_ford` | 仓后院道 | 原粮仓至备荒仓、守卫营房的连续院道 | `(5, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `relief_granary` | `grey_ford` | 备荒仓 | 独立接收六十石备荒粮的仓房 | `(6, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `guard_barracks` | `grey_ford` | 守卫营房 | 共管两班守渡兵集结及原降卒安置处 | `(5, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_inner` | `grey_ford` | 南门内巷 | 南门至城内街市的内侧道路 | `(4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_gate` | `grey_ford` | 南门门道 | 守方可通过；攻方需实破门户才能进城 | `(3, 2)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `south_gate_outer` | `grey_ford` | 南门外阵地 | 攻击南门及本方伤员救护位 | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_landing` | `grey_ford` | 南线东侧登岸位 | 南线舟只停靠卸兵 | `(1, 2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_boom` | `grey_ford` | 南线河栅作业位 | 与北栅相互独立的另一航道封锁 | `(0, 2)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `south_shallow` | `grey_ford` | 南线浅水航段 | 接南岸下水位与唯一南北涉渡通道 | `(-1, 2)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `south_launch` | `grey_ford` | 南线下水岸 | 赤鸢舟只陆上整队装兵位 | `(-1, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_shore` | `grey_ford` | 南岸临河道 | 下水岸通向南营的连续岸路 | `(-2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_road` | `grey_ford` | 南岸号火位 | 独立回应号火，远离本营粮库 | `(-2, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_lane` | `grey_ford` | 南营营道 | 南营与临河道路之间的营道 | `(-3, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_bank` | `grey_ford` | 南岸赤鸢大营 | 赤鸢主力与密使起止地 | `(-4, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ford_crossing` | `grey_ford` | 唯一南北涉渡段 | 南北浅水航段相连；其他河段深急不可跨越 | `(-1, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `central_shallow` | `grey_ford` | 中央浅水汇流位 | 连两线栅前航段，不形成绕过封栅的岸路 | `(0, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `ferry_dock` | `grey_ford` | 渡口岸头 | 东侧渡口管理与停靠位，中央进岸需两栅俱通 | `(1, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `dock_plank` | `grey_ford` | 码头栈桥 | 连接南登岸处与河畔市场的栈桥，修缮不另造地块 | `(0, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `riverside_market` | `grey_ford` | 河畔市场 | 独立市场经营设施所在地 | `(1, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `burial_path` | `grey_ford` | 城外墓道 | 由南门外或市场通往墓地 | `(2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `cemetery` | `grey_ford` | 城外墓地 | 遗体实际安葬地点，位于城墙外 | `(3, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_granary` | `grey_ford` | 北岸营粮库及护粮哨 | 青狼120石实粮与轮值守兵位置，最后夜袭发生处 | `(-5, -2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `north_timber` | `grey_ford` | 北岸料场 | 北栅残木实际回收堆放地 | `(-4, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_med_tent` | `grey_ford` | 北岸后方医帐 | 青狼伤员卸载与移交位置 | `(-4, -3)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `south_granary` | `grey_ford` | 南岸营粮库 | 赤鸢120石实粮独立存放地 | `(-5, 4)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `south_timber` | `grey_ford` | 南岸料场 | 南栅残木独立回收地 | `(-4, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_med_tent` | `grey_ford` | 南岸后方医帐 | 赤鸢伤员卸载与移交位置 | `(-4, 5)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `upstream_outer` | `grey_ford` | 上游岸路外缘 | 有限区域入口，上游残部初始位置 | `(-6, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `upstream_reach` | `grey_ford` | 上游集结处 | 北岸高地，不可误作可横渡水格 | `(-5, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `upstream_lane` | `grey_ford` | 上游北岸小道 | 使者与残部由集结处进北营区域的连续小道 | `(-5, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_woodlot` | `grey_ford` | 北岸伐木地 | 为北营制筏提供环境背景的林地支路 | `(-3, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_pasture` | `grey_ford` | 南营后侧草地 | 南营后勤整备空间，不通到对岸 | `(-3, 5)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `fort_wall` | `grey_ford` | 渡堡西墙 | 南北门之间的连续城墙，不可穿墙进入内街 | `(3, 1)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `fort_backwall` | `grey_ford` | 渡堡南侧墙 | 墓地与守卫营房之间的城墙，不可绕行穿越 | `(4, 3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `deep_river_west` | `grey_ford` | 深急河槽东段 | 浅滩以西的深水，不可涉渡或本案筏舟驶入 | `(-2, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `deep_river_mid` | `grey_ford` | 深急河槽中段 | 连续河道边界，隔断北南两岸 | `(-3, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `deep_river_far` | `grey_ford` | 上游深水 | 地图有限范围内不可通行的上游河段 | `(-4, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `north_cliff` | `grey_ford` | 北岸坡界 | 北营以北陡坡，限定活动区域 | `(-2, -3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `east_wall` | `grey_ford` | 渡堡东侧山壁 | 城后不可通行山壁，无地图外捷径 | `(7, 1)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `north_bank__north_lane` | `north_bank` | `north_lane` | `road` | 北岸青狼大营至北营营道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_lane__north_road` | `north_lane` | `north_road` | `road` | 北营营道至北岸号火位 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_road__north_shore` | `north_road` | `north_shore` | `road` | 北岸号火位至北岸临河道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_shore__north_launch` | `north_shore` | `north_launch` | `road` | 北岸临河道至北线下水岸 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_launch__north_shallow` | `north_launch` | `north_shallow` | `road` | 北线下水岸至北线浅水航段 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_bank__north_granary` | `north_bank` | `north_granary` | `road` | 北岸青狼大营至北岸营粮库及护粮哨 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_bank__north_timber` | `north_bank` | `north_timber` | `road` | 北岸青狼大营至北岸料场 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_bank__north_med_tent` | `north_bank` | `north_med_tent` | `road` | 北岸青狼大营至北岸后方医帐 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_lane__north_woodlot` | `north_lane` | `north_woodlot` | `road` | 北营营道至北岸伐木地 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_bank__south_lane` | `south_bank` | `south_lane` | `road` | 南岸赤鸢大营至南营营道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_lane__south_road` | `south_lane` | `south_road` | `road` | 南营营道至南岸号火位 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_road__south_shore` | `south_road` | `south_shore` | `road` | 南岸号火位至南岸临河道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_shore__south_launch` | `south_shore` | `south_launch` | `road` | 南岸临河道至南线下水岸 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_launch__south_shallow` | `south_launch` | `south_shallow` | `road` | 南线下水岸至南线浅水航段 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_bank__south_granary` | `south_bank` | `south_granary` | `road` | 南岸赤鸢大营至南岸营粮库 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_bank__south_timber` | `south_bank` | `south_timber` | `road` | 南岸赤鸢大营至南岸料场 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_bank__south_med_tent` | `south_bank` | `south_med_tent` | `road` | 南岸赤鸢大营至南岸后方医帐 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_lane__south_pasture` | `south_lane` | `south_pasture` | `road` | 南营营道至南营后侧草地 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_shallow__river_islet` | `north_shallow` | `river_islet` | `road` | 北线浅水航段至河心浅洲 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_shallow__ford_crossing` | `north_shallow` | `ford_crossing` | `road` | 北线浅水航段至唯一南北涉渡段 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `ford_crossing__south_shallow` | `ford_crossing` | `south_shallow` | `road` | 唯一南北涉渡段至南线浅水航段 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_shallow__north_boom` | `north_shallow` | `north_boom` | `road` | 北线浅水航段至北线河栅作业位 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_shallow__south_boom` | `south_shallow` | `south_boom` | `road` | 南线浅水航段至南线河栅作业位 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `ford_crossing__central_shallow` | `ford_crossing` | `central_shallow` | `road` | 唯一南北涉渡段至中央浅水汇流位 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_boom__central_shallow` | `north_boom` | `central_shallow` | `road` | 北线河栅作业位至中央浅水汇流位 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `central_shallow__south_boom` | `central_shallow` | `south_boom` | `road` | 中央浅水汇流位至南线河栅作业位 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_landing__north_gate_outer` | `north_landing` | `north_gate_outer` | `road` | 北线东侧登岸位至北门外阵地 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_gate_outer__north_gate` | `north_gate_outer` | `north_gate` | `road` | 北门外阵地至北门门道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_inner__market_street` | `north_inner` | `market_street` | `road` | 北门内巷至城内街市 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `market_street__south_inner` | `market_street` | `south_inner` | `road` | 城内街市至南门内巷 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_landing__south_gate_outer` | `south_landing` | `south_gate_outer` | `road` | 南线东侧登岸位至南门外阵地 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_gate_outer__south_gate` | `south_gate_outer` | `south_gate` | `road` | 南门外阵地至南门门道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_landing__ferry_dock` | `north_landing` | `ferry_dock` | `road` | 北线东侧登岸位至渡口岸头 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `ferry_dock__south_landing` | `ferry_dock` | `south_landing` | `road` | 渡口岸头至南线东侧登岸位 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_inner__watchtower` | `north_inner` | `watchtower` | `road` | 北门内巷至望楼堂口 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `watchtower__granary` | `watchtower` | `granary` | `road` | 望楼堂口至原粮仓院 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `market_street__granary` | `market_street` | `granary` | `road` | 城内街市至原粮仓院 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `granary__warehouse_yard` | `granary` | `warehouse_yard` | `road` | 原粮仓院至仓后院道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `warehouse_yard__guard_barracks` | `warehouse_yard` | `guard_barracks` | `road` | 仓后院道至守卫营房 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `granary__co_manage_office` | `granary` | `co_manage_office` | `road` | 原粮仓院至共管衙署候选址 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `co_manage_office__parley_tent` | `co_manage_office` | `parley_tent` | `road` | 共管衙署候选址至谈判帐空地 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `parley_tent__relief_granary` | `parley_tent` | `relief_granary` | `road` | 谈判帐空地至备荒仓 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `granary__parley_tent` | `granary` | `parley_tent` | `road` | 原粮仓院至谈判帐空地 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `warehouse_yard__relief_granary` | `warehouse_yard` | `relief_granary` | `road` | 仓后院道至备荒仓 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_inner__warehouse_yard` | `south_inner` | `warehouse_yard` | `road` | 南门内巷至仓后院道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_landing__dock_plank` | `south_landing` | `dock_plank` | `road` | 南线东侧登岸位至码头栈桥 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `dock_plank__riverside_market` | `dock_plank` | `riverside_market` | `road` | 码头栈桥至河畔市场 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `riverside_market__burial_path` | `riverside_market` | `burial_path` | `road` | 河畔市场至城外墓道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `burial_path__cemetery` | `burial_path` | `cemetery` | `road` | 城外墓道至城外墓地 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `south_gate_outer__burial_path` | `south_gate_outer` | `burial_path` | `road` | 南门外阵地至城外墓道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `upstream_outer__upstream_reach` | `upstream_outer` | `upstream_reach` | `road` | 上游岸路外缘至上游集结处 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `upstream_reach__upstream_lane` | `upstream_reach` | `upstream_lane` | `road` | 上游集结处至上游北岸小道 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `upstream_lane__north_timber` | `upstream_lane` | `north_timber` | `road` | 上游北岸小道至北岸料场 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `upstream_lane__north_granary` | `upstream_lane` | `north_granary` | `road` | 上游北岸小道至北岸营粮库及护粮哨 | 普通步行或实物运输通道；一次仅跨一条邻接边 | `[]` | `true / true` |
| `north_boom__north_landing` | `north_boom` | `north_landing` | `water` | 北线河栅作业位至北线东侧登岸位 | 北栅未设、已冲破、已拆除或木料已回库时可通；封锁状态禁止穿越，北栅作业位仍可抵达 | `[]` | `true / true` |
| `south_boom__south_landing` | `south_boom` | `south_landing` | `water` | 南线河栅作业位至南线东侧登岸位 | 南栅未设、已冲破、已拆除或木料已回库时可通；封锁状态禁止穿越，南栅作业位仍可抵达 | `[]` | `true / true` |
| `central_shallow__ferry_dock` | `central_shallow` | `ferry_dock` | `water` | 中央浅水汇流位至渡口岸头 | 中央泊岸须北南两栅均不处于封锁；不得用中央泊岸绕过任一未破封栅 | `[]` | `true / true` |
| `north_gate__north_inner` | `north_gate` | `north_inner` | `gate` | 北门门道至北门内巷 | 原守方斥候与工匠持守门许可可通；其他队伍需北门已实际攻破；不允许穿墙旁路 | `[]` | `true / true` |
| `south_gate__south_inner` | `south_gate` | `south_inner` | `gate` | 南门门道至南门内巷 | 原守方斥候与工匠持守门许可可通；其他队伍需南门已实际攻破；不允许穿墙旁路 | `[]` | `true / true` |

```mermaid
flowchart LR
  G_north_bank["北岸青狼大营<br/>north_bank<br/>(-4, -2)"]
  G_north_lane["北营营道<br/>north_lane<br/>(-3, -2)"]
  G_north_road["北岸号火位<br/>north_road<br/>(-2, -2)"]
  G_north_shore["北岸临河道<br/>north_shore<br/>(-2, -1)"]
  G_north_launch["北线下水岸<br/>north_launch<br/>(-1, -1)"]
  G_north_shallow["北线浅水航段<br/>north_shallow<br/>(-1, 0)"]
  G_river_islet["河心浅洲<br/>river_islet<br/>(0, -1)"]
  G_north_boom["北线河栅作业位<br/>north_boom<br/>(0, 0)"]
  G_north_landing["北线东侧登岸位<br/>north_landing<br/>(1, 0)"]
  G_north_gate_outer["北门外阵地<br/>north_gate_outer<br/>(2, 0)"]
  G_north_gate["北门门道<br/>north_gate<br/>(3, 0)"]
  G_north_inner["北门内巷<br/>north_inner<br/>(4, 0)"]
  G_watchtower["望楼堂口<br/>watchtower<br/>(5, 0)"]
  G_market_street["城内街市<br/>market_street<br/>(4, 1)"]
  G_granary["原粮仓院<br/>granary<br/>(5, 1)"]
  G_co_manage_office["共管衙署候选址<br/>co_manage_office<br/>(6, 0)"]
  G_parley_tent["谈判帐空地<br/>parley_tent<br/>(6, 1)"]
  G_warehouse_yard["仓后院道<br/>warehouse_yard<br/>(5, 2)"]
  G_relief_granary["备荒仓<br/>relief_granary<br/>(6, 2)"]
  G_guard_barracks["守卫营房<br/>guard_barracks<br/>(5, 3)"]
  G_south_inner["南门内巷<br/>south_inner<br/>(4, 2)"]
  G_south_gate["南门门道<br/>south_gate<br/>(3, 2)"]
  G_south_gate_outer["南门外阵地<br/>south_gate_outer<br/>(2, 2)"]
  G_south_landing["南线东侧登岸位<br/>south_landing<br/>(1, 2)"]
  G_south_boom["南线河栅作业位<br/>south_boom<br/>(0, 2)"]
  G_south_shallow["南线浅水航段<br/>south_shallow<br/>(-1, 2)"]
  G_south_launch["南线下水岸<br/>south_launch<br/>(-1, 3)"]
  G_south_shore["南岸临河道<br/>south_shore<br/>(-2, 3)"]
  G_south_road["南岸号火位<br/>south_road<br/>(-2, 4)"]
  G_south_lane["南营营道<br/>south_lane<br/>(-3, 4)"]
  G_south_bank["南岸赤鸢大营<br/>south_bank<br/>(-4, 4)"]
  G_ford_crossing["唯一南北涉渡段<br/>ford_crossing<br/>(-1, 1)"]
  G_central_shallow["中央浅水汇流位<br/>central_shallow<br/>(0, 1)"]
  G_ferry_dock["渡口岸头<br/>ferry_dock<br/>(1, 1)"]
  G_dock_plank["码头栈桥<br/>dock_plank<br/>(0, 3)"]
  G_riverside_market["河畔市场<br/>riverside_market<br/>(1, 3)"]
  G_burial_path["城外墓道<br/>burial_path<br/>(2, 3)"]
  G_cemetery["城外墓地<br/>cemetery<br/>(3, 3)"]
  G_north_granary["北岸营粮库及护粮哨<br/>north_granary<br/>(-5, -2)"]
  G_north_timber["北岸料场<br/>north_timber<br/>(-4, -1)"]
  G_north_med_tent["北岸后方医帐<br/>north_med_tent<br/>(-4, -3)"]
  G_south_granary["南岸营粮库<br/>south_granary<br/>(-5, 4)"]
  G_south_timber["南岸料场<br/>south_timber<br/>(-4, 3)"]
  G_south_med_tent["南岸后方医帐<br/>south_med_tent<br/>(-4, 5)"]
  G_upstream_outer["上游岸路外缘<br/>upstream_outer<br/>(-6, 0)"]
  G_upstream_reach["上游集结处<br/>upstream_reach<br/>(-5, 0)"]
  G_upstream_lane["上游北岸小道<br/>upstream_lane<br/>(-5, -1)"]
  G_north_woodlot["北岸伐木地<br/>north_woodlot<br/>(-3, -3)"]
  G_south_pasture["南营后侧草地<br/>south_pasture<br/>(-3, 5)"]
  G_fort_wall["渡堡西墙<br/>fort_wall<br/>(3, 1)"]
  G_fort_backwall["渡堡南侧墙<br/>fort_backwall<br/>(4, 3)"]
  G_deep_river_west["深急河槽东段<br/>deep_river_west<br/>(-2, 1)"]
  G_deep_river_mid["深急河槽中段<br/>deep_river_mid<br/>(-3, 1)"]
  G_deep_river_far["上游深水<br/>deep_river_far<br/>(-4, 1)"]
  G_north_cliff["北岸坡界<br/>north_cliff<br/>(-2, -3)"]
  G_east_wall["渡堡东侧山壁<br/>east_wall<br/>(7, 1)"]
  G_north_bank ---|road| G_north_lane
  G_north_lane ---|road| G_north_road
  G_north_road ---|road| G_north_shore
  G_north_shore ---|road| G_north_launch
  G_north_launch ---|road| G_north_shallow
  G_north_bank ---|road| G_north_granary
  G_north_bank ---|road| G_north_timber
  G_north_bank ---|road| G_north_med_tent
  G_north_lane ---|road| G_north_woodlot
  G_south_bank ---|road| G_south_lane
  G_south_lane ---|road| G_south_road
  G_south_road ---|road| G_south_shore
  G_south_shore ---|road| G_south_launch
  G_south_launch ---|road| G_south_shallow
  G_south_bank ---|road| G_south_granary
  G_south_bank ---|road| G_south_timber
  G_south_bank ---|road| G_south_med_tent
  G_south_lane ---|road| G_south_pasture
  G_north_shallow ---|road| G_river_islet
  G_north_shallow ---|road| G_ford_crossing
  G_ford_crossing ---|road| G_south_shallow
  G_north_shallow ---|road| G_north_boom
  G_south_shallow ---|road| G_south_boom
  G_ford_crossing ---|road| G_central_shallow
  G_north_boom ---|road| G_central_shallow
  G_central_shallow ---|road| G_south_boom
  G_north_landing ---|road| G_north_gate_outer
  G_north_gate_outer ---|road| G_north_gate
  G_north_inner ---|road| G_market_street
  G_market_street ---|road| G_south_inner
  G_south_landing ---|road| G_south_gate_outer
  G_south_gate_outer ---|road| G_south_gate
  G_north_landing ---|road| G_ferry_dock
  G_ferry_dock ---|road| G_south_landing
  G_north_inner ---|road| G_watchtower
  G_watchtower ---|road| G_granary
  G_market_street ---|road| G_granary
  G_granary ---|road| G_warehouse_yard
  G_warehouse_yard ---|road| G_guard_barracks
  G_granary ---|road| G_co_manage_office
  G_co_manage_office ---|road| G_parley_tent
  G_parley_tent ---|road| G_relief_granary
  G_granary ---|road| G_parley_tent
  G_warehouse_yard ---|road| G_relief_granary
  G_south_inner ---|road| G_warehouse_yard
  G_south_landing ---|road| G_dock_plank
  G_dock_plank ---|road| G_riverside_market
  G_riverside_market ---|road| G_burial_path
  G_burial_path ---|road| G_cemetery
  G_south_gate_outer ---|road| G_burial_path
  G_upstream_outer ---|road| G_upstream_reach
  G_upstream_reach ---|road| G_upstream_lane
  G_upstream_lane ---|road| G_north_timber
  G_upstream_lane ---|road| G_north_granary
  G_north_boom ---|water| G_north_landing
  G_south_boom ---|water| G_south_landing
  G_central_shallow ---|water| G_ferry_dock
  G_north_gate ---|gate| G_north_inner
  G_south_gate ---|gate| G_south_inner
```

## Round 2

本轮不新增 Graph；承接 Round 1 全部地块和连接。原有 Item 的门、栅、设施状态约束仍按各连接说明执行。

## Round 3

本轮不新增 Graph；承接 Round 1 全部地块和连接。原有 Item 的门、栅、设施状态约束仍按各连接说明执行。

## Round 4

本轮不新增 Graph；承接 Round 1 全部地块和连接。原有 Item 的门、栅、设施状态约束仍按各连接说明执行。

## Round 5

本轮不新增 Graph；承接 Round 1 全部地块和连接。原有 Item 的门、栅、设施状态约束仍按各连接说明执行。
