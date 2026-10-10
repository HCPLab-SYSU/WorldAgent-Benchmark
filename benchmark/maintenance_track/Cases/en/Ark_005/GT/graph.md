# Ark_005: Graph Breakdown

- Graph root: `root_greenhouse_graph`; name: Underground Greenhouse; description: A Rhodes Island cooperative greenhouse on the lower level of a decommissioned mobile city; `asset_path`: `null`
- Initial Graph: all three difficulties contain only the above Graph root, with no preset first-level block, second-level cell or Connection.

## Round 1

The surface warehouses and the medical handover area are joined by a continuous loading road and forecourt walk, with the exposed-pipe Electric Room on the south branch; the underground main corridor places the east bed and the Nursery on the clean transport direction, while the west bed's front gate and waste side path lead to the main corridor and the isolation locker respectively. All actual passage is governed by Connections; the outer walls, steep drops and enclosure belts are explicitly impassable, and background cells do not constitute additional scoring tasks.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `service` | `root_greenhouse_graph` | Surface Service Area | Surface area linking storage loading, medical handover and the heating machine room via the forecourt walk and the south branch | `1.7` | `null` | `service_outer_w`, `seed_store`, `clean_loading`, `store_walk`, `med_corner`, `service_outer_ne`, `drain_w`, `supply_room`, `handover_hall`, `service_court`, `medical_walk`, `seedling_station`, `service_gate`, `supply_lane`, `cable_walk`, `electric_room`, `delivery_walk`, `receiving_apron`, `service_rock_w`, `cargo_apron`, `machine_entry`, `boiler_wall`, `delivery_court`, `station_veranda`, `service_outer_sw`, `south_bank`, `machinery_fence`, `maintenance_passage`, `south_walk`, `service_outer_se` |
| `cultivation` | `root_greenhouse_graph` | Underground Cultivation Zone | Underground space formed by the north entry main corridor, the separating old beds, the clean nursery room and the southwest waste storage side path | `1.7` | `null` | `retaining_nw`, `west_service_vestibule`, `inspection_corridor`, `lower_entry`, `east_service_bay`, `retaining_ne`, `west_wall`, `observation_niche`, `central_north`, `sample_walk`, `east_bed`, `east_walk`, `waste_wall`, `west_bed`, `central_walk`, `clean_approach`, `nursery`, `nursery_store`, `waste_alcove`, `waste_transfer`, `locker_room`, `clean_south`, `nursery_service`, `nursery_wall`, `waste_boundary`, `waste_waiting`, `service_return`, `south_corridor`, `humidity_bay`, `retaining_se` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `service_outer_w` | `service` | Surface Northwest Retaining Wall | Impassable city-body wall at the northwest outer edge of the service zone | `(0, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `seed_store` | `service` | Clean Seed Storehouse | Clean warehouse in the northwest storage area holding the original clean seed lot | `(1, 0)` | `warehouse` | `["clean"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `clean_loading` | `service` | Seed Store Loading Apron | Loading yard between the clean seed storehouse and the north walk | `(2, 0)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `store_walk` | `service` | Store-Medical Walk | North walk from the storage area to the medical corner | `(3, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `med_corner` | `service` | Medical Corner | Surface northeast location for sample testing and temperature records | `(4, 0)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `service_outer_ne` | `service` | Surface Northeast Retaining Wall | Impassable city-body wall at the outer edge of the medical corner | `(5, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `drain_w` | `service` | West Drainage Scarp | Impassable drainage drop west of the warehouse area | `(0, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `supply_room` | `service` | Supply Room | Room south of the clean seed storehouse storing respirators | `(1, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `handover_hall` | `service` | Handover Hall | Handover hall where the storage forecourt meets the lower entry | `(2, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `service_court` | `service` | Service Court | Forecourt spreading from the handover hall toward the medical and seedling directions | `(3, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `medical_walk` | `service` | Medical-Seedling Walk | Surface walk between the medical corner and the seedling station | `(4, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `seedling_station` | `service` | Seedling Station | Clean area east of the service zone receiving healthy seedlings | `(5, 1)` | `plaza` | `["clean"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `service_gate` | `service` | Supply Side Gate Apron | Gate apron west of the service zone entering the supply road | `(0, 2)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `supply_lane` | `service` | Supply Back Lane | Road between the side gate, the supply room and the loading back apron | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `cable_walk` | `service` | Machine Front Walk | Maintenance branch from the handover hall to the electric room | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `electric_room` | `service` | Electric Room | Interlayer heating equipment room in the south machine area | `(3, 2)` | `industrial` | `["machine_room"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `delivery_walk` | `service` | East Delivery Walk | Walk from the service court to the seedling receiving outer area | `(4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `receiving_apron` | `service` | Seedling Receiving Apron | Outer staging area south of the seedling station | `(5, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `service_rock_w` | `service` | Southwest City-Body Section | Impassable city-body section west of the supply back apron | `(0, 3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `cargo_apron` | `service` | Supply Back Apron | Back apron south of the supply room for staging and passage | `(1, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `machine_entry` | `service` | Machine Branch Junction | Junction where the supply back apron connects to the electric room | `(2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `boiler_wall` | `service` | Machine Room Partition | Impassable duct-shaft partition south of the electric room | `(3, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `delivery_court` | `service` | Southeast Outer Court | Detour court outside the east delivery walk | `(4, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `station_veranda` | `service` | Seedling Outer Veranda | Passable outer veranda south of the seedling receiving apron | `(5, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `service_outer_sw` | `service` | Southwest Retaining Wall | Enclosing wall at the outer edge of the supply area | `(0, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `south_bank` | `service` | South Bank Drop | Impassable city-body drop outside the supply back apron | `(1, 4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `machinery_fence` | `service` | Duct Shaft Fence | Impassable duct-shaft enclosure south of the machine room | `(2, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `maintenance_passage` | `service` | Southeast Maintenance Corner | Maintenance corner east of the machine room partition connecting to the outer court | `(3, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_walk` | `service` | South End Walk | End walk between the southeast outer court and the seedling outer veranda | `(4, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `service_outer_se` | `service` | Southeast Retaining Wall | Enclosing wall at the end of the seedling receiving outer area | `(5, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `retaining_nw` | `cultivation` | Underground Northwest Retaining Wall | Impassable underground retaining wall north of the old beds | `(0, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `west_service_vestibule` | `cultivation` | West Inspection Vestibule | Small observation vestibule at the end of the north inspection corridor | `(1, 0)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `inspection_corridor` | `cultivation` | North Inspection Corridor | Inspection passage laid along the north side of the underground rooms | `(2, 0)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `lower_entry` | `cultivation` | Lower Entry Hall | Entry hall leading from the surface handover hall down to the underground | `(3, 0)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_service_bay` | `cultivation` | East Service Bay | Existing equipment bay east of the underground entry | `(4, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `retaining_ne` | `cultivation` | Underground Northeast Retaining Wall | Enclosing retaining wall outside the service bay | `(5, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `west_wall` | `cultivation` | West Wall of the Old Bed | Thick enclosing wall at the outer edge of the west rooms | `(0, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `observation_niche` | `cultivation` | Partition Observation Niche | Connects only to the North Inspection Corridor; adjacent to the west bed across a partition but not interconnected | `(1, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `central_north` | `cultivation` | North Section of Main Corridor | Passage connecting the North Inspection Corridor and the Central Walk | `(2, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `sample_walk` | `cultivation` | East Bed Front Walk | Front walk leading from the underground entry to the east bed | `(3, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_bed` | `cultivation` | East Old Bed | Old cultivation plot on the east side, free of spores | `(4, 1)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Ark/farmland.json` |
| `east_walk` | `cultivation` | East Inspection Corridor | Maintenance corridor between the east bed and the nursery store | `(5, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `waste_wall` | `cultivation` | Waste Side Wall | Impassable retaining wall west of the west bed | `(0, 2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `west_bed` | `cultivation` | West Old Bed | Spore contamination source plot; its front gate meets the main corridor and its side path meets the waste line | `(1, 2)` | `farmland` | `["contaminated_source"]` | `true / true` | `Assets/terrain/Ark/farmland.json` |
| `central_walk` | `cultivation` | Central Walk | Main walk separately linking the west bed front gate, the east bed and the storage area | `(2, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `clean_approach` | `cultivation` | Nursery Approach | Access passage between the main corridor and the east nursery | `(3, 2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `nursery` | `cultivation` | Nursery | Clean room holding two seedling trays east of the main corridor | `(4, 2)` | `farmland` | `["clean"]` | `true / true` | `Assets/terrain/Ark/farmland.json` |
| `nursery_store` | `cultivation` | Nursery Store | Existing substrate storage closet east of the nursery | `(5, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `waste_alcove` | `cultivation` | Waste Alcove | First waste-bag transfer alcove of the west bed side path | `(0, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `waste_transfer` | `cultivation` | Waste Transfer Corridor | Continuous side path from the waste alcove to the locker room | `(1, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `locker_room` | `cultivation` | Locker Room | Room of the fixed isolation locker in the southwest storage area | `(2, 3)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `clean_south` | `cultivation` | Nursery South Corridor | Passage outside the storage area leading to the nursery service corridor | `(3, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `nursery_service` | `cultivation` | Nursery Service Corridor | Passage behind the nursery connecting the south corridor and the service bay | `(4, 3)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `nursery_wall` | `cultivation` | Nursery Southeast Wall | Enclosing wall at the outer edge of the nursery work area | `(5, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `waste_boundary` | `cultivation` | Waste Line Outer Wall | Impassable retaining wall south of the waste alcove | `(0, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `waste_waiting` | `cultivation` | Side Path Buffer | Stop-off buffer south of the waste transfer corridor | `(1, 4)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `service_return` | `cultivation` | Storage Return Corridor | Logistics loop between the locker room and the southern corridor | `(2, 4)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `south_corridor` | `cultivation` | South Underground Corridor | South corridor between the storage back path and the nursery equipment area | `(3, 4)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `humidity_bay` | `cultivation` | Humidity Bay | Existing humidity-control equipment space beside the nursery service corridor | `(4, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `retaining_se` | `cultivation` | Underground Southeast Retaining Wall | Enclosing retaining wall at the outer edge of the humidity area | `(5, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `service_001` | `seed_store` | `clean_loading` | `road` | Clean Seed Storehouse to Seed Store Loading Apron | North main road from storage to the medical-seedling area | `[]` | `true / true` |
| `service_002` | `clean_loading` | `store_walk` | `road` | Seed Store Loading Apron to Store-Medical Walk | North main road from storage to the medical-seedling area | `[]` | `true / true` |
| `service_003` | `store_walk` | `med_corner` | `road` | Store-Medical Walk to Medical Corner | North main road from storage to the medical-seedling area | `[]` | `true / true` |
| `service_004` | `med_corner` | `medical_walk` | `road` | Medical Corner to Medical-Seedling Walk | North main road from storage to the medical-seedling area | `[]` | `true / true` |
| `service_005` | `medical_walk` | `seedling_station` | `road` | Medical-Seedling Walk to Seedling Station | North main road from storage to the medical-seedling area | `[]` | `true / true` |
| `service_006` | `seed_store` | `supply_room` | `road` | Clean Seed Storehouse to Supply Room | Supply room connects to the medical direction via the handover forecourt | `[]` | `true / true` |
| `service_007` | `supply_room` | `handover_hall` | `road` | Supply Room to Handover Hall | Supply room connects to the medical direction via the handover forecourt | `[]` | `true / true` |
| `service_008` | `handover_hall` | `service_court` | `road` | Handover Hall to Service Court | Supply room connects to the medical direction via the handover forecourt | `[]` | `true / true` |
| `service_009` | `service_court` | `medical_walk` | `road` | Service Court to Medical-Seedling Walk | Supply room connects to the medical direction via the handover forecourt | `[]` | `true / true` |
| `service_010` | `clean_loading` | `handover_hall` | `road` | Seed Store Loading Apron to Handover Hall | Seed store loading yard enters the handover hall | `[]` | `true / true` |
| `service_011` | `store_walk` | `service_court` | `road` | Store-Medical Walk to Service Court | Branch road between the north walk and the service court | `[]` | `true / true` |
| `service_012` | `service_gate` | `supply_lane` | `road` | Supply Side Gate Apron to Supply Back Lane | Road from the supply side gate to the supply room | `[]` | `true / true` |
| `service_013` | `supply_lane` | `supply_room` | `road` | Supply Back Lane to Supply Room | Road from the supply side gate to the supply room | `[]` | `true / true` |
| `service_014` | `supply_lane` | `cable_walk` | `road` | Supply Back Lane to Machine Front Walk | Supply back lane connects to the handover hall | `[]` | `true / true` |
| `service_015` | `cable_walk` | `handover_hall` | `road` | Machine Front Walk to Handover Hall | Supply back lane connects to the handover hall | `[]` | `true / true` |
| `service_016` | `supply_lane` | `cargo_apron` | `road` | Supply Back Lane to Supply Back Apron | Logistics maintenance branch of the electric room | `[]` | `true / true` |
| `service_017` | `cargo_apron` | `machine_entry` | `road` | Supply Back Apron to Machine Branch Junction | Logistics maintenance branch of the electric room | `[]` | `true / true` |
| `service_018` | `machine_entry` | `cable_walk` | `road` | Machine Branch Junction to Machine Front Walk | Logistics maintenance branch of the electric room | `[]` | `true / true` |
| `service_019` | `cable_walk` | `electric_room` | `road` | Machine Front Walk to Electric Room | Logistics maintenance branch of the electric room | `[]` | `true / true` |
| `service_020` | `electric_room` | `service_court` | `road` | Electric Room to Service Court | Logistics maintenance branch of the electric room | `[]` | `true / true` |
| `service_021` | `electric_room` | `delivery_walk` | `road` | Electric Room to East Delivery Walk | Branch connecting the machine room to the east walk | `[]` | `true / true` |
| `service_022` | `delivery_walk` | `medical_walk` | `road` | East Delivery Walk to Medical-Seedling Walk | Branch connecting the machine room to the east walk | `[]` | `true / true` |
| `service_023` | `delivery_walk` | `receiving_apron` | `road` | East Delivery Walk to Seedling Receiving Apron | Outer passage from the east walk to the seedling station | `[]` | `true / true` |
| `service_024` | `receiving_apron` | `seedling_station` | `road` | Seedling Receiving Apron to Seedling Station | Outer passage from the east walk to the seedling station | `[]` | `true / true` |
| `service_025` | `delivery_walk` | `delivery_court` | `road` | East Delivery Walk to Southeast Outer Court | Loop through the southeast outer court of the seedling receiving area | `[]` | `true / true` |
| `service_026` | `delivery_court` | `station_veranda` | `road` | Southeast Outer Court to Seedling Outer Veranda | Loop through the southeast outer court of the seedling receiving area | `[]` | `true / true` |
| `service_027` | `station_veranda` | `receiving_apron` | `road` | Seedling Outer Veranda to Seedling Receiving Apron | Loop through the southeast outer court of the seedling receiving area | `[]` | `true / true` |
| `service_028` | `delivery_court` | `maintenance_passage` | `road` | Southeast Outer Court to Southeast Maintenance Corner | Loop between the southeast maintenance corner and the end walk | `[]` | `true / true` |
| `service_029` | `maintenance_passage` | `south_walk` | `road` | Southeast Maintenance Corner to South End Walk | Loop between the southeast maintenance corner and the end walk | `[]` | `true / true` |
| `service_030` | `south_walk` | `station_veranda` | `road` | South End Walk to Seedling Outer Veranda | Loop between the southeast maintenance corner and the end walk | `[]` | `true / true` |
| `grow_001` | `lower_entry` | `inspection_corridor` | `door` | Lower Entry Hall to North Inspection Corridor | Loop between the north entry and the inspection passage | `[]` | `true / true` |
| `grow_002` | `inspection_corridor` | `west_service_vestibule` | `door` | North Inspection Corridor to West Inspection Vestibule | Loop between the north entry and the inspection passage | `[]` | `true / true` |
| `grow_003` | `west_service_vestibule` | `observation_niche` | `door` | West Inspection Vestibule to Partition Observation Niche | Loop between the north entry and the inspection passage | `[]` | `true / true` |
| `grow_004` | `observation_niche` | `central_north` | `door` | Partition Observation Niche to North Section of Main Corridor | Loop between the north entry and the inspection passage | `[]` | `true / true` |
| `grow_005` | `central_north` | `sample_walk` | `door` | North Section of Main Corridor to East Bed Front Walk | Loop between the north entry and the inspection passage | `[]` | `true / true` |
| `grow_006` | `sample_walk` | `lower_entry` | `door` | East Bed Front Walk to Lower Entry Hall | Loop between the north entry and the inspection passage | `[]` | `true / true` |
| `grow_007` | `inspection_corridor` | `central_north` | `door` | North Inspection Corridor to North Section of Main Corridor | Central main corridor connecting the east bed front walk | `[]` | `true / true` |
| `grow_008` | `central_north` | `central_walk` | `door` | North Section of Main Corridor to Central Walk | Central main corridor connecting the east bed front walk | `[]` | `true / true` |
| `grow_009` | `central_walk` | `clean_approach` | `door` | Central Walk to Nursery Approach | Central main corridor connecting the east bed front walk | `[]` | `true / true` |
| `grow_010` | `clean_approach` | `sample_walk` | `door` | Nursery Approach to East Bed Front Walk | Central main corridor connecting the east bed front walk | `[]` | `true / true` |
| `grow_011` | `lower_entry` | `east_service_bay` | `door` | Lower Entry Hall to East Service Bay | Equipment side path between the entry and the east bed | `[]` | `true / true` |
| `grow_012` | `east_service_bay` | `east_bed` | `door` | East Service Bay to East Old Bed | Equipment side path between the entry and the east bed | `[]` | `true / true` |
| `grow_013` | `east_bed` | `sample_walk` | `door` | East Old Bed to East Bed Front Walk | Equipment side path between the entry and the east bed | `[]` | `true / true` |
| `grow_014` | `east_bed` | `east_walk` | `door` | East Old Bed to East Inspection Corridor | Doorway passage from the east bed to the nursery and its store | `[]` | `true / true` |
| `grow_015` | `east_walk` | `nursery_store` | `door` | East Inspection Corridor to Nursery Store | Doorway passage from the east bed to the nursery and its store | `[]` | `true / true` |
| `grow_016` | `nursery_store` | `nursery` | `door` | Nursery Store to Nursery | Doorway passage from the east bed to the nursery and its store | `[]` | `true / true` |
| `grow_017` | `nursery` | `east_bed` | `door` | Nursery to East Old Bed | Doorway passage from the east bed to the nursery and its store | `[]` | `true / true` |
| `grow_018` | `clean_approach` | `nursery` | `door` | Nursery Approach to Nursery | Independent loop of the nursery front and rear corridors | `[]` | `true / true` |
| `grow_019` | `nursery` | `nursery_service` | `door` | Nursery to Nursery Service Corridor | Independent loop of the nursery front and rear corridors | `[]` | `true / true` |
| `grow_020` | `nursery_service` | `clean_south` | `door` | Nursery Service Corridor to Nursery South Corridor | Independent loop of the nursery front and rear corridors | `[]` | `true / true` |
| `grow_021` | `clean_south` | `clean_approach` | `door` | Nursery South Corridor to Nursery Approach | Independent loop of the nursery front and rear corridors | `[]` | `true / true` |
| `grow_022` | `central_walk` | `locker_room` | `door` | Central Walk to Locker Room | Passage from the main corridor to the storage area and the nursery south corridor | `[]` | `true / true` |
| `grow_023` | `locker_room` | `clean_south` | `door` | Locker Room to Nursery South Corridor | Passage from the main corridor to the storage area and the nursery south corridor | `[]` | `true / true` |
| `grow_024` | `west_bed` | `waste_alcove` | `door` | West Old Bed to Waste Alcove | Side path to the isolation locker after sealing contaminated waste | `[]` | `true / true` |
| `grow_025` | `waste_alcove` | `waste_transfer` | `door` | Waste Alcove to Waste Transfer Corridor | Side path to the isolation locker after sealing contaminated waste | `[]` | `true / true` |
| `grow_026` | `waste_transfer` | `locker_room` | `door` | Waste Transfer Corridor to Locker Room | Side path to the isolation locker after sealing contaminated waste | `[]` | `true / true` |
| `grow_027` | `waste_transfer` | `waste_waiting` | `door` | Waste Transfer Corridor to Side Path Buffer | Loop between the storage side path and the buffer zone | `[]` | `true / true` |
| `grow_028` | `waste_waiting` | `service_return` | `door` | Side Path Buffer to Storage Return Corridor | Loop between the storage side path and the buffer zone | `[]` | `true / true` |
| `grow_029` | `service_return` | `locker_room` | `door` | Storage Return Corridor to Locker Room | Loop between the storage side path and the buffer zone | `[]` | `true / true` |
| `grow_030` | `service_return` | `south_corridor` | `door` | Storage Return Corridor to South Underground Corridor | Underground southern logistics corridor | `[]` | `true / true` |
| `grow_031` | `south_corridor` | `humidity_bay` | `door` | South Underground Corridor to Humidity Bay | Underground southern logistics corridor | `[]` | `true / true` |
| `grow_032` | `humidity_bay` | `nursery_service` | `door` | Humidity Bay to Nursery Service Corridor | Underground southern logistics corridor | `[]` | `true / true` |
| `grow_033` | `south_corridor` | `clean_south` | `door` | South Underground Corridor to Nursery South Corridor | South corridor connects back to the nursery south corridor | `[]` | `true / true` |
| `down_entry` | `handover_hall` | `lower_entry` | `detail` | Lower Entry | From the surface handover hall through the down entry to the underground entry hall | `[]` | `true / true` |
| `isolation_gate` | `central_walk` | `west_bed` | `door` | West Bed Isolation Gate | The closable west bed front gate; once closed, only the waste side path to the isolation locker remains | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph service["Surface Service Area"]
 G_service_outer_w{{"Surface Northwest Retaining Wall<br/>service_outer_w<br/>(0, 0)"}}
 G_seed_store{{"Clean Seed Storehouse<br/>seed_store<br/>(1, 0)"}}
 G_clean_loading{{"Seed Store Loading Apron<br/>clean_loading<br/>(2, 0)"}}
 G_store_walk{{"Store-Medical Walk<br/>store_walk<br/>(3, 0)"}}
 G_med_corner{{"Medical Corner<br/>med_corner<br/>(4, 0)"}}
 G_service_outer_ne{{"Surface Northeast Retaining Wall<br/>service_outer_ne<br/>(5, 0)"}}
 G_drain_w{{"West Drainage Scarp<br/>drain_w<br/>(0, 1)"}}
 G_supply_room{{"Supply Room<br/>supply_room<br/>(1, 1)"}}
 G_handover_hall{{"Handover Hall<br/>handover_hall<br/>(2, 1)"}}
 G_service_court{{"Service Court<br/>service_court<br/>(3, 1)"}}
 G_medical_walk{{"Medical-Seedling Walk<br/>medical_walk<br/>(4, 1)"}}
 G_seedling_station{{"Seedling Station<br/>seedling_station<br/>(5, 1)"}}
 G_service_gate{{"Supply Side Gate Apron<br/>service_gate<br/>(0, 2)"}}
 G_supply_lane{{"Supply Back Lane<br/>supply_lane<br/>(1, 2)"}}
 G_cable_walk{{"Machine Front Walk<br/>cable_walk<br/>(2, 2)"}}
 G_electric_room{{"Electric Room<br/>electric_room<br/>(3, 2)"}}
 G_delivery_walk{{"East Delivery Walk<br/>delivery_walk<br/>(4, 2)"}}
 G_receiving_apron{{"Seedling Receiving Apron<br/>receiving_apron<br/>(5, 2)"}}
 G_service_rock_w{{"Southwest City-Body Section<br/>service_rock_w<br/>(0, 3)"}}
 G_cargo_apron{{"Supply Back Apron<br/>cargo_apron<br/>(1, 3)"}}
 G_machine_entry{{"Machine Branch Junction<br/>machine_entry<br/>(2, 3)"}}
 G_boiler_wall{{"Machine Room Partition<br/>boiler_wall<br/>(3, 3)"}}
 G_delivery_court{{"Southeast Outer Court<br/>delivery_court<br/>(4, 3)"}}
 G_station_veranda{{"Seedling Outer Veranda<br/>station_veranda<br/>(5, 3)"}}
 G_service_outer_sw{{"Southwest Retaining Wall<br/>service_outer_sw<br/>(0, 4)"}}
 G_south_bank{{"South Bank Drop<br/>south_bank<br/>(1, 4)"}}
 G_machinery_fence{{"Duct Shaft Fence<br/>machinery_fence<br/>(2, 4)"}}
 G_maintenance_passage{{"Southeast Maintenance Corner<br/>maintenance_passage<br/>(3, 4)"}}
 G_south_walk{{"South End Walk<br/>south_walk<br/>(4, 4)"}}
 G_service_outer_se{{"Southeast Retaining Wall<br/>service_outer_se<br/>(5, 4)"}}
 end
 subgraph cultivation["Underground Cultivation Zone"]
 G_retaining_nw{{"Underground Northwest Retaining Wall<br/>retaining_nw<br/>(0, 0)"}}
 G_west_service_vestibule{{"West Inspection Vestibule<br/>west_service_vestibule<br/>(1, 0)"}}
 G_inspection_corridor{{"North Inspection Corridor<br/>inspection_corridor<br/>(2, 0)"}}
 G_lower_entry{{"Lower Entry Hall<br/>lower_entry<br/>(3, 0)"}}
 G_east_service_bay{{"East Service Bay<br/>east_service_bay<br/>(4, 0)"}}
 G_retaining_ne{{"Underground Northeast Retaining Wall<br/>retaining_ne<br/>(5, 0)"}}
 G_west_wall{{"West Wall of the Old Bed<br/>west_wall<br/>(0, 1)"}}
 G_observation_niche{{"Partition Observation Niche<br/>observation_niche<br/>(1, 1)"}}
 G_central_north{{"North Section of Main Corridor<br/>central_north<br/>(2, 1)"}}
 G_sample_walk{{"East Bed Front Walk<br/>sample_walk<br/>(3, 1)"}}
 G_east_bed{{"East Old Bed<br/>east_bed<br/>(4, 1)"}}
 G_east_walk{{"East Inspection Corridor<br/>east_walk<br/>(5, 1)"}}
 G_waste_wall{{"Waste Side Wall<br/>waste_wall<br/>(0, 2)"}}
 G_west_bed{{"West Old Bed<br/>west_bed<br/>(1, 2)"}}
 G_central_walk{{"Central Walk<br/>central_walk<br/>(2, 2)"}}
 G_clean_approach{{"Nursery Approach<br/>clean_approach<br/>(3, 2)"}}
 G_nursery{{"Nursery<br/>nursery<br/>(4, 2)"}}
 G_nursery_store{{"Nursery Store<br/>nursery_store<br/>(5, 2)"}}
 G_waste_alcove{{"Waste Alcove<br/>waste_alcove<br/>(0, 3)"}}
 G_waste_transfer{{"Waste Transfer Corridor<br/>waste_transfer<br/>(1, 3)"}}
 G_locker_room{{"Locker Room<br/>locker_room<br/>(2, 3)"}}
 G_clean_south{{"Nursery South Corridor<br/>clean_south<br/>(3, 3)"}}
 G_nursery_service{{"Nursery Service Corridor<br/>nursery_service<br/>(4, 3)"}}
 G_nursery_wall{{"Nursery Southeast Wall<br/>nursery_wall<br/>(5, 3)"}}
 G_waste_boundary{{"Waste Line Outer Wall<br/>waste_boundary<br/>(0, 4)"}}
 G_waste_waiting{{"Side Path Buffer<br/>waste_waiting<br/>(1, 4)"}}
 G_service_return{{"Storage Return Corridor<br/>service_return<br/>(2, 4)"}}
 G_south_corridor{{"South Underground Corridor<br/>south_corridor<br/>(3, 4)"}}
 G_humidity_bay{{"Humidity Bay<br/>humidity_bay<br/>(4, 4)"}}
 G_retaining_se{{"Underground Southeast Retaining Wall<br/>retaining_se<br/>(5, 4)"}}
 end
 G_seed_store ---|road| G_clean_loading
 G_clean_loading ---|road| G_store_walk
 G_store_walk ---|road| G_med_corner
 G_med_corner ---|road| G_medical_walk
 G_medical_walk ---|road| G_seedling_station
 G_seed_store ---|road| G_supply_room
 G_supply_room ---|road| G_handover_hall
 G_handover_hall ---|road| G_service_court
 G_service_court ---|road| G_medical_walk
 G_clean_loading ---|road| G_handover_hall
 G_store_walk ---|road| G_service_court
 G_service_gate ---|road| G_supply_lane
 G_supply_lane ---|road| G_supply_room
 G_supply_lane ---|road| G_cable_walk
 G_cable_walk ---|road| G_handover_hall
 G_supply_lane ---|road| G_cargo_apron
 G_cargo_apron ---|road| G_machine_entry
 G_machine_entry ---|road| G_cable_walk
 G_cable_walk ---|road| G_electric_room
 G_electric_room ---|road| G_service_court
 G_electric_room ---|road| G_delivery_walk
 G_delivery_walk ---|road| G_medical_walk
 G_delivery_walk ---|road| G_receiving_apron
 G_receiving_apron ---|road| G_seedling_station
 G_delivery_walk ---|road| G_delivery_court
 G_delivery_court ---|road| G_station_veranda
 G_station_veranda ---|road| G_receiving_apron
 G_delivery_court ---|road| G_maintenance_passage
 G_maintenance_passage ---|road| G_south_walk
 G_south_walk ---|road| G_station_veranda
 G_lower_entry ---|door| G_inspection_corridor
 G_inspection_corridor ---|door| G_west_service_vestibule
 G_west_service_vestibule ---|door| G_observation_niche
 G_observation_niche ---|door| G_central_north
 G_central_north ---|door| G_sample_walk
 G_sample_walk ---|door| G_lower_entry
 G_inspection_corridor ---|door| G_central_north
 G_central_north ---|door| G_central_walk
 G_central_walk ---|door| G_clean_approach
 G_clean_approach ---|door| G_sample_walk
 G_lower_entry ---|door| G_east_service_bay
 G_east_service_bay ---|door| G_east_bed
 G_east_bed ---|door| G_sample_walk
 G_east_bed ---|door| G_east_walk
 G_east_walk ---|door| G_nursery_store
 G_nursery_store ---|door| G_nursery
 G_nursery ---|door| G_east_bed
 G_clean_approach ---|door| G_nursery
 G_nursery ---|door| G_nursery_service
 G_nursery_service ---|door| G_clean_south
 G_clean_south ---|door| G_clean_approach
 G_central_walk ---|door| G_locker_room
 G_locker_room ---|door| G_clean_south
 G_west_bed ---|door| G_waste_alcove
 G_waste_alcove ---|door| G_waste_transfer
 G_waste_transfer ---|door| G_locker_room
 G_waste_transfer ---|door| G_waste_waiting
 G_waste_waiting ---|door| G_service_return
 G_service_return ---|door| G_locker_room
 G_service_return ---|door| G_south_corridor
 G_south_corridor ---|door| G_humidity_bay
 G_humidity_bay ---|door| G_nursery_service
 G_south_corridor ---|door| G_clean_south
 G_handover_hall ---|detail| G_lower_entry
 G_central_walk ---|door| G_west_bed
```

## Round 2

First-level block table, second-level cell table, Connection table: no new entries this round. The Graph adjacency diagram is carried over from Round 1.

## Round 3

First-level block table, second-level cell table, Connection table: no new entries this round. The Graph adjacency diagram is carried over from Round 1.

## Round 4

First-level block table, second-level cell table, Connection table: no new entries this round. The Graph adjacency diagram is carried over from Round 1.
