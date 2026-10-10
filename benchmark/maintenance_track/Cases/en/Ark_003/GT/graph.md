# Ark_003: Graph Breakdown

- Graph root: `mist_harbor`; name: Old Salt Harbor; description: inner harbor, lock chamber, outer bay and the hospital floating dock; `asset_path`: `null`
- Initial Graph: the three difficulties contain only the same empty root; round 1 adds the whole map, and later rounds add no new Graph.

## Round 1

This round establishes 61 continuous outdoor harbor cells and 3 indoor hospital pharmacy cells. The inner and outer waters are separated by the north dividing seawall and the lock chamber's south wall, and the only bay exit is the East Gate c08; the West Gate c30 only controls the north inlet and does not block the inner-harbor berth lane. The hospital floating dock and the high boardwalk are both at the same outdoor scale, and only the pharmacy entry hall enters indoors via detail. Waterways and land routes cannot substitute for each other; ordinary legs, footpaths and background obstacles do not add E/A.

`wharf` is the fixed shore boarding point, and `evac_boat` is the evacuation-boat Item that moves on the Graph's waterways. After people board via the gangway they are directly held by the boat, and no deck, passenger cabin or in-boat movement is further subdivided. Jilan, Muxi, Luzhou, Amian and the medicine box after boarding sail with the same boat, and the actual second-level cell is resolved along the holder chain to the boat's position; only on disembarking is a person's holder changed to the actual landing cell.

Both docks are independent land-water junction cells: the inner-harbor `wharf` uses dedicated assets for a fixed quay wall and berthing platform, and the hospital `hospital_dock` uses floating-dock assets with buoys, fenders and bollards, no longer appearing as an ordinary plaza. `lighthouse` is at `(3, 1)` and shares a full edge with the hospital floating dock at `(4, 0)`; the hospital pilot-signal facility is fixed in `lighthouse` and does not occupy the berthing platform; `north_walk` is at `(2, 1)`, takes over from the high boardwalk and leads separately to the lighthouse and the hospital courtyard. c55 is the shore route from the lighthouse to the floating dock; the boat still only berths from the harbor-approach water via c23 and cannot drive onto the approach bridge or the lighthouse platform. The dock structures are only fixed art representations of the cells; they do not create additional Item/A, nor do they mean the evacuation boat's gangway is already lowered or its mooring is already complete.

The two pumps' strainer inspection and cleaning still require going to their respective pump rooms; the shore pump_control has two independent start and stop circuits that Lidong can operate at the same moment, and the handwheel of the lock chamber's drain-balance valve is also here, with no need for anyone to step into the water cell. The East Gate's and West Gate's Item.state.open are the authoritative passage conditions for c08 and c30 respectively; a Connection's enterable only records default availability and does not store the gate's open/closed state again, and the Engine does not infer the above conditions.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `harbor` | `mist_harbor` | Old harbor area | A continuous harbor, dividing seawall, lock chamber and coastal high boardwalk; waterways are for boats only, shore paths for walking only, and unlisted water and cliff connections do not form shortcuts | `1.7` | `null` | `west_breakwater`, `control`, `dispatch_yard`, `shelter_rear`, `south_cliff`, `west_sea_rock`, `west_pump_room`, `wharf`, `shelter`, `dry_store`, `cliff_vegetation`, `north_seawall`, `east_pump_room`, `pump_control`, `west_gate_cell`, `coast_path`, `supply_court`, `wet_cliff`, `upstream_shoal`, `tide_service`, `tide_monitor`, `flood_channel`, `inner_basin`, `coast_mid`, `side_shelter`, `south_rocks`, `northern_breakwater`, `tidal_flat`, `upper_inlet`, `tide_storage`, `chamber`, `lock_wall`, `cliff_path`, `stair_rest`, `deep_cliff`, `offshore_reef`, `north_dividing_wall`, `east_seawall`, `east_wall`, `east_gate_cell`, `cliff_rise`, `beacon_keeper`, `coastal_pine`, `breaker_rock`, `outer_shoal`, `bay_north`, `bay_turn`, `outer_bay`, `lighthouse`, `wind_cliff`, `north_reef`, `rescue_cove`, `bay_rest`, `sea_lane`, `hospital_court`, `north_walk`, `outer_reef`, `abandoned_beacon`, `channel_buoy`, `hospital_channel`, `hospital_dock` |
| `hospital_region` | `mist_harbor` | Hospital pharmacy interior | Indoor detail corresponding to the hospital courtyard's pharmacy entrance; it does not carry outdoor sea-transport distance; the entry hall, cabinet area and spare room are connected on foot | `1.7` | `null` | `pharmacy_entry`, `pharmacy`, `pharmacy_storage` |

| Second-level cell ID | First-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `west_breakwater` | `harbor` | West Breakwater | Damaged breakwater stones seal the north side of the radio station; cannot be climbed | `(-4, 0)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `control` | `harbor` | Harbor radio terminal | Shore dispatch room where Shaosheng is | `(-4, 1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `dispatch_yard` | `harbor` | Radio Front Apron | Dry walking area connecting the radio station, the waiting shelter and the rear storehouse | `(-4, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `shelter_rear` | `harbor` | Shelter Rear Yard | Sheltered small yard west of the waiting shelter | `(-4, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `south_cliff` | `harbor` | Southwest Cliff | Steep cliff wall that does not lead to the sea | `(-4, 4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `west_sea_rock` | `harbor` | Northwest Reef Wall | Impassable reef wall outside the pump house | `(-3, -1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `west_pump_room` | `harbor` | West Pump Room | West pump strainer and maintenance location; Lidong starts here | `(-3, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `wharf` | `harbor` | Inner-Harbor Wharf | Fixed quay wall and boarding platform in front of the waiting shelter, fitted with bollards, fenders and a rope-hoist berth; pedestrians arrive along the shore road and board via the boat's gangway, and boats leave through the inner-harbor berth lane | `(-3, 1)` | `dock` | `[]` | `true / true` | `Assets/terrain/Ark/harbor_quay.json` |
| `shelter` | `harbor` | Waiting Shelter | Initial position of the father, daughter and medicine box; the elevated platform is dry | `(-3, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `dry_store` | `harbor` | Old Rescue Storehouse | Dry empty storehouse; the footpath spur behind the shelter passes here | `(-3, 3)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `cliff_vegetation` | `harbor` | Cliff-Edge Shrub | Vegetation covers the cliff; it cannot serve as a boardwalk | `(-3, 4)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `north_seawall` | `harbor` | North Sealing Wall | Sealed old hydraulic wall; impassable | `(-2, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `east_pump_room` | `harbor` | East Pump Room | Separate east pump strainer and maintenance location; the shared control room is reachable on foot | `(-2, -1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `pump_control` | `harbor` | Shared Control Room for Both Pumps | The shore shared control console connects the start and stop circuits of the two pumps separately, and also carries the remote handwheel for the lock chamber's drain-balance valve; the two pump strainers still require on-site handling separately | `(-2, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `west_gate_cell` | `harbor` | West Gate Inner Berth Lane | Inner berth lane of the evacuation boat; the north inlet c30 is controlled by the West Gate, while c05 and c06 do not pass through that gate mouth | `(-2, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `coast_path` | `harbor` | High-Boardwalk Entrance | Enter the boardwalk from the waiting shelter along dry shore | `(-2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `supply_court` | `harbor` | Shelter Rear Supply Yard | Footpath spur leading to the old storehouse and the middle of the boardwalk | `(-2, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `wet_cliff` | `harbor` | South Wet Cliff | Slippery cliff wall; cannot be climbed | `(-2, 4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `upstream_shoal` | `harbor` | Inflow Shoal | Broken reef and shoal are unsuitable for boats | `(-1, -3)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `tide_service` | `harbor` | Tide-Gauge Service Platform | Shore maintenance platform north of the east pump room, fenced off from the water | `(-1, -2)` | `high_ground` | `[]` | `true / true` | `Assets/terrain/Ark/high_ground.json` |
| `tide_monitor` | `harbor` | Inflow Observation Platform | Shore platform beside the pump house for observing the tide and the West Gate inlet, used for duty watch; beyond the railing there is no waterway connection | `(-1, -1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `flood_channel` | `harbor` | West Gate Inflow Channel | Waterway carrying the tide into the West Gate; only boats may stay there, people cannot wade through | `(-1, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `inner_basin` | `harbor` | Inner Turning Water | Continuous leg between the inner-harbor berth lane and the lock chamber; boats only | `(-1, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `coast_mid` | `harbor` | Coastal Boardwalk Middle Section | Elevated walking section fenced off from the inner water | `(-1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `side_shelter` | `harbor` | Shore-Side Shelter Pavilion | Landmark spur beside the boardwalk where walkers can rest | `(-1, 3)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `south_rocks` | `harbor` | South Rubble Cliff | Broken reef blocks passage at low level | `(-1, 4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `northern_breakwater` | `harbor` | North-End Broken Breakwater | Old embankment sealing the north end of the inflow area | `(0, -4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `tidal_flat` | `harbor` | Silt Flat | Silted water is not navigable and is not a land route | `(0, -3)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `upper_inlet` | `harbor` | Upstream Backwater Bay | Water at the end of the West Gate inflow channel; not connected to the outer bay | `(0, -2)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `tide_storage` | `harbor` | Inflow Storage Bend | Water connecting the upstream backwater bay and the West Gate inflow channel | `(0, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `chamber` | `harbor` | Lock Chamber | The tide gauge and the drain-balance valve body sit in the water, while the valve handwheel is in the shore shared control room for both pumps; no one needs to enter the water to operate it | `(0, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `lock_wall` | `harbor` | Lock Chamber South Wall | Continuous water-retaining wall between the lock chamber and the shore road; no through-passage | `(0, 1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `cliff_path` | `harbor` | Cliffside Boardwalk | Coastal walking section above the mist tide | `(0, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `stair_rest` | `harbor` | Boardwalk Turning Yard | Footpath spur from the shelter pavilion to the main boardwalk | `(0, 3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `deep_cliff` | `harbor` | Dense Forest Below the Cliff | Steep slope under the trees; cannot replace the high boardwalk | `(0, 4)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `offshore_reef` | `harbor` | North Sea Reef | Inaccessible reef water | `(1, -4)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `north_dividing_wall` | `harbor` | North Dividing Wall | Continuous solid wall separating the inflow area from the outer bay | `(1, -3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `east_seawall` | `harbor` | Dividing Seawall | Impassable embankment between the inflow bay and the open-sea branch bay | `(1, -2)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `east_wall` | `harbor` | East Gate North Wall | Seals the bypass north of the lock chamber; the only bay exit is the East Gate | `(1, -1)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `east_gate_cell` | `harbor` | East Gate Inner Mouth | Water before the gate reached from the lock chamber; reaching the outer bay requires passing c08, controlled by the East Gate | `(1, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `cliff_rise` | `harbor` | Lighthouse Slope | Walking section climbing from the cliffside boardwalk to the lighthouse; not connected to the water inside the lock | `(1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `beacon_keeper` | `harbor` | Lightkeeper's Old House | Empty house beside the lighthouse footpath; can be walked around for a rest | `(1, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `coastal_pine` | `harbor` | Sea-Breeze Pine Slope | Steep wooded slope with no boardwalk | `(1, 3)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `breaker_rock` | `harbor` | Open-Sea Reef Ridge | Breaking-wave reef ridge that cannot be crossed | `(2, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `outer_shoal` | `harbor` | Outer Bay Shoal | Shoal water that even small boats cannot enter | `(2, -3)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `bay_north` | `harbor` | Outer Bay North Branch | Branch bay on the open-sea side; it is not connected to the inner inflow bay across the seawall | `(2, -2)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `bay_turn` | `harbor` | Outer Bay Turning Water | Navigable spur north of the main leg; boats only | `(2, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `outer_bay` | `harbor` | Outer Bay | Water where the evacuation boat reports its position after exiting the gate; the hospital is still at the end of the channel to the east | `(2, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `lighthouse` | `harbor` | Lighthouse | Shore pilot-light platform beside the hospital floating dock, where the fixed pilot-signal facility stands; the approach bridge connects it to the high boardwalk and the shore short link connects it to the floating dock; it is not a vessel berth | `(3, 1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `wind_cliff` | `harbor` | Lighthouse South Cliff | Cliff with no path below the lighthouse | `(2, 2)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `north_reef` | `harbor` | North-Edge Reef | Non-navigable north-edge water | `(3, -4)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `rescue_cove` | `harbor` | Outer Bay Shelter Branch | Small-boat shelter water at the end of the outer branch route | `(3, -3)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `bay_rest` | `harbor` | Outer Bay Branch Leg | Water connecting the north branch, the buoy and the main channel | `(3, -2)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `sea_lane` | `harbor` | Hospital Nearshore Channel | Continuous leg between the outer bay and the hospital harbor-approach leg | `(3, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `hospital_court` | `harbor` | Hospital Waiting Area | Shore courtyard connecting the high boardwalk, floating dock and pharmacy entrance; the father and daughter can wait here | `(3, 0)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `north_walk` | `harbor` | Hospital Approach Bridge | Shore approach bridge at the end of the high boardwalk, connecting the hospital courtyard and the pilot-light platform beside the floating dock | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `outer_reef` | `harbor` | East Sea Reef Shoal | Inaccessible shallow reef | `(4, -4)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `abandoned_beacon` | `harbor` | Abandoned Beacon Reef | The beacon base is sealed; no berthing or walking | `(4, -3)` | `tower` | `[]` | `true / false` | `Assets/terrain/Ark/tower.json` |
| `channel_buoy` | `harbor` | Nearshore Buoy Water | Navigable connecting water outside the hospital channel | `(4, -2)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `hospital_channel` | `harbor` | Hospital Harbor-Approach Water | The last channel leg before the floating dock | `(4, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Ark/river.json` |
| `hospital_dock` | `harbor` | Hospital Floating Dock | Floating boat-reception berth and landing platform adjacent to the lighthouse, fitted with buoys, bollards and rubber fenders; boats berth from the hospital harbor-approach water, and people reach the hospital courtyard or the lighthouse platform along shore paths | `(4, 0)` | `dock` | `[]` | `true / true` | `Assets/terrain/Ark/floating_dock.json` |
| `pharmacy_entry` | `hospital_region` | Pharmacy Entry Hall | Indoor entrance corresponding to the hospital courtyard; walking and hand-carried handover only | `(0, 0)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `pharmacy` | `hospital_region` | Hospital Medicine Cabinet Area | Where the existing hospital medicine cabinet stands; medicine inspection and acceptance happen here | `(0, 1)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `pharmacy_storage` | `hospital_region` | Pharmacy Spare Room | Empty indoor work space adjacent to the entry hall and the cabinet area | `(1, 0)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `c01` | `control` | `wharf` | `road` | Radio Road | The shore radio station connects to the inner-harbor wharf; walking only | `[]` | `true / true` |
| `c02` | `wharf` | `west_pump_room` | `road` | West Pump Road | Shore road from the wharf to the west pump room | `[]` | `true / true` |
| `c03` | `west_pump_room` | `pump_control` | `road` | West Corridor of the Shared Control Room | From beside the west pump strainer to the shore shared control console | `[]` | `true / true` |
| `c04` | `pump_control` | `east_pump_room` | `road` | East Corridor of the Shared Control Room | From the shore shared control console to beside the east pump strainer | `[]` | `true / true` |
| `c05` | `wharf` | `west_gate_cell` | `border` | Inner-harbor Berth Lane | Boats only, from the inner-harbor wharf into the inner berth lane; it does not pass through the West Gate inlet, and closing the West Gate does not block this edge | `[]` | `true / true` |
| `c06` | `west_gate_cell` | `inner_basin` | `border` | Inner Turning Leg | The inner berth lane connects to the turning water; boats only; it does not pass through the West Gate inlet | `[]` | `true / true` |
| `c07` | `chamber` | `east_gate_cell` | `border` | Leg before the East Gate | The lock chamber connects to the inner mouth of the East Gate; boats only; it has not yet crossed the East Gate | `[]` | `true / true` |
| `c08` | `east_gate_cell` | `outer_bay` | `border` | East Gate Bay Passage | The only passage through the East Gate; boats may pass only when the outer East Gate is actually open (preset records east_gate.state.open); it must not be crossed when closed; the gate state is the authoritative condition, and no duplicate open/closed state is defined | `[]` | `true / true` |
| `c09` | `outer_bay` | `sea_lane` | `border` | Hospital Main Leg | From the outer bay to the hospital nearshore channel; boats only | `[]` | `true / true` |
| `c10` | `wharf` | `shelter` | `road` | Waiting Road | Footpath between the inner-harbor wharf and the elevated waiting shelter | `[]` | `true / true` |
| `c11` | `shelter` | `coast_path` | `road` | Shelter Rear Walkway | The waiting shelter connects to the high-boardwalk entrance; walking only | `[]` | `true / true` |
| `c12` | `coast_path` | `coast_mid` | `road` | West Section of the High Boardwalk | Elevated coastal footpath; not connected to the water | `[]` | `true / true` |
| `c13` | `cliff_path` | `cliff_rise` | `road` | Lighthouse Ascent | Footpath from the cliffside boardwalk to the lighthouse slope | `[]` | `true / true` |
| `c14` | `lighthouse` | `north_walk` | `road` | Approach Bridge Walkway | From the lighthouse to the hospital approach bridge; walking only | `[]` | `true / true` |
| `c15` | `north_walk` | `hospital_court` | `road` | Hospital Land Route | The approach bridge connects to the hospital's shore courtyard; no boat needed | `[]` | `true / true` |
| `c16` | `hospital_court` | `pharmacy_entry` | `detail` | Pharmacy Indoor Entrance | Spatial detail where the courtyard pharmacy door enters the hospital's indoor entry hall; it is not a shortcut across the bay | `[]` | `true / true` |
| `c17` | `hospital_dock` | `hospital_court` | `road` | Landing Road | The floating dock connects on foot to the waiting courtyard; boats are not allowed into the hospital | `[]` | `true / true` |
| `c18` | `pharmacy_entry` | `pharmacy` | `door` | Medicine-Receiving Room Door | From the indoor entry hall into the cabinet area; walking and carrying items only | `[]` | `true / true` |
| `c19` | `coast_mid` | `cliff_path` | `road` | Middle Section of the High Boardwalk | Shore-side walking section that bypasses the lock chamber's south wall | `[]` | `true / true` |
| `c20` | `cliff_rise` | `north_walk` | `road` | Path before the approach bridge | The lighthouse slope joins the hospital approach bridge, then leads separately to the hospital courtyard or the lighthouse | `[]` | `true / true` |
| `c21` | `inner_basin` | `chamber` | `border` | Lock-Chamber Entry Leg | The turning water connects to the lock chamber; boats only | `[]` | `true / true` |
| `c22` | `sea_lane` | `hospital_channel` | `border` | Hospital Approach Leg | The nearshore main channel connects to the floating dock's harbor-approach water; boats only | `[]` | `true / true` |
| `c23` | `hospital_channel` | `hospital_dock` | `border` | Floating Dock Berthing Mouth | Boats berth at the floating dock from the harbor-approach water; pedestrians cannot walk along the waterway | `[]` | `true / true` |
| `c24` | `pharmacy` | `pharmacy_storage` | `door` | Pharmacy Inner Door | Walking door between the cabinet area and the spare room | `[]` | `true / true` |
| `c25` | `pharmacy_entry` | `pharmacy_storage` | `door` | Spare Room Door | The entry hall connects to the spare work room | `[]` | `true / true` |
| `c26` | `control` | `dispatch_yard` | `road` | Radio Front Door Road | The dispatch room connects to the dry front apron | `[]` | `true / true` |
| `c27` | `dispatch_yard` | `shelter` | `road` | Front-Apron Waiting Road | Footpath from the radio front apron to the waiting shelter | `[]` | `true / true` |
| `c28` | `dispatch_yard` | `shelter_rear` | `road` | Shelter Rear Lane | The radio front apron connects to the sheltered yard behind the shelter | `[]` | `true / true` |
| `c29` | `shelter_rear` | `dry_store` | `road` | Old Storehouse Rear Road | The shelter rear yard connects to the old rescue storehouse; walking only | `[]` | `true / true` |
| `c30` | `flood_channel` | `west_gate_cell` | `border` | West Gate Inlet | The inlet blocked by the West Gate; boats may pass only when the inner-harbor West Gate is actually open (preset records west_gate.state.open); when closed this mouth is impassable; it is not the same edge as the inner berth lanes c05 and c06 | `[]` | `true / true` |
| `c31` | `shelter` | `dry_store` | `road` | Old Storehouse Entrance Road | The waiting shelter connects to the empty rescue storehouse | `[]` | `true / true` |
| `c32` | `dry_store` | `supply_court` | `road` | Supply Yard West Road | The old storehouse connects to the supply yard behind the shelter | `[]` | `true / true` |
| `c33` | `coast_path` | `supply_court` | `road` | Supply Yard North Road | Footpath between the main boardwalk entrance and the rear yard | `[]` | `true / true` |
| `c34` | `supply_court` | `side_shelter` | `road` | Shelter Pavilion West Road | The supply yard connects to the shore-side shelter pavilion | `[]` | `true / true` |
| `c35` | `coast_mid` | `side_shelter` | `road` | Shelter Pavilion Entrance | The middle of the main boardwalk connects to the shelter pavilion | `[]` | `true / true` |
| `c36` | `side_shelter` | `stair_rest` | `road` | Turning Yard Spur | The shelter pavilion connects to the boardwalk turning yard | `[]` | `true / true` |
| `c37` | `stair_rest` | `cliff_path` | `road` | Back to the Main Boardwalk | The turning yard returns to the cliffside boardwalk | `[]` | `true / true` |
| `c38` | `cliff_rise` | `beacon_keeper` | `road` | Keeper's House Entrance | The lighthouse slope connects to the lightkeeper's old house | `[]` | `true / true` |
| `c39` | `beacon_keeper` | `cliff_path` | `road` | Keeper's House Lower Path | Footpath spur between the old house and the cliffside boardwalk | `[]` | `true / true` |
| `c40` | `beacon_keeper` | `north_walk` | `road` | Keeper's House Upper Path | The old house connects to the hospital approach bridge, then via the bridge to the lighthouse; it does not join the waterway below | `[]` | `true / true` |
| `c41` | `pump_control` | `tide_monitor` | `road` | Tide-Gauge Observation Road | The shared control room connects to the shore observation platform | `[]` | `true / true` |
| `c42` | `east_pump_room` | `tide_service` | `road` | Tide-Gauge Maintenance Road | The east pump room connects to the shore service platform | `[]` | `true / true` |
| `c43` | `tide_service` | `tide_monitor` | `road` | Observation Steps | Walking steps between the two shore platforms | `[]` | `true / true` |
| `c44` | `east_pump_room` | `tide_monitor` | `road` | East Pump Observation Side Path | The east pump room connects to the inflow observation platform; it does not enter the inflow channel | `[]` | `true / true` |
| `c45` | `flood_channel` | `tide_storage` | `border` | Inflow Channel Leg | The inflow channel outside the West Gate connects to the storage bend; boats only | `[]` | `true / true` |
| `c46` | `tide_storage` | `upper_inlet` | `border` | Backwater Bay Mouth | The inflow bend connects to the upstream backwater bay; its far end is sealed by the dividing seawall and cannot lead around to the outer bay | `[]` | `true / true` |
| `c47` | `outer_bay` | `bay_turn` | `border` | Outer Bay North Spur Mouth | After exiting the gate, boats can turn into the water north of the outer bay; boats only | `[]` | `true / true` |
| `c48` | `bay_turn` | `bay_north` | `border` | Outer Bay North Branch Leg | Navigable route in the outer north branch; it has no connection across the dividing seawall to the inflow bay | `[]` | `true / true` |
| `c49` | `bay_north` | `bay_rest` | `border` | Outer Bay Branch Route | The north branch connects to the outer branch leg | `[]` | `true / true` |
| `c50` | `bay_rest` | `sea_lane` | `border` | Branch Route Confluence | The outer branch merges into the hospital main channel | `[]` | `true / true` |
| `c51` | `bay_rest` | `rescue_cove` | `border` | Shelter Branch Mouth | The outer branch leg connects to the sheltered water | `[]` | `true / true` |
| `c52` | `bay_rest` | `channel_buoy` | `border` | Buoy Outer Route | The outer branch leg connects to the nearshore buoy water | `[]` | `true / true` |
| `c53` | `channel_buoy` | `hospital_channel` | `border` | Buoy Harbor-Approach Route | The buoy water merges into the hospital harbor-approach water | `[]` | `true / true` |
| `c54` | `sea_lane` | `channel_buoy` | `border` | Buoy Inner Route | Short branch route between the main channel and the nearshore buoy | `[]` | `true / true` |
| `c55` | `lighthouse` | `hospital_dock` | `road` | Lighthouse Dock Short Link | Shore connection from the pilot-light platform to the adjacent floating dock; walking only, no boat passage | `[]` | `true / true` |

```mermaid
flowchart LR
 subgraph harbor["Old harbor area"]
  G_west_breakwater{{"West Breakwater<br/>west_breakwater<br/>(-4, 0)"}}
  G_control{{"Harbor radio terminal<br/>control<br/>(-4, 1)"}}
  G_dispatch_yard{{"Radio Front Apron<br/>dispatch_yard<br/>(-4, 2)"}}
  G_shelter_rear{{"Shelter Rear Yard<br/>shelter_rear<br/>(-4, 3)"}}
  G_south_cliff{{"Southwest Cliff<br/>south_cliff<br/>(-4, 4)"}}
  G_west_sea_rock{{"Northwest Reef Wall<br/>west_sea_rock<br/>(-3, -1)"}}
  G_west_pump_room{{"West Pump Room<br/>west_pump_room<br/>(-3, 0)"}}
  G_wharf{{"Inner-Harbor Wharf<br/>wharf<br/>(-3, 1)"}}
  G_shelter{{"Waiting Shelter<br/>shelter<br/>(-3, 2)"}}
  G_dry_store{{"Old Rescue Storehouse<br/>dry_store<br/>(-3, 3)"}}
  G_cliff_vegetation{{"Cliff-Edge Shrub<br/>cliff_vegetation<br/>(-3, 4)"}}
  G_north_seawall{{"North Sealing Wall<br/>north_seawall<br/>(-2, -2)"}}
  G_east_pump_room{{"East Pump Room<br/>east_pump_room<br/>(-2, -1)"}}
  G_pump_control{{"Shared Control Room for Both Pumps<br/>pump_control<br/>(-2, 0)"}}
  G_west_gate_cell{{"West Gate Inner Berth Lane<br/>west_gate_cell<br/>(-2, 1)"}}
  G_coast_path{{"High-Boardwalk Entrance<br/>coast_path<br/>(-2, 2)"}}
  G_supply_court{{"Shelter Rear Supply Yard<br/>supply_court<br/>(-2, 3)"}}
  G_wet_cliff{{"South Wet Cliff<br/>wet_cliff<br/>(-2, 4)"}}
  G_upstream_shoal{{"Inflow Shoal<br/>upstream_shoal<br/>(-1, -3)"}}
  G_tide_service{{"Tide-Gauge Service Platform<br/>tide_service<br/>(-1, -2)"}}
  G_tide_monitor{{"Inflow Observation Platform<br/>tide_monitor<br/>(-1, -1)"}}
  G_flood_channel{{"West Gate Inflow Channel<br/>flood_channel<br/>(-1, 0)"}}
  G_inner_basin{{"Inner Turning Water<br/>inner_basin<br/>(-1, 1)"}}
  G_coast_mid{{"Coastal Boardwalk Middle Section<br/>coast_mid<br/>(-1, 2)"}}
  G_side_shelter{{"Shore-Side Shelter Pavilion<br/>side_shelter<br/>(-1, 3)"}}
  G_south_rocks{{"South Rubble Cliff<br/>south_rocks<br/>(-1, 4)"}}
  G_northern_breakwater{{"North-End Broken Breakwater<br/>northern_breakwater<br/>(0, -4)"}}
  G_tidal_flat{{"Silt Flat<br/>tidal_flat<br/>(0, -3)"}}
  G_upper_inlet{{"Upstream Backwater Bay<br/>upper_inlet<br/>(0, -2)"}}
  G_tide_storage{{"Inflow Storage Bend<br/>tide_storage<br/>(0, -1)"}}
  G_chamber{{"Lock Chamber<br/>chamber<br/>(0, 0)"}}
  G_lock_wall{{"Lock Chamber South Wall<br/>lock_wall<br/>(0, 1)"}}
  G_cliff_path{{"Cliffside Boardwalk<br/>cliff_path<br/>(0, 2)"}}
  G_stair_rest{{"Boardwalk Turning Yard<br/>stair_rest<br/>(0, 3)"}}
  G_deep_cliff{{"Dense Forest Below the Cliff<br/>deep_cliff<br/>(0, 4)"}}
  G_offshore_reef{{"North Sea Reef<br/>offshore_reef<br/>(1, -4)"}}
  G_north_dividing_wall{{"North Dividing Wall<br/>north_dividing_wall<br/>(1, -3)"}}
  G_east_seawall{{"Dividing Seawall<br/>east_seawall<br/>(1, -2)"}}
  G_east_wall{{"East Gate North Wall<br/>east_wall<br/>(1, -1)"}}
  G_east_gate_cell{{"East Gate Inner Mouth<br/>east_gate_cell<br/>(1, 0)"}}
  G_cliff_rise{{"Lighthouse Slope<br/>cliff_rise<br/>(1, 1)"}}
  G_beacon_keeper{{"Lightkeeper's Old House<br/>beacon_keeper<br/>(1, 2)"}}
  G_coastal_pine{{"Sea-Breeze Pine Slope<br/>coastal_pine<br/>(1, 3)"}}
  G_breaker_rock{{"Open-Sea Reef Ridge<br/>breaker_rock<br/>(2, -4)"}}
  G_outer_shoal{{"Outer Bay Shoal<br/>outer_shoal<br/>(2, -3)"}}
  G_bay_north{{"Outer Bay North Branch<br/>bay_north<br/>(2, -2)"}}
  G_bay_turn{{"Outer Bay Turning Water<br/>bay_turn<br/>(2, -1)"}}
  G_outer_bay{{"Outer Bay<br/>outer_bay<br/>(2, 0)"}}
  G_lighthouse{{"Lighthouse<br/>lighthouse<br/>(3, 1)"}}
  G_wind_cliff{{"Lighthouse South Cliff<br/>wind_cliff<br/>(2, 2)"}}
  G_north_reef{{"North-Edge Reef<br/>north_reef<br/>(3, -4)"}}
  G_rescue_cove{{"Outer Bay Shelter Branch<br/>rescue_cove<br/>(3, -3)"}}
  G_bay_rest{{"Outer Bay Branch Leg<br/>bay_rest<br/>(3, -2)"}}
  G_sea_lane{{"Hospital Nearshore Channel<br/>sea_lane<br/>(3, -1)"}}
  G_hospital_court{{"Hospital Waiting Area<br/>hospital_court<br/>(3, 0)"}}
  G_north_walk{{"Hospital Approach Bridge<br/>north_walk<br/>(2, 1)"}}
  G_outer_reef{{"East Sea Reef Shoal<br/>outer_reef<br/>(4, -4)"}}
  G_abandoned_beacon{{"Abandoned Beacon Reef<br/>abandoned_beacon<br/>(4, -3)"}}
  G_channel_buoy{{"Nearshore Buoy Water<br/>channel_buoy<br/>(4, -2)"}}
  G_hospital_channel{{"Hospital Harbor-Approach Water<br/>hospital_channel<br/>(4, -1)"}}
  G_hospital_dock{{"Hospital Floating Dock<br/>hospital_dock<br/>(4, 0)"}}
 end
 subgraph hospital_region["Hospital pharmacy interior"]
  G_pharmacy_entry{{"Pharmacy Entry Hall<br/>pharmacy_entry<br/>(0, 0)"}}
  G_pharmacy{{"Hospital Medicine Cabinet Area<br/>pharmacy<br/>(0, 1)"}}
  G_pharmacy_storage{{"Pharmacy Spare Room<br/>pharmacy_storage<br/>(1, 0)"}}
 end
 G_control ---|road| G_wharf
 G_wharf ---|road| G_west_pump_room
 G_west_pump_room ---|road| G_pump_control
 G_pump_control ---|road| G_east_pump_room
 G_wharf ---|border| G_west_gate_cell
 G_west_gate_cell ---|border| G_inner_basin
 G_chamber ---|border| G_east_gate_cell
 G_east_gate_cell ---|border| G_outer_bay
 G_outer_bay ---|border| G_sea_lane
 G_wharf ---|road| G_shelter
 G_shelter ---|road| G_coast_path
 G_coast_path ---|road| G_coast_mid
 G_cliff_path ---|road| G_cliff_rise
 G_lighthouse ---|road| G_north_walk
 G_north_walk ---|road| G_hospital_court
 G_hospital_court ---|detail| G_pharmacy_entry
 G_hospital_dock ---|road| G_hospital_court
 G_pharmacy_entry ---|door| G_pharmacy
 G_coast_mid ---|road| G_cliff_path
 G_cliff_rise ---|road| G_north_walk
 G_inner_basin ---|border| G_chamber
 G_sea_lane ---|border| G_hospital_channel
 G_hospital_channel ---|border| G_hospital_dock
 G_pharmacy ---|door| G_pharmacy_storage
 G_pharmacy_entry ---|door| G_pharmacy_storage
 G_control ---|road| G_dispatch_yard
 G_dispatch_yard ---|road| G_shelter
 G_dispatch_yard ---|road| G_shelter_rear
 G_shelter_rear ---|road| G_dry_store
 G_flood_channel ---|border| G_west_gate_cell
 G_shelter ---|road| G_dry_store
 G_dry_store ---|road| G_supply_court
 G_coast_path ---|road| G_supply_court
 G_supply_court ---|road| G_side_shelter
 G_coast_mid ---|road| G_side_shelter
 G_side_shelter ---|road| G_stair_rest
 G_stair_rest ---|road| G_cliff_path
 G_cliff_rise ---|road| G_beacon_keeper
 G_beacon_keeper ---|road| G_cliff_path
 G_beacon_keeper ---|road| G_north_walk
 G_pump_control ---|road| G_tide_monitor
 G_east_pump_room ---|road| G_tide_service
 G_tide_service ---|road| G_tide_monitor
 G_east_pump_room ---|road| G_tide_monitor
 G_flood_channel ---|border| G_tide_storage
 G_tide_storage ---|border| G_upper_inlet
 G_outer_bay ---|border| G_bay_turn
 G_bay_turn ---|border| G_bay_north
 G_bay_north ---|border| G_bay_rest
 G_bay_rest ---|border| G_sea_lane
 G_bay_rest ---|border| G_rescue_cove
 G_bay_rest ---|border| G_channel_buoy
 G_channel_buoy ---|border| G_hospital_channel
 G_sea_lane ---|border| G_channel_buoy
 G_lighthouse ---|road| G_hospital_dock
```

## Round 2

No first-level blocks, second-level cells or Connections are added this round; the round-1 Graph adjacency is reused.

## Round 3

No first-level blocks, second-level cells or Connections are added this round; the round-1 Graph adjacency is reused.

## Round 4

No first-level blocks, second-level cells or Connections are added this round; the round-1 Graph adjacency is reused.
