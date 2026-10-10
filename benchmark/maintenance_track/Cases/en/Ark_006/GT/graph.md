# Ark_006: Graph Breakdown

- Graph root: `grey_ridge`; name: Grey Ridge Yard; description: the breakaway yard at the edge of the mobile city and its wind-shelter medical siding; `asset_path`: `null`.
- Initial Graph: all three difficulties contain only the root, and Round 1 appends all sites; later rounds add no new Graph.

## Round 1

This round unfolds the servicing yard, the outer rail corridor and the wind-shelter receiving area at once. The map contains work roads, idle aprons, continuous rail segments and the inaccessible open drain and barriers; ordinary passing locations add no E. The West Turnout is a three-way rail node, and the route from the medical siding to the wind-shelter main line must pass through it. The personnel walkway runs independently through the three blocks, so that after the main-line gate closes it is still possible to detour to the wind-shelter platform. Cross-block Connections join only boundary entrances, and the actual en-route distance is expressed by the continuous cells inside the rail corridor instead of being compressed into a long jump between locations.

The turnout's common route is `rail_inlet__switch`; when the West Turnout facility's current direction is `loading` it selects `loading__switch`, and when it is `refuge` it selects `main_gate`. The `enterable` of these two Connections indicates whether the route itself is open, and a vehicle passing the turnout must also match the current direction; personnel using the trackside safety lane are not restricted by the direction. The main-line gate is the `main_gate` between `switch` and `throat`, its on-site operating ends are at the two cells, and closing blocks only this segment without cutting the personnel route through the southern covered drain and the independent inspection walkway to the wind-shelter area and clinic. The turnout state and the gate's open/closed state are kept separately; switching the turnout does not automatically open the gate, and closing the main line is not interpreted as closing the whole area.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `yard` | `grey_ridge` | Grey Ridge Yard | servicing rails, the warehouse and the maintenance shed are embedded in a continuous work yard, with the open drain and barriers defining personnel routes | `1.7` | `null` | `north_apron`, `scrap_bay`, `north_wall`, `ridge_yard`, `end_wall`, `buffer_heap`, `tower`, `control_yard`, `loading_apron`, `loading`, `loading_end`, `perimeter_road`, `store`, `siding`, `rail_inlet`, `switch`, `throat`, `east_exit`, `west_gate`, `store_front`, `shed`, `service_yard`, `drainage`, `walkway`, `yard_foot_east`, `supply_court`, `fuel_pad`, `cable_lane`, `drain_cover`, `south_edge` |
| `rail_corridor` | `grey_ridge` | Outer Rail Corridor | multiple open-air rail segments and an independent inspection walkway connecting the servicing yard with the wind-shelter area | `1.7` | `null` | `cinder_west`, `retaining_north`, `embankment_north`, `signal_hut`, `observation_toe`, `track_west`, `wind_cut`, `relay`, `track_east`, `refuge_approach`, `path_west`, `path_drain`, `path_relay`, `path_east`, `path_border`, `gully`, `ash_slope` |
| `refuge` | `grey_ridge` | Wind-Shelter Facility | complete receiving area composed of parking rails, receiving yards, the clinic and windbreak boundaries | `1.7` | `null` | `refuge_ridge`, `wind_wall`, `stop_wall`, `north_fence`, `entry_boundary`, `entry_rail`, `platform`, `buffer_end`, `yard_corner`, `entry_walk`, `unload`, `shelter_path`, `clinic`, `retaining_toe`, `forecourt`, `water_store`, `rest_yard`, `clinic_back`, `south_slope`, `shelter_exit` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `north_apron` | `yard` | North Compacted Yard | compacted clearing behind the control tower, usable for temporary personnel assembly | `(-1, -2)` | `ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `scrap_bay` | `yard` | Scrap Rail Storage Yard | loading clearing storing scrap rails, separate from the work siding | `(0, -2)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `north_wall` | `yard` | North Barrier | enclosed steel-plate barrier outside the storage yard | `(1, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `ridge_yard` | `yard` | Grey Ridge Rock Ledge | elevation boundary on the north side of the yard, cannot be climbed | `(2, -2)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `end_wall` | `yard` | Loading-End Crash Wall | fixed crash wall north of the loading track dead end | `(3, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `buffer_heap` | `yard` | Old Sleeper Storage Stack | bundled sleeper storage area, not a route | `(-2, -1)` | `warehouse` | `[]` | `true / false` | `Assets/terrain/Ark/warehouse.json` |
| `tower` | `yard` | Control Tower | dispatch communications point facing the servicing yard and the West Turnout | `(-1, -1)` | `tower` | `["foot"]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `control_yard` | `yard` | Dispatch Forecourt | personnel assembly ground between the control tower and the maintenance track | `(0, -1)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `loading_apron` | `yard` | Loading Apron | ground work apron beside the loading branch | `(1, -1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `loading` | `yard` | Loading Track | loading rail of the West Turnout's other direction, not leading to the wind-shelter platform | `(2, -1)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `loading_end` | `yard` | Loading Track Dead End | buffered branch dead end; empty cars may stand idle but must not drive off the yard | `(3, -1)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `perimeter_road` | `yard` | West Perimeter Road | inspection road outside the warehouse | `(-3, 0)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `store` | `yard` | Warehouse | storage point for coupling pins and medical supplies, connecting to the ground work road after leaving the depot | `(-2, 0)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `siding` | `yard` | Medical Siding | starting point for servicing, coupling and boarding of the medical car and tractor | `(-1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `rail_inlet` | `yard` | Siding Throat | continuous rail segment from the medical siding to the West Turnout | `(0, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `switch` | `yard` | West Turnout | three-way switching center: rail_inlet__switch is the common route; initially loading selects loading__switch, and after a manual switch to refuge it selects main_gate, with gate opening and closing constrained separately; the trackside safety lane is not restricted by the turnout direction | `(1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `throat` | `yard` | Outbound Rail Segment | rail after the West Turnout's wind-shelter direction, its entrance controlled by the main-line gate | `(2, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `east_exit` | `yard` | Yard Rail Exit | boundary rail segment connecting the servicing yard to the outer rail corridor | `(3, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `west_gate` | `yard` | West Personnel Gate | personnel entry/exit for the warehouse and perimeter inspection | `(-3, 1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `store_front` | `yard` | Warehouse Forecourt | personnel and hand-carried supplies split here; not for consist travel | `(-2, 1)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `shed` | `yard` | Maintenance Shed | storage point for the backup genset, coolant pipe and spare parts | `(-1, 1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `service_yard` | `yard` | Service Work Apron | walkable work area between the maintenance shed and the siding | `(0, 1)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `drainage` | `yard` | Open Drain | open drain cutting off the work apron straight to the east; can only be bypassed via the southern covered-drain path | `(1, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `walkway` | `yard` | East Inspection Walkway | personnel route south of the track, not load-bearing for vehicles | `(2, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `yard_foot_east` | `yard` | Walkway Exit | exit where personnel connect to the outer inspection walkway, independent of the rail exit | `(3, 1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `supply_court` | `yard` | Spare Supply Court | supply-transfer clearing not involved in this round's task | `(-2, 2)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `fuel_pad` | `yard` | Genset Rear Apron | maintenance space behind the maintenance shed | `(-1, 2)` | `industrial` | `["foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `cable_lane` | `yard` | Cable Inspection Road | southern inspection route around the open drain | `(0, 2)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `drain_cover` | `yard` | Covered-Drain Path | covered-drain path where personnel detour from the work apron to the east inspection walkway | `(1, 2)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_edge` | `yard` | South Yard-Edge Barrier | outer edge barrier of the mobile city, not an accessible location | `(2, 2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `cinder_west` | `rail_corridor` | West Track-Bed Clearing | personnel inspection stop beside the rail corridor entrance | `(0, -1)` | `ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `retaining_north` | `rail_corridor` | West Retaining Slope | steep slope rising above the track bed, cannot be crossed directly | `(1, -1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `embankment_north` | `rail_corridor` | Mid-Section Windbreak Base | fixed wall base separating the rail from the off-site area to the north | `(2, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `signal_hut` | `rail_corridor` | Signal Maintenance Hut | signal maintenance point for personnel to stay, not for train passage | `(3, -1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `observation_toe` | `rail_corridor` | East Observation Deck | safety platform at the edge of the rail corridor reachable on foot | `(4, -1)` | `high_ground` | `["foot"]` | `true / true` | `Assets/terrain/Ark/high_ground.json` |
| `track_west` | `rail_corridor` | Outer West Rail Segment | first open-air rail segment after leaving the yard | `(0, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `wind_cut` | `rail_corridor` | Wind-Cut Rail Segment | continuous rail segment between windbreaks on both sides | `(1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `relay` | `rail_corridor` | Relay Track Platform | midway stopping point where the signal flag is, with continuous rail before and after | `(2, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `track_east` | `rail_corridor` | Outer East Rail Segment | rail segment from the relay track platform to the wind-shelter entrance | `(3, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `refuge_approach` | `rail_corridor` | Wind-Shelter Approach Track | last segment of the outer rail corridor, connecting to the wind-shelter area entrance track | `(4, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `path_west` | `rail_corridor` | West Inspection Walkway | personnel exit route independent of the rails | `(0, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `path_drain` | `rail_corridor` | Culvert-Ditch Inspection Section | personnel path laid along the cover plates of the southern drainage ditch | `(1, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `path_relay` | `rail_corridor` | Relay Side Walkway | personnel detour space south of the relay track platform | `(2, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `path_east` | `rail_corridor` | East Inspection Walkway | narrow walkway continuing to the wind-shelter area, vehicles not allowed | `(3, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `path_border` | `rail_corridor` | Wind-Shelter Area Pedestrian Entrance | independent entrance for personnel from the rail corridor into the wind-shelter area | `(4, 1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `gully` | `rail_corridor` | Open Drainage Ditch | deep ditch outside the walkway, no entry | `(1, 2)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `ash_slope` | `rail_corridor` | Off-Site Ash Slope | bare slope at the edge of the mobile city, not a shortcut | `(2, 2)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `refuge_ridge` | `refuge` | Wind-Shelter Wall West Base | fixed elevation boundary of the wind-shelter area | `(-1, -1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `wind_wall` | `refuge` | North Windbreak Wall | high wall protecting the parking rail, cannot be climbed | `(0, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `stop_wall` | `refuge` | Dead-End Crash Wall | no-entry wall base behind the terminal stop | `(1, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_fence` | `refuge` | Northeast Fence | separates the wind-shelter platform from the outer slope | `(2, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `entry_boundary` | `refuge` | Retaining Wall West of the Approach Track | fixed retaining wall separating the approach track from the personnel route below | `(-2, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `entry_rail` | `refuge` | Wind-Shelter Entrance Track | buffer rail connecting from the open rail corridor into the wind-shelter platform | `(-1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `platform` | `refuge` | Wind-Shelter Platform | where the train parks and the wheel chock is, with a detraining platform beside the rail | `(0, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `buffer_end` | `refuge` | Wind-Shelter Terminal Track | short rail after the parking area; no further movement past the terminal stop | `(1, 0)` | `industrial` | `["rail","foot"]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `yard_corner` | `refuge` | East Station Apron | personnel assembly clearing beside the end track | `(2, 0)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `entry_walk` | `refuge` | Wind-Shelter Receiving Gate | personnel entrance where the inspection walkway connects into the wind-shelter area | `(-2, 1)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `unload` | `refuge` | Unloading Apron | ground yard receiving personnel and hand-carried supplies | `(-1, 1)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `shelter_path` | `refuge` | Clinic Walkway | main pedestrian passage between the parking area and the clinic front door | `(0, 1)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `clinic` | `refuge` | Wind-Shelter Clinic | temporary consultation site; vehicles cannot drive into the clinic | `(1, 1)` | `hospital` | `["foot"]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `retaining_toe` | `refuge` | Clinic East Retaining Wall | fixed boundary between the clinic and the off-site area | `(2, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `forecourt` | `refuge` | Receiving Outer Yard | backup personnel assembly space of the wind-shelter receiving area | `(-2, 2)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `water_store` | `refuge` | Logistics Water-Supply Apron | clinic logistics clearing storing daily water supplies | `(-1, 2)` | `warehouse` | `["foot"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `rest_yard` | `refuge` | Duty Rest Yard | yard outside the clinic passable and usable for staying on foot | `(0, 2)` | `plaza` | `["foot"]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `clinic_back` | `refuge` | Clinic Back Door Route | backup personnel route bypassing the front door | `(1, 2)` | `road` | `["foot"]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_slope` | `refuge` | South Outer Slope | off-site boundary, no entry | `(-1, 3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `shelter_exit` | `refuge` | Back-Yard Inspection Gate | exit from the rest yard to this area's inspection endpoint | `(0, 3)` | `checkpoint` | `["foot"]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `rail_inlet__siding` | `siding` | `rail_inlet` | `rail` | Medical Siding to Siding Throat | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `rail_inlet__switch` | `rail_inlet` | `switch` | `rail` | Siding Throat to West Turnout | common route of the West Turnout; at switch a vehicle enters loading__switch or main_gate according to the current direction; the trackside safety lane is for personnel passage | `["rail","foot"]` | `true / true` |
| `main_gate` | `switch` | `throat` | `rail` | Main-Line Gate: West Turnout to Outbound Rail Segment | wind-shelter main-line entrance; a vehicle may pass only when the West Turnout's current direction is refuge and this gate's enterable is true. The on-site operating end is at switch or throat; closing blocks only this segment, and the independent personnel walkway and clinic route are unaffected | `["rail","foot"]` | `true / true` |
| `east_exit__throat` | `throat` | `east_exit` | `rail` | Outbound Rail Segment to Yard Rail Exit | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `east_exit__track_west` | `east_exit` | `track_west` | `rail` | Yard Rail Exit to Outer West Rail Segment | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `track_west__wind_cut` | `track_west` | `wind_cut` | `rail` | Outer West Rail Segment to Wind-Cut Rail Segment | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `relay__wind_cut` | `wind_cut` | `relay` | `rail` | Wind-Cut Rail Segment to Relay Track Platform | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `relay__track_east` | `relay` | `track_east` | `rail` | Relay Track Platform to Outer East Rail Segment | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `refuge_approach__track_east` | `track_east` | `refuge_approach` | `rail` | Outer East Rail Segment to Wind-Shelter Approach Track | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `entry_rail__refuge_approach` | `refuge_approach` | `entry_rail` | `rail` | Wind-Shelter Approach Track to Wind-Shelter Entrance Track | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `entry_rail__platform` | `entry_rail` | `platform` | `rail` | Wind-Shelter Entrance Track to Wind-Shelter Platform | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `buffer_end__platform` | `platform` | `buffer_end` | `rail` | Wind-Shelter Platform to Wind-Shelter Terminal Track | Continuous rail from the medical siding to the wind-shelter terminal, with a personnel safety lane alongside | `["rail","foot"]` | `true / true` |
| `loading__switch` | `switch` | `loading` | `rail` | West Turnout to Loading Track | a vehicle may pass only when the West Turnout's current direction is loading and this segment's enterable is true; it ends at the loading dead end and does not reach the wind-shelter platform; the trackside safety lane is not restricted by the turnout direction | `["rail","foot"]` | `true / true` |
| `loading__loading_end` | `loading` | `loading_end` | `rail` | Loading Track to Loading Track Dead End | rail branch of the West Turnout's loading direction, ending at the loading dead end | `["rail","foot"]` | `true / true` |
| `perimeter_road__west_gate` | `perimeter_road` | `west_gate` | `road` | West Perimeter Road to West Personnel Gate | patrol and supply-transfer road around the warehouse perimeter | `["foot"]` | `true / true` |
| `store_front__west_gate` | `west_gate` | `store_front` | `road` | West Personnel Gate to Warehouse Forecourt | patrol and supply-transfer road around the warehouse perimeter | `["foot"]` | `true / true` |
| `store_front__supply_court` | `store_front` | `supply_court` | `road` | Warehouse Forecourt to Spare Supply Court | patrol and supply-transfer road around the warehouse perimeter | `["foot"]` | `true / true` |
| `fuel_pad__supply_court` | `supply_court` | `fuel_pad` | `road` | Spare Supply Court to Genset Rear Apron | patrol and supply-transfer road around the warehouse perimeter | `["foot"]` | `true / true` |
| `cable_lane__fuel_pad` | `fuel_pad` | `cable_lane` | `road` | Genset Rear Apron to Cable Inspection Road | patrol and supply-transfer road around the warehouse perimeter | `["foot"]` | `true / true` |
| `cable_lane__drain_cover` | `cable_lane` | `drain_cover` | `road` | Cable Inspection Road to Covered-Drain Path | patrol and supply-transfer road around the warehouse perimeter | `["foot"]` | `true / true` |
| `drain_cover__walkway` | `drain_cover` | `walkway` | `road` | Covered-Drain Path to East Inspection Walkway | patrol and supply-transfer road around the warehouse perimeter | `["foot"]` | `true / true` |
| `walkway__yard_foot_east` | `walkway` | `yard_foot_east` | `road` | East Inspection Walkway to Walkway Exit | patrol and supply-transfer road around the warehouse perimeter | `["foot"]` | `true / true` |
| `north_apron__scrap_bay` | `north_apron` | `scrap_bay` | `road` | North Compacted Yard to Scrap Rail Storage Yard | personnel work road between the control tower and the loading apron | `["foot"]` | `true / true` |
| `control_yard__scrap_bay` | `scrap_bay` | `control_yard` | `road` | Scrap Rail Storage Yard to Dispatch Forecourt | personnel work road between the control tower and the loading apron | `["foot"]` | `true / true` |
| `control_yard__loading_apron` | `control_yard` | `loading_apron` | `road` | Dispatch Forecourt to Loading Apron | personnel work road between the control tower and the loading apron | `["foot"]` | `true / true` |
| `loading__loading_apron` | `loading_apron` | `loading` | `road` | Loading Apron to Loading Track | personnel work road between the control tower and the loading apron | `["foot"]` | `true / true` |
| `east_exit__loading_end` | `loading_end` | `east_exit` | `road` | Loading Track Dead End to Yard Rail Exit | personnel work road between the control tower and the loading apron | `["foot"]` | `true / true` |
| `east_exit__yard_foot_east` | `east_exit` | `yard_foot_east` | `road` | Yard Rail Exit to Walkway Exit | personnel work road between the control tower and the loading apron | `["foot"]` | `true / true` |
| `north_apron__tower` | `north_apron` | `tower` | `road` | North Compacted Yard to Control Tower | ground route in front of and behind the control tower and the maintenance shed | `["foot"]` | `true / true` |
| `siding__tower` | `tower` | `siding` | `road` | Control Tower to Medical Siding | ground route in front of and behind the control tower and the maintenance shed | `["foot"]` | `true / true` |
| `shed__siding` | `siding` | `shed` | `road` | Medical Siding to Maintenance Shed | ground route in front of and behind the control tower and the maintenance shed | `["foot"]` | `true / true` |
| `fuel_pad__shed` | `shed` | `fuel_pad` | `road` | Maintenance Shed to Genset Rear Apron | ground route in front of and behind the control tower and the maintenance shed | `["foot"]` | `true / true` |
| `perimeter_road__store` | `perimeter_road` | `store` | `road` | West Perimeter Road to Warehouse | personnel loading route inside and outside the warehouse | `["foot"]` | `true / true` |
| `store__store_front` | `store` | `store_front` | `road` | Warehouse to Warehouse Forecourt | personnel loading route inside and outside the warehouse | `["foot"]` | `true / true` |
| `shed__store_front` | `store_front` | `shed` | `road` | Warehouse Forecourt to Maintenance Shed | personnel loading route inside and outside the warehouse | `["foot"]` | `true / true` |
| `service_yard__shed` | `shed` | `service_yard` | `road` | Maintenance Shed to Service Work Apron | personnel loading route inside and outside the warehouse | `["foot"]` | `true / true` |
| `rail_inlet__service_yard` | `service_yard` | `rail_inlet` | `road` | Service Work Apron to Siding Throat | personnel loading route inside and outside the warehouse | `["foot"]` | `true / true` |
| `control_yard__tower` | `tower` | `control_yard` | `road` | Control Tower to Dispatch Forecourt | maintenance passage beside the turnout | `["foot"]` | `true / true` |
| `control_yard__rail_inlet` | `control_yard` | `rail_inlet` | `road` | Dispatch Forecourt to Siding Throat | maintenance passage beside the turnout | `["foot"]` | `true / true` |
| `cable_lane__service_yard` | `service_yard` | `cable_lane` | `road` | Service Work Apron to Cable Inspection Road | southern covered-drain detour and connection to the east walkway | `["foot"]` | `true / true` |
| `throat__walkway` | `walkway` | `throat` | `road` | East Inspection Walkway to Outbound Rail Segment | southern covered-drain detour and connection to the east walkway | `["foot"]` | `true / true` |
| `siding__store` | `store` | `siding` | `road` | Warehouse to Medical Siding | personnel supply-intake route from the warehouse to the siding | `["foot"]` | `true / true` |
| `path_west__yard_foot_east` | `yard_foot_east` | `path_west` | `road` | Walkway Exit to West Inspection Walkway | independent personnel entrance between the yard and the outer rail corridor | `["foot"]` | `true / true` |
| `path_drain__path_west` | `path_west` | `path_drain` | `road` | West Inspection Walkway to Culvert-Ditch Inspection Section | personnel walkway running through the outer rail corridor, not load-bearing for rail consists | `["foot"]` | `true / true` |
| `path_drain__path_relay` | `path_drain` | `path_relay` | `road` | Culvert-Ditch Inspection Section to Relay Side Walkway | personnel walkway running through the outer rail corridor, not load-bearing for rail consists | `["foot"]` | `true / true` |
| `path_east__path_relay` | `path_relay` | `path_east` | `road` | Relay Side Walkway to East Inspection Walkway | personnel walkway running through the outer rail corridor, not load-bearing for rail consists | `["foot"]` | `true / true` |
| `path_border__path_east` | `path_east` | `path_border` | `road` | East Inspection Walkway to Wind-Shelter Area Pedestrian Entrance | personnel walkway running through the outer rail corridor, not load-bearing for rail consists | `["foot"]` | `true / true` |
| `entry_walk__path_border` | `path_border` | `entry_walk` | `road` | Wind-Shelter Area Pedestrian Entrance to Wind-Shelter Receiving Gate | personnel walkway running through the outer rail corridor, not load-bearing for rail consists | `["foot"]` | `true / true` |
| `cinder_west__track_west` | `cinder_west` | `track_west` | `road` | West Track-Bed Clearing to Outer West Rail Segment | side route by which inspectors approach the west track segment | `["foot"]` | `true / true` |
| `path_west__track_west` | `track_west` | `path_west` | `road` | Outer West Rail Segment to West Inspection Walkway | side route by which inspectors approach the west track segment | `["foot"]` | `true / true` |
| `path_west__wind_cut` | `path_west` | `wind_cut` | `road` | West Inspection Walkway to Wind-Cut Rail Segment | side route by which inspectors approach the west track segment | `["foot"]` | `true / true` |
| `path_drain__wind_cut` | `wind_cut` | `path_drain` | `road` | Wind-Cut Rail Segment to Culvert-Ditch Inspection Section | side route by which inspectors approach the west track segment | `["foot"]` | `true / true` |
| `path_relay__relay` | `path_relay` | `relay` | `road` | Relay Side Walkway to Relay Track Platform | inspection side road for the relay signal and the east track segment | `["foot"]` | `true / true` |
| `relay__signal_hut` | `relay` | `signal_hut` | `road` | Relay Track Platform to Signal Maintenance Hut | inspection side road for the relay signal and the east track segment | `["foot"]` | `true / true` |
| `observation_toe__signal_hut` | `signal_hut` | `observation_toe` | `road` | Signal Maintenance Hut to East Observation Deck | inspection side road for the relay signal and the east track segment | `["foot"]` | `true / true` |
| `observation_toe__track_east` | `observation_toe` | `track_east` | `road` | East Observation Deck to Outer East Rail Segment | inspection side road for the relay signal and the east track segment | `["foot"]` | `true / true` |
| `path_east__track_east` | `track_east` | `path_east` | `road` | Outer East Rail Segment to East Inspection Walkway | inspection side road for the relay signal and the east track segment | `["foot"]` | `true / true` |
| `path_east__refuge_approach` | `path_east` | `refuge_approach` | `road` | East Inspection Walkway to Wind-Shelter Approach Track | inspection side road for the relay signal and the east track segment | `["foot"]` | `true / true` |
| `path_border__refuge_approach` | `refuge_approach` | `path_border` | `road` | Wind-Shelter Approach Track to Wind-Shelter Area Pedestrian Entrance | inspection side road for the relay signal and the east track segment | `["foot"]` | `true / true` |
| `entry_walk__unload` | `entry_walk` | `unload` | `road` | Wind-Shelter Receiving Gate to Unloading Apron | main pedestrian route between the wind-shelter receiving forecourt and the clinic | `["foot"]` | `true / true` |
| `shelter_path__unload` | `unload` | `shelter_path` | `road` | Unloading Apron to Clinic Walkway | main pedestrian route between the wind-shelter receiving forecourt and the clinic | `["foot"]` | `true / true` |
| `clinic__shelter_path` | `shelter_path` | `clinic` | `road` | Clinic Walkway to Wind-Shelter Clinic | main pedestrian route between the wind-shelter receiving forecourt and the clinic | `["foot"]` | `true / true` |
| `clinic__clinic_back` | `clinic` | `clinic_back` | `road` | Wind-Shelter Clinic to Clinic Back Door Route | main pedestrian route between the wind-shelter receiving forecourt and the clinic | `["foot"]` | `true / true` |
| `clinic_back__rest_yard` | `clinic_back` | `rest_yard` | `road` | Clinic Back Door Route to Duty Rest Yard | main pedestrian route between the wind-shelter receiving forecourt and the clinic | `["foot"]` | `true / true` |
| `rest_yard__water_store` | `rest_yard` | `water_store` | `road` | Duty Rest Yard to Logistics Water-Supply Apron | main pedestrian route between the wind-shelter receiving forecourt and the clinic | `["foot"]` | `true / true` |
| `forecourt__water_store` | `water_store` | `forecourt` | `road` | Logistics Water-Supply Apron to Receiving Outer Yard | main pedestrian route between the wind-shelter receiving forecourt and the clinic | `["foot"]` | `true / true` |
| `entry_walk__forecourt` | `forecourt` | `entry_walk` | `road` | Receiving Outer Yard to Wind-Shelter Receiving Gate | main pedestrian route between the wind-shelter receiving forecourt and the clinic | `["foot"]` | `true / true` |
| `unload__water_store` | `unload` | `water_store` | `road` | Unloading Apron to Logistics Water-Supply Apron | back-yard and backup clinic route of the wind-shelter area | `["foot"]` | `true / true` |
| `rest_yard__shelter_path` | `rest_yard` | `shelter_path` | `road` | Duty Rest Yard to Clinic Walkway | back-yard and backup clinic route of the wind-shelter area | `["foot"]` | `true / true` |
| `platform__shelter_path` | `shelter_path` | `platform` | `road` | Clinic Walkway to Wind-Shelter Platform | back-yard and backup clinic route of the wind-shelter area | `["foot"]` | `true / true` |
| `buffer_end__yard_corner` | `buffer_end` | `yard_corner` | `road` | Wind-Shelter Terminal Track to East Station Apron | back-yard and backup clinic route of the wind-shelter area | `["foot"]` | `true / true` |
| `clinic__yard_corner` | `yard_corner` | `clinic` | `road` | East Station Apron to Wind-Shelter Clinic | back-yard and backup clinic route of the wind-shelter area | `["foot"]` | `true / true` |
| `entry_rail__unload` | `entry_rail` | `unload` | `road` | Wind-Shelter Entrance Track to Unloading Apron | ground passage from the parking track down into the receiving forecourt | `["foot"]` | `true / true` |
| `platform__unload` | `unload` | `platform` | `road` | Unloading Apron to Wind-Shelter Platform | ground passage from the parking track down into the receiving forecourt | `["foot"]` | `true / true` |
| `rest_yard__shelter_exit` | `rest_yard` | `shelter_exit` | `road` | Duty Rest Yard to Back-Yard Inspection Gate | walkway from the rest yard to the rear inspection endpoint | `["foot"]` | `true / true` |

```mermaid
flowchart LR
  subgraph yard ["Grey Ridge Yard"]
    G_north_apron{{"North Compacted Yard<br/>north_apron<br/>(-1, -2)"}}
    G_scrap_bay{{"Scrap Rail Storage Yard<br/>scrap_bay<br/>(0, -2)"}}
    G_north_wall{{"North Barrier<br/>north_wall<br/>(1, -2)"}}
    G_ridge_yard{{"Grey Ridge Rock Ledge<br/>ridge_yard<br/>(2, -2)"}}
    G_end_wall{{"Loading-End Crash Wall<br/>end_wall<br/>(3, -2)"}}
    G_buffer_heap{{"Old Sleeper Storage Stack<br/>buffer_heap<br/>(-2, -1)"}}
    G_tower{{"Control Tower<br/>tower<br/>(-1, -1)"}}
    G_control_yard{{"Dispatch Forecourt<br/>control_yard<br/>(0, -1)"}}
    G_loading_apron{{"Loading Apron<br/>loading_apron<br/>(1, -1)"}}
    G_loading{{"Loading Track<br/>loading<br/>(2, -1)"}}
    G_loading_end{{"Loading Track Dead End<br/>loading_end<br/>(3, -1)"}}
    G_perimeter_road{{"West Perimeter Road<br/>perimeter_road<br/>(-3, 0)"}}
    G_store{{"Warehouse<br/>store<br/>(-2, 0)"}}
    G_siding{{"Medical Siding<br/>siding<br/>(-1, 0)"}}
    G_rail_inlet{{"Siding Throat<br/>rail_inlet<br/>(0, 0)"}}
    G_switch{{"West Turnout<br/>switch<br/>(1, 0)"}}
    G_throat{{"Outbound Rail Segment<br/>throat<br/>(2, 0)"}}
    G_east_exit{{"Yard Rail Exit<br/>east_exit<br/>(3, 0)"}}
    G_west_gate{{"West Personnel Gate<br/>west_gate<br/>(-3, 1)"}}
    G_store_front{{"Warehouse Forecourt<br/>store_front<br/>(-2, 1)"}}
    G_shed{{"Maintenance Shed<br/>shed<br/>(-1, 1)"}}
    G_service_yard{{"Service Work Apron<br/>service_yard<br/>(0, 1)"}}
    G_drainage{{"Open Drain<br/>drainage<br/>(1, 1)"}}
    G_walkway{{"East Inspection Walkway<br/>walkway<br/>(2, 1)"}}
    G_yard_foot_east{{"Walkway Exit<br/>yard_foot_east<br/>(3, 1)"}}
    G_supply_court{{"Spare Supply Court<br/>supply_court<br/>(-2, 2)"}}
    G_fuel_pad{{"Genset Rear Apron<br/>fuel_pad<br/>(-1, 2)"}}
    G_cable_lane{{"Cable Inspection Road<br/>cable_lane<br/>(0, 2)"}}
    G_drain_cover{{"Covered-Drain Path<br/>drain_cover<br/>(1, 2)"}}
    G_south_edge{{"South Yard-Edge Barrier<br/>south_edge<br/>(2, 2)"}}
  end
  subgraph rail_corridor ["Outer Rail Corridor"]
    G_cinder_west{{"West Track-Bed Clearing<br/>cinder_west<br/>(0, -1)"}}
    G_retaining_north{{"West Retaining Slope<br/>retaining_north<br/>(1, -1)"}}
    G_embankment_north{{"Mid-Section Windbreak Base<br/>embankment_north<br/>(2, -1)"}}
    G_signal_hut{{"Signal Maintenance Hut<br/>signal_hut<br/>(3, -1)"}}
    G_observation_toe{{"East Observation Deck<br/>observation_toe<br/>(4, -1)"}}
    G_track_west{{"Outer West Rail Segment<br/>track_west<br/>(0, 0)"}}
    G_wind_cut{{"Wind-Cut Rail Segment<br/>wind_cut<br/>(1, 0)"}}
    G_relay{{"Relay Track Platform<br/>relay<br/>(2, 0)"}}
    G_track_east{{"Outer East Rail Segment<br/>track_east<br/>(3, 0)"}}
    G_refuge_approach{{"Wind-Shelter Approach Track<br/>refuge_approach<br/>(4, 0)"}}
    G_path_west{{"West Inspection Walkway<br/>path_west<br/>(0, 1)"}}
    G_path_drain{{"Culvert-Ditch Inspection Section<br/>path_drain<br/>(1, 1)"}}
    G_path_relay{{"Relay Side Walkway<br/>path_relay<br/>(2, 1)"}}
    G_path_east{{"East Inspection Walkway<br/>path_east<br/>(3, 1)"}}
    G_path_border{{"Wind-Shelter Area Pedestrian Entrance<br/>path_border<br/>(4, 1)"}}
    G_gully{{"Open Drainage Ditch<br/>gully<br/>(1, 2)"}}
    G_ash_slope{{"Off-Site Ash Slope<br/>ash_slope<br/>(2, 2)"}}
  end
  subgraph refuge ["Wind-Shelter Facility"]
    G_refuge_ridge{{"Wind-Shelter Wall West Base<br/>refuge_ridge<br/>(-1, -1)"}}
    G_wind_wall{{"North Windbreak Wall<br/>wind_wall<br/>(0, -1)"}}
    G_stop_wall{{"Dead-End Crash Wall<br/>stop_wall<br/>(1, -1)"}}
    G_north_fence{{"Northeast Fence<br/>north_fence<br/>(2, -1)"}}
    G_entry_boundary{{"Retaining Wall West of the Approach Track<br/>entry_boundary<br/>(-2, 0)"}}
    G_entry_rail{{"Wind-Shelter Entrance Track<br/>entry_rail<br/>(-1, 0)"}}
    G_platform{{"Wind-Shelter Platform<br/>platform<br/>(0, 0)"}}
    G_buffer_end{{"Wind-Shelter Terminal Track<br/>buffer_end<br/>(1, 0)"}}
    G_yard_corner{{"East Station Apron<br/>yard_corner<br/>(2, 0)"}}
    G_entry_walk{{"Wind-Shelter Receiving Gate<br/>entry_walk<br/>(-2, 1)"}}
    G_unload{{"Unloading Apron<br/>unload<br/>(-1, 1)"}}
    G_shelter_path{{"Clinic Walkway<br/>shelter_path<br/>(0, 1)"}}
    G_clinic{{"Wind-Shelter Clinic<br/>clinic<br/>(1, 1)"}}
    G_retaining_toe{{"Clinic East Retaining Wall<br/>retaining_toe<br/>(2, 1)"}}
    G_forecourt{{"Receiving Outer Yard<br/>forecourt<br/>(-2, 2)"}}
    G_water_store{{"Logistics Water-Supply Apron<br/>water_store<br/>(-1, 2)"}}
    G_rest_yard{{"Duty Rest Yard<br/>rest_yard<br/>(0, 2)"}}
    G_clinic_back{{"Clinic Back Door Route<br/>clinic_back<br/>(1, 2)"}}
    G_south_slope{{"South Outer Slope<br/>south_slope<br/>(-1, 3)"}}
    G_shelter_exit{{"Back-Yard Inspection Gate<br/>shelter_exit<br/>(0, 3)"}}
  end
  G_siding ---|rail| G_rail_inlet
  G_rail_inlet ---|rail| G_switch
  G_switch ---|rail| G_throat
  G_throat ---|rail| G_east_exit
  G_east_exit ---|rail| G_track_west
  G_track_west ---|rail| G_wind_cut
  G_wind_cut ---|rail| G_relay
  G_relay ---|rail| G_track_east
  G_track_east ---|rail| G_refuge_approach
  G_refuge_approach ---|rail| G_entry_rail
  G_entry_rail ---|rail| G_platform
  G_platform ---|rail| G_buffer_end
  G_switch ---|rail| G_loading
  G_loading ---|rail| G_loading_end
  G_perimeter_road ---|road| G_west_gate
  G_west_gate ---|road| G_store_front
  G_store_front ---|road| G_supply_court
  G_supply_court ---|road| G_fuel_pad
  G_fuel_pad ---|road| G_cable_lane
  G_cable_lane ---|road| G_drain_cover
  G_drain_cover ---|road| G_walkway
  G_walkway ---|road| G_yard_foot_east
  G_north_apron ---|road| G_scrap_bay
  G_scrap_bay ---|road| G_control_yard
  G_control_yard ---|road| G_loading_apron
  G_loading_apron ---|road| G_loading
  G_loading_end ---|road| G_east_exit
  G_east_exit ---|road| G_yard_foot_east
  G_north_apron ---|road| G_tower
  G_tower ---|road| G_siding
  G_siding ---|road| G_shed
  G_shed ---|road| G_fuel_pad
  G_perimeter_road ---|road| G_store
  G_store ---|road| G_store_front
  G_store_front ---|road| G_shed
  G_shed ---|road| G_service_yard
  G_service_yard ---|road| G_rail_inlet
  G_tower ---|road| G_control_yard
  G_control_yard ---|road| G_rail_inlet
  G_service_yard ---|road| G_cable_lane
  G_walkway ---|road| G_throat
  G_store ---|road| G_siding
  G_yard_foot_east ---|road| G_path_west
  G_path_west ---|road| G_path_drain
  G_path_drain ---|road| G_path_relay
  G_path_relay ---|road| G_path_east
  G_path_east ---|road| G_path_border
  G_path_border ---|road| G_entry_walk
  G_cinder_west ---|road| G_track_west
  G_track_west ---|road| G_path_west
  G_path_west ---|road| G_wind_cut
  G_wind_cut ---|road| G_path_drain
  G_path_relay ---|road| G_relay
  G_relay ---|road| G_signal_hut
  G_signal_hut ---|road| G_observation_toe
  G_observation_toe ---|road| G_track_east
  G_track_east ---|road| G_path_east
  G_path_east ---|road| G_refuge_approach
  G_refuge_approach ---|road| G_path_border
  G_entry_walk ---|road| G_unload
  G_unload ---|road| G_shelter_path
  G_shelter_path ---|road| G_clinic
  G_clinic ---|road| G_clinic_back
  G_clinic_back ---|road| G_rest_yard
  G_rest_yard ---|road| G_water_store
  G_water_store ---|road| G_forecourt
  G_forecourt ---|road| G_entry_walk
  G_unload ---|road| G_water_store
  G_rest_yard ---|road| G_shelter_path
  G_shelter_path ---|road| G_platform
  G_buffer_end ---|road| G_yard_corner
  G_yard_corner ---|road| G_clinic
  G_entry_rail ---|road| G_unload
  G_unload ---|road| G_platform
  G_rest_yard ---|road| G_shelter_exit
```

## Round 2

First-level blocks, second-level cells and Connections: no additions this round, all reuse Round 1's adjacency graph.

```mermaid
flowchart LR
  G["Reuses Round 1 Graph; no additions this round"]
```

## Round 3

First-level blocks, second-level cells and Connections: no additions this round, reusing the existing full graph.

```mermaid
flowchart LR
  G["Reuses Round 1 Graph; no additions this round"]
```

## Round 4

First-level blocks, second-level cells and Connections: no additions this round; the main-line gate's closure is a running-state change, not a map replacement.

```mermaid
flowchart LR
  G["Reuses Round 1 Graph; no additions this round"]
```

## Round 5

First-level blocks, second-level cells and Connections: no additions this round, and the main-line closed state carries over from the previous round.

```mermaid
flowchart LR
  G["Reuses Round 1 Graph; no additions this round"]
```
