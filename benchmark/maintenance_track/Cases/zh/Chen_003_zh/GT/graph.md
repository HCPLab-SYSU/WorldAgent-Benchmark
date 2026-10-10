# Chen_003：Graph 拆解

- Graph 根：`copper_valley_graph`；名称：铜谷地图；说明：铜谷案例的初始空地图；`asset_path`：`null`
- Initial Graph：三个难度均只包含上述 Graph 根，不预置一级区块、二级地块或 Connection

## Round 1

本轮向 `copper_valley` 追加下表所列 Graph fragment；三个难度使用同一份 Round Graph。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `copper_valley` | `copper_valley_graph` | 铜谷 | 铜谷故事发生的一级区块 | `1.7` | `null` | `cell_m1_m1`、`cell_m1_m2`、`cell_m1_m3`、`cell_m1_p1`、`cell_m1_p2`、`cell_m1_p3`、`cell_m1_p4`、`cell_m2_m2`、`cell_m2_p2`、`cell_m2_p3`、`cell_m2_p4`、`cell_m3_m1`、`cell_m3_p0`、`cell_m3_p1`、`cell_m3_p2`、`cell_m3_p3`、`cell_m3_p4`、`cell_m4_p0`、`cell_m4_p1`、`cell_m4_p2`、`cell_m4_p3`、`cell_m4_p4`、`cell_p0_m1`、`cell_p0_m3`、`cell_p0_m4`、`cell_p0_p1`、`cell_p0_p3`、`cell_p0_p4`、`cell_p1_m2`、`cell_p1_m3`、`cell_p1_m4`、`cell_p1_p1`、`cell_p1_p2`、`cell_p1_p3`、`cell_p2_m2`、`cell_p2_m4`、`cell_p2_p0`、`cell_p2_p1`、`cell_p2_p2`、`cell_p3_m1`、`cell_p3_m2`、`cell_p3_m3`、`cell_p3_m4`、`cell_p4_m1`、`cell_p4_m2`、`cell_p4_m3`、`cell_p4_m4`、`clinic`、`north_bank`、`north_bridge`、`north_culvert`、`south_ford`、`town_hall`、`warehouse`、`watchtower` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `cell_m1_m1` | `copper_valley` | 荒地(-1,-1) | 荒地(-1,-1)；ground | `(-1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m1_m2` | `copper_valley` | 荒地(-1,-2) | 荒地(-1,-2)；ground | `(-1, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m1_m3` | `copper_valley` | 荒地(-1,-3) | 荒地(-1,-3)；ground | `(-1, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m1_p1` | `copper_valley` | 堤路(-1,1) | 堤路(-1,1)；road | `(-1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m1_p2` | `copper_valley` | 堤路(-1,2) | 堤路(-1,2)；road | `(-1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m1_p3` | `copper_valley` | 荒地(-1,3) | 荒地(-1,3)；ground | `(-1, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m1_p4` | `copper_valley` | 荒地(-1,4) | 荒地(-1,4)；ground | `(-1, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m2_m2` | `copper_valley` | 荒地(-2,-2) | 荒地(-2,-2)；ground | `(-2, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m2_p2` | `copper_valley` | 堤路(-2,2) | 堤路(-2,2)；road | `(-2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m2_p3` | `copper_valley` | 荒地(-2,3) | 荒地(-2,3)；ground | `(-2, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m2_p4` | `copper_valley` | 荒地(-2,4) | 荒地(-2,4)；ground | `(-2, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_m1` | `copper_valley` | 荒地(-3,-1) | 荒地(-3,-1)；ground | `(-3, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_p0` | `copper_valley` | 荒地(-3,0) | 荒地(-3,0)；ground | `(-3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_p1` | `copper_valley` | 荒地(-3,1) | 荒地(-3,1)；ground | `(-3, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_p2` | `copper_valley` | 堤路(-3,2) | 堤路(-3,2)；road | `(-3, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m3_p3` | `copper_valley` | 荒地(-3,3) | 荒地(-3,3)；ground | `(-3, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_p4` | `copper_valley` | 荒地(-3,4) | 荒地(-3,4)；ground | `(-3, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m4_p0` | `copper_valley` | 荒地(-4,0) | 荒地(-4,0)；ground | `(-4, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m4_p1` | `copper_valley` | 荒地(-4,1) | 荒地(-4,1)；ground | `(-4, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m4_p2` | `copper_valley` | 堤路(-4,2) | 堤路(-4,2)；road | `(-4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m4_p3` | `copper_valley` | 荒地(-4,3) | 荒地(-4,3)；ground | `(-4, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m4_p4` | `copper_valley` | 荒地(-4,4) | 荒地(-4,4)；ground | `(-4, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p0_m1` | `copper_valley` | 北支流(0,-1) | 北支流(0,-1)；river | `(0, -1)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_m3` | `copper_valley` | 北支流(0,-3) | 北支流(0,-3)；river | `(0, -3)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_m4` | `copper_valley` | 北支流(0,-4) | 北支流(0,-4)；river | `(0, -4)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_p1` | `copper_valley` | 北支流(0,1) | 北支流(0,1)；river | `(0, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_p3` | `copper_valley` | 北支流(0,3) | 北支流(0,3)；river | `(0, 3)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_p4` | `copper_valley` | 北支流(0,4) | 北支流(0,4)；river | `(0, 4)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p1_m2` | `copper_valley` | 荒地(1,-2) | 荒地(1,-2)；ground | `(1, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p1_m3` | `copper_valley` | 荒地(1,-3) | 荒地(1,-3)；ground | `(1, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p1_m4` | `copper_valley` | 荒地(1,-4) | 荒地(1,-4)；ground | `(1, -4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p1_p1` | `copper_valley` | 荒地(1,1) | 荒地(1,1)；ground | `(1, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p1_p2` | `copper_valley` | 堤路(1,2) | 堤路(1,2)；road | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p1_p3` | `copper_valley` | 荒地(1,3) | 荒地(1,3)；ground | `(1, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p2_m2` | `copper_valley` | 荒地(2,-2) | 荒地(2,-2)；ground | `(2, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p2_m4` | `copper_valley` | 荒地(2,-4) | 荒地(2,-4)；ground | `(2, -4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p2_p0` | `copper_valley` | 堤路(2,0) | 堤路(2,0)；road | `(2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p2_p1` | `copper_valley` | 堤路(2,1) | 堤路(2,1)；road | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p2_p2` | `copper_valley` | 荒地(2,2) | 荒地(2,2)；ground | `(2, 2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p3_m1` | `copper_valley` | 堤路(3,-1) | 堤路(3,-1)；road | `(3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p3_m2` | `copper_valley` | 荒地(3,-2) | 荒地(3,-2)；ground | `(3, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p3_m3` | `copper_valley` | 荒地(3,-3) | 荒地(3,-3)；ground | `(3, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p3_m4` | `copper_valley` | 荒地(3,-4) | 荒地(3,-4)；ground | `(3, -4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p4_m1` | `copper_valley` | 荒地(4,-1) | 荒地(4,-1)；ground | `(4, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p4_m2` | `copper_valley` | 堤路(4,-2) | 堤路(4,-2)；road | `(4, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p4_m3` | `copper_valley` | 荒地(4,-3) | 荒地(4,-3)；ground | `(4, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p4_m4` | `copper_valley` | 荒地(4,-4) | 荒地(4,-4)；ground | `(4, -4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `clinic` | `copper_valley` | 诊所 | 诊所；road | `(-2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/clinic.json` |
| `north_bank` | `copper_valley` | 北岸 | 北岸；road | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `north_bridge` | `copper_valley` | 北桥 | 北桥；river | `(0, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Chen/river.json` |
| `north_culvert` | `copper_valley` | 北侧涵洞 | 北侧涵洞；river | `(0, -2)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `south_ford` | `copper_valley` | 旧堤浅滩 | 旧堤浅滩；road | `(0, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `town_hall` | `copper_valley` | 镇公所 | 镇公所；ground | `(-2, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/hall.json` |
| `warehouse` | `copper_valley` | 药品仓库 | 药品仓库；road | `(2, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/warehouse.json` |
| `watchtower` | `copper_valley` | 瞭望塔 | 瞭望塔；ground | `(2, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/tower.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `cell_m1_m1__cell_m1_m2` | `cell_m1_m1` | `cell_m1_m2` | `road` | 荒地(-1,-1)至荒地(-1,-2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_m1__town_hall` | `cell_m1_m1` | `town_hall` | `road` | 荒地(-1,-1)至镇公所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_m2__cell_m1_m3` | `cell_m1_m2` | `cell_m1_m3` | `road` | 荒地(-1,-2)至荒地(-1,-3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_m2__cell_m2_m2` | `cell_m1_m2` | `cell_m2_m2` | `road` | 荒地(-1,-2)至荒地(-2,-2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_m2__town_hall` | `cell_m1_m2` | `town_hall` | `road` | 荒地(-1,-2)至镇公所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_m3__cell_m2_m2` | `cell_m1_m3` | `cell_m2_m2` | `road` | 荒地(-1,-3)至荒地(-2,-2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p1__cell_m1_p2` | `cell_m1_p1` | `cell_m1_p2` | `road` | 堤路(-1,1)至堤路(-1,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p1__cell_m2_p2` | `cell_m1_p1` | `cell_m2_p2` | `road` | 堤路(-1,1)至堤路(-2,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p1__clinic` | `cell_m1_p1` | `clinic` | `road` | 堤路(-1,1)至诊所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p1__north_bridge` | `cell_m1_p1` | `north_bridge` | `road` | 堤路(-1,1)至北桥 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p2__cell_m1_p3` | `cell_m1_p2` | `cell_m1_p3` | `road` | 堤路(-1,2)至荒地(-1,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p2__cell_m2_p2` | `cell_m1_p2` | `cell_m2_p2` | `road` | 堤路(-1,2)至堤路(-2,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p2__cell_m2_p3` | `cell_m1_p2` | `cell_m2_p3` | `road` | 堤路(-1,2)至荒地(-2,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p2__south_ford` | `cell_m1_p2` | `south_ford` | `road` | 堤路(-1,2)至旧堤浅滩 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p3__cell_m1_p4` | `cell_m1_p3` | `cell_m1_p4` | `road` | 荒地(-1,3)至荒地(-1,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p3__cell_m2_p3` | `cell_m1_p3` | `cell_m2_p3` | `road` | 荒地(-1,3)至荒地(-2,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p3__cell_m2_p4` | `cell_m1_p3` | `cell_m2_p4` | `road` | 荒地(-1,3)至荒地(-2,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p3__south_ford` | `cell_m1_p3` | `south_ford` | `road` | 荒地(-1,3)至旧堤浅滩 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p4__cell_m2_p4` | `cell_m1_p4` | `cell_m2_p4` | `road` | 荒地(-1,4)至荒地(-2,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_m2__cell_m3_m1` | `cell_m2_m2` | `cell_m3_m1` | `road` | 荒地(-2,-2)至荒地(-3,-1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_m2__town_hall` | `cell_m2_m2` | `town_hall` | `road` | 荒地(-2,-2)至镇公所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_p2__cell_m2_p3` | `cell_m2_p2` | `cell_m2_p3` | `road` | 堤路(-2,2)至荒地(-2,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_p2__cell_m3_p2` | `cell_m2_p2` | `cell_m3_p2` | `road` | 堤路(-2,2)至堤路(-3,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_p2__cell_m3_p3` | `cell_m2_p2` | `cell_m3_p3` | `road` | 堤路(-2,2)至荒地(-3,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_p2__clinic` | `cell_m2_p2` | `clinic` | `road` | 堤路(-2,2)至诊所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_p3__cell_m2_p4` | `cell_m2_p3` | `cell_m2_p4` | `road` | 荒地(-2,3)至荒地(-2,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_p3__cell_m3_p3` | `cell_m2_p3` | `cell_m3_p3` | `road` | 荒地(-2,3)至荒地(-3,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_p3__cell_m3_p4` | `cell_m2_p3` | `cell_m3_p4` | `road` | 荒地(-2,3)至荒地(-3,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m2_p4__cell_m3_p4` | `cell_m2_p4` | `cell_m3_p4` | `road` | 荒地(-2,4)至荒地(-3,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_m1__cell_m3_p0` | `cell_m3_m1` | `cell_m3_p0` | `road` | 荒地(-3,-1)至荒地(-3,0) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_m1__cell_m4_p0` | `cell_m3_m1` | `cell_m4_p0` | `road` | 荒地(-3,-1)至荒地(-4,0) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_m1__town_hall` | `cell_m3_m1` | `town_hall` | `road` | 荒地(-3,-1)至镇公所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p0__cell_m3_p1` | `cell_m3_p0` | `cell_m3_p1` | `road` | 荒地(-3,0)至荒地(-3,1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p0__cell_m4_p0` | `cell_m3_p0` | `cell_m4_p0` | `road` | 荒地(-3,0)至荒地(-4,0) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p0__cell_m4_p1` | `cell_m3_p0` | `cell_m4_p1` | `road` | 荒地(-3,0)至荒地(-4,1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p0__town_hall` | `cell_m3_p0` | `town_hall` | `road` | 荒地(-3,0)至镇公所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p1__cell_m3_p2` | `cell_m3_p1` | `cell_m3_p2` | `road` | 荒地(-3,1)至堤路(-3,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p1__cell_m4_p1` | `cell_m3_p1` | `cell_m4_p1` | `road` | 荒地(-3,1)至荒地(-4,1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p1__cell_m4_p2` | `cell_m3_p1` | `cell_m4_p2` | `road` | 荒地(-3,1)至堤路(-4,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p1__clinic` | `cell_m3_p1` | `clinic` | `road` | 荒地(-3,1)至诊所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p2__cell_m3_p3` | `cell_m3_p2` | `cell_m3_p3` | `road` | 堤路(-3,2)至荒地(-3,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p2__cell_m4_p2` | `cell_m3_p2` | `cell_m4_p2` | `road` | 堤路(-3,2)至堤路(-4,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p2__cell_m4_p3` | `cell_m3_p2` | `cell_m4_p3` | `road` | 堤路(-3,2)至荒地(-4,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p2__clinic` | `cell_m3_p2` | `clinic` | `road` | 堤路(-3,2)至诊所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p3__cell_m3_p4` | `cell_m3_p3` | `cell_m3_p4` | `road` | 荒地(-3,3)至荒地(-3,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p3__cell_m4_p3` | `cell_m3_p3` | `cell_m4_p3` | `road` | 荒地(-3,3)至荒地(-4,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p3__cell_m4_p4` | `cell_m3_p3` | `cell_m4_p4` | `road` | 荒地(-3,3)至荒地(-4,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p4__cell_m4_p4` | `cell_m3_p4` | `cell_m4_p4` | `road` | 荒地(-3,4)至荒地(-4,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m4_p0__cell_m4_p1` | `cell_m4_p0` | `cell_m4_p1` | `road` | 荒地(-4,0)至荒地(-4,1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m4_p1__cell_m4_p2` | `cell_m4_p1` | `cell_m4_p2` | `road` | 荒地(-4,1)至堤路(-4,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m4_p2__cell_m4_p3` | `cell_m4_p2` | `cell_m4_p3` | `road` | 堤路(-4,2)至荒地(-4,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m4_p3__cell_m4_p4` | `cell_m4_p3` | `cell_m4_p4` | `road` | 荒地(-4,3)至荒地(-4,4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_m2__cell_p1_m3` | `cell_p1_m2` | `cell_p1_m3` | `road` | 荒地(1,-2)至荒地(1,-3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_m2__cell_p2_m2` | `cell_p1_m2` | `cell_p2_m2` | `road` | 荒地(1,-2)至荒地(2,-2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_m2__watchtower` | `cell_p1_m2` | `watchtower` | `road` | 荒地(1,-2)至瞭望塔 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_m3__cell_p1_m4` | `cell_p1_m3` | `cell_p1_m4` | `road` | 荒地(1,-3)至荒地(1,-4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_m3__cell_p2_m4` | `cell_p1_m3` | `cell_p2_m4` | `road` | 荒地(1,-3)至荒地(2,-4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_m3__watchtower` | `cell_p1_m3` | `watchtower` | `road` | 荒地(1,-3)至瞭望塔 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_m4__cell_p2_m4` | `cell_p1_m4` | `cell_p2_m4` | `road` | 荒地(1,-4)至荒地(2,-4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p1__cell_p1_p2` | `cell_p1_p1` | `cell_p1_p2` | `road` | 荒地(1,1)至堤路(1,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p1__cell_p2_p0` | `cell_p1_p1` | `cell_p2_p0` | `road` | 荒地(1,1)至堤路(2,0) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p1__cell_p2_p1` | `cell_p1_p1` | `cell_p2_p1` | `road` | 荒地(1,1)至堤路(2,1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p1__north_bank` | `cell_p1_p1` | `north_bank` | `road` | 荒地(1,1)至北岸 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p1__south_ford` | `cell_p1_p1` | `south_ford` | `road` | 荒地(1,1)至旧堤浅滩 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p2__cell_p1_p3` | `cell_p1_p2` | `cell_p1_p3` | `road` | 堤路(1,2)至荒地(1,3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p2__cell_p2_p1` | `cell_p1_p2` | `cell_p2_p1` | `road` | 堤路(1,2)至堤路(2,1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p2__cell_p2_p2` | `cell_p1_p2` | `cell_p2_p2` | `road` | 堤路(1,2)至荒地(2,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p2__south_ford` | `cell_p1_p2` | `south_ford` | `road` | 堤路(1,2)至旧堤浅滩 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_p3__cell_p2_p2` | `cell_p1_p3` | `cell_p2_p2` | `road` | 荒地(1,3)至荒地(2,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_m2__cell_p3_m2` | `cell_p2_m2` | `cell_p3_m2` | `road` | 荒地(2,-2)至荒地(3,-2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_m2__cell_p3_m3` | `cell_p2_m2` | `cell_p3_m3` | `road` | 荒地(2,-2)至荒地(3,-3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_m2__warehouse` | `cell_p2_m2` | `warehouse` | `road` | 荒地(2,-2)至药品仓库 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_m2__watchtower` | `cell_p2_m2` | `watchtower` | `road` | 荒地(2,-2)至瞭望塔 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_m4__cell_p3_m4` | `cell_p2_m4` | `cell_p3_m4` | `road` | 荒地(2,-4)至荒地(3,-4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_m4__watchtower` | `cell_p2_m4` | `watchtower` | `road` | 荒地(2,-4)至瞭望塔 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_p0__cell_p2_p1` | `cell_p2_p0` | `cell_p2_p1` | `road` | 堤路(2,0)至堤路(2,1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_p0__cell_p3_m1` | `cell_p2_p0` | `cell_p3_m1` | `road` | 堤路(2,0)至堤路(3,-1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_p0__north_bank` | `cell_p2_p0` | `north_bank` | `road` | 堤路(2,0)至北岸 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_p0__warehouse` | `cell_p2_p0` | `warehouse` | `road` | 堤路(2,0)至药品仓库 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_p1__cell_p2_p2` | `cell_p2_p1` | `cell_p2_p2` | `road` | 堤路(2,1)至荒地(2,2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m1__cell_p3_m2` | `cell_p3_m1` | `cell_p3_m2` | `road` | 堤路(3,-1)至荒地(3,-2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m1__cell_p4_m1` | `cell_p3_m1` | `cell_p4_m1` | `road` | 堤路(3,-1)至荒地(4,-1) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m1__cell_p4_m2` | `cell_p3_m1` | `cell_p4_m2` | `road` | 堤路(3,-1)至堤路(4,-2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m1__warehouse` | `cell_p3_m1` | `warehouse` | `road` | 堤路(3,-1)至药品仓库 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m2__cell_p3_m3` | `cell_p3_m2` | `cell_p3_m3` | `road` | 荒地(3,-2)至荒地(3,-3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m2__cell_p4_m2` | `cell_p3_m2` | `cell_p4_m2` | `road` | 荒地(3,-2)至堤路(4,-2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m2__cell_p4_m3` | `cell_p3_m2` | `cell_p4_m3` | `road` | 荒地(3,-2)至荒地(4,-3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m2__warehouse` | `cell_p3_m2` | `warehouse` | `road` | 荒地(3,-2)至药品仓库 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m3__cell_p3_m4` | `cell_p3_m3` | `cell_p3_m4` | `road` | 荒地(3,-3)至荒地(3,-4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m3__cell_p4_m3` | `cell_p3_m3` | `cell_p4_m3` | `road` | 荒地(3,-3)至荒地(4,-3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m3__cell_p4_m4` | `cell_p3_m3` | `cell_p4_m4` | `road` | 荒地(3,-3)至荒地(4,-4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m3__watchtower` | `cell_p3_m3` | `watchtower` | `road` | 荒地(3,-3)至瞭望塔 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m4__cell_p4_m4` | `cell_p3_m4` | `cell_p4_m4` | `road` | 荒地(3,-4)至荒地(4,-4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m4__watchtower` | `cell_p3_m4` | `watchtower` | `road` | 荒地(3,-4)至瞭望塔 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p4_m1__cell_p4_m2` | `cell_p4_m1` | `cell_p4_m2` | `road` | 荒地(4,-1)至堤路(4,-2) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p4_m2__cell_p4_m3` | `cell_p4_m2` | `cell_p4_m3` | `road` | 堤路(4,-2)至荒地(4,-3) | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p4_m3__cell_p4_m4` | `cell_p4_m3` | `cell_p4_m4` | `road` | 荒地(4,-3)至荒地(4,-4) | 相邻地块之间的道路 | `[]` | `true / true` |
| `north_bank__north_bridge` | `north_bank` | `north_bridge` | `road` | 北岸至北桥 | 相邻地块之间的道路 | `[]` | `true / true` |
| `north_bank__warehouse` | `north_bank` | `warehouse` | `road` | 北岸至药品仓库 | 相邻地块之间的道路 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph copper_valley ["一级区块：铜谷"]
    G_cell_m1_m1{{"荒地(-1,-1)<br/>cell_m1_m1<br/>(-1, -1)"}}
    G_cell_m1_m2{{"荒地(-1,-2)<br/>cell_m1_m2<br/>(-1, -2)"}}
    G_cell_m1_m3{{"荒地(-1,-3)<br/>cell_m1_m3<br/>(-1, -3)"}}
    G_cell_m1_p1{{"堤路(-1,1)<br/>cell_m1_p1<br/>(-1, 1)"}}
    G_cell_m1_p2{{"堤路(-1,2)<br/>cell_m1_p2<br/>(-1, 2)"}}
    G_cell_m1_p3{{"荒地(-1,3)<br/>cell_m1_p3<br/>(-1, 3)"}}
    G_cell_m1_p4{{"荒地(-1,4)<br/>cell_m1_p4<br/>(-1, 4)"}}
    G_cell_m2_m2{{"荒地(-2,-2)<br/>cell_m2_m2<br/>(-2, -2)"}}
    G_cell_m2_p2{{"堤路(-2,2)<br/>cell_m2_p2<br/>(-2, 2)"}}
    G_cell_m2_p3{{"荒地(-2,3)<br/>cell_m2_p3<br/>(-2, 3)"}}
    G_cell_m2_p4{{"荒地(-2,4)<br/>cell_m2_p4<br/>(-2, 4)"}}
    G_cell_m3_m1{{"荒地(-3,-1)<br/>cell_m3_m1<br/>(-3, -1)"}}
    G_cell_m3_p0{{"荒地(-3,0)<br/>cell_m3_p0<br/>(-3, 0)"}}
    G_cell_m3_p1{{"荒地(-3,1)<br/>cell_m3_p1<br/>(-3, 1)"}}
    G_cell_m3_p2{{"堤路(-3,2)<br/>cell_m3_p2<br/>(-3, 2)"}}
    G_cell_m3_p3{{"荒地(-3,3)<br/>cell_m3_p3<br/>(-3, 3)"}}
    G_cell_m3_p4{{"荒地(-3,4)<br/>cell_m3_p4<br/>(-3, 4)"}}
    G_cell_m4_p0{{"荒地(-4,0)<br/>cell_m4_p0<br/>(-4, 0)"}}
    G_cell_m4_p1{{"荒地(-4,1)<br/>cell_m4_p1<br/>(-4, 1)"}}
    G_cell_m4_p2{{"堤路(-4,2)<br/>cell_m4_p2<br/>(-4, 2)"}}
    G_cell_m4_p3{{"荒地(-4,3)<br/>cell_m4_p3<br/>(-4, 3)"}}
    G_cell_m4_p4{{"荒地(-4,4)<br/>cell_m4_p4<br/>(-4, 4)"}}
    G_cell_p0_m1{{"北支流(0,-1)<br/>cell_p0_m1<br/>(0, -1)"}}
    G_cell_p0_m3{{"北支流(0,-3)<br/>cell_p0_m3<br/>(0, -3)"}}
    G_cell_p0_m4{{"北支流(0,-4)<br/>cell_p0_m4<br/>(0, -4)"}}
    G_cell_p0_p1{{"北支流(0,1)<br/>cell_p0_p1<br/>(0, 1)"}}
    G_cell_p0_p3{{"北支流(0,3)<br/>cell_p0_p3<br/>(0, 3)"}}
    G_cell_p0_p4{{"北支流(0,4)<br/>cell_p0_p4<br/>(0, 4)"}}
    G_cell_p1_m2{{"荒地(1,-2)<br/>cell_p1_m2<br/>(1, -2)"}}
    G_cell_p1_m3{{"荒地(1,-3)<br/>cell_p1_m3<br/>(1, -3)"}}
    G_cell_p1_m4{{"荒地(1,-4)<br/>cell_p1_m4<br/>(1, -4)"}}
    G_cell_p1_p1{{"荒地(1,1)<br/>cell_p1_p1<br/>(1, 1)"}}
    G_cell_p1_p2{{"堤路(1,2)<br/>cell_p1_p2<br/>(1, 2)"}}
    G_cell_p1_p3{{"荒地(1,3)<br/>cell_p1_p3<br/>(1, 3)"}}
    G_cell_p2_m2{{"荒地(2,-2)<br/>cell_p2_m2<br/>(2, -2)"}}
    G_cell_p2_m4{{"荒地(2,-4)<br/>cell_p2_m4<br/>(2, -4)"}}
    G_cell_p2_p0{{"堤路(2,0)<br/>cell_p2_p0<br/>(2, 0)"}}
    G_cell_p2_p1{{"堤路(2,1)<br/>cell_p2_p1<br/>(2, 1)"}}
    G_cell_p2_p2{{"荒地(2,2)<br/>cell_p2_p2<br/>(2, 2)"}}
    G_cell_p3_m1{{"堤路(3,-1)<br/>cell_p3_m1<br/>(3, -1)"}}
    G_cell_p3_m2{{"荒地(3,-2)<br/>cell_p3_m2<br/>(3, -2)"}}
    G_cell_p3_m3{{"荒地(3,-3)<br/>cell_p3_m3<br/>(3, -3)"}}
    G_cell_p3_m4{{"荒地(3,-4)<br/>cell_p3_m4<br/>(3, -4)"}}
    G_cell_p4_m1{{"荒地(4,-1)<br/>cell_p4_m1<br/>(4, -1)"}}
    G_cell_p4_m2{{"堤路(4,-2)<br/>cell_p4_m2<br/>(4, -2)"}}
    G_cell_p4_m3{{"荒地(4,-3)<br/>cell_p4_m3<br/>(4, -3)"}}
    G_cell_p4_m4{{"荒地(4,-4)<br/>cell_p4_m4<br/>(4, -4)"}}
    G_clinic{{"诊所<br/>clinic<br/>(-2, 1)"}}
    G_north_bank{{"北岸<br/>north_bank<br/>(1, 0)"}}
    G_north_bridge{{"北桥<br/>north_bridge<br/>(0, 0)"}}
    G_north_culvert{{"北侧涵洞<br/>north_culvert<br/>(0, -2)"}}
    G_south_ford{{"旧堤浅滩<br/>south_ford<br/>(0, 2)"}}
    G_town_hall{{"镇公所<br/>town_hall<br/>(-2, -1)"}}
    G_warehouse{{"药品仓库<br/>warehouse<br/>(2, -1)"}}
    G_watchtower{{"瞭望塔<br/>watchtower<br/>(2, -3)"}}
  end
  G_cell_m1_m1 ---|road| G_cell_m1_m2
  G_cell_m1_m1 ---|road| G_town_hall
  G_cell_m1_m2 ---|road| G_cell_m1_m3
  G_cell_m1_m2 ---|road| G_cell_m2_m2
  G_cell_m1_m2 ---|road| G_town_hall
  G_cell_m1_m3 ---|road| G_cell_m2_m2
  G_cell_m1_p1 ---|road| G_cell_m1_p2
  G_cell_m1_p1 ---|road| G_cell_m2_p2
  G_cell_m1_p1 ---|road| G_clinic
  G_cell_m1_p1 ---|road| G_north_bridge
  G_cell_m1_p2 ---|road| G_cell_m1_p3
  G_cell_m1_p2 ---|road| G_cell_m2_p2
  G_cell_m1_p2 ---|road| G_cell_m2_p3
  G_cell_m1_p2 ---|road| G_south_ford
  G_cell_m1_p3 ---|road| G_cell_m1_p4
  G_cell_m1_p3 ---|road| G_cell_m2_p3
  G_cell_m1_p3 ---|road| G_cell_m2_p4
  G_cell_m1_p3 ---|road| G_south_ford
  G_cell_m1_p4 ---|road| G_cell_m2_p4
  G_cell_m2_m2 ---|road| G_cell_m3_m1
  G_cell_m2_m2 ---|road| G_town_hall
  G_cell_m2_p2 ---|road| G_cell_m2_p3
  G_cell_m2_p2 ---|road| G_cell_m3_p2
  G_cell_m2_p2 ---|road| G_cell_m3_p3
  G_cell_m2_p2 ---|road| G_clinic
  G_cell_m2_p3 ---|road| G_cell_m2_p4
  G_cell_m2_p3 ---|road| G_cell_m3_p3
  G_cell_m2_p3 ---|road| G_cell_m3_p4
  G_cell_m2_p4 ---|road| G_cell_m3_p4
  G_cell_m3_m1 ---|road| G_cell_m3_p0
  G_cell_m3_m1 ---|road| G_cell_m4_p0
  G_cell_m3_m1 ---|road| G_town_hall
  G_cell_m3_p0 ---|road| G_cell_m3_p1
  G_cell_m3_p0 ---|road| G_cell_m4_p0
  G_cell_m3_p0 ---|road| G_cell_m4_p1
  G_cell_m3_p0 ---|road| G_town_hall
  G_cell_m3_p1 ---|road| G_cell_m3_p2
  G_cell_m3_p1 ---|road| G_cell_m4_p1
  G_cell_m3_p1 ---|road| G_cell_m4_p2
  G_cell_m3_p1 ---|road| G_clinic
  G_cell_m3_p2 ---|road| G_cell_m3_p3
  G_cell_m3_p2 ---|road| G_cell_m4_p2
  G_cell_m3_p2 ---|road| G_cell_m4_p3
  G_cell_m3_p2 ---|road| G_clinic
  G_cell_m3_p3 ---|road| G_cell_m3_p4
  G_cell_m3_p3 ---|road| G_cell_m4_p3
  G_cell_m3_p3 ---|road| G_cell_m4_p4
  G_cell_m3_p4 ---|road| G_cell_m4_p4
  G_cell_m4_p0 ---|road| G_cell_m4_p1
  G_cell_m4_p1 ---|road| G_cell_m4_p2
  G_cell_m4_p2 ---|road| G_cell_m4_p3
  G_cell_m4_p3 ---|road| G_cell_m4_p4
  G_cell_p1_m2 ---|road| G_cell_p1_m3
  G_cell_p1_m2 ---|road| G_cell_p2_m2
  G_cell_p1_m2 ---|road| G_watchtower
  G_cell_p1_m3 ---|road| G_cell_p1_m4
  G_cell_p1_m3 ---|road| G_cell_p2_m4
  G_cell_p1_m3 ---|road| G_watchtower
  G_cell_p1_m4 ---|road| G_cell_p2_m4
  G_cell_p1_p1 ---|road| G_cell_p1_p2
  G_cell_p1_p1 ---|road| G_cell_p2_p0
  G_cell_p1_p1 ---|road| G_cell_p2_p1
  G_cell_p1_p1 ---|road| G_north_bank
  G_cell_p1_p1 ---|road| G_south_ford
  G_cell_p1_p2 ---|road| G_cell_p1_p3
  G_cell_p1_p2 ---|road| G_cell_p2_p1
  G_cell_p1_p2 ---|road| G_cell_p2_p2
  G_cell_p1_p2 ---|road| G_south_ford
  G_cell_p1_p3 ---|road| G_cell_p2_p2
  G_cell_p2_m2 ---|road| G_cell_p3_m2
  G_cell_p2_m2 ---|road| G_cell_p3_m3
  G_cell_p2_m2 ---|road| G_warehouse
  G_cell_p2_m2 ---|road| G_watchtower
  G_cell_p2_m4 ---|road| G_cell_p3_m4
  G_cell_p2_m4 ---|road| G_watchtower
  G_cell_p2_p0 ---|road| G_cell_p2_p1
  G_cell_p2_p0 ---|road| G_cell_p3_m1
  G_cell_p2_p0 ---|road| G_north_bank
  G_cell_p2_p0 ---|road| G_warehouse
  G_cell_p2_p1 ---|road| G_cell_p2_p2
  G_cell_p3_m1 ---|road| G_cell_p3_m2
  G_cell_p3_m1 ---|road| G_cell_p4_m1
  G_cell_p3_m1 ---|road| G_cell_p4_m2
  G_cell_p3_m1 ---|road| G_warehouse
  G_cell_p3_m2 ---|road| G_cell_p3_m3
  G_cell_p3_m2 ---|road| G_cell_p4_m2
  G_cell_p3_m2 ---|road| G_cell_p4_m3
  G_cell_p3_m2 ---|road| G_warehouse
  G_cell_p3_m3 ---|road| G_cell_p3_m4
  G_cell_p3_m3 ---|road| G_cell_p4_m3
  G_cell_p3_m3 ---|road| G_cell_p4_m4
  G_cell_p3_m3 ---|road| G_watchtower
  G_cell_p3_m4 ---|road| G_cell_p4_m4
  G_cell_p3_m4 ---|road| G_watchtower
  G_cell_p4_m1 ---|road| G_cell_p4_m2
  G_cell_p4_m2 ---|road| G_cell_p4_m3
  G_cell_p4_m3 ---|road| G_cell_p4_m4
  G_north_bank ---|road| G_north_bridge
  G_north_bank ---|road| G_warehouse
```

## Round 2

本轮向 `copper_valley` 追加下表所列 Graph fragment；三个难度使用同一份 Round Graph。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `copper_valley` | `copper_valley_graph` | 铜谷 | 铜谷故事发生的一级区块 | `1.7` | `null` | `laboratory`、`market`、`waterworks` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `laboratory` | `copper_valley` | 检验室 | 铜谷中的检验室 | `(3, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/hall.json` |
| `market` | `copper_valley` | 集市 | 铜谷中的集市 | `(4, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `waterworks` | `copper_valley` | 净水站 | 铜谷中的净水站 | `(3, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `cell_p2_p0__waterworks` | `cell_p2_p0` | `waterworks` | `road` | 堤路(2,0)至净水站 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_p1__laboratory` | `cell_p2_p1` | `laboratory` | `road` | 堤路(2,1)至检验室 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_p1__waterworks` | `cell_p2_p1` | `waterworks` | `road` | 堤路(2,1)至净水站 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_p2__laboratory` | `cell_p2_p2` | `laboratory` | `road` | 荒地(2,2)至检验室 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p3_m1__waterworks` | `cell_p3_m1` | `waterworks` | `road` | 堤路(3,-1)至净水站 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p4_m1__market` | `cell_p4_m1` | `market` | `road` | 荒地(4,-1)至集市 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p4_m1__waterworks` | `cell_p4_m1` | `waterworks` | `road` | 荒地(4,-1)至净水站 | 相邻地块之间的道路 | `[]` | `true / true` |
| `laboratory__market` | `laboratory` | `market` | `road` | 检验室至集市 | 相邻地块之间的道路 | `[]` | `true / true` |
| `laboratory__waterworks` | `laboratory` | `waterworks` | `road` | 检验室至净水站 | 相邻地块之间的道路 | `[]` | `true / true` |
| `market__waterworks` | `market` | `waterworks` | `road` | 集市至净水站 | 相邻地块之间的道路 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph copper_valley ["一级区块：铜谷"]
    G_cell_p2_p0{{"堤路(2,0)（既有）<br/>cell_p2_p0<br/>(2, 0)"}}
    G_cell_p2_p1{{"堤路(2,1)（既有）<br/>cell_p2_p1<br/>(2, 1)"}}
    G_cell_p2_p2{{"荒地(2,2)（既有）<br/>cell_p2_p2<br/>(2, 2)"}}
    G_cell_p3_m1{{"堤路(3,-1)（既有）<br/>cell_p3_m1<br/>(3, -1)"}}
    G_cell_p4_m1{{"荒地(4,-1)（既有）<br/>cell_p4_m1<br/>(4, -1)"}}
    G_laboratory{{"检验室<br/>laboratory<br/>(3, 1)"}}
    G_market{{"集市<br/>market<br/>(4, 0)"}}
    G_waterworks{{"净水站<br/>waterworks<br/>(3, 0)"}}
  end
  G_cell_p2_p0 ---|road| G_waterworks
  G_cell_p2_p1 ---|road| G_laboratory
  G_cell_p2_p1 ---|road| G_waterworks
  G_cell_p2_p2 ---|road| G_laboratory
  G_cell_p3_m1 ---|road| G_waterworks
  G_cell_p4_m1 ---|road| G_market
  G_cell_p4_m1 ---|road| G_waterworks
  G_laboratory ---|road| G_market
  G_laboratory ---|road| G_waterworks
  G_market ---|road| G_waterworks
```

## Round 3

本轮向 `copper_valley` 追加下表所列 Graph fragment；三个难度使用同一份 Round Graph。

| 一级区块 ID | Graph 根 ID | 名称 | 说明 | `cell_size` | `asset_path` | 本轮新增二级地块 |
| --- | --- | --- | --- | --- | --- | --- |
| `copper_valley` | `copper_valley_graph` | 铜谷 | 铜谷故事发生的一级区块 | `1.7` | `null` | `east_abutment`、`emergency_yard`、`west_abutment` |

| 二级地块 ID | 所属一级区块 | 名称 | 说明 | 轴坐标 `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `east_abutment` | `copper_valley` | 东桥台 | 铜谷中的东桥台 | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `emergency_yard` | `copper_valley` | 应急场 | 铜谷中的应急场 | `(-2, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/hall.json` |
| `west_abutment` | `copper_valley` | 西桥台 | 铜谷中的西桥台 | `(-1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | 名称 | 说明 | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `cell_m1_m1__emergency_yard` | `cell_m1_m1` | `emergency_yard` | `road` | 荒地(-1,-1)至应急场 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_m1__west_abutment` | `cell_m1_m1` | `west_abutment` | `road` | 荒地(-1,-1)至西桥台 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m1_p1__west_abutment` | `cell_m1_p1` | `west_abutment` | `road` | 堤路(-1,1)至西桥台 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p0__emergency_yard` | `cell_m3_p0` | `emergency_yard` | `road` | 荒地(-3,0)至应急场 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_m3_p1__emergency_yard` | `cell_m3_p1` | `emergency_yard` | `road` | 荒地(-3,1)至应急场 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p1_m2__east_abutment` | `cell_p1_m2` | `east_abutment` | `road` | 荒地(1,-2)至东桥台 | 相邻地块之间的道路 | `[]` | `true / true` |
| `cell_p2_m2__east_abutment` | `cell_p2_m2` | `east_abutment` | `road` | 荒地(2,-2)至东桥台 | 相邻地块之间的道路 | `[]` | `true / true` |
| `clinic__emergency_yard` | `clinic` | `emergency_yard` | `road` | 诊所至应急场 | 相邻地块之间的道路 | `[]` | `true / true` |
| `clinic__west_abutment` | `clinic` | `west_abutment` | `road` | 诊所至西桥台 | 相邻地块之间的道路 | `[]` | `true / true` |
| `east_abutment__north_bank` | `east_abutment` | `north_bank` | `road` | 东桥台至北岸 | 相邻地块之间的道路 | `[]` | `true / true` |
| `east_abutment__north_bridge` | `east_abutment` | `north_bridge` | `road` | 东桥台至北桥 | 相邻地块之间的道路 | `[]` | `true / true` |
| `east_abutment__warehouse` | `east_abutment` | `warehouse` | `road` | 东桥台至药品仓库 | 相邻地块之间的道路 | `[]` | `true / true` |
| `emergency_yard__town_hall` | `emergency_yard` | `town_hall` | `road` | 应急场至镇公所 | 相邻地块之间的道路 | `[]` | `true / true` |
| `emergency_yard__west_abutment` | `emergency_yard` | `west_abutment` | `road` | 应急场至西桥台 | 相邻地块之间的道路 | `[]` | `true / true` |
| `north_bridge__west_abutment` | `north_bridge` | `west_abutment` | `road` | 北桥至西桥台 | 相邻地块之间的道路 | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph copper_valley ["一级区块：铜谷"]
    G_cell_m1_m1{{"荒地(-1,-1)（既有）<br/>cell_m1_m1<br/>(-1, -1)"}}
    G_cell_m1_p1{{"堤路(-1,1)（既有）<br/>cell_m1_p1<br/>(-1, 1)"}}
    G_cell_m3_p0{{"荒地(-3,0)（既有）<br/>cell_m3_p0<br/>(-3, 0)"}}
    G_cell_m3_p1{{"荒地(-3,1)（既有）<br/>cell_m3_p1<br/>(-3, 1)"}}
    G_cell_p1_m2{{"荒地(1,-2)（既有）<br/>cell_p1_m2<br/>(1, -2)"}}
    G_cell_p2_m2{{"荒地(2,-2)（既有）<br/>cell_p2_m2<br/>(2, -2)"}}
    G_clinic{{"诊所（既有）<br/>clinic<br/>(-2, 1)"}}
    G_east_abutment{{"东桥台<br/>east_abutment<br/>(1, -1)"}}
    G_emergency_yard{{"应急场<br/>emergency_yard<br/>(-2, 0)"}}
    G_north_bank{{"北岸（既有）<br/>north_bank<br/>(1, 0)"}}
    G_north_bridge{{"北桥（既有）<br/>north_bridge<br/>(0, 0)"}}
    G_town_hall{{"镇公所（既有）<br/>town_hall<br/>(-2, -1)"}}
    G_warehouse{{"药品仓库（既有）<br/>warehouse<br/>(2, -1)"}}
    G_west_abutment{{"西桥台<br/>west_abutment<br/>(-1, 0)"}}
  end
  G_cell_m1_m1 ---|road| G_emergency_yard
  G_cell_m1_m1 ---|road| G_west_abutment
  G_cell_m1_p1 ---|road| G_west_abutment
  G_cell_m3_p0 ---|road| G_emergency_yard
  G_cell_m3_p1 ---|road| G_emergency_yard
  G_cell_p1_m2 ---|road| G_east_abutment
  G_cell_p2_m2 ---|road| G_east_abutment
  G_clinic ---|road| G_emergency_yard
  G_clinic ---|road| G_west_abutment
  G_east_abutment ---|road| G_north_bank
  G_east_abutment ---|road| G_north_bridge
  G_east_abutment ---|road| G_warehouse
  G_emergency_yard ---|road| G_town_hall
  G_emergency_yard ---|road| G_west_abutment
  G_north_bridge ---|road| G_west_abutment
```
