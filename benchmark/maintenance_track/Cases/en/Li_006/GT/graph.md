# Li_006: Graph Breakdown

- Graph root: `grain_route_graph`; name: Grain-Route Escort Map; description: Initial empty map of the Three-Hundred-Li Grain-Route Escort case; `asset_path`: `null`
- Initial: all three difficulties have only the root and empty connections.

Four limited flat-topped hexagonal districts, with inside-district edges at axis-coordinate distance 1, and cross-district edges joining only road boundaries. Departing the depot, ascending the ridge, crossing the ford and entering the camp each have an intermediate travel cell; the riverbank and the raft water segments are separate. All original cell IDs are kept, and the ridge mouth, official-road decoy position and inner-camp medical station needed first are provided in advance.

The ridge-top stack_hut lies upstream of the landslide; while unloading and reloading, the engineer team at slide_work can clear the adjacent slide_wash, which is initially unenterable and becomes passable only after clearing. There is no deadlock requiring crossing an uncleared landslide to reach the stack.

South-bank ford_south→clear_gap→ferry_raft is the raft-boarding bank road, and clear_gap is initially open; if the accident debris blocks the road, there must be a separate actual blocking state change, and it is opened again after clearing. ferry_raft is only a fixed South Berth, not a traveling raft entity; the real raft Item goes back and forth along river_near→river_mid→river_far to the North Berth ford_north, and the water segments allow only the raft and its real onboard contents. river_sink is adjacent to midstream and allows only accident-sunken objects to remain; it is not a shortcut for people or a normal raft. The north-bank depot and medical point are connected by a bank road.

The ambush cliff mouth ambush_bluff is a standable battle platform, while the adjacent bluff_wall is the impassable cliff. The Side Camp is different from the unenterable distant view of the enemy main camp across the valley; the Round-5 front-line breach_zhai is another front-line enemy camp, and the "visible main camp" is not stealthily turned into a walkable shortcut.

A physical road through the front camp gate does not equal obtaining camp entry clearance; the transport pass, the check-gate clearance and the medical special permission are checked by object-specific P. The outer gate_pick is separate from the inner camp_entry/medic_front. In Round 4 the medical transfer may enter the medical station under the authorized conditions, while the convoy stays outside the gate until the Round-5 check-gate release, and does not use the medical road to bypass the convoy gate.

## Round 1

This Round adds 20 cells and 21 edges; existing districts and dynamic states are not reset.

| First-level district ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| grain_depot | grain_route_graph | Departure Granary | limited roads and functional areas of Departure Granary | 1 | null | grain_yard, load_lane, wagon_line, seal_shed, depot_gate, mule_stable, fodder_barn, medic_tent, dispatch_lane, dispatch_yard, formation_lane, picket_gate, picket_lane, depot_outer, route_fork, ridge_path, official_road, depot_wall |
| ridge_road | grain_route_graph | Ridge Grain Road | limited roads and functional areas of Ridge Grain Road | 1 | null | entry_wait, ridge_entry |

| Second-level cell ID | Owning first-level district | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| grain_yard | grain_depot | Departure Grain Yard | actual second-level cell of Departure Grain Yard | (0, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| load_lane | grain_depot | Loading Lane | actual second-level cell of Loading Lane | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| wagon_line | grain_depot | Thirty-Wagon Marshaling Yard | actual second-level cell of Thirty-Wagon Marshaling Yard | (2, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| seal_shed | grain_depot | Seal Inspection Shed | actual second-level cell of Seal Inspection Shed | (3, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| depot_gate | grain_depot | Depot Gate | actual second-level cell of Depot Gate | (4, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| mule_stable | grain_depot | Mule Stable | actual second-level cell of Mule Stable | (0, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| fodder_barn | grain_depot | Fodder Barn | actual second-level cell of Fodder Barn | (1, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| medic_tent | grain_depot | Medic Tent Ground | actual second-level cell of Medic Tent Ground | (2, 1) | clinic | [] | true / true | Assets/terrain/Li/clinic.json |
| dispatch_lane | grain_depot | Dispatch Yard Lane | actual second-level cell of Dispatch Yard Lane | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| dispatch_yard | grain_depot | Dispatch Yard | actual second-level cell of Dispatch Yard | (0, 2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| formation_lane | grain_depot | Formation Lane | actual second-level cell of Formation Lane | (1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| picket_gate | grain_depot | Scout Gate | actual second-level cell of Scout Gate | (2, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| picket_lane | grain_depot | Road Outside the Scout Gate | actual second-level cell of Road Outside the Scout Gate | (3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| depot_outer | grain_depot | Depot Exit Road | actual second-level cell of Depot Exit Road | (4, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| route_fork | grain_depot | Official-Ridge Fork | actual second-level cell of Official-Ridge Fork | (5, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| ridge_path | grain_depot | Approach to Ridge-Mouth | actual second-level cell of Approach to Ridge-Mouth | (6, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| official_road | grain_depot | Official-Road Decoy Position | actual second-level cell of Official-Road Decoy Position | (6, -2) | road | [] | true / true | Assets/terrain/Li/road.json |
| depot_wall | grain_depot | Impassable Depot Outer Wall | actual second-level cell of Impassable Depot Outer Wall | (-1, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| entry_wait | ridge_road | Waiting Road Outside Ridge-Mouth | actual second-level cell of Waiting Road Outside Ridge-Mouth | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| ridge_entry | ridge_road | Ridge-Mouth Relay Position | actual second-level cell of Ridge-Mouth Relay Position | (0, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| grain_yard__load_lane | grain_yard | load_lane | path | grain_yard to load_lane | adjacent road segment within the same district | [] | true / true |
| load_lane__wagon_line | load_lane | wagon_line | path | load_lane to wagon_line | adjacent road segment within the same district | [] | true / true |
| wagon_line__seal_shed | wagon_line | seal_shed | path | wagon_line to seal_shed | adjacent road segment within the same district | [] | true / true |
| seal_shed__depot_gate | seal_shed | depot_gate | path | seal_shed to depot_gate | adjacent road segment within the same district | [] | true / true |
| depot_gate__depot_outer | depot_gate | depot_outer | path | depot_gate to depot_outer | adjacent road segment within the same district | [] | true / true |
| depot_outer__route_fork | depot_outer | route_fork | path | depot_outer to route_fork | adjacent road segment within the same district | [] | true / true |
| route_fork__ridge_path | route_fork | ridge_path | path | route_fork to ridge_path | adjacent road segment within the same district | [] | true / true |
| grain_yard__mule_stable | grain_yard | mule_stable | path | grain_yard to mule_stable | adjacent road segment within the same district | [] | true / true |
| mule_stable__fodder_barn | mule_stable | fodder_barn | path | mule_stable to fodder_barn | adjacent road segment within the same district | [] | true / true |
| fodder_barn__picket_gate | fodder_barn | picket_gate | path | fodder_barn to picket_gate | adjacent road segment within the same district | [] | true / true |
| picket_gate__picket_lane | picket_gate | picket_lane | path | picket_gate to picket_lane | adjacent road segment within the same district | [] | true / true |
| picket_lane__depot_outer | picket_lane | depot_outer | path | picket_lane to depot_outer | adjacent road segment within the same district | [] | true / true |
| grain_yard__dispatch_lane | grain_yard | dispatch_lane | path | grain_yard to dispatch_lane | adjacent road segment within the same district | [] | true / true |
| dispatch_lane__dispatch_yard | dispatch_lane | dispatch_yard | path | dispatch_lane to dispatch_yard | adjacent road segment within the same district | [] | true / true |
| dispatch_lane__formation_lane | dispatch_lane | formation_lane | path | dispatch_lane to formation_lane | adjacent road segment within the same district | [] | true / true |
| formation_lane__medic_tent | formation_lane | medic_tent | path | formation_lane to medic_tent | adjacent road segment within the same district | [] | true / true |
| medic_tent__wagon_line | medic_tent | wagon_line | path | medic_tent to wagon_line | adjacent road segment within the same district | [] | true / true |
| wagon_line__picket_gate | wagon_line | picket_gate | path | wagon_line to picket_gate | adjacent road segment within the same district | [] | true / true |
| route_fork__official_road | route_fork | official_road | path | route_fork to official_road | adjacent road segment within the same district | [] | true / true |
| entry_wait__ridge_entry | entry_wait | ridge_entry | path | entry_wait to ridge_entry | adjacent road segment within the same district | [] | true / true |
| ridge_path__entry_wait | ridge_path | entry_wait | path | ridge_path to entry_wait | district boundary junction | [] | true / true |

```mermaid
flowchart LR
  G_grain_yard["Departure Grain Yard<br/>grain_yard<br/>(0, 0)"]
  G_load_lane["Loading Lane<br/>load_lane<br/>(1, 0)"]
  G_wagon_line["Thirty-Wagon Marshaling Yard<br/>wagon_line<br/>(2, 0)"]
  G_seal_shed["Seal Inspection Shed<br/>seal_shed<br/>(3, 0)"]
  G_depot_gate["Depot Gate<br/>depot_gate<br/>(4, 0)"]
  G_mule_stable["Mule Stable<br/>mule_stable<br/>(0, -1)"]
  G_fodder_barn["Fodder Barn<br/>fodder_barn<br/>(1, -1)"]
  G_medic_tent["Medic Tent Ground<br/>medic_tent<br/>(2, 1)"]
  G_dispatch_lane["Dispatch Yard Lane<br/>dispatch_lane<br/>(0, 1)"]
  G_dispatch_yard["Dispatch Yard<br/>dispatch_yard<br/>(0, 2)"]
  G_formation_lane["Formation Lane<br/>formation_lane<br/>(1, 1)"]
  G_picket_gate["Scout Gate<br/>picket_gate<br/>(2, -1)"]
  G_picket_lane["Road Outside the Scout Gate<br/>picket_lane<br/>(3, -1)"]
  G_depot_outer["Depot Exit Road<br/>depot_outer<br/>(4, -1)"]
  G_route_fork["Official-Ridge Fork<br/>route_fork<br/>(5, -1)"]
  G_ridge_path["Approach to Ridge-Mouth<br/>ridge_path<br/>(6, -1)"]
  G_official_road["Official-Road Decoy Position<br/>official_road<br/>(6, -2)"]
  G_depot_wall["Impassable Depot Outer Wall<br/>depot_wall<br/>(-1, -1)"]
  G_entry_wait["Waiting Road Outside Ridge-Mouth<br/>entry_wait<br/>(-1, 0)"]
  G_ridge_entry["Ridge-Mouth Relay Position<br/>ridge_entry<br/>(0, 0)"]
  G_grain_yard ---|path| G_load_lane
  G_load_lane ---|path| G_wagon_line
  G_wagon_line ---|path| G_seal_shed
  G_seal_shed ---|path| G_depot_gate
  G_depot_gate ---|path| G_depot_outer
  G_depot_outer ---|path| G_route_fork
  G_route_fork ---|path| G_ridge_path
  G_grain_yard ---|path| G_mule_stable
  G_mule_stable ---|path| G_fodder_barn
  G_fodder_barn ---|path| G_picket_gate
  G_picket_gate ---|path| G_picket_lane
  G_picket_lane ---|path| G_depot_outer
  G_grain_yard ---|path| G_dispatch_lane
  G_dispatch_lane ---|path| G_dispatch_yard
  G_dispatch_lane ---|path| G_formation_lane
  G_formation_lane ---|path| G_medic_tent
  G_medic_tent ---|path| G_wagon_line
  G_wagon_line ---|path| G_picket_gate
  G_route_fork ---|path| G_official_road
  G_entry_wait ---|path| G_ridge_entry
  G_ridge_path ---|path| G_entry_wait
```

## Round 2

This Round adds 16 cells and 14 edges; existing districts and dynamic states are not reset.

| First-level district ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| ridge_road | grain_route_graph | Ridge Grain Road | limited roads and functional areas of Ridge Grain Road | 1 | null | ridge_rise, wind_gap, guard_post_r, stack_approach, stack_hut, guard_post_two, slide_work, slide_wash, slide_far, camp_ridge, marker_lane, marker_row, spring_lane, spring_catch, spring_water, ridge_cliff |

| Second-level cell ID | Owning first-level district | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ridge_rise | ridge_road | Ridge Ascent Road | actual second-level cell of Ridge Ascent Road | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| wind_gap | ridge_road | Wind Gap | actual second-level cell of Wind Gap | (2, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| guard_post_r | ridge_road | First Pass Guard Post | actual second-level cell of First Pass Guard Post | (2, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| stack_approach | ridge_road | Stack Approach Road | actual second-level cell of Stack Approach Road | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| stack_hut | ridge_road | Ridge-Top Transfer Stack | actual second-level cell of Ridge-Top Transfer Stack | (4, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| guard_post_two | ridge_road | Second Pass Guard Post | actual second-level cell of Second Pass Guard Post | (4, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| slide_work | ridge_road | Landslide Upstream Work Site | actual second-level cell of Landslide Upstream Work Site | (5, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| slide_wash | ridge_road | Landslide-Blocked Road Section | actual second-level cell of Landslide-Blocked Road Section | (6, 0) | rubble | [] | true / false | Assets/terrain/Li/rubble.json |
| slide_far | ridge_road | Landslide Downstream Road | actual second-level cell of Landslide Downstream Road | (7, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| camp_ridge | ridge_road | Ridge-Waist Night Camp | actual second-level cell of Ridge-Waist Night Camp | (8, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| marker_lane | ridge_road | Forward Marker Lane | actual second-level cell of Forward Marker Lane | (9, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| marker_row | ridge_road | Downhill Marker Row | actual second-level cell of Downhill Marker Row | (10, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| spring_lane | ridge_road | Spring Water Channel Path | actual second-level cell of Spring Water Channel Path | (8, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| spring_catch | ridge_road | Spring Bank Water Intake | actual second-level cell of Spring Bank Water Intake | (8, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| spring_water | ridge_road | Spring Water Body | actual second-level cell of Spring Water Body | (9, -2) | river | [] | true / false | Assets/terrain/Li/river.json |
| ridge_cliff | ridge_road | Landslide-Side Cliff | actual second-level cell of Landslide-Side Cliff | (6, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ridge_entry__ridge_rise | ridge_entry | ridge_rise | path | ridge_entry to ridge_rise | adjacent road segment within the same district | [] | true / true |
| ridge_rise__wind_gap | ridge_rise | wind_gap | path | ridge_rise to wind_gap | adjacent road segment within the same district | [] | true / true |
| wind_gap__stack_approach | wind_gap | stack_approach | path | wind_gap to stack_approach | adjacent road segment within the same district | [] | true / true |
| stack_approach__stack_hut | stack_approach | stack_hut | path | stack_approach to stack_hut | adjacent road segment within the same district | [] | true / true |
| stack_hut__slide_work | stack_hut | slide_work | path | stack_hut to slide_work | adjacent road segment within the same district | [] | true / true |
| slide_work__slide_wash | slide_work | slide_wash | path | slide_work to slide_wash | adjacent road segment within the same district | [] | true / true |
| slide_wash__slide_far | slide_wash | slide_far | path | slide_wash to slide_far | adjacent road segment within the same district | [] | true / true |
| slide_far__camp_ridge | slide_far | camp_ridge | path | slide_far to camp_ridge | adjacent road segment within the same district | [] | true / true |
| camp_ridge__marker_lane | camp_ridge | marker_lane | path | camp_ridge to marker_lane | adjacent road segment within the same district | [] | true / true |
| marker_lane__marker_row | marker_lane | marker_row | path | marker_lane to marker_row | adjacent road segment within the same district | [] | true / true |
| wind_gap__guard_post_r | wind_gap | guard_post_r | path | wind_gap to guard_post_r | adjacent road segment within the same district | [] | true / true |
| stack_hut__guard_post_two | stack_hut | guard_post_two | path | stack_hut to guard_post_two | adjacent road segment within the same district | [] | true / true |
| camp_ridge__spring_lane | camp_ridge | spring_lane | path | camp_ridge to spring_lane | adjacent road segment within the same district | [] | true / true |
| spring_lane__spring_catch | spring_lane | spring_catch | path | spring_lane to spring_catch | adjacent road segment within the same district | [] | true / true |

```mermaid
flowchart LR
  G_ridge_rise["Ridge Ascent Road<br/>ridge_rise<br/>(1, 0)"]
  G_wind_gap["Wind Gap<br/>wind_gap<br/>(2, 0)"]
  G_guard_post_r["First Pass Guard Post<br/>guard_post_r<br/>(2, -1)"]
  G_stack_approach["Stack Approach Road<br/>stack_approach<br/>(3, 0)"]
  G_stack_hut["Ridge-Top Transfer Stack<br/>stack_hut<br/>(4, 0)"]
  G_guard_post_two["Second Pass Guard Post<br/>guard_post_two<br/>(4, -1)"]
  G_slide_work["Landslide Upstream Work Site<br/>slide_work<br/>(5, 0)"]
  G_slide_wash["Landslide-Blocked Road Section<br/>slide_wash<br/>(6, 0)"]
  G_slide_far["Landslide Downstream Road<br/>slide_far<br/>(7, 0)"]
  G_camp_ridge["Ridge-Waist Night Camp<br/>camp_ridge<br/>(8, 0)"]
  G_marker_lane["Forward Marker Lane<br/>marker_lane<br/>(9, 0)"]
  G_marker_row["Downhill Marker Row<br/>marker_row<br/>(10, 0)"]
  G_spring_lane["Spring Water Channel Path<br/>spring_lane<br/>(8, -1)"]
  G_spring_catch["Spring Bank Water Intake<br/>spring_catch<br/>(8, -2)"]
  G_spring_water["Spring Water Body<br/>spring_water<br/>(9, -2)"]
  G_ridge_cliff["Landslide-Side Cliff<br/>ridge_cliff<br/>(6, -1)"]
  G_ridge_entry ---|path| G_ridge_rise
  G_ridge_rise ---|path| G_wind_gap
  G_wind_gap ---|path| G_stack_approach
  G_stack_approach ---|path| G_stack_hut
  G_stack_hut ---|path| G_slide_work
  G_slide_work ---|path| G_slide_wash
  G_slide_wash ---|path| G_slide_far
  G_slide_far ---|path| G_camp_ridge
  G_camp_ridge ---|path| G_marker_lane
  G_marker_lane ---|path| G_marker_row
  G_wind_gap ---|path| G_guard_post_r
  G_stack_hut ---|path| G_guard_post_two
  G_camp_ridge ---|path| G_spring_lane
  G_spring_lane ---|path| G_spring_catch
```

## Round 3

This Round adds 16 cells and 14 edges; existing districts and dynamic states are not reset.

| First-level district ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| river_ford | grain_route_graph | Ford District | limited roads and functional areas of Ford District | 1 | null | ford_south, clear_gap, ferry_raft, river_near, river_mid, river_far, ford_north, stack_lane, ford_stack, medic_point_f, fight_line, ambush_bluff, bluff_wall, wreck_row, river_sink, deep_river |

| Second-level cell ID | Owning first-level district | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ford_south | river_ford | South-Bank Waiting Ground | actual second-level cell of South-Bank Waiting Ground | (0, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| clear_gap | river_ford | South-Bank Raft-Boarding Clearance Passage | actual second-level cell of South-Bank Raft-Boarding Clearance Passage | (0, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| ferry_raft | river_ford | South-Bank Ferry Raft Berth | actual second-level cell of South-Bank Ferry Raft Berth | (0, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| river_near | river_ford | South-Half River Raft Segment | actual second-level cell of South-Half River Raft Segment | (0, -3) | river | ["raft_only"] | true / true | Assets/terrain/Li/river.json |
| river_mid | river_ford | Midstream Raft Segment | actual second-level cell of Midstream Raft Segment | (0, -4) | river | ["raft_only"] | true / true | Assets/terrain/Li/river.json |
| river_far | river_ford | North-Half River Raft Segment | actual second-level cell of North-Half River Raft Segment | (0, -5) | river | ["raft_only"] | true / true | Assets/terrain/Li/river.json |
| ford_north | river_ford | North-Bank Berth | actual second-level cell of North-Bank Berth | (0, -6) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| stack_lane | river_ford | North-Bank Grain Road into the Depot | actual second-level cell of North-Bank Grain Road into the Depot | (1, -6) | road | [] | true / true | Assets/terrain/Li/road.json |
| ford_stack | river_ford | North-Bank Ford Depot | actual second-level cell of North-Bank Ford Depot | (2, -6) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| medic_point_f | river_ford | North-Bank Ford Medical Point | actual second-level cell of North-Bank Ford Medical Point | (2, -7) | clinic | [] | true / true | Assets/terrain/Li/clinic.json |
| fight_line | river_ford | South-Bank Battle Line | actual second-level cell of South-Bank Battle Line | (-1, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| ambush_bluff | river_ford | Ambushers' Cliff-Mouth Platform | actual second-level cell of Ambushers' Cliff-Mouth Platform | (-2, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| bluff_wall | river_ford | Steep Cliff Outside the Ambush Platform | actual second-level cell of Steep Cliff Outside the Ambush Platform | (-2, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| wreck_row | river_ford | South-Bank Wreck Inspection Beach | actual second-level cell of South-Bank Wreck Inspection Beach | (1, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| river_sink | river_ford | Midstream-Side Sunken Wreck Spot | actual second-level cell of Midstream-Side Sunken Wreck Spot | (1, -4) | river | ["sunk_objects_only"] | true / false | Assets/terrain/Li/river.json |
| deep_river | river_ford | Deep Water Beyond the Main Channel | actual second-level cell of Deep Water Beyond the Main Channel | (-1, -4) | river | [] | true / false | Assets/terrain/Li/river.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ford_south__clear_gap | ford_south | clear_gap | path | ford_south to clear_gap | adjacent road segment within the same district | [] | true / true |
| clear_gap__ferry_raft | clear_gap | ferry_raft | path | clear_gap to ferry_raft | adjacent road segment within the same district | [] | true / true |
| ford_north__stack_lane | ford_north | stack_lane | path | ford_north to stack_lane | adjacent road segment within the same district | [] | true / true |
| stack_lane__ford_stack | stack_lane | ford_stack | path | stack_lane to ford_stack | adjacent road segment within the same district | [] | true / true |
| ford_stack__medic_point_f | ford_stack | medic_point_f | path | ford_stack to medic_point_f | adjacent road segment within the same district | [] | true / true |
| ford_south__fight_line | ford_south | fight_line | path | ford_south to fight_line | adjacent road segment within the same district | [] | true / true |
| fight_line__ambush_bluff | fight_line | ambush_bluff | path | fight_line to ambush_bluff | adjacent road segment within the same district | [] | true / true |
| ford_south__wreck_row | ford_south | wreck_row | path | ford_south to wreck_row | adjacent road segment within the same district | [] | true / true |
| ferry_raft__river_near | ferry_raft | river_near | waterway | ferry_raft to river_near | adjacent road segment within the same district | ["raft_only"] | true / true |
| river_near__river_mid | river_near | river_mid | waterway | river_near to river_mid | adjacent road segment within the same district | ["raft_only"] | true / true |
| river_mid__river_far | river_mid | river_far | waterway | river_mid to river_far | adjacent road segment within the same district | ["raft_only"] | true / true |
| river_far__ford_north | river_far | ford_north | waterway | river_far to ford_north | adjacent road segment within the same district | ["raft_only"] | true / true |
| river_mid__river_sink | river_mid | river_sink | accident | river_mid to river_sink | adjacent road segment within the same district | ["sunk_objects_only"] | true / true |
| marker_row__ford_south | marker_row | ford_south | path | marker_row to ford_south | district boundary junction | [] | true / true |

```mermaid
flowchart LR
  G_ford_south["South-Bank Waiting Ground<br/>ford_south<br/>(0, 0)"]
  G_clear_gap["South-Bank Raft-Boarding Clearance Passage<br/>clear_gap<br/>(0, -1)"]
  G_ferry_raft["South-Bank Ferry Raft Berth<br/>ferry_raft<br/>(0, -2)"]
  G_river_near["South-Half River Raft Segment<br/>river_near<br/>(0, -3)"]
  G_river_mid["Midstream Raft Segment<br/>river_mid<br/>(0, -4)"]
  G_river_far["North-Half River Raft Segment<br/>river_far<br/>(0, -5)"]
  G_ford_north["North-Bank Berth<br/>ford_north<br/>(0, -6)"]
  G_stack_lane["North-Bank Grain Road into the Depot<br/>stack_lane<br/>(1, -6)"]
  G_ford_stack["North-Bank Ford Depot<br/>ford_stack<br/>(2, -6)"]
  G_medic_point_f["North-Bank Ford Medical Point<br/>medic_point_f<br/>(2, -7)"]
  G_fight_line["South-Bank Battle Line<br/>fight_line<br/>(-1, 0)"]
  G_ambush_bluff["Ambushers' Cliff-Mouth Platform<br/>ambush_bluff<br/>(-2, 0)"]
  G_bluff_wall["Steep Cliff Outside the Ambush Platform<br/>bluff_wall<br/>(-2, -1)"]
  G_wreck_row["South-Bank Wreck Inspection Beach<br/>wreck_row<br/>(1, 0)"]
  G_river_sink["Midstream-Side Sunken Wreck Spot<br/>river_sink<br/>(1, -4)"]
  G_deep_river["Deep Water Beyond the Main Channel<br/>deep_river<br/>(-1, -4)"]
  G_ford_south ---|path| G_clear_gap
  G_clear_gap ---|path| G_ferry_raft
  G_ford_north ---|path| G_stack_lane
  G_stack_lane ---|path| G_ford_stack
  G_ford_stack ---|path| G_medic_point_f
  G_ford_south ---|path| G_fight_line
  G_fight_line ---|path| G_ambush_bluff
  G_ford_south ---|path| G_wreck_row
  G_ferry_raft ---|waterway| G_river_near
  G_river_near ---|waterway| G_river_mid
  G_river_mid ---|waterway| G_river_far
  G_river_far ---|waterway| G_ford_north
  G_river_mid ---|accident| G_river_sink
  G_marker_row ---|path| G_ford_south
```

## Round 4

This Round adds 20 cells and 19 edges; existing districts and dynamic states are not reset.

| First-level district ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| river_ford | grain_route_graph | Ford District | limited roads and functional areas of Ford District | 1 | null | side_path, side_approach, side_gate, side_zhai, main_zhai |
| front_camp | grain_route_graph | Front Camp | limited roads and functional areas of Front Camp | 1 | null | branch_gully, gully_lane, night_camp_g, night_road, dawn_turn, outpost_pick, gate_approach, gate_pick, false_entry, false_trail, front_gate, camp_entry, med_lane, medic_front, camp_wall |

| Second-level cell ID | Owning first-level district | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| side_path | river_ford | Side Camp Approach Mountain Path | actual second-level cell of Side Camp Approach Mountain Path | (3, -6) | road | [] | true / true | Assets/terrain/Li/road.json |
| side_approach | river_ford | Side Camp Outer Road | actual second-level cell of Side Camp Outer Road | (3, -7) | road | [] | true / true | Assets/terrain/Li/road.json |
| side_gate | river_ford | Side Camp Mouth | actual second-level cell of Side Camp Mouth | (3, -8) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| side_zhai | river_ford | Feint Target Side Camp | actual second-level cell of Feint Target Side Camp | (2, -8) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| main_zhai | river_ford | Distant View of the Enemy Main Camp Across the Valley | actual second-level cell of Distant View of the Enemy Main Camp Across the Valley | (5, -8) | ridge | [] | true / false | Assets/terrain/Li/ridge.json |
| branch_gully | front_camp | Dry Valley Entrance | actual second-level cell of Dry Valley Entrance | (0, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| gully_lane | front_camp | Dry Valley March Segment | actual second-level cell of Dry Valley March Segment | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_camp_g | front_camp | Valley-Mouth Night Camp | actual second-level cell of Valley-Mouth Night Camp | (2, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| night_road | front_camp | Valley-Mouth Night Road | actual second-level cell of Valley-Mouth Night Road | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| dawn_turn | front_camp | Dawn Turn Outside Camp | actual second-level cell of Dawn Turn Outside Camp | (4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| outpost_pick | front_camp | Front-Line Outer Pass-Check Post | actual second-level cell of Front-Line Outer Pass-Check Post | (5, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| gate_approach | front_camp | Camp Approach Road | actual second-level cell of Camp Approach Road | (6, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| gate_pick | front_camp | Camp Outer Gate Lane | actual second-level cell of Camp Outer Gate Lane | (7, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| false_entry | front_camp | Feint Trail Fork | actual second-level cell of Feint Trail Fork | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| false_trail | front_camp | Feint Trail Mouth | actual second-level cell of Feint Trail Mouth | (0, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| front_gate | front_camp | Front Camp Gate | actual second-level cell of Front Camp Gate | (8, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| camp_entry | front_camp | Camp Entry Corridor | actual second-level cell of Camp Entry Corridor | (9, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| med_lane | front_camp | Camp Medical Transfer Lane | actual second-level cell of Camp Medical Transfer Lane | (8, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| medic_front | front_camp | Camp Medical Station | actual second-level cell of Camp Medical Station | (8, 2) | clinic | [] | true / true | Assets/terrain/Li/clinic.json |
| camp_wall | front_camp | Impassable Camp Wall | actual second-level cell of Impassable Camp Wall | (7, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ford_stack__side_path | ford_stack | side_path | path | ford_stack to side_path | adjacent road segment within the same district | [] | true / true |
| side_path__side_approach | side_path | side_approach | path | side_path to side_approach | adjacent road segment within the same district | [] | true / true |
| side_approach__side_gate | side_approach | side_gate | path | side_approach to side_gate | adjacent road segment within the same district | [] | true / true |
| side_gate__side_zhai | side_gate | side_zhai | path | side_gate to side_zhai | adjacent road segment within the same district | [] | true / true |
| branch_gully__gully_lane | branch_gully | gully_lane | path | branch_gully to gully_lane | adjacent road segment within the same district | [] | true / true |
| gully_lane__night_camp_g | gully_lane | night_camp_g | path | gully_lane to night_camp_g | adjacent road segment within the same district | [] | true / true |
| night_camp_g__night_road | night_camp_g | night_road | path | night_camp_g to night_road | adjacent road segment within the same district | [] | true / true |
| night_road__dawn_turn | night_road | dawn_turn | path | night_road to dawn_turn | adjacent road segment within the same district | [] | true / true |
| dawn_turn__outpost_pick | dawn_turn | outpost_pick | path | dawn_turn to outpost_pick | adjacent road segment within the same district | [] | true / true |
| outpost_pick__gate_approach | outpost_pick | gate_approach | path | outpost_pick to gate_approach | adjacent road segment within the same district | [] | true / true |
| gate_approach__gate_pick | gate_approach | gate_pick | path | gate_approach to gate_pick | adjacent road segment within the same district | [] | true / true |
| gate_pick__front_gate | gate_pick | front_gate | path | gate_pick to front_gate | adjacent road segment within the same district | [] | true / true |
| front_gate__camp_entry | front_gate | camp_entry | path | front_gate to camp_entry | adjacent road segment within the same district | [] | true / true |
| camp_entry__med_lane | camp_entry | med_lane | path | camp_entry to med_lane | adjacent road segment within the same district | [] | true / true |
| med_lane__medic_front | med_lane | medic_front | path | med_lane to medic_front | adjacent road segment within the same district | [] | true / true |
| branch_gully__false_entry | branch_gully | false_entry | path | branch_gully to false_entry | adjacent road segment within the same district | [] | true / true |
| false_entry__false_trail | false_entry | false_trail | path | false_entry to false_trail | adjacent road segment within the same district | [] | true / true |
| ford_stack__branch_gully | ford_stack | branch_gully | path | ford_stack to branch_gully | district boundary junction | [] | true / true |
| false_trail__side_approach | false_trail | side_approach | path | false_trail to side_approach | district boundary junction | [] | true / true |

```mermaid
flowchart LR
  G_side_path["Side Camp Approach Mountain Path<br/>side_path<br/>(3, -6)"]
  G_side_approach["Side Camp Outer Road<br/>side_approach<br/>(3, -7)"]
  G_side_gate["Side Camp Mouth<br/>side_gate<br/>(3, -8)"]
  G_side_zhai["Feint Target Side Camp<br/>side_zhai<br/>(2, -8)"]
  G_main_zhai["Distant View of the Enemy Main Camp Across the Valley<br/>main_zhai<br/>(5, -8)"]
  G_branch_gully["Dry Valley Entrance<br/>branch_gully<br/>(0, 0)"]
  G_gully_lane["Dry Valley March Segment<br/>gully_lane<br/>(1, 0)"]
  G_night_camp_g["Valley-Mouth Night Camp<br/>night_camp_g<br/>(2, 0)"]
  G_night_road["Valley-Mouth Night Road<br/>night_road<br/>(3, 0)"]
  G_dawn_turn["Dawn Turn Outside Camp<br/>dawn_turn<br/>(4, 0)"]
  G_outpost_pick["Front-Line Outer Pass-Check Post<br/>outpost_pick<br/>(5, 0)"]
  G_gate_approach["Camp Approach Road<br/>gate_approach<br/>(6, 0)"]
  G_gate_pick["Camp Outer Gate Lane<br/>gate_pick<br/>(7, 0)"]
  G_false_entry["Feint Trail Fork<br/>false_entry<br/>(0, 1)"]
  G_false_trail["Feint Trail Mouth<br/>false_trail<br/>(0, 2)"]
  G_front_gate["Front Camp Gate<br/>front_gate<br/>(8, 0)"]
  G_camp_entry["Camp Entry Corridor<br/>camp_entry<br/>(9, 0)"]
  G_med_lane["Camp Medical Transfer Lane<br/>med_lane<br/>(8, 1)"]
  G_medic_front["Camp Medical Station<br/>medic_front<br/>(8, 2)"]
  G_camp_wall["Impassable Camp Wall<br/>camp_wall<br/>(7, -1)"]
  G_ford_stack ---|path| G_side_path
  G_side_path ---|path| G_side_approach
  G_side_approach ---|path| G_side_gate
  G_side_gate ---|path| G_side_zhai
  G_branch_gully ---|path| G_gully_lane
  G_gully_lane ---|path| G_night_camp_g
  G_night_camp_g ---|path| G_night_road
  G_night_road ---|path| G_dawn_turn
  G_dawn_turn ---|path| G_outpost_pick
  G_outpost_pick ---|path| G_gate_approach
  G_gate_approach ---|path| G_gate_pick
  G_gate_pick ---|path| G_front_gate
  G_front_gate ---|path| G_camp_entry
  G_camp_entry ---|path| G_med_lane
  G_med_lane ---|path| G_medic_front
  G_branch_gully ---|path| G_false_entry
  G_false_entry ---|path| G_false_trail
  G_ford_stack ---|path| G_branch_gully
  G_false_trail ---|path| G_side_approach
```

## Round 5

This Round adds 10 cells and 9 edges; existing districts and dynamic states are not reset.

| First-level district ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this Round |
| --- | --- | --- | --- | --- | --- | --- |
| front_camp | grain_route_graph | Front Camp | limited roads and functional areas of Front Camp | 1 | null | granary_lane, front_granary, muster_field, attack_lane, forward_line, breach_zhai, camp_square, report_yard, watch_tower_f, front_cliff |

| Second-level cell ID | Owning first-level district | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| granary_lane | front_camp | Granary Grain-Intake Lane | actual second-level cell of Granary Grain-Intake Lane | (10, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| front_granary | front_camp | Front-Line Camp Granary | actual second-level cell of Front-Line Camp Granary | (10, 1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| muster_field | front_camp | Counterattack Muster Field | actual second-level cell of Counterattack Muster Field | (9, -1) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| attack_lane | front_camp | Counterattack Exit Road | actual second-level cell of Counterattack Exit Road | (10, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| forward_line | front_camp | Enemy-Front Battle Line | actual second-level cell of Enemy-Front Battle Line | (11, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| breach_zhai | front_camp | Front-Line Enemy Camp Breach Ground | actual second-level cell of Front-Line Enemy Camp Breach Ground | (12, -1) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| camp_square | front_camp | Camp Affairs Square | actual second-level cell of Camp Affairs Square | (9, 1) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| report_yard | front_camp | Battle-Report Editing and Archive Yard | actual second-level cell of Battle-Report Editing and Archive Yard | (9, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| watch_tower_f | front_camp | Front-Line Watchtower | actual second-level cell of Front-Line Watchtower | (9, -2) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| front_cliff | front_camp | Counterattack Roadside Cliff | actual second-level cell of Counterattack Roadside Cliff | (11, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| camp_entry__granary_lane | camp_entry | granary_lane | path | camp_entry to granary_lane | adjacent road segment within the same district | [] | true / true |
| granary_lane__front_granary | granary_lane | front_granary | path | granary_lane to front_granary | adjacent road segment within the same district | [] | true / true |
| camp_entry__muster_field | camp_entry | muster_field | path | camp_entry to muster_field | adjacent road segment within the same district | [] | true / true |
| muster_field__attack_lane | muster_field | attack_lane | path | muster_field to attack_lane | adjacent road segment within the same district | [] | true / true |
| attack_lane__forward_line | attack_lane | forward_line | path | attack_lane to forward_line | adjacent road segment within the same district | [] | true / true |
| forward_line__breach_zhai | forward_line | breach_zhai | path | forward_line to breach_zhai | adjacent road segment within the same district | [] | true / true |
| camp_entry__camp_square | camp_entry | camp_square | path | camp_entry to camp_square | adjacent road segment within the same district | [] | true / true |
| camp_square__report_yard | camp_square | report_yard | path | camp_square to report_yard | adjacent road segment within the same district | [] | true / true |
| muster_field__watch_tower_f | muster_field | watch_tower_f | path | muster_field to watch_tower_f | adjacent road segment within the same district | [] | true / true |

```mermaid
flowchart LR
  G_granary_lane["Granary Grain-Intake Lane<br/>granary_lane<br/>(10, 0)"]
  G_front_granary["Front-Line Camp Granary<br/>front_granary<br/>(10, 1)"]
  G_muster_field["Counterattack Muster Field<br/>muster_field<br/>(9, -1)"]
  G_attack_lane["Counterattack Exit Road<br/>attack_lane<br/>(10, -1)"]
  G_forward_line["Enemy-Front Battle Line<br/>forward_line<br/>(11, -1)"]
  G_breach_zhai["Front-Line Enemy Camp Breach Ground<br/>breach_zhai<br/>(12, -1)"]
  G_camp_square["Camp Affairs Square<br/>camp_square<br/>(9, 1)"]
  G_report_yard["Battle-Report Editing and Archive Yard<br/>report_yard<br/>(9, 2)"]
  G_watch_tower_f["Front-Line Watchtower<br/>watch_tower_f<br/>(9, -2)"]
  G_front_cliff["Counterattack Roadside Cliff<br/>front_cliff<br/>(11, -2)"]
  G_camp_entry ---|path| G_granary_lane
  G_granary_lane ---|path| G_front_granary
  G_camp_entry ---|path| G_muster_field
  G_muster_field ---|path| G_attack_lane
  G_attack_lane ---|path| G_forward_line
  G_forward_line ---|path| G_breach_zhai
  G_camp_entry ---|path| G_camp_square
  G_camp_square ---|path| G_report_yard
  G_muster_field ---|path| G_watch_tower_f
```
