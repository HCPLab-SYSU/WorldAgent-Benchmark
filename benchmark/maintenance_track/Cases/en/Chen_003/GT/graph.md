# Chen_003_en: Graph Breakdown

- Graph root: `copper_valley_graph`; name: Copper Valley Map; description: the initial empty map of the Copper Valley case; `asset_path`: `null`
- Initial Graph: all three difficulties contain only the above Graph root, with no preset first-level area, second-level cell or Connection

## Round 1

This round appends the Graph fragments listed below to `copper_valley`; all three difficulties use the same Round Graph.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `copper_valley` | `copper_valley_graph` | Copper Valley | the first-level area where the Copper Valley story takes place | `1.7` | `null` | `cell_m1_m1`, `cell_m1_m2`, `cell_m1_m3`, `cell_m1_p1`, `cell_m1_p2`, `cell_m1_p3`, `cell_m1_p4`, `cell_m2_m2`, `cell_m2_p2`, `cell_m2_p3`, `cell_m2_p4`, `cell_m3_m1`, `cell_m3_p0`, `cell_m3_p1`, `cell_m3_p2`, `cell_m3_p3`, `cell_m3_p4`, `cell_m4_p0`, `cell_m4_p1`, `cell_m4_p2`, `cell_m4_p3`, `cell_m4_p4`, `cell_p0_m1`, `cell_p0_m3`, `cell_p0_m4`, `cell_p0_p1`, `cell_p0_p3`, `cell_p0_p4`, `cell_p1_m2`, `cell_p1_m3`, `cell_p1_m4`, `cell_p1_p1`, `cell_p1_p2`, `cell_p1_p3`, `cell_p2_m2`, `cell_p2_m4`, `cell_p2_p0`, `cell_p2_p1`, `cell_p2_p2`, `cell_p3_m1`, `cell_p3_m2`, `cell_p3_m3`, `cell_p3_m4`, `cell_p4_m1`, `cell_p4_m2`, `cell_p4_m3`, `cell_p4_m4`, `clinic`, `north_bank`, `north_bridge`, `north_culvert`, `south_ford`, `town_hall`, `warehouse`, `watchtower` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `cell_m1_m1` | `copper_valley` | Wasteland (-1,-1) | Wasteland (-1,-1); ground | `(-1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m1_m2` | `copper_valley` | Wasteland (-1,-2) | Wasteland (-1,-2); ground | `(-1, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m1_m3` | `copper_valley` | Wasteland (-1,-3) | Wasteland (-1,-3); ground | `(-1, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m1_p1` | `copper_valley` | Levee Road (-1,1) | Levee Road (-1,1); road | `(-1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m1_p2` | `copper_valley` | Levee Road (-1,2) | Levee Road (-1,2); road | `(-1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m1_p3` | `copper_valley` | Wasteland (-1,3) | Wasteland (-1,3); ground | `(-1, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m1_p4` | `copper_valley` | Wasteland (-1,4) | Wasteland (-1,4); ground | `(-1, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m2_m2` | `copper_valley` | Wasteland (-2,-2) | Wasteland (-2,-2); ground | `(-2, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m2_p2` | `copper_valley` | Levee Road (-2,2) | Levee Road (-2,2); road | `(-2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m2_p3` | `copper_valley` | Wasteland (-2,3) | Wasteland (-2,3); ground | `(-2, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m2_p4` | `copper_valley` | Wasteland (-2,4) | Wasteland (-2,4); ground | `(-2, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_m1` | `copper_valley` | Wasteland (-3,-1) | Wasteland (-3,-1); ground | `(-3, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_p0` | `copper_valley` | Wasteland (-3,0) | Wasteland (-3,0); ground | `(-3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_p1` | `copper_valley` | Wasteland (-3,1) | Wasteland (-3,1); ground | `(-3, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_p2` | `copper_valley` | Levee Road (-3,2) | Levee Road (-3,2); road | `(-3, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m3_p3` | `copper_valley` | Wasteland (-3,3) | Wasteland (-3,3); ground | `(-3, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m3_p4` | `copper_valley` | Wasteland (-3,4) | Wasteland (-3,4); ground | `(-3, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m4_p0` | `copper_valley` | Wasteland (-4,0) | Wasteland (-4,0); ground | `(-4, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m4_p1` | `copper_valley` | Wasteland (-4,1) | Wasteland (-4,1); ground | `(-4, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m4_p2` | `copper_valley` | Levee Road (-4,2) | Levee Road (-4,2); road | `(-4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_m4_p3` | `copper_valley` | Wasteland (-4,3) | Wasteland (-4,3); ground | `(-4, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_m4_p4` | `copper_valley` | Wasteland (-4,4) | Wasteland (-4,4); ground | `(-4, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p0_m1` | `copper_valley` | North Tributary (0,-1) | North Tributary (0,-1); river | `(0, -1)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_m3` | `copper_valley` | North Tributary (0,-3) | North Tributary (0,-3); river | `(0, -3)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_m4` | `copper_valley` | North Tributary (0,-4) | North Tributary (0,-4); river | `(0, -4)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_p1` | `copper_valley` | North Tributary (0,1) | North Tributary (0,1); river | `(0, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_p3` | `copper_valley` | North Tributary (0,3) | North Tributary (0,3); river | `(0, 3)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p0_p4` | `copper_valley` | North Tributary (0,4) | North Tributary (0,4); river | `(0, 4)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `cell_p1_m2` | `copper_valley` | Wasteland (1,-2) | Wasteland (1,-2); ground | `(1, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p1_m3` | `copper_valley` | Wasteland (1,-3) | Wasteland (1,-3); ground | `(1, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p1_m4` | `copper_valley` | Wasteland (1,-4) | Wasteland (1,-4); ground | `(1, -4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p1_p1` | `copper_valley` | Wasteland (1,1) | Wasteland (1,1); ground | `(1, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p1_p2` | `copper_valley` | Levee Road (1,2) | Levee Road (1,2); road | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p1_p3` | `copper_valley` | Wasteland (1,3) | Wasteland (1,3); ground | `(1, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p2_m2` | `copper_valley` | Wasteland (2,-2) | Wasteland (2,-2); ground | `(2, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p2_m4` | `copper_valley` | Wasteland (2,-4) | Wasteland (2,-4); ground | `(2, -4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p2_p0` | `copper_valley` | Levee Road (2,0) | Levee Road (2,0); road | `(2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p2_p1` | `copper_valley` | Levee Road (2,1) | Levee Road (2,1); road | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p2_p2` | `copper_valley` | Wasteland (2,2) | Wasteland (2,2); ground | `(2, 2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p3_m1` | `copper_valley` | Levee Road (3,-1) | Levee Road (3,-1); road | `(3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p3_m2` | `copper_valley` | Wasteland (3,-2) | Wasteland (3,-2); ground | `(3, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p3_m3` | `copper_valley` | Wasteland (3,-3) | Wasteland (3,-3); ground | `(3, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p3_m4` | `copper_valley` | Wasteland (3,-4) | Wasteland (3,-4); ground | `(3, -4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p4_m1` | `copper_valley` | Wasteland (4,-1) | Wasteland (4,-1); ground | `(4, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p4_m2` | `copper_valley` | Levee Road (4,-2) | Levee Road (4,-2); road | `(4, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `cell_p4_m3` | `copper_valley` | Wasteland (4,-3) | Wasteland (4,-3); ground | `(4, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `cell_p4_m4` | `copper_valley` | Wasteland (4,-4) | Wasteland (4,-4); ground | `(4, -4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `clinic` | `copper_valley` | Clinic | Clinic; road | `(-2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/clinic.json` |
| `north_bank` | `copper_valley` | North Bank | North Bank; road | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |
| `north_bridge` | `copper_valley` | North Bridge | North Bridge; river | `(0, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Chen/river.json` |
| `north_culvert` | `copper_valley` | North Culvert | North Culvert; river | `(0, -2)` | `river` | `[]` | `true / false` | `Assets/terrain/Chen/river.json` |
| `south_ford` | `copper_valley` | Old Levee Ford | Old Levee Ford; road | `(0, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `town_hall` | `copper_valley` | Town Hall | Town Hall; ground | `(-2, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/hall.json` |
| `warehouse` | `copper_valley` | Medicine Warehouse | Medicine Warehouse; road | `(2, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Chen/warehouse.json` |
| `watchtower` | `copper_valley` | Watchtower | Watchtower; ground | `(2, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Chen/tower.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `cell_m1_m1__cell_m1_m2` | `cell_m1_m1` | `cell_m1_m2` | `road` | Wasteland (-1,-1) to Wasteland (-1,-2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_m1__town_hall` | `cell_m1_m1` | `town_hall` | `road` | Wasteland (-1,-1) to Town Hall | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_m2__cell_m1_m3` | `cell_m1_m2` | `cell_m1_m3` | `road` | Wasteland (-1,-2) to Wasteland (-1,-3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_m2__cell_m2_m2` | `cell_m1_m2` | `cell_m2_m2` | `road` | Wasteland (-1,-2) to Wasteland (-2,-2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_m2__town_hall` | `cell_m1_m2` | `town_hall` | `road` | Wasteland (-1,-2) to Town Hall | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_m3__cell_m2_m2` | `cell_m1_m3` | `cell_m2_m2` | `road` | Wasteland (-1,-3) to Wasteland (-2,-2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p1__cell_m1_p2` | `cell_m1_p1` | `cell_m1_p2` | `road` | Levee Road (-1,1) to Levee Road (-1,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p1__cell_m2_p2` | `cell_m1_p1` | `cell_m2_p2` | `road` | Levee Road (-1,1) to Levee Road (-2,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p1__clinic` | `cell_m1_p1` | `clinic` | `road` | Levee Road (-1,1) to Clinic | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p1__north_bridge` | `cell_m1_p1` | `north_bridge` | `road` | Levee Road (-1,1) to North Bridge | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p2__cell_m1_p3` | `cell_m1_p2` | `cell_m1_p3` | `road` | Levee Road (-1,2) to Wasteland (-1,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p2__cell_m2_p2` | `cell_m1_p2` | `cell_m2_p2` | `road` | Levee Road (-1,2) to Levee Road (-2,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p2__cell_m2_p3` | `cell_m1_p2` | `cell_m2_p3` | `road` | Levee Road (-1,2) to Wasteland (-2,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p2__south_ford` | `cell_m1_p2` | `south_ford` | `road` | Levee Road (-1,2) to Old Levee Ford | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p3__cell_m1_p4` | `cell_m1_p3` | `cell_m1_p4` | `road` | Wasteland (-1,3) to Wasteland (-1,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p3__cell_m2_p3` | `cell_m1_p3` | `cell_m2_p3` | `road` | Wasteland (-1,3) to Wasteland (-2,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p3__cell_m2_p4` | `cell_m1_p3` | `cell_m2_p4` | `road` | Wasteland (-1,3) to Wasteland (-2,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p3__south_ford` | `cell_m1_p3` | `south_ford` | `road` | Wasteland (-1,3) to Old Levee Ford | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p4__cell_m2_p4` | `cell_m1_p4` | `cell_m2_p4` | `road` | Wasteland (-1,4) to Wasteland (-2,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_m2__cell_m3_m1` | `cell_m2_m2` | `cell_m3_m1` | `road` | Wasteland (-2,-2) to Wasteland (-3,-1) | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_m2__town_hall` | `cell_m2_m2` | `town_hall` | `road` | Wasteland (-2,-2) to Town Hall | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_p2__cell_m2_p3` | `cell_m2_p2` | `cell_m2_p3` | `road` | Levee Road (-2,2) to Wasteland (-2,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_p2__cell_m3_p2` | `cell_m2_p2` | `cell_m3_p2` | `road` | Levee Road (-2,2) to Levee Road (-3,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_p2__cell_m3_p3` | `cell_m2_p2` | `cell_m3_p3` | `road` | Levee Road (-2,2) to Wasteland (-3,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_p2__clinic` | `cell_m2_p2` | `clinic` | `road` | Levee Road (-2,2) to Clinic | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_p3__cell_m2_p4` | `cell_m2_p3` | `cell_m2_p4` | `road` | Wasteland (-2,3) to Wasteland (-2,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_p3__cell_m3_p3` | `cell_m2_p3` | `cell_m3_p3` | `road` | Wasteland (-2,3) to Wasteland (-3,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_p3__cell_m3_p4` | `cell_m2_p3` | `cell_m3_p4` | `road` | Wasteland (-2,3) to Wasteland (-3,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_m2_p4__cell_m3_p4` | `cell_m2_p4` | `cell_m3_p4` | `road` | Wasteland (-2,4) to Wasteland (-3,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_m1__cell_m3_p0` | `cell_m3_m1` | `cell_m3_p0` | `road` | Wasteland (-3,-1) to Wasteland (-3,0) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_m1__cell_m4_p0` | `cell_m3_m1` | `cell_m4_p0` | `road` | Wasteland (-3,-1) to Wasteland (-4,0) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_m1__town_hall` | `cell_m3_m1` | `town_hall` | `road` | Wasteland (-3,-1) to Town Hall | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p0__cell_m3_p1` | `cell_m3_p0` | `cell_m3_p1` | `road` | Wasteland (-3,0) to Wasteland (-3,1) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p0__cell_m4_p0` | `cell_m3_p0` | `cell_m4_p0` | `road` | Wasteland (-3,0) to Wasteland (-4,0) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p0__cell_m4_p1` | `cell_m3_p0` | `cell_m4_p1` | `road` | Wasteland (-3,0) to Wasteland (-4,1) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p0__town_hall` | `cell_m3_p0` | `town_hall` | `road` | Wasteland (-3,0) to Town Hall | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p1__cell_m3_p2` | `cell_m3_p1` | `cell_m3_p2` | `road` | Wasteland (-3,1) to Levee Road (-3,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p1__cell_m4_p1` | `cell_m3_p1` | `cell_m4_p1` | `road` | Wasteland (-3,1) to Wasteland (-4,1) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p1__cell_m4_p2` | `cell_m3_p1` | `cell_m4_p2` | `road` | Wasteland (-3,1) to Levee Road (-4,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p1__clinic` | `cell_m3_p1` | `clinic` | `road` | Wasteland (-3,1) to Clinic | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p2__cell_m3_p3` | `cell_m3_p2` | `cell_m3_p3` | `road` | Levee Road (-3,2) to Wasteland (-3,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p2__cell_m4_p2` | `cell_m3_p2` | `cell_m4_p2` | `road` | Levee Road (-3,2) to Levee Road (-4,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p2__cell_m4_p3` | `cell_m3_p2` | `cell_m4_p3` | `road` | Levee Road (-3,2) to Wasteland (-4,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p2__clinic` | `cell_m3_p2` | `clinic` | `road` | Levee Road (-3,2) to Clinic | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p3__cell_m3_p4` | `cell_m3_p3` | `cell_m3_p4` | `road` | Wasteland (-3,3) to Wasteland (-3,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p3__cell_m4_p3` | `cell_m3_p3` | `cell_m4_p3` | `road` | Wasteland (-3,3) to Wasteland (-4,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p3__cell_m4_p4` | `cell_m3_p3` | `cell_m4_p4` | `road` | Wasteland (-3,3) to Wasteland (-4,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p4__cell_m4_p4` | `cell_m3_p4` | `cell_m4_p4` | `road` | Wasteland (-3,4) to Wasteland (-4,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_m4_p0__cell_m4_p1` | `cell_m4_p0` | `cell_m4_p1` | `road` | Wasteland (-4,0) to Wasteland (-4,1) | road between adjacent cells | `[]` | `true / true` |
| `cell_m4_p1__cell_m4_p2` | `cell_m4_p1` | `cell_m4_p2` | `road` | Wasteland (-4,1) to Levee Road (-4,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_m4_p2__cell_m4_p3` | `cell_m4_p2` | `cell_m4_p3` | `road` | Levee Road (-4,2) to Wasteland (-4,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_m4_p3__cell_m4_p4` | `cell_m4_p3` | `cell_m4_p4` | `road` | Wasteland (-4,3) to Wasteland (-4,4) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_m2__cell_p1_m3` | `cell_p1_m2` | `cell_p1_m3` | `road` | Wasteland (1,-2) to Wasteland (1,-3) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_m2__cell_p2_m2` | `cell_p1_m2` | `cell_p2_m2` | `road` | Wasteland (1,-2) to Wasteland (2,-2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_m2__watchtower` | `cell_p1_m2` | `watchtower` | `road` | Wasteland (1,-2) to Watchtower | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_m3__cell_p1_m4` | `cell_p1_m3` | `cell_p1_m4` | `road` | Wasteland (1,-3) to Wasteland (1,-4) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_m3__cell_p2_m4` | `cell_p1_m3` | `cell_p2_m4` | `road` | Wasteland (1,-3) to Wasteland (2,-4) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_m3__watchtower` | `cell_p1_m3` | `watchtower` | `road` | Wasteland (1,-3) to Watchtower | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_m4__cell_p2_m4` | `cell_p1_m4` | `cell_p2_m4` | `road` | Wasteland (1,-4) to Wasteland (2,-4) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p1__cell_p1_p2` | `cell_p1_p1` | `cell_p1_p2` | `road` | Wasteland (1,1) to Levee Road (1,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p1__cell_p2_p0` | `cell_p1_p1` | `cell_p2_p0` | `road` | Wasteland (1,1) to Levee Road (2,0) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p1__cell_p2_p1` | `cell_p1_p1` | `cell_p2_p1` | `road` | Wasteland (1,1) to Levee Road (2,1) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p1__north_bank` | `cell_p1_p1` | `north_bank` | `road` | Wasteland (1,1) to North Bank | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p1__south_ford` | `cell_p1_p1` | `south_ford` | `road` | Wasteland (1,1) to Old Levee Ford | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p2__cell_p1_p3` | `cell_p1_p2` | `cell_p1_p3` | `road` | Levee Road (1,2) to Wasteland (1,3) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p2__cell_p2_p1` | `cell_p1_p2` | `cell_p2_p1` | `road` | Levee Road (1,2) to Levee Road (2,1) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p2__cell_p2_p2` | `cell_p1_p2` | `cell_p2_p2` | `road` | Levee Road (1,2) to Wasteland (2,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p2__south_ford` | `cell_p1_p2` | `south_ford` | `road` | Levee Road (1,2) to Old Levee Ford | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_p3__cell_p2_p2` | `cell_p1_p3` | `cell_p2_p2` | `road` | Wasteland (1,3) to Wasteland (2,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_m2__cell_p3_m2` | `cell_p2_m2` | `cell_p3_m2` | `road` | Wasteland (2,-2) to Wasteland (3,-2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_m2__cell_p3_m3` | `cell_p2_m2` | `cell_p3_m3` | `road` | Wasteland (2,-2) to Wasteland (3,-3) | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_m2__warehouse` | `cell_p2_m2` | `warehouse` | `road` | Wasteland (2,-2) to Medicine Warehouse | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_m2__watchtower` | `cell_p2_m2` | `watchtower` | `road` | Wasteland (2,-2) to Watchtower | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_m4__cell_p3_m4` | `cell_p2_m4` | `cell_p3_m4` | `road` | Wasteland (2,-4) to Wasteland (3,-4) | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_m4__watchtower` | `cell_p2_m4` | `watchtower` | `road` | Wasteland (2,-4) to Watchtower | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_p0__cell_p2_p1` | `cell_p2_p0` | `cell_p2_p1` | `road` | Levee Road (2,0) to Levee Road (2,1) | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_p0__cell_p3_m1` | `cell_p2_p0` | `cell_p3_m1` | `road` | Levee Road (2,0) to Levee Road (3,-1) | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_p0__north_bank` | `cell_p2_p0` | `north_bank` | `road` | Levee Road (2,0) to North Bank | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_p0__warehouse` | `cell_p2_p0` | `warehouse` | `road` | Levee Road (2,0) to Medicine Warehouse | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_p1__cell_p2_p2` | `cell_p2_p1` | `cell_p2_p2` | `road` | Levee Road (2,1) to Wasteland (2,2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m1__cell_p3_m2` | `cell_p3_m1` | `cell_p3_m2` | `road` | Levee Road (3,-1) to Wasteland (3,-2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m1__cell_p4_m1` | `cell_p3_m1` | `cell_p4_m1` | `road` | Levee Road (3,-1) to Wasteland (4,-1) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m1__cell_p4_m2` | `cell_p3_m1` | `cell_p4_m2` | `road` | Levee Road (3,-1) to Levee Road (4,-2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m1__warehouse` | `cell_p3_m1` | `warehouse` | `road` | Levee Road (3,-1) to Medicine Warehouse | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m2__cell_p3_m3` | `cell_p3_m2` | `cell_p3_m3` | `road` | Wasteland (3,-2) to Wasteland (3,-3) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m2__cell_p4_m2` | `cell_p3_m2` | `cell_p4_m2` | `road` | Wasteland (3,-2) to Levee Road (4,-2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m2__cell_p4_m3` | `cell_p3_m2` | `cell_p4_m3` | `road` | Wasteland (3,-2) to Wasteland (4,-3) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m2__warehouse` | `cell_p3_m2` | `warehouse` | `road` | Wasteland (3,-2) to Medicine Warehouse | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m3__cell_p3_m4` | `cell_p3_m3` | `cell_p3_m4` | `road` | Wasteland (3,-3) to Wasteland (3,-4) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m3__cell_p4_m3` | `cell_p3_m3` | `cell_p4_m3` | `road` | Wasteland (3,-3) to Wasteland (4,-3) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m3__cell_p4_m4` | `cell_p3_m3` | `cell_p4_m4` | `road` | Wasteland (3,-3) to Wasteland (4,-4) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m3__watchtower` | `cell_p3_m3` | `watchtower` | `road` | Wasteland (3,-3) to Watchtower | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m4__cell_p4_m4` | `cell_p3_m4` | `cell_p4_m4` | `road` | Wasteland (3,-4) to Wasteland (4,-4) | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m4__watchtower` | `cell_p3_m4` | `watchtower` | `road` | Wasteland (3,-4) to Watchtower | road between adjacent cells | `[]` | `true / true` |
| `cell_p4_m1__cell_p4_m2` | `cell_p4_m1` | `cell_p4_m2` | `road` | Wasteland (4,-1) to Levee Road (4,-2) | road between adjacent cells | `[]` | `true / true` |
| `cell_p4_m2__cell_p4_m3` | `cell_p4_m2` | `cell_p4_m3` | `road` | Levee Road (4,-2) to Wasteland (4,-3) | road between adjacent cells | `[]` | `true / true` |
| `cell_p4_m3__cell_p4_m4` | `cell_p4_m3` | `cell_p4_m4` | `road` | Wasteland (4,-3) to Wasteland (4,-4) | road between adjacent cells | `[]` | `true / true` |
| `north_bank__north_bridge` | `north_bank` | `north_bridge` | `road` | North Bank to North Bridge | road between adjacent cells | `[]` | `true / true` |
| `north_bank__warehouse` | `north_bank` | `warehouse` | `road` | North Bank to Medicine Warehouse | road between adjacent cells | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph copper_valley ["first-level area: Copper Valley"]
    G_cell_m1_m1{{"Wasteland (-1,-1)<br/>cell_m1_m1<br/>(-1, -1)"}}
    G_cell_m1_m2{{"Wasteland (-1,-2)<br/>cell_m1_m2<br/>(-1, -2)"}}
    G_cell_m1_m3{{"Wasteland (-1,-3)<br/>cell_m1_m3<br/>(-1, -3)"}}
    G_cell_m1_p1{{"Levee Road (-1,1)<br/>cell_m1_p1<br/>(-1, 1)"}}
    G_cell_m1_p2{{"Levee Road (-1,2)<br/>cell_m1_p2<br/>(-1, 2)"}}
    G_cell_m1_p3{{"Wasteland (-1,3)<br/>cell_m1_p3<br/>(-1, 3)"}}
    G_cell_m1_p4{{"Wasteland (-1,4)<br/>cell_m1_p4<br/>(-1, 4)"}}
    G_cell_m2_m2{{"Wasteland (-2,-2)<br/>cell_m2_m2<br/>(-2, -2)"}}
    G_cell_m2_p2{{"Levee Road (-2,2)<br/>cell_m2_p2<br/>(-2, 2)"}}
    G_cell_m2_p3{{"Wasteland (-2,3)<br/>cell_m2_p3<br/>(-2, 3)"}}
    G_cell_m2_p4{{"Wasteland (-2,4)<br/>cell_m2_p4<br/>(-2, 4)"}}
    G_cell_m3_m1{{"Wasteland (-3,-1)<br/>cell_m3_m1<br/>(-3, -1)"}}
    G_cell_m3_p0{{"Wasteland (-3,0)<br/>cell_m3_p0<br/>(-3, 0)"}}
    G_cell_m3_p1{{"Wasteland (-3,1)<br/>cell_m3_p1<br/>(-3, 1)"}}
    G_cell_m3_p2{{"Levee Road (-3,2)<br/>cell_m3_p2<br/>(-3, 2)"}}
    G_cell_m3_p3{{"Wasteland (-3,3)<br/>cell_m3_p3<br/>(-3, 3)"}}
    G_cell_m3_p4{{"Wasteland (-3,4)<br/>cell_m3_p4<br/>(-3, 4)"}}
    G_cell_m4_p0{{"Wasteland (-4,0)<br/>cell_m4_p0<br/>(-4, 0)"}}
    G_cell_m4_p1{{"Wasteland (-4,1)<br/>cell_m4_p1<br/>(-4, 1)"}}
    G_cell_m4_p2{{"Levee Road (-4,2)<br/>cell_m4_p2<br/>(-4, 2)"}}
    G_cell_m4_p3{{"Wasteland (-4,3)<br/>cell_m4_p3<br/>(-4, 3)"}}
    G_cell_m4_p4{{"Wasteland (-4,4)<br/>cell_m4_p4<br/>(-4, 4)"}}
    G_cell_p0_m1{{"North Tributary (0,-1)<br/>cell_p0_m1<br/>(0, -1)"}}
    G_cell_p0_m3{{"North Tributary (0,-3)<br/>cell_p0_m3<br/>(0, -3)"}}
    G_cell_p0_m4{{"North Tributary (0,-4)<br/>cell_p0_m4<br/>(0, -4)"}}
    G_cell_p0_p1{{"North Tributary (0,1)<br/>cell_p0_p1<br/>(0, 1)"}}
    G_cell_p0_p3{{"North Tributary (0,3)<br/>cell_p0_p3<br/>(0, 3)"}}
    G_cell_p0_p4{{"North Tributary (0,4)<br/>cell_p0_p4<br/>(0, 4)"}}
    G_cell_p1_m2{{"Wasteland (1,-2)<br/>cell_p1_m2<br/>(1, -2)"}}
    G_cell_p1_m3{{"Wasteland (1,-3)<br/>cell_p1_m3<br/>(1, -3)"}}
    G_cell_p1_m4{{"Wasteland (1,-4)<br/>cell_p1_m4<br/>(1, -4)"}}
    G_cell_p1_p1{{"Wasteland (1,1)<br/>cell_p1_p1<br/>(1, 1)"}}
    G_cell_p1_p2{{"Levee Road (1,2)<br/>cell_p1_p2<br/>(1, 2)"}}
    G_cell_p1_p3{{"Wasteland (1,3)<br/>cell_p1_p3<br/>(1, 3)"}}
    G_cell_p2_m2{{"Wasteland (2,-2)<br/>cell_p2_m2<br/>(2, -2)"}}
    G_cell_p2_m4{{"Wasteland (2,-4)<br/>cell_p2_m4<br/>(2, -4)"}}
    G_cell_p2_p0{{"Levee Road (2,0)<br/>cell_p2_p0<br/>(2, 0)"}}
    G_cell_p2_p1{{"Levee Road (2,1)<br/>cell_p2_p1<br/>(2, 1)"}}
    G_cell_p2_p2{{"Wasteland (2,2)<br/>cell_p2_p2<br/>(2, 2)"}}
    G_cell_p3_m1{{"Levee Road (3,-1)<br/>cell_p3_m1<br/>(3, -1)"}}
    G_cell_p3_m2{{"Wasteland (3,-2)<br/>cell_p3_m2<br/>(3, -2)"}}
    G_cell_p3_m3{{"Wasteland (3,-3)<br/>cell_p3_m3<br/>(3, -3)"}}
    G_cell_p3_m4{{"Wasteland (3,-4)<br/>cell_p3_m4<br/>(3, -4)"}}
    G_cell_p4_m1{{"Wasteland (4,-1)<br/>cell_p4_m1<br/>(4, -1)"}}
    G_cell_p4_m2{{"Levee Road (4,-2)<br/>cell_p4_m2<br/>(4, -2)"}}
    G_cell_p4_m3{{"Wasteland (4,-3)<br/>cell_p4_m3<br/>(4, -3)"}}
    G_cell_p4_m4{{"Wasteland (4,-4)<br/>cell_p4_m4<br/>(4, -4)"}}
    G_clinic{{"Clinic<br/>clinic<br/>(-2, 1)"}}
    G_north_bank{{"North Bank<br/>north_bank<br/>(1, 0)"}}
    G_north_bridge{{"North Bridge<br/>north_bridge<br/>(0, 0)"}}
    G_north_culvert{{"North Culvert<br/>north_culvert<br/>(0, -2)"}}
    G_south_ford{{"Old Levee Ford<br/>south_ford<br/>(0, 2)"}}
    G_town_hall{{"Town Hall<br/>town_hall<br/>(-2, -1)"}}
    G_warehouse{{"Medicine Warehouse<br/>warehouse<br/>(2, -1)"}}
    G_watchtower{{"Watchtower<br/>watchtower<br/>(2, -3)"}}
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

This round appends the Graph fragments listed below to `copper_valley`; all three difficulties use the same Round Graph.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `copper_valley` | `copper_valley_graph` | Copper Valley | the first-level area where the Copper Valley story takes place | `1.7` | `null` | `laboratory`, `market`, `waterworks` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `laboratory` | `copper_valley` | Laboratory | Laboratory in the Copper Valley | `(3, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/hall.json` |
| `market` | `copper_valley` | Market | Market in the Copper Valley | `(4, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `waterworks` | `copper_valley` | Waterworks | Waterworks in the Copper Valley | `(3, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `cell_p2_p0__waterworks` | `cell_p2_p0` | `waterworks` | `road` | Levee Road (2,0) to Waterworks | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_p1__laboratory` | `cell_p2_p1` | `laboratory` | `road` | Levee Road (2,1) to Laboratory | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_p1__waterworks` | `cell_p2_p1` | `waterworks` | `road` | Levee Road (2,1) to Waterworks | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_p2__laboratory` | `cell_p2_p2` | `laboratory` | `road` | Wasteland (2,2) to Laboratory | road between adjacent cells | `[]` | `true / true` |
| `cell_p3_m1__waterworks` | `cell_p3_m1` | `waterworks` | `road` | Levee Road (3,-1) to Waterworks | road between adjacent cells | `[]` | `true / true` |
| `cell_p4_m1__market` | `cell_p4_m1` | `market` | `road` | Wasteland (4,-1) to Market | road between adjacent cells | `[]` | `true / true` |
| `cell_p4_m1__waterworks` | `cell_p4_m1` | `waterworks` | `road` | Wasteland (4,-1) to Waterworks | road between adjacent cells | `[]` | `true / true` |
| `laboratory__market` | `laboratory` | `market` | `road` | Laboratory to Market | road between adjacent cells | `[]` | `true / true` |
| `laboratory__waterworks` | `laboratory` | `waterworks` | `road` | Laboratory to Waterworks | road between adjacent cells | `[]` | `true / true` |
| `market__waterworks` | `market` | `waterworks` | `road` | Market to Waterworks | road between adjacent cells | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph copper_valley ["first-level area: Copper Valley"]
    G_cell_p2_p0{{"Levee Road (2,0) (existing)<br/>cell_p2_p0<br/>(2, 0)"}}
    G_cell_p2_p1{{"Levee Road (2,1) (existing)<br/>cell_p2_p1<br/>(2, 1)"}}
    G_cell_p2_p2{{"Wasteland (2,2) (existing)<br/>cell_p2_p2<br/>(2, 2)"}}
    G_cell_p3_m1{{"Levee Road (3,-1) (existing)<br/>cell_p3_m1<br/>(3, -1)"}}
    G_cell_p4_m1{{"Wasteland (4,-1) (existing)<br/>cell_p4_m1<br/>(4, -1)"}}
    G_laboratory{{"Laboratory<br/>laboratory<br/>(3, 1)"}}
    G_market{{"Market<br/>market<br/>(4, 0)"}}
    G_waterworks{{"Waterworks<br/>waterworks<br/>(3, 0)"}}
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

This round appends the Graph fragments listed below to `copper_valley`; all three difficulties use the same Round Graph.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `copper_valley` | `copper_valley_graph` | Copper Valley | the first-level area where the Copper Valley story takes place | `1.7` | `null` | `east_abutment`, `emergency_yard`, `west_abutment` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `east_abutment` | `copper_valley` | East Abutment | East Abutment in the Copper Valley | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |
| `emergency_yard` | `copper_valley` | Emergency Yard | Emergency Yard in the Copper Valley | `(-2, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/hall.json` |
| `west_abutment` | `copper_valley` | West Abutment | West Abutment in the Copper Valley | `(-1, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Chen/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `cell_m1_m1__emergency_yard` | `cell_m1_m1` | `emergency_yard` | `road` | Wasteland (-1,-1) to Emergency Yard | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_m1__west_abutment` | `cell_m1_m1` | `west_abutment` | `road` | Wasteland (-1,-1) to West Abutment | road between adjacent cells | `[]` | `true / true` |
| `cell_m1_p1__west_abutment` | `cell_m1_p1` | `west_abutment` | `road` | Levee Road (-1,1) to West Abutment | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p0__emergency_yard` | `cell_m3_p0` | `emergency_yard` | `road` | Wasteland (-3,0) to Emergency Yard | road between adjacent cells | `[]` | `true / true` |
| `cell_m3_p1__emergency_yard` | `cell_m3_p1` | `emergency_yard` | `road` | Wasteland (-3,1) to Emergency Yard | road between adjacent cells | `[]` | `true / true` |
| `cell_p1_m2__east_abutment` | `cell_p1_m2` | `east_abutment` | `road` | Wasteland (1,-2) to East Abutment | road between adjacent cells | `[]` | `true / true` |
| `cell_p2_m2__east_abutment` | `cell_p2_m2` | `east_abutment` | `road` | Wasteland (2,-2) to East Abutment | road between adjacent cells | `[]` | `true / true` |
| `clinic__emergency_yard` | `clinic` | `emergency_yard` | `road` | Clinic to Emergency Yard | road between adjacent cells | `[]` | `true / true` |
| `clinic__west_abutment` | `clinic` | `west_abutment` | `road` | Clinic to West Abutment | road between adjacent cells | `[]` | `true / true` |
| `east_abutment__north_bank` | `east_abutment` | `north_bank` | `road` | East Abutment to North Bank | road between adjacent cells | `[]` | `true / true` |
| `east_abutment__north_bridge` | `east_abutment` | `north_bridge` | `road` | East Abutment to North Bridge | road between adjacent cells | `[]` | `true / true` |
| `east_abutment__warehouse` | `east_abutment` | `warehouse` | `road` | East Abutment to Medicine Warehouse | road between adjacent cells | `[]` | `true / true` |
| `emergency_yard__town_hall` | `emergency_yard` | `town_hall` | `road` | Emergency Yard to Town Hall | road between adjacent cells | `[]` | `true / true` |
| `emergency_yard__west_abutment` | `emergency_yard` | `west_abutment` | `road` | Emergency Yard to West Abutment | road between adjacent cells | `[]` | `true / true` |
| `north_bridge__west_abutment` | `north_bridge` | `west_abutment` | `road` | North Bridge to West Abutment | road between adjacent cells | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph copper_valley ["first-level area: Copper Valley"]
    G_cell_m1_m1{{"Wasteland (-1,-1) (existing)<br/>cell_m1_m1<br/>(-1, -1)"}}
    G_cell_m1_p1{{"Levee Road (-1,1) (existing)<br/>cell_m1_p1<br/>(-1, 1)"}}
    G_cell_m3_p0{{"Wasteland (-3,0) (existing)<br/>cell_m3_p0<br/>(-3, 0)"}}
    G_cell_m3_p1{{"Wasteland (-3,1) (existing)<br/>cell_m3_p1<br/>(-3, 1)"}}
    G_cell_p1_m2{{"Wasteland (1,-2) (existing)<br/>cell_p1_m2<br/>(1, -2)"}}
    G_cell_p2_m2{{"Wasteland (2,-2) (existing)<br/>cell_p2_m2<br/>(2, -2)"}}
    G_clinic{{"Clinic (existing)<br/>clinic<br/>(-2, 1)"}}
    G_east_abutment{{"East Abutment<br/>east_abutment<br/>(1, -1)"}}
    G_emergency_yard{{"Emergency Yard<br/>emergency_yard<br/>(-2, 0)"}}
    G_north_bank{{"North Bank (existing)<br/>north_bank<br/>(1, 0)"}}
    G_north_bridge{{"North Bridge (existing)<br/>north_bridge<br/>(0, 0)"}}
    G_town_hall{{"Town Hall (existing)<br/>town_hall<br/>(-2, -1)"}}
    G_warehouse{{"Medicine Warehouse (existing)<br/>warehouse<br/>(2, -1)"}}
    G_west_abutment{{"West Abutment<br/>west_abutment<br/>(-1, 0)"}}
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
