# Myth_001: Graph Breakdown

- Graph root: `thirteenth_chime`; name: Clock Tower Inn; description: Investigation of the original timing record, acoustic reproduction and key custody; `asset_path`: `null`.
- All three Initials contain only the same Graph root, with Item and Logic empty. Easy presets Type, Item and atomic Logic in the round where first needed; Hard presets only Type and Item; Extreme constructs everything itself. The map is appended round by round uniformly.

## Round 1

The main building centers on the lobby, with north-south corridors connecting the custody, reception and service spaces; two courtyard doors join the courtyard loop. The north corridor corner and the front-door vestibule each have a fixed soundproof witness window, where a group's question and answer take place on opposite sides of the respective window, and the two windows do not pass sound between them; a witness window is not a passable Connection. Walls, the pond and the drainage ditch use wall and water assets respectively, and passage is still decided by cell state and actual Connections.

| First-level area ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| hotel | thirteenth_chime | inn main building | reception and custody spaces, corridors on both sides, and the examination wing; indoor cell size 1.6 m | 1.6 | null | storage, upper_hall, north_wall, guest_stair, north_hall, archive, corridor, street_walk, vestibule, lobby, desk, hotel_east_wall, rain_shelter, south_hall, lounge, service_hall, front_garden, garden_door, service_exit |
| garden | thirteenth_chime | Clock Court | a loop of walkways inside the wall, open ground beside the clock, and impassable pond and flowerbeds; cell size 3 m | 3 | null | north_entry, north_path, courtyard, tower_approach, east_path, east_turn, pond, pond_reed, garden_east_wall, south_path, south_gate, west_path, west_turn, west_gate, northwest_path, flowerbed, drain, southwest_bench, south_bed |

| Second-level cell ID | First-level area | Name | Description | Cell coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| lobby | hotel | lobby | broadcast reference and meeting point | (0, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| desk | hotel | front desk | where the slow clock and the custody ledger are | (1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| archive | hotel | archive room | where the original paper tape and the stolen-from cabinet are | (1, -1) | archive | [] | true / true | Assets/terrain/Myth/archive.json |
| corridor | hotel | examination corridor | the corridor outside the archive side door; the examination wing opens at its east end in a later round | (2, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| storage | hotel | luggage room | luggage custody for the reception area; one cannot pass through here into the guest rooms | (0, -2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| upper_hall | hotel | north corridor corner | the walking corner between the archive north door and the luggage room; it has a fixed soundproof witness window, letting a speaker and a listener in the same group stand on opposite sides, unheard by the front-vestibule witness window, and the window is not a passage | (1, -2) | corridor | ["soundproof_witness_window"] | true / true | Assets/terrain/Myth/corridor.json |
| north_wall | hotel | solid north-wing wall | a load-bearing wall with no doorway; one cannot shortcut into the examination wing | (2, -2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| guest_stair | hotel | guest-stair vestibule | a pre-stair space where one may stop; the upper guest rooms are not yet open | (-1, -1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| north_hall | hotel | north corridor | an alternative personnel passage from the lobby to the archive north door | (0, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| street_walk | hotel | front street edge | a short segment outside the inn's front door; the street beyond is not part of the investigation map | (-2, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| vestibule | hotel | front-door vestibule | a buffer space where the street edge enters the lobby; it has another fixed soundproof witness window, letting a speaker and a listener in the same group stand on opposite sides, unheard by the north-corridor-corner witness window, and the window is not a passage | (-1, 0) | floor | ["soundproof_witness_window"] | true / true | Assets/terrain/Myth/floor.json |
| hotel_east_wall | hotel | front desk east wall | no passable opening between the front desk and the outside | (2, 0) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| rain_shelter | hotel | rain shelter | a covered walkway from the street edge to the south corridor | (-2, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| south_hall | hotel | south corridor | the branching point of the rain shelter, lobby and lounge | (-1, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| lounge | hotel | lounge | public seating between the south corridor and the courtyard door | (0, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| service_hall | hotel | service corridor | the passage behind the front desk; the quiet wing opens from here in a later round | (1, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| front_garden | hotel | front flowerbed | a planting area inside the stone curb, not part of the walking surface | (-2, 2) | garden | ["barrier"] | true / false | Assets/terrain/Myth/courtyard.json |
| garden_door | hotel | main courtyard vestibule | the lounge leads to the north entrance of the Clock Court | (-1, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| service_exit | hotel | side-court vestibule | the service corridor leads to another exit on the west side of the Clock Court | (0, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| courtyard | garden | beside the courtyard clock | the central open ground holding the great clock, the test-chime pull handle and the service bell | (0, 0) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| north_entry | garden | Clock Court north entrance | the first walkway segment after leaving the main courtyard vestibule | (0, -2) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| north_path | garden | north walkway | the middle segment from the north entrance to beside the clock | (0, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| tower_approach | garden | tower-approach walkway | leads along the pond's west edge to the clock-tower door; the tower interior opens in a later round | (1, -2) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| east_path | garden | west-pond walkway | the walkable surface from the tower approach to the east side of the Clock Court | (1, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| east_turn | garden | southeast walkway | a loop turn inside the wall | (1, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| pond | garden | north pond surface | the pond cannot be waded and is not a standing position for people | (2, -2) | water | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| pond_reed | garden | pond-bank wetland | no usable path along the pond's south edge | (2, -1) | water | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| garden_east_wall | garden | Clock Court east wall | the outer boundary of the enclosed courtyard | (2, 0) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| south_path | garden | south walkway | the junction of the walks beside the clock, the southeast turn and the west loop | (0, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| south_gate | garden | apron before the south gate | one may stop before the closed outer door, but there is no opening to the street outside | (0, 2) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| west_path | garden | west walkway | the broad walkway west of the clock | (-1, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| west_turn | garden | southwest corner | where the side-court entrance meets the south loop | (-1, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| west_gate | garden | Clock Court side entrance | where the side-court vestibule of the main building connects | (-2, 1) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| northwest_path | garden | northwest walkway | the detour segment from the north walkway to the west walkway | (-1, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| flowerbed | garden | west flowerbed | a planting bed blocking the space between walkways | (-2, 0) | garden | ["barrier"] | true / false | Assets/terrain/Myth/courtyard.json |
| drain | garden | fenced drainage ditch | a fenced ditch that cannot serve as a shortcut across the courtyard | (-2, 2) | water | ["barrier"] | true / false | Assets/terrain/Myth/water.json |
| southwest_bench | garden | south-court bench | paved ground beside the south loop where one may stop | (-1, 2) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| south_bed | garden | southeast flowerbed | an inaccessible planting cell outside the loop | (1, 1) | garden | ["barrier"] | true / false | Assets/terrain/Myth/courtyard.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| lobby_desk | lobby | desk | door | front-desk doorway | personnel passage | [] | true / true |
| desk_archive | desk | archive | door | archive-room door | evidence-collection passage | [] | true / true |
| archive_corridor | archive | corridor | door | archive side door | examination passage | [] | true / true |
| street_vestibule | street_walk | vestibule | door | inn front door | the street edge enters the vestibule | [] | true / true |
| vestibule_lobby | vestibule | lobby | door | inner door | the vestibule enters the lobby | [] | true / true |
| lobby_north | lobby | north_hall | road | lobby north opening | connects to the north corridor | [] | true / true |
| north_upper | north_hall | upper_hall | road | north corridor bend | a single-cell walking segment | [] | true / true |
| upper_archive | upper_hall | archive | door | archive north door | an alternative passage to the archive room via the north corridor | [] | true / true |
| north_archive | north_hall | archive | door | archive west door | the archive-room door facing the lobby's north corridor | [] | true / true |
| upper_storage | upper_hall | storage | door | luggage-room door | luggage-custody personnel passage | [] | true / true |
| north_guest | north_hall | guest_stair | road | pre-stair passage | reaches only the closed upper-stair vestibule | [] | true / true |
| street_rain | street_walk | rain_shelter | road | rain-shelter street edge | the alternative walking segment outside the front door | [] | true / true |
| rain_south | rain_shelter | south_hall | door | south entrance | the covered walkway enters the south corridor | [] | true / true |
| lobby_south | lobby | south_hall | road | lobby south opening | the lobby joins the south corridor | [] | true / true |
| south_lounge | south_hall | lounge | road | lounge passage | south corridor to public seating | [] | true / true |
| lounge_service | lounge | service_hall | road | service cross-corridor | lounge to the rear of the front desk | [] | true / true |
| service_desk | service_hall | desk | door | front desk back door | passage between the reception and service spaces | [] | true / true |
| lounge_garden | lounge | garden_door | door | main courtyard inner door | seating area to the courtyard-door vestibule | [] | true / true |
| garden_service_exit | garden_door | service_exit | road | courtyard-door link corridor | the covered segment between the two courtyard-door vestibules | [] | true / true |
| service_exit_hall | service_exit | service_hall | door | side-court inner door | the service corridor meets the side-court vestibule | [] | true / true |
| main_garden_entry | garden_door | north_entry | detail | main courtyard door | switch from indoor scale to the courtyard north entrance | [] | true / true |
| side_garden_entry | service_exit | west_gate | detail | side-court door | switch from indoor scale to the courtyard west entrance | [] | true / true |
| garden_north_segment | north_entry | north_path | road | first north-court segment | enters the Clock Court cell by cell along the paved surface | [] | true / true |
| north_clock | north_path | courtyard | road | north road before the clock | the north walkway reaches beside the great clock | [] | true / true |
| entry_tower | north_entry | tower_approach | road | outer tower-approach road | walks along the pond edge toward the clock-tower entrance | [] | true / true |
| tower_east | tower_approach | east_path | road | first west-pond segment | goes around the pond | [] | true / true |
| east_curve | east_path | east_turn | road | second west-pond segment | turns inside the wall | [] | true / true |
| east_south | east_turn | south_path | road | south-loop east segment | the southeast corner joins the south walkway | [] | true / true |
| south_clock | south_path | courtyard | road | south road before the clock | the south walkway reaches beside the great clock | [] | true / true |
| north_northwest | north_path | northwest_path | road | north-loop west segment | the westward segment around the flowerbed | [] | true / true |
| northwest_west | northwest_path | west_path | road | west-loop first segment | walks along the inner side of the flowerbed | [] | true / true |
| west_clock | west_path | courtyard | road | west road before the clock | the west walkway reaches beside the great clock | [] | true / true |
| west_curve | west_path | west_turn | road | west-loop second segment | the west walkway to the side-door branching point | [] | true / true |
| west_south | west_turn | south_path | road | south-loop west segment | the southwest corner joins the south walkway | [] | true / true |
| west_gate_path | west_gate | west_turn | road | first side-court segment | the side entrance joins the courtyard loop | [] | true / true |
| south_bench | south_path | southwest_bench | road | bench front path | leads to the south-court paving | [] | true / true |
| west_bench | west_turn | southwest_bench | road | bench side path | another access segment to the south-court paving | [] | true / true |
| bench_gate | southwest_bench | south_gate | road | road before the south gate | reaches only the closed outer door, not the street outside | [] | true / true |

```mermaid
flowchart LR
 subgraph hotel ["inn main building"]
  lobby{{"lobby<br/>lobby<br/>(0, 0)"}}
  desk{{"front desk<br/>desk<br/>(1, 0)"}}
  archive{{"archive room<br/>archive<br/>(1, -1)"}}
  corridor{{"examination corridor<br/>corridor<br/>(2, -1)"}}
  storage{{"luggage room<br/>storage<br/>(0, -2)"}}
  upper_hall{{"north corridor corner<br/>upper_hall<br/>(1, -2)"}}
  north_wall{{"solid north-wing wall<br/>north_wall<br/>(2, -2)"}}
  guest_stair{{"guest-stair vestibule<br/>guest_stair<br/>(-1, -1)"}}
  north_hall{{"north corridor<br/>north_hall<br/>(0, -1)"}}
  street_walk{{"front street edge<br/>street_walk<br/>(-2, 0)"}}
  vestibule{{"front-door vestibule<br/>vestibule<br/>(-1, 0)"}}
  hotel_east_wall{{"front desk east wall<br/>hotel_east_wall<br/>(2, 0)"}}
  rain_shelter{{"rain shelter<br/>rain_shelter<br/>(-2, 1)"}}
  south_hall{{"south corridor<br/>south_hall<br/>(-1, 1)"}}
  lounge{{"lounge<br/>lounge<br/>(0, 1)"}}
  service_hall{{"service corridor<br/>service_hall<br/>(1, 1)"}}
  front_garden{{"front flowerbed<br/>front_garden<br/>(-2, 2)"}}
  garden_door{{"main courtyard vestibule<br/>garden_door<br/>(-1, 2)"}}
  service_exit{{"side-court vestibule<br/>service_exit<br/>(0, 2)"}}
 end
 subgraph garden ["Clock Court"]
  courtyard{{"beside the courtyard clock<br/>courtyard<br/>(0, 0)"}}
  north_entry{{"Clock Court north entrance<br/>north_entry<br/>(0, -2)"}}
  north_path{{"north walkway<br/>north_path<br/>(0, -1)"}}
  tower_approach{{"tower-approach walkway<br/>tower_approach<br/>(1, -2)"}}
  east_path{{"west-pond walkway<br/>east_path<br/>(1, -1)"}}
  east_turn{{"southeast walkway<br/>east_turn<br/>(1, 0)"}}
  pond{{"north pond surface<br/>pond<br/>(2, -2)"}}
  pond_reed{{"pond-bank wetland<br/>pond_reed<br/>(2, -1)"}}
  garden_east_wall{{"Clock Court east wall<br/>garden_east_wall<br/>(2, 0)"}}
  south_path{{"south walkway<br/>south_path<br/>(0, 1)"}}
  south_gate{{"apron before the south gate<br/>south_gate<br/>(0, 2)"}}
  west_path{{"west walkway<br/>west_path<br/>(-1, 0)"}}
  west_turn{{"southwest corner<br/>west_turn<br/>(-1, 1)"}}
  west_gate{{"Clock Court side entrance<br/>west_gate<br/>(-2, 1)"}}
  northwest_path{{"northwest walkway<br/>northwest_path<br/>(-1, -1)"}}
  flowerbed{{"west flowerbed<br/>flowerbed<br/>(-2, 0)"}}
  drain{{"fenced drainage ditch<br/>drain<br/>(-2, 2)"}}
  southwest_bench{{"south-court bench<br/>southwest_bench<br/>(-1, 2)"}}
  south_bed{{"southeast flowerbed<br/>south_bed<br/>(1, 1)"}}
 end
 lobby ---|door| desk
 desk ---|door| archive
 archive ---|door| corridor
 street_walk ---|door| vestibule
 vestibule ---|door| lobby
 lobby ---|road| north_hall
 north_hall ---|road| upper_hall
 upper_hall ---|door| archive
 north_hall ---|door| archive
 upper_hall ---|door| storage
 north_hall ---|road| guest_stair
 street_walk ---|road| rain_shelter
 rain_shelter ---|door| south_hall
 lobby ---|road| south_hall
 south_hall ---|road| lounge
 lounge ---|road| service_hall
 service_hall ---|door| desk
 lounge ---|door| garden_door
 garden_door ---|road| service_exit
 service_exit ---|door| service_hall
 garden_door ---|detail| north_entry
 service_exit ---|detail| west_gate
 north_entry ---|road| north_path
 north_path ---|road| courtyard
 north_entry ---|road| tower_approach
 tower_approach ---|road| east_path
 east_path ---|road| east_turn
 east_turn ---|road| south_path
 south_path ---|road| courtyard
 north_path ---|road| northwest_path
 northwest_path ---|road| west_path
 west_path ---|road| courtyard
 west_path ---|road| west_turn
 west_turn ---|road| south_path
 west_gate ---|road| west_turn
 south_path ---|road| southwest_bench
 west_turn ---|road| southwest_bench
 southwest_bench ---|road| south_gate
```

## Round 2

The examination wing opens east from the existing examination corridor, and the preparation room and washing side bench form two in-wing routes to the examination bench; the consumables room is a separate branch. The original and its custodian may move together along any open route, without crossing the solid north-wing wall.

| First-level area ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| hotel | thirteenth_chime | inn main building | reception and custody spaces, corridors on both sides, and the examination wing; indoor cell size 1.6 m | 1.6 | null | lab_entry, preparation, lab, washing, materials |

| Second-level cell ID | First-level area | Name | Description | Cell coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| lab_entry | hotel | examination-wing vestibule | a newly opened entrance at the east end of the old examination corridor | (3, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| preparation | hotel | examination preparation room | the place between the vestibule and the examination bench where the examination sleeve is prepared | (3, -2) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| lab | hotel | examination room | the fiber and original key-tooth examination bench | (4, -2) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| washing | hotel | washing side bench | the cleaning passage on the south side of the examination room, providing an alternative route within the wing | (4, -1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| materials | hotel | consumables room | the empty-sleeve and equipment store beside the examination-wing entrance | (3, 0) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| corridor_lab_entry | corridor | lab_entry | door | examination-wing door | enter the newly opened wing from the existing corridor | [] | true / true |
| entry_preparation | lab_entry | preparation | road | preparation-room passage | the first inner segment taking the original to examination | [] | true / true |
| preparation_lab | preparation | lab | door | examination north door | preparation room to examination bench | [] | true / true |
| lab_washing | lab | washing | door | examination south door | the examination bench leads to the washing side bench | [] | true / true |
| washing_entry | washing | lab_entry | road | cleaning gallery | the original item may travel this alternative segment under escort by the custodian | [] | true / true |
| entry_materials | lab_entry | materials | door | consumables-room door | an auxiliary functional passage within the wing | [] | true / true |

```mermaid
flowchart LR
 subgraph hotel ["inn main building"]
  G_corridor{{"examination corridor (existing)<br/>corridor<br/>(2, -1)"}}
  G_lab_entry{{"examination-wing vestibule<br/>lab_entry<br/>(3, -1)"}}
  G_preparation{{"examination preparation room<br/>preparation<br/>(3, -2)"}}
  G_lab{{"examination room<br/>lab<br/>(4, -2)"}}
  G_washing{{"washing side bench<br/>washing<br/>(4, -1)"}}
  G_materials{{"consumables room<br/>materials<br/>(3, 0)"}}
 end
 G_corridor ---|door| G_lab_entry
 G_lab_entry ---|road| G_preparation
 G_preparation ---|door| G_lab
 G_lab ---|door| G_washing
 G_washing ---|road| G_lab_entry
 G_lab_entry ---|door| G_materials
```

## Round 3

The tower interior is reached from the tower-approach walkway, and the entrance room, lower stairway, turn, upper stairway and platform continuously carry the route of carrying the recorder up the tower. The shaft is shown sunken and the gear cage raised, and neither has a passage connection. The courtyard's clock pull handle and service bell remain in place; sound can travel to the platform but does not form a movement channel for people or recorders.

| First-level area ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| tower | thirteenth_chime | clock tower | maintenance stairways and a platform laid out in actual walking order; cell size 1.6 m | 1.6 | null | workshop, stair_lower, stair_turn, stair_upper, platform, bell_shaft, gear_cage |

| Second-level cell ID | First-level area | Name | Description | Cell coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| workshop | tower | clock-tower maintenance room | the entrance room where the tower-approach walkway enters the stairway; the clock's pull handle is still in the courtyard | (-1, 0) | tower | [] | true / true | Assets/terrain/Myth/tower.json |
| stair_lower | tower | lower stairway | the first flight climbing from the entrance room to the turn | (0, 0) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| stair_turn | tower | stairway corner | the corner outside the shaft; one cannot jump across the shaft to the platform | (0, -1) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| stair_upper | tower | upper stairway | the final flight from the corner to the listening platform | (1, -1) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| platform | tower | listening platform | platform recording position | (1, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| bell_shaft | tower | central shaft | a sealed empty shaft beside the stairs, not passable floor | (0, 1) | void | ["barrier"] | true / false | Assets/terrain/Myth/void.json |
| gear_cage | tower | gear cage | an enclosed mechanical protection space beside the entrance | (-1, 1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| approach_workshop | tower_approach | workshop | detail | clock-tower outer door | switch from the tower-approach walkway to the tower's interior scale | [] | true / true |
| workshop_lower | workshop | stair_lower | stairs | lower-stair entrance | equipment may be carried by hand as one goes upstairs | [] | true / true |
| lower_turn | stair_lower | stair_turn | stairs | lower stairs | completes one stair flight per action | [] | true / true |
| turn_upper | stair_turn | stair_upper | stairs | upper stairs | turns and climbs around the outside of the shaft | [] | true / true |
| upper_platform | stair_upper | platform | door | platform door | the final flight reaches the listening position | [] | true / true |

```mermaid
flowchart LR
 subgraph garden ["Clock Court"]
  G_approach{{"tower-approach walkway (existing)<br/>tower_approach<br/>(1, -2)"}}
 end
 subgraph tower ["clock tower"]
  G_workshop{{"clock-tower maintenance room<br/>workshop<br/>(-1, 0)"}}
  G_lower{{"lower stairway<br/>stair_lower<br/>(0, 0)"}}
  G_turn{{"stairway corner<br/>stair_turn<br/>(0, -1)"}}
  G_upper{{"upper stairway<br/>stair_upper<br/>(1, -1)"}}
  G_platform{{"listening platform<br/>platform<br/>(1, 0)"}}
  G_shaft{{"central shaft<br/>bell_shaft<br/>(0, 1)"}}
  G_cage{{"gear cage<br/>gear_cage<br/>(-1, 1)"}}
 end
 G_approach ---|detail| G_workshop
 G_workshop ---|stairs| G_lower
 G_lower ---|stairs| G_turn
 G_turn ---|stairs| G_upper
 G_upper ---|door| G_platform
```

## Round 4

The quiet wing is reached from the main building's service corridor, and the study and dining room each have their own fore-vestibule and back door; closing this room's two doors separates it from all personnel passages. The service loop connects the restoration room, kitchen, pantry and yard without crossing the two closed interview rooms. The guest floor is opened separately via the guest stair, with independent doors to the guest rooms and the linen room, and neither the window parapet nor the stairwell can be used as a shortcut.

| First-level area ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| quiet_wing | thirteenth_chime | quiet wing and back kitchen | the study and dining room with separate vestibules, the restoration room and the service loop; cell size 1.6 m | 1.6 | null | quiet_entry, quiet_hall, study_ante, study, repair_room, quiet_wall, service_turn, dining, kitchen, dining_ante, pantry, service_yard |
| guest_floor | thirteenth_chime | guest floor | a complete small lodging floor opened up from the guest stair; cell size 1.6 m | 1.6 | null | guest_landing, guest_corridor, lu_room, other_room, linen_room, guest_window, guest_void |

| Second-level cell ID | First-level area | Name | Description | Cell coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| quiet_entry | quiet_wing | quiet-wing entrance | the branching vestibule reached from the main building's service corridor | (0, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| quiet_hall | quiet_wing | study forecorridor | the separate segment between the entrance and the study vestibule | (0, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| study_ante | quiet_wing | study vestibule | a soundproof buffer room whose doors on both sides are closed during interviews | (0, -2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| study | quiet_wing | study | the independent interview place for Ming You and Mo Zhi; during interviews all doors are closed | (1, -2) | study | [] | true / true | Assets/terrain/Myth/study.json |
| repair_room | quiet_wing | restoration room | the workroom from last night shown in the footage; it is now visible but does not re-enact history | (2, -2) | study | [] | true / true | Assets/terrain/Myth/study.json |
| quiet_wall | quiet_wing | quiet-wing soundproof solid wall | no direct doorway between the study and the dining room | (1, -1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| service_turn | quiet_wing | service corner | the outer service passage between the restoration room and the kitchen | (2, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dining | quiet_wing | dining room | the independent interview place for Guo An and Wei Dong, where the original paper tape can always be kept before the custodian's eyes | (1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| kitchen | quiet_wing | kitchen | the workplace of last night's receipts; the original receipts are held in the dining room this round | (2, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dining_ante | quiet_wing | dining-room vestibule | a soundproofed entrance separate from the study forecorridor | (0, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| pantry | quiet_wing | pantry | the tableware and meal-delivery transfer space on the dining-room side | (1, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| service_yard | quiet_wing | service yard | paved ground around the back kitchen; no new exit leaves the closed inn | (2, 1) | courtyard | [] | true / true | Assets/terrain/Myth/courtyard.json |
| guest_landing | guest_floor | guest-stair landing | the upper landing of the main building's guest stair | (-1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| guest_corridor | guest_floor | guest corridor | the central branching corridor of the guest floor | (0, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| lu_room | guest_floor | Lu Heng's guest room | the room where Lu Heng claims he stayed all night; the place itself provides no continuous witness | (1, -1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| other_room | guest_floor | the other guest room | another lodging space on the same floor; it does not automatically become a witness source for last night | (1, 0) | study | [] | true / true | Assets/terrain/Myth/study.json |
| linen_room | guest_floor | linen room | a functional space for guest services and cleaning supplies | (0, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| guest_window | guest_floor | outer-window parapet | an outer-window boundary that cannot be climbed, and cannot be used to drop straight into the Clock Court | (0, -1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| guest_void | guest_floor | stairwell parapet | an empty shaft beside the stair top, not standable floor | (-1, 1) | void | ["barrier"] | true / false | Assets/terrain/Myth/void.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| service_quiet_entry | service_hall | quiet_entry | detail | quiet-wing main door | the partition door opened this round from the main building's service corridor | [] | true / true |
| quiet_entry_hall | quiet_entry | quiet_hall | road | north branch forecorridor | the separate branch leading to the study | [] | true / true |
| quiet_hall_ante | quiet_hall | study_ante | door | study outer door | outside the soundproof vestibule | [] | true / true |
| ante_study | study_ante | study | door | study inner door | the door is closed for soundproofing during interviews; entry or exit requires first ending the isolated interview | [] | true / true |
| study_repair | study | repair_room | door | restoration-room door | a usable indoor passage, kept closed during interviews | [] | true / true |
| repair_service | repair_room | service_turn | door | restoration-room back door | where the outer service route connects | [] | true / true |
| turn_kitchen | service_turn | kitchen | road | service straight segment | cell-by-cell passage from the restoration area to the kitchen | [] | true / true |
| entry_dining_ante | quiet_entry | dining_ante | road | south branch forecorridor | a dining-room entrance separate from the study branch | [] | true / true |
| ante_dining | dining_ante | dining | door | dining-room inner door | closed during interviews, which does not interrupt custody of the original | [] | true / true |
| dining_kitchen | dining | kitchen | door | kitchen door | closed during interviews to shut off service noise | [] | true / true |
| ante_pantry | dining_ante | pantry | door | pantry door | an alternative passage from the vestibule to the service loop | [] | true / true |
| pantry_kitchen | pantry | kitchen | door | pantry-hatch passage | an inner pantry door that personnel may pass through | [] | true / true |
| pantry_yard | pantry | service_yard | door | service yard door | enters the enclosed yard | [] | true / true |
| kitchen_yard | kitchen | service_yard | door | kitchen side door | another access segment to the service loop | [] | true / true |
| guest_stair_landing | guest_stair | guest_landing | detail | guest stair | the up-down scale switch opened this round, with a person walking within the stair flight | [] | true / true |
| landing_corridor | guest_landing | guest_corridor | road | stair-top corridor segment | the landing enters the guest corridor | [] | true / true |
| corridor_lu_room | guest_corridor | lu_room | door | Lu Heng's guest-room door | a separate guest-room door off the guest corridor | [] | true / true |
| corridor_other_room | guest_corridor | other_room | door | other guest-room door | can be entered without crossing Lu Heng's room | [] | true / true |
| corridor_linen | guest_corridor | linen_room | door | linen-room door | separate service entrance | [] | true / true |

```mermaid
flowchart LR
 subgraph hotel ["inn main building (existing)"]
  G_service_hall{{"service corridor (existing)<br/>service_hall<br/>(1, 1)"}}
  G_guest_stair{{"guest-stair vestibule (existing)<br/>guest_stair<br/>(-1, -1)"}}
 end
 subgraph quiet_wing ["quiet wing and back kitchen"]
  G_entry{{"quiet-wing entrance<br/>quiet_entry<br/>(0, 0)"}}
  G_hall{{"study forecorridor<br/>quiet_hall<br/>(0, -1)"}}
  G_study_ante{{"study vestibule<br/>study_ante<br/>(0, -2)"}}
  G_study{{"study<br/>study<br/>(1, -2)"}}
  G_repair{{"restoration room<br/>repair_room<br/>(2, -2)"}}
  G_wall{{"quiet-wing soundproof solid wall<br/>quiet_wall<br/>(1, -1)"}}
  G_turn{{"service corner<br/>service_turn<br/>(2, -1)"}}
  G_dining{{"dining room<br/>dining<br/>(1, 0)"}}
  G_kitchen{{"kitchen<br/>kitchen<br/>(2, 0)"}}
  G_dining_ante{{"dining-room vestibule<br/>dining_ante<br/>(0, 1)"}}
  G_pantry{{"pantry<br/>pantry<br/>(1, 1)"}}
  G_yard{{"service yard<br/>service_yard<br/>(2, 1)"}}
 end
 subgraph guest_floor ["guest floor"]
  G_guest_landing{{"guest-stair landing<br/>guest_landing<br/>(-1, 0)"}}
  G_guest_corridor{{"guest corridor<br/>guest_corridor<br/>(0, 0)"}}
  G_lu_room{{"Lu Heng's guest room<br/>lu_room<br/>(1, -1)"}}
  G_other_room{{"the other guest room<br/>other_room<br/>(1, 0)"}}
  G_linen_room{{"linen room<br/>linen_room<br/>(0, 1)"}}
  G_guest_window{{"outer-window parapet<br/>guest_window<br/>(0, -1)"}}
  G_guest_void{{"stairwell parapet<br/>guest_void<br/>(-1, 1)"}}
 end
 G_service_hall ---|detail| G_entry
 G_entry ---|road| G_hall
 G_hall ---|door| G_study_ante
 G_study_ante ---|door| G_study
 G_study ---|door| G_repair
 G_repair ---|door| G_turn
 G_turn ---|road| G_kitchen
 G_entry ---|road| G_dining_ante
 G_dining_ante ---|door| G_dining
 G_dining ---|door| G_kitchen
 G_dining_ante ---|door| G_pantry
 G_pantry ---|door| G_kitchen
 G_pantry ---|door| G_yard
 G_kitchen ---|door| G_yard
 G_guest_stair ---|detail| G_guest_landing
 G_guest_landing ---|road| G_guest_corridor
 G_guest_corridor ---|door| G_lu_room
 G_guest_corridor ---|door| G_other_room
 G_guest_corridor ---|door| G_linen_room
```

## Round 5

No additions this round.

```mermaid
flowchart LR
 subgraph hotel ["inn main building (existing)"]
  G_lobby{{"lobby (existing)<br/>lobby<br/>(0, 0)"}}
  G_lab{{"examination room (existing)<br/>lab<br/>(3, -1)"}}
 end
```

## Round 6

No additions this round.

```mermaid
flowchart LR
 subgraph hotel ["inn main building (existing)"]
  G_lobby{{"lobby (existing)<br/>lobby<br/>(0, 0)"}}
  G_desk{{"front desk (existing)<br/>desk<br/>(1, 0)"}}
  G_archive{{"archive room (existing)<br/>archive<br/>(1, -1)"}}
 end
 G_lobby ---|door| G_desk
 G_desk ---|door| G_archive
```
