# Ark_007: Graph Breakdown

- Graph root: `cinder_archive`; name: Ember Archive Station; description: Archive-rescue scenario at an old observation station on the outskirts of Xisita; `asset_path`: `null`.
- Initial Graph: all three difficulties contain only the root; Round 1 appends the whole Graph and later rounds add nothing.

## Round 1

This round expands the station grounds and the separate archive building, not only the rooms where events occur. The outer ridge, lava trench and wall bases are not enterable; the courts, maintenance yards, vestibules and inner corridors keep their daily transit space. The partition door directly connecting the Reception Room to the Reading Room is separate from the service route through the Machine Room; the Archive Lobby, the Archive Service Lobby and the back gate each connect to the existing grounds. The Dry Room, Cold Room and Vault are linked by actual rooms and continuous corridors, and the whole in-building carry cannot be compressed into a single cross-area jump. Ordinary transit cells do not add E, and no unique cell-by-cell carrying route is fixed.

Visitors enter the station through the East and West Entrances; the three maintenance doors from the Equipment Rear Yard to the Machine Room, from the Reception Outer Court to the Reception Room, and from the East Outer Court to the Records Sorting Room are for station staff only and must not become visitor shortcuts around the entrances. `staff_only` and its description express the declared object-passage difference; the Engine does not adjudicate automatically from it, and P005 reviews by the Graph at the time and the person's identity. The three maintenance doors remain open and the in-station service and carrying detour routes are unchanged.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `station` | `cinder_archive` | Observatory Grounds | Grounds of observation tower, entrance courts, equipment rooms and records rooms, with the ridge and lava trench forming the outer boundary | `1.7` | `null` | `ash_cone`, `north_ridge`, `ash_slope`, `observation_path`, `tower`, `lava_ditch`, `west_court`, `west_entry`, `west_vestibule`, `tower_stair`, `sea_watch`, `perimeter`, `generator_court`, `workshop`, `corridor`, `reading_foyer`, `east_entry`, `ash_garden`, `rubble`, `reception_court`, `reception`, `reading`, `publication`, `east_court`, `south_wall`, `service_vestibule`, `repair_vestibule`, `east_wall`, `lava_edge`, `ash_ditch`, `service_exit`, `service_yard` |
| `archive` | `cinder_archive` | Archive Building | Dry, cold and vault rooms with vestibules and front/back corridors form a detourable archive building | `1.7` | `null` | `archive_nw_wall`, `north_walk`, `dry_aux`, `archive_north_wall`, `seal_store`, `archive_entry`, `dry_vestibule`, `dryroom`, `preparation`, `repair_bay`, `packing_room`, `archive_service_entry`, `cold_vestibule`, `coldroom`, `inner_wall`, `vault_vestibule`, `vault`, `archive_west_wall`, `cold_plant`, `service`, `inner_walk`, `side_vestibule`, `archive_south_wall`, `archive_ditch`, `plant_court`, `back_walk`, `rest_alcove`, `archive_back_gate` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `ash_cone` | `station` | Northwest Ash Cone | Steep ash mound on the north edge of the station; not a personnel route | `(-1, -3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `north_ridge` | `station` | Volcanic Ridge | Continuous ridge blocking the grounds' direct northward route | `(0, -3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `ash_slope` | `station` | West Tower Ash Slope | Loose slope beside the Tower walk; cannot be crossed | `(1, -3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `observation_path` | `station` | Outer Observation Walk | Safe walking route between the Tower and the outer court | `(2, -3)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `tower` | `station` | Tower | Location for observing the volcano and the bay and recording ash-cloud alarms | `(3, -3)` | `tower` | `["foot"]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `lava_ditch` | `station` | Old Lava Ditch | Deep trench under solidified lava, blocking the northwest boundary | `(-2, -2)` | `ravine` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `west_court` | `station` | West Outer Court | Personnel waiting space in front of the separate West Entrance | `(-1, -2)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `west_entry` | `station` | West Entrance | A separate doorway into the station from the West Court | `(0, -2)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `west_vestibule` | `station` | West Vestibule | Buffer space between the West Entrance and the Central Service Corridor | `(1, -2)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `tower_stair` | `station` | Tower Stair Landing | A relay point on the multi-segment walkway approaching the Tower from the grounds front corridor | `(2, -2)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `sea_watch` | `station` | Sea-Watch Deck | Observation clearing below the Tower where people may stay; not used for archive storage | `(3, -2)` | `ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `perimeter` | `station` | West Patrol Road | Personnel route around the equipment rear yard to the West Court | `(-2, -1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `generator_court` | `station` | Equipment Rear Yard | Maintenance and turnaround yard outside the Machine Room | `(-1, -1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `workshop` | `station` | Machine Room | Separate equipment room housing the ventilation filter and the two shutters | `(0, -1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `corridor` | `station` | Central Service Corridor | Detour passage between the Machine Room, the Reading Room and the archive-area back door | `(1, -1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `reading_foyer` | `station` | Reading Foyer | Connecting corridor between the East Entrance, the Tower Stair Landing and the Reading Room | `(2, -1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_entry` | `station` | East Entrance | A separate doorway into the station from the East Court | `(3, -1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `ash_garden` | `station` | East Rock Garden | Non-task open ground within the enclosure, walkable | `(4, -1)` | `ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `rubble` | `station` | Southwest Old Wall Stub | Wall base blocking a direct route from the rear yard off-site | `(-2, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `reception_court` | `station` | Reception Outer Court | Ground space for receiving supplies and assembling personnel | `(-1, 0)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `reception` | `station` | Reception Room | Initial storage of the two originals; the direct door to the Reading Room can be closed independently | `(0, 0)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `reading` | `station` | Reading Room | Witness, scanning and broadcast work area, with a partition door to the Reception Room | `(1, 0)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `publication` | `station` | Records Sorting Room | Daily workroom beside the Reading Room for laying out and sorting documents | `(2, 0)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `east_court` | `station` | East Outer Court | Personnel passage and waiting area outside the East Entrance | `(3, 0)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `south_wall` | `station` | Reception Exterior Wall | Fixed boundary between the Reception Room and the outside ash ditch | `(-1, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `service_vestibule` | `station` | Reception Rear Corridor | Personnel buffer space from the Reception Room to the logistics area | `(0, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `repair_vestibule` | `station` | Logistics Work Corridor | Links the records area, the Reception Rear Corridor and the logistics exit | `(1, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_wall` | `station` | Records Area Exterior Wall | Solid wall between the interior and the outside; not a shortcut | `(2, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `lava_edge` | `station` | East Lava Escarpment | Escarpment outside the grounds; not enterable | `(3, 1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `ash_ditch` | `station` | Logistics Ash Drainage Ditch | Deep ash-drainage ditch by the logistics exit; cannot be crossed | `(0, 2)` | `drainage` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `service_exit` | `station` | Grounds Service Gate | Personnel exit from the Logistics Work Corridor to the rear yard | `(1, 2)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `service_yard` | `station` | Archive Rear Yard | Maintenance yard linking the personnel door at the back of the archive building | `(2, 2)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `archive_nw_wall` | `archive` | Dry Area Northwest Wall | Northwest solid boundary of the archive building | `(-1, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_walk` | `archive` | Dry North Corridor | Walkable maintenance corridor north of the Dry Room | `(0, -2)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `dry_aux` | `archive` | Dry Auxiliary Room | Daily maintenance space of the dry area, with an inner door used by staff | `(1, -2)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `archive_north_wall` | `archive` | Repair Area North Wall | Solid wall on the north side of the archive building | `(2, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `seal_store` | `archive` | Sealing Supplies Room | Room storing daily packing supplies, linked to the Archival Packing Room | `(3, -2)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `archive_entry` | `archive` | Archive Lobby | Lobby after entering the archive building from the Reading Room; cannot skip the inner corridor to reach the stacks | `(-2, -1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `dry_vestibule` | `archive` | Dry Vestibule | Buffer space between the lobby and the Dry Room | `(-1, -1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `dryroom` | `archive` | Dry Room | Temporary ledger storage and inspection location, with a separate inner door to the Cold Room | `(0, -1)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `preparation` | `archive` | Document Preparation Room | Daily sorting space linking the Dry Room and the repair area | `(1, -1)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `repair_bay` | `archive` | Document Repair Bay | Workroom for the archive building's daily document repair, open for personnel passage and stays | `(2, -1)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `packing_room` | `archive` | Archival Packing Room | Packing room north of the Vault, linking the vault anteroom and the supplies room | `(3, -1)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `archive_service_entry` | `archive` | Archive Service Lobby | A second entrance from the station's Central Service Corridor | `(-2, 0)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `cold_vestibule` | `archive` | Cold Vestibule | Buffer space between the Cold Room and the outer passage | `(-1, 0)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `coldroom` | `archive` | Cold Room | Two independent coolers and the negatives cold-stabilization area | `(0, 0)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `inner_wall` | `archive` | Cold-Vault Partition Wall | Solid wall separating the Cold Room and the Vault; must detour via the south corridor or north rooms | `(1, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `vault_vestibule` | `archive` | Vault Vestibule | Personnel buffer passage in front of the Vault | `(2, 0)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `vault` | `archive` | Vault | Room holding the final archive cabinet, with clear access doors front and back | `(3, 0)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `archive_west_wall` | `archive` | Cold Area West Wall | Solid exterior wall on the cold-equipment side | `(-2, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `cold_plant` | `archive` | Cold Plant Side Room | Equipment maintenance space beside the main cold room | `(-1, 1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `service` | `archive` | Archive South Service Corridor | South alternate passage from the Cold Room to the Vault | `(0, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `inner_walk` | `archive` | South Partition Corridor | Continuous corridor detouring along the south side of the solid partition | `(1, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `side_vestibule` | `archive` | Vault South Anteroom | Space where the south service corridor joins the Vault Vestibule | `(2, 1)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `archive_south_wall` | `archive` | Vault Southeast Wall | Outer closed boundary of the vault area | `(3, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `archive_ditch` | `archive` | Equipment Rear Ash Drainage Ditch | Ash-drainage ditch at the rear yard edge; not enterable | `(-2, 2)` | `drainage` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `plant_court` | `archive` | Equipment Rear Court | Daily maintenance yard on the cold-equipment side | `(-1, 2)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `back_walk` | `archive` | Archive Back Corridor | Backup passage linking the Equipment Rear Court and the rear exit | `(0, 2)` | `corridor` | `["foot"]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `rest_alcove` | `archive` | Duty Rest Alcove | Room for archive staff's daily duty watch and short rests | `(1, 2)` | `interior` | `["foot"]` | `true / true` | `Assets/terrain/Ark/interior.json` |
| `archive_back_gate` | `archive` | Archive Back Gate | Separate personnel entrance from the archive building to the grounds rear yard | `(2, 2)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `generator_court__perimeter` | `perimeter` | `generator_court` | `road` | West Patrol Road—Equipment Rear Yard | Walkable reception and maintenance route around the grounds perimeter | `["foot"]` | `true / true` |
| `generator_court__west_court` | `generator_court` | `west_court` | `road` | Equipment Rear Yard—West Outer Court | Walkable reception and maintenance route around the grounds perimeter | `["foot"]` | `true / true` |
| `west_court__west_entry` | `west_court` | `west_entry` | `road` | West Outer Court—West Entrance | Walkable reception and maintenance route around the grounds perimeter | `["foot"]` | `true / true` |
| `observation_path__tower_stair` | `tower_stair` | `observation_path` | `road` | Tower Stair Landing—Outer Observation Walk | Stair landings and observation walk around the Tower | `["foot"]` | `true / true` |
| `observation_path__tower` | `observation_path` | `tower` | `road` | Outer Observation Walk—Tower | Stair landings and observation walk around the Tower | `["foot"]` | `true / true` |
| `sea_watch__tower` | `tower` | `sea_watch` | `road` | Tower—Sea-Watch Deck | Stair landings and observation walk around the Tower | `["foot"]` | `true / true` |
| `sea_watch__tower_stair` | `sea_watch` | `tower_stair` | `road` | Sea-Watch Deck—Tower Stair Landing | Stair landings and observation walk around the Tower | `["foot"]` | `true / true` |
| `ash_garden__east_entry` | `east_entry` | `ash_garden` | `road` | East Entrance—East Rock Garden | Personnel area beyond the East Entrance | `["foot"]` | `true / true` |
| `ash_garden__east_court` | `ash_garden` | `east_court` | `road` | East Rock Garden—East Outer Court | Personnel area beyond the East Entrance | `["foot"]` | `true / true` |
| `service_exit__service_yard` | `service_exit` | `service_yard` | `road` | Grounds Service Gate—Archive Rear Yard | Maintenance passage outside the logistics gate | `["foot"]` | `true / true` |
| `west_entry__west_vestibule` | `west_entry` | `west_vestibule` | `door` | West Entrance—West Vestibule | Connects to the service corridor after entering the station via the West Entrance | `["foot"]` | `true / true` |
| `corridor__west_vestibule` | `west_vestibule` | `corridor` | `door` | West Vestibule—Central Service Corridor | Connects to the service corridor after entering the station via the West Entrance | `["foot"]` | `true / true` |
| `tower_stair__west_vestibule` | `west_vestibule` | `tower_stair` | `door` | West Vestibule—Tower Stair Landing | Entrance between the Tower Stair Landing and the Reading Foyer | `["foot"]` | `true / true` |
| `reading_foyer__tower_stair` | `tower_stair` | `reading_foyer` | `door` | Tower Stair Landing—Reading Foyer | Entrance between the Tower Stair Landing and the Reading Foyer | `["foot"]` | `true / true` |
| `east_entry__reading_foyer` | `reading_foyer` | `east_entry` | `door` | Reading Foyer—East Entrance | Entrance between the Tower Stair Landing and the Reading Foyer | `["foot"]` | `true / true` |
| `reception__workshop` | `reception` | `workshop` | `door` | Reception Room—Machine Room | Service passage from the reception area around through the Machine Room to the Reading Room | `["foot"]` | `true / true` |
| `corridor__workshop` | `workshop` | `corridor` | `door` | Machine Room—Central Service Corridor | Service passage from the reception area around through the Machine Room to the Reading Room | `["foot"]` | `true / true` |
| `corridor__reading` | `corridor` | `reading` | `door` | Central Service Corridor—Reading Room | Service passage from the reception area around through the Machine Room to the Reading Room | `["foot"]` | `true / true` |
| `quarantine` | `reception` | `reading` | `door` | Reception Room—Reading Room | Separate partition door from the Reception Room to the Reading Room; closing it does not affect the service detour | `["foot"]` | `true / true` |
| `generator_court__workshop` | `generator_court` | `workshop` | `door` | Equipment Rear Yard—Machine Room maintenance door | For station staff maintenance only; visitors must use the West or East Entrance and may not detour through this outer door into the Machine Room | `["foot", "staff_only"]` | `true / true` |
| `reception__reception_court` | `reception` | `reception_court` | `door` | Reception Room—Reception Outer Court maintenance door | For station staff receiving goods only; visitors must use the West or East Entrance and may not detour through this outer door into the Reception Room | `["foot", "staff_only"]` | `true / true` |
| `generator_court__reception_court` | `reception_court` | `generator_court` | `door` | Reception Outer Court—Equipment Rear Yard | Personnel access between the reception front court and the equipment rear yard | `["foot"]` | `true / true` |
| `corridor__reading_foyer` | `corridor` | `reading_foyer` | `door` | Central Service Corridor—Reading Foyer | Inner access between the reading area and the Records Sorting Room | `["foot"]` | `true / true` |
| `reading__reading_foyer` | `reading_foyer` | `reading` | `door` | Reading Foyer—Reading Room | Inner access between the reading area and the Records Sorting Room | `["foot"]` | `true / true` |
| `publication__reading` | `reading` | `publication` | `door` | Reading Room—Records Sorting Room | Inner access between the reading area and the Records Sorting Room | `["foot"]` | `true / true` |
| `east_court__publication` | `publication` | `east_court` | `door` | Records Sorting Room—East Outer Court maintenance door | For station staff maintenance only; visitors must use the East or West Entrance and may not detour through this outer door into the Records Sorting Room | `["foot", "staff_only"]` | `true / true` |
| `east_court__east_entry` | `east_court` | `east_entry` | `door` | East Outer Court—East Entrance | Inner access between the reading area and the Records Sorting Room | `["foot"]` | `true / true` |
| `reception__service_vestibule` | `reception` | `service_vestibule` | `door` | Reception Room—Reception Rear Corridor | Personnel door from the reception and records area into the logistics corridor | `["foot"]` | `true / true` |
| `repair_vestibule__service_vestibule` | `service_vestibule` | `repair_vestibule` | `door` | Reception Rear Corridor—Logistics Work Corridor | Personnel door from the reception and records area into the logistics corridor | `["foot"]` | `true / true` |
| `publication__repair_vestibule` | `repair_vestibule` | `publication` | `door` | Logistics Work Corridor—Records Sorting Room | Personnel door from the reception and records area into the logistics corridor | `["foot"]` | `true / true` |
| `reading__repair_vestibule` | `reading` | `repair_vestibule` | `door` | Reading Room—Logistics Work Corridor | The logistics corridor connects to the grounds back gate | `["foot"]` | `true / true` |
| `repair_vestibule__service_exit` | `repair_vestibule` | `service_exit` | `door` | Logistics Work Corridor—Grounds Service Gate | The logistics corridor connects to the grounds back gate | `["foot"]` | `true / true` |
| `archive_entry__reading` | `reading` | `archive_entry` | `detail` | Reading Room—Archive Lobby | Building entrance from the Reading Room into the Archive Lobby | `["foot"]` | `true / true` |
| `archive_service_entry__corridor` | `corridor` | `archive_service_entry` | `detail` | Central Service Corridor—Archive Service Lobby | A second building entrance from the Central Service Corridor into the Archive Service Lobby | `["foot"]` | `true / true` |
| `archive_back_gate__service_yard` | `archive_back_gate` | `service_yard` | `detail` | Archive Back Gate—Archive Rear Yard | Building entrance between the Archive Back Gate and the grounds rear yard | `["foot"]` | `true / true` |
| `archive_entry__dry_vestibule` | `archive_entry` | `dry_vestibule` | `door` | Archive Lobby—Dry Vestibule | North route from the lobby through the vestibule and sorting rooms toward the vault area | `["foot"]` | `true / true` |
| `dry_vestibule__dryroom` | `dry_vestibule` | `dryroom` | `door` | Dry Vestibule—Dry Room | North route from the lobby through the vestibule and sorting rooms toward the vault area | `["foot"]` | `true / true` |
| `dryroom__preparation` | `dryroom` | `preparation` | `door` | Dry Room—Document Preparation Room | North route from the lobby through the vestibule and sorting rooms toward the vault area | `["foot"]` | `true / true` |
| `preparation__repair_bay` | `preparation` | `repair_bay` | `door` | Document Preparation Room—Document Repair Bay | North route from the lobby through the vestibule and sorting rooms toward the vault area | `["foot"]` | `true / true` |
| `packing_room__repair_bay` | `repair_bay` | `packing_room` | `door` | Document Repair Bay—Archival Packing Room | North route from the lobby through the vestibule and sorting rooms toward the vault area | `["foot"]` | `true / true` |
| `archive_service_entry__cold_vestibule` | `archive_service_entry` | `cold_vestibule` | `door` | Archive Service Lobby—Cold Vestibule | Route from the service lobby through the cold area and south corridor toward the vault area | `["foot"]` | `true / true` |
| `cold_vestibule__coldroom` | `cold_vestibule` | `coldroom` | `door` | Cold Vestibule—Cold Room | Route from the service lobby through the cold area and south corridor toward the vault area | `["foot"]` | `true / true` |
| `coldroom__service` | `coldroom` | `service` | `door` | Cold Room—Archive South Service Corridor | Route from the service lobby through the cold area and south corridor toward the vault area | `["foot"]` | `true / true` |
| `inner_walk__service` | `service` | `inner_walk` | `door` | Archive South Service Corridor—South Partition Corridor | Route from the service lobby through the cold area and south corridor toward the vault area | `["foot"]` | `true / true` |
| `inner_walk__side_vestibule` | `inner_walk` | `side_vestibule` | `door` | South Partition Corridor—Vault South Anteroom | Route from the service lobby through the cold area and south corridor toward the vault area | `["foot"]` | `true / true` |
| `side_vestibule__vault_vestibule` | `side_vestibule` | `vault_vestibule` | `door` | Vault South Anteroom—Vault Vestibule | Route from the service lobby through the cold area and south corridor toward the vault area | `["foot"]` | `true / true` |
| `vault__vault_vestibule` | `vault_vestibule` | `vault` | `door` | Vault Vestibule—Vault | Route from the service lobby through the cold area and south corridor toward the vault area | `["foot"]` | `true / true` |
| `archive_entry__archive_service_entry` | `archive_entry` | `archive_service_entry` | `door` | Archive Lobby—Archive Service Lobby | Inner door linking the dry and cold buffer spaces | `["foot"]` | `true / true` |
| `cold_vestibule__dry_vestibule` | `cold_vestibule` | `dry_vestibule` | `door` | Cold Vestibule—Dry Vestibule | Inner door linking the dry and cold buffer spaces | `["foot"]` | `true / true` |
| `coldroom__dryroom` | `dryroom` | `coldroom` | `door` | Dry Room—Cold Room | Separate inner door between the dry and cold environments | `["foot"]` | `true / true` |
| `dryroom__north_walk` | `dryroom` | `north_walk` | `door` | Dry Room—Dry North Corridor | Daily maintenance route of the dry auxiliary room | `["foot"]` | `true / true` |
| `dry_aux__north_walk` | `north_walk` | `dry_aux` | `door` | Dry North Corridor—Dry Auxiliary Room | Daily maintenance route of the dry auxiliary room | `["foot"]` | `true / true` |
| `dry_aux__preparation` | `dry_aux` | `preparation` | `door` | Dry Auxiliary Room—Document Preparation Room | Daily maintenance route of the dry auxiliary room | `["foot"]` | `true / true` |
| `repair_bay__vault_vestibule` | `repair_bay` | `vault_vestibule` | `door` | Document Repair Bay—Vault Vestibule | Access from the repair and packing rooms into the vault area | `["foot"]` | `true / true` |
| `packing_room__vault_vestibule` | `vault_vestibule` | `packing_room` | `door` | Vault Vestibule—Archival Packing Room | Access from the repair and packing rooms into the vault area | `["foot"]` | `true / true` |
| `packing_room__seal_store` | `packing_room` | `seal_store` | `door` | Archival Packing Room—Sealing Supplies Room | Access from the repair and packing rooms into the vault area | `["foot"]` | `true / true` |
| `packing_room__vault` | `packing_room` | `vault` | `door` | Archival Packing Room—Vault | Separate door from the packing room to the Vault | `["foot"]` | `true / true` |
| `cold_plant__cold_vestibule` | `cold_vestibule` | `cold_plant` | `door` | Cold Vestibule—Cold Plant Side Room | The cold side room and back corridor form the daily maintenance route | `["foot"]` | `true / true` |
| `cold_plant__plant_court` | `cold_plant` | `plant_court` | `door` | Cold Plant Side Room—Equipment Rear Court | The cold side room and back corridor form the daily maintenance route | `["foot"]` | `true / true` |
| `back_walk__plant_court` | `plant_court` | `back_walk` | `door` | Equipment Rear Court—Archive Back Corridor | The cold side room and back corridor form the daily maintenance route | `["foot"]` | `true / true` |
| `back_walk__rest_alcove` | `back_walk` | `rest_alcove` | `door` | Archive Back Corridor—Duty Rest Alcove | The cold side room and back corridor form the daily maintenance route | `["foot"]` | `true / true` |
| `archive_back_gate__rest_alcove` | `rest_alcove` | `archive_back_gate` | `door` | Duty Rest Alcove—Archive Back Gate | The cold side room and back corridor form the daily maintenance route | `["foot"]` | `true / true` |
| `archive_back_gate__side_vestibule` | `archive_back_gate` | `side_vestibule` | `door` | Archive Back Gate—Vault South Anteroom | The cold side room and back corridor form the daily maintenance route | `["foot"]` | `true / true` |
| `cold_plant__coldroom` | `coldroom` | `cold_plant` | `door` | Cold Room—Cold Plant Side Room | Door linking the Cold Room with the side room of the south service corridor | `["foot"]` | `true / true` |
| `cold_plant__service` | `cold_plant` | `service` | `door` | Cold Plant Side Room—Archive South Service Corridor | Door linking the Cold Room with the side room of the south service corridor | `["foot"]` | `true / true` |
| `back_walk__service` | `service` | `back_walk` | `door` | Archive South Service Corridor—Archive Back Corridor | Door linking the Cold Room with the side room of the south service corridor | `["foot"]` | `true / true` |
| `inner_walk__rest_alcove` | `inner_walk` | `rest_alcove` | `door` | South Partition Corridor—Duty Rest Alcove | The south service corridor can enter the Duty Rest Alcove | `["foot"]` | `true / true` |

```mermaid
flowchart LR
  subgraph station ["Observatory Grounds"]
    G_ash_cone{{"Northwest Ash Cone<br/>ash_cone<br/>(-1, -3)"}}
    G_north_ridge{{"Volcanic Ridge<br/>north_ridge<br/>(0, -3)"}}
    G_ash_slope{{"West Tower Ash Slope<br/>ash_slope<br/>(1, -3)"}}
    G_observation_path{{"Outer Observation Walk<br/>observation_path<br/>(2, -3)"}}
    G_tower{{"Tower<br/>tower<br/>(3, -3)"}}
    G_lava_ditch{{"Old Lava Ditch<br/>lava_ditch<br/>(-2, -2)"}}
    G_west_court{{"West Outer Court<br/>west_court<br/>(-1, -2)"}}
    G_west_entry{{"West Entrance<br/>west_entry<br/>(0, -2)"}}
    G_west_vestibule{{"West Vestibule<br/>west_vestibule<br/>(1, -2)"}}
    G_tower_stair{{"Tower Stair Landing<br/>tower_stair<br/>(2, -2)"}}
    G_sea_watch{{"Sea-Watch Deck<br/>sea_watch<br/>(3, -2)"}}
    G_perimeter{{"West Patrol Road<br/>perimeter<br/>(-2, -1)"}}
    G_generator_court{{"Equipment Rear Yard<br/>generator_court<br/>(-1, -1)"}}
    G_workshop{{"Machine Room<br/>workshop<br/>(0, -1)"}}
    G_corridor{{"Central Service Corridor<br/>corridor<br/>(1, -1)"}}
    G_reading_foyer{{"Reading Foyer<br/>reading_foyer<br/>(2, -1)"}}
    G_east_entry{{"East Entrance<br/>east_entry<br/>(3, -1)"}}
    G_ash_garden{{"East Rock Garden<br/>ash_garden<br/>(4, -1)"}}
    G_rubble{{"Southwest Old Wall Stub<br/>rubble<br/>(-2, 0)"}}
    G_reception_court{{"Reception Outer Court<br/>reception_court<br/>(-1, 0)"}}
    G_reception{{"Reception Room<br/>reception<br/>(0, 0)"}}
    G_reading{{"Reading Room<br/>reading<br/>(1, 0)"}}
    G_publication{{"Records Sorting Room<br/>publication<br/>(2, 0)"}}
    G_east_court{{"East Outer Court<br/>east_court<br/>(3, 0)"}}
    G_south_wall{{"Reception Exterior Wall<br/>south_wall<br/>(-1, 1)"}}
    G_service_vestibule{{"Reception Rear Corridor<br/>service_vestibule<br/>(0, 1)"}}
    G_repair_vestibule{{"Logistics Work Corridor<br/>repair_vestibule<br/>(1, 1)"}}
    G_east_wall{{"Records Area Exterior Wall<br/>east_wall<br/>(2, 1)"}}
    G_lava_edge{{"East Lava Escarpment<br/>lava_edge<br/>(3, 1)"}}
    G_ash_ditch{{"Logistics Ash Drainage Ditch<br/>ash_ditch<br/>(0, 2)"}}
    G_service_exit{{"Grounds Service Gate<br/>service_exit<br/>(1, 2)"}}
    G_service_yard{{"Archive Rear Yard<br/>service_yard<br/>(2, 2)"}}
  end
  subgraph archive ["Archive Building"]
    G_archive_nw_wall{{"Dry Area Northwest Wall<br/>archive_nw_wall<br/>(-1, -2)"}}
    G_north_walk{{"Dry North Corridor<br/>north_walk<br/>(0, -2)"}}
    G_dry_aux{{"Dry Auxiliary Room<br/>dry_aux<br/>(1, -2)"}}
    G_archive_north_wall{{"Repair Area North Wall<br/>archive_north_wall<br/>(2, -2)"}}
    G_seal_store{{"Sealing Supplies Room<br/>seal_store<br/>(3, -2)"}}
    G_archive_entry{{"Archive Lobby<br/>archive_entry<br/>(-2, -1)"}}
    G_dry_vestibule{{"Dry Vestibule<br/>dry_vestibule<br/>(-1, -1)"}}
    G_dryroom{{"Dry Room<br/>dryroom<br/>(0, -1)"}}
    G_preparation{{"Document Preparation Room<br/>preparation<br/>(1, -1)"}}
    G_repair_bay{{"Document Repair Bay<br/>repair_bay<br/>(2, -1)"}}
    G_packing_room{{"Archival Packing Room<br/>packing_room<br/>(3, -1)"}}
    G_archive_service_entry{{"Archive Service Lobby<br/>archive_service_entry<br/>(-2, 0)"}}
    G_cold_vestibule{{"Cold Vestibule<br/>cold_vestibule<br/>(-1, 0)"}}
    G_coldroom{{"Cold Room<br/>coldroom<br/>(0, 0)"}}
    G_inner_wall{{"Cold-Vault Partition Wall<br/>inner_wall<br/>(1, 0)"}}
    G_vault_vestibule{{"Vault Vestibule<br/>vault_vestibule<br/>(2, 0)"}}
    G_vault{{"Vault<br/>vault<br/>(3, 0)"}}
    G_archive_west_wall{{"Cold Area West Wall<br/>archive_west_wall<br/>(-2, 1)"}}
    G_cold_plant{{"Cold Plant Side Room<br/>cold_plant<br/>(-1, 1)"}}
    G_service{{"Archive South Service Corridor<br/>service<br/>(0, 1)"}}
    G_inner_walk{{"South Partition Corridor<br/>inner_walk<br/>(1, 1)"}}
    G_side_vestibule{{"Vault South Anteroom<br/>side_vestibule<br/>(2, 1)"}}
    G_archive_south_wall{{"Vault Southeast Wall<br/>archive_south_wall<br/>(3, 1)"}}
    G_archive_ditch{{"Equipment Rear Ash Drainage Ditch<br/>archive_ditch<br/>(-2, 2)"}}
    G_plant_court{{"Equipment Rear Court<br/>plant_court<br/>(-1, 2)"}}
    G_back_walk{{"Archive Back Corridor<br/>back_walk<br/>(0, 2)"}}
    G_rest_alcove{{"Duty Rest Alcove<br/>rest_alcove<br/>(1, 2)"}}
    G_archive_back_gate{{"Archive Back Gate<br/>archive_back_gate<br/>(2, 2)"}}
  end
  G_perimeter ---|road| G_generator_court
  G_generator_court ---|road| G_west_court
  G_west_court ---|road| G_west_entry
  G_tower_stair ---|road| G_observation_path
  G_observation_path ---|road| G_tower
  G_tower ---|road| G_sea_watch
  G_sea_watch ---|road| G_tower_stair
  G_east_entry ---|road| G_ash_garden
  G_ash_garden ---|road| G_east_court
  G_service_exit ---|road| G_service_yard
  G_west_entry ---|door| G_west_vestibule
  G_west_vestibule ---|door| G_corridor
  G_west_vestibule ---|door| G_tower_stair
  G_tower_stair ---|door| G_reading_foyer
  G_reading_foyer ---|door| G_east_entry
  G_reception ---|door| G_workshop
  G_workshop ---|door| G_corridor
  G_corridor ---|door| G_reading
  G_reception ---|door| G_reading
  G_generator_court ---|door| G_workshop
  G_reception ---|door| G_reception_court
  G_reception_court ---|door| G_generator_court
  G_corridor ---|door| G_reading_foyer
  G_reading_foyer ---|door| G_reading
  G_reading ---|door| G_publication
  G_publication ---|door| G_east_court
  G_east_court ---|door| G_east_entry
  G_reception ---|door| G_service_vestibule
  G_service_vestibule ---|door| G_repair_vestibule
  G_repair_vestibule ---|door| G_publication
  G_reading ---|door| G_repair_vestibule
  G_repair_vestibule ---|door| G_service_exit
  G_reading ---|detail| G_archive_entry
  G_corridor ---|detail| G_archive_service_entry
  G_archive_back_gate ---|detail| G_service_yard
  G_archive_entry ---|door| G_dry_vestibule
  G_dry_vestibule ---|door| G_dryroom
  G_dryroom ---|door| G_preparation
  G_preparation ---|door| G_repair_bay
  G_repair_bay ---|door| G_packing_room
  G_archive_service_entry ---|door| G_cold_vestibule
  G_cold_vestibule ---|door| G_coldroom
  G_coldroom ---|door| G_service
  G_service ---|door| G_inner_walk
  G_inner_walk ---|door| G_side_vestibule
  G_side_vestibule ---|door| G_vault_vestibule
  G_vault_vestibule ---|door| G_vault
  G_archive_entry ---|door| G_archive_service_entry
  G_cold_vestibule ---|door| G_dry_vestibule
  G_dryroom ---|door| G_coldroom
  G_dryroom ---|door| G_north_walk
  G_north_walk ---|door| G_dry_aux
  G_dry_aux ---|door| G_preparation
  G_repair_bay ---|door| G_vault_vestibule
  G_vault_vestibule ---|door| G_packing_room
  G_packing_room ---|door| G_seal_store
  G_packing_room ---|door| G_vault
  G_cold_vestibule ---|door| G_cold_plant
  G_cold_plant ---|door| G_plant_court
  G_plant_court ---|door| G_back_walk
  G_back_walk ---|door| G_rest_alcove
  G_rest_alcove ---|door| G_archive_back_gate
  G_archive_back_gate ---|door| G_side_vestibule
  G_coldroom ---|door| G_cold_plant
  G_cold_plant ---|door| G_service
  G_service ---|door| G_back_walk
  G_inner_walk ---|door| G_rest_alcove
```

## Round 2

First-level blocks, second-level cells, Connections: no additions this round; the Round 1 Graph is reused.

```mermaid
flowchart LR
  G["Round 1 Graph reused; no additions this round"]
```

## Round 3

First-level blocks, second-level cells, Connections: no additions this round; the vault front door was already open in Round 1, so it is not appended again.

```mermaid
flowchart LR
  G["Round 1 Graph reused; no additions this round"]
```

## Round 4

First-level blocks, second-level cells, Connections: no additions this round; the existing partition door stays closed.

```mermaid
flowchart LR
  G["Round 1 Graph reused; no additions this round"]
```
