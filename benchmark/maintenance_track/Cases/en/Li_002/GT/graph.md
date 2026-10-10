# Li_002: Graph Breakdown

- Graph root: `flood_levee_graph`; name: Autumn Flood Levee Map; description: the limited-area map of the Autumn Flood Seepage Emergency; `asset_path`: `null`
- Initial Graph: all three difficulties contain only the above Graph root

## Round 1

The first round publicly opens the complete limited area; later actions only change Item states and do not generate roads from task progress. The connections between the four areas are all adjacent boundary exits; same-area connections unfold into continuous cells. The gauge posts and the riprap outer slope are not walkable, and cargo loading/unloading and placement only change the holder through the noted interfaces. The controlled area is passed according to personnel task category and the on-site control sign state, in-channel maintenance is judged by the three pumps' actual states, and unit operation does not close the onshore channel road.

| First-level area ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `levee_line` | `flood_levee_graph` | Levee Line | continuous crest, landward emergency slope and material yard riverbank | `1` | `null` | `patrol_post`, `approach_road`, `levee_head`, `levee_mid`, `back_slope`, `seepage_point`, `riverside_path`, `sand_stock`, `stone_yard`, `watch_shed`, `stone_dock`, `gauge_up`, `filter_trench`, `crest_road`, `cofferdam_site`, `repair_seg`, `sod_slope`, `shore_link`, `crest_mid`, `levee_tail`, `loading_water` |
| `river_bend` | `flood_levee_graph` | River Bend Water Area | clearly separated onshore roads, observation platforms, vessel waterways and riprap outer slope | `1` | `null` | `bend_gauge`, `stone_barge`, `overflow_ditch`, `gravel_yard`, `peak_gauge`, `barge_leave`, `river_entry`, `river_run`, `west_entry`, `shore_walk`, `bend_observation`, `peak_observation`, `riprap_zone` |
| `village_east` | `flood_levee_graph` | East Village | residential area, well lane, shelter medical point and field side road | `1` | `null` | `village_gate`, `east_field`, `shelter_yard`, `clinic_tent`, `well_lane`, `return_lane`, `granary_check`, `village_houses`, `west_lane`, `west_field` |
| `pump_station` | `flood_levee_graph` | Pump Station Area | control room, pump pad and the onshore patrol road isolated from the channel | `1` | `null` | `pump_pad`, `pump_house`, `drain_gate`, `outfall_channel`, `fuel_dump`, `pump_slip`, `channel_patrol_start`, `channel_patrol_mid`, `channel_patrol_end` |

| Second-level cell ID | Owning first-level area | Name | Description | Axis coords `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `patrol_post` | `levee_line` | Patrol Watch Shed | the shed where the patroller is on duty and the team stands by | `(0, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `approach_road` | `levee_line` | Approach Road | the approach road for the rescue team and material carts | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `levee_head` | `levee_line` | Levee Head Segment | the levee head segment of the levee | `(2, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `levee_mid` | `levee_line` | Levee Mid Segment | the levee mid segment of the levee | `(3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `back_slope` | `levee_line` | Back Slope Toe | the slope toe on the landward side of the levee | `(3, -1)` | `grass` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `seepage_point` | `levee_line` | Seepage Point | the seepage group boiling sand and water at the back slope toe | `(3, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `riverside_path` | `levee_line` | Riverside Path | the path along the river leading downstream | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `sand_stock` | `levee_line` | Sandbag Yard | the yard where sandbags are stockpiled | `(0, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `stone_yard` | `levee_line` | Stone Yard | the yard where stone is stockpiled | `(0, 2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `watch_shed` | `levee_line` | Watch Shed | the watch shed for water-condition observation and duty | `(4, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `stone_dock` | `levee_line` | Stone Dock | the loading bank of the stone yard; vessels may moor at the dock, but persons may not walk into the water from here | `(0, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `gauge_up` | `levee_line` | Upstream Gauge Bank Platform | the bank platform where one can stand and read the upstream gauge | `(4, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `filter_trench` | `levee_line` | Filter Trench Mouth | the mouth of the filter trench leading to the seepage point | `(2, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `bend_gauge` | `river_bend` | Bend Gauge | a gauge post in the water, readable only from the bank-side observation platform; not a pedestrian road | `(-1, 0)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `stone_barge` | `river_bend` | Stone Barge Berth | the water where the stone barge berths; vessels only; cargo is moved through the transfer edge | `(0, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `overflow_ditch` | `river_bend` | Diversion Ditch Mouth | onshore diversion ditch construction mouth; personnel work on the bank and do not stand in the river water | `(1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `gravel_yard` | `river_bend` | Gravel Yard | the gravel stockyard on the bend flat | `(0, -1)` | `ground` | `["mudflat", "no_heavy_vehicle"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `village_gate` | `village_east` | Village Gate | East Village gate | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `east_field` | `village_east` | East Field | the field on the east side of the village | `(1, 0)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `shelter_yard` | `village_east` | Shelter | the shelter for evacuated villagers | `(0, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `clinic_tent` | `village_east` | Medical Tent | medical tent beside the shelter | `(1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/clinic.json` |
| `well_lane` | `village_east` | Well Lane | the lane where the village well is located | `(2, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `crest_road` | `levee_line` | Crest Road | the emergency road on top of the levee | `(4, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `cofferdam_site` | `levee_line` | Cofferdam Pile Position | the pile position of the cofferdam at the seepage point | `(2, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `pump_pad` | `pump_station` | Pump Pad | the pad where the pumps are installed | `(0, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `pump_house` | `pump_station` | Pump House | the pump house of the pump station | `(1, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `drain_gate` | `pump_station` | Drain Gate | drain gate onshore operating platform | `(0, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `outfall_channel` | `pump_station` | Outfall Channel | in-channel maintenance waterway; personnel entry or work is strictly forbidden while any unit runs | `(0, -1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `fuel_dump` | `pump_station` | Fuel Shed | the fuel shed where the pump station stores fuel | `(1, 1)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `peak_gauge` | `river_bend` | Peak Gauge | the gauge for observing the peak level | `(2, 0)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `repair_seg` | `levee_line` | Repair Segment | an existing crest repair work segment, previously passable but not yet leveled | `(5, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `sod_slope` | `levee_line` | Sodding Slope | an existing back slope awaiting sodding; does not imply sodding was completed early | `(5, -1)` | `grass` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `return_lane` | `village_east` | Return Lane | the village road for villagers returning home | `(-1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `granary_check` | `village_east` | Granary Check Point | the point where the granary is checked after returning home | `(2, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `pump_slip` | `pump_station` | Pump Removal Slipway | the onshore maintenance slipway outside the pump pad, not the outfall channel | `(1, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `barge_leave` | `river_bend` | Empty Barge Return Berth | empty-vessel berthing water; vessels only | `(1, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `shore_link` | `levee_line` | Material Yard Riverside Link Segment | ordinary continuously passable cell | `(1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `crest_mid` | `levee_line` | Continuous Crest Mid-Section | ordinary continuously passable cell | `(3, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `levee_tail` | `levee_line` | Levee Tail Patrol Segment | the easternmost patrol segment of the full levee line | `(6, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `loading_water` | `levee_line` | Water outside the Stone Dock | loading water traversable by vessels only | `(0, 4)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `river_entry` | `river_bend` | River Bend Entry Water | the area boundary adjoining the water outside the stone dock; vessels only | `(-1, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `river_run` | `river_bend` | River Bend Mid-Channel Water | continuous navigation segment between the berth and the return berth; vessels only | `(1, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `west_entry` | `river_bend` | West Bank Area Boundary | the land boundary adjoining the riverside path | `(-3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `shore_walk` | `river_bend` | West Bank Continuous Walkway | ordinary continuously passable cell | `(-2, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `bend_observation` | `river_bend` | Bend Gauge Bank Platform | can read the adjacent bend gauge from the bank | `(-1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `peak_observation` | `river_bend` | Peak Gauge Bank Platform | can read the adjacent peak gauge from the bank | `(2, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `riprap_zone` | `river_bend` | Outer-Slope Riprap Placement Zone | the outer-slope area where stone is placed from the adjacent gravel bank platform; pedestrian entry forbidden | `(1, -2)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `village_houses` | `village_east` | East Village Household Area | the household area where the 176-person villager group is initially located | `(2, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `west_lane` | `village_east` | West Lane | ordinary continuously passable cell | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `west_field` | `village_east` | West Field | ordinary farmland west of the village, not a mission shortcut | `(-2, 1)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `channel_patrol_start` | `pump_station` | Onshore Road Start | located outside the channel; normal patrol is allowed while the units run | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `channel_patrol_mid` | `pump_station` | Onshore Road Mid-Segment | continuous onshore road separated from the channel water | `(-1, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `channel_patrol_end` | `pump_station` | Onshore Road End | onshore patrol road end point | `(-1, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `patrol_post__approach_road` | `patrol_post` | `approach_road` | `path` | Patrol Watch Shed to Approach Road | the shed connects to the approach road | `[]` | `true / true` |
| `approach_road__levee_head` | `approach_road` | `levee_head` | `path` | Approach Road to Levee Head Segment | the approach road reaches the levee head | `[]` | `true / true` |
| `levee_head__levee_mid` | `levee_head` | `levee_mid` | `path` | Levee Head Segment to Levee Mid Segment | continuous crest walkway | `[]` | `true / true` |
| `levee_mid__watch_shed` | `levee_mid` | `watch_shed` | `path` | Levee Mid Segment to Watch Shed | continuous crest walkway | `[]` | `true / true` |
| `watch_shed__repair_seg` | `watch_shed` | `repair_seg` | `path` | Watch Shed to Repair Segment | along the crest to the repair work segment | `[]` | `true / true` |
| `repair_seg__levee_tail` | `repair_seg` | `levee_tail` | `path` | Repair Segment to Levee Tail Patrol Segment | along the crest to the levee tail | `[]` | `true / true` |
| `repair_seg__sod_slope` | `repair_seg` | `sod_slope` | `path` | Repair Segment to Sodding Slope | from the repair segment down the grass slope | `[]` | `true / true` |
| `sod_slope__gauge_up` | `sod_slope` | `gauge_up` | `path` | Sodding Slope to Upstream Gauge Bank Platform | the grass slope connects to the gauge bank platform | `[]` | `true / true` |
| `gauge_up__back_slope` | `gauge_up` | `back_slope` | `path` | Upstream Gauge Bank Platform to Back Slope Toe | the upstream bank platform connects to the back slope | `[]` | `true / true` |
| `watch_shed__gauge_up` | `watch_shed` | `gauge_up` | `path` | Watch Shed to Upstream Gauge Bank Platform | from the watch shed to the gauge-reading bank platform | `[]` | `true / true` |
| `levee_mid__back_slope` | `levee_mid` | `back_slope` | `path` | Levee Mid Segment to Back Slope Toe | slope toe entrance; when control is in effect, only rescue, medical and verified evacuation personnel may pass | `[]` | `true / true` |
| `back_slope__seepage_point` | `back_slope` | `seepage_point` | `path` | Back Slope Toe to Seepage Point | seepage site entrance; when control is in effect, only rescue, medical and verified evacuation personnel may pass | `[]` | `true / true` |
| `back_slope__filter_trench` | `back_slope` | `filter_trench` | `path` | Back Slope Toe to Filter Trench Mouth | the back slope connects to the filter trench mouth | `[]` | `true / true` |
| `filter_trench__cofferdam_site` | `filter_trench` | `cofferdam_site` | `path` | Filter Trench Mouth to Cofferdam Pile Position | the filter trench mouth connects to the cofferdam pile position | `[]` | `true / true` |
| `cofferdam_site__seepage_point` | `cofferdam_site` | `seepage_point` | `path` | Cofferdam Pile Position to Seepage Point | the cofferdam pile position connects to the seepage point | `[]` | `true / true` |
| `patrol_post__sand_stock` | `patrol_post` | `sand_stock` | `path` | Patrol Watch Shed to Sandbag Yard | from the watch shed to the material yard | `[]` | `true / true` |
| `sand_stock__stone_yard` | `sand_stock` | `stone_yard` | `path` | Sandbag Yard to Stone Yard | adjacent material yards | `[]` | `true / true` |
| `stone_yard__stone_dock` | `stone_yard` | `stone_dock` | `path` | Stone Yard to Stone Dock | the material yard leads to the loading bank | `[]` | `true / true` |
| `sand_stock__shore_link` | `sand_stock` | `shore_link` | `path` | Sandbag Yard to Material Yard Riverside Link Segment | the material yard connects to the riverside branch road | `[]` | `true / true` |
| `shore_link__riverside_path` | `shore_link` | `riverside_path` | `path` | Material Yard Riverside Link Segment to Riverside Path | the riverside branch road is continuous | `[]` | `true / true` |
| `riverside_path__levee_head` | `riverside_path` | `levee_head` | `path` | Riverside Path to Levee Head Segment | from the riverbank road onto the levee head | `[]` | `true / true` |
| `riverside_path__crest_mid` | `riverside_path` | `crest_mid` | `path` | Riverside Path to Continuous Crest Mid-Section | west section of the crest road | `[]` | `true / true` |
| `crest_mid__crest_road` | `crest_mid` | `crest_road` | `path` | Continuous Crest Mid-Section to Crest Road | east section of the crest road | `[]` | `true / true` |
| `crest_road__watch_shed` | `crest_road` | `watch_shed` | `path` | Crest Road to Watch Shed | the crest road connects to the watch shed | `[]` | `true / true` |
| `crest_road__repair_seg` | `crest_road` | `repair_seg` | `path` | Crest Road to Repair Segment | the crest road connects to the repair segment | `[]` | `true / true` |
| `riverside_path__west_entry` | `riverside_path` | `west_entry` | `path` | Riverside Path to West Bank Area Boundary | adjacent area boundary: the east end of the riverside path meets the west bank of the river bend | `[]` | `true / true` |
| `west_entry__shore_walk` | `west_entry` | `shore_walk` | `path` | West Bank Area Boundary to West Bank Continuous Walkway | west bank continuous road | `[]` | `true / true` |
| `shore_walk__bend_observation` | `shore_walk` | `bend_observation` | `path` | West Bank Continuous Walkway to Bend Gauge Bank Platform | the west bank walkway connects to the observation platform | `[]` | `true / true` |
| `bend_observation__gravel_yard` | `bend_observation` | `gravel_yard` | `path` | Bend Gauge Bank Platform to Gravel Yard | the bank platform connects to the gravel construction platform | `[]` | `true / true` |
| `gravel_yard__overflow_ditch` | `gravel_yard` | `overflow_ditch` | `path` | Gravel Yard to Diversion Ditch Mouth | the bank platform connects to the diversion ditch mouth | `[]` | `true / true` |
| `overflow_ditch__peak_observation` | `overflow_ditch` | `peak_observation` | `path` | Diversion Ditch Mouth to Peak Gauge Bank Platform | the land route outside the ditch mouth connects to the peak bank platform | `[]` | `true / true` |
| `gravel_yard__village_gate` | `gravel_yard` | `village_gate` | `path` | Gravel Yard to Village Gate | adjacent area boundary: the east end of the gravel platform meets the village gate | `[]` | `true / true` |
| `village_gate__east_field` | `village_gate` | `east_field` | `path` | Village Gate to East Field | the village east-west passage | `[]` | `true / true` |
| `east_field__well_lane` | `east_field` | `well_lane` | `path` | East Field to Well Lane | from the field-side road to the well | `[]` | `true / true` |
| `well_lane__village_houses` | `well_lane` | `village_houses` | `path` | Well Lane to East Village Household Area | household area entrance; when the village road is controlled, only task personnel and roster-verified evacuated or returning villagers may pass | `[]` | `true / true` |
| `clinic_tent__village_houses` | `clinic_tent` | `village_houses` | `path` | Medical Tent to East Village Household Area | south entrance of the residential area; when the village road is controlled, only task personnel and roster-verified evacuated or returning villagers may pass | `[]` | `true / true` |
| `village_gate__shelter_yard` | `village_gate` | `shelter_yard` | `path` | Village Gate to Shelter | from the village gate into the shelter | `[]` | `true / true` |
| `shelter_yard__clinic_tent` | `shelter_yard` | `clinic_tent` | `path` | Shelter to Medical Tent | medical tent outside the shelter | `[]` | `true / true` |
| `east_field__granary_check` | `east_field` | `granary_check` | `path` | East Field to Granary Check Point | the granary branch road beside the field | `[]` | `true / true` |
| `granary_check__well_lane` | `granary_check` | `well_lane` | `path` | Granary Check Point to Well Lane | the granary connects to the well platform | `[]` | `true / true` |
| `village_gate__west_lane` | `village_gate` | `west_lane` | `path` | Village Gate to West Lane | west lane mouth | `[]` | `true / true` |
| `west_lane__return_lane` | `west_lane` | `return_lane` | `path` | West Lane to Return Lane | the west lane connects to the return bypass | `[]` | `true / true` |
| `return_lane__shelter_yard` | `return_lane` | `shelter_yard` | `path` | Return Lane to Shelter | west shelter entrance | `[]` | `true / true` |
| `return_lane__west_field` | `return_lane` | `west_field` | `path` | Return Lane to West Field | ordinary farmland beside the village road | `[]` | `true / true` |
| `riverside_path__pump_house` | `riverside_path` | `pump_house` | `path` | Riverside Path to Pump House | adjacent area boundary: pump station entrance beside the riverside path | `[]` | `true / true` |
| `pump_house__pump_pad` | `pump_house` | `pump_pad` | `path` | Pump House to Pump Pad | the control room connects to the pump pad | `[]` | `true / true` |
| `pump_house__fuel_dump` | `pump_house` | `fuel_dump` | `path` | Pump House to Fuel Shed | the pump house connects to the fuel shed | `[]` | `true / true` |
| `fuel_dump__drain_gate` | `fuel_dump` | `drain_gate` | `path` | Fuel Shed to Drain Gate | from outside the fuel shed to the gate bank platform | `[]` | `true / true` |
| `pump_pad__drain_gate` | `pump_pad` | `drain_gate` | `path` | Pump Pad to Drain Gate | from the pump pad to the gate bank platform | `[]` | `true / true` |
| `pump_pad__pump_slip` | `pump_pad` | `pump_slip` | `path` | Pump Pad to Pump Removal Slipway | the maintenance slipway connects to the pump pad | `[]` | `true / true` |
| `pump_pad__channel_patrol_start` | `pump_pad` | `channel_patrol_start` | `path` | Pump Pad to Onshore Road Start | from the pump pad to the onshore patrol road start | `[]` | `true / true` |
| `channel_patrol_start__channel_patrol_mid` | `channel_patrol_start` | `channel_patrol_mid` | `path` | Onshore Road Start to Onshore Road Mid-Segment | onshore patrol road only | `[]` | `true / true` |
| `channel_patrol_mid__channel_patrol_end` | `channel_patrol_mid` | `channel_patrol_end` | `path` | Onshore Road Mid-Segment to Onshore Road End | onshore patrol road only | `[]` | `true / true` |
| `pump_pad__outfall_channel` | `pump_pad` | `outfall_channel` | `path` | Pump Pad to Outfall Channel | channel maintenance entrance; personnel may enter the channel only after all three units have stopped | `[]` | `true / true` |
| `stone_dock__loading_water` | `stone_dock` | `loading_water` | `path` | Stone Dock to Water outside the Stone Dock | water for vessels entering and leaving the dock berth; persons may not walk along this edge | `["boat_only"]` | `true / true` |
| `loading_water__river_entry` | `loading_water` | `river_entry` | `path` | Water outside the Stone Dock to River Bend Entry Water | adjacent area boundary: the water outside the stone dock meets the river bend entrance | `["boat_only"]` | `true / true` |
| `river_entry__stone_barge` | `river_entry` | `stone_barge` | `path` | River Bend Entry Water to Stone Barge Berth | continuous waterway to the stone barge berth | `["boat_only"]` | `true / true` |
| `stone_barge__river_run` | `stone_barge` | `river_run` | `path` | Stone Barge Berth to River Bend Mid-Channel Water | continuous mid-channel waterway | `["boat_only"]` | `true / true` |
| `river_run__barge_leave` | `river_run` | `barge_leave` | `path` | River Bend Mid-Channel Water to Empty Barge Return Berth | mid-channel waterway to the empty barge berth | `["boat_only"]` | `true / true` |
| `stone_barge__gravel_yard` | `stone_barge` | `gravel_yard` | `path` | Stone Barge Berth to Gravel Yard | dedicated transfer interface: only cargo carried on the vessel may be unloaded onto the bank platform; not a pedestrian shortcut | `["cargo_transfer_only"]` | `true / true` |
| `gravel_yard__riprap_zone` | `gravel_yard` | `riprap_zone` | `path` | Gravel Yard to Outer-Slope Riprap Placement Zone | only allows stone to be placed from the bank platform onto the outer slope; persons are not allowed through | `["material_placement_only"]` | `true / true` |

```mermaid
flowchart LR
  subgraph levee_line["Levee Line"]
    G_patrol_post["Patrol Watch Shed<br/>patrol_post<br/>(0, 0)"]
    G_approach_road["Approach Road<br/>approach_road<br/>(1, 0)"]
    G_levee_head["Levee Head Segment<br/>levee_head<br/>(2, 0)"]
    G_levee_mid["Levee Mid Segment<br/>levee_mid<br/>(3, 0)"]
    G_back_slope["Back Slope Toe<br/>back_slope<br/>(3, -1)"]
    G_seepage_point["Seepage Point<br/>seepage_point<br/>(3, -2)"]
    G_riverside_path["Riverside Path<br/>riverside_path<br/>(2, 1)"]
    G_sand_stock["Sandbag Yard<br/>sand_stock<br/>(0, 1)"]
    G_stone_yard["Stone Yard<br/>stone_yard<br/>(0, 2)"]
    G_watch_shed["Watch Shed<br/>watch_shed<br/>(4, 0)"]
    G_stone_dock["Stone Dock<br/>stone_dock<br/>(0, 3)"]
    G_gauge_up["Upstream Gauge Bank Platform<br/>gauge_up<br/>(4, -1)"]
    G_filter_trench["Filter Trench Mouth<br/>filter_trench<br/>(2, -1)"]
    G_crest_road["Crest Road<br/>crest_road<br/>(4, 1)"]
    G_cofferdam_site["Cofferdam Pile Position<br/>cofferdam_site<br/>(2, -2)"]
    G_repair_seg["Repair Segment<br/>repair_seg<br/>(5, 0)"]
    G_sod_slope["Sodding Slope<br/>sod_slope<br/>(5, -1)"]
    G_shore_link["Material Yard Riverside Link Segment<br/>shore_link<br/>(1, 1)"]
    G_crest_mid["Continuous Crest Mid-Section<br/>crest_mid<br/>(3, 1)"]
    G_levee_tail["Levee Tail Patrol Segment<br/>levee_tail<br/>(6, 0)"]
    G_loading_water["Water outside the Stone Dock<br/>loading_water<br/>(0, 4)"]
  end
  subgraph river_bend["River Bend Water Area"]
    G_bend_gauge["Bend Gauge<br/>bend_gauge<br/>(-1, 0)"]
    G_stone_barge["Stone Barge Berth<br/>stone_barge<br/>(0, 0)"]
    G_overflow_ditch["Diversion Ditch Mouth<br/>overflow_ditch<br/>(1, -1)"]
    G_gravel_yard["Gravel Yard<br/>gravel_yard<br/>(0, -1)"]
    G_peak_gauge["Peak Gauge<br/>peak_gauge<br/>(2, 0)"]
    G_barge_leave["Empty Barge Return Berth<br/>barge_leave<br/>(1, 1)"]
    G_river_entry["River Bend Entry Water<br/>river_entry<br/>(-1, 1)"]
    G_river_run["River Bend Mid-Channel Water<br/>river_run<br/>(1, 0)"]
    G_west_entry["West Bank Area Boundary<br/>west_entry<br/>(-3, -1)"]
    G_shore_walk["West Bank Continuous Walkway<br/>shore_walk<br/>(-2, -1)"]
    G_bend_observation["Bend Gauge Bank Platform<br/>bend_observation<br/>(-1, -1)"]
    G_peak_observation["Peak Gauge Bank Platform<br/>peak_observation<br/>(2, -1)"]
    G_riprap_zone["Outer-Slope Riprap Placement Zone<br/>riprap_zone<br/>(1, -2)"]
  end
  subgraph village_east["East Village"]
    G_village_gate["Village Gate<br/>village_gate<br/>(0, 0)"]
    G_east_field["East Field<br/>east_field<br/>(1, 0)"]
    G_shelter_yard["Shelter<br/>shelter_yard<br/>(0, 1)"]
    G_clinic_tent["Medical Tent<br/>clinic_tent<br/>(1, 1)"]
    G_well_lane["Well Lane<br/>well_lane<br/>(2, 0)"]
    G_return_lane["Return Lane<br/>return_lane<br/>(-1, 1)"]
    G_granary_check["Granary Check Point<br/>granary_check<br/>(2, -1)"]
    G_village_houses["East Village Household Area<br/>village_houses<br/>(2, 1)"]
    G_west_lane["West Lane<br/>west_lane<br/>(-1, 0)"]
    G_west_field["West Field<br/>west_field<br/>(-2, 1)"]
  end
  subgraph pump_station["Pump Station Area"]
    G_pump_pad["Pump Pad<br/>pump_pad<br/>(0, 0)"]
    G_pump_house["Pump House<br/>pump_house<br/>(1, 0)"]
    G_drain_gate["Drain Gate<br/>drain_gate<br/>(0, 1)"]
    G_outfall_channel["Outfall Channel<br/>outfall_channel<br/>(0, -1)"]
    G_fuel_dump["Fuel Shed<br/>fuel_dump<br/>(1, 1)"]
    G_pump_slip["Pump Removal Slipway<br/>pump_slip<br/>(1, -1)"]
    G_channel_patrol_start["Onshore Road Start<br/>channel_patrol_start<br/>(-1, 0)"]
    G_channel_patrol_mid["Onshore Road Mid-Segment<br/>channel_patrol_mid<br/>(-1, -1)"]
    G_channel_patrol_end["Onshore Road End<br/>channel_patrol_end<br/>(-1, -2)"]
  end
  G_patrol_post --- G_approach_road
  G_approach_road --- G_levee_head
  G_levee_head --- G_levee_mid
  G_levee_mid --- G_watch_shed
  G_watch_shed --- G_repair_seg
  G_repair_seg --- G_levee_tail
  G_repair_seg --- G_sod_slope
  G_sod_slope --- G_gauge_up
  G_gauge_up --- G_back_slope
  G_watch_shed --- G_gauge_up
  G_levee_mid --- G_back_slope
  G_back_slope --- G_seepage_point
  G_back_slope --- G_filter_trench
  G_filter_trench --- G_cofferdam_site
  G_cofferdam_site --- G_seepage_point
  G_patrol_post --- G_sand_stock
  G_sand_stock --- G_stone_yard
  G_stone_yard --- G_stone_dock
  G_sand_stock --- G_shore_link
  G_shore_link --- G_riverside_path
  G_riverside_path --- G_levee_head
  G_riverside_path --- G_crest_mid
  G_crest_mid --- G_crest_road
  G_crest_road --- G_watch_shed
  G_crest_road --- G_repair_seg
  G_riverside_path --- G_west_entry
  G_west_entry --- G_shore_walk
  G_shore_walk --- G_bend_observation
  G_bend_observation --- G_gravel_yard
  G_gravel_yard --- G_overflow_ditch
  G_overflow_ditch --- G_peak_observation
  G_gravel_yard --- G_village_gate
  G_village_gate --- G_east_field
  G_east_field --- G_well_lane
  G_well_lane --- G_village_houses
  G_clinic_tent --- G_village_houses
  G_village_gate --- G_shelter_yard
  G_shelter_yard --- G_clinic_tent
  G_east_field --- G_granary_check
  G_granary_check --- G_well_lane
  G_village_gate --- G_west_lane
  G_west_lane --- G_return_lane
  G_return_lane --- G_shelter_yard
  G_return_lane --- G_west_field
  G_riverside_path --- G_pump_house
  G_pump_house --- G_pump_pad
  G_pump_house --- G_fuel_dump
  G_fuel_dump --- G_drain_gate
  G_pump_pad --- G_drain_gate
  G_pump_pad --- G_pump_slip
  G_pump_pad --- G_channel_patrol_start
  G_channel_patrol_start --- G_channel_patrol_mid
  G_channel_patrol_mid --- G_channel_patrol_end
  G_pump_pad --- G_outfall_channel
  G_stone_dock --- G_loading_water
  G_loading_water --- G_river_entry
  G_river_entry --- G_stone_barge
  G_stone_barge --- G_river_run
  G_river_run --- G_barge_leave
  G_stone_barge --- G_gravel_yard
  G_gravel_yard --- G_riprap_zone
```

## Round 2

This round adds no Graph and reuses the complete map; new work names do not imply new roads.

## Round 3

This round adds no Graph and reuses the complete map; new work names do not imply new roads.

## Round 4

This round adds no Graph and reuses the complete map; new work names do not imply new roads.
