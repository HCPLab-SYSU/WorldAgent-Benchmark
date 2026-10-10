# Myth_004: Graph Breakdown

Graph root id: `glass_court`; name: `Glass Courtyard`; description: `A site for independent observation, cross-classification and label correction of four teaching sample boxes`; asset_path: `null`.
All three difficulty Initials contain only the same root above.

## Round 1

The complete Glass Courtyard uses a continuous hexagonal field of radius 4; later rounds add the cold-light and cataloguing working wings at reserved positions. The cell side length is 2.6 m and adjacent centres are about 4.50 m; the two instruments are in one examination workshop, where An Ning can guard the four boxes nearby. The entrance, galleries, packing and loading area, courtyard maintenance walk and workshops each have a definite footprint; the outer glass wall and the drainage basin cannot be crossed, and a border only means that solid plots adjoin. The central passage and the covered cloister of the west courtyard provide reasonable alternative routes, and operators are not required to wade or walk in the rain while carrying samples.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `court` | `glass_court` | Glass Courtyard Complex | Covered courtyard, receiving and packing area, separate examination and cataloguing buildings; cell side length 2.6 m | `2.6` | `null` | `reception`, `passage`, `west`, `east`, `south_gallery`, `entrance`, `west_approach`, `west_lobby`, `east_gallery`, `north_gallery`, `north_walk`, `courtyard_path`, `southwest_gallery`, `west_courtyard`, `ticket_shelter`, `garden_walk`, `garden_corner`, `east_courtyard`, `southeast_gallery`, `loading_bay`, `store`, `packing`, `optics_store`, `archive_shelf`, `west_wall`, `drain`, `waterbed`, `dark_partition`, `north_wall`, `cold_wall`, `glass_corner`, `ventilation`, `wall_a`, `wall_b`, `wall_c`, `wall_d`, `wall_e`, `wall_f`, `wall_g`, `wall_h`, `wall_i`, `wall_j`, `wall_k`, `wall_l`, `wall_m`, `wall_n`, `wall_o`, `wall_p`, `wall_q`, `wall_r`, `wall_s`, `wall_t`, `wall_u`, `wall_v`, `wall_w`, `gate` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `reception` | `court` | Reception Desk | Scene of registering the four boxes' original cards and handing them over on intake | `(0, 2)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `passage` | `court` | Central Passage | Junction of the east and west examination wings and the south gallery | `(0, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west` | `court` | West Examination Table | Covered west workshop; the north and south transmission frames each have two box observation positions, with independent light paths that block rain shadows outside the window. The two operators, An Ning and the four boxes are on site together; Qi Xu and Ding Xi may witness nearby; the report writing surface is separate from the examination positions, and moving within the same room is not treated as a cross-cell move | `(-3, 0)` | `laboratory` | `["covered"]` | `true / true` | `Assets/terrain/Myth/laboratory.json` |
| `east` | `court` | East Examination Table | Preparation surface for sorting and instruments in the east examination wing | `(2, 0)` | `laboratory` | `[]` | `true / true` | `Assets/terrain/Myth/laboratory.json` |
| `south_gallery` | `court` | South Gallery | Covered walking segment from the reception desk to the central passage | `(0, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `entrance` | `court` | Visitor Lobby | Rain-protected entrance buffer outside the reception desk | `(0, 3)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `west_approach` | `court` | West Gallery | Continuous road from the central passage to the west examination wing | `(-1, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west_lobby` | `court` | West Examination Lobby | Dry buffer in front of the transmission workshop entrance | `(-2, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `east_gallery` | `court` | East Gallery | Walking segment from the central passage to the east table | `(1, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `north_gallery` | `court` | North Gallery | Covered detour start point on the north side of the central passage | `(0, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `north_walk` | `court` | Northwest Corridor | Alternative passage connecting the north gallery and the west lobby | `(-1, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `courtyard_path` | `court` | West Courtyard Cloister | Covered courtyard path between the reception desk and the west examination wing | `(-1, 1)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `southwest_gallery` | `court` | Southwest Gallery | Courtyard entrance segment beside the reception desk | `(-1, 2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west_courtyard` | `court` | West Courtyard North Section | Covered passage that bypasses the central foot traffic | `(-2, 1)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `ticket_shelter` | `court` | Rain-Shelter Waiting Area | Covered open area used by visitors after the opening was postponed | `(-1, 3)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `garden_walk` | `court` | Courtyard Maintenance Walk | Covered walkway along the outer edge of the waiting area | `(-2, 3)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `garden_corner` | `court` | Drainage Maintenance Platform | End of the maintenance walk; the ditch cannot be crossed here into the laboratory | `(-3, 3)` | `courtyard` | `[]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `east_courtyard` | `court` | East Courtyard Cloister | The other side of the covered courtyard, connecting the reception desk and the east gallery | `(1, 1)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `southeast_gallery` | `court` | Southeast Rain Gallery | Covered route from the reception desk to the packing and loading area | `(1, 2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `loading_bay` | `court` | Internal Loading Bay | Temporary holding area after exhibits are handed in; not the endpoint of sample examination | `(2, 1)` | `warehouse` | `["covered"]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `store` | `court` | Packing Materials Store | Storage room for unused packaging | `(3, 0)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `packing` | `court` | Packing Area | Clean packing surface beside the east examination wing | `(3, -1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `optics_store` | `court` | Optics Spare-Parts Room | Equipment storage space beside the west examination lobby | `(-2, -1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `archive_shelf` | `court` | North Closed Archive Cabinets | Footprint of the fixed cabinet wall in the north wing; not a walking passage | `(0, -3)` | `wall` | `["closed_storage"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `west_wall` | `court` | West Workshop Glass Wall | The workshop cannot be entered directly from the courtyard | `(-3, 1)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `drain` | `court` | West Drain | Rainwater drainage ditch; must not be waded across with a box | `(-3, 2)` | `drain` | `["barrier"]` | `true / false` | `Assets/terrain/Myth/water.json` |
| `waterbed` | `court` | Atrium Water Basin | Separates the roads on both sides; must not be entered as a shortcut | `(-2, 2)` | `garden` | `["barrier"]` | `true / false` | `Assets/terrain/Myth/water.json` |
| `dark_partition` | `court` | Light-Blocking Partition | Solid partition between the north working wing and the optics spare-parts area | `(-1, -2)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `north_wall` | `court` | North Cataloguing Wing Outer Wall | Building boundary formed by fixed glass and a light-blocking layer | `(1, -3)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `cold_wall` | `court` | Cold-Light Wing North Wall | Boundary of a solid working wing not open to the outdoors | `(2, -3)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `glass_corner` | `court` | Northeast Glass Corner | Fixed building boundary | `(3, -3)` | `wall` | `["wall"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `ventilation` | `court` | Ventilation Equipment Base | Fixed equipment footprint; cannot be crossed from the packing area | `(3, -2)` | `wall` | `["barrier"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_a` | `court` | West Boundary 1 | Fixed glass perimeter; not walking ground | `(-4, 0)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_b` | `court` | West Boundary 2 | Fixed glass perimeter; not walking ground | `(-4, 1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_c` | `court` | West Boundary 3 | Fixed glass perimeter; not walking ground | `(-4, 2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_d` | `court` | West Boundary 4 | Fixed glass perimeter; not walking ground | `(-4, 3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_e` | `court` | Southwest Boundary | Fixed glass perimeter; not walking ground | `(-4, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_f` | `court` | South Boundary 1 | Fixed glass perimeter; not walking ground | `(-3, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_g` | `court` | South Boundary 2 | Fixed glass perimeter; not walking ground | `(-2, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_h` | `court` | South Boundary 3 | Fixed glass perimeter; not walking ground | `(-1, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `gate` | `court` | Courtyard Main Gate | Inner side of the formal entrance where visitors and materials are handed into the complex | `(0, 4)` | `floor` | `["entrance"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `wall_i` | `court` | Southeast Boundary 1 | Fixed glass perimeter; not walking ground | `(1, 3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_j` | `court` | Southeast Boundary 2 | Fixed glass perimeter; not walking ground | `(2, 2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_k` | `court` | East Boundary 1 | Fixed glass perimeter; not walking ground | `(3, 1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_l` | `court` | East Boundary 2 | Fixed glass perimeter; not walking ground | `(4, 0)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_m` | `court` | East Boundary 3 | Fixed glass perimeter; not walking ground | `(4, -1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_n` | `court` | East Boundary 4 | Fixed glass perimeter; not walking ground | `(4, -2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_o` | `court` | Northeast Boundary | Fixed glass perimeter; not walking ground | `(4, -3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_p` | `court` | North Boundary 1 | Fixed glass perimeter; not walking ground | `(4, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_q` | `court` | North Boundary 2 | Fixed glass perimeter; not walking ground | `(3, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_r` | `court` | North Boundary 3 | Fixed glass perimeter; not walking ground | `(2, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_s` | `court` | North Boundary 4 | Fixed glass perimeter; not walking ground | `(1, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_t` | `court` | Northwest Boundary 1 | Fixed glass perimeter; not walking ground | `(0, -4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_u` | `court` | Northwest Boundary 2 | Fixed glass perimeter; not walking ground | `(-1, -3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_v` | `court` | Northwest Boundary 3 | Fixed glass perimeter; not walking ground | `(-2, -2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |
| `wall_w` | `court` | Northwest Boundary 4 | Fixed glass perimeter; not walking ground | `(-3, -1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Myth/wall.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_entrance` | `gate` | `entrance` | `road` | Main gate inner segment | Enters the covered front lobby | `[]` | `true / true` |
| `entrance_reception` | `entrance` | `reception` | `door` | Reception hall door | The front lobby adjoins the reception desk | `[]` | `true / true` |
| `reception_south_gallery` | `reception` | `south_gallery` | `road` | South gallery entrance | Covered transport passage | `[]` | `true / true` |
| `south_gallery_passage` | `south_gallery` | `passage` | `road` | South gallery inner segment | Reaches the central passage segment by segment | `[]` | `true / true` |
| `passage_west_approach` | `passage` | `west_approach` | `road` | West gallery entrance | Covered transport passage | `[]` | `true / true` |
| `west_approach_west_lobby` | `west_approach` | `west_lobby` | `road` | West examination wing front segment | Reaches the lobby segment by segment | `[]` | `true / true` |
| `west_lobby_west` | `west_lobby` | `west` | `door` | Transmission workshop door | The four boxes pass through the lobby together into the room | `[]` | `true / true` |
| `passage_east_gallery` | `passage` | `east_gallery` | `road` | East gallery entrance | Covered transport passage | `[]` | `true / true` |
| `east_gallery_east` | `east_gallery` | `east` | `door` | East workshop door | Reaches the east wing preparation table | `[]` | `true / true` |
| `passage_north_gallery` | `passage` | `north_gallery` | `road` | North gallery entrance | Alternative route to the central passage | `[]` | `true / true` |
| `north_gallery_north_walk` | `north_gallery` | `north_walk` | `road` | North corridor segment | Covered alternative route | `[]` | `true / true` |
| `north_walk_west_lobby` | `north_walk` | `west_lobby` | `road` | West lobby north connecting segment | Can bypass the west gallery to reach the same lobby | `[]` | `true / true` |
| `west_lobby_optics_store` | `west_lobby` | `optics_store` | `door` | Optics spare-parts door | Function room beside the lobby | `[]` | `true / true` |
| `reception_southwest_gallery` | `reception` | `southwest_gallery` | `road` | Southwest gallery entrance | Covered courtyard route | `[]` | `true / true` |
| `southwest_gallery_courtyard_path` | `southwest_gallery` | `courtyard_path` | `road` | West courtyard south segment | Does not step into the water basin | `[]` | `true / true` |
| `courtyard_path_west_approach` | `courtyard_path` | `west_approach` | `road` | West courtyard return segment | Covered transport passage | `[]` | `true / true` |
| `courtyard_path_west_courtyard` | `courtyard_path` | `west_courtyard` | `road` | West courtyard cross segment | Can bypass the central foot traffic | `[]` | `true / true` |
| `west_courtyard_west_lobby` | `west_courtyard` | `west_lobby` | `road` | West courtyard lobby segment | Examination entrance of the courtyard route | `[]` | `true / true` |
| `entrance_ticket_shelter` | `entrance` | `ticket_shelter` | `road` | Waiting-area entrance | Covered waiting area | `[]` | `true / true` |
| `ticket_shelter_southwest_gallery` | `ticket_shelter` | `southwest_gallery` | `road` | Waiting-area return segment | Leads back to the reception area | `[]` | `true / true` |
| `ticket_shelter_garden_walk` | `ticket_shelter` | `garden_walk` | `road` | Maintenance walk entrance | Walk along the outer side of the pool | `[]` | `true / true` |
| `garden_walk_garden_corner` | `garden_walk` | `garden_corner` | `road` | Maintenance walk final segment | Stops at the drainage maintenance platform | `[]` | `true / true` |
| `reception_southeast_gallery` | `reception` | `southeast_gallery` | `road` | Southeast rain gallery entrance | Covered material transport passage | `[]` | `true / true` |
| `southeast_gallery_east_courtyard` | `southeast_gallery` | `east_courtyard` | `road` | East courtyard south segment | Covered along the entire route | `[]` | `true / true` |
| `east_courtyard_east_gallery` | `east_courtyard` | `east_gallery` | `road` | East courtyard return segment | Optional east wing entrance route | `[]` | `true / true` |
| `east_courtyard_loading_bay` | `east_courtyard` | `loading_bay` | `road` | Loading corridor | In-house handover route | `[]` | `true / true` |
| `loading_bay_store` | `loading_bay` | `store` | `door` | Packing materials store entrance | Enters the packing materials store from the loading area | `[]` | `true / true` |
| `store_packing` | `store` | `packing` | `door` | Packing preparation door | Actual entrance between function rooms | `[]` | `true / true` |
| `packing_east` | `packing` | `east` | `door` | East table packing side door | Clean passage between packing and sorting | `[]` | `true / true` |
| `east_loading_bay` | `east` | `loading_bay` | `door` | East table loading side door | Another in-house entrance to the loading area | `[]` | `true / true` |
| `west_glass_boundary` | `west` | `west_wall` | `border` | West table glass boundary | Adjoins but cannot be crossed | `[]` | `true / false` |
| `west_drain_boundary` | `west_wall` | `drain` | `border` | West-wall drain bank | The ditch is not a road | `[]` | `true / false` |
| `drain_waterbed_boundary` | `drain` | `waterbed` | `border` | Atrium drainage edge | Adjoins the pool ditch but cannot be entered | `[]` | `true / false` |
| `waterbed_courtyard_boundary` | `waterbed` | `west_courtyard` | `border` | West courtyard pool bank | Must not shortcut into the pool | `[]` | `true / false` |
| `optics_partition_boundary` | `optics_store` | `dark_partition` | `border` | West side of the light-blocking wall | Cannot pass through the solid partition | `[]` | `true / false` |
| `partition_archive_boundary` | `dark_partition` | `archive_shelf` | `border` | North working wing cabinet wall | Solid boundary continues | `[]` | `true / false` |
| `archive_north_boundary` | `archive_shelf` | `north_wall` | `border` | North cabinet wall continues | Solid boundary continues | `[]` | `true / false` |
| `north_cold_boundary` | `north_wall` | `cold_wall` | `border` | Cold-light wing north boundary | Solid boundary continues | `[]` | `true / false` |
| `cold_corner_boundary` | `cold_wall` | `glass_corner` | `border` | Northeast corner | Solid boundary continues | `[]` | `true / false` |
| `corner_vent_boundary` | `glass_corner` | `ventilation` | `border` | North side of the ventilation base | Fixed equipment cannot be crossed | `[]` | `true / false` |
| `vent_packing_boundary` | `ventilation` | `packing` | `border` | South side of the ventilation base | The packing area cannot cross north through the base | `[]` | `true / false` |
| `perimeter_ab` | `wall_a` | `wall_b` | `border` | West boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_bc` | `wall_b` | `wall_c` | `border` | West boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_cd` | `wall_c` | `wall_d` | `border` | West boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_de` | `wall_d` | `wall_e` | `border` | Southwest boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_ef` | `wall_e` | `wall_f` | `border` | South boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_fg` | `wall_f` | `wall_g` | `border` | South boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_gh` | `wall_g` | `wall_h` | `border` | South boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_hgate` | `wall_h` | `gate` | `border` | Main gate west boundary | Can only enter and leave along the main gate road | `[]` | `true / false` |
| `perimeter_gatei` | `gate` | `wall_i` | `border` | Main gate east boundary | Can only enter and leave along the main gate road | `[]` | `true / false` |
| `perimeter_ij` | `wall_i` | `wall_j` | `border` | Southeast boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_jk` | `wall_j` | `wall_k` | `border` | East boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_kl` | `wall_k` | `wall_l` | `border` | East boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_lm` | `wall_l` | `wall_m` | `border` | East boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_mn` | `wall_m` | `wall_n` | `border` | East boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_no` | `wall_n` | `wall_o` | `border` | East boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_op` | `wall_o` | `wall_p` | `border` | Northeast boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_pq` | `wall_p` | `wall_q` | `border` | North boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_qr` | `wall_q` | `wall_r` | `border` | North boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_rs` | `wall_r` | `wall_s` | `border` | North boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_st` | `wall_s` | `wall_t` | `border` | Northwest boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_tu` | `wall_t` | `wall_u` | `border` | Northwest boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_uv` | `wall_u` | `wall_v` | `border` | Northwest boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_vw` | `wall_v` | `wall_w` | `border` | Northwest boundary continues | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_wa` | `wall_w` | `wall_a` | `border` | West boundary closes | Adjoining boundary, not a road | `[]` | `true / false` |

```mermaid
flowchart LR
 subgraph court ["Glass Courtyard Complex"]
  archive_shelf{{"North Closed Archive Cabinets<br/>archive_shelf<br/>(0, -3)"}}
  cold_wall{{"Cold-Light Wing North Wall<br/>cold_wall<br/>(2, -3)"}}
  courtyard_path{{"West Courtyard Cloister<br/>courtyard_path<br/>(-1, 1)"}}
  dark_partition{{"Light-Blocking Partition<br/>dark_partition<br/>(-1, -2)"}}
  drain{{"West Drain<br/>drain<br/>(-3, 2)"}}
  east{{"East Examination Table<br/>east<br/>(2, 0)"}}
  east_courtyard{{"East Courtyard Cloister<br/>east_courtyard<br/>(1, 1)"}}
  east_gallery{{"East Gallery<br/>east_gallery<br/>(1, 0)"}}
  entrance{{"Visitor Lobby<br/>entrance<br/>(0, 3)"}}
  garden_corner{{"Drainage Maintenance Platform<br/>garden_corner<br/>(-3, 3)"}}
  garden_walk{{"Courtyard Maintenance Walk<br/>garden_walk<br/>(-2, 3)"}}
  gate{{"Courtyard Main Gate<br/>gate<br/>(0, 4)"}}
  glass_corner{{"Northeast Glass Corner<br/>glass_corner<br/>(3, -3)"}}
  loading_bay{{"Internal Loading Bay<br/>loading_bay<br/>(2, 1)"}}
  north_gallery{{"North Gallery<br/>north_gallery<br/>(0, -1)"}}
  north_walk{{"Northwest Corridor<br/>north_walk<br/>(-1, -1)"}}
  north_wall{{"North Cataloguing Wing Outer Wall<br/>north_wall<br/>(1, -3)"}}
  optics_store{{"Optics Spare-Parts Room<br/>optics_store<br/>(-2, -1)"}}
  packing{{"Packing Area<br/>packing<br/>(3, -1)"}}
  passage{{"Central Passage<br/>passage<br/>(0, 0)"}}
  reception{{"Reception Desk<br/>reception<br/>(0, 2)"}}
  south_gallery{{"South Gallery<br/>south_gallery<br/>(0, 1)"}}
  southeast_gallery{{"Southeast Rain Gallery<br/>southeast_gallery<br/>(1, 2)"}}
  southwest_gallery{{"Southwest Gallery<br/>southwest_gallery<br/>(-1, 2)"}}
  store{{"Packing Materials Store<br/>store<br/>(3, 0)"}}
  ticket_shelter{{"Rain-Shelter Waiting Area<br/>ticket_shelter<br/>(-1, 3)"}}
  ventilation{{"Ventilation Equipment Base<br/>ventilation<br/>(3, -2)"}}
  wall_a{{"West Boundary 1<br/>wall_a<br/>(-4, 0)"}}
  wall_b{{"West Boundary 2<br/>wall_b<br/>(-4, 1)"}}
  wall_c{{"West Boundary 3<br/>wall_c<br/>(-4, 2)"}}
  wall_d{{"West Boundary 4<br/>wall_d<br/>(-4, 3)"}}
  wall_e{{"Southwest Boundary<br/>wall_e<br/>(-4, 4)"}}
  wall_f{{"South Boundary 1<br/>wall_f<br/>(-3, 4)"}}
  wall_g{{"South Boundary 2<br/>wall_g<br/>(-2, 4)"}}
  wall_h{{"South Boundary 3<br/>wall_h<br/>(-1, 4)"}}
  wall_i{{"Southeast Boundary 1<br/>wall_i<br/>(1, 3)"}}
  wall_j{{"Southeast Boundary 2<br/>wall_j<br/>(2, 2)"}}
  wall_k{{"East Boundary 1<br/>wall_k<br/>(3, 1)"}}
  wall_l{{"East Boundary 2<br/>wall_l<br/>(4, 0)"}}
  wall_m{{"East Boundary 3<br/>wall_m<br/>(4, -1)"}}
  wall_n{{"East Boundary 4<br/>wall_n<br/>(4, -2)"}}
  wall_o{{"Northeast Boundary<br/>wall_o<br/>(4, -3)"}}
  wall_p{{"North Boundary 1<br/>wall_p<br/>(4, -4)"}}
  wall_q{{"North Boundary 2<br/>wall_q<br/>(3, -4)"}}
  wall_r{{"North Boundary 3<br/>wall_r<br/>(2, -4)"}}
  wall_s{{"North Boundary 4<br/>wall_s<br/>(1, -4)"}}
  wall_t{{"Northwest Boundary 1<br/>wall_t<br/>(0, -4)"}}
  wall_u{{"Northwest Boundary 2<br/>wall_u<br/>(-1, -3)"}}
  wall_v{{"Northwest Boundary 3<br/>wall_v<br/>(-2, -2)"}}
  wall_w{{"Northwest Boundary 4<br/>wall_w<br/>(-3, -1)"}}
  waterbed{{"Atrium Water Basin<br/>waterbed<br/>(-2, 2)"}}
  west{{"West Examination Table<br/>west<br/>(-3, 0)"}}
  west_approach{{"West Gallery<br/>west_approach<br/>(-1, 0)"}}
  west_courtyard{{"West Courtyard North Section<br/>west_courtyard<br/>(-2, 1)"}}
  west_lobby{{"West Examination Lobby<br/>west_lobby<br/>(-2, 0)"}}
  west_wall{{"West Workshop Glass Wall<br/>west_wall<br/>(-3, 1)"}}
 end
 gate ---|road| entrance
 entrance ---|door| reception
 reception ---|road| south_gallery
 south_gallery ---|road| passage
 passage ---|road| west_approach
 west_approach ---|road| west_lobby
 west_lobby ---|door| west
 passage ---|road| east_gallery
 east_gallery ---|door| east
 passage ---|road| north_gallery
 north_gallery ---|road| north_walk
 north_walk ---|road| west_lobby
 west_lobby ---|door| optics_store
 reception ---|road| southwest_gallery
 southwest_gallery ---|road| courtyard_path
 courtyard_path ---|road| west_approach
 courtyard_path ---|road| west_courtyard
 west_courtyard ---|road| west_lobby
 entrance ---|road| ticket_shelter
 ticket_shelter ---|road| southwest_gallery
 ticket_shelter ---|road| garden_walk
 garden_walk ---|road| garden_corner
 reception ---|road| southeast_gallery
 southeast_gallery ---|road| east_courtyard
 east_courtyard ---|road| east_gallery
 east_courtyard ---|road| loading_bay
 loading_bay ---|door| store
 store ---|door| packing
 packing ---|door| east
 east ---|door| loading_bay
 west ---|border| west_wall
 west_wall ---|border| drain
 drain ---|border| waterbed
 waterbed ---|border| west_courtyard
 optics_store ---|border| dark_partition
 dark_partition ---|border| archive_shelf
 archive_shelf ---|border| north_wall
 north_wall ---|border| cold_wall
 cold_wall ---|border| glass_corner
 glass_corner ---|border| ventilation
 ventilation ---|border| packing
 wall_a ---|border| wall_b
 wall_b ---|border| wall_c
 wall_c ---|border| wall_d
 wall_d ---|border| wall_e
 wall_e ---|border| wall_f
 wall_f ---|border| wall_g
 wall_g ---|border| wall_h
 wall_h ---|border| gate
 gate ---|border| wall_i
 wall_i ---|border| wall_j
 wall_j ---|border| wall_k
 wall_k ---|border| wall_l
 wall_l ---|border| wall_m
 wall_m ---|border| wall_n
 wall_n ---|border| wall_o
 wall_o ---|border| wall_p
 wall_p ---|border| wall_q
 wall_q ---|border| wall_r
 wall_r ---|border| wall_s
 wall_s ---|border| wall_t
 wall_t ---|border| wall_u
 wall_u ---|border| wall_v
 wall_v ---|border| wall_w
 wall_w ---|border| wall_a
```

## Round 2

First-level block table: no new entries this round. Second-level cell table: no new entries this round. Connection table: no new entries this round.

This round uses the existing west workshop. The figure below lists both the main escort route specified in the text and the courtyard loop available to personnel; An Ning brings the four boxes to the west table through the south gallery, the central passage, the west gallery and the west lobby, and the two frames are not split into mutually isolated rooms.

```mermaid
flowchart LR
 subgraph court ["Glass Courtyard Complex"]
  reception{{"Reception Desk (existing)<br/>reception<br/>(0, 2)"}}
  south_gallery{{"South Gallery (existing)<br/>south_gallery<br/>(0, 1)"}}
  passage{{"Central Passage (existing)<br/>passage<br/>(0, 0)"}}
  west_approach{{"West Gallery (existing)<br/>west_approach<br/>(-1, 0)"}}
  west_lobby{{"West Examination Lobby (existing)<br/>west_lobby<br/>(-2, 0)"}}
  west{{"West Examination Table (existing)<br/>west<br/>(-3, 0)"}}
  southwest_gallery{{"Southwest Gallery (existing)<br/>southwest_gallery<br/>(-1, 2)"}}
  courtyard_path{{"West Courtyard Cloister (existing)<br/>courtyard_path<br/>(-1, 1)"}}
  west_courtyard{{"West Courtyard North Section (existing)<br/>west_courtyard<br/>(-2, 1)"}}
 end
 reception ---|road| south_gallery
 south_gallery ---|road| passage
 passage ---|road| west_approach
 west_approach ---|road| west_lobby
 west_lobby ---|door| west
 reception ---|road| southwest_gallery
 southwest_gallery ---|road| courtyard_path
 courtyard_path ---|road| west_approach
 courtyard_path ---|road| west_courtyard
 west_courtyard ---|road| west_lobby
```

## Round 3

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `court` | `glass_court` | Glass Courtyard Complex | Covered courtyard, receiving and packing area, separate examination and cataloguing buildings; cell side length 2.6 m | `2.6` | `null` | `cold_lobby`, `cold`, `technicians_corridor` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `cold_lobby` | `court` | Cold-Light Buffer Room | Covered buffer behind the east table leading into the cold-light workshop | `(2, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `cold` | `court` | Cold-Light Room | Covered cold-light workshop; the north and south instruments have independent light paths, and the observation positions share the room's background light and spoken prompts. The two operators, the four boxes and An Ning are within nearby guarding range, and Qi Xu may witness nearby. Ding Xi's report bench is separate from the examination positions and does not show predicted content to the operators; the bench in the same room can hold the four boxes side by side for the final round's card replacement | `(2, -2)` | `laboratory` | `["covered"]` | `true / true` | `Assets/terrain/Myth/laboratory.json` |
| `technicians_corridor` | `court` | Technicians' Side Corridor | Alternative entrance from the east gallery to the cold-light buffer room, without crossing the workbench | `(1, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `east_cold_lobby` | `east` | `cold_lobby` | `door` | Cold-light wing outer door | Enters the buffer room from the east table | `[]` | `true / true` |
| `cold_lobby_cold` | `cold_lobby` | `cold` | `door` | Cold-light room inner door | The four boxes must pass through the buffer room before entering the workshop | `[]` | `true / true` |
| `east_gallery_technicians_corridor` | `east_gallery` | `technicians_corridor` | `road` | Technicians' side corridor entrance | Covered alternative route | `[]` | `true / true` |
| `technicians_corridor_cold_lobby` | `technicians_corridor` | `cold_lobby` | `road` | Cold-light buffer room side connecting segment | Must still pass through the same buffer room to enter the cold-light room | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph court ["Glass Courtyard Complex"]
  cold{{"Cold-Light Room<br/>cold<br/>(2, -2)"}}
  cold_lobby{{"Cold-Light Buffer Room<br/>cold_lobby<br/>(2, -1)"}}
  east{{"East Examination Table (existing)<br/>east<br/>(2, 0)"}}
  east_gallery{{"East Gallery (existing)<br/>east_gallery<br/>(1, 0)"}}
  technicians_corridor{{"Technicians' Side Corridor<br/>technicians_corridor<br/>(1, -1)"}}
 end
 east ---|door| cold_lobby
 cold_lobby ---|door| cold
 east_gallery ---|road| technicians_corridor
 technicians_corridor ---|road| cold_lobby
```

## Round 4

Only this round opens the cold-light room's cataloguing side door, forming the material loop cold-light room — cataloguing passage — cataloguing room — north gallery; the third round's "enter through the buffer room" condition applies to the only entrance then, and does not forbid the side door added this round. The case bench and the four new cards are in the cataloguing room, and the four physical samples and An Ning stay in the cold-light room; the samples need not be moved beside the case bench in order to reason.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `court` | `glass_court` | Glass Courtyard Complex | Covered courtyard, receiving and packing area, separate examination and cataloguing buildings; cell side length 2.6 m | `2.6` | `null` | `catalogue_passage`, `catalogue` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `catalogue_passage` | `court` | Cataloguing Passage | Independent dry passage outside the cold-light room leading to the cataloguing room | `(1, -2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `catalogue` | `court` | Cataloguing Room | Covered cataloguing workshop; the case bench can separately lay out the certificate, the case board and the four original reports, plus a writing surface for the four new cards, so that Ding Xi, Qi Xu and the two card writers work in the same room; the physical samples stay in the cold-light room | `(0, -2)` | `study` | `["covered"]` | `true / true` | `Assets/terrain/Myth/study.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `cold_catalogue_passage` | `cold` | `catalogue_passage` | `door` | Cold-light room cataloguing side door | First leave the workshop and enter the passage | `[]` | `true / true` |
| `catalogue_passage_catalogue` | `catalogue_passage` | `catalogue` | `door` | Cataloguing room door | Enter the cataloguing room through the passage | `[]` | `true / true` |
| `north_gallery_catalogue` | `north_gallery` | `catalogue` | `door` | Cataloguing room south door | Documents can be brought in from the north gallery without passing the examined samples | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph court ["Glass Courtyard Complex"]
  catalogue{{"Cataloguing Room<br/>catalogue<br/>(0, -2)"}}
  catalogue_passage{{"Cataloguing Passage<br/>catalogue_passage<br/>(1, -2)"}}
  cold{{"Cold-Light Room (existing)<br/>cold<br/>(2, -2)"}}
  north_gallery{{"North Gallery (existing)<br/>north_gallery<br/>(0, -1)"}}
 end
 cold ---|door| catalogue_passage
 catalogue_passage ---|door| catalogue
 north_gallery ---|door| catalogue
```

## Round 5

First-level block table: no new entries this round. Second-level cell table: no new entries this round. Connection table: no new entries this round.

Card replacement and the final check take place in the cold-light room, using the cataloguing passage opened in the previous round to carry back the new cards, the empty evidence folder and the case board. Qi Xu carries the board back along the cataloguing passage as the text states; the four boxes stay in the cold-light room throughout, and the original cards are placed into the evidence folder in the same room, the pockets being internal partitions of the folder rather than independent cells.

```mermaid
flowchart LR
 subgraph court ["Glass Courtyard Complex"]
  catalogue{{"Cataloguing Room (existing)<br/>catalogue<br/>(0, -2)"}}
  catalogue_passage{{"Cataloguing Passage (existing)<br/>catalogue_passage<br/>(1, -2)"}}
  cold{{"Cold-Light Room (existing)<br/>cold<br/>(2, -2)"}}
  north_gallery{{"North Gallery (existing)<br/>north_gallery<br/>(0, -1)"}}
  cold_lobby{{"Cold-Light Buffer Room (existing)<br/>cold_lobby<br/>(2, -1)"}}
 end
 catalogue ---|door| catalogue_passage
 catalogue_passage ---|door| cold
 north_gallery ---|door| catalogue
 cold_lobby ---|door| cold
```
