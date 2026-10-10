# Li_012: Graph breakdown

- Graph root: `storm_inn_graph`; name: Windmouth Inn map; description: initial empty map of the Stormy Night Inn case; `asset_path`: `null`
- Initial: all three difficulties have only the root, with no sub-blocks or connections.

A finite flat-topped hexagonal grid where all connected endpoints are at axis-coordinate distance 1; there is no long edge that jumps directly from indoors to the market. Walls and the well shaft cannot be entered. The counter, the three tables, the kitchen, the wood shed, the material yard, the construction site, and the guest-and-cargo rooms each occupy a cell; the gate's only cross-gate edge is gate_threshold, and closing the gate closes it. The new guest rooms and storehouse maps can be viewed and entered for inspection, while whether they can be occupied or stored in is judged separately by the facility's acceptance state.

## Round 1

This round adds 20 cells and 16 connections; existing state is not reset.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | Windmouth Inn and the nearby town | continuous road and inn courtyard | 1 | null | road_outer, road_near, porch, inn_gate, entry_lane, dining_hall, table1, table2, table3, counter, room_lane, common_room, hall_east, kitchen_entry, kitchen, wood_lane, wood_shed, inn_wall, table_wall, kitchen_wall |

| Second-level cell ID | Parent first-level block | Name | Description | Axis coords `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| road_outer | storm_inn | guest waiting road outside the inn | guest waiting road outside the inn; the physical object is located in this cell | (-3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| road_near | storm_inn | road near the inn | road near the inn; the physical object is located in this cell | (-2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| porch | storm_inn | outer porch | outer porch; the physical object is located in this cell | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| inn_gate | storm_inn | inside the gate | inside the gate; the physical object is located in this cell | (0, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| entry_lane | storm_inn | entry hall corridor | entry hall corridor; the physical object is located in this cell | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| dining_hall | storm_inn | hall floor | hall floor; the physical object is located in this cell | (2, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| table1 | storm_inn | Table 1 seat | Table 1 seat; the physical object is located in this cell | (2, -1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| table2 | storm_inn | Table 2 seat | Table 2 seat; the physical object is located in this cell | (3, -1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| table3 | storm_inn | Table 3 seat | Table 3 seat; the physical object is located in this cell | (3, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| counter | storm_inn | counter | counter; the physical object is located in this cell | (1, 1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| room_lane | storm_inn | common-room corridor | common-room corridor; the physical object is located in this cell | (1, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| common_room | storm_inn | common room | common room; the physical object is located in this cell | (0, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| hall_east | storm_inn | rear hall passage | rear hall passage; the physical object is located in this cell | (2, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| kitchen_entry | storm_inn | kitchen front corridor | kitchen front corridor; the physical object is located in this cell | (3, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| kitchen | storm_inn | kitchen | kitchen; the physical object is located in this cell | (4, 0) | workshop | [] | true / true | Assets/terrain/Li/workshop.json |
| wood_lane | storm_inn | wood shed passage | wood shed passage; the physical object is located in this cell | (5, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| wood_shed | storm_inn | wood shed | wood shed; the physical object is located in this cell | (6, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| inn_wall | storm_inn | inn north wall | inn north wall; the physical object is located in this cell | (0, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| table_wall | storm_inn | dining area wall | dining area wall; the physical object is located in this cell | (3, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| kitchen_wall | storm_inn | kitchen partition wall | kitchen partition wall; the physical object is located in this cell | (5, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| road_outer__road_near | road_outer | road_near | path | road_outer to road_near | actual adjacent passage | [] | true / true |
| road_near__porch | road_near | porch | path | road_near to porch | actual adjacent passage | [] | true / true |
| gate_threshold | porch | inn_gate | path | porch to inn_gate | actual adjacent passage | [] | true / true |
| inn_gate__entry_lane | inn_gate | entry_lane | path | inn_gate to entry_lane | actual adjacent passage | [] | true / true |
| entry_lane__dining_hall | entry_lane | dining_hall | path | entry_lane to dining_hall | actual adjacent passage | [] | true / true |
| dining_hall__counter | dining_hall | counter | path | dining_hall to counter | actual adjacent passage | [] | true / true |
| counter__room_lane | counter | room_lane | path | counter to room_lane | actual adjacent passage | [] | true / true |
| room_lane__common_room | room_lane | common_room | path | room_lane to common_room | actual adjacent passage | [] | true / true |
| dining_hall__hall_east | dining_hall | hall_east | path | dining_hall to hall_east | actual adjacent passage | [] | true / true |
| hall_east__kitchen_entry | hall_east | kitchen_entry | path | hall_east to kitchen_entry | actual adjacent passage | [] | true / true |
| kitchen_entry__kitchen | kitchen_entry | kitchen | path | kitchen_entry to kitchen | actual adjacent passage | [] | true / true |
| kitchen__wood_lane | kitchen | wood_lane | path | kitchen to wood_lane | actual adjacent passage | [] | true / true |
| wood_lane__wood_shed | wood_lane | wood_shed | path | wood_lane to wood_shed | actual adjacent passage | [] | true / true |
| dining_hall__table1 | dining_hall | table1 | path | dining_hall to table1 | actual adjacent passage | [] | true / true |
| dining_hall__table2 | dining_hall | table2 | path | dining_hall to table2 | actual adjacent passage | [] | true / true |
| dining_hall__table3 | dining_hall | table3 | path | dining_hall to table3 | actual adjacent passage | [] | true / true |

```mermaid
flowchart LR
  G_road_outer["guest waiting road outside the inn<br/>road_outer<br/>(-3, 0)"]
  G_road_near["road near the inn<br/>road_near<br/>(-2, 0)"]
  G_porch["outer porch<br/>porch<br/>(-1, 0)"]
  G_inn_gate["inside the gate<br/>inn_gate<br/>(0, 0)"]
  G_entry_lane["entry hall corridor<br/>entry_lane<br/>(1, 0)"]
  G_dining_hall["hall floor<br/>dining_hall<br/>(2, 0)"]
  G_table1["Table 1 seat<br/>table1<br/>(2, -1)"]
  G_table2["Table 2 seat<br/>table2<br/>(3, -1)"]
  G_table3["Table 3 seat<br/>table3<br/>(3, 0)"]
  G_counter["counter<br/>counter<br/>(1, 1)"]
  G_room_lane["common-room corridor<br/>room_lane<br/>(1, 2)"]
  G_common_room["common room<br/>common_room<br/>(0, 2)"]
  G_hall_east["rear hall passage<br/>hall_east<br/>(2, 1)"]
  G_kitchen_entry["kitchen front corridor<br/>kitchen_entry<br/>(3, 1)"]
  G_kitchen["kitchen<br/>kitchen<br/>(4, 0)"]
  G_wood_lane["wood shed passage<br/>wood_lane<br/>(5, 0)"]
  G_wood_shed["wood shed<br/>wood_shed<br/>(6, 0)"]
  G_inn_wall["inn north wall<br/>inn_wall<br/>(0, -1)"]
  G_table_wall["dining area wall<br/>table_wall<br/>(3, -2)"]
  G_kitchen_wall["kitchen partition wall<br/>kitchen_wall<br/>(5, -1)"]
  G_road_outer ---|path| G_road_near
  G_road_near ---|path| G_porch
  G_porch ---|path| G_inn_gate
  G_inn_gate ---|path| G_entry_lane
  G_entry_lane ---|path| G_dining_hall
  G_dining_hall ---|path| G_counter
  G_counter ---|path| G_room_lane
  G_room_lane ---|path| G_common_room
  G_dining_hall ---|path| G_hall_east
  G_hall_east ---|path| G_kitchen_entry
  G_kitchen_entry ---|path| G_kitchen
  G_kitchen ---|path| G_wood_lane
  G_wood_lane ---|path| G_wood_shed
  G_dining_hall ---|path| G_table1
  G_dining_hall ---|path| G_table2
  G_dining_hall ---|path| G_table3
```

## Round 2

This round adds 4 cells and 4 connections; existing state is not reset.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | Windmouth Inn and the nearby town | continuous road and inn courtyard | 1 | null | town_lane1, town_lane2, town_market, grain_shop |

| Second-level cell ID | Parent first-level block | Name | Description | Axis coords `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| town_lane1 | storm_inn | east section of the town road | east section of the town road; the physical object is located in this cell | (-4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_lane2 | storm_inn | west section of the town road | west section of the town road; the physical object is located in this cell | (-5, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_market | storm_inn | firewood and grain market | firewood and grain market; the physical object is located in this cell | (-6, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| grain_shop | storm_inn | grain shop | grain shop; the physical object is located in this cell | (-7, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| road_outer__town_lane1 | road_outer | town_lane1 | path | road_outer to town_lane1 | actual adjacent passage | [] | true / true |
| town_lane1__town_lane2 | town_lane1 | town_lane2 | path | town_lane1 to town_lane2 | actual adjacent passage | [] | true / true |
| town_lane2__town_market | town_lane2 | town_market | path | town_lane2 to town_market | actual adjacent passage | [] | true / true |
| town_market__grain_shop | town_market | grain_shop | path | town_market to grain_shop | actual adjacent passage | [] | true / true |

```mermaid
flowchart LR
  G_town_lane1["east section of the town road<br/>town_lane1<br/>(-4, 0)"]
  G_town_lane2["west section of the town road<br/>town_lane2<br/>(-5, 0)"]
  G_town_market["firewood and grain market<br/>town_market<br/>(-6, 0)"]
  G_grain_shop["grain shop<br/>grain_shop<br/>(-7, 0)"]
  G_road_outer ---|path| G_town_lane1
  G_town_lane1 ---|path| G_town_lane2
  G_town_lane2 ---|path| G_town_market
  G_town_market ---|path| G_grain_shop
```

## Round 3

This round adds 12 cells and 13 connections; existing state is not reset.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | Windmouth Inn and the nearby town | continuous road and inn courtyard | 1 | null | trade_lane, timber_shop, brick_shop, yard_lane, material_yard, material_lane, build_site, guest_wing, storehouse, forge, notice_board, extension_wall |

| Second-level cell ID | Parent first-level block | Name | Description | Axis coords `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| trade_lane | storm_inn | material merchants' lane | material merchants' lane; the physical object is located in this cell | (-6, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| timber_shop | storm_inn | timber shop | timber shop; the physical object is located in this cell | (-6, -2) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| brick_shop | storm_inn | brick shop | brick shop; the physical object is located in this cell | (-7, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| yard_lane | storm_inn | material yard entrance | material yard entrance; the physical object is located in this cell | (4, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| material_yard | storm_inn | material yard | material yard; the physical object is located in this cell | (4, 2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| material_lane | storm_inn | shared material lane | shared material lane; the physical object is located in this cell | (3, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| build_site | storm_inn | row-building construction site | row-building construction site; the physical object is located in this cell | (2, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| guest_wing | storm_inn | new guest rooms | new guest rooms; the physical object is located in this cell | (1, 4) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| storehouse | storm_inn | storehouse | storehouse; the physical object is located in this cell | (3, 3) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| forge | storm_inn | blacksmith workshop | blacksmith workshop; the physical object is located in this cell | (5, 2) | workshop | [] | true / true | Assets/terrain/Li/workshop.json |
| notice_board | storm_inn | recruitment notice spot | recruitment notice spot; the physical object is located in this cell | (1, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| extension_wall | storm_inn | new building outer wall | new building outer wall; the physical object is located in this cell | (2, 5) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| town_market__trade_lane | town_market | trade_lane | path | town_market to trade_lane | actual adjacent passage | [] | true / true |
| trade_lane__timber_shop | trade_lane | timber_shop | path | trade_lane to timber_shop | actual adjacent passage | [] | true / true |
| trade_lane__brick_shop | trade_lane | brick_shop | path | trade_lane to brick_shop | actual adjacent passage | [] | true / true |
| kitchen__yard_lane | kitchen | yard_lane | path | kitchen to yard_lane | actual adjacent passage | [] | true / true |
| yard_lane__material_yard | yard_lane | material_yard | path | yard_lane to material_yard | actual adjacent passage | [] | true / true |
| material_yard__material_lane | material_yard | material_lane | path | material_yard to material_lane | actual adjacent passage | [] | true / true |
| material_lane__build_site | material_lane | build_site | path | material_lane to build_site | actual adjacent passage | [] | true / true |
| build_site__guest_wing | build_site | guest_wing | path | build_site to guest_wing | actual adjacent passage | [] | true / true |
| material_lane__storehouse | material_lane | storehouse | path | material_lane to storehouse | actual adjacent passage | [] | true / true |
| material_yard__forge | material_yard | forge | path | material_yard to forge | actual adjacent passage | [] | true / true |
| room_lane__notice_board | room_lane | notice_board | path | room_lane to notice_board | actual adjacent passage | [] | true / true |
| notice_board__build_site | notice_board | build_site | path | notice_board to build_site | actual adjacent passage | [] | true / true |
| notice_board__guest_wing | notice_board | guest_wing | path | notice_board to guest_wing | actual adjacent passage | [] | true / true |

```mermaid
flowchart LR
  G_trade_lane["material merchants' lane<br/>trade_lane<br/>(-6, -1)"]
  G_timber_shop["timber shop<br/>timber_shop<br/>(-6, -2)"]
  G_brick_shop["brick shop<br/>brick_shop<br/>(-7, -1)"]
  G_yard_lane["material yard entrance<br/>yard_lane<br/>(4, 1)"]
  G_material_yard["material yard<br/>material_yard<br/>(4, 2)"]
  G_material_lane["shared material lane<br/>material_lane<br/>(3, 2)"]
  G_build_site["row-building construction site<br/>build_site<br/>(2, 3)"]
  G_guest_wing["new guest rooms<br/>guest_wing<br/>(1, 4)"]
  G_storehouse["storehouse<br/>storehouse<br/>(3, 3)"]
  G_forge["blacksmith workshop<br/>forge<br/>(5, 2)"]
  G_notice_board["recruitment notice spot<br/>notice_board<br/>(1, 3)"]
  G_extension_wall["new building outer wall<br/>extension_wall<br/>(2, 5)"]
  G_town_market ---|path| G_trade_lane
  G_trade_lane ---|path| G_timber_shop
  G_trade_lane ---|path| G_brick_shop
  G_kitchen ---|path| G_yard_lane
  G_yard_lane ---|path| G_material_yard
  G_material_yard ---|path| G_material_lane
  G_material_lane ---|path| G_build_site
  G_build_site ---|path| G_guest_wing
  G_material_lane ---|path| G_storehouse
  G_material_yard ---|path| G_forge
  G_room_lane ---|path| G_notice_board
  G_notice_board ---|path| G_build_site
  G_notice_board ---|path| G_guest_wing
```

## Round 4

This round adds 3 cells and 3 connections; existing state is not reset.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | Windmouth Inn and the nearby town | continuous road and inn courtyard | 1 | null | cargo_lane, rear_yard, stable |

| Second-level cell ID | Parent first-level block | Name | Description | Axis coords `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| cargo_lane | storm_inn | rear-yard cargo lane | rear-yard cargo lane; the physical object is located in this cell | (4, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| rear_yard | storm_inn | cart parked in the rear yard | cart parked in the rear yard; the physical object is located in this cell | (5, 3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| stable | storm_inn | stable thatch shed | stable thatch shed; the physical object is located in this cell | (6, 3) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| storehouse__cargo_lane | storehouse | cargo_lane | path | storehouse to cargo_lane | actual adjacent passage | [] | true / true |
| cargo_lane__rear_yard | cargo_lane | rear_yard | path | cargo_lane to rear_yard | actual adjacent passage | [] | true / true |
| rear_yard__stable | rear_yard | stable | path | rear_yard to stable | actual adjacent passage | [] | true / true |

```mermaid
flowchart LR
  G_cargo_lane["rear-yard cargo lane<br/>cargo_lane<br/>(4, 3)"]
  G_rear_yard["cart parked in the rear yard<br/>rear_yard<br/>(5, 3)"]
  G_stable["stable thatch shed<br/>stable<br/>(6, 3)"]
  G_storehouse ---|path| G_cargo_lane
  G_cargo_lane ---|path| G_rear_yard
  G_rear_yard ---|path| G_stable
```

## Round 5

This round adds 5 cells and 4 connections; existing state is not reset.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| storm_inn | storm_inn_graph | Windmouth Inn and the nearby town | continuous road and inn courtyard | 1 | null | cellar_steps, winter_cellar, water_court, well, well_depth |

| Second-level cell ID | Parent first-level block | Name | Description | Axis coords `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| cellar_steps | storm_inn | cellar access passage | cellar access passage; the physical object is located in this cell | (3, 4) | road | [] | true / true | Assets/terrain/Li/road.json |
| winter_cellar | storm_inn | winter storage cellar | winter storage cellar; the physical object is located in this cell | (3, 5) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| water_court | storm_inn | water tank courtyard | water tank courtyard; the physical object is located in this cell | (5, 1) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| well | storm_inn | water-drawing spot by the well | water-drawing spot by the well; the physical object is located in this cell | (6, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| well_depth | storm_inn | well shaft is not standable | well shaft is not standable; the physical object is located in this cell | (7, 1) | river | [] | true / false | Assets/terrain/Li/river.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| storehouse__cellar_steps | storehouse | cellar_steps | path | storehouse to cellar_steps | actual adjacent passage | [] | true / true |
| cellar_steps__winter_cellar | cellar_steps | winter_cellar | path | cellar_steps to winter_cellar | actual adjacent passage | [] | true / true |
| yard_lane__water_court | yard_lane | water_court | path | yard_lane to water_court | actual adjacent passage | [] | true / true |
| water_court__well | water_court | well | path | water_court to well | actual adjacent passage | [] | true / true |

```mermaid
flowchart LR
  G_cellar_steps["cellar access passage<br/>cellar_steps<br/>(3, 4)"]
  G_winter_cellar["winter storage cellar<br/>winter_cellar<br/>(3, 5)"]
  G_water_court["water tank courtyard<br/>water_court<br/>(5, 1)"]
  G_well["water-drawing spot by the well<br/>well<br/>(6, 1)"]
  G_well_depth["well shaft is not standable<br/>well_depth<br/>(7, 1)"]
  G_storehouse ---|path| G_cellar_steps
  G_cellar_steps ---|path| G_winter_cellar
  G_yard_lane ---|path| G_water_court
  G_water_court ---|path| G_well
```
