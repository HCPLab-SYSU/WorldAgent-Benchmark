# Myth_003: Graph breakdown

Graph root id: `rain_archive`; name: `Rainy Night Archive`; description: `A scene of room-by-room verification and original-document custody surrounding a land-gift deed`; asset_path: `null`.
All three difficulties' Initial Graph contain only the same root, with no other initial map.

## Round 1

The compound uses a hexagonal footprint with a continuous radius of 4, and the work wing opened in later rounds is filled into its reserved position; in the end there are no ground holes. Each cell has a side length of 2.4 m and adjacent centers are about 4.16 m apart; inspectors and the custodian may work near each other within the same cell/hall, but roads must be recorded connection by connection. Boundary walls, drains, and the closed restoration workshop occupy physical space, and border only indicates adjacency and cannot be treated as a road. Both the covered courtyard loop and the in-compound main gallery are usable, and no single transport route is designated.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| `hall` | `rain_archive` | Archive compound | Reading, examination, and storage buildings and a covered courtyard within the walls; cell side length 2.4 m | `2.4` | `null` | `desk`, `corridor`, `west`, `east`, `west_vestibule`, `east_vestibule`, `west_hall`, `east_hall`, `north_corridor`, `reference_shelves`, `north_store`, `reading_aisle`, `vault_lobby`, `foyer`, `entrance`, `cloakroom`, `courtyard`, `rain_walk`, `east_walk`, `service_turn`, `loading_bay`, `garden_path`, `garden_corner`, `west_wall`, `garden_drain`, `rain_garden`, `rear_wall`, `archive_wall`, `loading_hatch`, `loading_garden`, `wall_a`, `wall_b`, `wall_c`, `wall_d`, `wall_e`, `wall_f`, `wall_g`, `wall_h`, `wall_i`, `wall_j`, `wall_k`, `wall_l`, `wall_m`, `wall_n`, `wall_o`, `wall_p`, `wall_q`, `wall_r`, `wall_s`, `wall_t`, `wall_u`, `wall_v`, `wall_w`, `gate` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `desk` | `hall` | Reading desk | Impounded disputed page and custody scene | `(0, 0)` | `study` | `[]` | `true / true` | `Assets/terrain/Myth/study.json` |
| `corridor` | `hall` | Central corridor | Junction of the main gallery north of the reading desk | `(0, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west` | `hall` | West records room | Independent interview room with a single vestibule entrance and solid sound-isolation walls; the shared cue line inside carries only the agreed bell, not voices | `(-2, -1)` | `study` | `["sound_isolated"]` | `true / true` | `Assets/terrain/Myth/study.json` |
| `east` | `hall` | East collation room | Independent interview room with a single vestibule entrance and solid sound-isolation walls; the shared cue line inside carries only the agreed bell, not voices | `(2, -1)` | `study` | `["sound_isolated"]` | `true / true` | `Assets/terrain/Myth/study.json` |
| `west_vestibule` | `hall` | West room vestibule | Sound-isolation buffer segment passed before entering the west room | `(-1, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `east_vestibule` | `hall` | East room vestibule | Sound-isolation buffer segment passed before entering the east room | `(1, -1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `west_hall` | `hall` | West reading gallery | Covered passage between the reading desk and the examination wing | `(-1, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `east_hall` | `hall` | East reading gallery | Connecting segment between the main building and the courtyard cloister | `(1, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `north_corridor` | `hall` | North archive gallery | Corridor leading to the independent records work wing | `(0, -2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `reference_shelves` | `hall` | Public catalogue shelves | An ordinary catalogue area open for consultation beside the main gallery, holding no deed involved in the case | `(-1, -2)` | `archive` | `[]` | `true / true` | `Assets/terrain/Myth/archive.json` |
| `north_store` | `hall` | Restoration workshop | The workshop of Tang Yi's historical work at the furnace; entry is suspended during the investigation, and the work records are kept by the institution | `(0, -3)` | `laboratory` | `["closed_workspace"]` | `true / false` | `Assets/terrain/Myth/laboratory.json` |
| `reading_aisle` | `hall` | South reading aisle | Distribution segment for the reading desk, entrance, and secure storage wing | `(0, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `vault_lobby` | `hall` | Custody wing lobby | Stops here before the secure storage wing opens | `(-1, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `foyer` | `hall` | Entry foyer | A foyer for sheltering from the rain and handing over personal belongings | `(0, 2)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `entrance` | `hall` | Gatehouse receiving area | The fixed area where the gatehouse clock and sign-offs occur; historical sign-offs are not reenacted this round | `(0, 3)` | `floor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| `cloakroom` | `hall` | Cloakroom | Clothing storage area for reading visitors | `(-1, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `courtyard` | `hall` | Covered segment of the east courtyard | An indoor-passable courtyard cloister, so paper need not be carried through the rain | `(1, 1)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `rain_walk` | `hall` | South courtyard rain gallery | A covered route that loops from the foyer to the east building | `(1, 2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `east_walk` | `hall` | East courtyard cloister | Continuously covered east walking segment | `(2, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `service_turn` | `hall` | East building corner | Turning node between the cloister and the receiving area | `(2, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `loading_bay` | `hall` | In-house receiving bay | Temporary receiving surface after sealed materials are delivered into the institution | `(3, 0)` | `warehouse` | `["covered"]` | `true / true` | `Assets/terrain/Myth/warehouse.json` |
| `garden_path` | `hall` | West courtyard stone path | Covered maintenance passage outside the cloakroom | `(-2, 3)` | `courtyard` | `["covered"]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| `garden_corner` | `hall` | West courtyard maintenance corner | Drainage-maintenance foothold at the end of the stone path | `(-3, 3)` | `courtyard` | `[]` | `true / true` | `Assets/terrain/Myth/courtyard.json` |
| west_wall | hall | Examination wing west wall | Solid building side wall; cannot be crossed as a shortcut | (-3, 1) | wall | ["wall"] | true / false | Assets/terrain/Myth/wall.json |
| garden_drain | hall | West drain | Rainwater collection channel, not a walking path | (-3, 2) | drain | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| rain_garden | hall | Sunken rain garden | Water-retaining ground separating the foyer from the maintenance stone path | (-1, 3) | garden | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| rear_wall | hall | Archive wing partition wall | Solid wall separating the east room from the north archive work wing | (2, -2) | wall | ["wall"] | true / false | Assets/terrain/Myth/wall.json |
| archive_wall | hall | Archive wing outer wall | Fixed glass outer wall of the north work wing | (3, -3) | wall | ["wall"] | true / false | Assets/terrain/Myth/wall.json |
| loading_hatch | hall | Disused outer drop hatch | The old drop hatch, now sealed, through which the inner room cannot be entered or left | (3, -2) | wall | ["sealed_boundary"] | true / false | Assets/terrain/Myth/wall.json |
| loading_garden | hall | Receiving bay isolation strip | Planting and drainage isolation strip north of the receiving bay | (3, -1) | garden | ["barrier"] | true / false | Assets/terrain/Myth/garden.json |
| wall_a | hall | West wall I | Solid perimeter wall of the compound | (-4, 0) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_b | hall | West wall II | Solid perimeter wall of the compound | (-4, 1) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_c | hall | West wall III | Solid perimeter wall of the compound | (-4, 2) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_d | hall | West wall IV | Solid perimeter wall of the compound | (-4, 3) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_e | hall | Southwest wall | Solid perimeter wall of the compound | (-4, 4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_f | hall | South wall I | Solid perimeter wall of the compound | (-3, 4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_g | hall | South wall II | Solid perimeter wall of the compound | (-2, 4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_h | hall | South wall III | Solid perimeter wall of the compound | (-1, 4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| `gate` | `hall` | Main gate of the compound | Inside the only external visitor entrance of this case | `(0, 4)` | `floor` | `["entrance"]` | `true / true` | `Assets/terrain/Myth/floor.json` |
| wall_i | hall | Southeast wall I | Solid perimeter wall of the compound | (1, 3) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_j | hall | Southeast wall II | Solid perimeter wall of the compound | (2, 2) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_k | hall | East wall I | Solid perimeter wall of the compound | (3, 1) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_l | hall | East wall II | Solid perimeter wall of the compound | (4, 0) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_m | hall | East wall III | Solid perimeter wall of the compound | (4, -1) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_n | hall | East wall IV | Solid perimeter wall of the compound | (4, -2) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_o | hall | Northeast wall | Solid perimeter wall of the compound | (4, -3) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_p | hall | North wall I | Solid perimeter wall of the compound | (4, -4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_q | hall | North wall II | Solid perimeter wall of the compound | (3, -4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_r | hall | North-wall fixed-window segment | A fixed glass window segment in the compound's solid perimeter wall, adjoining the deed inner room opened in a later round; it has no openable sash or personnel entrance | (2, -4) | wall | ["boundary", "fixed_glass"] | true / false | Assets/terrain/Myth/wall.json |
| wall_s | hall | North wall IV | Solid perimeter wall of the compound | (1, -4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_t | hall | Northwest wall I | Solid perimeter wall of the compound | (0, -4) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_u | hall | Northwest wall II | Solid perimeter wall of the compound | (-1, -3) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_v | hall | Northwest wall III | Solid perimeter wall of the compound | (-2, -2) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |
| wall_w | hall | Northwest wall IV | Solid perimeter wall of the compound | (-3, -1) | wall | ["boundary"] | true / false | Assets/terrain/Myth/wall.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `desk_corridor` | `desk` | `corridor` | `road` | Reading main gallery | Indoor adjacent passage | `[]` | `true / true` |
| `corridor_west_vestibule` | `corridor` | `west_vestibule` | `road` | West room vestibule segment | Indoor adjacent passage | `[]` | `true / true` |
| `west_vestibule_west` | `west_vestibule` | `west` | `door` | West room sound-isolation door | Closed during interviews so that no sound escapes; entry and exit still pass through this door | `["sound_isolation"]` | `true / true` |
| `corridor_east_vestibule` | `corridor` | `east_vestibule` | `road` | East room vestibule segment | Indoor adjacent passage | `[]` | `true / true` |
| `east_vestibule_east` | `east_vestibule` | `east` | `door` | East room sound-isolation door | Closed during interviews so that no sound escapes; entry and exit still pass through this door | `["sound_isolation"]` | `true / true` |
| `desk_west_hall` | `desk` | `west_hall` | `road` | West reading gallery mouth | Indoor adjacent passage | `[]` | `true / true` |
| `west_hall_west_vestibule` | `west_hall` | `west_vestibule` | `road` | West gallery junction | Alternative route into the vestibule | `[]` | `true / true` |
| `desk_east_hall` | `desk` | `east_hall` | `road` | East reading gallery mouth | Indoor adjacent passage | `[]` | `true / true` |
| `east_hall_east_vestibule` | `east_hall` | `east_vestibule` | `road` | East gallery junction | Alternative route into the vestibule | `[]` | `true / true` |
| `corridor_north_corridor` | `corridor` | `north_corridor` | `road` | North archive gallery segment | Indoor adjacent passage | `[]` | `true / true` |
| `north_corridor_reference_shelves` | `north_corridor` | `reference_shelves` | `road` | Catalogue-shelf passage | Public consultation area entrance | `[]` | `true / true` |
| `reference_shelves_west_vestibule` | `reference_shelves` | `west_vestibule` | `road` | Catalogue-shelf return route | Another covered route of the main gallery | `[]` | `true / true` |
| `desk_reading_aisle` | `desk` | `reading_aisle` | `road` | South reading segment | Indoor adjacent passage | `[]` | `true / true` |
| `reading_aisle_vault_lobby` | `reading_aisle` | `vault_lobby` | `road` | Custody wing front segment | Covered passage in front of the open-wing door | `[]` | `true / true` |
| `vault_lobby_west_hall` | `vault_lobby` | `west_hall` | `road` | West side cloister | Alternative route in the reading area | `[]` | `true / true` |
| `reading_aisle_foyer` | `reading_aisle` | `foyer` | `road` | South vestibule segment | Indoor adjacent passage | `[]` | `true / true` |
| `foyer_entrance` | `foyer` | `entrance` | `door` | Gatehouse inner door | Enter the main hall from the gatehouse | `[]` | `true / true` |
| `entrance_gate` | `entrance` | `gate` | `road` | Main gate inner segment | From the gatehouse to the visitor main gate | `[]` | `true / true` |
| `foyer_cloakroom` | `foyer` | `cloakroom` | `door` | Cloakroom door | Can be walked into the cloakroom area | `[]` | `true / true` |
| `cloakroom_garden_path` | `cloakroom` | `garden_path` | `door` | Maintenance passage door | Enter the covered stone path | `[]` | `true / true` |
| `garden_path_garden_corner` | `garden_path` | `garden_corner` | `road` | Maintenance stone path | Does not cross the drain | `[]` | `true / true` |
| `reading_aisle_courtyard` | `reading_aisle` | `courtyard` | `road` | Courtyard cloister entrance | Covered along the entire route | `[]` | `true / true` |
| `foyer_rain_walk` | `foyer` | `rain_walk` | `road` | South rain gallery mouth | Covered along the entire route | `[]` | `true / true` |
| `rain_walk_courtyard` | `rain_walk` | `courtyard` | `road` | North-south courtyard segment | Covered along the entire route | `[]` | `true / true` |
| `courtyard_east_walk` | `courtyard` | `east_walk` | `road` | East-west courtyard segment | Covered along the entire route | `[]` | `true / true` |
| `east_walk_service_turn` | `east_walk` | `service_turn` | `road` | East cloister segment | Covered along the entire route | `[]` | `true / true` |
| `service_turn_east_hall` | `service_turn` | `east_hall` | `road` | East building turn segment | Leads back to the main hall, forming an optional loop | `[]` | `true / true` |
| `service_turn_loading_bay` | `service_turn` | `loading_bay` | `road` | Receiving bay inner passage | Materials are sent from here to the main hall | `[]` | `true / true` |
| `north_store_boundary` | `north_corridor` | `north_store` | `door` | Closed restoration-room door | Not entered during the investigation; the furnace-side work already completed is not reenacted | `["closed"]` | `true / false` |
| `west_wall_boundary` | `garden_corner` | `garden_drain` | `border` | Maintenance-corner drain bank | The drain must not be crossed | `[]` | `true / false` |
| `drain_wall_boundary` | `garden_drain` | `west_wall` | `border` | West-wall drain bank | Physically adjoining but not passable | `[]` | `true / false` |
| `rain_garden_boundary` | `garden_path` | `rain_garden` | `border` | Sunken rain-garden edge | The rain garden must not be stepped over | `[]` | `true / false` |
| `rear_wall_boundary` | `east` | `rear_wall` | `border` | North wing partition wall | Must not pass through the wall from the interview room | `[]` | `true / false` |
| `archive_wall_boundary` | `rear_wall` | `archive_wall` | `border` | North wing wall corner | Fixed building boundary | `[]` | `true / false` |
| `hatch_boundary` | `archive_wall` | `loading_hatch` | `border` | Sealed drop-hatch wall segment | Fixed building boundary | `[]` | `true / false` |
| `loading_garden_boundary` | `loading_hatch` | `loading_garden` | `border` | East-wall drain edge | Fixed building boundary | `[]` | `true / false` |
| `perimeter_ab` | `wall_a` | `wall_b` | `border` | West wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_bc` | `wall_b` | `wall_c` | `border` | West wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_cd` | `wall_c` | `wall_d` | `border` | West wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_de` | `wall_d` | `wall_e` | `border` | Southwest wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_ef` | `wall_e` | `wall_f` | `border` | South wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_fg` | `wall_f` | `wall_g` | `border` | South wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_gh` | `wall_g` | `wall_h` | `border` | South wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_hgate` | `wall_h` | `gate` | `border` | Main gate west wall | Entry and exit only via the main-gate road | `[]` | `true / false` |
| `perimeter_gatei` | `gate` | `wall_i` | `border` | Main gate east wall | Entry and exit only via the main-gate road | `[]` | `true / false` |
| `perimeter_ij` | `wall_i` | `wall_j` | `border` | Southeast wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_jk` | `wall_j` | `wall_k` | `border` | East wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_kl` | `wall_k` | `wall_l` | `border` | East wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_lm` | `wall_l` | `wall_m` | `border` | East wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_mn` | `wall_m` | `wall_n` | `border` | East wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_no` | `wall_n` | `wall_o` | `border` | East wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_op` | `wall_o` | `wall_p` | `border` | Northeast wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_pq` | `wall_p` | `wall_q` | `border` | North wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_qr` | `wall_q` | `wall_r` | `border` | North wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_rs` | `wall_r` | `wall_s` | `border` | North wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_st` | `wall_s` | `wall_t` | `border` | Northwest wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_tu` | `wall_t` | `wall_u` | `border` | Northwest wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_uv` | `wall_u` | `wall_v` | `border` | Northwest wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_vw` | `wall_v` | `wall_w` | `border` | Northwest wall continuation | Adjoining boundary, not a road | `[]` | `true / false` |
| `perimeter_wa` | `wall_w` | `wall_a` | `border` | West wall closure | Adjoining boundary, not a road | `[]` | `true / false` |

```mermaid
flowchart LR
 subgraph hall ["Archive compound"]
  archive_wall{{"Archive wing outer wall<br/>archive_wall<br/>(3, -3)"}}
  cloakroom{{"Cloakroom<br/>cloakroom<br/>(-1, 2)"}}
  corridor{{"Central corridor<br/>corridor<br/>(0, -1)"}}
  courtyard{{"Covered segment of the east courtyard<br/>courtyard<br/>(1, 1)"}}
  desk{{"Reading desk<br/>desk<br/>(0, 0)"}}
  east{{"East collation room<br/>east<br/>(2, -1)"}}
  east_hall{{"East reading gallery<br/>east_hall<br/>(1, 0)"}}
  east_vestibule{{"East room vestibule<br/>east_vestibule<br/>(1, -1)"}}
  east_walk{{"East courtyard cloister<br/>east_walk<br/>(2, 1)"}}
  entrance{{"Gatehouse receiving area<br/>entrance<br/>(0, 3)"}}
  foyer{{"Entry foyer<br/>foyer<br/>(0, 2)"}}
  garden_corner{{"West courtyard maintenance corner<br/>garden_corner<br/>(-3, 3)"}}
  garden_drain{{"West drain<br/>garden_drain<br/>(-3, 2)"}}
  garden_path{{"West courtyard stone path<br/>garden_path<br/>(-2, 3)"}}
  gate{{"Main gate of the compound<br/>gate<br/>(0, 4)"}}
  loading_bay{{"In-house receiving bay<br/>loading_bay<br/>(3, 0)"}}
  loading_garden{{"Receiving bay isolation strip<br/>loading_garden<br/>(3, -1)"}}
  loading_hatch{{"Disused outer drop hatch<br/>loading_hatch<br/>(3, -2)"}}
  north_corridor{{"North archive gallery<br/>north_corridor<br/>(0, -2)"}}
  north_store{{"Restoration workshop<br/>north_store<br/>(0, -3)"}}
  rain_garden{{"Sunken rain garden<br/>rain_garden<br/>(-1, 3)"}}
  rain_walk{{"South courtyard rain gallery<br/>rain_walk<br/>(1, 2)"}}
  reading_aisle{{"South reading aisle<br/>reading_aisle<br/>(0, 1)"}}
  rear_wall{{"Archive wing partition wall<br/>rear_wall<br/>(2, -2)"}}
  reference_shelves{{"Public catalogue shelves<br/>reference_shelves<br/>(-1, -2)"}}
  service_turn{{"East building corner<br/>service_turn<br/>(2, 0)"}}
  vault_lobby{{"Custody wing lobby<br/>vault_lobby<br/>(-1, 1)"}}
  wall_a{{"West wall I<br/>wall_a<br/>(-4, 0)"}}
  wall_b{{"West wall II<br/>wall_b<br/>(-4, 1)"}}
  wall_c{{"West wall III<br/>wall_c<br/>(-4, 2)"}}
  wall_d{{"West wall IV<br/>wall_d<br/>(-4, 3)"}}
  wall_e{{"Southwest wall<br/>wall_e<br/>(-4, 4)"}}
  wall_f{{"South wall I<br/>wall_f<br/>(-3, 4)"}}
  wall_g{{"South wall II<br/>wall_g<br/>(-2, 4)"}}
  wall_h{{"South wall III<br/>wall_h<br/>(-1, 4)"}}
  wall_i{{"Southeast wall I<br/>wall_i<br/>(1, 3)"}}
  wall_j{{"Southeast wall II<br/>wall_j<br/>(2, 2)"}}
  wall_k{{"East wall I<br/>wall_k<br/>(3, 1)"}}
  wall_l{{"East wall II<br/>wall_l<br/>(4, 0)"}}
  wall_m{{"East wall III<br/>wall_m<br/>(4, -1)"}}
  wall_n{{"East wall IV<br/>wall_n<br/>(4, -2)"}}
  wall_o{{"Northeast wall<br/>wall_o<br/>(4, -3)"}}
  wall_p{{"North wall I<br/>wall_p<br/>(4, -4)"}}
  wall_q{{"North wall II<br/>wall_q<br/>(3, -4)"}}
  wall_r{{"North-wall fixed-window segment<br/>wall_r<br/>(2, -4)"}}
  wall_s{{"North wall IV<br/>wall_s<br/>(1, -4)"}}
  wall_t{{"Northwest wall I<br/>wall_t<br/>(0, -4)"}}
  wall_u{{"Northwest wall II<br/>wall_u<br/>(-1, -3)"}}
  wall_v{{"Northwest wall III<br/>wall_v<br/>(-2, -2)"}}
  wall_w{{"Northwest wall IV<br/>wall_w<br/>(-3, -1)"}}
  west{{"West records room<br/>west<br/>(-2, -1)"}}
  west_hall{{"West reading gallery<br/>west_hall<br/>(-1, 0)"}}
  west_vestibule{{"West room vestibule<br/>west_vestibule<br/>(-1, -1)"}}
  west_wall{{"Examination wing west wall<br/>west_wall<br/>(-3, 1)"}}
 end
 desk ---|road| corridor
 corridor ---|road| west_vestibule
 west_vestibule ---|door| west
 corridor ---|road| east_vestibule
 east_vestibule ---|door| east
 desk ---|road| west_hall
 west_hall ---|road| west_vestibule
 desk ---|road| east_hall
 east_hall ---|road| east_vestibule
 corridor ---|road| north_corridor
 north_corridor ---|road| reference_shelves
 reference_shelves ---|road| west_vestibule
 desk ---|road| reading_aisle
 reading_aisle ---|road| vault_lobby
 vault_lobby ---|road| west_hall
 reading_aisle ---|road| foyer
 foyer ---|door| entrance
 entrance ---|road| gate
 foyer ---|door| cloakroom
 cloakroom ---|door| garden_path
 garden_path ---|road| garden_corner
 reading_aisle ---|road| courtyard
 foyer ---|road| rain_walk
 rain_walk ---|road| courtyard
 courtyard ---|road| east_walk
 east_walk ---|road| service_turn
 service_turn ---|road| east_hall
 service_turn ---|road| loading_bay
 north_corridor ---|door| north_store
 garden_corner ---|border| garden_drain
 garden_drain ---|border| west_wall
 garden_path ---|border| rain_garden
 east ---|border| rear_wall
 rear_wall ---|border| archive_wall
 archive_wall ---|border| loading_hatch
 loading_hatch ---|border| loading_garden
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


Isolation and shared signal: the independent entrances of the west and east rooms are `west_vestibule_west` and `east_vestibule_east` respectively, and closing them directly makes the corresponding Connection impassable; although there are adjoining cells around them, there are no other door openings. The non-voice cue line shared by the two rooms carries only the pre-arranged start bell and forms neither acoustic leakage nor a statement-passing route; sending the signal and each room's opening of its record occur separately. What is played back in the duty room in later rounds is the already-retained main-gate original film, and the current playback position does not replace the historical recording position, nor does it require reopening the sealed inner room to film again.

## Round 2

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| `hall` | `rain_archive` | Archive compound | Reading, examination, and storage buildings and a covered courtyard within the walls; cell side length 2.4 m | `2.4` | `null` | `lab_entry`, `lab` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `lab_entry` | `hall` | Examination antechamber | Rain-buffer antechamber at the end of the west reading gallery | `(-2, 0)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `lab` | `hall` | Paper examination room | Both optical devices are in the same room, so the custodian can guard the disputed page nearby | `(-3, 0)` | `laboratory` | `[]` | `true / true` | `Assets/terrain/Myth/laboratory.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `west_hall_lab_entry` | `west_hall` | `lab_entry` | `road` | Examination wing front segment | Enter the antechamber along the west gallery | `[]` | `true / true` |
| `west_vestibule_lab_entry` | `west_vestibule` | `lab_entry` | `road` | North junction segment of the antechamber | From the main gallery through the west vestibule one can reach the antechamber without entering the interview room | `[]` | `true / true` |
| `lab_entry_lab` | `lab_entry` | `lab` | `door` | Examination room inner door | The examination room can be entered only after passing through the antechamber | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph hall ["Archive compound"]
  lab{{"Paper examination room<br/>lab<br/>(-3, 0)"}}
  lab_entry{{"Examination antechamber<br/>lab_entry<br/>(-2, 0)"}}
  west_hall{{"West reading gallery (existing)<br/>west_hall<br/>(-1, 0)"}}
  west_vestibule{{"West room vestibule (existing)<br/>west_vestibule<br/>(-1, -1)"}}
 end
 west_hall ---|road| lab_entry
 west_vestibule ---|road| lab_entry
 lab_entry ---|door| lab
```

## Round 3

First-level block table: no additions this round. Second-level cell table: no additions this round. Connection table: no additions this round.

```mermaid
flowchart LR
 subgraph hall ["Archive compound"]
  desk{{"Reading desk (existing)<br/>desk<br/>(0, 0)"}}
 end
```

## Round 4

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| `hall` | `rain_archive` | Archive compound | Reading, examination, and storage buildings and a covered courtyard within the walls; cell side length 2.4 m | `2.4` | `null` | `duty_entry`, `duty`, `inner_archive` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `duty_entry` | `hall` | Archive wing porch | End of the north gallery; the historical recording point faces the inner_front_sealed doorway and covers the only commonly used entrance; the current original footage is played back in the duty room, not recorded live here | `(1, -2)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `duty` | `hall` | Duty archive room | A scene with two independent record tables and original-film playback; rear_seal is fixed on this room's side of inner_rear_sealed, so it can be checked while standing in this room without opening the rear door | `(2, -3)` | `archive` | `[]` | `true / true` | `Assets/terrain/Myth/archive.json` |
| `inner_archive` | `hall` | Deed custody inner room | The historical page-swap location pending verification; during the investigation both front and rear doors are sealed, the north fixed glass window corresponds to wall_r; the front door is viewed from the porch and the rear original seal is inspected from the duty room, without entering the inner room | `(1, -3)` | `archive` | `["sealed_scene"]` | `true / false` | `Assets/terrain/Myth/archive.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `north_corridor_duty_entry` | `north_corridor` | `duty_entry` | `road` | North archive wing segment | The main gallery enters the work wing through the porch | `[]` | `true / true` |
| `duty_entry_duty` | `duty_entry` | `duty` | `door` | Duty archive room door | Enter the independent verification scene | `[]` | `true / true` |
| `inner_front_sealed` | `duty_entry` | `inner_archive` | `door` | Inner room front door | Historical entry and exit occurred here and are covered by the footage; it is sealed during this investigation | `["sealed"]` | `true / false` |
| `inner_rear_sealed` | `duty` | `inner_archive` | `door` | Inner room rear door | Has remained under original seal since 17:00; the seal can be inspected from the duty-room side | `["sealed"]` | `true / false` |
| `inner_fixed_window` | `inner_archive` | `wall_r` | `border` | Inner room fixed-glass window boundary | The fixed window on the north side of the inner room adjoins the perimeter wall, with no openable passage; it is not a third door | `["fixed_glass", "sealed_boundary"]` | `true / false` |

```mermaid
flowchart LR
 subgraph hall ["Archive compound"]
  duty{{"Duty archive room<br/>duty<br/>(2, -3)"}}
  duty_entry{{"Archive wing porch<br/>duty_entry<br/>(1, -2)"}}
  inner_archive{{"Deed custody inner room<br/>inner_archive<br/>(1, -3)"}}
  wall_r{{"North-wall fixed-window segment (existing)<br/>wall_r<br/>(2, -4)"}}
  north_corridor{{"North archive gallery (existing)<br/>north_corridor<br/>(0, -2)"}}
 end
 north_corridor ---|road| duty_entry
 duty_entry ---|door| duty
 duty_entry ---|door| inner_archive
 duty ---|door| inner_archive
 inner_archive -.-|border not passable| wall_r
```

## Round 5

First-level block table: no additions this round. Second-level cell table: no additions this round. Connection table: no additions this round.

```mermaid
flowchart LR
 subgraph hall ["Archive compound"]
  desk{{"Reading desk (existing)<br/>desk<br/>(0, 0)"}}
 end
```

## Round 6

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| `hall` | `rain_archive` | Archive compound | Reading, examination, and storage buildings and a covered courtyard within the walls; cell side length 2.4 m | `2.4` | `null` | `secure_passage`, `vault` |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `secure_passage` | `hall` | Secure storage buffer gallery | A dry covered transport segment behind the custody wing lobby | `(-2, 1)` | `corridor` | `["covered"]` | `true / true` | `Assets/terrain/Myth/corridor.json` |
| `vault` | `hall` | Secure storage room | Compartmented archiving and handover scene; original paper can be carried in with the same batch | `(-2, 2)` | `archive` | `[]` | `true / true` | `Assets/terrain/Myth/archive.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `vault_lobby_secure_passage` | `vault_lobby` | `secure_passage` | `door` | Custody wing inner door | Enter the buffer gallery through the lobby | `[]` | `true / true` |
| `secure_passage_vault` | `secure_passage` | `vault` | `door` | Secure storage room door | Archiving entrance at the end of the buffer gallery | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph hall ["Archive compound"]
  secure_passage{{"Secure storage buffer gallery<br/>secure_passage<br/>(-2, 1)"}}
  vault{{"Secure storage room<br/>vault<br/>(-2, 2)"}}
  vault_lobby{{"Custody wing lobby (existing)<br/>vault_lobby<br/>(-1, 1)"}}
 end
 vault_lobby ---|door| secure_passage
 secure_passage ---|door| vault
```
