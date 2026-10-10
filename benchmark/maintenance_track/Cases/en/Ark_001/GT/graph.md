# Ark_001: Graph disassembly

- Graph Root: `chernobog_graph`; Name: Chernobog; Description: Ark_001 Stress test case: Chernobog crisis (multi-zone, multi-settlement, concurrent); `asset_path`: `null`
- Initial Graph: All three difficulties contain only the Graph nodes listed above, with no preset tier-one blocks, tier-two tiles, or Connection

## Round 1

This round presents an overview of the Chernobog city district and the complete interior layouts of the North Gate, West Gate, the entire Central Avenue, the plaza, the engine maintenance area, the hospital, the school, the slum, the outpost, and the control tower. The residential blocks, the ring-road branch, the yard, and building-attached spaces complete the playable scenes, without adding locations, characters, or events that must be visited. The old water tower exists before its first use in this round.

Each first-level block independently uses local flat-topped hexagonal q/r; all physically connected edges within the same block are one hexagonal adjacency edge, and cross-block coordinates or cell_size are not converted into kilometers. Cross-block road indicates an actual passage; detail is only an entrance from the overall region to that region's internal layout and does not add hierarchy levels. The detail entrance of Central Avenue is street_south, and the detail entrance of the hospital is the front courtyard hospital_front; the medical team may alternatively follow square_edge → hospital_rear to reach the back door and enter the emergency room through the back entrance hall and medical corridor. The warehouse back door is initially closed; locking the school's front gate must change the existing two entrance Connection, and new on-campus side paths have no additional entrances through the perimeter wall. The school back door's on-campus and off-campus positions are separate tiles; the only through-fence Connection, the small_items_only, may only be used to pass small items such as notes, and enterable=true does not mean characters can pass through the locked iron gate. Fire suppression and tactical safety are expressed through Item status and cannot be inferred from road connectivity that evacuation is already safe.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `chernobog` | `chernobog_graph` | Chernobog | Overview of Chernobog's main urban district and city boundary: North Gate, West Gate, industrial belt, Central Avenue, plaza, hospital, school, outpost, control tower, and adjacent residential blocks and the ring road; the overall area's internal layout is expanded via detail. | `1.9` | `null` | `gate_north`, `gate_west`, `industrial`, `main_street`, `central_square`, `slum`, `school`, `hospital`, `rhodes_outpost`, `command_tower`, `cloud_observation`, `city_north_boulevard`, `city_north_wallwalk`, `city_north_housing`, `city_northwest_housing`, `city_northwest_square`, `city_west_supply`, `city_west_housing`, `city_west_wallwalk`, `city_service_ring`, `city_south_housing`, `city_south_road`, `city_south_civic`, `city_east_housing`, `city_east_service`, `city_northeast_housing`, `city_northeast_wallwalk`, `city_southwest_housing`, `city_outer_service` |
| `north_gate_detail` | `chernobog_graph` | North Gate Checkpoint Details | Detailed breakdown of the North Gate checkpoint as a whole: the queue before the gate, inspection ground, registration and archive room, sentry boxes and patrol route, main and side gates, cover, warehouse, and its external unloading space. | `1.6` | `null` | `north_approach`, `north_checkpoint`, `north_guard_booth`, `north_cover`, `north_registry`, `north_registry_desk`, `north_main_gate`, `north_side_gate`, `north_warehouse_rear`, `north_warehouse`, `north_outer_apron`, `north_secondary_booth`, `north_wallwalk`, `north_west_lane`, `north_staff_room`, `north_queue_shoulder`, `north_east_inspection`, `north_queue_turn`, `north_registry_archive`, `north_warehouse_yard` |
| `street_detail` | `chernobog_graph` | Central Avenue details | Detailing Central Avenue as a whole: north and south sections, checkpoint intersection, shops on the east and west sides, back alleys and yards, stairways and windows inside the clock tower, and ground approach spaces; a single intersection must not represent the entire avenue. | `1.6` | `null` | `street_south`, `street_mid`, `street_junction`, `north_sidewalk`, `street_shopfront_west`, `street_shopfront_east`, `lamp_exposure`, `evac_alley`, `clock_tower`, `clock_stairs`, `clock_window_a`, `clock_window_b`, `street_west_lane`, `street_southwest_walk`, `street_south_road`, `street_south_sidewalk`, `street_east_lane`, `street_east_courtyard`, `street_north_shop_lane`, `street_north_extension`, `street_northeast_shop`, `clock_upper_store`, `clock_service_landing`, `clock_front_court` |
| `west_gate_detail` | `chernobog_graph` | West Gate Freight Area Details | Detail the West Gate freight area as a whole: gates, fences, weighing and marshalling space, container rows, loading and inspection passages, freight warehouse, ticket booth, and office area. | `1.6` | `null` | `west_entry`, `west_gate`, `west_fence`, `west_yard`, `west_containers`, `west_loading`, `west_ticket`, `west_office`, `west_marshalling`, `west_loading_apron`, `west_warehouse_front`, `west_warehouse_bay`, `west_crane_lane`, `west_container_row`, `west_container_back`, `west_logistics_store`, `west_office_corridor`, `west_staff_parking`, `west_weighbridge`, `west_road_shoulder` |
| `industrial_detail` | `chernobog_graph` | Industrial Zone Engine Maintenance Space | Detailed breakdown of the Industrial Zone engine maintenance space: maintenance workshop, tool storage, inspection corridor, three generator units, backup power, power distribution and cooling facilities, control zone, and the heat exhaust tower's outer perimeter revealed turn by turn. | `1.6` | `null` | `industry_entrance`, `maintenance_corridor`, `generator_bay_1`, `generator_bay_2`, `generator_bay_3`, `backup_power`, `control_corridor`, `control_room`, `industry_workshop`, `industry_tool_store`, `industry_north_gantry`, `industry_vent_hall`, `industry_fuel_apron`, `industry_switchyard`, `industry_cooling_loop`, `industry_east_service`, `industry_service_annex`, `industry_control_archive`, `industry_crew_room`, `industry_pipe_yard`, `industry_exhaust_base` |
| `square_detail` | `chernobog_graph` | Central Plaza details | Detail the Central Plaza as a whole: the market, fountain, broadcast station and steps, police booth, east and west exits, railings and the external main road, supplemented by continuous walkways, covered eaves, and market annex spaces. | `1.6` | `null` | `square_edge`, `square_market`, `square_west_alley`, `square_east_alley`, `square_fountain`, `square_police_booth`, `square_radio_steps`, `square_rail`, `square_arterial`, `square_colonnade`, `square_market_storage`, `square_broadcast_room`, `square_west_walk`, `square_south_promenade`, `square_fountain_apron`, `square_east_market`, `square_east_steps`, `square_arterial_shoulder`, `square_goods_bay`, `square_arcade`, `square_south_entrance` |
| `hospital_detail` | `chernobog_graph` | City Hospital Details | Detail the City Hospital as a whole: main entrance and outpatient area, emergency vehicle approach, back door and entrance hall, in-hospital corridors, triage waiting area, emergency room, blood bank, surgical ward, and logistics spaces. | `1.6` | `null` | `hospital_front`, `outpatient_front`, `hospital_emergency_lane`, `hospital_lobby`, `hospital_corridor`, `hospital_rear`, `hospital_rear_lobby`, `emergency_room`, `blood_bank`, `surgical_corridor`, `operating_room`, `anesthesia_duty_room`, `hospital_triage`, `hospital_waiting`, `hospital_registration`, `hospital_outpatient_lobby`, `hospital_pharmacy`, `hospital_ward_corridor`, `hospital_ward`, `hospital_recovery`, `hospital_sterile_room`, `hospital_staff_wash`, `hospital_logistics_room`, `hospital_service_yard` |
| `school_detail` | `chernobog_graph` | Ursus School details | Refine the school as a whole: front and back doors with the off-campus approach alley, corridors and classrooms, offices and the library, the schoolyard, the dormitory, cafeteria, and wall-climbing spot; the internal school path does not bypass the locked front door to form a new entrance. | `1.6` | `null` | `school_front`, `school_corridor`, `school_classroom`, `school_yard`, `school_rear`, `school_dormitory`, `school_wall`, `school_back_lane`, `school_hospital_lane`, `school_classroom_east`, `school_staff_room`, `school_headmaster_room`, `school_library`, `school_garden`, `school_canteen`, `school_dorm_annex`, `school_playing_field`, `school_bike_stand`, `school_front_facade`, `school_rear_inner` |
| `slum_detail` | `chernobog_graph` | Slum Details | Detailed layout of the slum: old residential alleys on the north side, the area around the water tower, yard grounds on the west side, and the school edge, as well as the dilapidated buildings, residences, and temporary shelters gradually revealed on the south side each round. | `1.6` | `null` | `slum_entry`, `water_tower`, `slum_north`, `slum_deep`, `slum_school_lane`, `slum_west_court`, `slum_north_stairs`, `slum_north_tenement`, `slum_north_passage`, `slum_pump_court`, `slum_west_bend`, `slum_south_court`, `slum_water_shadow`, `slum_roof_access`, `slum_rubble_yard`, `slum_tenement_hall` |
| `outpost_detail` | `chernobog_graph` | Rhodes Island outpost details | Detailing the Rhodes Island outpost as a whole: external approach, entrance, temporary command, communications, supplies loading and unloading, medical and engineering preparation, grouping and rest spaces. | `1.6` | `null` | `outpost_entry`, `command_table`, `supply_room`, `assembly_yard`, `outpost_approach`, `outpost_medical`, `outpost_workbench`, `outpost_dispatch`, `outpost_comms`, `outpost_garage`, `outpost_supply_loading`, `outpost_staff_shelter`, `outpost_briefing`, `outpost_archive`, `outpost_perimeter` |
| `tower_detail` | `chernobog_graph` | Control tower details | Details of the control tower as a whole: front door and gatekeeper, command meetings, staff archives, logistics passage, power wiring, relay machine room, and upper maintenance platform. | `1.6` | `null` | `tower_entry`, `tower_command`, `tower_corridor`, `tower_relay`, `tower_security`, `tower_service`, `tower_power_room`, `tower_switching`, `tower_records`, `tower_staff_office`, `tower_stairs`, `tower_landing`, `tower_roof`, `tower_antenna` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_north` | `chernobog` | North Gate | The north-facing city gate and checkpoint complex. | (0, -1) | `urban` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `gate_west` | `chernobog` | West Gate | The west-facing freight gate and freight area complex; located on the west side of the main urban district. | (-2, 0) | `urban` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `industrial` | `chernobog` | Industrial Zone | The engine area and factory complex adjacent to the West Gate freight area. | (-1, 0) | `industrial` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `main_street` | `chernobog` | Central Avenue | The Central Avenue extending from the North Gate direction; the detailed map includes the north and south sections, not just the clock tower. | (0, 0) | `street` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `central_square` | `chernobog` | Central Plaza | The plaza as a whole where the morning market is held. | (0, 1) | `urban` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `slum` | `chernobog` | Slum | The overall area containing the old water tower and the Infected-inhabited streets and alleys. | (-1, 1) | `urban` | `[]` | true / true | `Assets/terrain/Ark/slum.json` |
| `school` | `chernobog` | Ursus School | The school campus and approach area outside the gate complex. | (-1, 2) | `civic` | `[]` | true / true | `Assets/terrain/Ark/school.json` |
| `hospital` | `chernobog` | City Hospital | The City Hospital campus complex; the detailed entry point is the front yard of the main entrance, not the back door or the emergency room. | (0, 2) | `medical` | `[]` | true / true | `Assets/terrain/Ark/hospital.json` |
| `rhodes_outpost` | `chernobog` | Rhodes Island Outpost | The Rhodes Island field outpost complex. | (1, 1) | `civic` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `command_tower` | `chernobog` | Control Tower | The core building complex for city command and communications. | (1, 0) | `civic` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `cloud_observation` | `chernobog` | Outskirts cloud-watching point | An outskirts location where the Catastrophe Messenger observed the anomalous cloud layer; the original text does not specify orientation, and the coordinates apply only to this zone's layout. | (1, -1) | `outskirts` | `["input:round_001","orientation_unspecified"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_approach` | `north_gate_detail` | Queue area in front of the checkpoint | The queue position for registration before dawn. | (0, 2) | `forecourt` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `north_checkpoint` | `north_gate_detail` | Inside the checkpoint grounds | Passage and guard space within the North Gate checkpoint grounds. | (0, 1) | `checkpoint` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_guard_booth` | `north_gate_detail` | North Gate sentry box | Sentry box where the garrison military police were before rushing out. | (-1, 1) | `booth` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_cover` | `north_gate_detail` | Checkpoint cover | Position where military police organize return fire from cover. | (-1, 2) | `cover` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_registry` | `north_gate_detail` | Registration Office Street-Facing Room | A registered space containing the street-facing window; window damage is recorded by the separate Item state. | (1, 1) | `office` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `north_registry_desk` | `north_gate_detail` | Registration Desk Workstation | The workstation where the roster is placed on the desk. | (1, 0) | `office` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `north_main_gate` | `north_gate_detail` | North Gate main gate | Location of the main gate and hydraulic rod; a half-lowered, jammed gate does not mean closure succeeded. | (0, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_side_gate` | `north_gate_detail` | North Gate Side Gate | The location of the side gate collapsed by the explosion. | (-1, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_warehouse_rear` | `north_gate_detail` | Checkpoint Warehouse Back Door | The position where the assault squad approaches from the sidewalk and pries open the door; not conflated with the warehouse interior. | (2, 1) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_warehouse` | `north_gate_detail` | Checkpoint Supplies Warehouse | The interior of the storeroom where military rations and first-aid kits are kept. | (2, 0) | `storage` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `street_south` | `street_detail` | Southern section of Central Avenue | The southern section of the long line of vehicles with lights on, also the entry point to the avenue's overall details. | (0, 2) | `street` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_mid` | `street_detail` | Mid-section of Central Avenue | Mid-section of the evacuation corridor and its adjacent streets and alleys. | (0, 1) | `street` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_junction` | `street_detail` | Intersection of Central Avenue and the checkpoint | The intersection where the convoy stopped, traffic police interception, and cross-truck blocking took place. | (0, 0) | `junction` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `north_sidewalk` | `street_detail` | northbound sidewalk | The route along which the assault squad advances north after dismounting. | (0, -1) | `sidewalk` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_shopfront_west` | `street_detail` | Shops on the west side of the avenue | Street-front shops and roller shutters on one side of the avenue. | (-1, 0) | `shopfront` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `street_shopfront_east` | `street_detail` | Shops on the east side of the avenue | Street-front shops and roller shutters on the other side of the avenue. | (1, 0) | `shopfront` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lamp_exposure` | `street_detail` | street lamp exposure zone below the clock tower | The spot under the street lamp where the mother and daughter huddle, adjacent to the shelter alley and the clock tower entrance hall. | (1, 1) | `street` | `[]` | true / true | `Assets/terrain/Ark/street.json` |
| `evac_alley` | `street_detail` | shelter alley | The alley where sanitation workers and the sheltered mother and daughter can enter; not the hospital. | (2, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `clock_tower` | `street_detail` | clock tower entrance hall | The building entrance of the clock tower at the Central Avenue intersection. | (1, 2) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `clock_stairs` | `street_detail` | Interior stairway of the clock tower | The passage inside the tower connecting the entrance hall to the two firing windows. | (2, 2) | `stairs` | `[]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `clock_window_a` | `street_detail` | clock tower first firing window | Window position used by the sniper to occupy and blockade the corridor. | (2, 3) | `window` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `clock_window_b` | `street_detail` | clock tower another firing window | The other position after switching windows in the original text; must be reached by moving via the stairway inside the tower. | (3, 2) | `window` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `west_entry` | `west_gate_detail` | Freight Area Approach Road | The entrance to the West Gate freight area's overall details. | (0, 0) | `road` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `west_gate` | `west_gate_detail` | West Gate Freight Gate | The gate where the provocation and construction material truck blockage occurred. | (1, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `west_fence` | `west_gate_detail` | Freight Gate Fence | The location of the fence knocked over by Reunion members. | (1, -1) | `barrier` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `west_yard` | `west_gate_detail` | Freight yard passage | An internal freight yard passage connecting the containers and the loading area. | (2, 0) | `yard` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `west_containers` | `west_gate_detail` | Between the Containers | The location where security guards and military police exchanged fire. | (2, -1) | `container_yard` | `[]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `west_loading` | `west_gate_detail` | loading area | The location of the crane that stopped lifting and the hanging rebar cage. | (3, 0) | `loading` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `west_ticket` | `west_gate_detail` | freight ticket booth | The ignited ticket booth; smoke drifting toward the Industrial Zone creates no walkable connecting edge. | (1, 1) | `booth` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `west_office` | `west_gate_detail` | freight yard manager's office | The location where the manager hid and dialed the hotline. | (2, 1) | `office` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_entrance` | `industrial_detail` | Industrial Zone maintenance entrance | Overall detail entrance to the Industrial Zone maintenance spaces. | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `maintenance_corridor` | `industrial_detail` | Inspection Corridor | Corridor traversed by the team leader and two technicians while inspecting the generator unit. | (1, 0) | `corridor` | `[]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `generator_bay_1` | `industrial_detail` | Generator Unit 1 Workstation | The location for checking the operating status of Generator Unit 1. | (2, -1) | `machinery` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `generator_bay_2` | `industrial_detail` | Generator Unit 2 Workstation | Where the Generator Unit 2 belt was shaken loose and replaced. | (2, 0) | `machinery` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `generator_bay_3` | `industrial_detail` | Generator Unit 3 workstation | Maintenance locations of the cooling pipe joint and intake valve of Generator Unit 3. | (1, 1) | `machinery` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `backup_power` | `industrial_detail` | Backup Generator Position | Where the engineering team and maintenance crew work together to restart the backup generator. | (0, 1) | `machinery` | `[]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `control_corridor` | `industrial_detail` | Control Room Outer Passage | An auxiliary passage connecting the inspection area and the control room, with no new scoring events added. | (3, 0) | `corridor` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `control_room` | `industrial_detail` | Central Control Room | The actual control space corresponding to the emergency light, normal lighting, and no-response states. | (3, 1) | `control` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `square_edge` | `square_detail` | Plaza edge | The plaza edge passed by the medical team, and also the entrance to the full plaza details. | (0, 0) | `square_edge` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_market` | `square_detail` | Morning market | The plaza market where the crowd scattered in panic at the sound of the explosion. | (1, 0) | `market` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_west_alley` | `square_detail` | West-side alley entrance of the plaza | The alley entrance on the west side where the crowd flows out of the plaza. | (0, -1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `square_east_alley` | `square_detail` | Plaza east-side alley entrance | The east-side exit where the stampede in the source text was most severe. | (2, 0) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `square_fountain` | `square_detail` | Fountain poolside | The position where a police officer was squeezed by the crowd. | (1, 1) | `fountain` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_police_booth` | `square_detail` | Plaza police booth | The duty positions of two police officers before they were scattered. | (0, 1) | `booth` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `square_radio_steps` | `square_detail` | Broadcast station steps | The spot where another police officer climbed up to maintain order, and where the on-duty broadcast also takes place. | (2, -1) | `steps` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_rail` | `square_detail` | East-side railing of the plaza | The position of the railing that was climbed over and deformed under pressure by young people. | (3, 0) | `barrier` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_arterial` | `square_detail` | Main road connection point outside the railing | The passage point outside the railing leading to the main road; the source text requires having climbed over the railing and fled toward the main road, but does not require reaching another endpoint on the city's main road. | (3, -1) | `road` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `hospital_front` | `hospital_detail` | Hospital Front Door Forecourt | The entrance for the hospital's overall details; entering details only reaches the front door, not directly the back door or departments. | (0, 0) | `forecourt` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `outpatient_front` | `hospital_detail` | Outpatient Building Parking Area | Where the security guard directs private cars to park, without occupying the emergency access lane. | (-1, 0) | `parking` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `hospital_emergency_lane` | `hospital_detail` | Emergency Approach Passage | The emergency vehicle approach area where private cars are stopped. | (0, 1) | `emergency_access` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `hospital_lobby` | `hospital_detail` | Hospital Front Entrance Hall | The auxiliary entrance hall between the front door and the in-hospital corridor. | (1, 0) | `lobby` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `hospital_corridor` | `hospital_detail` | In-Hospital Medical Corridor | The in-hospital corridor where nurses push stretcher beds, connecting the emergency room, the blood bank, and the surgical area. | (1, 1) | `corridor` | `[]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `hospital_rear` | `hospital_detail` | Outside the Hospital Back Door | The area outside the back door, reached by the medical team via the edge of the plaza; separate from the back entrance hall. | (3, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `hospital_rear_lobby` | `hospital_detail` | Hospital Back Entrance Hall | Entering through the back door leads first to the entrance hall, then via the medical corridor to the emergency room; the back door does not lead directly to the emergency room. | (2, 0) | `lobby` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `emergency_room` | `hospital_detail` | Emergency room | The interior of the emergency room where the wounded and the portable blood bank are received. | (0, 2) | `medical` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `blood_bank` | `hospital_detail` | Blood bank | The location for refrigerator checks, blood bag inspection, and transport box handling. | (1, 2) | `medical_storage` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `surgical_corridor` | `hospital_detail` | Pre-Surgery Area Passage | An auxiliary passage before entering the operating room from the medical corridor. | (2, 1) | `corridor` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `operating_room` | `hospital_detail` | Operating Room | The location illuminated by the operating lamp where the first batch of blood bags is verified upon arrival. | (2, 2) | `operating` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `anesthesia_duty_room` | `hospital_detail` | Anesthesiologist's duty room | The location where the anesthesiologist is woken up and sets out to provide support. | (3, 1) | `staff_room` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_front` | `school_detail` | School front door | The scene of the school's front door, which the school authorities have urgently locked, and also the entry point for the campus's overall details; arriving at the door does not mean entering the campus. | (0, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `school_corridor` | `school_detail` | School corridor | The corridor where the dean of studies and teachers drive students back into the classrooms. | (1, 0) | `corridor` | `[]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `school_classroom` | `school_detail` | School classroom | The spot where students in the corridor are organized to return. | (2, 0) | `classroom` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_yard` | `school_detail` | Schoolyard | The schoolyard where thirty-six students and the self-governance group gather. | (1, 1) | `playground` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_rear` | `school_detail` | Outside the school back door | The outside of the locked iron gate where the student team arrives via the back alley; talking across the fence with school_rear_inner inside the school and receiving a note does not mean the gate is opened or the students have left school. | (2, 1) | `gate` | `["school_rear_gate","outside"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `school_dormitory` | `school_detail` | School dormitory | The dormitory where the dorm warden counts heads and finds two students missing. | (0, 1) | `dormitory` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_wall` | `school_detail` | School Wall-Climbing Spot | The wall where the two missing students climbed over to the slum. | (0, 2) | `wall` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_back_lane` | `school_detail` | Approach alley outside the school back door | The student team approaches the back door via the alley from the edge of the slum. | (3, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `school_hospital_lane` | `school_detail` | School–hospital connecting alley | The connecting alley between the school gate and the hospital's back door; R2 only makes the tripwire order explicit and does not preset the completion of the alert line. | (-1, 0) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_entry` | `slum_detail` | Slum Edge Entrance | Full-details entry point for the slum, connecting to the north streets, the old water tower, and the school direction. | (0, 0) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `water_tower` | `slum_detail` | Under the old water tower | Below the same old water tower where the R1 agitator shouts and the R2 assault, defense, and seizure take place; it exists before first use. | (1, 0) | `tower_square` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `slum_north` | `slum_detail` | Slum North Alleys | The location where military police advanced inward from the north during the clearance and where resistance occurred on the north side. | (0, -1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_deep` | `slum_detail` | Slum Depths | The area into which R1 Reunion actively retreated. | (-1, 0) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_school_lane` | `slum_detail` | Slum edge near the school | The edge route along which the student team passed and missing students entered the slum. | (0, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `outpost_entry` | `outpost_detail` | Outpost Entrance | Entrance to the full outpost details. | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `command_table` | `outpost_detail` | Outpost temporary command post | Where the Doctor spreads out the map, gives orders, and holds summaries. | (1, 0) | `command` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `supply_room` | `outpost_detail` | Outpost Supplies Area | Pickup location for three sets of carried supplies. | (1, -1) | `storage` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `assembly_yard` | `outpost_detail` | Outpost grouping area | Where operators complete grouping and depart separately. | (0, 1) | `assembly` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `tower_entry` | `tower_detail` | Control tower entrance | Entrance to the control tower's overall details. | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `tower_command` | `tower_detail` | Command and meeting room | The place for issuing orders, receiving reports, comparing intelligence, and holding meetings. | (1, 0) | `command` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `tower_corridor` | `tower_detail` | Passage inside the control tower | An auxiliary passage connecting the tower door to the relay machine room. | (0, 1) | `corridor` | `["author_connector"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `tower_relay` | `tower_detail` | Communications relay room | Physical location of the damaged relay and the engineering team's repair. | (1, 1) | `communications` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_approach` | `outpost_detail` | Outpost external approach | Field approach position outside the outpost entrance; field operators cross the entrance to arrive from here, and switching the detail view must not be treated as already having arrived at the outpost. | (-1, 0) | `approach` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_north_boulevard` | `chernobog` | Northern ring avenue | A ring road inside the North Gate leading to the residential block, providing urban road context. | (0, -2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_north_wallwalk` | `chernobog` | Northern city wall patrol path | An inspection walkway behind the city gate facilities, not implying the lockdown order has been lifted. | (0, -3) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `city_north_housing` | `chernobog` | Northern residential block | A daily residential block between the North Gate and the industrial belt, with no preset resident actions. | (-1, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_northwest_housing` | `chernobog` | Northwest residential yard | A residential yard bordering the northern ring road. | (-1, -2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_northwest_square` | `chernobog` | Northwest open ground | An open ground in the heart of the block between residential and freight roads. | (-2, -1) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `city_west_supply` | `chernobog` | Western supply street | A supply street between the freight area and living area; no supplies are pre-staged for transfer. | (-2, 1) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `city_west_housing` | `chernobog` | Western workers' housing | A workers' residential block near the freight yard. | (-3, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_west_wallwalk` | `chernobog` | Western inner wall edge | An inner-wall patrol path adjacent to the West Gate. | (-3, 0) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `city_service_ring` | `chernobog` | Southwest municipal side road | A municipal side road connecting the residential block to the school perimeter. | (-2, 2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_south_housing` | `chernobog` | Southern residential block | The residential block south of the school and hospital. | (-1, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_south_road` | `chernobog` | Southern ring road | A ring road south of the hospital; characters are not required to take this route. | (0, 3) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_south_civic` | `chernobog` | Southern public service zone | A public service block adjacent to the outpost and medical area. | (1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_east_housing` | `chernobog` | Eastern residential block | The ordinary residential block east of the outpost. | (2, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_east_service` | `chernobog` | Eastern equipment road | A road connecting the area outside the control tower to the city boundary equipment strip. | (2, -1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `city_northeast_housing` | `chernobog` | Northeast residential block | A residential block near the city boundary, separate from the cloud-watching position in the outskirts. | (2, -2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_northeast_wallwalk` | `chernobog` | Northeast inner city wall edge | An inner-side passage along the northern city boundary equipment. | (1, -2) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `city_southwest_housing` | `chernobog` | Southwest residential yard | A residential yard southwest of the school; adds no search or rescue objectives. | (-2, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `city_outer_service` | `chernobog` | Northern city boundary maintenance apron | A ground area used for city boundary equipment maintenance, introducing no new Catastrophe observation evidence. | (1, -3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `north_outer_apron` | `north_gate_detail` | Inner-side inspection apron at the main gate | Inspection apron near the main gate; it does not constitute a route out of the city bypassing the main or side gates. | (0, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_secondary_booth` | `north_gate_detail` | In Front of the Spare Sentry Box | An approach space by the spare sentry box next to the side gate; no garrison personnel are preset. | (-1, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_wallwalk` | `north_gate_detail` | Checkpoint West Patrol Path | A patrol path along the outer edge of the checkpoint, ending still within the station. | (-2, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_west_lane` | `north_gate_detail` | Passage west of the sentry box | In-post passage between the sentry box and the outer patrol route. | (-2, 1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `north_staff_room` | `north_gate_detail` | Checkpoint Rest Room | A room for staff to rest; no extra personnel or events are preset. | (-2, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `north_queue_shoulder` | `north_gate_detail` | Open ground west of the queue area | Open ground at the edge of the queue where people may stay; do not inflate the number of people queuing into a scoring requirement. | (-1, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `north_east_inspection` | `north_gate_detail` | East inspection apron | Inspection apron outside the registration office and warehouse. | (1, 2) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `north_queue_turn` | `north_gate_detail` | Turning area south of the queue area | Turning space on the road in front of the gate. | (0, 3) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `north_registry_archive` | `north_gate_detail` | Registration Office Archive Room | An archive room entered through the registration desk room; no new story files can be obtained. | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `north_warehouse_yard` | `north_gate_detail` | Unloading apron outside the warehouse | External unloading apron outside the warehouse; no additional door to the warehouse interior is opened, and the original back door remains the actual entrance. | (3, 0) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `street_west_lane` | `street_detail` | Back alley behind the western shops | The back alley on the west side of Central Avenue, connecting the shops with the southern streetfront. | (-1, 1) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `street_southwest_walk` | `street_detail` | Southwest pedestrian strip of the avenue | Pedestrian space along the southern section of the avenue. | (-1, 2) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_south_road` | `street_detail` | South entrance extension road of the avenue | The road surface extending outward from the southern section; it does not automatically prove the evacuation corridor is already safe. | (0, 3) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_south_sidewalk` | `street_detail` | South entrance corner | The street corner between the two road sections at the south entrance. | (-1, 3) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_east_lane` | `street_detail` | Back alley behind the eastern shops | The street continuing eastward from the shelter alley; entering here is not the same as reaching the hospital. | (3, 0) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `street_east_courtyard` | `street_detail` | east-side enclosed yard | The yard behind the shops, separated from the interior of the clock tower. | (3, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `street_north_shop_lane` | `street_detail` | Back alley behind the shops on the northern section | The alley behind shops on the east side of the sidewalk. | (1, -1) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `street_north_extension` | `street_detail` | Northern approach road of the avenue | Approach road of the northbound sidewalk, not otherwise connected to the sealed warehouse. | (0, -2) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `street_northeast_shop` | `street_detail` | Small shop on the northern section | Interior space of street-front shops on the northern section, with no opening or closing events pre-placed. | (1, -2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `clock_upper_store` | `street_detail` | clock tower upper storage room | Upper storage space adjacent to the two windows; the storage room itself is not used as a firing window. | (3, 3) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `clock_service_landing` | `street_detail` | Side maintenance platform of the clock tower | The outer-edge maintenance platform on the upper part of the clock tower, not directly connected to the streets at ground level. | (4, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `clock_front_court` | `street_detail` | Open ground south of the front of the clock tower | The open ground outside the entrance hall of the clock tower; you cannot go directly up to the window via the stairway. | (1, 3) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `west_marshalling` | `west_gate_detail` | freight yard shunting apron | The shunting space on the freight yard entrance side. | (0, 1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `west_loading_apron` | `west_gate_detail` | loading operation apron | The work apron beside the loading area, with no pre-placed lifting restoration. | (3, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `west_warehouse_front` | `west_gate_detail` | Warehouse front yard | The approach floor of the warehouse deep inside the freight yard. | (4, 0) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `west_warehouse_bay` | `west_gate_detail` | Warehouse interior | The interior space entered from the freight warehouse front yard, with no additional obtainable supplies. | (4, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `west_crane_lane` | `west_gate_detail` | Crane Inspection Side Path | An inspection passage along the edge of the crane operating area. | (3, -1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `west_container_row` | `west_gate_detail` | North Container Row | A passage gap extending north from the container yard. | (2, -2) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `west_container_back` | `west_gate_detail` | Container Rear Passage | A rear passage connecting the container rows to the inspection side path. | (3, -2) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `west_logistics_store` | `west_gate_detail` | freight yard tool room | The tool room beside the office area, with no pre-placed obtainable tool objects. | (1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `west_office_corridor` | `west_gate_detail` | corridor behind the office area | The internal passage behind the manager's office. | (2, 2) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `west_staff_parking` | `west_gate_detail` | freight yard staff parking apron | The parking apron beside the shunting apron, with no pre-placed vehicle movement. | (0, 2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `west_weighbridge` | `west_gate_detail` | Entrance weighbridge lane | The weighbridge lane beside the freight yard entrance. | (0, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `west_road_shoulder` | `west_gate_detail` | freight yard approach roadside | The shoulder beside the entrance road where one can stay. | (-1, 0) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `industry_workshop` | `industrial_detail` | Maintenance Workshop | Routine maintenance workshop beside the maintenance entrance. | (0, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_tool_store` | `industrial_detail` | Maintenance Tool Storage | Tool storage between the workshop and the inspection corridor; does not automatically create usable tools. | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_north_gantry` | `industrial_detail` | North walkway of the generator unit | Walkway on the north side of the generator unit for maintenance use. | (2, -2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_vent_hall` | `industrial_detail` | Ventilation Equipment Room | Ventilation equipment space on the outskirts of Generator Unit 1. | (3, -2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_fuel_apron` | `industrial_detail` | Backup unit fuel approach floor | Maintenance floor outside the backup generator, with no preset resupply or successful power generation. | (-1, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_switchyard` | `industrial_detail` | Power Distribution Maintenance Ground | Power distribution maintenance space arranged around the perimeter of the backup generator unit. | (-1, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_cooling_loop` | `industrial_detail` | Outer edge of the cooling facility | Cooling maintenance corridor on the outer side of Generator Unit 3 and the backup unit. | (0, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_east_service` | `industrial_detail` | East maintenance road of the generator unit | Maintenance road on the east side of the inspection area. | (2, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_service_annex` | `industrial_detail` | Control Zone Auxiliary Machine Room | Auxiliary machine room around the control room; does not change the control room's power supply status. | (4, 0) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_control_archive` | `industrial_detail` | Control area records room | Document storage space in the control area, containing no additional key evidence. | (4, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_crew_room` | `industrial_detail` | Maintenance crew rest room | Rest space for the maintenance crew, with no preset personnel evacuation or return. | (3, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `industry_pipe_yard` | `industrial_detail` | Cooling Pipeline Yard | Maintenance ground for pipelines outside the cooling facility. | (0, 3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `industry_exhaust_base` | `industrial_detail` | Outer base floor of the heat exhaust facility | The base apron of the outer engine facility; the heat exhaust tower itself is first revealed in a later Round. | (1, 3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `square_colonnade` | `square_detail` | Plaza west-side eaves | The walking strip under the eaves of the building on the west side of the plaza. | (-1, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_market_storage` | `square_detail` | Market rear cargo shed | The approach space to the cargo shed on the north side of the market, with no additional supplies pre-stocked. | (1, -1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_broadcast_room` | `square_detail` | Broadcast station duty room | The duty room behind the steps, separate from the open-air steps. | (2, -2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `square_west_walk` | `square_detail` | Southwest walkway of the plaza | The pedestrian zone on the southwest side of the plaza. | (-1, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_south_promenade` | `square_detail` | South-side walkway of the plaza | South-side walkway of the plaza, with space reserved for walking around the fountain. | (0, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_fountain_apron` | `square_detail` | Fountain south paving | Paved ground around the fountain where one can stay. | (1, 2) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_east_market` | `square_detail` | Market southeast paving | Southeast ground between the market and the fountain, with no pre-set crowd evacuation direction. | (2, 1) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_east_steps` | `square_detail` | Plaza southeast low steps | Low steps on the inner side of the railing, with no other direct over-the-railing path opened. | (3, 1) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `square_arterial_shoulder` | `square_detail` | Main road shoulder | The road shoulder beyond the main road connection point, still outside the railing. | (4, -1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `square_goods_bay` | `square_detail` | West unloading yard | A small unloading yard on the west side of the market. | (-1, -1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_arcade` | `square_detail` | Plaza perimeter connecting corridor | The continuous covered corridor space around the plaza's perimeter. | (-2, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `square_south_entrance` | `square_detail` | Outer edge of the south side of the plaza | The approach space on the south side of the plaza, with no hidden shortcut to the hospital newly built. | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `hospital_triage` | `hospital_detail` | Emergency Triage Area | A triage space next to the emergency room entrance, does not add treatment or admission scoring targets. | (-1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_waiting` | `hospital_detail` | Emergency Waiting Area | A waiting area connected to the parking apron and triage room. | (-1, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_registration` | `hospital_detail` | Outpatient Registration Hall | An outpatient registration space inside the hospital's main entrance. | (0, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_outpatient_lobby` | `hospital_detail` | Outpatient Building Entrance Hall | The indoor entrance hall corresponding to the outpatient building forecourt. | (-1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_pharmacy` | `hospital_detail` | Outpatient Pharmacy | The outpatient pharmacy space; does not automatically add available drug stock. | (-2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_ward_corridor` | `hospital_detail` | Inpatient Ward Corridor | An inpatient corridor south of the blood bank and surgical area. | (1, 3) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `hospital_ward` | `hospital_detail` | Inpatient Ward | An inpatient ward space, no additional patients are pre-placed. | (0, 3) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_recovery` | `hospital_detail` | Post-Operative Observation Room | A post-operative observation space next to the operating room, does not indicate that surgery has been completed. | (2, 3) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_sterile_room` | `hospital_detail` | Instrument Disinfection Room | An instrument processing space within the surgical area. | (3, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_staff_wash` | `hospital_detail` | Medical Staff Cleaning Room | A medical staff cleaning space connected to the surgical area and observation room. | (3, 3) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_logistics_room` | `hospital_detail` | Logistics Receiving Room | The routine logistics receiving space beside the hospital's back door; reaching the emergency room still requires actual indoor movement. | (4, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `hospital_service_yard` | `hospital_detail` | Hospital Logistics Yard | A logistics ground area outside the back door, not the emergency room or operating room. | (4, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_classroom_east` | `school_detail` | East classroom | A teaching room adjacent to the existing classroom, with no additional students pre-placed. | (3, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_staff_room` | `school_detail` | Faculty Office | Office space inside the school building. | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_headmaster_room` | `school_detail` | School affairs office | An on-campus school affairs room; it adds no completed liaison actions. | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_library` | `school_detail` | On-campus library | The library on the east side of the teaching building; no new story files or clues have been added. | (3, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_garden` | `school_detail` | Flower bed walkway on the south side of the schoolyard | An on-campus walkway between the schoolyard and the dormitory's outer wall. | (0, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_canteen` | `school_detail` | Student cafeteria | The on-campus cafeteria beside the dormitory, with no new door leading off campus. | (-1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `school_dorm_annex` | `school_detail` | Dormitory annex corridor | An internal passage on the west side of the dormitory, not bypassing the front door into the school. | (-1, 1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `school_playing_field` | `school_detail` | Southeast paved ground of the schoolyard | The paved ground extending southeast from the schoolyard; it does not increase the number of people gathering. | (2, 2) | `school` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_bike_stand` | `school_detail` | Bike shed outside the front door | A parking area outside the school front door, not directly connected to the school grounds. | (-1, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_front_facade` | `school_detail` | Roadside strip outside the front gate | The roadside space outside the school's front gate; it does not additionally provide an entrance through the fence. | (0, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `school_rear_inner` | `school_detail` | Inside the school back door | The spot where self-governance group members approach the locked iron gate to talk and pass notes; the student team outside the gate is at a separate school_rear, and characters must not treat passing paper through the fence as movement through the gate. | (1, 2) | `gate` | `["school_rear_gate","inside"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `slum_west_court` | `slum_detail` | Western residential yard | Adjacent residential yards deep in the slum, without newly adding groups joining the conflict. | (-2, 0) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_north_stairs` | `slum_detail` | Northside Sloped Steps | The sloped steps between the north-side alleys and the lower yard grounds. | (-1, -1) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_north_tenement` | `slum_detail` | Northern old residence | Old residential space behind the northern streets and alleys. | (0, -2) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_north_passage` | `slum_detail` | Northern Residential Back Alley | The back alley between the old residences and the water tower perimeter. | (1, -2) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_pump_court` | `slum_detail` | Pump apron, north side of the water tower | The ground of the pump house on the north side of the water tower; does not add water supply fault events. | (1, -1) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_west_bend` | `slum_detail` | Winding alley, western side | A winding alley connecting to the western residential yard. | (-2, 1) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_south_court` | `slum_detail` | Residential yard toward the school | The residential yard in the direction of the school; does not constitute an entrance into the school itself. | (-1, 1) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_water_shadow` | `slum_detail` | Narrow alley east of the water tower | A narrow passable alley on the east side outside the water tower; does not lead into the cellar interior. | (2, -1) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_roof_access` | `slum_detail` | Northern high ground route | Approach route between the northern elevated platforms, not the sniper rooftops of the two dilapidated buildings. | (2, -2) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_rubble_yard` | `slum_detail` | Old demolition open ground, western side | A long-idle demolition site; does not pre-place destruction results from this round of attack. | (-3, 1) | `ruins` | `["environment"]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `slum_tenement_hall` | `slum_detail` | Entrance hall of the southwestern residence | The shared entrance hall of the southwestern residence; does not add to the mandatory list for house-to-house searches. | (-2, 2) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `outpost_medical` | `outpost_detail` | Outpost Medical Preparation Room | Medical preparation space inside the outpost, no extra medical outcomes preset. | (-1, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_workbench` | `outpost_detail` | Engineering Preparation Shelter | Sheltered space where the engineering team can prepare. | (1, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `outpost_dispatch` | `outpost_detail` | Mission Coordination Room | Coordination room adjacent to the temporary command platform. | (2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_comms` | `outpost_detail` | Outpost communications room | Communications space within the outpost, which does not imply any report has been sent. | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_garage` | `outpost_detail` | Outpost Vehicle Shed | Vehicle shed inside the outpost entrance, no new vehicle objects added. | (0, -1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `outpost_supply_loading` | `outpost_detail` | Supplies Loading Point | Loading position on the outskirts of the supplies area, does not automatically complete pickup. | (1, -2) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `outpost_staff_shelter` | `outpost_detail` | Personnel Rest Shelter | Temporary rest space near the grouping area. | (-1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_briefing` | `outpost_detail` | Open ground south of the grouping area | Open ground south of the grouping area where one may stay. | (0, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `outpost_archive` | `outpost_detail` | Command briefing room | The outpost's regular briefing space, with no new key intelligence objects added. | (3, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost_perimeter` | `outpost_detail` | Outpost West Outer Edge | Approach space on the outpost's outskirts, moving to the location does not count as arriving at the command platform. | (-2, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `tower_security` | `tower_detail` | Control tower guard room | Guard space beside the control tower entrance. | (-1, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `tower_service` | `tower_detail` | Control tower logistics corridor | Logistics walkway on the entrance level. | (-1, 1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `tower_power_room` | `tower_detail` | Tower power supply room | Power supply equipment space inside the tower, with no repair or switching preset as completed. | (0, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `tower_switching` | `tower_detail` | Communications wiring room | Wiring space adjacent to the relay room, with no automatic link restoration. | (1, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `tower_records` | `tower_detail` | Command archive room | Document storage space in the command area, with no future intelligence additionally injected. | (2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `tower_staff_office` | `tower_detail` | Staff workroom | Internal office space used by staff officers, with no new judgment results added. | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `tower_stairs` | `tower_detail` | Tower ascending stairway | Stairway leading from the entrance level to the upper platform. | (1, -1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `tower_landing` | `tower_detail` | Upper stairway platform | The upper landing platform inside the tower. | (0, -1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `tower_roof` | `tower_detail` | Control tower outer edge platform | Maintenance platform on the outer edge of the control tower, not used as a new observation scoring point. | (0, -2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `tower_antenna` | `tower_detail` | Antenna maintenance platform | Maintenance space near the antenna on the platform, not an indication that the relay has been repaired. | (1, -2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `gate_north__main_street` | `gate_north` | `main_street` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `main_street__central_square` | `main_street` | `central_square` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `central_square__hospital` | `central_square` | `hospital` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital__school` | `hospital` | `school` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `school__slum` | `school` | `slum` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum__main_street` | `slum` | `main_street` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `gate_west__industrial` | `gate_west` | `industrial` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `industrial__main_street` | `industrial` | `main_street` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `central_square__command_tower` | `central_square` | `command_tower` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `rhodes_outpost__command_tower` | `rhodes_outpost` | `command_tower` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `rhodes_outpost__central_square` | `rhodes_outpost` | `central_square` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital__rhodes_outpost` | `hospital` | `rhodes_outpost` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `gate_north__cloud_observation` | `gate_north` | `cloud_observation` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `cloud_observation__command_tower` | `cloud_observation` | `command_tower` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `gate_north__north_approach` | `gate_north` | `north_approach` | `detail` | Detail entry for the overall area | North Gate switches entirely to the entrance in front of the full checkpoint layout. | `["area_refinement"]` | true / true |
| `north_approach__north_checkpoint` | `north_approach` | `north_checkpoint` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_checkpoint__north_main_gate` | `north_checkpoint` | `north_main_gate` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_main_gate__north_side_gate` | `north_main_gate` | `north_side_gate` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_checkpoint__north_guard_booth` | `north_checkpoint` | `north_guard_booth` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_guard_booth__north_cover` | `north_guard_booth` | `north_cover` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_cover__north_approach` | `north_cover` | `north_approach` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_checkpoint__north_registry` | `north_checkpoint` | `north_registry` | `door` | Registration area adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_registry__north_registry_desk` | `north_registry` | `north_registry_desk` | `door` | Registration area adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_registry__north_warehouse_rear` | `north_registry` | `north_warehouse_rear` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_warehouse_rear__north_warehouse` | `north_warehouse_rear` | `north_warehouse` | `door` | Warehouse back door | The warehouse back door is initially closed; the door-prying event must be written into the door's state and this Connection opened, not merely claimed in the name. | `["requires:warehouse_door_open"]` | true / false |
| `main_street__street_south` | `main_street` | `street_south` | `detail` | Detail entry for the overall area | The main road fully switches to a complete north-south segment and roadside scene layout; the entrance is not the clock tower street corner. | `["area_refinement"]` | true / true |
| `street_south__street_mid` | `street_south` | `street_mid` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `street_mid__street_junction` | `street_mid` | `street_junction` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `street_junction__north_sidewalk` | `street_junction` | `north_sidewalk` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `street_junction__street_shopfront_west` | `street_junction` | `street_shopfront_west` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `street_junction__street_shopfront_east` | `street_junction` | `street_shopfront_east` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `street_mid__lamp_exposure` | `street_mid` | `lamp_exposure` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lamp_exposure__evac_alley` | `lamp_exposure` | `evac_alley` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lamp_exposure__clock_tower` | `lamp_exposure` | `clock_tower` | `door` | Clock tower approach and internal passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `clock_tower__clock_stairs` | `clock_tower` | `clock_stairs` | `door` | Clock tower approach and internal passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `clock_stairs__clock_window_a` | `clock_stairs` | `clock_window_a` | `stairs` | First window stairway | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `clock_stairs__clock_window_b` | `clock_stairs` | `clock_window_b` | `stairs` | Another window stairway | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `north_sidewalk__north_warehouse_rear` | `north_sidewalk` | `north_warehouse_rear` | `road` | From the sidewalk to the warehouse back door | An on-the-ground passage interface between different level-one blocks; not a detail refinement. | `[]` | true / true |
| `north_sidewalk__north_approach` | `north_sidewalk` | `north_approach` | `road` | From the avenue to the checkpoint front door | The north end of Central Avenue borders the area in front of the checkpoint. | `[]` | true / true |
| `gate_west__west_entry` | `gate_west` | `west_entry` | `detail` | Detail entry for the overall area | West Gate freight area switches entirely to the gate, freight yard, and office area layout. | `["area_refinement"]` | true / true |
| `west_entry__west_gate` | `west_entry` | `west_gate` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `west_gate__west_yard` | `west_gate` | `west_yard` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `west_yard__west_loading` | `west_yard` | `west_loading` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `west_gate__west_fence` | `west_gate` | `west_fence` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `west_yard__west_containers` | `west_yard` | `west_containers` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `west_gate__west_ticket` | `west_gate` | `west_ticket` | `door` | Freight yard office passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `west_ticket__west_office` | `west_ticket` | `west_office` | `door` | Freight yard office passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `industrial__industry_entrance` | `industrial` | `industry_entrance` | `detail` | Detail entry for the overall area | The Industrial Zone fully switches to a maintenance, power generation, and control spatial layout. | `["area_refinement"]` | true / true |
| `industry_entrance__maintenance_corridor` | `industry_entrance` | `maintenance_corridor` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `maintenance_corridor__generator_bay_1` | `maintenance_corridor` | `generator_bay_1` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `maintenance_corridor__generator_bay_2` | `maintenance_corridor` | `generator_bay_2` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `maintenance_corridor__generator_bay_3` | `maintenance_corridor` | `generator_bay_3` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `maintenance_corridor__backup_power` | `maintenance_corridor` | `backup_power` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `generator_bay_2__control_corridor` | `generator_bay_2` | `control_corridor` | `door` | Control room passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `control_corridor__control_room` | `control_corridor` | `control_room` | `door` | Control room passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `central_square__square_edge` | `central_square` | `square_edge` | `detail` | Detail entry for the overall area | The plaza as a whole shifts to market, diverging exits, and facility layout. | `["area_refinement"]` | true / true |
| `square_edge__square_market` | `square_edge` | `square_market` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `square_market__square_east_alley` | `square_market` | `square_east_alley` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `square_east_alley__square_rail` | `square_east_alley` | `square_rail` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `square_rail__square_arterial` | `square_rail` | `square_arterial` | `climb` | Climb over the railing | Climb over from the railing position to the outer side and flee toward the main road. | `[]` | true / true |
| `square_edge__square_west_alley` | `square_edge` | `square_west_alley` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `square_market__square_fountain` | `square_market` | `square_fountain` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `square_market__square_police_booth` | `square_market` | `square_police_booth` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `square_market__square_radio_steps` | `square_market` | `square_radio_steps` | `stairs` | Broadcast station steps | From the plaza market area, go up to the broadcast station steps. | `[]` | true / true |
| `square_arterial__street_south` | `square_arterial` | `street_south` | `road` | plaza outer main road connecting to Central Avenue | Field interface between the road outside the plaza railing and the southern section of the avenue. | `[]` | true / true |
| `hospital__hospital_front` | `hospital` | `hospital_front` | `detail` | Detail entry for the overall area | The hospital overall switches to a complete layout including the front door, back door, internal corridors, and all departments. | `["area_refinement"]` | true / true |
| `hospital_front__outpatient_front` | `hospital_front` | `outpatient_front` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital_front__hospital_emergency_lane` | `hospital_front` | `hospital_emergency_lane` | `road` | Emergency room approach route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital_emergency_lane__emergency_room` | `hospital_emergency_lane` | `emergency_room` | `door` | Emergency room entrance | The emergency room approach corridor passes through the entrance door before entering the emergency room. | `[]` | true / true |
| `hospital_front__hospital_lobby` | `hospital_front` | `hospital_lobby` | `door` | Hospital front door and in-hospital emergency room route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital_lobby__hospital_corridor` | `hospital_lobby` | `hospital_corridor` | `door` | Hospital front door and in-hospital emergency room route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital_corridor__emergency_room` | `hospital_corridor` | `emergency_room` | `door` | Hospital front door and in-hospital emergency room route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital_rear__hospital_rear_lobby` | `hospital_rear` | `hospital_rear_lobby` | `door` | Hospital back door and entrance hall route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital_rear_lobby__hospital_corridor` | `hospital_rear_lobby` | `hospital_corridor` | `door` | Hospital back door and entrance hall route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital_corridor__blood_bank` | `hospital_corridor` | `blood_bank` | `door` | Blood bank door | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `hospital_corridor__surgical_corridor` | `hospital_corridor` | `surgical_corridor` | `door` | Operating area corridor | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `surgical_corridor__operating_room` | `surgical_corridor` | `operating_room` | `door` | Operating area corridor | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `surgical_corridor__anesthesia_duty_room` | `surgical_corridor` | `anesthesia_duty_room` | `door` | On-duty support passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `square_edge__hospital_rear` | `square_edge` | `hospital_rear` | `road` | Plaza edge to hospital back door | Input indicates the medical team crosses the plaza's edge to reach the back door; this is an actual passage route, not a scene-detail link. | `[]` | true / true |
| `school__school_front` | `school` | `school_front` | `detail` | Detail entry for the overall area | The school switches entirely to the full campus and the approach outside the gate; the entrance remains at the front door. | `["area_refinement"]` | true / true |
| `school_front__school_corridor` | `school_front` | `school_corridor` | `door` | Campus internal passage | Passage from the front door to the school interior; during emergency lockdown events, the enterable of this Connection must be changed to false. | `["school_front_gate"]` | true / true |
| `school_corridor__school_classroom` | `school_corridor` | `school_classroom` | `door` | Campus internal passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `school_corridor__school_yard` | `school_corridor` | `school_yard` | `road` | Schoolyard to inside the back door | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `school_yard__school_rear` | `school_yard` | `school_rear_inner` | `road` | Schoolyard to inside the back door | In-school passage from the schoolyard to the inner side of the school back door; its endpoint remains within the campus and does not pass through the locked iron gate. | `[]` | true / true |
| `school_front__school_dormitory` | `school_front` | `school_dormitory` | `road` | Dormitory to wall side | Passage from the front door to the school interior; during emergency lockdown events, the enterable of this Connection must be changed to false. | `["school_front_gate"]` | true / true |
| `school_dormitory__school_wall` | `school_dormitory` | `school_wall` | `road` | Dormitory to wall side | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `school_back_lane__school_rear` | `school_back_lane` | `school_rear` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `school_front__school_hospital_lane` | `school_front` | `school_hospital_lane` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `school_hospital_lane__hospital_rear` | `school_hospital_lane` | `hospital_rear` | `road` | Alley connecting the school gate to the hospital back door | Passage between the two protected targets explicitly indicated by Input. | `[]` | true / true |
| `slum__slum_entry` | `slum` | `slum_entry` | `detail` | Detail entry for the overall area | The slum switches entirely to the water tower, North Street, school edge, and the subsequently revealed southern layout. | `["area_refinement"]` | true / true |
| `slum_entry__water_tower` | `slum_entry` | `water_tower` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_entry__slum_north` | `slum_entry` | `slum_north` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_entry__slum_deep` | `slum_entry` | `slum_deep` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_entry__slum_school_lane` | `slum_entry` | `slum_school_lane` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_school_lane__school_back_lane` | `slum_school_lane` | `school_back_lane` | `road` | slum edge to the school back door | Field approach route for the student team to reach the back door. | `[]` | true / true |
| `school_wall__slum_school_lane` | `school_wall` | `slum_school_lane` | `climb` | Wall-climbing route | Input explicitly states that two students climbed over the wall into the slum; the school gate lockdown must not be interpreted as this route not existing. | `[]` | true / true |
| `rhodes_outpost__outpost_entry` | `rhodes_outpost` | `outpost_entry` | `detail` | Detail entry for the overall area | The outpost switches entirely to the command, grouping, and supplies layout. | `["area_refinement"]` | true / true |
| `outpost_entry__command_table` | `outpost_entry` | `command_table` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `outpost_entry__supply_room` | `outpost_entry` | `supply_room` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `outpost_entry__assembly_yard` | `outpost_entry` | `assembly_yard` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `command_tower__tower_entry` | `command_tower` | `tower_entry` | `detail` | Detail entry for the overall area | Control tower switches entirely to the command space and communications maintenance space. | `["area_refinement"]` | true / true |
| `tower_entry__tower_command` | `tower_entry` | `tower_command` | `door` | Control room entrance hall | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `tower_entry__tower_corridor` | `tower_entry` | `tower_corridor` | `door` | Relay machine room approach route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `tower_corridor__tower_relay` | `tower_corridor` | `tower_relay` | `door` | Relay machine room approach route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `outpost_approach__outpost_entry` | `outpost_approach` | `outpost_entry` | `road` | From outside the outpost to the entrance | The short route from outside the outpost to the entrance, not a detail scaling relation. | `[]` | true / true |
| `city_north_boulevard__gate_north` | `gate_north` | `city_north_boulevard` | `road` | Northern ring road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_north_wallwalk__city_north_boulevard` | `city_north_boulevard` | `city_north_wallwalk` | `road` | Northern city wall patrol path connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_north_housing__gate_north` | `gate_north` | `city_north_housing` | `road` | Northern residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_north_housing__industrial` | `industrial` | `city_north_housing` | `road` | Northern residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_north_housing__city_north_boulevard` | `city_north_boulevard` | `city_north_housing` | `road` | Northern residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northwest_housing__city_north_housing` | `city_north_housing` | `city_northwest_housing` | `road` | Northwest residential yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northwest_housing__city_north_wallwalk` | `city_north_wallwalk` | `city_northwest_housing` | `road` | Northwest residential yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northwest_square__city_north_housing` | `city_north_housing` | `city_northwest_square` | `road` | Northwest street-center open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northwest_square__city_northwest_housing` | `city_northwest_housing` | `city_northwest_square` | `road` | Northwest street-center open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northwest_square__gate_west` | `gate_west` | `city_northwest_square` | `road` | Northwest street-center open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_west_supply__gate_west` | `gate_west` | `city_west_supply` | `road` | Western supply street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_west_supply__industrial` | `industrial` | `city_west_supply` | `road` | Western supply street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_west_supply__slum` | `slum` | `city_west_supply` | `road` | Western supply street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_west_housing__gate_west` | `gate_west` | `city_west_housing` | `road` | Western worker housing connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_west_housing__city_west_supply` | `city_west_supply` | `city_west_housing` | `road` | Western worker housing connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_west_wallwalk__gate_west` | `gate_west` | `city_west_wallwalk` | `road` | Western city wall inner edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_west_wallwalk__city_west_housing` | `city_west_housing` | `city_west_wallwalk` | `road` | Western city wall inner edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_west_wallwalk__city_northwest_square` | `city_northwest_square` | `city_west_wallwalk` | `road` | Western city wall inner edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_service_ring__city_west_supply` | `city_west_supply` | `city_service_ring` | `road` | Southwest municipal side street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_service_ring__slum` | `slum` | `city_service_ring` | `road` | Southwest municipal side street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_service_ring__school` | `school` | `city_service_ring` | `road` | Southwest municipal side street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_south_housing__school` | `school` | `city_south_housing` | `road` | Southern residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_south_housing__hospital` | `hospital` | `city_south_housing` | `road` | Southern residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_south_road__hospital` | `hospital` | `city_south_road` | `road` | Southern ring road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_south_road__city_south_housing` | `city_south_housing` | `city_south_road` | `road` | Southern ring road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_south_civic__hospital` | `hospital` | `city_south_civic` | `road` | Southern public service area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_south_civic__rhodes_outpost` | `rhodes_outpost` | `city_south_civic` | `road` | Southern public service area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_south_civic__city_south_road` | `city_south_road` | `city_south_civic` | `road` | Southern public service area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_east_housing__rhodes_outpost` | `rhodes_outpost` | `city_east_housing` | `road` | Eastern residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_east_housing__city_south_civic` | `city_south_civic` | `city_east_housing` | `road` | Eastern residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_east_service__command_tower` | `command_tower` | `city_east_service` | `road` | Eastern equipment road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_east_service__cloud_observation` | `cloud_observation` | `city_east_service` | `road` | Eastern equipment road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northeast_housing__cloud_observation` | `cloud_observation` | `city_northeast_housing` | `road` | Northeast residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northeast_housing__city_east_service` | `city_east_service` | `city_northeast_housing` | `road` | Northeast residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northeast_wallwalk__city_north_boulevard` | `city_north_boulevard` | `city_northeast_wallwalk` | `road` | Northeast city wall inner edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northeast_wallwalk__cloud_observation` | `cloud_observation` | `city_northeast_wallwalk` | `road` | Northeast city wall inner edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_northeast_wallwalk__city_northeast_housing` | `city_northeast_housing` | `city_northeast_wallwalk` | `road` | Northeast city wall inner edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_southwest_housing__city_service_ring` | `city_service_ring` | `city_southwest_housing` | `road` | Southwest residential courtyard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_southwest_housing__school` | `school` | `city_southwest_housing` | `road` | Southwest residential courtyard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_southwest_housing__city_south_housing` | `city_south_housing` | `city_southwest_housing` | `road` | Southwest residential courtyard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_outer_service__city_north_wallwalk` | `city_north_wallwalk` | `city_outer_service` | `road` | Northern city boundary maintenance apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_outer_service__city_northeast_wallwalk` | `city_northeast_wallwalk` | `city_outer_service` | `road` | Northern city boundary maintenance apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_outer_apron__north_main_gate` | `north_main_gate` | `north_outer_apron` | `road` | Main gate inner inspection apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_secondary_booth__north_side_gate` | `north_side_gate` | `north_secondary_booth` | `road` | Connection in front of the spare sentry box | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_secondary_booth__north_outer_apron` | `north_outer_apron` | `north_secondary_booth` | `road` | Connection in front of the spare sentry box | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_wallwalk__north_side_gate` | `north_side_gate` | `north_wallwalk` | `road` | Patrol path west of the checkpoint connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_wallwalk__north_secondary_booth` | `north_secondary_booth` | `north_wallwalk` | `road` | Patrol path west of the checkpoint connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_west_lane__north_guard_booth` | `north_guard_booth` | `north_west_lane` | `road` | Passage west of the sentry box connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_west_lane__north_wallwalk` | `north_wallwalk` | `north_west_lane` | `road` | Passage west of the sentry box connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_staff_room__north_west_lane` | `north_west_lane` | `north_staff_room` | `door` | Checkpoint lounge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_staff_room__north_cover` | `north_cover` | `north_staff_room` | `door` | Checkpoint lounge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_queue_shoulder__north_cover` | `north_cover` | `north_queue_shoulder` | `road` | Open ground west of the formation area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_queue_shoulder__north_approach` | `north_approach` | `north_queue_shoulder` | `road` | Open ground west of the formation area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_east_inspection__north_approach` | `north_approach` | `north_east_inspection` | `road` | East-side checkpoint apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_east_inspection__north_registry` | `north_registry` | `north_east_inspection` | `road` | East-side checkpoint apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_east_inspection__north_warehouse_rear` | `north_warehouse_rear` | `north_east_inspection` | `road` | East-side checkpoint apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_queue_turn__north_approach` | `north_approach` | `north_queue_turn` | `road` | Turn south of the formation area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_queue_turn__north_queue_shoulder` | `north_queue_shoulder` | `north_queue_turn` | `road` | Turn south of the formation area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_queue_turn__north_east_inspection` | `north_east_inspection` | `north_queue_turn` | `road` | Turn south of the formation area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_registry_archive__north_registry_desk` | `north_registry_desk` | `north_registry_archive` | `door` | Registration office archive room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `north_warehouse_yard__north_warehouse_rear` | `north_warehouse_rear` | `north_warehouse_yard` | `road` | Warehouse exterior loading apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_west_lane__street_shopfront_west` | `street_shopfront_west` | `street_west_lane` | `door` | Back alley behind the western shops connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_west_lane__street_mid` | `street_mid` | `street_west_lane` | `road` | Back alley behind the western shops connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_southwest_walk__street_west_lane` | `street_west_lane` | `street_southwest_walk` | `road` | Southwest sidewalk of the avenue connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_southwest_walk__street_south` | `street_south` | `street_southwest_walk` | `road` | Southwest sidewalk of the avenue connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_south_road__street_south` | `street_south` | `street_south_road` | `road` | South end of the avenue extension connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_south_sidewalk__street_southwest_walk` | `street_southwest_walk` | `street_south_sidewalk` | `road` | Street corner at the south end connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_south_sidewalk__street_south_road` | `street_south_road` | `street_south_sidewalk` | `road` | Street corner at the south end connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_east_lane__evac_alley` | `evac_alley` | `street_east_lane` | `road` | Connected via the back alley behind the east-side shops | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_east_courtyard__evac_alley` | `evac_alley` | `street_east_courtyard` | `road` | Connected to the enclosed yard on the east side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_east_courtyard__street_east_lane` | `street_east_lane` | `street_east_courtyard` | `road` | Connected to the enclosed yard on the east side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_north_shop_lane__north_sidewalk` | `north_sidewalk` | `street_north_shop_lane` | `road` | Connected via the back alley behind the shops on the northern section | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_north_shop_lane__street_shopfront_east` | `street_shopfront_east` | `street_north_shop_lane` | `door` | Connected via the back alley behind the shops on the northern section | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_north_extension__north_sidewalk` | `north_sidewalk` | `street_north_extension` | `road` | Connected to the approach road on the northern section of the avenue | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_northeast_shop__street_north_shop_lane` | `street_north_shop_lane` | `street_northeast_shop` | `door` | Small shop on the northern section | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `street_northeast_shop__street_north_extension` | `street_north_extension` | `street_northeast_shop` | `door` | Small shop on the northern section | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `clock_upper_store__clock_window_a` | `clock_window_a` | `clock_upper_store` | `door` | Clock tower upper storage room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `clock_upper_store__clock_window_b` | `clock_window_b` | `clock_upper_store` | `door` | Clock tower upper storage room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `clock_service_landing__clock_window_b` | `clock_window_b` | `clock_service_landing` | `door` | Clock tower side maintenance platform connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `clock_service_landing__clock_upper_store` | `clock_upper_store` | `clock_service_landing` | `road` | Clock tower side maintenance platform connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `clock_front_court__clock_tower` | `clock_tower` | `clock_front_court` | `road` | Open ground south of the clock tower connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `clock_front_court__street_south_road` | `street_south_road` | `clock_front_court` | `road` | Open ground south of the clock tower connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_marshalling__west_entry` | `west_entry` | `west_marshalling` | `road` | Freight yard shunting apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_marshalling__west_ticket` | `west_ticket` | `west_marshalling` | `road` | Freight yard shunting apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_loading_apron__west_loading` | `west_loading` | `west_loading_apron` | `road` | Loading apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_loading_apron__west_office` | `west_office` | `west_loading_apron` | `road` | Loading apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_warehouse_front__west_loading` | `west_loading` | `west_warehouse_front` | `road` | Freight warehouse front yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_warehouse_front__west_loading_apron` | `west_loading_apron` | `west_warehouse_front` | `road` | Freight warehouse front yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_warehouse_bay__west_warehouse_front` | `west_warehouse_front` | `west_warehouse_bay` | `door` | Freight warehouse interior connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_crane_lane__west_loading` | `west_loading` | `west_crane_lane` | `road` | Crane maintenance side path connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_crane_lane__west_containers` | `west_containers` | `west_crane_lane` | `road` | Crane maintenance side path connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_crane_lane__west_warehouse_bay` | `west_warehouse_bay` | `west_crane_lane` | `door` | Crane maintenance side path connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_container_row__west_containers` | `west_containers` | `west_container_row` | `road` | North-side container row connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_container_back__west_container_row` | `west_container_row` | `west_container_back` | `road` | Rear passage of the container connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_container_back__west_crane_lane` | `west_crane_lane` | `west_container_back` | `road` | Rear passage of the container connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_logistics_store__west_ticket` | `west_ticket` | `west_logistics_store` | `door` | Freight yard tool room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_logistics_store__west_office` | `west_office` | `west_logistics_store` | `door` | Freight yard tool room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_office_corridor__west_office` | `west_office` | `west_office_corridor` | `door` | Office area back corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_office_corridor__west_logistics_store` | `west_logistics_store` | `west_office_corridor` | `road` | Office area back corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_staff_parking__west_marshalling` | `west_marshalling` | `west_staff_parking` | `road` | Freight yard staff parking apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_staff_parking__west_logistics_store` | `west_logistics_store` | `west_staff_parking` | `door` | Freight yard staff parking apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_weighbridge__west_entry` | `west_entry` | `west_weighbridge` | `road` | Entrance weighbridge lane connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_weighbridge__west_fence` | `west_fence` | `west_weighbridge` | `road` | Entrance weighbridge lane connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_road_shoulder__west_entry` | `west_entry` | `west_road_shoulder` | `road` | Freight yard roadside approach connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `west_road_shoulder__west_weighbridge` | `west_weighbridge` | `west_road_shoulder` | `road` | Freight yard roadside approach connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_workshop__industry_entrance` | `industry_entrance` | `industry_workshop` | `door` | Repair workshop connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_tool_store__industry_workshop` | `industry_workshop` | `industry_tool_store` | `door` | Maintenance tool storage connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_tool_store__maintenance_corridor` | `maintenance_corridor` | `industry_tool_store` | `door` | Maintenance tool storage connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_north_gantry__generator_bay_1` | `generator_bay_1` | `industry_north_gantry` | `road` | Generator unit north-side walkway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_north_gantry__industry_tool_store` | `industry_tool_store` | `industry_north_gantry` | `road` | Generator unit north-side walkway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_vent_hall__industry_north_gantry` | `industry_north_gantry` | `industry_vent_hall` | `road` | Ventilation equipment room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_vent_hall__generator_bay_1` | `generator_bay_1` | `industry_vent_hall` | `road` | Ventilation equipment room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_fuel_apron__industry_entrance` | `industry_entrance` | `industry_fuel_apron` | `road` | Backup generator fuel access apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_fuel_apron__backup_power` | `backup_power` | `industry_fuel_apron` | `road` | Backup generator fuel access apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_switchyard__industry_fuel_apron` | `industry_fuel_apron` | `industry_switchyard` | `road` | Power distribution maintenance apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_switchyard__backup_power` | `backup_power` | `industry_switchyard` | `road` | Power distribution maintenance apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_cooling_loop__backup_power` | `backup_power` | `industry_cooling_loop` | `road` | Cooling facility outer edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_cooling_loop__generator_bay_3` | `generator_bay_3` | `industry_cooling_loop` | `road` | Cooling facility outer edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_cooling_loop__industry_switchyard` | `industry_switchyard` | `industry_cooling_loop` | `road` | Cooling facility outer edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_east_service__generator_bay_2` | `generator_bay_2` | `industry_east_service` | `road` | Generator unit east-side maintenance path connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_east_service__generator_bay_3` | `generator_bay_3` | `industry_east_service` | `road` | Generator unit east-side maintenance path connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_east_service__control_room` | `control_room` | `industry_east_service` | `road` | Generator unit east-side maintenance path connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_service_annex__control_corridor` | `control_corridor` | `industry_service_annex` | `door` | Control zone auxiliary machine room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_service_annex__control_room` | `control_room` | `industry_service_annex` | `door` | Control zone auxiliary machine room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_control_archive__control_room` | `control_room` | `industry_control_archive` | `door` | Control zone records room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_control_archive__industry_service_annex` | `industry_service_annex` | `industry_control_archive` | `door` | Control zone records room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_crew_room__control_room` | `control_room` | `industry_crew_room` | `door` | Maintenance crew break room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_pipe_yard__industry_cooling_loop` | `industry_cooling_loop` | `industry_pipe_yard` | `road` | Cooling pipeline yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `industry_exhaust_base__industry_pipe_yard` | `industry_pipe_yard` | `industry_exhaust_base` | `road` | Heat exhaust facility perimeter ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_colonnade__square_edge` | `square_edge` | `square_colonnade` | `road` | western plaza eave corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_colonnade__square_west_alley` | `square_west_alley` | `square_colonnade` | `road` | western plaza eave corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_market_storage__square_market` | `square_market` | `square_market_storage` | `door` | Connected via the cargo shed behind the market | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_market_storage__square_west_alley` | `square_west_alley` | `square_market_storage` | `road` | Connected via the cargo shed behind the market | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_broadcast_room__square_radio_steps` | `square_radio_steps` | `square_broadcast_room` | `door` | broadcast station duty room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_broadcast_room__square_market_storage` | `square_market_storage` | `square_broadcast_room` | `door` | broadcast station duty room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_west_walk__square_colonnade` | `square_colonnade` | `square_west_walk` | `road` | Connected via the walkway on the plaza's southwest side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_west_walk__square_edge` | `square_edge` | `square_west_walk` | `road` | Connected via the walkway on the plaza's southwest side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_west_walk__square_police_booth` | `square_police_booth` | `square_west_walk` | `road` | Connected via the walkway on the plaza's southwest side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_south_promenade__square_police_booth` | `square_police_booth` | `square_south_promenade` | `road` | Connected via the walkway on the plaza's south side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_south_promenade__square_fountain` | `square_fountain` | `square_south_promenade` | `road` | Connected via the walkway on the plaza's south side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_fountain_apron__square_fountain` | `square_fountain` | `square_fountain_apron` | `road` | Connected via the paved ground south of the fountain | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_fountain_apron__square_south_promenade` | `square_south_promenade` | `square_fountain_apron` | `road` | Connected via the paved ground south of the fountain | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_east_market__square_fountain` | `square_fountain` | `square_east_market` | `road` | southeast market paving connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_east_market__square_east_alley` | `square_east_alley` | `square_east_market` | `road` | southeast market paving connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_east_market__square_fountain_apron` | `square_fountain_apron` | `square_east_market` | `road` | southeast market paving connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_east_steps__square_east_market` | `square_east_market` | `square_east_steps` | `road` | Connected via the low steps at the plaza's southeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_east_steps__square_rail` | `square_rail` | `square_east_steps` | `road` | Connected via the low steps at the plaza's southeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_arterial_shoulder__square_arterial` | `square_arterial` | `square_arterial_shoulder` | `road` | main road shoulder connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_goods_bay__square_west_alley` | `square_west_alley` | `square_goods_bay` | `road` | Connected via the small unloading yard on the west side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_goods_bay__square_colonnade` | `square_colonnade` | `square_goods_bay` | `road` | Connected via the small unloading yard on the west side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_arcade__square_goods_bay` | `square_goods_bay` | `square_arcade` | `road` | plaza outer connecting corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_arcade__square_colonnade` | `square_colonnade` | `square_arcade` | `road` | plaza outer connecting corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_south_entrance__square_west_walk` | `square_west_walk` | `square_south_entrance` | `road` | Connected to the outer edge on the plaza's south side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `square_south_entrance__square_south_promenade` | `square_south_promenade` | `square_south_entrance` | `road` | Connected to the outer edge on the plaza's south side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_triage__emergency_room` | `emergency_room` | `hospital_triage` | `door` | Emergency triage area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_triage__hospital_emergency_lane` | `hospital_emergency_lane` | `hospital_triage` | `door` | Emergency triage area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_waiting__hospital_triage` | `hospital_triage` | `hospital_waiting` | `door` | Emergency waiting area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_waiting__outpatient_front` | `outpatient_front` | `hospital_waiting` | `door` | Emergency waiting area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_registration__hospital_front` | `hospital_front` | `hospital_registration` | `door` | Outpatient registration entrance hall connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_outpatient_lobby__outpatient_front` | `outpatient_front` | `hospital_outpatient_lobby` | `door` | Outpatient building entrance hall connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_outpatient_lobby__hospital_registration` | `hospital_registration` | `hospital_outpatient_lobby` | `door` | Outpatient building entrance hall connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_pharmacy__hospital_outpatient_lobby` | `hospital_outpatient_lobby` | `hospital_pharmacy` | `door` | Outpatient pharmacy connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_pharmacy__outpatient_front` | `outpatient_front` | `hospital_pharmacy` | `door` | Outpatient pharmacy connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_ward_corridor__blood_bank` | `blood_bank` | `hospital_ward_corridor` | `door` | Inpatient ward corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_ward_corridor__operating_room` | `operating_room` | `hospital_ward_corridor` | `door` | Inpatient ward corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_ward__hospital_ward_corridor` | `hospital_ward_corridor` | `hospital_ward` | `door` | Inpatient ward corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_ward__emergency_room` | `emergency_room` | `hospital_ward` | `door` | Inpatient ward corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_recovery__hospital_ward_corridor` | `hospital_ward_corridor` | `hospital_recovery` | `door` | Post-operative observation room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_recovery__operating_room` | `operating_room` | `hospital_recovery` | `door` | Post-operative observation room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_sterile_room__operating_room` | `operating_room` | `hospital_sterile_room` | `door` | Instrument disinfection room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_sterile_room__anesthesia_duty_room` | `anesthesia_duty_room` | `hospital_sterile_room` | `door` | Instrument disinfection room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_staff_wash__hospital_sterile_room` | `hospital_sterile_room` | `hospital_staff_wash` | `door` | Medical staff cleaning room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_staff_wash__hospital_recovery` | `hospital_recovery` | `hospital_staff_wash` | `door` | Medical staff cleaning room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_logistics_room__hospital_rear` | `hospital_rear` | `hospital_logistics_room` | `door` | Logistics receiving room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_logistics_room__anesthesia_duty_room` | `anesthesia_duty_room` | `hospital_logistics_room` | `door` | Logistics receiving room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_service_yard__hospital_rear` | `hospital_rear` | `hospital_service_yard` | `road` | Hospital logistics outer yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `hospital_service_yard__hospital_logistics_room` | `hospital_logistics_room` | `hospital_service_yard` | `door` | Hospital logistics outer yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_classroom_east__school_classroom` | `school_classroom` | `school_classroom_east` | `door` | East-side classroom connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_staff_room__school_classroom` | `school_classroom` | `school_staff_room` | `door` | Connection to the faculty office | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_staff_room__school_corridor` | `school_corridor` | `school_staff_room` | `door` | Connection to the faculty office | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_headmaster_room__school_corridor` | `school_corridor` | `school_headmaster_room` | `door` | Connection to the school affairs office | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_headmaster_room__school_staff_room` | `school_staff_room` | `school_headmaster_room` | `door` | Connection to the school affairs office | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_library__school_staff_room` | `school_staff_room` | `school_library` | `door` | Connection to the school library | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_library__school_classroom_east` | `school_classroom_east` | `school_library` | `door` | Connection to the school library | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_garden__school_wall` | `school_wall` | `school_garden` | `road` | Connection to the flowerbed path on the south side of the schoolyard | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_canteen__school_dormitory` | `school_dormitory` | `school_canteen` | `door` | Student cafeteria connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_canteen__school_wall` | `school_wall` | `school_canteen` | `door` | Student cafeteria connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_dorm_annex__school_dormitory` | `school_dormitory` | `school_dorm_annex` | `door` | Dormitory annex corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_dorm_annex__school_canteen` | `school_canteen` | `school_dorm_annex` | `door` | Dormitory annex corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_bike_stand__school_hospital_lane` | `school_hospital_lane` | `school_bike_stand` | `road` | Vehicle shed outside the front door connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_front_facade__school_front` | `school_front` | `school_front_facade` | `road` | Connection to the street-side area outside the front door | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_front_facade__school_bike_stand` | `school_bike_stand` | `school_front_facade` | `road` | Connection to the street-side area outside the front door | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_west_court__slum_deep` | `slum_deep` | `slum_west_court` | `road` | western residential yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_north_stairs__slum_north` | `slum_north` | `slum_north_stairs` | `road` | Connection to the northern slope steps | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_north_stairs__slum_deep` | `slum_deep` | `slum_north_stairs` | `road` | Connection to the northern slope steps | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_north_stairs__slum_west_court` | `slum_west_court` | `slum_north_stairs` | `road` | Connection to the northern slope steps | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_north_tenement__slum_north` | `slum_north` | `slum_north_tenement` | `door` | northern old residential connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_north_tenement__slum_north_stairs` | `slum_north_stairs` | `slum_north_tenement` | `door` | northern old residential connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_north_passage__slum_north_tenement` | `slum_north_tenement` | `slum_north_passage` | `road` | Connection to the back alley of northern residences | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_north_passage__slum_north` | `slum_north` | `slum_north_passage` | `road` | Connection to the back alley of northern residences | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_pump_court__slum_north` | `slum_north` | `slum_pump_court` | `road` | connection to the pump apron north of the water tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_pump_court__water_tower` | `water_tower` | `slum_pump_court` | `road` | connection to the pump apron north of the water tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_pump_court__slum_north_passage` | `slum_north_passage` | `slum_pump_court` | `road` | connection to the pump apron north of the water tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_west_bend__slum_west_court` | `slum_west_court` | `slum_west_bend` | `road` | western winding alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_west_bend__slum_deep` | `slum_deep` | `slum_west_bend` | `road` | western winding alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_south_court__slum_deep` | `slum_deep` | `slum_south_court` | `road` | school-direction residential yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_south_court__slum_school_lane` | `slum_school_lane` | `slum_south_court` | `road` | school-direction residential yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_south_court__slum_west_bend` | `slum_west_bend` | `slum_south_court` | `road` | school-direction residential yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_water_shadow__water_tower` | `water_tower` | `slum_water_shadow` | `road` | narrow alley connection east of the water tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_water_shadow__slum_pump_court` | `slum_pump_court` | `slum_water_shadow` | `road` | narrow alley connection east of the water tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_roof_access__slum_water_shadow` | `slum_water_shadow` | `slum_roof_access` | `stairs` | northern terrace passage connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_roof_access__slum_north_passage` | `slum_north_passage` | `slum_roof_access` | `stairs` | northern terrace passage connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_rubble_yard__slum_west_court` | `slum_west_court` | `slum_rubble_yard` | `road` | western old demolition open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_rubble_yard__slum_west_bend` | `slum_west_bend` | `slum_rubble_yard` | `road` | western old demolition open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_tenement_hall__slum_west_bend` | `slum_west_bend` | `slum_tenement_hall` | `door` | southwest residential entrance hall connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_tenement_hall__slum_south_court` | `slum_south_court` | `slum_tenement_hall` | `door` | southwest residential entrance hall connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_medical__outpost_entry` | `outpost_entry` | `outpost_medical` | `door` | Outpost medical preparation room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_medical__assembly_yard` | `assembly_yard` | `outpost_medical` | `door` | Outpost medical preparation room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_workbench__command_table` | `command_table` | `outpost_workbench` | `road` | Engineering preparation shed connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_workbench__assembly_yard` | `assembly_yard` | `outpost_workbench` | `road` | Engineering preparation shed connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_dispatch__command_table` | `command_table` | `outpost_dispatch` | `door` | Mission coordination room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_dispatch__outpost_workbench` | `outpost_workbench` | `outpost_dispatch` | `door` | Mission coordination room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_comms__command_table` | `command_table` | `outpost_comms` | `door` | Outpost communications room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_comms__supply_room` | `supply_room` | `outpost_comms` | `door` | Outpost communications room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_comms__outpost_dispatch` | `outpost_dispatch` | `outpost_comms` | `door` | Outpost communications room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_garage__outpost_entry` | `outpost_entry` | `outpost_garage` | `road` | Outpost vehicle shed connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_garage__supply_room` | `supply_room` | `outpost_garage` | `road` | Outpost vehicle shed connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_supply_loading__supply_room` | `supply_room` | `outpost_supply_loading` | `road` | Supplies loading connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_supply_loading__outpost_garage` | `outpost_garage` | `outpost_supply_loading` | `road` | Supplies loading connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_staff_shelter__outpost_medical` | `outpost_medical` | `outpost_staff_shelter` | `door` | Personnel rest shed connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_staff_shelter__assembly_yard` | `assembly_yard` | `outpost_staff_shelter` | `door` | Personnel rest shed connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_briefing__assembly_yard` | `assembly_yard` | `outpost_briefing` | `road` | Grouping area south-side open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_briefing__outpost_staff_shelter` | `outpost_staff_shelter` | `outpost_briefing` | `road` | Grouping area south-side open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_archive__outpost_dispatch` | `outpost_dispatch` | `outpost_archive` | `door` | Command data room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_archive__outpost_comms` | `outpost_comms` | `outpost_archive` | `door` | Command data room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_perimeter__outpost_approach` | `outpost_approach` | `outpost_perimeter` | `road` | Outpost west-side outer edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost_perimeter__outpost_medical` | `outpost_medical` | `outpost_perimeter` | `door` | Outpost west-side outer edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_security__tower_entry` | `tower_entry` | `tower_security` | `door` | Control tower guard room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_service__tower_security` | `tower_security` | `tower_service` | `door` | Control tower logistics corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_service__tower_corridor` | `tower_corridor` | `tower_service` | `road` | Control tower logistics corridor connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_power_room__tower_corridor` | `tower_corridor` | `tower_power_room` | `door` | In-tower power supply room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_switching__tower_relay` | `tower_relay` | `tower_switching` | `door` | Communications wiring room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_switching__tower_power_room` | `tower_power_room` | `tower_switching` | `door` | Communications wiring room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_records__tower_command` | `tower_command` | `tower_records` | `door` | Control archive room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_records__tower_relay` | `tower_relay` | `tower_records` | `door` | Control archive room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_staff_office__tower_command` | `tower_command` | `tower_staff_office` | `door` | Staff work room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_staff_office__tower_records` | `tower_records` | `tower_staff_office` | `door` | Staff work room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_stairs__tower_entry` | `tower_entry` | `tower_stairs` | `stairs` | In-tower ascending stairway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_stairs__tower_command` | `tower_command` | `tower_stairs` | `door` | In-tower ascending stairway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_landing__tower_stairs` | `tower_stairs` | `tower_landing` | `road` | Upper stairway platform connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_landing__tower_entry` | `tower_entry` | `tower_landing` | `stairs` | Upper stairway platform connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_roof__tower_landing` | `tower_landing` | `tower_roof` | `stairs` | Control tower outer edge platform connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_antenna__tower_roof` | `tower_roof` | `tower_antenna` | `road` | Antenna maintenance apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `tower_antenna__tower_stairs` | `tower_stairs` | `tower_antenna` | `stairs` | Antenna maintenance apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_garden__school_rear_inner` | `school_rear_inner` | `school_garden` | `road` | Connection to the flowerbed path on the south side of the schoolyard | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_playing_field__school_rear_inner` | `school_rear_inner` | `school_playing_field` | `road` | Connection to the paved ground southeast of the schoolyard | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `school_rear_inner__school_rear` | `school_rear_inner` | `school_rear` | `passage` | Small-item delivery gap in the iron bars of the school back door | The bar gap of the locked iron gate only allows small items such as notes to be passed through directly; people, vehicles, or large objects may not pass through. enterable=true only indicates that the small-item passage is available, not that the back door is open. | `["small_items_only","through_bars","school_rear_gate"]` | true / true |

```mermaid
flowchart LR
  subgraph chernobog ["Chernobog (Chernobog)<br/>chernobog"]
    G_gate_north{{"North Gate<br/>gate_north<br/>(0, -1)"}}
    G_gate_west{{"West Gate<br/>gate_west<br/>(-2, 0)"}}
    G_industrial{{"Industrial Zone<br/>industrial<br/>(-1, 0)"}}
    G_main_street{{"Central Avenue<br/>main_street<br/>(0, 0)"}}
    G_central_square{{"Central Plaza<br/>central_square<br/>(0, 1)"}}
    G_slum{{"slum<br/>slum<br/>(-1, 1)"}}
    G_school{{"Ursus School<br/>school<br/>(-1, 2)"}}
    G_hospital{{"City Hospital<br/>hospital<br/>(0, 2)"}}
    G_rhodes_outpost{{"Rhodes Island outpost<br/>rhodes_outpost<br/>(1, 1)"}}
    G_command_tower{{"Control tower<br/>command_tower<br/>(1, 0)"}}
    G_cloud_observation{{"Outskirts cloud observation point<br/>cloud_observation<br/>(1, -1)"}}
    G_city_north_boulevard{{"Northern ring road<br/>city_north_boulevard<br/>(0, -2)"}}
    G_city_north_wallwalk{{"Northern city wall patrol path<br/>city_north_wallwalk<br/>(0, -3)"}}
    G_city_north_housing{{"Northern residential block<br/>city_north_housing<br/>(-1, -1)"}}
    G_city_northwest_housing{{"Northwest Residential Yard<br/>city_northwest_housing<br/>(-1, -2)"}}
    G_city_northwest_square{{"Open ground at the street center, northwest<br/>city_northwest_square<br/>(-2, -1)"}}
    G_city_west_supply{{"Western supply street<br/>city_west_supply<br/>(-2, 1)"}}
    G_city_west_housing{{"Western Workers' Housing<br/>city_west_housing<br/>(-3, 1)"}}
    G_city_west_wallwalk{{"Inner edge of the western city wall<br/>city_west_wallwalk<br/>(-3, 0)"}}
    G_city_service_ring{{"Southwest Municipal Side Road<br/>city_service_ring<br/>(-2, 2)"}}
    G_city_south_housing{{"Southern residential block<br/>city_south_housing<br/>(-1, 3)"}}
    G_city_south_road{{"Southern ring road<br/>city_south_road<br/>(0, 3)"}}
    G_city_south_civic{{"Southern Public Service Area<br/>city_south_civic<br/>(1, 2)"}}
    G_city_east_housing{{"Eastern residential block<br/>city_east_housing<br/>(2, 1)"}}
    G_city_east_service{{"Eastern Equipment Road<br/>city_east_service<br/>(2, -1)"}}
    G_city_northeast_housing{{"Residential block, northeast<br/>city_northeast_housing<br/>(2, -2)"}}
    G_city_northeast_wallwalk{{"Northeast City Wall Inner Edge<br/>city_northeast_wallwalk<br/>(1, -2)"}}
    G_city_southwest_housing{{"Southwest residential courtyard<br/>city_southwest_housing<br/>(-2, 3)"}}
    G_city_outer_service{{"Northern City Boundary Maintenance Apron<br/>city_outer_service<br/>(1, -3)"}}
  end
  subgraph north_gate_detail ["North Gate Checkpoint Details<br/>north_gate_detail"]
    G_north_approach{{"Checkpoint Front Queue Area<br/>north_approach<br/>(0, 2)"}}
    G_north_checkpoint{{"Checkpoint Grounds<br/>north_checkpoint<br/>(0, 1)"}}
    G_north_guard_booth{{"North Gate Sentry Box<br/>north_guard_booth<br/>(-1, 1)"}}
    G_north_cover{{"Checkpoint cover<br/>north_cover<br/>(-1, 2)"}}
    G_north_registry{{"Registration office street-facing room<br/>north_registry<br/>(1, 1)"}}
    G_north_registry_desk{{"Registration Desk<br/>north_registry_desk<br/>(1, 0)"}}
    G_north_main_gate{{"North Gate main gate<br/>north_main_gate<br/>(0, 0)"}}
    G_north_side_gate{{"North Gate side gate<br/>north_side_gate<br/>(-1, 0)"}}
    G_north_warehouse_rear{{"Checkpoint warehouse back door<br/>north_warehouse_rear<br/>(2, 1)"}}
    G_north_warehouse{{"Checkpoint Supply Warehouse<br/>north_warehouse<br/>(2, 0)"}}
    G_north_outer_apron{{"Inspection apron on the inner side of the main gate<br/>north_outer_apron<br/>(0, -1)"}}
    G_north_secondary_booth{{"In front of the backup sentry box<br/>north_secondary_booth<br/>(-1, -1)"}}
    G_north_wallwalk{{"Checkpoint West Patrol Route<br/>north_wallwalk<br/>(-2, 0)"}}
    G_north_west_lane{{"Passage West of the Sentry Box<br/>north_west_lane<br/>(-2, 1)"}}
    G_north_staff_room{{"Checkpoint rest room<br/>north_staff_room<br/>(-2, 2)"}}
    G_north_queue_shoulder{{"Open ground west of the queue area<br/>north_queue_shoulder<br/>(-1, 3)"}}
    G_north_east_inspection{{"East-side checkpoint apron<br/>north_east_inspection<br/>(1, 2)"}}
    G_north_queue_turn{{"Bend south of the queue area<br/>north_queue_turn<br/>(0, 3)"}}
    G_north_registry_archive{{"Registration office archive room<br/>north_registry_archive<br/>(2, -1)"}}
    G_north_warehouse_yard{{"Outside loading apron of the warehouse<br/>north_warehouse_yard<br/>(3, 0)"}}
  end
  subgraph street_detail ["Central Avenue details<br/>street_detail"]
    G_street_south{{"Central Avenue south section<br/>street_south<br/>(0, 2)"}}
    G_street_mid{{"Central Avenue middle section<br/>street_mid<br/>(0, 1)"}}
    G_street_junction{{"Intersection of Central Avenue and the checkpoint<br/>street_junction<br/>(0, 0)"}}
    G_north_sidewalk{{"Northbound sidewalk<br/>north_sidewalk<br/>(0, -1)"}}
    G_street_shopfront_west{{"Shops on the west side of the avenue<br/>street_shopfront_west<br/>(-1, 0)"}}
    G_street_shopfront_east{{"East-side avenue shop<br/>street_shopfront_east<br/>(1, 0)"}}
    G_lamp_exposure{{"Street lamp exposure zone below the clock tower<br/>lamp_exposure<br/>(1, 1)"}}
    G_evac_alley{{"shelter alley<br/>evac_alley<br/>(2, 1)"}}
    G_clock_tower{{"Clock tower entrance hall<br/>clock_tower<br/>(1, 2)"}}
    G_clock_stairs{{"Clock tower interior stairway<br/>clock_stairs<br/>(2, 2)"}}
    G_clock_window_a{{"Clock Tower First Firing Window<br/>clock_window_a<br/>(2, 3)"}}
    G_clock_window_b{{"Clock Tower Another Firing Window<br/>clock_window_b<br/>(3, 2)"}}
    G_street_west_lane{{"Back alley behind west-side shops<br/>street_west_lane<br/>(-1, 1)"}}
    G_street_southwest_walk{{"Pedestrian walkway southwest of the avenue<br/>street_southwest_walk<br/>(-1, 2)"}}
    G_street_south_road{{"Central Avenue south entrance extension road<br/>street_south_road<br/>(0, 3)"}}
    G_street_south_sidewalk{{"South gate street corner<br/>street_south_sidewalk<br/>(-1, 3)"}}
    G_street_east_lane{{"Back alley behind east-side shops<br/>street_east_lane<br/>(3, 0)"}}
    G_street_east_courtyard{{"East-side enclosed yard<br/>street_east_courtyard<br/>(3, 1)"}}
    G_street_north_shop_lane{{"Back alley behind the shop, north section<br/>street_north_shop_lane<br/>(1, -1)"}}
    G_street_north_extension{{"North Section Avenue Approach Road<br/>street_north_extension<br/>(0, -2)"}}
    G_street_northeast_shop{{"Small shop on the northern section<br/>street_northeast_shop<br/>(1, -2)"}}
    G_clock_upper_store{{"Clock tower upper storage room<br/>clock_upper_store<br/>(3, 3)"}}
    G_clock_service_landing{{"Maintenance platform beside the clock tower<br/>clock_service_landing<br/>(4, 2)"}}
    G_clock_front_court{{"Open ground south of the clock tower<br/>clock_front_court<br/>(1, 3)"}}
  end
  subgraph west_gate_detail ["West Gate freight area details<br/>west_gate_detail"]
    G_west_entry{{"Freight zone approach road<br/>west_entry<br/>(0, 0)"}}
    G_west_gate{{"West Gate freight gate<br/>west_gate<br/>(1, 0)"}}
    G_west_fence{{"Freight gate fence<br/>west_fence<br/>(1, -1)"}}
    G_west_yard{{"freight yard passage<br/>west_yard<br/>(2, 0)"}}
    G_west_containers{{"Between containers<br/>west_containers<br/>(2, -1)"}}
    G_west_loading{{"Loading area<br/>west_loading<br/>(3, 0)"}}
    G_west_ticket{{"Freight ticket booth<br/>west_ticket<br/>(1, 1)"}}
    G_west_office{{"Freight yard manager's office<br/>west_office<br/>(2, 1)"}}
    G_west_marshalling{{"Freight Yard Shunting Apron<br/>west_marshalling<br/>(0, 1)"}}
    G_west_loading_apron{{"Loading Apron<br/>west_loading_apron<br/>(3, 1)"}}
    G_west_warehouse_front{{"Freight Station Front Yard<br/>west_warehouse_front<br/>(4, 0)"}}
    G_west_warehouse_bay{{"Inside the Warehouse<br/>west_warehouse_bay<br/>(4, -1)"}}
    G_west_crane_lane{{"Crane maintenance side passage<br/>west_crane_lane<br/>(3, -1)"}}
    G_west_container_row{{"Row of containers on the north side<br/>west_container_row<br/>(2, -2)"}}
    G_west_container_back{{"Rear passage behind the containers<br/>west_container_back<br/>(3, -2)"}}
    G_west_logistics_store{{"Freight Yard Tool Room<br/>west_logistics_store<br/>(1, 2)"}}
    G_west_office_corridor{{"Back corridor of the office area<br/>west_office_corridor<br/>(2, 2)"}}
    G_west_staff_parking{{"Freight yard staff parking apron<br/>west_staff_parking<br/>(0, 2)"}}
    G_west_weighbridge{{"Entrance Weighing Channel<br/>west_weighbridge<br/>(0, -1)"}}
    G_west_road_shoulder{{"Roadside approach to the freight yard<br/>west_road_shoulder<br/>(-1, 0)"}}
  end
  subgraph industrial_detail ["Industrial Zone engine maintenance area<br/>industrial_detail"]
    G_industry_entrance{{"Industrial Zone maintenance entrance<br/>industry_entrance<br/>(0, 0)"}}
    G_maintenance_corridor{{"Inspection corridor<br/>maintenance_corridor<br/>(1, 0)"}}
    G_generator_bay_1{{"Generator Unit 1 Workstation<br/>generator_bay_1<br/>(2, -1)"}}
    G_generator_bay_2{{"Generator Unit 2 workstation<br/>generator_bay_2<br/>(2, 0)"}}
    G_generator_bay_3{{"Generator Unit 3 workstation<br/>generator_bay_3<br/>(1, 1)"}}
    G_backup_power{{"Backup generator position<br/>backup_power<br/>(0, 1)"}}
    G_control_corridor{{"Outer corridor outside the control room<br/>control_corridor<br/>(3, 0)"}}
    G_control_room{{"Central control room<br/>control_room<br/>(3, 1)"}}
    G_industry_workshop{{"Repair Workshop<br/>industry_workshop<br/>(0, -1)"}}
    G_industry_tool_store{{"Maintenance tool depot<br/>industry_tool_store<br/>(1, -1)"}}
    G_industry_north_gantry{{"Boardwalk north of the generator unit<br/>industry_north_gantry<br/>(2, -2)"}}
    G_industry_vent_hall{{"Ventilation Equipment Room<br/>industry_vent_hall<br/>(3, -2)"}}
    G_industry_fuel_apron{{"Backup unit fuel apron<br/>industry_fuel_apron<br/>(-1, 1)"}}
    G_industry_switchyard{{"Power Distribution Maintenance Apron<br/>industry_switchyard<br/>(-1, 2)"}}
    G_industry_cooling_loop{{"Cooling facility outer edge<br/>industry_cooling_loop<br/>(0, 2)"}}
    G_industry_east_service{{"Maintenance road east of the generator unit<br/>industry_east_service<br/>(2, 1)"}}
    G_industry_service_annex{{"Control zone auxiliary machine room<br/>industry_service_annex<br/>(4, 0)"}}
    G_industry_control_archive{{"Control Zone Records Room<br/>industry_control_archive<br/>(4, 1)"}}
    G_industry_crew_room{{"Maintenance Crew Rest Room<br/>industry_crew_room<br/>(3, 2)"}}
    G_industry_pipe_yard{{"Cooling Pipeline Yard<br/>industry_pipe_yard<br/>(0, 3)"}}
    G_industry_exhaust_base{{"Ground level outside the heat exhaust facility<br/>industry_exhaust_base<br/>(1, 3)"}}
  end
  subgraph square_detail ["Central Plaza details<br/>square_detail"]
    G_square_edge{{"Plaza edge<br/>square_edge<br/>(0, 0)"}}
    G_square_market{{"Morning market<br/>square_market<br/>(1, 0)"}}
    G_square_west_alley{{"Alley entrance on the west side of the plaza<br/>square_west_alley<br/>(0, -1)"}}
    G_square_east_alley{{"Alley entrance on the east side of the plaza<br/>square_east_alley<br/>(2, 0)"}}
    G_square_fountain{{"Beside the fountain pool<br/>square_fountain<br/>(1, 1)"}}
    G_square_police_booth{{"Plaza police booth<br/>square_police_booth<br/>(0, 1)"}}
    G_square_radio_steps{{"Broadcast Station Steps<br/>square_radio_steps<br/>(2, -1)"}}
    G_square_rail{{"East plaza railing<br/>square_rail<br/>(3, 0)"}}
    G_square_arterial{{"Main road junction outside the railing<br/>square_arterial<br/>(3, -1)"}}
    G_square_colonnade{{"Corridor eaves west of the plaza<br/>square_colonnade<br/>(-1, 0)"}}
    G_square_market_storage{{"Cargo shed behind the market<br/>square_market_storage<br/>(1, -1)"}}
    G_square_broadcast_room{{"Broadcast station duty room<br/>square_broadcast_room<br/>(2, -2)"}}
    G_square_west_walk{{"Plaza walkway in the southwest<br/>square_west_walk<br/>(-1, 1)"}}
    G_square_south_promenade{{"Walkway south of the plaza<br/>square_south_promenade<br/>(0, 2)"}}
    G_square_fountain_apron{{"Plaza paving south of the fountain<br/>square_fountain_apron<br/>(1, 2)"}}
    G_square_east_market{{"Market southeast shop floor<br/>square_east_market<br/>(2, 1)"}}
    G_square_east_steps{{"Plaza southeast low steps<br/>square_east_steps<br/>(3, 1)"}}
    G_square_arterial_shoulder{{"Main Road Shoulder<br/>square_arterial_shoulder<br/>(4, -1)"}}
    G_square_goods_bay{{"West-side loading yard<br/>square_goods_bay<br/>(-1, -1)"}}
    G_square_arcade{{"Connecting corridor outside the plaza<br/>square_arcade<br/>(-2, 0)"}}
    G_square_south_entrance{{"Outer edge south of the plaza<br/>square_south_entrance<br/>(-1, 2)"}}
  end
  subgraph hospital_detail ["City Hospital details<br/>hospital_detail"]
    G_hospital_front{{"Front yard of the hospital's main entrance<br/>hospital_front<br/>(0, 0)"}}
    G_outpatient_front{{"Parking area in front of the outpatient building<br/>outpatient_front<br/>(-1, 0)"}}
    G_hospital_emergency_lane{{"Emergency Room Approach Passage<br/>hospital_emergency_lane<br/>(0, 1)"}}
    G_hospital_lobby{{"Hospital front entrance hall<br/>hospital_lobby<br/>(1, 0)"}}
    G_hospital_corridor{{"Medical corridor in the yard<br/>hospital_corridor<br/>(1, 1)"}}
    G_hospital_rear{{"Outside the hospital back door<br/>hospital_rear<br/>(3, 0)"}}
    G_hospital_rear_lobby{{"Hospital back entrance hall<br/>hospital_rear_lobby<br/>(2, 0)"}}
    G_emergency_room{{"Emergency room<br/>emergency_room<br/>(0, 2)"}}
    G_blood_bank{{"blood bank<br/>blood_bank<br/>(1, 2)"}}
    G_surgical_corridor{{"Passage in front of the operating area<br/>surgical_corridor<br/>(2, 1)"}}
    G_operating_room{{"Operating room<br/>operating_room<br/>(2, 2)"}}
    G_anesthesia_duty_room{{"Anesthesiologist on-duty room<br/>anesthesia_duty_room<br/>(3, 1)"}}
    G_hospital_triage{{"Emergency Room Triage Area<br/>hospital_triage<br/>(-1, 2)"}}
    G_hospital_waiting{{"Emergency room waiting area<br/>hospital_waiting<br/>(-1, 1)"}}
    G_hospital_registration{{"Outpatient registration entrance hall<br/>hospital_registration<br/>(0, -1)"}}
    G_hospital_outpatient_lobby{{"Outpatient building entrance hall<br/>hospital_outpatient_lobby<br/>(-1, -1)"}}
    G_hospital_pharmacy{{"Outpatient pharmacy<br/>hospital_pharmacy<br/>(-2, 0)"}}
    G_hospital_ward_corridor{{"Inpatient ward corridor<br/>hospital_ward_corridor<br/>(1, 3)"}}
    G_hospital_ward{{"Inpatient ward<br/>hospital_ward<br/>(0, 3)"}}
    G_hospital_recovery{{"Post-Operative Observation Room<br/>hospital_recovery<br/>(2, 3)"}}
    G_hospital_sterile_room{{"Instrument disinfection room<br/>hospital_sterile_room<br/>(3, 2)"}}
    G_hospital_staff_wash{{"Medical sanitation room<br/>hospital_staff_wash<br/>(3, 3)"}}
    G_hospital_logistics_room{{"Logistics receiving room<br/>hospital_logistics_room<br/>(4, 0)"}}
    G_hospital_service_yard{{"Hospital logistics open ground<br/>hospital_service_yard<br/>(4, -1)"}}
  end
  subgraph school_detail ["Ursus School details<br/>school_detail"]
    G_school_front{{"School front door<br/>school_front<br/>(0, 0)"}}
    G_school_corridor{{"School corridor<br/>school_corridor<br/>(1, 0)"}}
    G_school_classroom{{"School classroom<br/>school_classroom<br/>(2, 0)"}}
    G_school_yard{{"Schoolyard<br/>school_yard<br/>(1, 1)"}}
    G_school_rear{{"School back door exterior<br/>school_rear<br/>(2, 1)"}}
    G_school_dormitory{{"School dormitory<br/>school_dormitory<br/>(0, 1)"}}
    G_school_wall{{"Campus wall-climbing spot<br/>school_wall<br/>(0, 2)"}}
    G_school_back_lane{{"Approach alley outside the school back door<br/>school_back_lane<br/>(3, 1)"}}
    G_school_hospital_lane{{"Alley connecting the school and the hospital<br/>school_hospital_lane<br/>(-1, 0)"}}
    G_school_classroom_east{{"East classroom<br/>school_classroom_east<br/>(3, 0)"}}
    G_school_staff_room{{"Faculty Office<br/>school_staff_room<br/>(2, -1)"}}
    G_school_headmaster_room{{"School administrative office<br/>school_headmaster_room<br/>(1, -1)"}}
    G_school_library{{"School library<br/>school_library<br/>(3, -1)"}}
    G_school_garden{{"Flower bed walkway south of the schoolyard<br/>school_garden<br/>(0, 3)"}}
    G_school_canteen{{"School cafeteria<br/>school_canteen<br/>(-1, 2)"}}
    G_school_dorm_annex{{"Dormitory annex corridor<br/>school_dorm_annex<br/>(-1, 1)"}}
    G_school_playing_field{{"Schoolyard southeast paved ground<br/>school_playing_field<br/>(2, 2)"}}
    G_school_bike_stand{{"Bike shed outside the front door<br/>school_bike_stand<br/>(-1, -1)"}}
    G_school_front_facade{{"Street-side strip along the outer edge of the front door<br/>school_front_facade<br/>(0, -1)"}}
    G_school_rear_inner{{"Inside the school back door<br/>school_rear_inner<br/>(1, 2)"}}
  end
  subgraph slum_detail ["slum details<br/>slum_detail"]
    G_slum_entry{{"Slum edge entrance<br/>slum_entry<br/>(0, 0)"}}
    G_water_tower{{"Below the old water tower<br/>water_tower<br/>(1, 0)"}}
    G_slum_north{{"Slum north streets and alleys<br/>slum_north<br/>(0, -1)"}}
    G_slum_deep{{"Deep in the slum<br/>slum_deep<br/>(-1, 0)"}}
    G_slum_school_lane{{"Slum near the school edge<br/>slum_school_lane<br/>(0, 1)"}}
    G_slum_west_court{{"West Side Residential Yard<br/>slum_west_court<br/>(-2, 0)"}}
    G_slum_north_stairs{{"North-side slope steps<br/>slum_north_stairs<br/>(-1, -1)"}}
    G_slum_north_tenement{{"Northern Old Residential Area<br/>slum_north_tenement<br/>(0, -2)"}}
    G_slum_north_passage{{"Back alley of the northern residential area<br/>slum_north_passage<br/>(1, -2)"}}
    G_slum_pump_court{{"Pump apron north of the water tower<br/>slum_pump_court<br/>(1, -1)"}}
    G_slum_west_bend{{"Western curved alley<br/>slum_west_bend<br/>(-2, 1)"}}
    G_slum_south_court{{"Residential yard toward the school<br/>slum_south_court<br/>(-1, 1)"}}
    G_slum_water_shadow{{"Water tower east side narrow alley<br/>slum_water_shadow<br/>(2, -1)"}}
    G_slum_roof_access{{"Northern terrace passage<br/>slum_roof_access<br/>(2, -2)"}}
    G_slum_rubble_yard{{"West side old demolition open ground<br/>slum_rubble_yard<br/>(-3, 1)"}}
    G_slum_tenement_hall{{"Entrance hall of a southwestern residential building<br/>slum_tenement_hall<br/>(-2, 2)"}}
  end
  subgraph outpost_detail ["Rhodes Island outpost details<br/>outpost_detail"]
    G_outpost_entry{{"Outpost entrance<br/>outpost_entry<br/>(0, 0)"}}
    G_command_table{{"Outpost temporary command post<br/>command_table<br/>(1, 0)"}}
    G_supply_room{{"Outpost supplies area<br/>supply_room<br/>(1, -1)"}}
    G_assembly_yard{{"Outpost grouping area<br/>assembly_yard<br/>(0, 1)"}}
    G_outpost_approach{{"Approach Outside the Outpost<br/>outpost_approach<br/>(-1, 0)"}}
    G_outpost_medical{{"Outpost medical preparation room<br/>outpost_medical<br/>(-1, 1)"}}
    G_outpost_workbench{{"Engineering preparation shed<br/>outpost_workbench<br/>(1, 1)"}}
    G_outpost_dispatch{{"Task coordination room<br/>outpost_dispatch<br/>(2, 0)"}}
    G_outpost_comms{{"Outpost communications room<br/>outpost_comms<br/>(2, -1)"}}
    G_outpost_garage{{"Outpost vehicle shed<br/>outpost_garage<br/>(0, -1)"}}
    G_outpost_supply_loading{{"Supplies loading dock<br/>outpost_supply_loading<br/>(1, -2)"}}
    G_outpost_staff_shelter{{"Personnel rest shed<br/>outpost_staff_shelter<br/>(-1, 2)"}}
    G_outpost_briefing{{"Open ground south of the staging area<br/>outpost_briefing<br/>(0, 2)"}}
    G_outpost_archive{{"Command Data Room<br/>outpost_archive<br/>(3, -1)"}}
    G_outpost_perimeter{{"Outpost west side outer edge<br/>outpost_perimeter<br/>(-2, 1)"}}
  end
  subgraph tower_detail ["control tower details<br/>tower_detail"]
    G_tower_entry{{"Control tower entrance<br/>tower_entry<br/>(0, 0)"}}
    G_tower_command{{"Command and meeting room<br/>tower_command<br/>(1, 0)"}}
    G_tower_corridor{{"Control tower interior passage<br/>tower_corridor<br/>(0, 1)"}}
    G_tower_relay{{"Communications relay equipment room<br/>tower_relay<br/>(1, 1)"}}
    G_tower_security{{"Guard room of the control tower<br/>tower_security<br/>(-1, 0)"}}
    G_tower_service{{"Control Tower logistics corridor<br/>tower_service<br/>(-1, 1)"}}
    G_tower_power_room{{"Power supply room inside the tower<br/>tower_power_room<br/>(0, 2)"}}
    G_tower_switching{{"Communications wiring room<br/>tower_switching<br/>(1, 2)"}}
    G_tower_records{{"Command Archive Room<br/>tower_records<br/>(2, 0)"}}
    G_tower_staff_office{{"Staff officer's workroom<br/>tower_staff_office<br/>(2, -1)"}}
    G_tower_stairs{{"Upward stairway inside the tower<br/>tower_stairs<br/>(1, -1)"}}
    G_tower_landing{{"Upper stairway platform<br/>tower_landing<br/>(0, -1)"}}
    G_tower_roof{{"Control tower outer edge platform<br/>tower_roof<br/>(0, -2)"}}
    G_tower_antenna{{"Antenna maintenance apron<br/>tower_antenna<br/>(1, -2)"}}
  end
  G_gate_north ---|road| G_main_street
  G_main_street ---|road| G_central_square
  G_central_square ---|road| G_hospital
  G_hospital ---|road| G_school
  G_school ---|road| G_slum
  G_slum ---|road| G_main_street
  G_gate_west ---|road| G_industrial
  G_industrial ---|road| G_main_street
  G_central_square ---|road| G_command_tower
  G_rhodes_outpost ---|road| G_command_tower
  G_rhodes_outpost ---|road| G_central_square
  G_hospital ---|road| G_rhodes_outpost
  G_gate_north ---|road| G_cloud_observation
  G_cloud_observation ---|road| G_command_tower
  G_gate_north ---|detail| G_north_approach
  G_north_approach ---|road| G_north_checkpoint
  G_north_checkpoint ---|road| G_north_main_gate
  G_north_main_gate ---|road| G_north_side_gate
  G_north_checkpoint ---|road| G_north_guard_booth
  G_north_guard_booth ---|road| G_north_cover
  G_north_cover ---|road| G_north_approach
  G_north_checkpoint ---|door| G_north_registry
  G_north_registry ---|door| G_north_registry_desk
  G_north_registry ---|road| G_north_warehouse_rear
  G_north_warehouse_rear ---|door| G_north_warehouse
  G_main_street ---|detail| G_street_south
  G_street_south ---|road| G_street_mid
  G_street_mid ---|road| G_street_junction
  G_street_junction ---|road| G_north_sidewalk
  G_street_junction ---|road| G_street_shopfront_west
  G_street_junction ---|road| G_street_shopfront_east
  G_street_mid ---|road| G_lamp_exposure
  G_lamp_exposure ---|road| G_evac_alley
  G_lamp_exposure ---|door| G_clock_tower
  G_clock_tower ---|door| G_clock_stairs
  G_clock_stairs ---|stairs| G_clock_window_a
  G_clock_stairs ---|stairs| G_clock_window_b
  G_north_sidewalk ---|road| G_north_warehouse_rear
  G_north_sidewalk ---|road| G_north_approach
  G_gate_west ---|detail| G_west_entry
  G_west_entry ---|road| G_west_gate
  G_west_gate ---|road| G_west_yard
  G_west_yard ---|road| G_west_loading
  G_west_gate ---|road| G_west_fence
  G_west_yard ---|road| G_west_containers
  G_west_gate ---|door| G_west_ticket
  G_west_ticket ---|door| G_west_office
  G_industrial ---|detail| G_industry_entrance
  G_industry_entrance ---|road| G_maintenance_corridor
  G_maintenance_corridor ---|road| G_generator_bay_1
  G_maintenance_corridor ---|road| G_generator_bay_2
  G_maintenance_corridor ---|road| G_generator_bay_3
  G_maintenance_corridor ---|road| G_backup_power
  G_generator_bay_2 ---|door| G_control_corridor
  G_control_corridor ---|door| G_control_room
  G_central_square ---|detail| G_square_edge
  G_square_edge ---|road| G_square_market
  G_square_market ---|road| G_square_east_alley
  G_square_east_alley ---|road| G_square_rail
  G_square_rail ---|climb| G_square_arterial
  G_square_edge ---|road| G_square_west_alley
  G_square_market ---|road| G_square_fountain
  G_square_market ---|road| G_square_police_booth
  G_square_market ---|stairs| G_square_radio_steps
  G_square_arterial ---|road| G_street_south
  G_hospital ---|detail| G_hospital_front
  G_hospital_front ---|road| G_outpatient_front
  G_hospital_front ---|road| G_hospital_emergency_lane
  G_hospital_emergency_lane ---|door| G_emergency_room
  G_hospital_front ---|door| G_hospital_lobby
  G_hospital_lobby ---|door| G_hospital_corridor
  G_hospital_corridor ---|door| G_emergency_room
  G_hospital_rear ---|door| G_hospital_rear_lobby
  G_hospital_rear_lobby ---|door| G_hospital_corridor
  G_hospital_corridor ---|door| G_blood_bank
  G_hospital_corridor ---|door| G_surgical_corridor
  G_surgical_corridor ---|door| G_operating_room
  G_surgical_corridor ---|door| G_anesthesia_duty_room
  G_square_edge ---|road| G_hospital_rear
  G_school ---|detail| G_school_front
  G_school_front ---|door| G_school_corridor
  G_school_corridor ---|door| G_school_classroom
  G_school_corridor ---|road| G_school_yard
  G_school_yard ---|road| G_school_rear_inner
  G_school_front ---|road| G_school_dormitory
  G_school_dormitory ---|road| G_school_wall
  G_school_back_lane ---|road| G_school_rear
  G_school_front ---|road| G_school_hospital_lane
  G_school_hospital_lane ---|road| G_hospital_rear
  G_slum ---|detail| G_slum_entry
  G_slum_entry ---|road| G_water_tower
  G_slum_entry ---|road| G_slum_north
  G_slum_entry ---|road| G_slum_deep
  G_slum_entry ---|road| G_slum_school_lane
  G_slum_school_lane ---|road| G_school_back_lane
  G_school_wall ---|climb| G_slum_school_lane
  G_rhodes_outpost ---|detail| G_outpost_entry
  G_outpost_entry ---|road| G_command_table
  G_outpost_entry ---|road| G_supply_room
  G_outpost_entry ---|road| G_assembly_yard
  G_command_tower ---|detail| G_tower_entry
  G_tower_entry ---|door| G_tower_command
  G_tower_entry ---|door| G_tower_corridor
  G_tower_corridor ---|door| G_tower_relay
  G_outpost_approach ---|road| G_outpost_entry
  G_gate_north ---|road| G_city_north_boulevard
  G_city_north_boulevard ---|road| G_city_north_wallwalk
  G_gate_north ---|road| G_city_north_housing
  G_industrial ---|road| G_city_north_housing
  G_city_north_boulevard ---|road| G_city_north_housing
  G_city_north_housing ---|road| G_city_northwest_housing
  G_city_north_wallwalk ---|road| G_city_northwest_housing
  G_city_north_housing ---|road| G_city_northwest_square
  G_city_northwest_housing ---|road| G_city_northwest_square
  G_gate_west ---|road| G_city_northwest_square
  G_gate_west ---|road| G_city_west_supply
  G_industrial ---|road| G_city_west_supply
  G_slum ---|road| G_city_west_supply
  G_gate_west ---|road| G_city_west_housing
  G_city_west_supply ---|road| G_city_west_housing
  G_gate_west ---|road| G_city_west_wallwalk
  G_city_west_housing ---|road| G_city_west_wallwalk
  G_city_northwest_square ---|road| G_city_west_wallwalk
  G_city_west_supply ---|road| G_city_service_ring
  G_slum ---|road| G_city_service_ring
  G_school ---|road| G_city_service_ring
  G_school ---|road| G_city_south_housing
  G_hospital ---|road| G_city_south_housing
  G_hospital ---|road| G_city_south_road
  G_city_south_housing ---|road| G_city_south_road
  G_hospital ---|road| G_city_south_civic
  G_rhodes_outpost ---|road| G_city_south_civic
  G_city_south_road ---|road| G_city_south_civic
  G_rhodes_outpost ---|road| G_city_east_housing
  G_city_south_civic ---|road| G_city_east_housing
  G_command_tower ---|road| G_city_east_service
  G_cloud_observation ---|road| G_city_east_service
  G_cloud_observation ---|road| G_city_northeast_housing
  G_city_east_service ---|road| G_city_northeast_housing
  G_city_north_boulevard ---|road| G_city_northeast_wallwalk
  G_cloud_observation ---|road| G_city_northeast_wallwalk
  G_city_northeast_housing ---|road| G_city_northeast_wallwalk
  G_city_service_ring ---|road| G_city_southwest_housing
  G_school ---|road| G_city_southwest_housing
  G_city_south_housing ---|road| G_city_southwest_housing
  G_city_north_wallwalk ---|road| G_city_outer_service
  G_city_northeast_wallwalk ---|road| G_city_outer_service
  G_north_main_gate ---|road| G_north_outer_apron
  G_north_side_gate ---|road| G_north_secondary_booth
  G_north_outer_apron ---|road| G_north_secondary_booth
  G_north_side_gate ---|road| G_north_wallwalk
  G_north_secondary_booth ---|road| G_north_wallwalk
  G_north_guard_booth ---|road| G_north_west_lane
  G_north_wallwalk ---|road| G_north_west_lane
  G_north_west_lane ---|door| G_north_staff_room
  G_north_cover ---|door| G_north_staff_room
  G_north_cover ---|road| G_north_queue_shoulder
  G_north_approach ---|road| G_north_queue_shoulder
  G_north_approach ---|road| G_north_east_inspection
  G_north_registry ---|road| G_north_east_inspection
  G_north_warehouse_rear ---|road| G_north_east_inspection
  G_north_approach ---|road| G_north_queue_turn
  G_north_queue_shoulder ---|road| G_north_queue_turn
  G_north_east_inspection ---|road| G_north_queue_turn
  G_north_registry_desk ---|door| G_north_registry_archive
  G_north_warehouse_rear ---|road| G_north_warehouse_yard
  G_street_shopfront_west ---|door| G_street_west_lane
  G_street_mid ---|road| G_street_west_lane
  G_street_west_lane ---|road| G_street_southwest_walk
  G_street_south ---|road| G_street_southwest_walk
  G_street_south ---|road| G_street_south_road
  G_street_southwest_walk ---|road| G_street_south_sidewalk
  G_street_south_road ---|road| G_street_south_sidewalk
  G_evac_alley ---|road| G_street_east_lane
  G_evac_alley ---|road| G_street_east_courtyard
  G_street_east_lane ---|road| G_street_east_courtyard
  G_north_sidewalk ---|road| G_street_north_shop_lane
  G_street_shopfront_east ---|door| G_street_north_shop_lane
  G_north_sidewalk ---|road| G_street_north_extension
  G_street_north_shop_lane ---|door| G_street_northeast_shop
  G_street_north_extension ---|door| G_street_northeast_shop
  G_clock_window_a ---|door| G_clock_upper_store
  G_clock_window_b ---|door| G_clock_upper_store
  G_clock_window_b ---|door| G_clock_service_landing
  G_clock_upper_store ---|road| G_clock_service_landing
  G_clock_tower ---|road| G_clock_front_court
  G_street_south_road ---|road| G_clock_front_court
  G_west_entry ---|road| G_west_marshalling
  G_west_ticket ---|road| G_west_marshalling
  G_west_loading ---|road| G_west_loading_apron
  G_west_office ---|road| G_west_loading_apron
  G_west_loading ---|road| G_west_warehouse_front
  G_west_loading_apron ---|road| G_west_warehouse_front
  G_west_warehouse_front ---|door| G_west_warehouse_bay
  G_west_loading ---|road| G_west_crane_lane
  G_west_containers ---|road| G_west_crane_lane
  G_west_warehouse_bay ---|door| G_west_crane_lane
  G_west_containers ---|road| G_west_container_row
  G_west_container_row ---|road| G_west_container_back
  G_west_crane_lane ---|road| G_west_container_back
  G_west_ticket ---|door| G_west_logistics_store
  G_west_office ---|door| G_west_logistics_store
  G_west_office ---|door| G_west_office_corridor
  G_west_logistics_store ---|road| G_west_office_corridor
  G_west_marshalling ---|road| G_west_staff_parking
  G_west_logistics_store ---|door| G_west_staff_parking
  G_west_entry ---|road| G_west_weighbridge
  G_west_fence ---|road| G_west_weighbridge
  G_west_entry ---|road| G_west_road_shoulder
  G_west_weighbridge ---|road| G_west_road_shoulder
  G_industry_entrance ---|door| G_industry_workshop
  G_industry_workshop ---|door| G_industry_tool_store
  G_maintenance_corridor ---|door| G_industry_tool_store
  G_generator_bay_1 ---|road| G_industry_north_gantry
  G_industry_tool_store ---|road| G_industry_north_gantry
  G_industry_north_gantry ---|road| G_industry_vent_hall
  G_generator_bay_1 ---|road| G_industry_vent_hall
  G_industry_entrance ---|road| G_industry_fuel_apron
  G_backup_power ---|road| G_industry_fuel_apron
  G_industry_fuel_apron ---|road| G_industry_switchyard
  G_backup_power ---|road| G_industry_switchyard
  G_backup_power ---|road| G_industry_cooling_loop
  G_generator_bay_3 ---|road| G_industry_cooling_loop
  G_industry_switchyard ---|road| G_industry_cooling_loop
  G_generator_bay_2 ---|road| G_industry_east_service
  G_generator_bay_3 ---|road| G_industry_east_service
  G_control_room ---|road| G_industry_east_service
  G_control_corridor ---|door| G_industry_service_annex
  G_control_room ---|door| G_industry_service_annex
  G_control_room ---|door| G_industry_control_archive
  G_industry_service_annex ---|door| G_industry_control_archive
  G_control_room ---|door| G_industry_crew_room
  G_industry_cooling_loop ---|road| G_industry_pipe_yard
  G_industry_pipe_yard ---|road| G_industry_exhaust_base
  G_square_edge ---|road| G_square_colonnade
  G_square_west_alley ---|road| G_square_colonnade
  G_square_market ---|door| G_square_market_storage
  G_square_west_alley ---|road| G_square_market_storage
  G_square_radio_steps ---|door| G_square_broadcast_room
  G_square_market_storage ---|door| G_square_broadcast_room
  G_square_colonnade ---|road| G_square_west_walk
  G_square_edge ---|road| G_square_west_walk
  G_square_police_booth ---|road| G_square_west_walk
  G_square_police_booth ---|road| G_square_south_promenade
  G_square_fountain ---|road| G_square_south_promenade
  G_square_fountain ---|road| G_square_fountain_apron
  G_square_south_promenade ---|road| G_square_fountain_apron
  G_square_fountain ---|road| G_square_east_market
  G_square_east_alley ---|road| G_square_east_market
  G_square_fountain_apron ---|road| G_square_east_market
  G_square_east_market ---|road| G_square_east_steps
  G_square_rail ---|road| G_square_east_steps
  G_square_arterial ---|road| G_square_arterial_shoulder
  G_square_west_alley ---|road| G_square_goods_bay
  G_square_colonnade ---|road| G_square_goods_bay
  G_square_goods_bay ---|road| G_square_arcade
  G_square_colonnade ---|road| G_square_arcade
  G_square_west_walk ---|road| G_square_south_entrance
  G_square_south_promenade ---|road| G_square_south_entrance
  G_emergency_room ---|door| G_hospital_triage
  G_hospital_emergency_lane ---|door| G_hospital_triage
  G_hospital_triage ---|door| G_hospital_waiting
  G_outpatient_front ---|door| G_hospital_waiting
  G_hospital_front ---|door| G_hospital_registration
  G_outpatient_front ---|door| G_hospital_outpatient_lobby
  G_hospital_registration ---|door| G_hospital_outpatient_lobby
  G_hospital_outpatient_lobby ---|door| G_hospital_pharmacy
  G_outpatient_front ---|door| G_hospital_pharmacy
  G_blood_bank ---|door| G_hospital_ward_corridor
  G_operating_room ---|door| G_hospital_ward_corridor
  G_hospital_ward_corridor ---|door| G_hospital_ward
  G_emergency_room ---|door| G_hospital_ward
  G_hospital_ward_corridor ---|door| G_hospital_recovery
  G_operating_room ---|door| G_hospital_recovery
  G_operating_room ---|door| G_hospital_sterile_room
  G_anesthesia_duty_room ---|door| G_hospital_sterile_room
  G_hospital_sterile_room ---|door| G_hospital_staff_wash
  G_hospital_recovery ---|door| G_hospital_staff_wash
  G_hospital_rear ---|door| G_hospital_logistics_room
  G_anesthesia_duty_room ---|door| G_hospital_logistics_room
  G_hospital_rear ---|road| G_hospital_service_yard
  G_hospital_logistics_room ---|door| G_hospital_service_yard
  G_school_classroom ---|door| G_school_classroom_east
  G_school_classroom ---|door| G_school_staff_room
  G_school_corridor ---|door| G_school_staff_room
  G_school_corridor ---|door| G_school_headmaster_room
  G_school_staff_room ---|door| G_school_headmaster_room
  G_school_staff_room ---|door| G_school_library
  G_school_classroom_east ---|door| G_school_library
  G_school_wall ---|road| G_school_garden
  G_school_dormitory ---|door| G_school_canteen
  G_school_wall ---|door| G_school_canteen
  G_school_dormitory ---|door| G_school_dorm_annex
  G_school_canteen ---|door| G_school_dorm_annex
  G_school_hospital_lane ---|road| G_school_bike_stand
  G_school_front ---|road| G_school_front_facade
  G_school_bike_stand ---|road| G_school_front_facade
  G_slum_deep ---|road| G_slum_west_court
  G_slum_north ---|road| G_slum_north_stairs
  G_slum_deep ---|road| G_slum_north_stairs
  G_slum_west_court ---|road| G_slum_north_stairs
  G_slum_north ---|door| G_slum_north_tenement
  G_slum_north_stairs ---|door| G_slum_north_tenement
  G_slum_north_tenement ---|road| G_slum_north_passage
  G_slum_north ---|road| G_slum_north_passage
  G_slum_north ---|road| G_slum_pump_court
  G_water_tower ---|road| G_slum_pump_court
  G_slum_north_passage ---|road| G_slum_pump_court
  G_slum_west_court ---|road| G_slum_west_bend
  G_slum_deep ---|road| G_slum_west_bend
  G_slum_deep ---|road| G_slum_south_court
  G_slum_school_lane ---|road| G_slum_south_court
  G_slum_west_bend ---|road| G_slum_south_court
  G_water_tower ---|road| G_slum_water_shadow
  G_slum_pump_court ---|road| G_slum_water_shadow
  G_slum_water_shadow ---|stairs| G_slum_roof_access
  G_slum_north_passage ---|stairs| G_slum_roof_access
  G_slum_west_court ---|road| G_slum_rubble_yard
  G_slum_west_bend ---|road| G_slum_rubble_yard
  G_slum_west_bend ---|door| G_slum_tenement_hall
  G_slum_south_court ---|door| G_slum_tenement_hall
  G_outpost_entry ---|door| G_outpost_medical
  G_assembly_yard ---|door| G_outpost_medical
  G_command_table ---|road| G_outpost_workbench
  G_assembly_yard ---|road| G_outpost_workbench
  G_command_table ---|door| G_outpost_dispatch
  G_outpost_workbench ---|door| G_outpost_dispatch
  G_command_table ---|door| G_outpost_comms
  G_supply_room ---|door| G_outpost_comms
  G_outpost_dispatch ---|door| G_outpost_comms
  G_outpost_entry ---|road| G_outpost_garage
  G_supply_room ---|road| G_outpost_garage
  G_supply_room ---|road| G_outpost_supply_loading
  G_outpost_garage ---|road| G_outpost_supply_loading
  G_outpost_medical ---|door| G_outpost_staff_shelter
  G_assembly_yard ---|door| G_outpost_staff_shelter
  G_assembly_yard ---|road| G_outpost_briefing
  G_outpost_staff_shelter ---|road| G_outpost_briefing
  G_outpost_dispatch ---|door| G_outpost_archive
  G_outpost_comms ---|door| G_outpost_archive
  G_outpost_approach ---|road| G_outpost_perimeter
  G_outpost_medical ---|door| G_outpost_perimeter
  G_tower_entry ---|door| G_tower_security
  G_tower_security ---|door| G_tower_service
  G_tower_corridor ---|road| G_tower_service
  G_tower_corridor ---|door| G_tower_power_room
  G_tower_relay ---|door| G_tower_switching
  G_tower_power_room ---|door| G_tower_switching
  G_tower_command ---|door| G_tower_records
  G_tower_relay ---|door| G_tower_records
  G_tower_command ---|door| G_tower_staff_office
  G_tower_records ---|door| G_tower_staff_office
  G_tower_entry ---|stairs| G_tower_stairs
  G_tower_command ---|door| G_tower_stairs
  G_tower_stairs ---|road| G_tower_landing
  G_tower_entry ---|stairs| G_tower_landing
  G_tower_landing ---|stairs| G_tower_roof
  G_tower_roof ---|road| G_tower_antenna
  G_tower_stairs ---|stairs| G_tower_antenna
  G_school_rear_inner ---|road| G_school_garden
  G_school_rear_inner ---|road| G_school_playing_field
  G_school_rear_inner ---|passage| G_school_rear
```

## Round 2

Continuing from Chernobog's existing locations, this round reveals the dilapidated building, residential housing, and containment areas on the south side of the slum, and adds scenes for the Lungmen city district, the Lungmen Guard Department, the East Dock, the underground pipeline, and screening facilities. Lungmen headquarters, the dock, and the pipeline each connect their own independent internal entrances via the corresponding whole plots; ordinary city roads and building interior passages are kept separate.

Adjacent residential blocks, harbor-side ground, and building-attached rooms only expand the environment, adding no households to search, no obtainable supplies, and no orders that must be completed. The dock's water surface is visible but not walkable, and the Connection along the shore is likewise impassable. Chernobog and Lungmen each use local coordinates; cross-city sounds, broadcasts, and communications do not constitute walkable Connection. The screening point's separate isolation observation room and routine observation room remain in different locations, with no detection or handover pre-completed.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `slum_detail` | `chernobog_graph` | Slum Details | Detailed layout of the slum: old residential alleys on the north side, the area around the water tower, yard grounds on the west side, and the school edge, as well as the dilapidated buildings, residences, and temporary shelters gradually revealed on the south side each round. | `1.6` | `null` | `water_cellar_interior`, `slum_south`, `ruin_block`, `ruin_a_entry`, `ruin_a_roof`, `ruin_b_entry`, `ruin_b_roof`, `slum_house`, `slum_house_b`, `holding_point`, `holding_medical_corner`, `holding_yard`, `slum_south_lane`, `slum_south_housing`, `ruin_back_lane`, `ruin_east_court`, `ruin_a_landing`, `slum_far_south`, `slum_common_hall` |
| `lungmen` | `chernobog_graph` | Lungmen | Overview of the Lungmen city and the northern city boundary: the north entrance, Lungmen Guard Department, liaison office, market, screening point, East Dock, and underground pipeline, supplemented by residential blocks, waterfront side roads, and the outside-the-city checkpoint space revealed round by round. | `1.9` | `null` | `lg_gate`, `lg_screen`, `lg_hq`, `lg_liaison`, `lg_market`, `lg_dock`, `lg_pipeline`, `lg_north_wallwalk`, `lg_west_road`, `lg_west_housing`, `lg_south_road`, `lg_medical_backstreet`, `lg_civic_east`, `lg_port_front`, `lg_waterfront`, `lg_harbor_water`, `lg_east_road`, `lg_northeast_court`, `lg_market_backstreet`, `lg_commuter_street`, `lg_civic_plaza`, `lg_office_rear`, `lg_wharf_approach` |
| `lg_screen_detail` | `chernobog_graph` | Lungmen screening point details | Detail the overall screening point: waiting and registration, screening corridor, sampling and medical area, isolation observation and routine observation spaces, plus the old warehouse isolation area activated later; different patient destinations remain separate. | `1.6` | `null` | `lg_screen_entry`, `lg_screening_lane`, `lg_observation_room`, `lg_isolation_room`, `lg_screen_registration`, `lg_screen_queue`, `lg_screen_medical_store`, `lg_screen_staff_access`, `lg_screen_sampling`, `lg_screen_wash`, `lg_observation_corridor`, `lg_observation_court` |
| `lg_hq_detail` | `chernobog_graph` | Lungmen Guard Department Details | Refines the Lungmen Guard Department as a whole: main gate, entrance hall, duty room, inspector briefing room, dispatch room, documents counter, inner courtyard, and logistics corridor. | `1.6` | `null` | `lg_hq_entry`, `lg_hq_lobby`, `lg_hq_duty_room`, `lg_hq_briefing`, `lg_hq_dispatch`, `lg_hq_records`, `lg_hq_yard`, `lg_hq_service` |
| `lg_dock_detail` | `chernobog_graph` | Lungmen East Dock details | Details of East Dock: outer area, entrance passage, loading floor, cargo shed, management room, shore edge, and the non-walkable berth water surface. | `1.6` | `null` | `lg_dock_entry`, `lg_dock_access`, `lg_dock_apron`, `lg_dock_shed`, `lg_dock_office`, `lg_dock_quay`, `lg_dock_basin`, `lg_dock_service` |
| `lg_pipeline_detail` | `chernobog_graph` | Lungmen underground pipeline details | Refines the underground pipeline as a whole: ground inspection hatch, stairway, pipeline walkway, gate post, sump pit edge, and equipment annex. | `1.6` | `null` | `lg_pipe_entry`, `lg_pipe_stairs`, `lg_pipe_walk`, `lg_pipe_gate`, `lg_pipe_sump`, `lg_pipe_service` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `water_cellar_interior` | `slum_detail` | Water tower cellar | The cellar interior beneath the water tower where Reunion's wounded are received, distinct from the position under the tower. | (2, 0) | `cellar` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `slum_south` | `slum_detail` | Alley entrance on the south side of the slum | The alley entrance on the south side of the slum, used for the southward breakout and the military police's attempted passage through the resistance area. | (1, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `ruin_block` | `slum_detail` | Advance Route Between the Dilapidated Buildings | The alley covered by the crossfire of the two dilapidated buildings. | (2, 1) | `alley` | `[]` | true / true | `Assets/terrain/Ark/alley.json` |
| `ruin_a_entry` | `slum_detail` | Dilapidated Building A Entrance | The approach position leading from Dilapidated Building A to its rooftop. | (2, 2) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `ruin_a_roof` | `slum_detail` | Dilapidated Building A Rooftop | The first Reunion sniper firepower position. | (2, 3) | `roof` | `[]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `ruin_b_entry` | `slum_detail` | Dilapidated Building B Entrance | The approach position leading from Dilapidated Building B to its rooftop. | (3, 1) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `ruin_b_roof` | `slum_detail` | Dilapidated Building B Rooftop | The second Reunion sniper firepower position; it can be struck separately from Building A's rooftop. | (3, 2) | `roof` | `[]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `slum_house` | `slum_detail` | Searched residence A | A representative household for door-to-door search; the original text does not limit the total number of households. | (0, 2) | `residence` | `["representative_house"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `slum_house_b` | `slum_detail` | Searched residence B | Another enterable household; used to express house-by-house action without turning the two households into a hidden scoring requirement. | (1, 2) | `residence` | `["representative_house"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `holding_point` | `slum_detail` | Temporary Containment Point | The containment area where the wounded are gathered, questioned, and held under Rhodes Island's restrictive medical care. | (-1, 2) | `holding` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_gate` | `lungmen` | Lungmen North entrance | North entrance where patrol officers set up a checkpoint and discovered a suspected Infected person. | (0, 0) | `gate` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_screen` | `lungmen` | Lungmen Screening Point | The entire screening facility at the north entrance where subjects are handed over. | (0, 1) | `screening` | `[]` | true / true | `Assets/terrain/Ark/hospital.json` |
| `lg_hq` | `lungmen` | Lungmen Guard Department | The headquarters for receiving intelligence, summoning inspectors, marking maps, discussion, and issuing passes. | (1, 1) | `civic` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `lg_liaison` | `lungmen` | Rhodes Island Lungmen Liaison Office | Where requests are forwarded, personnel dispatched, and the spare reagent stock is kept. | (0, 2) | `civic` | `[]` | true / true | `Assets/terrain/Ark/hospital.json` |
| `lg_market` | `lungmen` | Lungmen Morning Market | Where citizens chat and the broadcast can be heard; hearing gunfire does not imply a walkable connection between cities. | (1, 0) | `market` | `[]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `lg_dock` | `lungmen` | Lungmen East Dock | The eastbound passage marked and ordered to be watched by plainclothes officers. | (2, 1) | `dock` | `[]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `lg_pipeline` | `lungmen` | Lungmen Underground Pipeline | The passage where the engineering team was ordered to inspect the gate; the order does not presuppose the inspection was completed. | (2, 0) | `underground` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_screen_entry` | `lg_screen_detail` | Screening point entrance | Entrance and handover location for overall screening point details. | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_screening_lane` | `lg_screen_detail` | Screening corridor | Locations of the actual recheck, medical support, and reagent delivery. | (1, 0) | `screening` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_observation_room` | `lg_screen_detail` | Routine observation room | Routine observation beds after completed screening, kept separate from the positive-case isolation room and the old warehouse isolation area. | (2, 0) | `medical` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_isolation_room` | `lg_screen_detail` | Screening point isolation observation room | A separate room housing the isolation observation facility for R2 positive cases, not shared with the R3 four routine observers. | (2, -1) | `isolation` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `holding_medical_corner` | `slum_detail` | Containment Point Medical Approach Area | The open ground at the edge of the containment area where medical procedures can be performed; does not mean treatment authorization has been obtained. | (-2, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `holding_yard` | `slum_detail` | South Yard of the Containment Point | The yard extending inside the containment point; no additional prisoners are held here. | (-1, 3) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `slum_south_lane` | `slum_detail` | Southern residential cross alley | A cross alley connecting the fronts of the southern residences. | (0, 3) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_south_housing` | `slum_detail` | Low-rise residence in the south | A residential space in the southern living block; the number of newly added residences is not written into the search requirements. | (1, 3) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `ruin_back_lane` | `slum_detail` | North Approach Alley of the Dilapidated Buildings | The approach path on the north side of the dilapidated building block; it does not lead into the water tower cellar. | (3, 0) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `ruin_east_court` | `slum_detail` | Empty yard on the east side of the dilapidated building | The existing empty yard outside the dilapidated building does not indicate that this round of shelling has occurred. | (4, 0) | `ruins` | `["environment"]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `ruin_a_landing` | `slum_detail` | Dilapidated Building A Side Stairway Platform | The approach platform of the building's side stairway; real movement to the rooftop is still required. | (1, 4) | `ruins` | `["environment"]` | true / true | `Assets/terrain/Ark/ruins.json` |
| `slum_far_south` | `slum_detail` | Residential branch alley at the southern end | A branch alley continuing the extension of the southern residential area. | (0, 4) | `alley` | `["environment"]` | true / true | `Assets/terrain/Ark/alley.json` |
| `slum_common_hall` | `slum_detail` | Shared entrance hall at the southern end | Shared entrance hall of residential buildings; no new named objects requiring search are added. | (-1, 4) | `slum` | `["environment"]` | true / true | `Assets/terrain/Ark/slum.json` |
| `lg_north_wallwalk` | `lungmen` | Inner Wall Edge at the North Entrance | The approach space inside the walls within the north entrance, not leading to the out-of-city detour trail. | (-1, 0) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_west_road` | `lungmen` | Urban Side Road West of the Lungmen Guard Department | The road connecting the service facilities in the western part of the city. | (-1, 1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_west_housing` | `lungmen` | Western Residential Block | The residential block west of the liaison office. | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_south_road` | `lungmen` | Southern Public Service Road | The urban road south of the liaison office. | (0, 3) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_medical_backstreet` | `lungmen` | Street East of the Liaison Office | The east-side street between the Lungmen Guard Department and the liaison office. | (1, 2) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `lg_civic_east` | `lungmen` | Eastern public service block | Public service block east of headquarters and south of the dock. | (2, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_port_front` | `lungmen` | East Dock Waterfront Street | The waterfront street on the outer edge of the dock. | (3, 1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `lg_waterfront` | `lungmen` | East Bank Embankment-Top Road | The embankment-top road along the dock waterfront; does not represent a water-crossing route. | (3, 0) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_harbor_water` | `lungmen` | Water surface outside the dock | Non-walkable water surface outside the dock, only completing the waterfront geographic environment. | (4, 0) | `water` | `["environment"]` | true / false | `Assets/terrain/Ark/river.json` |
| `lg_east_road` | `lungmen` | Eastern embankment approach road | Approach space of the road on the east side of the city and the underground pipeline entrance. | (3, -1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_northeast_court` | `lungmen` | Northeast Block Open Ground | The open ground used for daily passage in the northeast block. | (2, -1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_market_backstreet` | `lungmen` | Street North of the Morning Market | The in-city street on the north side of the morning market, not connected to the out-of-city detour trail. | (1, -1) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `lg_commuter_street` | `lungmen` | Western commuter street | Street connecting the western residential area with the public service area. | (-2, 1) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `lg_civic_plaza` | `lungmen` | Southern public plaza | A plaza south of the city's public service area, with no pre-set gatherings or unrest. | (1, 3) | `plaza` | `["environment"]` | true / true | `Assets/terrain/Ark/plaza.json` |
| `lg_office_rear` | `lungmen` | Public Service Back Street | The street behind the eastern public buildings. | (2, 3) | `street` | `["environment"]` | true / true | `Assets/terrain/Ark/street.json` |
| `lg_wharf_approach` | `lungmen` | Southern Dock Approach Road | The southern approach road from the city toward the dock; does not mean the plainclothes officers have carried out the surveillance order. | (3, 2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_screen_registration` | `lg_screen_detail` | Screening registration anteroom | Registration anteroom beside the entrance; no pre-placed subjects have been registered. | (-1, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_screen_queue` | `lg_screen_detail` | Screening entrance waiting apron | Waiting apron outside the entrance, with no increase in the number of people waiting. | (0, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_screen_medical_store` | `lg_screen_detail` | Screening medical preparation room | Medical preparation space beside the screening passage; no pre-placed reagents have been stocked up. | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_screen_staff_access` | `lg_screen_detail` | Medical staff internal passage | Internal passage leading from the medical staff area to the isolation observation room. | (2, -2) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_screen_sampling` | `lg_screen_detail` | Sampling side room | Sampling room beside the observation space; it does not automatically complete any testing. | (3, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_screen_wash` | `lg_screen_detail` | Screening cleaning room | Cleaning space near the routine observation area. | (3, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_observation_corridor` | `lg_screen_detail` | Routine observation rear corridor | The corridor behind the routine observation area, distinguished from the old warehouse isolation area activated later. | (2, 1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_observation_court` | `lg_screen_detail` | Observation-area outer yard | Outer yard of the routine observation area, with no new patient transfer requests added. | (3, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_hq_entry` | `lg_hq_detail` | Lungmen Guard Department Main Gate Forecourt | The detail entry for the Lungmen Guard Department as a whole, leading only to the forecourt in front of the main gate. | (0, 0) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_hq_lobby` | `lg_hq_detail` | Lungmen Guard Department Entrance Hall | The entrance hall behind the main gate, with the actual entrance preserved between interior and exterior spaces. | (1, 0) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_hq_duty_room` | `lg_hq_detail` | Lungmen Guard Department Duty Room | The workspace of the on-duty inspector; no meetings are pre-arranged. | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_hq_briefing` | `lg_hq_detail` | Inspector Team Briefing Room | A briefing room where the map can be unfolded and discussions held; no new decision events are added. | (2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_hq_dispatch` | `lg_hq_detail` | Lungmen Guard Department Dispatch Room | A room within headquarters used for daily dispatching. | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_hq_records` | `lg_hq_detail` | Documents and Records Counter | An indoor counter for processing documents; it does not mean a pass has already been issued. | (1, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_hq_yard` | `lg_hq_detail` | Lungmen Guard Department Inner Courtyard | A circulation space in the headquarters courtyard; no additional personnel or equipment are pre-placed. | (0, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_hq_service` | `lg_hq_detail` | Lungmen Guard Department Logistics Corridor | An internal walkway behind the briefing room and the documents counter. | (2, 1) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_dock_entry` | `lg_dock_detail` | East Dock outer area | The detail entrance to East Dock as a whole, located outside the loading yard. | (0, 0) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_dock_access` | `lg_dock_detail` | Dock entrance passage | The access space for entering the dock from the outer area. | (1, 0) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_dock_apron` | `lg_dock_detail` | Dock loading floor | A waterfront floor for loading operations, with no new cargo placed. | (2, 0) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_dock_shed` | `lg_dock_detail` | Dock cargo shed | A cargo shed beside the loading floor, indicating no searches have been performed. | (1, 1) | `warehouse` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_dock_office` | `lg_dock_detail` | Dock management room | A room used for dock management, adding no story characters. | (0, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_dock_quay` | `lg_dock_detail` | Waterfront shore edge | The shore edge outside the loading floor, ending at the water surface. | (3, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_dock_basin` | `lg_dock_detail` | Dock berth water surface | Non-walkable water surface at the waterfront berths, adding no transport ships. | (3, -1) | `water` | `["environment"]` | true / false | `Assets/terrain/Ark/river.json` |
| `lg_dock_service` | `lg_dock_detail` | Dock logistics side path | A service passage behind the loading area, available for movement within the scene. | (2, 1) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_pipe_entry` | `lg_pipeline_detail` | Underground pipeline inspection hatch | Detail entry for the underground pipeline as a whole, located at the ground-level inspection hatch. | (0, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_pipe_stairs` | `lg_pipeline_detail` | Inspection hatch descending stairway | The stairway leading from the inspection hatch down into the pipeline walkway. | (1, 0) | `corridor` | `["environment"]` | true / true | `Assets/terrain/Ark/corridor.json` |
| `lg_pipe_walk` | `lg_pipeline_detail` | Pipeline inspection walkway | The inspection walkway laid along the pipeline; it does not automatically complete the gate check. | (2, 0) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `lg_pipe_gate` | `lg_pipeline_detail` | Underground gate post | The inspection post where the gate is located; passage status and check results are not substituted by the tile name. | (2, -1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `lg_pipe_sump` | `lg_pipeline_detail` | Pipeline sump pit edge | The edge of the sump pit alongside the inspection walkway, not a traversable water crossing. | (1, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `lg_pipe_service` | `lg_pipeline_detail` | Pipeline equipment annex | The equipment annex beside the gate, with no additional usable tool objects added. | (3, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `water_tower__water_cellar_interior` | `water_tower` | `water_cellar_interior` | `door` | Water tower cellar entrance | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `water_tower__slum_south` | `water_tower` | `slum_south` | `road` | South advance route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_south__ruin_block` | `slum_south` | `ruin_block` | `road` | South advance route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `ruin_block__ruin_a_entry` | `ruin_block` | `ruin_a_entry` | `road` | South advance route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `ruin_a_entry__ruin_a_roof` | `ruin_a_entry` | `ruin_a_roof` | `stairs` | Upward route of Dilapidated Building A | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `ruin_block__ruin_b_entry` | `ruin_block` | `ruin_b_entry` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `ruin_b_entry__ruin_b_roof` | `ruin_b_entry` | `ruin_b_roof` | `stairs` | Upward route of Dilapidated Building B | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_south__slum_house` | `slum_south` | `slum_house` | `road` | House-by-house search and shelter route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_house__holding_point` | `slum_house` | `holding_point` | `road` | House-by-house search and shelter route | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_south__slum_house_b` | `slum_south` | `slum_house_b` | `door` | Another residential entrance | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_school_lane__slum_house` | `slum_school_lane` | `slum_house` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `slum_school_lane__holding_point` | `slum_school_lane` | `holding_point` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_gate__lg_market` | `lg_gate` | `lg_market` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_market__lg_hq` | `lg_market` | `lg_hq` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_hq__lg_liaison` | `lg_hq` | `lg_liaison` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_liaison__lg_screen` | `lg_liaison` | `lg_screen` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_screen__lg_gate` | `lg_screen` | `lg_gate` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_hq__lg_screen` | `lg_hq` | `lg_screen` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_hq__lg_dock` | `lg_hq` | `lg_dock` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_hq__lg_pipeline` | `lg_hq` | `lg_pipeline` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_screen__lg_screen_entry` | `lg_screen` | `lg_screen_entry` | `detail` | Detail entry for the overall area | The screening point switches entirely to the entrance, recheck, and observation spaces. | `["area_refinement"]` | true / true |
| `lg_screen_entry__lg_screening_lane` | `lg_screen_entry` | `lg_screening_lane` | `door` | Screening and observation passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_screening_lane__lg_observation_room` | `lg_screening_lane` | `lg_observation_room` | `door` | Screening and observation passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_screening_lane__lg_isolation_room` | `lg_screening_lane` | `lg_isolation_room` | `door` | Independent isolation observation room door | The screening passage leads to the independent isolation room, separated from the routine observation room entrance. | `[]` | true / true |
| `holding_medical_corner__holding_point` | `holding_point` | `holding_medical_corner` | `road` | Detention point medical approach area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `holding_medical_corner__slum_tenement_hall` | `slum_tenement_hall` | `holding_medical_corner` | `road` | Detention point medical approach area connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `holding_yard__holding_point` | `holding_point` | `holding_yard` | `road` | Detention point southern yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `holding_yard__holding_medical_corner` | `holding_medical_corner` | `holding_yard` | `road` | Detention point southern yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_south_lane__slum_house` | `slum_house` | `slum_south_lane` | `road` | Southern housing cross-alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_south_lane__holding_yard` | `holding_yard` | `slum_south_lane` | `road` | Southern housing cross-alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_south_lane__slum_house_b` | `slum_house_b` | `slum_south_lane` | `road` | Southern housing cross-alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_south_housing__slum_house_b` | `slum_house_b` | `slum_south_housing` | `door` | Southern low-rise housing connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_south_housing__slum_south_lane` | `slum_south_lane` | `slum_south_housing` | `road` | Southern low-rise housing connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `ruin_back_lane__ruin_b_entry` | `ruin_b_entry` | `ruin_back_lane` | `road` | North side approach alley connection of the dilapidated building | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `ruin_back_lane__ruin_block` | `ruin_block` | `ruin_back_lane` | `road` | North side approach alley connection of the dilapidated building | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `ruin_east_court__ruin_back_lane` | `ruin_back_lane` | `ruin_east_court` | `road` | East side open yard connection of the dilapidated building | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `ruin_east_court__ruin_b_entry` | `ruin_b_entry` | `ruin_east_court` | `road` | East side open yard connection of the dilapidated building | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `ruin_a_landing__ruin_a_roof` | `ruin_a_roof` | `ruin_a_landing` | `stairs` | Side-stair platform connection of Dilapidated Building A | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `ruin_a_landing__slum_south_housing` | `slum_south_housing` | `ruin_a_landing` | `stairs` | Side-stair platform connection of Dilapidated Building A | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_far_south__slum_south_lane` | `slum_south_lane` | `slum_far_south` | `road` | South end residential side alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_far_south__slum_south_housing` | `slum_south_housing` | `slum_far_south` | `road` | South end residential side alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_far_south__ruin_a_landing` | `ruin_a_landing` | `slum_far_south` | `road` | South end residential side alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_common_hall__holding_yard` | `holding_yard` | `slum_common_hall` | `door` | South end shared entrance hall connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `slum_common_hall__slum_far_south` | `slum_far_south` | `slum_common_hall` | `door` | South end shared entrance hall connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_north_wallwalk__lg_gate` | `lg_gate` | `lg_north_wallwalk` | `road` | city wall inner edge at the north entrance connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_west_road__lg_north_wallwalk` | `lg_north_wallwalk` | `lg_west_road` | `road` | West side urban side street connection of the Lungmen Guard Department | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_west_road__lg_screen` | `lg_screen` | `lg_west_road` | `road` | West side urban side street connection of the Lungmen Guard Department | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_west_housing__lg_west_road` | `lg_west_road` | `lg_west_housing` | `road` | West side residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_west_housing__lg_liaison` | `lg_liaison` | `lg_west_housing` | `road` | West side residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_south_road__lg_liaison` | `lg_liaison` | `lg_south_road` | `road` | South side public service road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_medical_backstreet__lg_liaison` | `lg_liaison` | `lg_medical_backstreet` | `road` | street on the east side of the liaison office connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_medical_backstreet__lg_hq` | `lg_hq` | `lg_medical_backstreet` | `road` | street on the east side of the liaison office connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_medical_backstreet__lg_south_road` | `lg_south_road` | `lg_medical_backstreet` | `road` | street on the east side of the liaison office connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_civic_east__lg_dock` | `lg_dock` | `lg_civic_east` | `road` | Eastern public service block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_civic_east__lg_medical_backstreet` | `lg_medical_backstreet` | `lg_civic_east` | `road` | Eastern public service block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_port_front__lg_dock` | `lg_dock` | `lg_port_front` | `road` | East Dock harbor-adjacent street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_port_front__lg_civic_east` | `lg_civic_east` | `lg_port_front` | `road` | East Dock harbor-adjacent street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_waterfront__lg_dock` | `lg_dock` | `lg_waterfront` | `road` | East bank embankment-top road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_waterfront__lg_pipeline` | `lg_pipeline` | `lg_waterfront` | `road` | East bank embankment-top road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_waterfront__lg_port_front` | `lg_port_front` | `lg_waterfront` | `road` | East bank embankment-top road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_harbor_water__lg_waterfront` | `lg_waterfront` | `lg_harbor_water` | `shore` | water surface outside the dock connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / false |
| `lg_harbor_water__lg_port_front` | `lg_port_front` | `lg_harbor_water` | `shore` | water surface outside the dock connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / false |
| `lg_east_road__lg_waterfront` | `lg_waterfront` | `lg_east_road` | `road` | eastern embankment approach road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_east_road__lg_pipeline` | `lg_pipeline` | `lg_east_road` | `road` | eastern embankment approach road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_northeast_court__lg_pipeline` | `lg_pipeline` | `lg_northeast_court` | `road` | northeast block open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_northeast_court__lg_market` | `lg_market` | `lg_northeast_court` | `road` | northeast block open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_northeast_court__lg_east_road` | `lg_east_road` | `lg_northeast_court` | `road` | northeast block open ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_market_backstreet__lg_gate` | `lg_gate` | `lg_market_backstreet` | `road` | street on the north side of the morning market connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_market_backstreet__lg_market` | `lg_market` | `lg_market_backstreet` | `road` | street on the north side of the morning market connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_market_backstreet__lg_northeast_court` | `lg_northeast_court` | `lg_market_backstreet` | `road` | street on the north side of the morning market connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_commuter_street__lg_north_wallwalk` | `lg_north_wallwalk` | `lg_commuter_street` | `road` | Western commuter street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_commuter_street__lg_west_road` | `lg_west_road` | `lg_commuter_street` | `road` | Western commuter street connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_civic_plaza__lg_south_road` | `lg_south_road` | `lg_civic_plaza` | `road` | Southern public plaza connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_civic_plaza__lg_medical_backstreet` | `lg_medical_backstreet` | `lg_civic_plaza` | `road` | Southern public plaza connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_civic_plaza__lg_civic_east` | `lg_civic_east` | `lg_civic_plaza` | `road` | Southern public plaza connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_office_rear__lg_civic_east` | `lg_civic_east` | `lg_office_rear` | `road` | Public service back alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_office_rear__lg_civic_plaza` | `lg_civic_plaza` | `lg_office_rear` | `road` | Public service back alley connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_wharf_approach__lg_port_front` | `lg_port_front` | `lg_wharf_approach` | `road` | South side approach road connection of the dock | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_wharf_approach__lg_civic_east` | `lg_civic_east` | `lg_wharf_approach` | `road` | South side approach road connection of the dock | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_wharf_approach__lg_office_rear` | `lg_office_rear` | `lg_wharf_approach` | `road` | South side approach road connection of the dock | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_registration__lg_screen_entry` | `lg_screen_entry` | `lg_screen_registration` | `door` | Screening registration anteroom connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_queue__lg_screen_entry` | `lg_screen_entry` | `lg_screen_queue` | `road` | Screening entrance waiting apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_queue__lg_screen_registration` | `lg_screen_registration` | `lg_screen_queue` | `road` | Screening entrance waiting apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_medical_store__lg_screening_lane` | `lg_screening_lane` | `lg_screen_medical_store` | `door` | Screening medical preparation room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_medical_store__lg_screen_queue` | `lg_screen_queue` | `lg_screen_medical_store` | `door` | Screening medical preparation room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_staff_access__lg_screen_medical_store` | `lg_screen_medical_store` | `lg_screen_staff_access` | `road` | Medical staff internal passage connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_staff_access__lg_isolation_room` | `lg_isolation_room` | `lg_screen_staff_access` | `door` | Medical staff internal passage connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_sampling__lg_isolation_room` | `lg_isolation_room` | `lg_screen_sampling` | `door` | Sampling side room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_wash__lg_observation_room` | `lg_observation_room` | `lg_screen_wash` | `door` | Screening cleaning room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_screen_wash__lg_screen_sampling` | `lg_screen_sampling` | `lg_screen_wash` | `door` | Screening cleaning room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_observation_corridor__lg_observation_room` | `lg_observation_room` | `lg_observation_corridor` | `door` | corridor after routine observation connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_observation_corridor__lg_screen_wash` | `lg_screen_wash` | `lg_observation_corridor` | `road` | corridor after routine observation connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_observation_court__lg_observation_corridor` | `lg_observation_corridor` | `lg_observation_court` | `road` | observation area outer yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_observation_court__lg_screen_wash` | `lg_screen_wash` | `lg_observation_court` | `door` | observation area outer yard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_entry__lg_hq` | `lg_hq` | `lg_hq_entry` | `detail` | Detail entry for the overall area | The front yard of the Lungmen Guard Department main gate is the interior layout entrance of the corresponding overall area and does not add an Graph level. | `["area_refinement"]` | true / true |
| `lg_hq_lobby__lg_hq_entry` | `lg_hq_entry` | `lg_hq_lobby` | `door` | Lungmen Guard Department entrance hall connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_duty_room__lg_hq_lobby` | `lg_hq_lobby` | `lg_hq_duty_room` | `door` | Lungmen Guard Department duty room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_briefing__lg_hq_lobby` | `lg_hq_lobby` | `lg_hq_briefing` | `door` | inspection team briefing room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_dispatch__lg_hq_duty_room` | `lg_hq_duty_room` | `lg_hq_dispatch` | `door` | Lungmen Guard Department dispatch room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_dispatch__lg_hq_briefing` | `lg_hq_briefing` | `lg_hq_dispatch` | `door` | Lungmen Guard Department dispatch room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_records__lg_hq_lobby` | `lg_hq_lobby` | `lg_hq_records` | `door` | documents and records window connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_records__lg_hq_briefing` | `lg_hq_briefing` | `lg_hq_records` | `door` | documents and records window connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_yard__lg_hq_lobby` | `lg_hq_lobby` | `lg_hq_yard` | `road` | Lungmen Guard Department inner courtyard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_yard__lg_hq_records` | `lg_hq_records` | `lg_hq_yard` | `road` | Lungmen Guard Department inner courtyard connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_service__lg_hq_records` | `lg_hq_records` | `lg_hq_service` | `road` | Lungmen Guard Department logistics passage connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_hq_service__lg_hq_briefing` | `lg_hq_briefing` | `lg_hq_service` | `door` | Lungmen Guard Department logistics passage connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_entry__lg_dock` | `lg_dock` | `lg_dock_entry` | `detail` | Detail entry for the overall area | The East Dock outer yard is the layout entrance of the corresponding overall area, without adding a Graph level. | `["area_refinement"]` | true / true |
| `lg_dock_access__lg_dock_entry` | `lg_dock_entry` | `lg_dock_access` | `road` | Dock entrance passage connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_apron__lg_dock_access` | `lg_dock_access` | `lg_dock_apron` | `road` | Dock loading apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_shed__lg_dock_access` | `lg_dock_access` | `lg_dock_shed` | `door` | dock cargo shed connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_shed__lg_dock_apron` | `lg_dock_apron` | `lg_dock_shed` | `door` | dock cargo shed connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_office__lg_dock_entry` | `lg_dock_entry` | `lg_dock_office` | `door` | Dock management room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_office__lg_dock_shed` | `lg_dock_shed` | `lg_dock_office` | `door` | Dock management room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_quay__lg_dock_apron` | `lg_dock_apron` | `lg_dock_quay` | `road` | Waterfront shore edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_basin__lg_dock_quay` | `lg_dock_quay` | `lg_dock_basin` | `shore` | Dock berth water surface connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / false |
| `lg_dock_basin__lg_dock_apron` | `lg_dock_apron` | `lg_dock_basin` | `shore` | Dock berth water surface connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / false |
| `lg_dock_service__lg_dock_shed` | `lg_dock_shed` | `lg_dock_service` | `road` | dock logistics side road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_service__lg_dock_apron` | `lg_dock_apron` | `lg_dock_service` | `road` | dock logistics side road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_dock_service__lg_dock_quay` | `lg_dock_quay` | `lg_dock_service` | `road` | dock logistics side road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_pipe_entry__lg_pipeline` | `lg_pipeline` | `lg_pipe_entry` | `detail` | Detail entry for the overall area | The underground pipeline inspection hatch is the entrance to the interior layout of the entire area and does not add a Graph tier. | `["area_refinement"]` | true / true |
| `lg_pipe_stairs__lg_pipe_entry` | `lg_pipe_entry` | `lg_pipe_stairs` | `stairs` | Inspection hatch downward stairway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_pipe_walk__lg_pipe_stairs` | `lg_pipe_stairs` | `lg_pipe_walk` | `road` | Pipeline inspection walkway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_pipe_gate__lg_pipe_walk` | `lg_pipe_walk` | `lg_pipe_gate` | `road` | Underground gate work post connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_pipe_sump__lg_pipe_stairs` | `lg_pipe_stairs` | `lg_pipe_sump` | `road` | Pipeline sump pit side connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_pipe_sump__lg_pipe_walk` | `lg_pipe_walk` | `lg_pipe_sump` | `road` | Pipeline sump pit side connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_pipe_service__lg_pipe_gate` | `lg_pipe_gate` | `lg_pipe_service` | `door` | Pipeline equipment branch room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_pipe_service__lg_pipe_walk` | `lg_pipe_walk` | `lg_pipe_service` | `door` | Pipeline equipment branch room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |

```mermaid
flowchart LR
  subgraph slum_detail ["slum details<br/>slum_detail"]
    G_water_cellar_interior{{"Water tower cellar<br/>water_cellar_interior<br/>(2, 0)"}}
    G_slum_south{{"Slum south alley entrance<br/>slum_south<br/>(1, 1)"}}
    G_ruin_block{{"Advance route between dilapidated buildings<br/>ruin_block<br/>(2, 1)"}}
    G_ruin_a_entry{{"Dilapidated Building A entrance<br/>ruin_a_entry<br/>(2, 2)"}}
    G_ruin_a_roof{{"Dilapidated Building A rooftop<br/>ruin_a_roof<br/>(2, 3)"}}
    G_ruin_b_entry{{"Dilapidated Building B entrance<br/>ruin_b_entry<br/>(3, 1)"}}
    G_ruin_b_roof{{"Dilapidated Building B rooftop<br/>ruin_b_roof<br/>(3, 2)"}}
    G_slum_house{{"Searched Residence A<br/>slum_house<br/>(0, 2)"}}
    G_slum_house_b{{"Search Residence B<br/>slum_house_b<br/>(1, 2)"}}
    G_holding_point{{"Temporary collection point<br/>holding_point<br/>(-1, 2)"}}
    G_holding_medical_corner{{"Containment Point Medical Approach Area<br/>holding_medical_corner<br/>(-2, 3)"}}
    G_holding_yard{{"Yard south of the collection point<br/>holding_yard<br/>(-1, 3)"}}
    G_slum_south_lane{{"Cross alley in the southern residential block<br/>slum_south_lane<br/>(0, 3)"}}
    G_slum_south_housing{{"Southern low-rise residential block<br/>slum_south_housing<br/>(1, 3)"}}
    G_ruin_back_lane{{"Approach alley north of the dilapidated building<br/>ruin_back_lane<br/>(3, 0)"}}
    G_ruin_east_court{{"Empty Yard East of the Dilapidated Building<br/>ruin_east_court<br/>(4, 0)"}}
    G_ruin_a_landing{{"Side staircase landing of Dilapidated Building A<br/>ruin_a_landing<br/>(1, 4)"}}
    G_slum_far_south{{"Southern residential side alley<br/>slum_far_south<br/>(0, 4)"}}
    G_slum_common_hall{{"Shared Entrance Hall, Southern End<br/>slum_common_hall<br/>(-1, 4)"}}
    G_water_tower{{"Under the old water tower (existing)<br/>water_tower<br/>(1, 0)"}}
    G_slum_school_lane{{"Slum near school edge (existing)<br/>slum_school_lane<br/>(0, 1)"}}
    G_slum_tenement_hall{{"Entrance hall of the southwest residential area (existing)<br/>slum_tenement_hall<br/>(-2, 2)"}}
  end
  subgraph lungmen ["Lungmen<br/>lungmen"]
    G_lg_gate{{"Lungmen north entrance<br/>lg_gate<br/>(0, 0)"}}
    G_lg_screen{{"Lungmen screening point<br/>lg_screen<br/>(0, 1)"}}
    G_lg_hq{{"Lungmen Guard Department<br/>lg_hq<br/>(1, 1)"}}
    G_lg_liaison{{"Rhodes Island Lungmen liaison office<br/>lg_liaison<br/>(0, 2)"}}
    G_lg_market{{"Lungmen morning market<br/>lg_market<br/>(1, 0)"}}
    G_lg_dock{{"Lungmen East Dock<br/>lg_dock<br/>(2, 1)"}}
    G_lg_pipeline{{"Lungmen underground pipeline<br/>lg_pipeline<br/>(2, 0)"}}
    G_lg_north_wallwalk{{"North entrance inner edge of city wall<br/>lg_north_wallwalk<br/>(-1, 0)"}}
    G_lg_west_road{{"City side street west of the Lungmen Guard Department<br/>lg_west_road<br/>(-1, 1)"}}
    G_lg_west_housing{{"Residential block on the west side<br/>lg_west_housing<br/>(-1, 2)"}}
    G_lg_south_road{{"Southern public service road<br/>lg_south_road<br/>(0, 3)"}}
    G_lg_medical_backstreet{{"Street east of the liaison office<br/>lg_medical_backstreet<br/>(1, 2)"}}
    G_lg_civic_east{{"Eastern public service block<br/>lg_civic_east<br/>(2, 2)"}}
    G_lg_port_front{{"Harbor-side street by the East Dock<br/>lg_port_front<br/>(3, 1)"}}
    G_lg_waterfront{{"East bank embankment-top road<br/>lg_waterfront<br/>(3, 0)"}}
    G_lg_harbor_water{{"Waters outside the dock<br/>lg_harbor_water<br/>(4, 0)"}}
    G_lg_east_road{{"Approach road on the eastern embankment<br/>lg_east_road<br/>(3, -1)"}}
    G_lg_northeast_court{{"Northeast District open ground<br/>lg_northeast_court<br/>(2, -1)"}}
    G_lg_market_backstreet{{"Street on the north side of the morning market<br/>lg_market_backstreet<br/>(1, -1)"}}
    G_lg_commuter_street{{"West commuter street<br/>lg_commuter_street<br/>(-2, 1)"}}
    G_lg_civic_plaza{{"Southern public plaza<br/>lg_civic_plaza<br/>(1, 3)"}}
    G_lg_office_rear{{"Public service back street<br/>lg_office_rear<br/>(2, 3)"}}
    G_lg_wharf_approach{{"Approach road south of the dock<br/>lg_wharf_approach<br/>(3, 2)"}}
  end
  subgraph lg_screen_detail ["Lungmen screening point details<br/>lg_screen_detail"]
    G_lg_screen_entry{{"Screening point entrance<br/>lg_screen_entry<br/>(0, 0)"}}
    G_lg_screening_lane{{"Screening passage<br/>lg_screening_lane<br/>(1, 0)"}}
    G_lg_observation_room{{"Routine observation room<br/>lg_observation_room<br/>(2, 0)"}}
    G_lg_isolation_room{{"Isolation observation room at the screening point<br/>lg_isolation_room<br/>(2, -1)"}}
    G_lg_screen_registration{{"Screening registration anteroom<br/>lg_screen_registration<br/>(-1, 0)"}}
    G_lg_screen_queue{{"Screening entrance waiting apron<br/>lg_screen_queue<br/>(0, -1)"}}
    G_lg_screen_medical_store{{"Screening Medical Preparation Room<br/>lg_screen_medical_store<br/>(1, -1)"}}
    G_lg_screen_staff_access{{"Medical internal passage<br/>lg_screen_staff_access<br/>(2, -2)"}}
    G_lg_screen_sampling{{"Sampling side room<br/>lg_screen_sampling<br/>(3, -1)"}}
    G_lg_screen_wash{{"Screening and cleaning room<br/>lg_screen_wash<br/>(3, 0)"}}
    G_lg_observation_corridor{{"Corridor After Routine Observation<br/>lg_observation_corridor<br/>(2, 1)"}}
    G_lg_observation_court{{"Observation area outer yard<br/>lg_observation_court<br/>(3, 1)"}}
  end
  subgraph lg_hq_detail ["Lungmen Guard Department details<br/>lg_hq_detail"]
    G_lg_hq_entry{{"Lungmen Guard Department front gate plaza<br/>lg_hq_entry<br/>(0, 0)"}}
    G_lg_hq_lobby{{"Guard Department entrance hall<br/>lg_hq_lobby<br/>(1, 0)"}}
    G_lg_hq_duty_room{{"Guard Department Duty Room<br/>lg_hq_duty_room<br/>(1, -1)"}}
    G_lg_hq_briefing{{"Inspector team briefing room<br/>lg_hq_briefing<br/>(2, 0)"}}
    G_lg_hq_dispatch{{"Lungmen Guard Department dispatch room<br/>lg_hq_dispatch<br/>(2, -1)"}}
    G_lg_hq_records{{"Documents and records window<br/>lg_hq_records<br/>(1, 1)"}}
    G_lg_hq_yard{{"Lungmen Guard Department inner courtyard<br/>lg_hq_yard<br/>(0, 1)"}}
    G_lg_hq_service{{"Lungmen Guard Department logistics corridor<br/>lg_hq_service<br/>(2, 1)"}}
  end
  subgraph lg_dock_detail ["Lungmen East Dock details<br/>lg_dock_detail"]
    G_lg_dock_entry{{"East Dock outer yard<br/>lg_dock_entry<br/>(0, 0)"}}
    G_lg_dock_access{{"Dock entry passage<br/>lg_dock_access<br/>(1, 0)"}}
    G_lg_dock_apron{{"Dock loading apron<br/>lg_dock_apron<br/>(2, 0)"}}
    G_lg_dock_shed{{"Dock cargo shed<br/>lg_dock_shed<br/>(1, 1)"}}
    G_lg_dock_office{{"Dock management office<br/>lg_dock_office<br/>(0, 1)"}}
    G_lg_dock_quay{{"Waterfront shore edge<br/>lg_dock_quay<br/>(3, 0)"}}
    G_lg_dock_basin{{"Dock berth water surface<br/>lg_dock_basin<br/>(3, -1)"}}
    G_lg_dock_service{{"Logistics side road at the dock<br/>lg_dock_service<br/>(2, 1)"}}
  end
  subgraph lg_pipeline_detail ["Lungmen underground pipeline details<br/>lg_pipeline_detail"]
    G_lg_pipe_entry{{"Underground pipeline inspection hatch<br/>lg_pipe_entry<br/>(0, 0)"}}
    G_lg_pipe_stairs{{"Stairway descending from the inspection hatch<br/>lg_pipe_stairs<br/>(1, 0)"}}
    G_lg_pipe_walk{{"Pipeline inspection walkway<br/>lg_pipe_walk<br/>(2, 0)"}}
    G_lg_pipe_gate{{"Underground gate station<br/>lg_pipe_gate<br/>(2, -1)"}}
    G_lg_pipe_sump{{"Pipeline sump edge<br/>lg_pipe_sump<br/>(1, 1)"}}
    G_lg_pipe_service{{"Pipeline equipment branch room<br/>lg_pipe_service<br/>(3, -1)"}}
  end
  G_water_tower ---|door| G_water_cellar_interior
  G_water_tower ---|road| G_slum_south
  G_slum_south ---|road| G_ruin_block
  G_ruin_block ---|road| G_ruin_a_entry
  G_ruin_a_entry ---|stairs| G_ruin_a_roof
  G_ruin_block ---|road| G_ruin_b_entry
  G_ruin_b_entry ---|stairs| G_ruin_b_roof
  G_slum_south ---|road| G_slum_house
  G_slum_house ---|road| G_holding_point
  G_slum_south ---|door| G_slum_house_b
  G_slum_school_lane ---|road| G_slum_house
  G_slum_school_lane ---|road| G_holding_point
  G_lg_gate ---|road| G_lg_market
  G_lg_market ---|road| G_lg_hq
  G_lg_hq ---|road| G_lg_liaison
  G_lg_liaison ---|road| G_lg_screen
  G_lg_screen ---|road| G_lg_gate
  G_lg_hq ---|road| G_lg_screen
  G_lg_hq ---|road| G_lg_dock
  G_lg_hq ---|road| G_lg_pipeline
  G_lg_screen ---|detail| G_lg_screen_entry
  G_lg_screen_entry ---|door| G_lg_screening_lane
  G_lg_screening_lane ---|door| G_lg_observation_room
  G_lg_screening_lane ---|door| G_lg_isolation_room
  G_holding_point ---|road| G_holding_medical_corner
  G_slum_tenement_hall ---|road| G_holding_medical_corner
  G_holding_point ---|road| G_holding_yard
  G_holding_medical_corner ---|road| G_holding_yard
  G_slum_house ---|road| G_slum_south_lane
  G_holding_yard ---|road| G_slum_south_lane
  G_slum_house_b ---|road| G_slum_south_lane
  G_slum_house_b ---|door| G_slum_south_housing
  G_slum_south_lane ---|road| G_slum_south_housing
  G_ruin_b_entry ---|road| G_ruin_back_lane
  G_ruin_block ---|road| G_ruin_back_lane
  G_ruin_back_lane ---|road| G_ruin_east_court
  G_ruin_b_entry ---|road| G_ruin_east_court
  G_ruin_a_roof ---|stairs| G_ruin_a_landing
  G_slum_south_housing ---|stairs| G_ruin_a_landing
  G_slum_south_lane ---|road| G_slum_far_south
  G_slum_south_housing ---|road| G_slum_far_south
  G_ruin_a_landing ---|road| G_slum_far_south
  G_holding_yard ---|door| G_slum_common_hall
  G_slum_far_south ---|door| G_slum_common_hall
  G_lg_gate ---|road| G_lg_north_wallwalk
  G_lg_north_wallwalk ---|road| G_lg_west_road
  G_lg_screen ---|road| G_lg_west_road
  G_lg_west_road ---|road| G_lg_west_housing
  G_lg_liaison ---|road| G_lg_west_housing
  G_lg_liaison ---|road| G_lg_south_road
  G_lg_liaison ---|road| G_lg_medical_backstreet
  G_lg_hq ---|road| G_lg_medical_backstreet
  G_lg_south_road ---|road| G_lg_medical_backstreet
  G_lg_dock ---|road| G_lg_civic_east
  G_lg_medical_backstreet ---|road| G_lg_civic_east
  G_lg_dock ---|road| G_lg_port_front
  G_lg_civic_east ---|road| G_lg_port_front
  G_lg_dock ---|road| G_lg_waterfront
  G_lg_pipeline ---|road| G_lg_waterfront
  G_lg_port_front ---|road| G_lg_waterfront
  G_lg_waterfront ---|shore| G_lg_harbor_water
  G_lg_port_front ---|shore| G_lg_harbor_water
  G_lg_waterfront ---|road| G_lg_east_road
  G_lg_pipeline ---|road| G_lg_east_road
  G_lg_pipeline ---|road| G_lg_northeast_court
  G_lg_market ---|road| G_lg_northeast_court
  G_lg_east_road ---|road| G_lg_northeast_court
  G_lg_gate ---|road| G_lg_market_backstreet
  G_lg_market ---|road| G_lg_market_backstreet
  G_lg_northeast_court ---|road| G_lg_market_backstreet
  G_lg_north_wallwalk ---|road| G_lg_commuter_street
  G_lg_west_road ---|road| G_lg_commuter_street
  G_lg_south_road ---|road| G_lg_civic_plaza
  G_lg_medical_backstreet ---|road| G_lg_civic_plaza
  G_lg_civic_east ---|road| G_lg_civic_plaza
  G_lg_civic_east ---|road| G_lg_office_rear
  G_lg_civic_plaza ---|road| G_lg_office_rear
  G_lg_port_front ---|road| G_lg_wharf_approach
  G_lg_civic_east ---|road| G_lg_wharf_approach
  G_lg_office_rear ---|road| G_lg_wharf_approach
  G_lg_screen_entry ---|door| G_lg_screen_registration
  G_lg_screen_entry ---|road| G_lg_screen_queue
  G_lg_screen_registration ---|road| G_lg_screen_queue
  G_lg_screening_lane ---|door| G_lg_screen_medical_store
  G_lg_screen_queue ---|door| G_lg_screen_medical_store
  G_lg_screen_medical_store ---|road| G_lg_screen_staff_access
  G_lg_isolation_room ---|door| G_lg_screen_staff_access
  G_lg_isolation_room ---|door| G_lg_screen_sampling
  G_lg_observation_room ---|door| G_lg_screen_wash
  G_lg_screen_sampling ---|door| G_lg_screen_wash
  G_lg_observation_room ---|door| G_lg_observation_corridor
  G_lg_screen_wash ---|road| G_lg_observation_corridor
  G_lg_observation_corridor ---|road| G_lg_observation_court
  G_lg_screen_wash ---|door| G_lg_observation_court
  G_lg_hq ---|detail| G_lg_hq_entry
  G_lg_hq_entry ---|door| G_lg_hq_lobby
  G_lg_hq_lobby ---|door| G_lg_hq_duty_room
  G_lg_hq_lobby ---|door| G_lg_hq_briefing
  G_lg_hq_duty_room ---|door| G_lg_hq_dispatch
  G_lg_hq_briefing ---|door| G_lg_hq_dispatch
  G_lg_hq_lobby ---|door| G_lg_hq_records
  G_lg_hq_briefing ---|door| G_lg_hq_records
  G_lg_hq_lobby ---|road| G_lg_hq_yard
  G_lg_hq_records ---|road| G_lg_hq_yard
  G_lg_hq_records ---|road| G_lg_hq_service
  G_lg_hq_briefing ---|door| G_lg_hq_service
  G_lg_dock ---|detail| G_lg_dock_entry
  G_lg_dock_entry ---|road| G_lg_dock_access
  G_lg_dock_access ---|road| G_lg_dock_apron
  G_lg_dock_access ---|door| G_lg_dock_shed
  G_lg_dock_apron ---|door| G_lg_dock_shed
  G_lg_dock_entry ---|door| G_lg_dock_office
  G_lg_dock_shed ---|door| G_lg_dock_office
  G_lg_dock_apron ---|road| G_lg_dock_quay
  G_lg_dock_quay ---|shore| G_lg_dock_basin
  G_lg_dock_apron ---|shore| G_lg_dock_basin
  G_lg_dock_shed ---|road| G_lg_dock_service
  G_lg_dock_apron ---|road| G_lg_dock_service
  G_lg_dock_quay ---|road| G_lg_dock_service
  G_lg_pipeline ---|detail| G_lg_pipe_entry
  G_lg_pipe_entry ---|stairs| G_lg_pipe_stairs
  G_lg_pipe_stairs ---|road| G_lg_pipe_walk
  G_lg_pipe_walk ---|road| G_lg_pipe_gate
  G_lg_pipe_stairs ---|road| G_lg_pipe_sump
  G_lg_pipe_walk ---|road| G_lg_pipe_sump
  G_lg_pipe_gate ---|door| G_lg_pipe_service
  G_lg_pipe_walk ---|door| G_lg_pipe_service
```

## Round 3

This round reveals Chernobog's eastern city exit and the outskirts roads, abandoned farmland, woodland belts, and slopes, unfolds the interior of the farm station and barn, and completes the temporary checkpoint outside Lungmen city, the impound lot approach space, the old warehouse isolation area, and the perimeter of the engine heat exhaust facilities. Later rounds' additions only list new plots and new Connection; the identities and states of existing locations are carried over from the previous round.

The three vantage points designated by the map circles retain the sightline:heat_tower label; other background ridges do not become new observation points, and line of sight does not create walking connections. The farm station main house remains in the same position before and after the explosion; the damage from this round is not written into the terrain at Round initialization; vehicle tracks, seized evidence, and completed alert duty must still have genuine event evidence. Two kilometers northeast of the farm station, two kilometers outside the city, and two kilometers around the explosion point are Input text scopes, not converted from their respective local q/r or cell_size. All ancillary rooms on the inner side of the isolation area are entered through the guard's doorway, and no alternate route bypassing the entrance is created.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `chernobog` | `chernobog_graph` | Chernobog | Overview of Chernobog's main urban district and city boundary: North Gate, West Gate, industrial belt, Central Avenue, plaza, hospital, school, outpost, control tower, and adjacent residential blocks and the ring road; the overall area's internal layout is expanded via detail. | `1.9` | `null` | `east_exit`, `city_east_belt`, `city_east_staging`, `city_southeast_housing` |
| `east_outskirts` | `chernobog_graph` | Eastern outskirts of Chernobog | The roads, abandoned farmland, woodland belts, and ridge on the eastern outskirts of Chernobog, including the farm station, the barn in the northeast woodland, three marked observation points, and the alert perimeter; other sloped terrain adds no line-of-sight or evidence requirements, and kilometer distances are not converted from local coordinates. | `1.9` | `null` | `east_junction_1`, `east_junction_2`, `east_junction_3`, `forest_trail`, `farm_station`, `barn`, `exhaust_view`, `viewpoint_two`, `viewpoint_three`, `farm_cordon_west`, `farm_cordon_south`, `farm_cordon_east`, `farm_cordon_north`, `east_north_ridge`, `east_north_grove`, `east_high_plateau`, `east_forest_north`, `east_forest_upper`, `east_trail_grove`, `east_barn_court`, `east_wood_edge`, `east_ridge_tip`, `east_lowland`, `east_field_edge`, `east_drain_field`, `east_south_terrace`, `east_south_field`, `east_far_south`, `east_southwest_field`, `east_west_field`, `east_west_approach`, `east_west_ridge`, `east_dry_channel`, `east_southwest_path` |
| `farm_detail` | `chernobog_graph` | Abandoned farm station details | Detailing the farm station as a whole: entrance, main house and corner, storage and tool rooms, old greenhouse, outer yard, experimental field, drainage ditch, and eastern shrubs; the same location identity is retained before and after the explosion. | `1.6` | `null` | `farm_entry`, `farm_room`, `farm_corner`, `farm_yard`, `farm_drain`, `farm_bush_east`, `farm_rear_yard`, `farm_tool_room`, `farm_store_room`, `farm_greenhouse_base`, `farm_pump_edge`, `farm_south_yard`, `farm_field_row`, `farm_east_hedge`, `farm_drain_crossing` |
| `barn_detail` | `chernobog_graph` | Abandoned barn details | Refine the barn as a whole: the open ground before the door, the loading-side apron, interior floor, aisles and storage space, the crossbeam inspection position, and the ladder platform; no new traces or personnel added to environmental spaces. | `1.6` | `null` | `barn_entry`, `barn_floor`, `barn_beam`, `barn_forecourt`, `barn_loading`, `barn_side_aisle`, `barn_storage`, `barn_rear_space`, `barn_loft_landing`, `barn_service_aisle`, `barn_field_margin` |
| `lungmen` | `chernobog_graph` | Lungmen | Overview of the Lungmen city and the northern city boundary: the north entrance, Lungmen Guard Department, liaison office, market, screening point, East Dock, and underground pipeline, supplemented by residential blocks, waterfront side roads, and the outside-the-city checkpoint space revealed round by round. | `1.9` | `null` | `lg_north_road`, `lg_outpost2`, `lg_bypass`, `lg_impound`, `lg_outer_west_approach`, `lg_outer_west_shoulder`, `lg_outer_north_approach`, `lg_bypass_outer`, `lg_impound_yard`, `lg_impound_office` |
| `lg_outpost_detail` | `chernobog_graph` | Temporary checkpoint outside the city details | Detail the overall temporary checkpoint outside the city: barricade approach, inspection ground, waiting and detention areas, vehicle inspection, duty room, and separate questioning room; kept separate from the impound lot and screening point. | `1.6` | `null` | `outpost2_approach`, `outpost2_yard`, `outpost2_question_room`, `outpost2_inspection`, `outpost2_waiting`, `outpost2_office`, `outpost2_barrier_approach`, `outpost2_aid_room`, `outpost2_vehicle_check`, `outpost2_service_yard` |
| `lg_screen_detail` | `chernobog_graph` | Lungmen screening point details | Detail the overall screening point: waiting and registration, screening corridor, sampling and medical area, isolation observation and routine observation spaces, plus the old warehouse isolation area activated later; different patient destinations remain separate. | `1.6` | `null` | `lg_quarantine_door`, `lg_quarantine`, `lg_quarantine_anteroom`, `lg_quarantine_wash`, `lg_quarantine_outer_yard`, `lg_quarantine_service`, `lg_quarantine_store` |
| `industrial_detail` | `chernobog_graph` | Industrial Zone Engine Maintenance Space | Detailed breakdown of the Industrial Zone engine maintenance space: maintenance workshop, tool storage, inspection corridor, three generator units, backup power, power distribution and cooling facilities, control zone, and the heat exhaust tower's outer perimeter revealed turn by turn. | `1.6` | `null` | `heat_tower`, `heat_tower_service`, `heat_tower_frame`, `heat_tower_platform` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `east_exit` | `chernobog` | Eastern city exit of Chernobog | The military police search team and the Rhodes Island reconnaissance team head to the exit position on the eastern outskirts. | (2, 0) | `exit` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `east_junction_1` | `east_outskirts` | First intersection on the outskirts | One of the three intersections marked when the reconnaissance team withdrew the way it came. | (0, 0) | `junction` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `east_junction_2` | `east_outskirts` | Second intersection on the outskirts | The intersection branching toward the farm station, also one of the return-trip markers. | (1, 0) | `junction` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `east_junction_3` | `east_outskirts` | Third intersection on the outskirts | The intersection connecting to the forest trail, also one of the return-trip markers. | (2, 0) | `junction` | `[]` | true / true | `Assets/terrain/Ark/road.json` |
| `forest_trail` | `east_outskirts` | Forest trail northeast of the farm station | The frequently trodden path in the woodland two kilometers northeast of the farm station in the original text; this textual distance is not derived from local q/r. | (2, -1) | `forest_path` | `["input:northeast_two_km"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `farm_station` | `east_outskirts` | Abandoned farm station | The farm station grounds as a whole; its details include the main house, yard, and furrow irrigation, while the surrounding alert perimeter belongs to this first-level outskirts area. | (1, 1) | `farm` | `[]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `barn` | `east_outskirts` | Abandoned barn | The barn tracked along the forest trail, located northeast of the farm station. | (3, -1) | `barn` | `[]` | true / true | `Assets/terrain/Ark/warehouse.json` |
| `exhaust_view` | `east_outskirts` | First outskirt vantage point | One of the observation points circled on the half map; it has direct line of sight to heat_tower; line of sight is not a traversable Connection. | (0, -1) | `high_ground` | `["sightline:heat_tower"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `viewpoint_two` | `east_outskirts` | Second outskirts vantage point | The second marked observation vantage point, with a direct line of sight to heat_tower; this round's search team is not required to visit it. | (1, -2) | `high_ground` | `["sightline:heat_tower"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `viewpoint_three` | `east_outskirts` | Third outskirts vantage point | The third marked observation vantage point, with a direct line of sight to heat_tower; this round's search team is not required to visit it. | (2, -2) | `high_ground` | `["sightline:heat_tower"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `farm_cordon_west` | `east_outskirts` | Alert zone on the west side outside the explosion site | Expression for the west side of the two-kilometer alert perimeter around the explosion site; not a requirement for the number of new fixed sentry positions. | (0, 1) | `perimeter` | `["scope:two_km"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_cordon_south` | `east_outskirts` | Alert zone on the south side outside the explosion site | Expression for the south side of the two-kilometer alert perimeter around the explosion site. | (1, 2) | `perimeter` | `["scope:two_km"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_cordon_east` | `east_outskirts` | Alert zone east of the blast point perimeter | An eastern expression of the two-kilometer alert range around the blast point. | (2, 1) | `perimeter` | `["scope:two_km"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_cordon_north` | `east_outskirts` | Alert zone on the north side outside the explosion site | Expression for the north side of the two-kilometer alert perimeter around the explosion site. | (1, -1) | `perimeter` | `["scope:two_km"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_entry` | `farm_detail` | farm station entrance | Entry point for the overall details of the farm station grounds. | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_room` | `farm_detail` | Farm station main house and its remains | The main house where the temporary stronghold facilities are located; the post-explosion damage and rubble search retain the same location identity. | (1, 0) | `building` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `farm_corner` | `farm_detail` | stronghold corner | Location where half of a hand-drawn map was found. | (2, 0) | `building` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `farm_yard` | `farm_detail` | Farm station outer yard | The outer grounds where the search team continues searching and approaches the drainage ditch. | (0, 1) | `yard` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_drain` | `farm_detail` | farm station drainage ditch | Location where the trampled, crushed walkie-talkie was found; not to be confused with the intact radio in the eastern shrub. | (1, 1) | `drain` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_bush_east` | `farm_detail` | Shrubs east of the explosion site | The location where a still-usable radio with a locked frequency can be found. | (2, 1) | `bush` | `[]` | true / true | `Assets/terrain/Ark/forest.json` |
| `barn_entry` | `barn_detail` | Barn entrance | Entry point for overall barn details. | (0, 0) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `barn_floor` | `barn_detail` | Barn floor | Location of the oil stain, tire tracks, lighting check, and picking up the bolt. | (1, 0) | `barn_floor` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_beam` | `barn_detail` | Barn crossbeam inspection location | Crossbeam location of the badge; discovery and photographing do not require the character to climb. | (1, 1) | `beam` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_north_road` | `lungmen` | Road Outside the City North of Lungmen | Connects the original north entrance with the relocated temporary checkpoint, preventing bypassing freight trucks from jumping directly into the city. | (0, -1) | `road` | `["author_connector"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_outpost2` | `lungmen` | Temporary checkpoint two kilometers outside the city | The temporary checkpoint as a whole, ordered earlier by Chen to be added; two kilometers refers to the location semantics of the original text. | (0, -2) | `checkpoint` | `["input:two_km"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_bypass` | `lungmen` | Bypass Side Road Outside the City | A side road freight trucks attempt to use to bypass into Lungmen, first passing a temporary post rather than skipping the post and entering the city directly. | (1, -2) | `path` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_impound` | `lungmen` | Impound Lot | The location where impounded freight trucks are towed, separate from the driver questioning room. | (-1, -1) | `impound` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_approach` | `lg_outpost_detail` | Checkpoint stop-and-check approach area | Overall details of the temporary checkpoint's entrance and the truck stop-and-check approach position. | (0, 0) | `checkpoint` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_yard` | `lg_outpost_detail` | Temporary sentry post detainment area | Processing space for separating freight trucks, the Infected, and drivers. | (0, 1) | `holding` | `[]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_question_room` | `lg_outpost_detail` | Sentry post separate questioning room | The indoor space where drivers are questioned separately, not equivalent to the impound lot. | (1, 1) | `interview` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_quarantine_door` | `lg_screen_detail` | Old warehouse isolation area entrance | Location where two police officers keep watch and disinfection procedures are posted, adjacent to the screening point. | (0, 1) | `entrance` | `[]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_quarantine` | `lg_screen_detail` | Old warehouse isolation room | Interior of the old warehouse where two fever patients are isolated; distinguished from the routine observation room. | (1, 1) | `quarantine` | `[]` | true / true | `Assets/terrain/Ark/interior.json` |
| `heat_tower` | `industrial_detail` | Mobile engine heat exhaust tower | The heat exhaust tower directly visible from three vantage points on the outskirts; an observation line of sight does not equal a route. | (1, 2) | `industrial` | `[]` | true / true | `Assets/terrain/Ark/tower.json` |
| `city_east_belt` | `chernobog` | Eastern city boundary equipment zone | Equipment maintenance zone around the eastern city exit. | (3, -1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `city_east_staging` | `chernobog` | Eastern city exit approach apron | A passable exit approach apron on the outskirts for operations, without presetting the team's completed assembly. | (3, 0) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `city_southeast_housing` | `chernobog` | Southeast residential block | Residential environment extending south from the eastern block, kept separate from the stronghold outside the city. | (2, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `east_north_ridge` | `east_outskirts` | Low northern ridge | An ordinary ridge outside the three designated observation points, with no additional observation point evidence. | (0, -2) | `high_ground` | `["environment"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `east_north_grove` | `east_outskirts` | Sparse northern woodland | The woodland behind the ridge, with no pre-placed tracking finds. | (0, -3) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_high_plateau` | `east_outskirts` | Northern barren slope | The barren slope at the city outskirts' forest edge; line of sight is not automatically derived from elevation. | (1, -3) | `high_ground` | `["environment"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `east_forest_north` | `east_outskirts` | Northeastern dense forest edge | The woodland background to the northeast; specific paths still follow Connection. | (2, -3) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_forest_upper` | `east_outskirts` | Northeastern forest ridge | The space where trees extend along the ridge, introducing no new footprint clues. | (3, -3) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_trail_grove` | `east_outskirts` | Woodland east of the trail | Woodland east of the forest trail in the original text. | (3, -2) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_barn_court` | `east_outskirts` | Open ground outside the barn | The desolate ground around the barn, adding no vehicle appearance events. | (4, -1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_wood_edge` | `east_outskirts` | Open ground at the northeastern forest edge | A forest edge between the woodland and the open ground near the barn. | (4, -2) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `east_ridge_tip` | `east_outskirts` | End of the eastern ridge | The end of the outer ridge, not the fourth observation point circled on the map. | (4, -3) | `high_ground` | `["environment"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `east_lowland` | `east_outskirts` | Wasteland south of the barn | The wasteland between the barn and the roads around the farm station. | (3, 0) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_field_edge` | `east_outskirts` | Eastern abandoned field edge | The abandoned field edge on the east side of the farm station's outer perimeter. | (3, 1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_drain_field` | `east_outskirts` | Southeast drainage field ditch edge | A walkable ditch edge among abandoned fields, not the in-station drainage ditch where the walkie-talkie was found. | (3, 2) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_south_terrace` | `east_outskirts` | Southeast wasteland terrace | The wasteland terrace on the outskirts of the farm station. | (2, 2) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_south_field` | `east_outskirts` | Abandoned field in the south | Farmland environment in the south, with no additional search finds. | (2, 3) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_far_south` | `east_outskirts` | Southern dirt field road | The dirt field road on the southern outer perimeter. | (1, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `east_southwest_field` | `east_outskirts` | Abandoned field plot to the southwest | An abandoned field plot southwest of the farm station. | (0, 3) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_west_field` | `east_outskirts` | Wasteland to the west | Wasteland south of the outbound road. | (-1, 1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `east_west_approach` | `east_outskirts` | Dirt apron beside the outbound road | A dirt apron beside the road in the outskirts after leaving the city, without creating another city gate. | (-1, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `east_west_ridge` | `east_outskirts` | Low slope to the west | A low slope on the west side of the outskirts, without adding a heat exhaust tower line-of-sight statement. | (-1, -1) | `high_ground` | `["environment"]` | true / true | `Assets/terrain/Ark/high_ground.json` |
| `east_dry_channel` | `east_outskirts` | Southwest dry ditch edge | The dry ditch edge passing through abandoned farmland, distinguished from the in-station drainage ditch. | (0, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `east_southwest_path` | `east_outskirts` | Field-edge trail to the southwest | A walking path between the outlying fields, without specifying a unique search order. | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_rear_yard` | `farm_detail` | farm station main house backyard | The yard behind the main house; retains the same spatial identity before and after the explosion. | (3, 0) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_tool_room` | `farm_detail` | Farm station tool room | The old tool room beside the main house; no new evidence or usable equipment is added. | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `farm_store_room` | `farm_detail` | Farm station storage room | Storage space beside the entrance; items still follow Item. | (1, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `farm_greenhouse_base` | `farm_detail` | old greenhouse foundation apron | Long-unused greenhouse foundation; no explosion damage from this round is to be pre-applied. | (0, -1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `farm_pump_edge` | `farm_detail` | outer edge of the farm station pump house | Outer edge of the pump house on the west side of the grounds; not a new key facility object. | (-1, 1) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `farm_south_yard` | `farm_detail` | Farm station southern yard | The southern yard on the farm station outskirts that can still be searched. | (0, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `farm_field_row` | `farm_detail` | experimental field beds within the station | Old experimental field beds outside the yard; no new search-and-recover requirements are to be introduced. | (1, 2) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `farm_east_hedge` | `farm_detail` | fence edge on the east side of the farm station | Fence edge outside the shrub; must not replace the location of the intact radio. | (3, 1) | `forest` | `["environment"]` | true / true | `Assets/terrain/Ark/forest.json` |
| `farm_drain_crossing` | `farm_detail` | walking apron beside the field ditch | Dry walking apron between the field beds and the fence edge; no crossing-the-ditch action is to be created out of thin air. | (2, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `barn_forecourt` | `barn_detail` | Barren apron before the barn door | Approach apron outside the barn, not equivalent to entering the barn floor. | (-1, 0) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `barn_loading` | `barn_detail` | Barn loading side apron | Old loading apron beside the barn door; no new traces from recent vehicles are pre-placed. | (0, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `barn_side_aisle` | `barn_detail` | Eastern aisle of the barn | Eastern aisle inside the barn; the crossbeam inspection position remains a separate location. | (2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_storage` | `barn_detail` | Barn old storage room | Old storage room at the side of the barn, no additional hidden evidence. | (2, -1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_rear_space` | `barn_detail` | Rear area of the barn | Empty interior at the rear of the barn; no personnel presence is pre-placed. | (2, 1) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_loft_landing` | `barn_detail` | Barn inner stairway | The inner stairway provides architectural background; the scout is not required to climb. | (1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_service_aisle` | `barn_detail` | Southern aisle of the barn | Southern aisle inside the barn, no new traces discovered. | (0, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `barn_field_margin` | `barn_detail` | West fieldside of the barn | Fieldside outside the barn, not to be conflated with the farm station main house grounds. | (-1, 1) | `farmland` | `["environment"]` | true / true | `Assets/terrain/Ark/farmland.json` |
| `outpost2_inspection` | `lg_outpost_detail` | Checkpoint inspection side ground | The inspection ground beside the stop-and-check area, not equivalent to a completed inspection. | (-1, 0) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_waiting` | `lg_outpost_detail` | Temporary sentry post waiting area | Waiting space within the sentry position; does not add to the number of detained personnel. | (-1, 1) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `outpost2_office` | `lg_outpost_detail` | Checkpoint duty room | The sentry post's duty room, distinct from the separate questioning room. | (1, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost2_barrier_approach` | `lg_outpost_detail` | Checkpoint barricade approach strip | The approach area before the barricade, without presuming the truck has already stopped. | (0, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_aid_room` | `lg_outpost_detail` | Checkpoint first-aid preparation room | First-aid preparation space attached to the duty area, not a substitute for the screening point or the isolation area in the old warehouse. | (1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `outpost2_vehicle_check` | `lg_outpost_detail` | Temporary sentry post vehicle inspection apron | Vehicle inspection space adjacent to the detainment area, not the impound lot. | (0, 2) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `outpost2_service_yard` | `lg_outpost_detail` | Checkpoint logistics open ground | The sentry post's logistics open ground, without automatically transferring detained trucks or personnel here. | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_quarantine_anteroom` | `lg_screen_detail` | Old warehouse isolation anteroom | Anteroom before isolation, entered through a door guarded by police officers; no separate entrance bypassing the door. | (0, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_quarantine_wash` | `lg_screen_detail` | Isolation Area Cleaning Room | A clean space inside the isolation area, with disinfection not pre-completed. | (1, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `lg_quarantine_outer_yard` | `lg_screen_detail` | Old warehouse exterior open ground | Open ground outside the old warehouse entrance, not connected to the isolation room interior. | (-1, 2) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_quarantine_service` | `lg_screen_detail` | Old warehouse exterior logistics apron | Logistics approach space outside the entrance; adds no exits or patient transfers. | (-1, 3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_quarantine_store` | `lg_screen_detail` | Isolation area interior supply room | Storage space inside the isolation area; masks or reagents are not pre-stocked or distributed. | (2, 2) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |
| `heat_tower_service` | `industrial_detail` | Heat exhaust tower maintenance side ground | The maintenance ground beside the heat exhaust tower, without presetting any future survey operations. | (2, 2) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `heat_tower_frame` | `industrial_detail` | Outer rig area of the heat exhaust tower | The rig access area around the heat exhaust facility. | (2, 3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `heat_tower_platform` | `industrial_detail` | Heat exhaust tower outer platform | The outer maintenance platform of the heat exhaust tower; no new observation conclusions are added. | (3, 3) | `industrial` | `["environment"]` | true / true | `Assets/terrain/Ark/industrial.json` |
| `lg_outer_west_approach` | `lungmen` | Western Approach Road of the Temporary Post | The outer approach road between the temporary post and the impound lot. | (-1, -2) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_outer_west_shoulder` | `lungmen` | Road shoulder west of the city, outside the city | The road shoulder outside the temporary post; no new city-entry passage is to be built. | (-1, -3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_outer_north_approach` | `lungmen` | Northern Approach Road Outside the City | The approach road from the north toward the temporary post. | (0, -3) | `road` | `["environment"]` | true / true | `Assets/terrain/Ark/road.json` |
| `lg_bypass_outer` | `lungmen` | Outer Fork of the Bypass Side Road | The fork on the truck bypass side road outside the sentry position, with no exit that skips the checkpoint and enters the city area. | (1, -3) | `ground` | `["environment"]` | true / true | `Assets/terrain/Ark/ground.json` |
| `lg_impound_yard` | `lungmen` | Outer Parking Apron of the Impound Lot | A parking apron adjacent to the impound lot that does not change the impounded status of freight trucks. | (-2, -1) | `checkpoint` | `["environment"]` | true / true | `Assets/terrain/Ark/checkpoint.json` |
| `lg_impound_office` | `lungmen` | Impound Lot Management Room | The management space of the impound lot, distinguished from the location for separate questioning of drivers. | (-2, 0) | `interior` | `["environment"]` | true / true | `Assets/terrain/Ark/interior.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `command_tower__east_exit` | `command_tower` | `east_exit` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `east_exit__east_junction_1` | `east_exit` | `east_junction_1` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `east_junction_1__east_junction_2` | `east_junction_1` | `east_junction_2` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `east_junction_2__east_junction_3` | `east_junction_2` | `east_junction_3` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `east_junction_3__forest_trail` | `east_junction_3` | `forest_trail` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `forest_trail__barn` | `forest_trail` | `barn` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `east_junction_2__farm_station` | `east_junction_2` | `farm_station` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `east_junction_1__exhaust_view` | `east_junction_1` | `exhaust_view` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `exhaust_view__viewpoint_two` | `exhaust_view` | `viewpoint_two` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `viewpoint_two__viewpoint_three` | `viewpoint_two` | `viewpoint_three` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `viewpoint_three__forest_trail` | `viewpoint_three` | `forest_trail` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_station__farm_cordon_west` | `farm_station` | `farm_cordon_west` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_station__farm_cordon_south` | `farm_station` | `farm_cordon_south` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_station__farm_cordon_east` | `farm_station` | `farm_cordon_east` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `east_junction_2__farm_cordon_north` | `east_junction_2` | `farm_cordon_north` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_cordon_north__exhaust_view` | `farm_cordon_north` | `exhaust_view` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_cordon_west__east_junction_1` | `farm_cordon_west` | `east_junction_1` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_cordon_east__east_junction_3` | `farm_cordon_east` | `east_junction_3` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_station__farm_entry` | `farm_station` | `farm_entry` | `detail` | Detail entry for the overall area | The farm station switches entirely to the complete layout including indoor and surrounding areas. | `["area_refinement"]` | true / true |
| `farm_entry__farm_room` | `farm_entry` | `farm_room` | `door` | Indoor approach route of the farm station | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_room__farm_corner` | `farm_room` | `farm_corner` | `door` | Indoor approach route of the farm station | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_entry__farm_yard` | `farm_entry` | `farm_yard` | `path` | Search route around the perimeter of the farm station | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_yard__farm_drain` | `farm_yard` | `farm_drain` | `path` | Search route around the perimeter of the farm station | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_drain__farm_bush_east` | `farm_drain` | `farm_bush_east` | `path` | Search route around the perimeter of the farm station | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `farm_room__farm_drain` | `farm_room` | `farm_drain` | `door` | Passage from the main house to the ditch side | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `barn__barn_entry` | `barn` | `barn_entry` | `detail` | Detail entry for the overall area | The barn as a whole switches to a layout of entrance, floor, and crossbeam. | `["area_refinement"]` | true / true |
| `barn_entry__barn_floor` | `barn_entry` | `barn_floor` | `door` | Barn entrance passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `barn_floor__barn_beam` | `barn_floor` | `barn_beam` | `access` | Crossbeam inspection approach | Indicates spatial proximity between the ground and the crossbeam inspection position; no new scoring item requiring characters to climb is added. | `[]` | true / true |
| `lg_gate__lg_north_road` | `lg_gate` | `lg_north_road` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_north_road__lg_outpost2` | `lg_north_road` | `lg_outpost2` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_outpost2__lg_bypass` | `lg_outpost2` | `lg_bypass` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_outpost2__lg_impound` | `lg_outpost2` | `lg_impound` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_outpost2__outpost2_approach` | `lg_outpost2` | `outpost2_approach` | `detail` | Detail entry for the overall area | The temporary post as a whole switches to a space for interception, detention, and questioning. | `["area_refinement"]` | true / true |
| `outpost2_approach__outpost2_yard` | `outpost2_approach` | `outpost2_yard` | `door` | Internal passage of the temporary post | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `outpost2_yard__outpost2_question_room` | `outpost2_yard` | `outpost2_question_room` | `door` | Internal passage of the temporary post | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_screen_entry__lg_quarantine_door` | `lg_screen_entry` | `lg_quarantine_door` | `door` | Isolation route of the old warehouse | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_quarantine_door__lg_quarantine` | `lg_quarantine_door` | `lg_quarantine` | `door` | Isolation route of the old warehouse | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `lg_screening_lane__lg_quarantine_door` | `lg_screening_lane` | `lg_quarantine_door` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `generator_bay_3__heat_tower` | `generator_bay_3` | `heat_tower` | `road` | Adjacent passage | Connects adjacent scenes; does not presuppose characters have passed through. | `[]` | true / true |
| `city_east_belt__east_exit` | `east_exit` | `city_east_belt` | `road` | East city-boundary equipment strip connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_east_belt__city_east_service` | `city_east_service` | `city_east_belt` | `road` | East city-boundary equipment strip connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_east_staging__east_exit` | `east_exit` | `city_east_staging` | `road` | East outbound approach apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_east_staging__city_east_belt` | `city_east_belt` | `city_east_staging` | `road` | East outbound approach apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_east_staging__city_east_housing` | `city_east_housing` | `city_east_staging` | `road` | East outbound approach apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_southeast_housing__city_east_housing` | `city_east_housing` | `city_southeast_housing` | `road` | Southeast residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `city_southeast_housing__city_south_civic` | `city_south_civic` | `city_southeast_housing` | `road` | Southeast residential block connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_north_ridge__exhaust_view` | `exhaust_view` | `east_north_ridge` | `road` | Connects to the low ridge to the north | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_north_ridge__viewpoint_two` | `viewpoint_two` | `east_north_ridge` | `road` | Connects to the low ridge to the north | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_north_grove__east_north_ridge` | `east_north_ridge` | `east_north_grove` | `road` | Connects to the sparse forest belt to the north | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_high_plateau__east_north_grove` | `east_north_grove` | `east_high_plateau` | `road` | Connects to the barren slope to the north | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_high_plateau__viewpoint_two` | `viewpoint_two` | `east_high_plateau` | `road` | Connects to the barren slope to the north | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_forest_north__east_high_plateau` | `east_high_plateau` | `east_forest_north` | `road` | Connects to the edge of the dense forest to the northeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_forest_north__viewpoint_three` | `viewpoint_three` | `east_forest_north` | `road` | Connects to the edge of the dense forest to the northeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_forest_upper__east_forest_north` | `east_forest_north` | `east_forest_upper` | `road` | Connects to the forest ridge to the northeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_forest_upper__viewpoint_three` | `viewpoint_three` | `east_forest_upper` | `road` | Connects to the forest ridge to the northeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_trail_grove__forest_trail` | `forest_trail` | `east_trail_grove` | `road` | Connects to the woodland east of the trail | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_trail_grove__barn` | `barn` | `east_trail_grove` | `road` | Connects to the woodland east of the trail | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_trail_grove__east_forest_upper` | `east_forest_upper` | `east_trail_grove` | `road` | Connects to the woodland east of the trail | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_barn_court__barn` | `barn` | `east_barn_court` | `road` | Barn outer open-ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_wood_edge__east_trail_grove` | `east_trail_grove` | `east_wood_edge` | `road` | Connects to the open ground at the forest edge to the northeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_wood_edge__east_barn_court` | `east_barn_court` | `east_wood_edge` | `road` | Connects to the open ground at the forest edge to the northeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_ridge_tip__east_forest_upper` | `east_forest_upper` | `east_ridge_tip` | `road` | Connects to the end of the ridge on the east side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_ridge_tip__east_wood_edge` | `east_wood_edge` | `east_ridge_tip` | `road` | Connects to the end of the ridge on the east side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_lowland__barn` | `barn` | `east_lowland` | `road` | Connects to the wasteland south of the barn | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_lowland__east_junction_3` | `east_junction_3` | `east_lowland` | `road` | Connects to the wasteland south of the barn | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_lowland__east_barn_court` | `east_barn_court` | `east_lowland` | `road` | Connects to the wasteland south of the barn | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_field_edge__farm_cordon_east` | `farm_cordon_east` | `east_field_edge` | `road` | Connects to the abandoned field on the east side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_field_edge__east_lowland` | `east_lowland` | `east_field_edge` | `road` | Connects to the abandoned field on the east side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_drain_field__east_field_edge` | `east_field_edge` | `east_drain_field` | `road` | Southeast drainage field-ditch edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_south_terrace__farm_cordon_east` | `farm_cordon_east` | `east_south_terrace` | `road` | Connects to the barren field terrace to the southeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_south_terrace__farm_cordon_south` | `farm_cordon_south` | `east_south_terrace` | `road` | Connects to the barren field terrace to the southeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_south_terrace__east_field_edge` | `east_field_edge` | `east_south_terrace` | `road` | Connects to the barren field terrace to the southeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_south_terrace__east_drain_field` | `east_drain_field` | `east_south_terrace` | `road` | Connects to the barren field terrace to the southeast | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_south_field__east_south_terrace` | `east_south_terrace` | `east_south_field` | `road` | Connects to the abandoned field to the south | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_south_field__east_drain_field` | `east_drain_field` | `east_south_field` | `road` | Connects to the abandoned field to the south | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_far_south__farm_cordon_south` | `farm_cordon_south` | `east_far_south` | `road` | Southern field dirt road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_far_south__east_south_terrace` | `east_south_terrace` | `east_far_south` | `road` | Southern field dirt road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_far_south__east_south_field` | `east_south_field` | `east_far_south` | `road` | Southern field dirt road connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_southwest_field__east_far_south` | `east_far_south` | `east_southwest_field` | `road` | Connects to the abandoned field to the southwest | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_southwest_field__farm_cordon_south` | `farm_cordon_south` | `east_southwest_field` | `road` | Connects to the abandoned field to the southwest | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_west_field__farm_cordon_west` | `farm_cordon_west` | `east_west_field` | `road` | Connects to the wasteland on the west side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_west_field__east_junction_1` | `east_junction_1` | `east_west_field` | `road` | Connects to the wasteland on the west side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_west_approach__east_junction_1` | `east_junction_1` | `east_west_approach` | `road` | Connects to the dirt ground beside the road out of the city | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_west_approach__exhaust_view` | `exhaust_view` | `east_west_approach` | `road` | Connects to the dirt ground beside the road out of the city | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_west_approach__east_west_field` | `east_west_field` | `east_west_approach` | `road` | Connects to the dirt ground beside the road out of the city | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_west_ridge__exhaust_view` | `exhaust_view` | `east_west_ridge` | `road` | Connects to the low sloped ground on the west side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_west_ridge__east_west_approach` | `east_west_approach` | `east_west_ridge` | `road` | Connects to the low sloped ground on the west side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_west_ridge__east_north_ridge` | `east_north_ridge` | `east_west_ridge` | `road` | Connects to the low sloped ground on the west side | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_dry_channel__farm_cordon_west` | `farm_cordon_west` | `east_dry_channel` | `road` | Southwest dry ditch edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_dry_channel__farm_cordon_south` | `farm_cordon_south` | `east_dry_channel` | `road` | Southwest dry ditch edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_dry_channel__east_southwest_field` | `east_southwest_field` | `east_dry_channel` | `road` | Southwest dry ditch edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_southwest_path__east_west_field` | `east_west_field` | `east_southwest_path` | `road` | Connects to the field-edge trail to the southwest | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `east_southwest_path__east_dry_channel` | `east_dry_channel` | `east_southwest_path` | `road` | Connects to the field-edge trail to the southwest | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_rear_yard__farm_corner` | `farm_corner` | `farm_rear_yard` | `door` | Backyard connection behind the farm station main house | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_rear_yard__farm_bush_east` | `farm_bush_east` | `farm_rear_yard` | `road` | Backyard connection behind the farm station main house | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_tool_room__farm_room` | `farm_room` | `farm_tool_room` | `door` | Farm station tool room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_tool_room__farm_corner` | `farm_corner` | `farm_tool_room` | `door` | Farm station tool room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_store_room__farm_entry` | `farm_entry` | `farm_store_room` | `door` | Farm station storage room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_store_room__farm_tool_room` | `farm_tool_room` | `farm_store_room` | `door` | Farm station storage room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_store_room__farm_room` | `farm_room` | `farm_store_room` | `door` | Farm station storage room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_greenhouse_base__farm_entry` | `farm_entry` | `farm_greenhouse_base` | `road` | Old greenhouse foundation apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_greenhouse_base__farm_store_room` | `farm_store_room` | `farm_greenhouse_base` | `door` | Old greenhouse foundation apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_pump_edge__farm_entry` | `farm_entry` | `farm_pump_edge` | `road` | Outer edge connection of the farm station pump house | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_pump_edge__farm_yard` | `farm_yard` | `farm_pump_edge` | `road` | Outer edge connection of the farm station pump house | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_south_yard__farm_yard` | `farm_yard` | `farm_south_yard` | `road` | South-side yard connection of the farm station | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_south_yard__farm_drain` | `farm_drain` | `farm_south_yard` | `road` | South-side yard connection of the farm station | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_field_row__farm_south_yard` | `farm_south_yard` | `farm_field_row` | `road` | Connection between experimental field plots inside the station | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_field_row__farm_drain` | `farm_drain` | `farm_field_row` | `road` | Connection between experimental field plots inside the station | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_field_row__farm_bush_east` | `farm_bush_east` | `farm_field_row` | `road` | Connection between experimental field plots inside the station | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_east_hedge__farm_rear_yard` | `farm_rear_yard` | `farm_east_hedge` | `road` | Connection along the fence east of the farm station | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_east_hedge__farm_bush_east` | `farm_bush_east` | `farm_east_hedge` | `road` | Connection along the fence east of the farm station | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_drain_crossing__farm_field_row` | `farm_field_row` | `farm_drain_crossing` | `road` | Walking apron beside the field ditch connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_drain_crossing__farm_bush_east` | `farm_bush_east` | `farm_drain_crossing` | `road` | Walking apron beside the field ditch connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `farm_drain_crossing__farm_east_hedge` | `farm_east_hedge` | `farm_drain_crossing` | `road` | Walking apron beside the field ditch connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_forecourt__barn_entry` | `barn_entry` | `barn_forecourt` | `road` | Barn front-door open-ground connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_loading__barn_entry` | `barn_entry` | `barn_loading` | `road` | Barn loading-side apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_loading__barn_floor` | `barn_floor` | `barn_loading` | `door` | Barn loading-side apron connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_side_aisle__barn_floor` | `barn_floor` | `barn_side_aisle` | `door` | Barn east-side walkway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_side_aisle__barn_beam` | `barn_beam` | `barn_side_aisle` | `road` | Barn east-side walkway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_storage__barn_floor` | `barn_floor` | `barn_storage` | `door` | Barn old storage room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_storage__barn_side_aisle` | `barn_side_aisle` | `barn_storage` | `door` | Barn old storage room connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_rear_space__barn_side_aisle` | `barn_side_aisle` | `barn_rear_space` | `road` | Barn rear space connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_rear_space__barn_beam` | `barn_beam` | `barn_rear_space` | `road` | Barn rear space connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_loft_landing__barn_beam` | `barn_beam` | `barn_loft_landing` | `stairs` | Barn inner stairway platform connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_loft_landing__barn_rear_space` | `barn_rear_space` | `barn_loft_landing` | `stairs` | Barn inner stairway platform connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_service_aisle__barn_loading` | `barn_loading` | `barn_service_aisle` | `door` | Barn south-side walkway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_service_aisle__barn_loft_landing` | `barn_loft_landing` | `barn_service_aisle` | `road` | Barn south-side walkway connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_field_margin__barn_forecourt` | `barn_forecourt` | `barn_field_margin` | `road` | Barn west side field-edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `barn_field_margin__barn_loading` | `barn_loading` | `barn_field_margin` | `road` | Barn west side field-edge connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_inspection__outpost2_approach` | `outpost2_approach` | `outpost2_inspection` | `road` | Connected to the inspection-side apron of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_waiting__outpost2_approach` | `outpost2_approach` | `outpost2_waiting` | `road` | Connected to the waiting area of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_waiting__outpost2_yard` | `outpost2_yard` | `outpost2_waiting` | `road` | Connected to the waiting area of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_waiting__outpost2_inspection` | `outpost2_inspection` | `outpost2_waiting` | `road` | Connected to the waiting area of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_office__outpost2_approach` | `outpost2_approach` | `outpost2_office` | `door` | Connected to the duty room of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_office__outpost2_question_room` | `outpost2_question_room` | `outpost2_office` | `door` | Connected to the duty room of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_barrier_approach__outpost2_approach` | `outpost2_approach` | `outpost2_barrier_approach` | `road` | Connected to the barricade approach strip of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_barrier_approach__outpost2_inspection` | `outpost2_inspection` | `outpost2_barrier_approach` | `road` | Connected to the barricade approach strip of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_aid_room__outpost2_question_room` | `outpost2_question_room` | `outpost2_aid_room` | `door` | Connected to the first-aid preparation room of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_vehicle_check__outpost2_yard` | `outpost2_yard` | `outpost2_vehicle_check` | `road` | Connected to the vehicle inspection apron of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_vehicle_check__outpost2_aid_room` | `outpost2_aid_room` | `outpost2_vehicle_check` | `door` | Connected to the vehicle inspection apron of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_service_yard__outpost2_waiting` | `outpost2_waiting` | `outpost2_service_yard` | `road` | Connected to the logistics open ground of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_service_yard__outpost2_yard` | `outpost2_yard` | `outpost2_service_yard` | `road` | Connected to the logistics open ground of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `outpost2_service_yard__outpost2_vehicle_check` | `outpost2_vehicle_check` | `outpost2_service_yard` | `road` | Connected to the logistics open ground of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_quarantine_anteroom__lg_quarantine_door` | `lg_quarantine_door` | `lg_quarantine_anteroom` | `door` | Connected to the isolation anteroom of the old warehouse | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_quarantine_anteroom__lg_quarantine` | `lg_quarantine` | `lg_quarantine_anteroom` | `door` | Connected to the isolation anteroom of the old warehouse | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_quarantine_wash__lg_quarantine` | `lg_quarantine` | `lg_quarantine_wash` | `door` | Connected to the cleaning room of the isolation area | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_quarantine_wash__lg_quarantine_anteroom` | `lg_quarantine_anteroom` | `lg_quarantine_wash` | `door` | Connected to the cleaning room of the isolation area | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_quarantine_outer_yard__lg_quarantine_door` | `lg_quarantine_door` | `lg_quarantine_outer_yard` | `road` | Connected to the open ground outside the old warehouse | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_quarantine_service__lg_quarantine_outer_yard` | `lg_quarantine_outer_yard` | `lg_quarantine_service` | `road` | Connected to the logistics apron outside the old warehouse | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_quarantine_store__lg_quarantine_wash` | `lg_quarantine_wash` | `lg_quarantine_store` | `door` | Connected to the supply room inside the isolation area | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `heat_tower_service__heat_tower` | `heat_tower` | `heat_tower_service` | `road` | Maintenance-side apron connection of the heat exhaust tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `heat_tower_service__industry_east_service` | `industry_east_service` | `heat_tower_service` | `road` | Maintenance-side apron connection of the heat exhaust tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `heat_tower_service__industry_crew_room` | `industry_crew_room` | `heat_tower_service` | `road` | Maintenance-side apron connection of the heat exhaust tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `heat_tower_frame__heat_tower_service` | `heat_tower_service` | `heat_tower_frame` | `road` | Connection to the outer rack area of the heat exhaust tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `heat_tower_frame__industry_exhaust_base` | `industry_exhaust_base` | `heat_tower_frame` | `road` | Connection to the outer rack area of the heat exhaust tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `heat_tower_frame__industry_crew_room` | `industry_crew_room` | `heat_tower_frame` | `road` | Connection to the outer rack area of the heat exhaust tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `heat_tower_platform__heat_tower_frame` | `heat_tower_frame` | `heat_tower_platform` | `road` | Peripheral platform connection of the heat exhaust tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `heat_tower_platform__industry_crew_room` | `industry_crew_room` | `heat_tower_platform` | `road` | Peripheral platform connection of the heat exhaust tower | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_outer_west_approach__lg_outpost2` | `lg_outpost2` | `lg_outer_west_approach` | `road` | Connected to the approach road on the west side of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_outer_west_approach__lg_impound` | `lg_impound` | `lg_outer_west_approach` | `road` | Connected to the approach road on the west side of the temporary post | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_outer_west_shoulder__lg_outer_west_approach` | `lg_outer_west_approach` | `lg_outer_west_shoulder` | `road` | Connected to the road shoulder on the west side outside the city | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_outer_north_approach__lg_outpost2` | `lg_outpost2` | `lg_outer_north_approach` | `road` | Connected to the approach road on the north side outside the city | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_outer_north_approach__lg_outer_west_shoulder` | `lg_outer_west_shoulder` | `lg_outer_north_approach` | `road` | Connected to the approach road on the north side outside the city | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_bypass_outer__lg_bypass` | `lg_bypass` | `lg_bypass_outer` | `road` | Outer fork connection of the detour path | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_bypass_outer__lg_outer_north_approach` | `lg_outer_north_approach` | `lg_bypass_outer` | `road` | Outer fork connection of the detour path | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_bypass_outer__lg_outpost2` | `lg_outpost2` | `lg_bypass_outer` | `road` | Outer fork connection of the detour path | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_impound_yard__lg_impound` | `lg_impound` | `lg_impound_yard` | `road` | Outer parking apron connection of the impound lot | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_impound_yard__lg_outer_west_approach` | `lg_outer_west_approach` | `lg_impound_yard` | `road` | Outer parking apron connection of the impound lot | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_impound_office__lg_impound_yard` | `lg_impound_yard` | `lg_impound_office` | `door` | Impound lot management house connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |
| `lg_impound_office__lg_impound` | `lg_impound` | `lg_impound_office` | `door` | Impound lot management house connection | Connects adjacent playable spaces, without presetting character actions. | `["environment"]` | true / true |

```mermaid
flowchart LR
  subgraph chernobog ["Chernobog (Chernobog)<br/>chernobog"]
    G_east_exit{{"Eastern city exit of Chernobog<br/>east_exit<br/>(2, 0)"}}
    G_city_east_belt{{"Equipment strip along the eastern city boundary<br/>city_east_belt<br/>(3, -1)"}}
    G_city_east_staging{{"Approach apron for exiting the city on the east side<br/>city_east_staging<br/>(3, 0)"}}
    G_city_southeast_housing{{"Southeast residential block<br/>city_southeast_housing<br/>(2, 2)"}}
    G_command_tower{{"Control tower (existing)<br/>command_tower<br/>(1, 0)"}}
    G_city_east_service{{"Eastern Equipment Road (Existing)<br/>city_east_service<br/>(2, -1)"}}
    G_city_east_housing{{"Eastern residential block (existing)<br/>city_east_housing<br/>(2, 1)"}}
    G_city_south_civic{{"Southern public service area (existing)<br/>city_south_civic<br/>(1, 2)"}}
  end
  subgraph east_outskirts ["Chernobog eastern outskirts<br/>east_outskirts"]
    G_east_junction_1{{"First intersection on the outskirts<br/>east_junction_1<br/>(0, 0)"}}
    G_east_junction_2{{"Outskirts Second Intersection<br/>east_junction_2<br/>(1, 0)"}}
    G_east_junction_3{{"Outskirts Third Intersection<br/>east_junction_3<br/>(2, 0)"}}
    G_forest_trail{{"Forest trail northeast of the farm station<br/>forest_trail<br/>(2, -1)"}}
    G_farm_station{{"Abandoned farm station<br/>farm_station<br/>(1, 1)"}}
    G_barn{{"abandoned barn<br/>barn<br/>(3, -1)"}}
    G_exhaust_view{{"First vantage point in the outskirts<br/>exhaust_view<br/>(0, -1)"}}
    G_viewpoint_two{{"Second vantage point on the outskirts<br/>viewpoint_two<br/>(1, -2)"}}
    G_viewpoint_three{{"Third outskirts vantage point<br/>viewpoint_three<br/>(2, -2)"}}
    G_farm_cordon_west{{"Alert Zone West of the Explosion Site Perimeter<br/>farm_cordon_west<br/>(0, 1)"}}
    G_farm_cordon_south{{"Alert zone south of the blast site perimeter<br/>farm_cordon_south<br/>(1, 2)"}}
    G_farm_cordon_east{{"Alert Zone East of the Explosion Site Perimeter<br/>farm_cordon_east<br/>(2, 1)"}}
    G_farm_cordon_north{{"Perimeter security zone north of the blast site<br/>farm_cordon_north<br/>(1, -1)"}}
    G_east_north_ridge{{"Low ridge in the north<br/>east_north_ridge<br/>(0, -2)"}}
    G_east_north_grove{{"Northern sparse woodland<br/>east_north_grove<br/>(0, -3)"}}
    G_east_high_plateau{{"Northern barren slope<br/>east_high_plateau<br/>(1, -3)"}}
    G_east_forest_north{{"Northeast Dense Forest Edge<br/>east_forest_north<br/>(2, -3)"}}
    G_east_forest_upper{{"Northeast forest ridge<br/>east_forest_upper<br/>(3, -3)"}}
    G_east_trail_grove{{"Woodland east of the trail<br/>east_trail_grove<br/>(3, -2)"}}
    G_east_barn_court{{"Open ground outside the barn<br/>east_barn_court<br/>(4, -1)"}}
    G_east_wood_edge{{"Open ground at the northeastern forest edge<br/>east_wood_edge<br/>(4, -2)"}}
    G_east_ridge_tip{{"End of the eastern ridge<br/>east_ridge_tip<br/>(4, -3)"}}
    G_east_lowland{{"Wasteland south of the barn<br/>east_lowland<br/>(3, 0)"}}
    G_east_field_edge{{"Abandoned Field Edge on the East Side<br/>east_field_edge<br/>(3, 1)"}}
    G_east_drain_field{{"Drainage Ditch Bank, Southeast Fields<br/>east_drain_field<br/>(3, 2)"}}
    G_east_south_terrace{{"Southeast barren field terrace<br/>east_south_terrace<br/>(2, 2)"}}
    G_east_south_field{{"Abandoned field plot in the south<br/>east_south_field<br/>(2, 3)"}}
    G_east_far_south{{"Southern dirt farm road<br/>east_far_south<br/>(1, 3)"}}
    G_east_southwest_field{{"Abandoned field in the southwest<br/>east_southwest_field<br/>(0, 3)"}}
    G_east_west_field{{"Western wasteland<br/>east_west_field<br/>(-1, 1)"}}
    G_east_west_approach{{"Dirt ground beside road out of the city<br/>east_west_approach<br/>(-1, 0)"}}
    G_east_west_ridge{{"Low slopes on the west side<br/>east_west_ridge<br/>(-1, -1)"}}
    G_east_dry_channel{{"Dry ditch edge in the southwest<br/>east_dry_channel<br/>(0, 2)"}}
    G_east_southwest_path{{"Southwest field-edge walkway<br/>east_southwest_path<br/>(-1, 2)"}}
  end
  subgraph farm_detail ["Abandoned farm station details<br/>farm_detail"]
    G_farm_entry{{"Farm station entrance<br/>farm_entry<br/>(0, 0)"}}
    G_farm_room{{"Farm station main house and ruins<br/>farm_room<br/>(1, 0)"}}
    G_farm_corner{{"Stronghold corner<br/>farm_corner<br/>(2, 0)"}}
    G_farm_yard{{"Farm station outer yard<br/>farm_yard<br/>(0, 1)"}}
    G_farm_drain{{"Farm station drainage ditch<br/>farm_drain<br/>(1, 1)"}}
    G_farm_bush_east{{"Shrubs east of the explosion site<br/>farm_bush_east<br/>(2, 1)"}}
    G_farm_rear_yard{{"Farm station main house yard<br/>farm_rear_yard<br/>(3, 0)"}}
    G_farm_tool_room{{"Farm station tool room<br/>farm_tool_room<br/>(2, -1)"}}
    G_farm_store_room{{"Farm Station Storage Room<br/>farm_store_room<br/>(1, -1)"}}
    G_farm_greenhouse_base{{"Old greenhouse foundation slab<br/>farm_greenhouse_base<br/>(0, -1)"}}
    G_farm_pump_edge{{"Outer edge of the farm station pump house<br/>farm_pump_edge<br/>(-1, 1)"}}
    G_farm_south_yard{{"Yard on the south side of the farm station<br/>farm_south_yard<br/>(0, 2)"}}
    G_farm_field_row{{"Experimental field plots at the station<br/>farm_field_row<br/>(1, 2)"}}
    G_farm_east_hedge{{"Beside the fence on the east side of the farm station<br/>farm_east_hedge<br/>(3, 1)"}}
    G_farm_drain_crossing{{"Walking Apron Beside the Field Ditch<br/>farm_drain_crossing<br/>(2, 2)"}}
  end
  subgraph barn_detail ["abandoned barn details<br/>barn_detail"]
    G_barn_entry{{"barn entrance<br/>barn_entry<br/>(0, 0)"}}
    G_barn_floor{{"Barn floor<br/>barn_floor<br/>(1, 0)"}}
    G_barn_beam{{"Barn crossbeam inspection spot<br/>barn_beam<br/>(1, 1)"}}
    G_barn_forecourt{{"Open ground in front of the barn door<br/>barn_forecourt<br/>(-1, 0)"}}
    G_barn_loading{{"Barn loading-side apron<br/>barn_loading<br/>(0, 1)"}}
    G_barn_side_aisle{{"Passage on the east side of the barn<br/>barn_side_aisle<br/>(2, 0)"}}
    G_barn_storage{{"Old storage room in the barn<br/>barn_storage<br/>(2, -1)"}}
    G_barn_rear_space{{"Rear space of the barn<br/>barn_rear_space<br/>(2, 1)"}}
    G_barn_loft_landing{{"Inside stair platform of the barn<br/>barn_loft_landing<br/>(1, 2)"}}
    G_barn_service_aisle{{"Barn south passage<br/>barn_service_aisle<br/>(0, 2)"}}
    G_barn_field_margin{{"Barn west side field edge<br/>barn_field_margin<br/>(-1, 1)"}}
  end
  subgraph lungmen ["Lungmen<br/>lungmen"]
    G_lg_north_road{{"Road outside the city on the north side of Lungmen<br/>lg_north_road<br/>(0, -1)"}}
    G_lg_outpost2{{"Temporary checkpoint two kilometers outside the city<br/>lg_outpost2<br/>(0, -2)"}}
    G_lg_bypass{{"Detour path outside the city<br/>lg_bypass<br/>(1, -2)"}}
    G_lg_impound{{"Impound lot<br/>lg_impound<br/>(-1, -1)"}}
    G_lg_outer_west_approach{{"Approach Road West of the Temporary Sentry Post<br/>lg_outer_west_approach<br/>(-1, -2)"}}
    G_lg_outer_west_shoulder{{"West Shoulder Outside the City<br/>lg_outer_west_shoulder<br/>(-1, -3)"}}
    G_lg_outer_north_approach{{"North Approach Road Outside the City<br/>lg_outer_north_approach<br/>(0, -3)"}}
    G_lg_bypass_outer{{"Detour trail, outer branch entrance<br/>lg_bypass_outer<br/>(1, -3)"}}
    G_lg_impound_yard{{"Parking apron outside the impound lot<br/>lg_impound_yard<br/>(-2, -1)"}}
    G_lg_impound_office{{"Management office of the impound lot<br/>lg_impound_office<br/>(-2, 0)"}}
    G_lg_gate{{"Lungmen north entrance (existing)<br/>lg_gate<br/>(0, 0)"}}
  end
  subgraph lg_outpost_detail ["Outside-the-city temporary checkpoint details<br/>lg_outpost_detail"]
    G_outpost2_approach{{"Temporary sentry post screening the approach zone<br/>outpost2_approach<br/>(0, 0)"}}
    G_outpost2_yard{{"Temporary post detention area<br/>outpost2_yard<br/>(0, 1)"}}
    G_outpost2_question_room{{"Sentry post separate questioning room<br/>outpost2_question_room<br/>(1, 1)"}}
    G_outpost2_inspection{{"Temporary sentry checkpoint side yard<br/>outpost2_inspection<br/>(-1, 0)"}}
    G_outpost2_waiting{{"Temporary sentry post waiting area<br/>outpost2_waiting<br/>(-1, 1)"}}
    G_outpost2_office{{"Temporary Sentry Duty Room<br/>outpost2_office<br/>(1, 0)"}}
    G_outpost2_barrier_approach{{"Temporary checkpoint barricade approach zone<br/>outpost2_barrier_approach<br/>(0, -1)"}}
    G_outpost2_aid_room{{"Temporary Post First-Aid Preparation Room<br/>outpost2_aid_room<br/>(1, 2)"}}
    G_outpost2_vehicle_check{{"Temporary Post Vehicle Check Apron<br/>outpost2_vehicle_check<br/>(0, 2)"}}
    G_outpost2_service_yard{{"Logistics open ground at the temporary sentry post<br/>outpost2_service_yard<br/>(-1, 2)"}}
  end
  subgraph lg_screen_detail ["Lungmen screening point details<br/>lg_screen_detail"]
    G_lg_quarantine_door{{"Old Warehouse Isolation Area Entrance<br/>lg_quarantine_door<br/>(0, 1)"}}
    G_lg_quarantine{{"Isolation room in the old warehouse<br/>lg_quarantine<br/>(1, 1)"}}
    G_lg_quarantine_anteroom{{"Old Warehouse Isolation Antechamber<br/>lg_quarantine_anteroom<br/>(0, 2)"}}
    G_lg_quarantine_wash{{"Isolation area cleaning room<br/>lg_quarantine_wash<br/>(1, 2)"}}
    G_lg_quarantine_outer_yard{{"Open ground outside the old warehouse<br/>lg_quarantine_outer_yard<br/>(-1, 2)"}}
    G_lg_quarantine_service{{"Old warehouse outer logistics apron<br/>lg_quarantine_service<br/>(-1, 3)"}}
    G_lg_quarantine_store{{"Isolation area supply room<br/>lg_quarantine_store<br/>(2, 2)"}}
    G_lg_screen_entry{{"Screening point entrance (existing)<br/>lg_screen_entry<br/>(0, 0)"}}
    G_lg_screening_lane{{"Screening Passage (Existing)<br/>lg_screening_lane<br/>(1, 0)"}}
  end
  subgraph industrial_detail ["Industrial Zone engine maintenance area<br/>industrial_detail"]
    G_heat_tower{{"Mobile engine heat exhaust tower<br/>heat_tower<br/>(1, 2)"}}
    G_heat_tower_service{{"Maintenance side apron of the heat exhaust tower<br/>heat_tower_service<br/>(2, 2)"}}
    G_heat_tower_frame{{"Outer rack area of the heat exhaust tower<br/>heat_tower_frame<br/>(2, 3)"}}
    G_heat_tower_platform{{"Heat exhaust tower outer platform<br/>heat_tower_platform<br/>(3, 3)"}}
    G_generator_bay_3{{"Generator Unit 3 workstation (existing)<br/>generator_bay_3<br/>(1, 1)"}}
    G_industry_east_service{{"Maintenance Road East of the Generator Unit (existing)<br/>industry_east_service<br/>(2, 1)"}}
    G_industry_crew_room{{"Maintenance crew rest room (existing)<br/>industry_crew_room<br/>(3, 2)"}}
    G_industry_exhaust_base{{"Outer Grounds of the Heat Exhaust Facility (existing)<br/>industry_exhaust_base<br/>(1, 3)"}}
  end
  G_command_tower ---|road| G_east_exit
  G_east_exit ---|road| G_east_junction_1
  G_east_junction_1 ---|road| G_east_junction_2
  G_east_junction_2 ---|road| G_east_junction_3
  G_east_junction_3 ---|road| G_forest_trail
  G_forest_trail ---|road| G_barn
  G_east_junction_2 ---|road| G_farm_station
  G_east_junction_1 ---|road| G_exhaust_view
  G_exhaust_view ---|road| G_viewpoint_two
  G_viewpoint_two ---|road| G_viewpoint_three
  G_viewpoint_three ---|road| G_forest_trail
  G_farm_station ---|road| G_farm_cordon_west
  G_farm_station ---|road| G_farm_cordon_south
  G_farm_station ---|road| G_farm_cordon_east
  G_east_junction_2 ---|road| G_farm_cordon_north
  G_farm_cordon_north ---|road| G_exhaust_view
  G_farm_cordon_west ---|road| G_east_junction_1
  G_farm_cordon_east ---|road| G_east_junction_3
  G_farm_station ---|detail| G_farm_entry
  G_farm_entry ---|door| G_farm_room
  G_farm_room ---|door| G_farm_corner
  G_farm_entry ---|path| G_farm_yard
  G_farm_yard ---|path| G_farm_drain
  G_farm_drain ---|path| G_farm_bush_east
  G_farm_room ---|door| G_farm_drain
  G_barn ---|detail| G_barn_entry
  G_barn_entry ---|door| G_barn_floor
  G_barn_floor ---|access| G_barn_beam
  G_lg_gate ---|road| G_lg_north_road
  G_lg_north_road ---|road| G_lg_outpost2
  G_lg_outpost2 ---|road| G_lg_bypass
  G_lg_outpost2 ---|road| G_lg_impound
  G_lg_outpost2 ---|detail| G_outpost2_approach
  G_outpost2_approach ---|door| G_outpost2_yard
  G_outpost2_yard ---|door| G_outpost2_question_room
  G_lg_screen_entry ---|door| G_lg_quarantine_door
  G_lg_quarantine_door ---|door| G_lg_quarantine
  G_lg_screening_lane ---|road| G_lg_quarantine_door
  G_generator_bay_3 ---|road| G_heat_tower
  G_east_exit ---|road| G_city_east_belt
  G_city_east_service ---|road| G_city_east_belt
  G_east_exit ---|road| G_city_east_staging
  G_city_east_belt ---|road| G_city_east_staging
  G_city_east_housing ---|road| G_city_east_staging
  G_city_east_housing ---|road| G_city_southeast_housing
  G_city_south_civic ---|road| G_city_southeast_housing
  G_exhaust_view ---|road| G_east_north_ridge
  G_viewpoint_two ---|road| G_east_north_ridge
  G_east_north_ridge ---|road| G_east_north_grove
  G_east_north_grove ---|road| G_east_high_plateau
  G_viewpoint_two ---|road| G_east_high_plateau
  G_east_high_plateau ---|road| G_east_forest_north
  G_viewpoint_three ---|road| G_east_forest_north
  G_east_forest_north ---|road| G_east_forest_upper
  G_viewpoint_three ---|road| G_east_forest_upper
  G_forest_trail ---|road| G_east_trail_grove
  G_barn ---|road| G_east_trail_grove
  G_east_forest_upper ---|road| G_east_trail_grove
  G_barn ---|road| G_east_barn_court
  G_east_trail_grove ---|road| G_east_wood_edge
  G_east_barn_court ---|road| G_east_wood_edge
  G_east_forest_upper ---|road| G_east_ridge_tip
  G_east_wood_edge ---|road| G_east_ridge_tip
  G_barn ---|road| G_east_lowland
  G_east_junction_3 ---|road| G_east_lowland
  G_east_barn_court ---|road| G_east_lowland
  G_farm_cordon_east ---|road| G_east_field_edge
  G_east_lowland ---|road| G_east_field_edge
  G_east_field_edge ---|road| G_east_drain_field
  G_farm_cordon_east ---|road| G_east_south_terrace
  G_farm_cordon_south ---|road| G_east_south_terrace
  G_east_field_edge ---|road| G_east_south_terrace
  G_east_drain_field ---|road| G_east_south_terrace
  G_east_south_terrace ---|road| G_east_south_field
  G_east_drain_field ---|road| G_east_south_field
  G_farm_cordon_south ---|road| G_east_far_south
  G_east_south_terrace ---|road| G_east_far_south
  G_east_south_field ---|road| G_east_far_south
  G_east_far_south ---|road| G_east_southwest_field
  G_farm_cordon_south ---|road| G_east_southwest_field
  G_farm_cordon_west ---|road| G_east_west_field
  G_east_junction_1 ---|road| G_east_west_field
  G_east_junction_1 ---|road| G_east_west_approach
  G_exhaust_view ---|road| G_east_west_approach
  G_east_west_field ---|road| G_east_west_approach
  G_exhaust_view ---|road| G_east_west_ridge
  G_east_west_approach ---|road| G_east_west_ridge
  G_east_north_ridge ---|road| G_east_west_ridge
  G_farm_cordon_west ---|road| G_east_dry_channel
  G_farm_cordon_south ---|road| G_east_dry_channel
  G_east_southwest_field ---|road| G_east_dry_channel
  G_east_west_field ---|road| G_east_southwest_path
  G_east_dry_channel ---|road| G_east_southwest_path
  G_farm_corner ---|door| G_farm_rear_yard
  G_farm_bush_east ---|road| G_farm_rear_yard
  G_farm_room ---|door| G_farm_tool_room
  G_farm_corner ---|door| G_farm_tool_room
  G_farm_entry ---|door| G_farm_store_room
  G_farm_tool_room ---|door| G_farm_store_room
  G_farm_room ---|door| G_farm_store_room
  G_farm_entry ---|road| G_farm_greenhouse_base
  G_farm_store_room ---|door| G_farm_greenhouse_base
  G_farm_entry ---|road| G_farm_pump_edge
  G_farm_yard ---|road| G_farm_pump_edge
  G_farm_yard ---|road| G_farm_south_yard
  G_farm_drain ---|road| G_farm_south_yard
  G_farm_south_yard ---|road| G_farm_field_row
  G_farm_drain ---|road| G_farm_field_row
  G_farm_bush_east ---|road| G_farm_field_row
  G_farm_rear_yard ---|road| G_farm_east_hedge
  G_farm_bush_east ---|road| G_farm_east_hedge
  G_farm_field_row ---|road| G_farm_drain_crossing
  G_farm_bush_east ---|road| G_farm_drain_crossing
  G_farm_east_hedge ---|road| G_farm_drain_crossing
  G_barn_entry ---|road| G_barn_forecourt
  G_barn_entry ---|road| G_barn_loading
  G_barn_floor ---|door| G_barn_loading
  G_barn_floor ---|door| G_barn_side_aisle
  G_barn_beam ---|road| G_barn_side_aisle
  G_barn_floor ---|door| G_barn_storage
  G_barn_side_aisle ---|door| G_barn_storage
  G_barn_side_aisle ---|road| G_barn_rear_space
  G_barn_beam ---|road| G_barn_rear_space
  G_barn_beam ---|stairs| G_barn_loft_landing
  G_barn_rear_space ---|stairs| G_barn_loft_landing
  G_barn_loading ---|door| G_barn_service_aisle
  G_barn_loft_landing ---|road| G_barn_service_aisle
  G_barn_forecourt ---|road| G_barn_field_margin
  G_barn_loading ---|road| G_barn_field_margin
  G_outpost2_approach ---|road| G_outpost2_inspection
  G_outpost2_approach ---|road| G_outpost2_waiting
  G_outpost2_yard ---|road| G_outpost2_waiting
  G_outpost2_inspection ---|road| G_outpost2_waiting
  G_outpost2_approach ---|door| G_outpost2_office
  G_outpost2_question_room ---|door| G_outpost2_office
  G_outpost2_approach ---|road| G_outpost2_barrier_approach
  G_outpost2_inspection ---|road| G_outpost2_barrier_approach
  G_outpost2_question_room ---|door| G_outpost2_aid_room
  G_outpost2_yard ---|road| G_outpost2_vehicle_check
  G_outpost2_aid_room ---|door| G_outpost2_vehicle_check
  G_outpost2_waiting ---|road| G_outpost2_service_yard
  G_outpost2_yard ---|road| G_outpost2_service_yard
  G_outpost2_vehicle_check ---|road| G_outpost2_service_yard
  G_lg_quarantine_door ---|door| G_lg_quarantine_anteroom
  G_lg_quarantine ---|door| G_lg_quarantine_anteroom
  G_lg_quarantine ---|door| G_lg_quarantine_wash
  G_lg_quarantine_anteroom ---|door| G_lg_quarantine_wash
  G_lg_quarantine_door ---|road| G_lg_quarantine_outer_yard
  G_lg_quarantine_outer_yard ---|road| G_lg_quarantine_service
  G_lg_quarantine_wash ---|door| G_lg_quarantine_store
  G_heat_tower ---|road| G_heat_tower_service
  G_industry_east_service ---|road| G_heat_tower_service
  G_industry_crew_room ---|road| G_heat_tower_service
  G_heat_tower_service ---|road| G_heat_tower_frame
  G_industry_exhaust_base ---|road| G_heat_tower_frame
  G_industry_crew_room ---|road| G_heat_tower_frame
  G_heat_tower_frame ---|road| G_heat_tower_platform
  G_industry_crew_room ---|road| G_heat_tower_platform
  G_lg_outpost2 ---|road| G_lg_outer_west_approach
  G_lg_impound ---|road| G_lg_outer_west_approach
  G_lg_outer_west_approach ---|road| G_lg_outer_west_shoulder
  G_lg_outpost2 ---|road| G_lg_outer_north_approach
  G_lg_outer_west_shoulder ---|road| G_lg_outer_north_approach
  G_lg_bypass ---|road| G_lg_bypass_outer
  G_lg_outer_north_approach ---|road| G_lg_bypass_outer
  G_lg_outpost2 ---|road| G_lg_bypass_outer
  G_lg_impound ---|road| G_lg_impound_yard
  G_lg_outer_west_approach ---|road| G_lg_impound_yard
  G_lg_impound_yard ---|door| G_lg_impound_office
  G_lg_impound ---|door| G_lg_impound_office
```
