# Li_018: Graph breakdown

- Graph root: `machine_shop_graph`; name: Machine shop map; description: Initial empty map for the workshop-lighting case; `asset_path`: `null`
- Initial Graph: all three difficulties contain only the same empty Graph root.

## Round 1

The site is bounded by the west gate, with the loading yard and material store to the west and the main workshop to the east; power generation and water are arranged along the north service strip. First-level blocks use the same scale; walking and carting both move segment by segment along actual passages. The finished-goods store and gauge room have their own doorways; the oil tank bund and the north wall are only visible, non-enterable boundaries. The central hauling road serves the crane, and the south pedestrian corridor bypasses the hauling bay; both routes connect to the machine bay. The three distribution switches are concentrated in the control room, and after lighting the machine and crane circuits may be closed in parallel in the next Step. The coolant pump has a local switch beside the generator set and can also be switched on by remote control from the control room; the pump is actually started at the generator bay. Tool mounting and part measurement happen at the machine station, and the gauge room is used for temperature stabilization and gauge-block comparison. The gate dispatch position is this story's delivery boundary, and off-plant transport is not simulated.

The loading dock is at least two moves from the generator set and at least four from the machine bay. Cells along the way record real travel, without adding an E per cell. All site space is made public in this round, and later rounds add only equipment and story.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| `machine_shop` | `machine_shop_graph` | Machine shop | Loading yard, production bays, service strip and stores inside the perimeter wall | `1` | `null` | `loading_dock`, `gen_set`, `control_room`, `light_grid`, `lathe_bay`, `crane_lane`, `coolant_gallery`, `tool_bench`, `gauge_room`, `material_yard`, `finished_store`, `dispatch_gate`, `logistics_aisle`, `east_walk`, `utility_lane`, `service_court`, `cooling_return`, `yard_parking`, `supply_aisle`, `staff_rest`, `lathe_rear`, `tank_bund`, `north_wall` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `loading_dock` | `machine_shop` | Loading dock | Central loading yard holding the diesel drums and the tool rack | `(0, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `gen_set` | `machine_shop` | Generator bay | Service platform for the generator tank, water tank and the pump's local switch | `(2, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `control_room` | `machine_shop` | Control room | Central operating point for the main panel and the three distribution switches; the room housing the gauge cabinet, where the pump can also be switched on by remote control | `(1, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `light_grid` | `machine_shop` | Lighting area | Lighting service bay and the south pedestrian corridor entrance | `(0, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `lathe_bay` | `machine_shop` | Machine bay | Workstation for cutting, rework, tool mounting and part measurement, including a workpiece table and a machine-side rack | `(3, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `crane_lane` | `machine_shop` | Crane lane | Central hauling bay of the main workshop | `(2, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `coolant_gallery` | `machine_shop` | Coolant gallery | Actual operating point for the valve-group joint and the pressure gauge | `(3, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `tool_bench` | `machine_shop` | Tool bench | Material preparation and tool maintenance space east of the machine | `(4, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `gauge_room` | `machine_shop` | Gauge room | Enclosed room for temperature stabilization and gauge-block comparison | `(1, 2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `material_yard` | `machine_shop` | Material yard | Raw-material stock and return point on the west side | `(-1, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `finished_store` | `machine_shop` | Finished-goods store | Finished-goods receiving and dispatch store on the northwest side | `(-1, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `dispatch_gate` | `machine_shop` | Dispatch gate | Delivery position inside the gate and outside the store; the boundary of in-plant transport | `(-2, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `logistics_aisle` | `machine_shop` | Hauling passage west section | Material-hauling route from the loading dock to the crane bay | `(1, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `east_walk` | `machine_shop` | South corridor east section | Pedestrian corridor from the control room to the machine workstation | `(2, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `utility_lane` | `machine_shop` | North service lane | Generator service and liquid-material cart passage | `(1, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `service_court` | `machine_shop` | Service court in front of the store | Receiving and turning space in front of the loading yard and the finished-goods store | `(0, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `cooling_return` | `machine_shop` | Pipe corridor | Continuous service route from the coolant gallery to the machine bay | `(3, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `yard_parking` | `machine_shop` | Gate waiting bay | Vehicle waiting and turning space in front of the store | `(-2, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `supply_aisle` | `machine_shop` | South stock side road | Personnel branch road from the material yard to the lighting service bay | `(-1, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `staff_rest` | `machine_shop` | Staff rest room | Non-production space beside the south corridor | `(0, 2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `lathe_rear` | `machine_shop` | Machine rear service side road | Equipment rear maintenance branch leading to the tool bench | `(3, 2)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `tank_bund` | `machine_shop` | Oil tank bund | Safety bund north of the generator set is not enterable | `(2, -2)` | `industrial` | `["barrier"]` | `true / false` | `Assets/terrain/Li/workshop.json` |
| `north_wall` | `machine_shop` | North wall | The perimeter wall north of the store cannot be used as a detour | `(-1, -2)` | `industrial` | `["barrier"]` | `true / false` | `Assets/terrain/Li/workshop.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `dock_material` | `loading_dock` | `material_yard` | `road` | Material yard entrance | Material intake road on the west side of the loading yard | `[]` | `true / true` |
| `dock_logistics` | `loading_dock` | `logistics_aisle` | `road` | Hauling road entrance | The loading dock enters the hauling passage | `[]` | `true / true` |
| `logistics_crane` | `logistics_aisle` | `crane_lane` | `road` | Hauling road east section | The hauling passage reaches the crane bay | `[]` | `true / true` |
| `crane_return` | `crane_lane` | `cooling_return` | `road` | Bay east road | From the crane bay to the corridor | `[]` | `true / true` |
| `return_lathe` | `cooling_return` | `lathe_bay` | `road` | Machine bay north entrance | The corridor enters the cutting bay | `[]` | `true / true` |
| `dock_light` | `loading_dock` | `light_grid` | `road` | South corridor entrance | From the loading dock to the lighting bay | `[]` | `true / true` |
| `light_control` | `light_grid` | `control_room` | `door` | Control room west door | The lighting bay enters the control room | `[]` | `true / true` |
| `control_walk` | `control_room` | `east_walk` | `door` | Control room east door | The control room enters the south corridor | `[]` | `true / true` |
| `walk_lathe` | `east_walk` | `lathe_bay` | `road` | Machine bay south entrance | The south corridor enters the cutting bay | `[]` | `true / true` |
| `dock_service` | `loading_dock` | `service_court` | `road` | Store front court entrance | From the loading yard to the service court | `[]` | `true / true` |
| `service_utility` | `service_court` | `utility_lane` | `road` | North lane west section | From the service court to the generator service lane | `[]` | `true / true` |
| `logistics_utility` | `logistics_aisle` | `utility_lane` | `road` | North lane junction | Junction of the hauling road and the service lane | `[]` | `true / true` |
| `utility_gen` | `utility_lane` | `gen_set` | `road` | Generator set entrance | The service lane reaches the generator platform | `[]` | `true / true` |
| `logistics_gen` | `logistics_aisle` | `gen_set` | `road` | Generator set south entrance | Side ramp for pushing liquid material | `[]` | `true / true` |
| `gen_gallery` | `gen_set` | `coolant_gallery` | `road` | Gallery west entrance | The generator platform reaches the valve platform | `[]` | `true / true` |
| `gallery_return` | `coolant_gallery` | `cooling_return` | `road` | Gallery corner | The valve platform reaches the machine corridor | `[]` | `true / true` |
| `lathe_tools` | `lathe_bay` | `tool_bench` | `road` | Tool bench passage | The workstation reaches the east tool space | `[]` | `true / true` |
| `lathe_rear_link` | `lathe_bay` | `lathe_rear` | `road` | Rear service entrance | The workstation reaches the rear maintenance passage | `[]` | `true / true` |
| `rear_tools` | `lathe_rear` | `tool_bench` | `road` | Tooling maintenance opening | The rear service passage reaches the tool bench | `[]` | `true / true` |
| `control_gauge` | `control_room` | `gauge_room` | `door` | Gauge room door | Beside the control room into the temperature-stabilized room | `[]` | `true / true` |
| `light_rest` | `light_grid` | `staff_rest` | `door` | Staff rest door | Beside the lighting bay into the rest room | `[]` | `true / true` |
| `material_south` | `material_yard` | `supply_aisle` | `road` | Material store side door | Personnel branch road on the south side of the material yard | `[]` | `true / true` |
| `south_light` | `supply_aisle` | `light_grid` | `road` | South link road | The stock side road connects to the lighting bay | `[]` | `true / true` |
| `service_store` | `service_court` | `finished_store` | `door` | Finished-goods store receiving door | The service court enters the finished-goods store | `[]` | `true / true` |
| `store_parking` | `finished_store` | `yard_parking` | `door` | Finished-goods store outer door | The store reaches the gate waiting bay | `[]` | `true / true` |
| `parking_dispatch` | `yard_parking` | `dispatch_gate` | `road` | Transfer side road | The waiting bay enters the dispatch position | `[]` | `true / true` |
| `material_dispatch` | `material_yard` | `dispatch_gate` | `road` | Main gate road | The material yard reaches the dispatch position | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph machine_shop ["First-level block: Machine shop"]
    G_loading_dock{{"Loading dock<br/>loading_dock<br/>(0, 0)"}}
    G_gen_set{{"Generator bay<br/>gen_set<br/>(2, -1)"}}
    G_control_room{{"Control room<br/>control_room<br/>(1, 1)"}}
    G_light_grid{{"Lighting area<br/>light_grid<br/>(0, 1)"}}
    G_lathe_bay{{"Machine bay<br/>lathe_bay<br/>(3, 1)"}}
    G_crane_lane{{"Crane lane<br/>crane_lane<br/>(2, 0)"}}
    G_coolant_gallery{{"Coolant gallery<br/>coolant_gallery<br/>(3, -1)"}}
    G_tool_bench{{"Tool bench<br/>tool_bench<br/>(4, 1)"}}
    G_gauge_room{{"Gauge room<br/>gauge_room<br/>(1, 2)"}}
    G_material_yard{{"Material yard<br/>material_yard<br/>(-1, 0)"}}
    G_finished_store{{"Finished-goods store<br/>finished_store<br/>(-1, -1)"}}
    G_dispatch_gate{{"Dispatch gate<br/>dispatch_gate<br/>(-2, 0)"}}
    G_logistics_aisle{{"Hauling passage west section<br/>logistics_aisle<br/>(1, 0)"}}
    G_east_walk{{"South corridor east section<br/>east_walk<br/>(2, 1)"}}
    G_utility_lane{{"North service lane<br/>utility_lane<br/>(1, -1)"}}
    G_service_court{{"Service court in front of the store<br/>service_court<br/>(0, -1)"}}
    G_cooling_return{{"Pipe corridor<br/>cooling_return<br/>(3, 0)"}}
    G_yard_parking{{"Gate waiting bay<br/>yard_parking<br/>(-2, -1)"}}
    G_supply_aisle{{"South stock side road<br/>supply_aisle<br/>(-1, 1)"}}
    G_staff_rest{{"Staff rest room<br/>staff_rest<br/>(0, 2)"}}
    G_lathe_rear{{"Machine rear service side road<br/>lathe_rear<br/>(3, 2)"}}
    G_tank_bund{{"Oil tank bund<br/>tank_bund<br/>(2, -2)"}}
    G_north_wall{{"North wall<br/>north_wall<br/>(-1, -2)"}}
  end
  G_loading_dock ---|road| G_material_yard
  G_loading_dock ---|road| G_logistics_aisle
  G_logistics_aisle ---|road| G_crane_lane
  G_crane_lane ---|road| G_cooling_return
  G_cooling_return ---|road| G_lathe_bay
  G_loading_dock ---|road| G_light_grid
  G_light_grid ---|door| G_control_room
  G_control_room ---|door| G_east_walk
  G_east_walk ---|road| G_lathe_bay
  G_loading_dock ---|road| G_service_court
  G_service_court ---|road| G_utility_lane
  G_logistics_aisle ---|road| G_utility_lane
  G_utility_lane ---|road| G_gen_set
  G_logistics_aisle ---|road| G_gen_set
  G_gen_set ---|road| G_coolant_gallery
  G_coolant_gallery ---|road| G_cooling_return
  G_lathe_bay ---|road| G_tool_bench
  G_lathe_bay ---|road| G_lathe_rear
  G_lathe_rear ---|road| G_tool_bench
  G_control_room ---|door| G_gauge_room
  G_light_grid ---|door| G_staff_rest
  G_material_yard ---|road| G_supply_aisle
  G_supply_aisle ---|road| G_light_grid
  G_service_court ---|door| G_finished_store
  G_finished_store ---|door| G_yard_parking
  G_yard_parking ---|road| G_dispatch_gate
  G_material_yard ---|road| G_dispatch_gate
```

## Round 2

No additions this round. Reuses the already-public full workshop site.

## Round 3

No additions this round. Reuses the already-public full workshop site.

## Round 4

No additions this round. Reuses the already-public full workshop site.

## Round 5

No additions this round. Reuses the already-public full workshop site.
