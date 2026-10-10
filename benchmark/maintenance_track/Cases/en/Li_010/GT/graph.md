# Li_010: Graph Breakdown

- Graph root: `granite_reach_graph`; name: Granite Reach Station map; description: the complete station area from the woodland quarry slope to the post-road boundary; `asset_path`: `null`
- Initial Graph: all three difficulties preset only the Graph root. The author tables below are the authority for roads and sites, and Connections are the sole basis for cell-by-cell movement; channels and walls are visible but non-enterable obstacles, and adjacency of coordinates does not by itself allow passage.

## Round 1
The terrain and roads around Granite Reach are laid out first; quarrying and charcoal gathering do not happen remotely at the Stock Yard, and the outer end of the main road is where the caravan actually enters and leaves. The Flood Channel cuts the direct shortcut from the Ruined Shed Yard to the woodland, so one must detour by the road beside the well.

| First-level Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | Second-level Cells Added This Round |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | Granite Reach | the woodland, the quarry slope, the station courtyards and the entry/exit post roads | `1` | `null` | `gate_road`, `forecourt`, `stock_yard`, `ruined_yard`, `quarry_approach`, `quarry_face`, `well_court`, `well_point`, `tool_shed`, `woodland_path`, `woodland`, `flood_channel`, `north_road`, `outer_road`, `road_boundary`, `west_wall`, `pasture`, `stable_path` |

| Second-level Cell ID | Owning First-level Block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_road` | `granite_reach` | Station Front Road | open ground before the station where the caravan stops and the signboard is hung | `(0, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `forecourt` | `granite_reach` | East Forecourt | freight-sorting courtyard leading from the station front to the stock yard | `(1, 0)` | `yard` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `stock_yard` | `granite_reach` | Stock Yard | central storage for delivered building materials | `(2, 0)` | `yard` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ruined_yard` | `granite_reach` | Ruined Shed Yard | site of the flood-damaged shed awaiting demolition and the old wood | `(3, 0)` | `ruin` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `quarry_approach` | `granite_reach` | Quarry Approach | stone transport slope climbing around the flood channel | `(4, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `quarry_face` | `granite_reach` | Quarry Face | stone is quarried here and does not appear at the stock yard from nothing | `(5, -2)` | `quarry` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `well_court` | `granite_reach` | Well West Court | public courtyard road toward the well point and stable | `(1, 1)` | `yard` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `well_point` | `granite_reach` | Well Point | junction of the well rig and the road to the woodland | `(2, 1)` | `well` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `tool_shed` | `granite_reach` | Tool Shed | saw-and-chisel repair and the passage before the workshop | `(2, -1)` | `shed` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `woodland_path` | `granite_reach` | Woodland Path | firewood transport passage on the south side of the flood channel | `(3, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `woodland` | `granite_reach` | Firewood Woodland | woodland where charcoal is actually gathered | `(4, 1)` | `woodland` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `flood_channel` | `granite_reach` | Flood Channel | deep channel cut by the flood, impassable without a bridge | `(4, 0)` | `water` | `["obstacle"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `north_road` | `granite_reach` | North Post Road | first stretch of post road leading from the station front to the outside | `(0, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `outer_road` | `granite_reach` | Outer Post Road | outer road used by caravans entering and leaving | `(0, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `road_boundary` | `granite_reach` | Road Boundary | actual stopping place of the caravan before arrival and after departure | `(0, -3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `west_wall` | `granite_reach` | West Wall | continuous wall west of the station front, with no shortcut through it | `(-1, 0)` | `wall` | `["obstacle"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `pasture` | `granite_reach` | West Pasture | existing pasture yard outside the stable | `(-1, 2)` | `pasture` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `stable_path` | `granite_reach` | Stable Path | road branching from the station front toward the main hall and stable | `(0, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_court` | `gate_road` | `forecourt` | `road` | Station front to East Forecourt | freight courtyard road | `[]` | `true / true` |
| `court_stock` | `forecourt` | `stock_yard` | `road` | East Forecourt to Stock Yard | freight courtyard road | `[]` | `true / true` |
| `stock_ruin` | `stock_yard` | `ruined_yard` | `road` | Stock Yard to Ruined Shed Yard | demolition and clearing transport road | `[]` | `true / true` |
| `ruin_slope` | `ruined_yard` | `quarry_approach` | `road` | Ruined Shed Yard to Approach | climb along the north side of the flood channel | `[]` | `true / true` |
| `slope_quarry` | `quarry_approach` | `quarry_face` | `road` | Approach to Quarry Face | quarry transport slope | `[]` | `true / true` |
| `stock_well` | `stock_yard` | `well_point` | `road` | Stock Yard to Well Point | road beside the well | `[]` | `true / true` |
| `well_to_court` | `well_point` | `well_court` | `road` | Well Point to Well West Court | courtyard road | `[]` | `true / true` |
| `wellcourt_forecourt` | `well_court` | `forecourt` | `road` | Well West Court to East Forecourt | courtyard road | `[]` | `true / true` |
| `stock_tools` | `stock_yard` | `tool_shed` | `road` | Stock Yard to Tool Shed | workshop front road | `[]` | `true / true` |
| `well_forestpath` | `well_point` | `woodland_path` | `road` | Well Point to Woodland Path | detour road on the south side of the flood channel | `[]` | `true / true` |
| `forestpath_forest` | `woodland_path` | `woodland` | `road` | Woodland Path to Woodland | firewood transport road | `[]` | `true / true` |
| `gate_north` | `gate_road` | `north_road` | `road` | Station front to North Post Road | main entry and exit road | `[]` | `true / true` |
| `north_outer` | `north_road` | `outer_road` | `road` | North Post Road to Outer Post Road | main entry and exit road | `[]` | `true / true` |
| `outer_boundary` | `outer_road` | `road_boundary` | `road` | Outer Post Road to Boundary | main entry and exit road | `[]` | `true / true` |
| `gate_stablepath` | `gate_road` | `stable_path` | `road` | Station front to Stable Path | southbound road within the compound | `[]` | `true / true` |
| `stablepath_wellcourt` | `stable_path` | `well_court` | `road` | Stable Path to Well West Court | cross courtyard road | `[]` | `true / true` |
| `stablepath_pasture` | `stable_path` | `pasture` | `road` | Stable Path to Pasture | pasture road | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["First-level Block: Granite Reach"]
    G_flood_channel{{"Flood Channel<br/>flood_channel<br/>(4, 0)"}}
    G_forecourt{{"East Forecourt<br/>forecourt<br/>(1, 0)"}}
    G_gate_road{{"Station Front Road<br/>gate_road<br/>(0, 0)"}}
    G_north_road{{"North Post Road<br/>north_road<br/>(0, -1)"}}
    G_outer_road{{"Outer Post Road<br/>outer_road<br/>(0, -2)"}}
    G_pasture{{"West Pasture<br/>pasture<br/>(-1, 2)"}}
    G_quarry_approach{{"Quarry Approach<br/>quarry_approach<br/>(4, -1)"}}
    G_quarry_face{{"Quarry Face<br/>quarry_face<br/>(5, -2)"}}
    G_road_boundary{{"Road Boundary<br/>road_boundary<br/>(0, -3)"}}
    G_ruined_yard{{"Ruined Shed Yard<br/>ruined_yard<br/>(3, 0)"}}
    G_stable_path{{"Stable Path<br/>stable_path<br/>(0, 1)"}}
    G_stock_yard{{"Stock Yard<br/>stock_yard<br/>(2, 0)"}}
    G_tool_shed{{"Tool Shed<br/>tool_shed<br/>(2, -1)"}}
    G_well_court{{"Well West Court<br/>well_court<br/>(1, 1)"}}
    G_well_point{{"Well Point<br/>well_point<br/>(2, 1)"}}
    G_west_wall{{"West Wall<br/>west_wall<br/>(-1, 0)"}}
    G_woodland{{"Firewood Woodland<br/>woodland<br/>(4, 1)"}}
    G_woodland_path{{"Woodland Path<br/>woodland_path<br/>(3, 1)"}}
  end
  G_gate_road ---|road| G_forecourt
  G_forecourt ---|road| G_stock_yard
  G_stock_yard ---|road| G_ruined_yard
  G_ruined_yard ---|road| G_quarry_approach
  G_quarry_approach ---|road| G_quarry_face
  G_stock_yard ---|road| G_well_point
  G_well_point ---|road| G_well_court
  G_well_court ---|road| G_forecourt
  G_stock_yard ---|road| G_tool_shed
  G_well_point ---|road| G_woodland_path
  G_woodland_path ---|road| G_woodland
  G_gate_road ---|road| G_north_road
  G_north_road ---|road| G_outer_road
  G_outer_road ---|road| G_road_boundary
  G_gate_road ---|road| G_stable_path
  G_stable_path ---|road| G_well_court
  G_stable_path ---|road| G_pasture
```

## Round 2
The workshop, kiln works and Freight Depot unfold along the existing logistics courtyard roads, and long direct edges between task points do not replace roads.

| First-level Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | Second-level Cells Added This Round |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | Granite Reach | the woodland, the quarry slope, the station courtyards and the entry/exit post roads | `1` | `null` | `sawmill`, `mill_approach`, `kiln_path`, `kiln`, `freight_depot` |

| Second-level Cell ID | Owning First-level Block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `sawmill` | `granite_reach` | Sawmill | source of old-wood processing and wooden goods | `(2, -2)` | `workshop` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `mill_approach` | `granite_reach` | Mill East Approach | connecting road between the workshop and the kiln path | `(3, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `kiln_path` | `granite_reach` | Kiln Path | junction of the kiln and the quarry transport road | `(4, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `kiln` | `granite_reach` | Kiln | source of actual fuel consumption and fired bricks | `(4, -3)` | `kiln` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `freight_depot` | `granite_reach` | Freight Depot | actual storage site with a depot capacity of thirty items | `(1, -1)` | `depot` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `tools_mill` | `tool_shed` | `sawmill` | `road` | Tool Shed to Sawmill | workshop road | `[]` | `true / true` |
| `mill_to_approach` | `sawmill` | `mill_approach` | `road` | Sawmill to Mill East Approach | workshop road | `[]` | `true / true` |
| `approach_kilnpath` | `mill_approach` | `kiln_path` | `road` | Mill East Approach to Kiln Path | building-material transport road | `[]` | `true / true` |
| `kilnpath_quarrypath` | `kiln_path` | `quarry_approach` | `road` | Kiln Path to Quarry Approach | slope connecting segment | `[]` | `true / true` |
| `kilnpath_kiln` | `kiln_path` | `kiln` | `road` | Kiln Path to Kiln | road before the kiln | `[]` | `true / true` |
| `depot_court` | `freight_depot` | `forecourt` | `road` | Freight Depot to East Forecourt | unloading transport road | `[]` | `true / true` |
| `depot_gate` | `freight_depot` | `gate_road` | `road` | Freight Depot to Station Front | unloading transport road | `[]` | `true / true` |
| `depot_tools` | `freight_depot` | `tool_shed` | `road` | Freight Depot to Tool Shed | logistics cross road | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["First-level Block: Granite Reach"]
    G_forecourt{{"East Forecourt (existing)<br/>forecourt<br/>(1, 0)"}}
    G_freight_depot{{"Freight Depot<br/>freight_depot<br/>(1, -1)"}}
    G_gate_road{{"Station Front Road (existing)<br/>gate_road<br/>(0, 0)"}}
    G_kiln{{"Kiln<br/>kiln<br/>(4, -3)"}}
    G_kiln_path{{"Kiln Path<br/>kiln_path<br/>(4, -2)"}}
    G_mill_approach{{"Mill East Approach<br/>mill_approach<br/>(3, -2)"}}
    G_quarry_approach{{"Quarry Approach (existing)<br/>quarry_approach<br/>(4, -1)"}}
    G_sawmill{{"Sawmill<br/>sawmill<br/>(2, -2)"}}
    G_tool_shed{{"Tool Shed (existing)<br/>tool_shed<br/>(2, -1)"}}
  end
  G_tool_shed ---|road| G_sawmill
  G_sawmill ---|road| G_mill_approach
  G_mill_approach ---|road| G_kiln_path
  G_kiln_path ---|road| G_quarry_approach
  G_kiln_path ---|road| G_kiln
  G_freight_depot ---|road| G_forecourt
  G_freight_depot ---|road| G_gate_road
  G_freight_depot ---|road| G_tool_shed
```

## Round 3
The stable and the main hall unfold along the existing south courtyard road.

| First-level Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | Second-level Cells Added This Round |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | Granite Reach | the woodland, the quarry slope, the station courtyards and the entry/exit post roads | `1` | `null` | `stable`, `hall_front`, `east_stable_lane` |

| Second-level Cell ID | Owning First-level Block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `stable` | `granite_reach` | New Stable | construction site and stable housing six horses | `(0, 2)` | `stable` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `hall_front` | `granite_reach` | Hall Front | place of the reopening and the banquet | `(-1, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `east_stable_lane` | `granite_reach` | East Stable Lane | transport road from the stable to the stock yard and the later shed site | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `stablepath_stable` | `stable_path` | `stable` | `road` | Stable Path to Stable | horse-leading road into the stable | `[]` | `true / true` |
| `stable_pasture` | `stable` | `pasture` | `road` | Stable to Pasture | pasture road | `[]` | `true / true` |
| `stable_wellcourt` | `stable` | `well_court` | `road` | Stable to Well West Court | stable courtyard road | `[]` | `true / true` |
| `stablepath_hall` | `stable_path` | `hall_front` | `road` | Stable Path to Hall Front | enter the main hall around the south end of the west wall | `[]` | `true / true` |
| `hall_pasture` | `hall_front` | `pasture` | `road` | Hall Front to Pasture | west courtyard passage | `[]` | `true / true` |
| `stable_eastlane` | `stable` | `east_stable_lane` | `road` | Stable to East Stable Lane | building-material road | `[]` | `true / true` |
| `eastlane_well` | `east_stable_lane` | `well_point` | `road` | East Stable Lane to Well Point | building-material road | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["First-level Block: Granite Reach"]
    G_east_stable_lane{{"East Stable Lane<br/>east_stable_lane<br/>(1, 2)"}}
    G_hall_front{{"Hall Front<br/>hall_front<br/>(-1, 1)"}}
    G_pasture{{"West Pasture (existing)<br/>pasture<br/>(-1, 2)"}}
    G_stable{{"New Stable<br/>stable<br/>(0, 2)"}}
    G_stable_path{{"Stable Path (existing)<br/>stable_path<br/>(0, 1)"}}
    G_well_court{{"Well West Court (existing)<br/>well_court<br/>(1, 1)"}}
    G_well_point{{"Well Point (existing)<br/>well_point<br/>(2, 1)"}}
  end
  G_stable_path ---|road| G_stable
  G_stable ---|road| G_pasture
  G_stable ---|road| G_well_court
  G_stable_path ---|road| G_hall_front
  G_hall_front ---|road| G_pasture
  G_stable ---|road| G_east_stable_lane
  G_east_stable_lane ---|road| G_well_point
```

## Round 4
The kitchen sits in the Freight Depot's back yard, and winter grain is delivered along the back-yard roads.

| First-level Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | Second-level Cells Added This Round |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | Granite Reach | the woodland, the quarry slope, the station courtyards and the entry/exit post roads | `1` | `null` | `kitchen_yard` |

| Second-level Cell ID | Owning First-level Block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `kitchen_yard` | `granite_reach` | Kitchen Yard | separate winter grain store divided from the depot by a back yard | `(1, -2)` | `yard` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `depot_kitchen` | `freight_depot` | `kitchen_yard` | `road` | Freight Depot to Kitchen Yard | back-yard road used only for winter grain | `[]` | `true / true` |
| `kitchen_mill` | `kitchen_yard` | `sawmill` | `road` | Kitchen Yard to Sawmill | back-yard passage | `[]` | `true / true` |
| `kitchen_outerroad` | `kitchen_yard` | `outer_road` | `road` | Kitchen Yard to Outer Post Road | outer back-yard road | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["First-level Block: Granite Reach"]
    G_freight_depot{{"Freight Depot (existing)<br/>freight_depot<br/>(1, -1)"}}
    G_kitchen_yard{{"Kitchen Yard<br/>kitchen_yard<br/>(1, -2)"}}
    G_outer_road{{"Outer Post Road (existing)<br/>outer_road<br/>(0, -2)"}}
    G_sawmill{{"Sawmill (existing)<br/>sawmill<br/>(2, -2)"}}
  end
  G_freight_depot ---|road| G_kitchen_yard
  G_kitchen_yard ---|road| G_sawmill
  G_kitchen_yard ---|road| G_outer_road
```

## Round 5
The Fodder Shed stands at the end of the East Stable Lane, south of the Well Point, and is supplied along existing roads rather than connected directly to the distant Stock Yard.

| First-level Block ID | Graph Root ID | Name | Description | `cell_size` | `asset_path` | Second-level Cells Added This Round |
| --- | --- | --- | --- | --- | --- | --- |
| `granite_reach` | `granite_reach_graph` | Granite Reach | the woodland, the quarry slope, the station courtyards and the entry/exit post roads | `1` | `null` | `fodder_shed` |

| Second-level Cell ID | Owning First-level Block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `fodder_shed` | `granite_reach` | Fodder Shed site | construction site of the fodder shed's stonework, brickwork and ironwork east of the stable | `(2, 2)` | `shed` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `eastlane_fodder` | `east_stable_lane` | `fodder_shed` | `road` | East Stable Lane to Fodder Shed site | fodder building-material transport road | `[]` | `true / true` |
| `well_fodder` | `well_point` | `fodder_shed` | `road` | Well Point to Fodder Shed site | road on the north side of the construction site | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph granite_reach ["First-level Block: Granite Reach"]
    G_east_stable_lane{{"East Stable Lane (existing)<br/>east_stable_lane<br/>(1, 2)"}}
    G_fodder_shed{{"Fodder Shed site<br/>fodder_shed<br/>(2, 2)"}}
    G_well_point{{"Well Point (existing)<br/>well_point<br/>(2, 1)"}}
  end
  G_east_stable_lane ---|road| G_fodder_shed
  G_well_point ---|road| G_fodder_shed
```
