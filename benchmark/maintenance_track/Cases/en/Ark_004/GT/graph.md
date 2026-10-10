# Ark_004: Graph Breakdown

- Graph root: `sand_relay_graph`; Name: Sandsea Relay Station; Description: Rhodes Island cooperative relay station in the Sargon Sandsea; `asset_path`: `null`
- Initial Graph: all three difficulties contain only the above Graph root, with no first-level district, second-level cell or Connection preset.

## Round 1

The outer yard forms a loop through the north depot front, the central repair and measurement area and the south power rear road, with wall footings and dunes marking the grounds boundary; inside the fort, the entry hall, the signal corridor and the service corridor connect the work rooms. All actual passage follows the Connections; outer walls, steep slopes and protection belts are explicitly non-enterable, and background cells form no extra scoring task.

| First-level district ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `relay_yard` | `sand_relay_graph` | Echo Station Outer Yard | Continuous yard within the sand-plain windbreak walls, containing the depot front, the repair and measurement area and the power rear road | `1.7` | `null` | `sand_nw`, `north_store_wall`, `north_lane`, `lookout_walk`, `north_mast_wall`, `north_sand`, `dune_ne`, `outer_wall_w`, `store`, `loading_apron`, `dispatch`, `forecourt`, `mast_approach`, `east_pad`, `service_gate`, `store_lane`, `repair_lane`, `tool_apron`, `bench`, `aerial_pad`, `east_perimeter`, `southern_dune`, `reserve_yard`, `power_room`, `west_pad`, `cable_walk`, `mast_backroad`, `east_wall`, `south_wall_w`, `spare_apron`, `fuel_store`, `power_apron`, `fort_gate`, `south_patrol`, `south_rubble` |
| `relay_inner` | `sand_relay_graph` | Echo Station Interior | Continuous fort interior made up of the entry hall, signal corridor, work rooms and service corridor | `1.7` | `null` | `fort_wall_nw`, `record_store`, `telegraph`, `signal_bay`, `fort_wall_ne`, `entry_hall`, `north_corridor`, `message_corridor`, `cipher_room`, `cipher_store`, `vestibule`, `crossing`, `inner_court`, `archive_corridor`, `archive_room`, `cooling_room`, `cooling_access`, `service_corridor`, `archive_ante`, `archive_wall`, `fort_wall_sw`, `machine_store`, `rear_passage`, `rear_exit`, `fort_wall_se` |

| Second-level cell ID | Owning first-level district | Name | Description | Axis `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `sand_nw` | `relay_yard` | Northwest Sand Ridge | Impassable sand ridge at the outer edge of the yard | `(0, 0)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `north_store_wall` | `relay_yard` | Storehouse Rear Wall Footing | Windbreak wall footing sealing the north side of the storehouse | `(1, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_lane` | `relay_yard` | North Patrol Road | Walkable patrol road north of the depot front | `(2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `lookout_walk` | `relay_yard` | Lookout Walk | Open-air observation walk behind the dispatch shed | `(3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `north_mast_wall` | `relay_yard` | Mast Yard North Wall | Continuous windbreak wall footing along the north edge of the measurement area | `(4, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_sand` | `relay_yard` | North Sand | Impassable sand covering the ground outside the wall | `(5, 0)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `dune_ne` | `relay_yard` | Northeast Dune | Steep dune at the outer edge of the east grounds | `(6, 0)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `outer_wall_w` | `relay_yard` | Depot West Wall | Closed wall west of the storehouse | `(0, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `store` | `relay_yard` | Storehouse | Stores repair spares and connects to the loading apron and the storehouse rear road | `(1, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `loading_apron` | `relay_yard` | Loading Apron | Front apron outside the storehouse for meeting and transferring supplies | `(2, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `dispatch` | `relay_yard` | Dispatch Shed | Outer-yard handover and dispatch ground on the main front road | `(3, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `forecourt` | `relay_yard` | Repair Forecourt | Open forecourt between the dispatch shed and the repair bench | `(4, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `mast_approach` | `relay_yard` | Aerial North Branch Road | North-side branch of the measurement area splitting off from the forecourt | `(5, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `east_pad` | `relay_yard` | East Measurement Pad | Independent measurement pad for the east grounding meter and the east beacon | `(6, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `service_gate` | `relay_yard` | Depot Side Gate | In-yard side-gate ground connecting the storehouse rear road | `(0, 2)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `store_lane` | `relay_yard` | Store Rear Junction | Junction where the side gate and the storehouse join the power rear road | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `repair_lane` | `relay_yard` | Supply Cross Road | Cross road connecting the loading apron and the repair area | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `tool_apron` | `relay_yard` | Tool Apron | Tool-sorting and transit apron west of the repair bench | `(3, 2)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `bench` | `relay_yard` | Repair Bench | Workbench in the central repair area that receives repair parts | `(4, 2)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `aerial_pad` | `relay_yard` | Aerial Pad | Relay aerial and grounding terminal east of the repair bench | `(5, 2)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `east_perimeter` | `relay_yard` | East Perimeter Walk | Walk connecting the east measurement pad and the aerial back road | `(6, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `southern_dune` | `relay_yard` | Southwest Sand Drift | Impassable sand boundary south of the side gate | `(0, 3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `reserve_yard` | `relay_yard` | Reserve Yard | Spare-supply transit ground on the storehouse rear route, with independent charging spots for the east and west reserve batteries on the power-room side | `(1, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `power_room` | `relay_yard` | Power Room | Test and power-switching room of the southern power area | `(2, 3)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `west_pad` | `relay_yard` | West Measurement Pad | West measurement pad between the power room and the repair area | `(3, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `cable_walk` | `relay_yard` | Cable Walk | Passable cable walk from the west measurement pad to the fort gate | `(4, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `mast_backroad` | `relay_yard` | Aerial Back Road | Road behind the aerial pad connecting the east perimeter and the cable walk | `(5, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `east_wall` | `relay_yard` | East Enclosing Wall Footing | Impassable wall footing at the southeast edge of the measurement area | `(6, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `south_wall_w` | `relay_yard` | South Store Wall Footing | Closed windbreak wall south of the reserve yard | `(0, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `spare_apron` | `relay_yard` | Spare Parts Rear Yard | Rear yard at the west end of the power rear road for temporary stops | `(1, 4)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `fuel_store` | `relay_yard` | Machine Store | Existing machine-materials storage room south of the power room | `(2, 4)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `power_apron` | `relay_yard` | Power Rear Court | Service forecourt between the power room and the fort gate | `(3, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `fort_gate` | `relay_yard` | Fort Gate Outer Plaza | Sole ground entrance from the outer yard to the fort entry hall | `(4, 4)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `south_patrol` | `relay_yard` | Fort Front Patrol Road | Patrol branch outside the fort gate | `(5, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_rubble` | `relay_yard` | Southeast Wall Ruins | Impassable wall remains at the southeast edge of the grounds | `(6, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `fort_wall_nw` | `relay_inner` | Fort Northwest Wall | Thick impassable wall north of the entry hall | `(0, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `record_store` | `relay_inner` | Signal Stationery Store | Existing paper and stationery store beside the north corridor | `(1, 0)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `telegraph` | `relay_inner` | Telegraph Room | Room at the north end of the signal corridor holding the receiver and the station ledger | `(2, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `signal_bay` | `relay_inner` | Line Repair Bay | Line-joint repair space beside the telegraph room | `(3, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `fort_wall_ne` | `relay_inner` | Fort Northeast Wall | Closed wall at the outer edge of the signal area | `(4, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `entry_hall` | `relay_inner` | Entry Hall | Entry hall leading indoors from the outer-yard fort gate | `(0, 1)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `north_corridor` | `relay_inner` | North Corridor | Corridor from the entry hall to the stationery store and the signal area | `(1, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `message_corridor` | `relay_inner` | Signal Corridor | Indoor passage connecting the telegraph room and the cipher room | `(2, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `cipher_room` | `relay_inner` | Cipher Room | Room on the east side of the signal corridor for drafting and sealing sealed orders | `(3, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `cipher_store` | `relay_inner` | Cipher Store | Existing storeroom between the cipher room and the archive room | `(4, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `vestibule` | `relay_inner` | West Vestibule | West vestibule from the entry hall to the cooling machine room | `(0, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `crossing` | `relay_inner` | Fort Crossing | Point where the west and central passages meet | `(1, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `inner_court` | `relay_inner` | Inner Court | Inner court between two fort corridors where people can meet | `(2, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `archive_corridor` | `relay_inner` | Archive Corridor | Work corridor from the cipher area to the archive room | `(3, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `archive_room` | `relay_inner` | Archive Room | Room at the end of the archive corridor storing original sealed orders | `(4, 2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `cooling_room` | `relay_inner` | Cooling Room | Cooling-device room beside the west service corridor | `(0, 3)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `cooling_access` | `relay_inner` | Cooling Rear Corridor | Service passage between the cooling room and the inner court | `(1, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `service_corridor` | `relay_inner` | Service Corridor | Indoor corridor connecting the cooling rear corridor and the archive ante-room | `(2, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `archive_ante` | `relay_inner` | Archive Ante-room | Ante-room between the archive work area and the service corridor | `(3, 3)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `archive_wall` | `relay_inner` | Archive East Wall | Thick impassable wall east of the archive area | `(4, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `fort_wall_sw` | `relay_inner` | Machine Room Outer Wall | Closed wall at the outer edge of the cooling machine room | `(0, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `machine_store` | `relay_inner` | Machine Materials Store | Existing materials closet beside the cooling rear corridor | `(1, 4)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `rear_passage` | `relay_inner` | Rear Passage | Rear passage between the materials store and the archive ante-room | `(2, 4)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `rear_exit` | `relay_inner` | Rear Hall | Rear hall connected only to the indoor corridor with no outer opening | `(3, 4)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `fort_wall_se` | `relay_inner` | Fort Southeast Wall | Closed thick wall around the rear hall | `(4, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `yard_001` | `store` | `loading_apron` | `road` | Storehouse to Loading Apron | Continuous main road from the depot front to the repair area | `[]` | `true / true` |
| `yard_002` | `loading_apron` | `dispatch` | `road` | Loading Apron to Dispatch Shed | Continuous main road from the depot front to the repair area | `[]` | `true / true` |
| `yard_003` | `dispatch` | `forecourt` | `road` | Dispatch Shed to Repair Forecourt | Continuous main road from the depot front to the repair area | `[]` | `true / true` |
| `yard_004` | `forecourt` | `bench` | `road` | Repair Forecourt to Repair Bench | Continuous main road from the depot front to the repair area | `[]` | `true / true` |
| `yard_005` | `store` | `store_lane` | `road` | Storehouse to Store Rear Junction | Independent rear road back to the repair bench via the storehouse rear and the power area | `[]` | `true / true` |
| `yard_006` | `store_lane` | `reserve_yard` | `road` | Store Rear Junction to Reserve Yard | Independent rear road back to the repair bench via the storehouse rear and the power area | `[]` | `true / true` |
| `yard_007` | `reserve_yard` | `power_room` | `road` | Reserve Yard to Power Room | Independent rear road back to the repair bench via the storehouse rear and the power area | `[]` | `true / true` |
| `yard_008` | `power_room` | `west_pad` | `road` | Power Room to West Measurement Pad | Independent rear road back to the repair bench via the storehouse rear and the power area | `[]` | `true / true` |
| `yard_009` | `west_pad` | `cable_walk` | `road` | West Measurement Pad to Cable Walk | Independent rear road back to the repair bench via the storehouse rear and the power area | `[]` | `true / true` |
| `yard_010` | `cable_walk` | `bench` | `road` | Cable Walk to Repair Bench | Independent rear road back to the repair bench via the storehouse rear and the power area | `[]` | `true / true` |
| `yard_011` | `service_gate` | `store_lane` | `road` | Depot Side Gate to Store Rear Junction | Service cross road linking the side gate to the repair area | `[]` | `true / true` |
| `yard_012` | `store_lane` | `repair_lane` | `road` | Store Rear Junction to Supply Cross Road | Service cross road linking the side gate to the repair area | `[]` | `true / true` |
| `yard_013` | `repair_lane` | `tool_apron` | `road` | Supply Cross Road to Tool Apron | Service cross road linking the side gate to the repair area | `[]` | `true / true` |
| `yard_014` | `tool_apron` | `bench` | `road` | Tool Apron to Repair Bench | Service cross road linking the side gate to the repair area | `[]` | `true / true` |
| `yard_015` | `loading_apron` | `repair_lane` | `road` | Loading Apron to Supply Cross Road | Branch from the loading apron to the power area | `[]` | `true / true` |
| `yard_016` | `repair_lane` | `power_room` | `road` | Supply Cross Road to Power Room | Branch from the loading apron to the power area | `[]` | `true / true` |
| `yard_017` | `dispatch` | `tool_apron` | `road` | Dispatch Shed to Tool Apron | Cross branch between the dispatch shed and the west measurement pad | `[]` | `true / true` |
| `yard_018` | `tool_apron` | `west_pad` | `road` | Tool Apron to West Measurement Pad | Cross branch between the dispatch shed and the west measurement pad | `[]` | `true / true` |
| `yard_019` | `loading_apron` | `north_lane` | `road` | Loading Apron to North Patrol Road | Patrol loop north of the front apron | `[]` | `true / true` |
| `yard_020` | `north_lane` | `lookout_walk` | `road` | North Patrol Road to Lookout Walk | Patrol loop north of the front apron | `[]` | `true / true` |
| `yard_021` | `lookout_walk` | `dispatch` | `road` | Lookout Walk to Dispatch Shed | Patrol loop north of the front apron | `[]` | `true / true` |
| `yard_022` | `forecourt` | `mast_approach` | `road` | Repair Forecourt to Aerial North Branch Road | Branch linking the forecourt and the aerial pad to the east measurement pad | `[]` | `true / true` |
| `yard_023` | `mast_approach` | `east_pad` | `road` | Aerial North Branch Road to East Measurement Pad | Branch linking the forecourt and the aerial pad to the east measurement pad | `[]` | `true / true` |
| `yard_024` | `east_pad` | `aerial_pad` | `road` | East Measurement Pad to Aerial Pad | Branch linking the forecourt and the aerial pad to the east measurement pad | `[]` | `true / true` |
| `yard_025` | `aerial_pad` | `bench` | `road` | Aerial Pad to Repair Bench | Branch linking the forecourt and the aerial pad to the east measurement pad | `[]` | `true / true` |
| `yard_026` | `east_pad` | `east_perimeter` | `road` | East Measurement Pad to East Perimeter Walk | East perimeter loop of the measurement area | `[]` | `true / true` |
| `yard_027` | `east_perimeter` | `mast_backroad` | `road` | East Perimeter Walk to Aerial Back Road | East perimeter loop of the measurement area | `[]` | `true / true` |
| `yard_028` | `mast_backroad` | `aerial_pad` | `road` | Aerial Back Road to Aerial Pad | East perimeter loop of the measurement area | `[]` | `true / true` |
| `yard_029` | `cable_walk` | `mast_backroad` | `road` | Cable Walk to Aerial Back Road | Loop between the mast-yard back road and the fort gate outer plaza | `[]` | `true / true` |
| `yard_030` | `mast_backroad` | `south_patrol` | `road` | Aerial Back Road to Fort Front Patrol Road | Loop between the mast-yard back road and the fort gate outer plaza | `[]` | `true / true` |
| `yard_031` | `south_patrol` | `fort_gate` | `road` | Fort Front Patrol Road to Fort Gate Outer Plaza | Loop between the mast-yard back road and the fort gate outer plaza | `[]` | `true / true` |
| `yard_032` | `fort_gate` | `cable_walk` | `road` | Fort Gate Outer Plaza to Cable Walk | Loop between the mast-yard back road and the fort gate outer plaza | `[]` | `true / true` |
| `yard_033` | `reserve_yard` | `spare_apron` | `road` | Reserve Yard to Spare Parts Rear Yard | Service loop from the reserve yard to the machine store | `[]` | `true / true` |
| `yard_034` | `spare_apron` | `fuel_store` | `road` | Spare Parts Rear Yard to Machine Store | Service loop from the reserve yard to the machine store | `[]` | `true / true` |
| `yard_035` | `fuel_store` | `power_room` | `road` | Machine Store to Power Room | Service loop from the reserve yard to the machine store | `[]` | `true / true` |
| `yard_036` | `fuel_store` | `power_apron` | `road` | Machine Store to Power Rear Court | Service passage south of the power area | `[]` | `true / true` |
| `yard_037` | `power_apron` | `west_pad` | `road` | Power Rear Court to West Measurement Pad | Service passage south of the power area | `[]` | `true / true` |
| `yard_038` | `power_apron` | `fort_gate` | `road` | Power Rear Court to Fort Gate Outer Plaza | Power Rear Court to Fort Gate Passage | `[]` | `true / true` |
| `inner_001` | `entry_hall` | `north_corridor` | `door` | Entry Hall to North Corridor | Work passage from the entry hall to the archive area | `[]` | `true / true` |
| `inner_002` | `north_corridor` | `message_corridor` | `door` | North Corridor to Signal Corridor | Work passage from the entry hall to the archive area | `[]` | `true / true` |
| `inner_003` | `message_corridor` | `inner_court` | `door` | Signal Corridor to Inner Court | Work passage from the entry hall to the archive area | `[]` | `true / true` |
| `inner_004` | `inner_court` | `archive_corridor` | `door` | Inner Court to Archive Corridor | Work passage from the entry hall to the archive area | `[]` | `true / true` |
| `inner_005` | `archive_corridor` | `archive_room` | `door` | Archive Corridor to Archive Room | Work passage from the entry hall to the archive area | `[]` | `true / true` |
| `inner_006` | `north_corridor` | `record_store` | `door` | North Corridor to Signal Stationery Store | Stationery store entrance | `[]` | `true / true` |
| `inner_007` | `message_corridor` | `telegraph` | `door` | Signal Corridor to Telegraph Room | Internal passage between the signal room and the lines | `[]` | `true / true` |
| `inner_008` | `telegraph` | `signal_bay` | `door` | Telegraph Room to Line Repair Bay | Internal passage between the signal room and the lines | `[]` | `true / true` |
| `inner_009` | `signal_bay` | `cipher_room` | `door` | Line Repair Bay to Cipher Room | Internal passage between the signal room and the lines | `[]` | `true / true` |
| `inner_010` | `message_corridor` | `cipher_room` | `door` | Signal Corridor to Cipher Room | Doorway passage from the cipher area to the archive room | `[]` | `true / true` |
| `inner_011` | `cipher_room` | `cipher_store` | `door` | Cipher Room to Cipher Store | Doorway passage from the cipher area to the archive room | `[]` | `true / true` |
| `inner_012` | `cipher_store` | `archive_room` | `door` | Cipher Store to Archive Room | Doorway passage from the cipher area to the archive room | `[]` | `true / true` |
| `inner_013` | `entry_hall` | `vestibule` | `door` | Entry Hall to West Vestibule | Loop connecting the inner court to the signal and archive areas | `[]` | `true / true` |
| `inner_014` | `vestibule` | `crossing` | `door` | West Vestibule to Fort Crossing | Loop connecting the inner court to the signal and archive areas | `[]` | `true / true` |
| `inner_015` | `crossing` | `inner_court` | `door` | Fort Crossing to Inner Court | Loop connecting the inner court to the signal and archive areas | `[]` | `true / true` |
| `inner_016` | `archive_corridor` | `cipher_room` | `door` | Archive Corridor to Cipher Room | Loop connecting the inner court to the signal and archive areas | `[]` | `true / true` |
| `inner_017` | `north_corridor` | `crossing` | `door` | North Corridor to Fort Crossing | Loop of the west corridor and the cooling room | `[]` | `true / true` |
| `inner_018` | `crossing` | `cooling_access` | `door` | Fort Crossing to Cooling Rear Corridor | Loop of the west corridor and the cooling room | `[]` | `true / true` |
| `inner_019` | `cooling_access` | `cooling_room` | `door` | Cooling Rear Corridor to Cooling Room | Loop of the west corridor and the cooling room | `[]` | `true / true` |
| `inner_020` | `cooling_room` | `vestibule` | `door` | Cooling Room to West Vestibule | Loop of the west corridor and the cooling room | `[]` | `true / true` |
| `inner_021` | `inner_court` | `service_corridor` | `door` | Inner Court to Service Corridor | Passage from the inner court to the cooling rear corridor | `[]` | `true / true` |
| `inner_022` | `service_corridor` | `cooling_access` | `door` | Service Corridor to Cooling Rear Corridor | Passage from the inner court to the cooling rear corridor | `[]` | `true / true` |
| `inner_023` | `archive_corridor` | `archive_ante` | `door` | Archive Corridor to Archive Ante-room | Corridor of the archive ante-room and the service materials store | `[]` | `true / true` |
| `inner_024` | `archive_ante` | `service_corridor` | `door` | Archive Ante-room to Service Corridor | Corridor of the archive ante-room and the service materials store | `[]` | `true / true` |
| `inner_025` | `service_corridor` | `rear_passage` | `door` | Service Corridor to Rear Passage | Corridor of the archive ante-room and the service materials store | `[]` | `true / true` |
| `inner_026` | `rear_passage` | `machine_store` | `door` | Rear Passage to Machine Materials Store | Corridor of the archive ante-room and the service materials store | `[]` | `true / true` |
| `inner_027` | `machine_store` | `cooling_access` | `door` | Machine Materials Store to Cooling Rear Corridor | Corridor of the archive ante-room and the service materials store | `[]` | `true / true` |
| `inner_028` | `archive_ante` | `rear_exit` | `door` | Archive Ante-room to Rear Hall | Rear hall reconnecting to the service passage | `[]` | `true / true` |
| `inner_029` | `rear_exit` | `rear_passage` | `door` | Rear Hall to Rear Passage | Rear hall reconnecting to the service passage | `[]` | `true / true` |
| `inner_entry` | `fort_gate` | `entry_hall` | `detail` | Fort Entrance | Switch from the fort gate outer plaza into the entry hall | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph relay_yard["Echo Station Outer Yard"]
 G_sand_nw{{"Northwest Sand Ridge<br/>sand_nw<br/>(0, 0)"}}
 G_north_store_wall{{"Storehouse Rear Wall Footing<br/>north_store_wall<br/>(1, 0)"}}
 G_north_lane{{"North Patrol Road<br/>north_lane<br/>(2, 0)"}}
 G_lookout_walk{{"Lookout Walk<br/>lookout_walk<br/>(3, 0)"}}
 G_north_mast_wall{{"Mast Yard North Wall<br/>north_mast_wall<br/>(4, 0)"}}
 G_north_sand{{"North Sand<br/>north_sand<br/>(5, 0)"}}
 G_dune_ne{{"Northeast Dune<br/>dune_ne<br/>(6, 0)"}}
 G_outer_wall_w{{"Depot West Wall<br/>outer_wall_w<br/>(0, 1)"}}
 G_store{{"Storehouse<br/>store<br/>(1, 1)"}}
 G_loading_apron{{"Loading Apron<br/>loading_apron<br/>(2, 1)"}}
 G_dispatch{{"Dispatch Shed<br/>dispatch<br/>(3, 1)"}}
 G_forecourt{{"Repair Forecourt<br/>forecourt<br/>(4, 1)"}}
 G_mast_approach{{"Aerial North Branch Road<br/>mast_approach<br/>(5, 1)"}}
 G_east_pad{{"East Measurement Pad<br/>east_pad<br/>(6, 1)"}}
 G_service_gate{{"Depot Side Gate<br/>service_gate<br/>(0, 2)"}}
 G_store_lane{{"Store Rear Junction<br/>store_lane<br/>(1, 2)"}}
 G_repair_lane{{"Supply Cross Road<br/>repair_lane<br/>(2, 2)"}}
 G_tool_apron{{"Tool Apron<br/>tool_apron<br/>(3, 2)"}}
 G_bench{{"Repair Bench<br/>bench<br/>(4, 2)"}}
 G_aerial_pad{{"Aerial Pad<br/>aerial_pad<br/>(5, 2)"}}
 G_east_perimeter{{"East Perimeter Walk<br/>east_perimeter<br/>(6, 2)"}}
 G_southern_dune{{"Southwest Sand Drift<br/>southern_dune<br/>(0, 3)"}}
 G_reserve_yard{{"Reserve Yard<br/>reserve_yard<br/>(1, 3)"}}
 G_power_room{{"Power Room<br/>power_room<br/>(2, 3)"}}
 G_west_pad{{"West Measurement Pad<br/>west_pad<br/>(3, 3)"}}
 G_cable_walk{{"Cable Walk<br/>cable_walk<br/>(4, 3)"}}
 G_mast_backroad{{"Aerial Back Road<br/>mast_backroad<br/>(5, 3)"}}
 G_east_wall{{"East Enclosing Wall Footing<br/>east_wall<br/>(6, 3)"}}
 G_south_wall_w{{"South Store Wall Footing<br/>south_wall_w<br/>(0, 4)"}}
 G_spare_apron{{"Spare Parts Rear Yard<br/>spare_apron<br/>(1, 4)"}}
 G_fuel_store{{"Machine Store<br/>fuel_store<br/>(2, 4)"}}
 G_power_apron{{"Power Rear Court<br/>power_apron<br/>(3, 4)"}}
 G_fort_gate{{"Fort Gate Outer Plaza<br/>fort_gate<br/>(4, 4)"}}
 G_south_patrol{{"Fort Front Patrol Road<br/>south_patrol<br/>(5, 4)"}}
 G_south_rubble{{"Southeast Wall Ruins<br/>south_rubble<br/>(6, 4)"}}
 end
 subgraph relay_inner["Echo Station Interior"]
 G_fort_wall_nw{{"Fort Northwest Wall<br/>fort_wall_nw<br/>(0, 0)"}}
 G_record_store{{"Signal Stationery Store<br/>record_store<br/>(1, 0)"}}
 G_telegraph{{"Telegraph Room<br/>telegraph<br/>(2, 0)"}}
 G_signal_bay{{"Line Repair Bay<br/>signal_bay<br/>(3, 0)"}}
 G_fort_wall_ne{{"Fort Northeast Wall<br/>fort_wall_ne<br/>(4, 0)"}}
 G_entry_hall{{"Entry Hall<br/>entry_hall<br/>(0, 1)"}}
 G_north_corridor{{"North Corridor<br/>north_corridor<br/>(1, 1)"}}
 G_message_corridor{{"Signal Corridor<br/>message_corridor<br/>(2, 1)"}}
 G_cipher_room{{"Cipher Room<br/>cipher_room<br/>(3, 1)"}}
 G_cipher_store{{"Cipher Store<br/>cipher_store<br/>(4, 1)"}}
 G_vestibule{{"West Vestibule<br/>vestibule<br/>(0, 2)"}}
 G_crossing{{"Fort Crossing<br/>crossing<br/>(1, 2)"}}
 G_inner_court{{"Inner Court<br/>inner_court<br/>(2, 2)"}}
 G_archive_corridor{{"Archive Corridor<br/>archive_corridor<br/>(3, 2)"}}
 G_archive_room{{"Archive Room<br/>archive_room<br/>(4, 2)"}}
 G_cooling_room{{"Cooling Room<br/>cooling_room<br/>(0, 3)"}}
 G_cooling_access{{"Cooling Rear Corridor<br/>cooling_access<br/>(1, 3)"}}
 G_service_corridor{{"Service Corridor<br/>service_corridor<br/>(2, 3)"}}
 G_archive_ante{{"Archive Ante-room<br/>archive_ante<br/>(3, 3)"}}
 G_archive_wall{{"Archive East Wall<br/>archive_wall<br/>(4, 3)"}}
 G_fort_wall_sw{{"Machine Room Outer Wall<br/>fort_wall_sw<br/>(0, 4)"}}
 G_machine_store{{"Machine Materials Store<br/>machine_store<br/>(1, 4)"}}
 G_rear_passage{{"Rear Passage<br/>rear_passage<br/>(2, 4)"}}
 G_rear_exit{{"Rear Hall<br/>rear_exit<br/>(3, 4)"}}
 G_fort_wall_se{{"Fort Southeast Wall<br/>fort_wall_se<br/>(4, 4)"}}
 end
 G_store ---|road| G_loading_apron
 G_loading_apron ---|road| G_dispatch
 G_dispatch ---|road| G_forecourt
 G_forecourt ---|road| G_bench
 G_store ---|road| G_store_lane
 G_store_lane ---|road| G_reserve_yard
 G_reserve_yard ---|road| G_power_room
 G_power_room ---|road| G_west_pad
 G_west_pad ---|road| G_cable_walk
 G_cable_walk ---|road| G_bench
 G_service_gate ---|road| G_store_lane
 G_store_lane ---|road| G_repair_lane
 G_repair_lane ---|road| G_tool_apron
 G_tool_apron ---|road| G_bench
 G_loading_apron ---|road| G_repair_lane
 G_repair_lane ---|road| G_power_room
 G_dispatch ---|road| G_tool_apron
 G_tool_apron ---|road| G_west_pad
 G_loading_apron ---|road| G_north_lane
 G_north_lane ---|road| G_lookout_walk
 G_lookout_walk ---|road| G_dispatch
 G_forecourt ---|road| G_mast_approach
 G_mast_approach ---|road| G_east_pad
 G_east_pad ---|road| G_aerial_pad
 G_aerial_pad ---|road| G_bench
 G_east_pad ---|road| G_east_perimeter
 G_east_perimeter ---|road| G_mast_backroad
 G_mast_backroad ---|road| G_aerial_pad
 G_cable_walk ---|road| G_mast_backroad
 G_mast_backroad ---|road| G_south_patrol
 G_south_patrol ---|road| G_fort_gate
 G_fort_gate ---|road| G_cable_walk
 G_reserve_yard ---|road| G_spare_apron
 G_spare_apron ---|road| G_fuel_store
 G_fuel_store ---|road| G_power_room
 G_fuel_store ---|road| G_power_apron
 G_power_apron ---|road| G_west_pad
 G_power_apron ---|road| G_fort_gate
 G_entry_hall ---|door| G_north_corridor
 G_north_corridor ---|door| G_message_corridor
 G_message_corridor ---|door| G_inner_court
 G_inner_court ---|door| G_archive_corridor
 G_archive_corridor ---|door| G_archive_room
 G_north_corridor ---|door| G_record_store
 G_message_corridor ---|door| G_telegraph
 G_telegraph ---|door| G_signal_bay
 G_signal_bay ---|door| G_cipher_room
 G_message_corridor ---|door| G_cipher_room
 G_cipher_room ---|door| G_cipher_store
 G_cipher_store ---|door| G_archive_room
 G_entry_hall ---|door| G_vestibule
 G_vestibule ---|door| G_crossing
 G_crossing ---|door| G_inner_court
 G_archive_corridor ---|door| G_cipher_room
 G_north_corridor ---|door| G_crossing
 G_crossing ---|door| G_cooling_access
 G_cooling_access ---|door| G_cooling_room
 G_cooling_room ---|door| G_vestibule
 G_inner_court ---|door| G_service_corridor
 G_service_corridor ---|door| G_cooling_access
 G_archive_corridor ---|door| G_archive_ante
 G_archive_ante ---|door| G_service_corridor
 G_service_corridor ---|door| G_rear_passage
 G_rear_passage ---|door| G_machine_store
 G_machine_store ---|door| G_cooling_access
 G_archive_ante ---|door| G_rear_exit
 G_rear_exit ---|door| G_rear_passage
 G_fort_gate ---|detail| G_entry_hall
```

## Round 2

First-level district table, second-level cell table, Connection table: no additions this round. The Graph adjacency diagram follows Round 1.

## Round 3

First-level district table, second-level cell table, Connection table: no additions this round. The Graph adjacency diagram follows Round 1.

## Round 4

First-level district table, second-level cell table, Connection table: no additions this round. The Graph adjacency diagram follows Round 1.

## Round 5

First-level district table, second-level cell table, Connection table: no additions this round. The Graph adjacency diagram follows Round 1.
