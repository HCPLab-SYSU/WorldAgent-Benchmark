# Li_014: Graph Breakdown

- Graph root: `dune_caravan_graph`; name: Sand-Sea Water Supply Line Map; description: Initial empty map of the Sand-Sea Water Supply Line case; `asset_path`: `null`
- Initial Graph: the three difficulties contain only the root and empty connections.

Four local flat-topped hexagonal regions with cell_size=1. Within a region all connections are directly adjacent, while cross-region edges only join at boundary roads and are never treated as a shortcut from one region center to another. The sand roads already expose the middle sections and branch roads; the well bank / vein bank can be worked while the water body itself cannot be stepped into; Rock Niche and the culvert are different sheltering branches, and the independent medical tent is not a fork outside the canyon mouth. Blank areas outside the map, rock walls, deep water and quicksand hollows cannot be crossed.

Marker permits, the noon ban, storm sheltering and the no-unloading-before-acceptance rule are behavior rules checked from story conditions, and are not replaced by closing all cells from nothing; the Graph only provides the possible physical passages and natural obstacles, and does not pre-write 'marker set', 'water surveyed' or task completion. The current story is the dry season, the dry canyon passage is open, and impassability in the rainy season is a geographic note that does not fabricate rain this round.

## Round 1

This round adds a complete subregion and its boundary joints; previous regions persist.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| caravan_camp | dune_caravan_graph | Caravan Camp | Complete camp and outer edge for assembly, water drawing and departure | 1 | null | camp_court, ration_shed, log_tent, well_row, camel_pen, saddle_rack, guide_hut, camp_gate_lane, gate_mound, sand_approach, sand_edge, edge_camp, marker_lane, marker_first, well_depth, camp_dune, camp_fence |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| camp_court | caravan_camp | Assembly Ground | Assembly Ground's real spatial cell | (0, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| ration_shed | caravan_camp | Ration Shed | Ration Shed's real spatial cell | (1, 1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| log_tent | caravan_camp | Log Tent | Log Tent's real spatial cell | (-1, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| well_row | caravan_camp | Well Row Bank | Well Row Bank's real spatial cell | (0, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| camel_pen | caravan_camp | Camel Pen | Camel Pen's real spatial cell | (0, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| saddle_rack | caravan_camp | Saddle Rack | Saddle Rack's real spatial cell | (1, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| guide_hut | caravan_camp | Guide Hut | Guide Hut's real spatial cell | (-1, 1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| camp_gate_lane | caravan_camp | Camp Gate Lane | Camp Gate Lane's real spatial cell | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| gate_mound | caravan_camp | Gate Mound | Gate Mound's real spatial cell | (2, 0) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| sand_approach | caravan_camp | Sand Approach | Sand Approach's real spatial cell | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| sand_edge | caravan_camp | Sand Edge | Sand Edge's real spatial cell | (4, 0) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| edge_camp | caravan_camp | Edge Camp | Edge Camp's real spatial cell | (4, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| marker_lane | caravan_camp | Marker Lane | Marker Lane's real spatial cell | (5, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| marker_first | caravan_camp | First Marker and Tank Jia Ground | First Marker and Tank Jia Ground's real spatial cell | (6, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| well_depth | caravan_camp | Well Row Water | Well Row Water's real spatial cell | (0, 2) | river | [] | true / false | Assets/terrain/Li/river.json |
| camp_dune | caravan_camp | Camp Impassable Steep Dune | Camp Impassable Steep Dune's real spatial cell | (3, 1) | ridge | [] | true / false | Assets/terrain/Li/ridge.json |
| camp_fence | caravan_camp | Camel Pen Outer Fence | Camel Pen Outer Fence's real spatial cell | (0, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| camp_court_log_tent | camp_court | log_tent | road | camp_court to log_tent | real passage between adjacent cells | [] | true / true |
| camp_court_well_row | camp_court | well_row | road | camp_court to well_row | real passage between adjacent cells | [] | true / true |
| camp_court_camel_pen | camp_court | camel_pen | road | camp_court to camel_pen | real passage between adjacent cells | [] | true / true |
| camp_court_saddle_rack | camp_court | saddle_rack | road | camp_court to saddle_rack | real passage between adjacent cells | [] | true / true |
| camp_court_guide_hut | camp_court | guide_hut | road | camp_court to guide_hut | real passage between adjacent cells | [] | true / true |
| camp_court_camp_gate_lane | camp_court | camp_gate_lane | road | camp_court to camp_gate_lane | real passage between adjacent cells | [] | true / true |
| well_row_ration_shed | well_row | ration_shed | road | well_row to ration_shed | real passage between adjacent cells | [] | true / true |
| camp_gate_lane_ration_shed | camp_gate_lane | ration_shed | road | camp_gate_lane to ration_shed | real passage between adjacent cells | [] | true / true |
| camp_gate_lane_gate_mound | camp_gate_lane | gate_mound | road | camp_gate_lane to gate_mound | real passage between adjacent cells | [] | true / true |
| gate_mound_sand_approach | gate_mound | sand_approach | road | gate_mound to sand_approach | real passage between adjacent cells | [] | true / true |
| sand_approach_sand_edge | sand_approach | sand_edge | road | sand_approach to sand_edge | real passage between adjacent cells | [] | true / true |
| sand_edge_edge_camp | sand_edge | edge_camp | road | sand_edge to edge_camp | real passage between adjacent cells | [] | true / true |
| sand_edge_marker_lane | sand_edge | marker_lane | road | sand_edge to marker_lane | real passage between adjacent cells | [] | true / true |
| marker_lane_marker_first | marker_lane | marker_first | road | marker_lane to marker_first | real passage between adjacent cells | [] | true / true |

```mermaid
flowchart LR
  G_camp_court["Assembly Ground<br/>camp_court<br/>(0, 0)"]
  G_ration_shed["Ration Shed<br/>ration_shed<br/>(1, 1)"]
  G_log_tent["Log Tent<br/>log_tent<br/>(-1, 0)"]
  G_well_row["Well Row Bank<br/>well_row<br/>(0, 1)"]
  G_camel_pen["Camel Pen<br/>camel_pen<br/>(0, -1)"]
  G_saddle_rack["Saddle Rack<br/>saddle_rack<br/>(1, -1)"]
  G_guide_hut["Guide Hut<br/>guide_hut<br/>(-1, 1)"]
  G_camp_gate_lane["Camp Gate Lane<br/>camp_gate_lane<br/>(1, 0)"]
  G_gate_mound["Gate Mound<br/>gate_mound<br/>(2, 0)"]
  G_sand_approach["Sand Approach<br/>sand_approach<br/>(3, 0)"]
  G_sand_edge["Sand Edge<br/>sand_edge<br/>(4, 0)"]
  G_edge_camp["Edge Camp<br/>edge_camp<br/>(4, 1)"]
  G_marker_lane["Marker Lane<br/>marker_lane<br/>(5, 0)"]
  G_marker_first["First Marker and Tank Jia Ground<br/>marker_first<br/>(6, 0)"]
  G_well_depth["Well Row Water<br/>well_depth<br/>(0, 2) [not enterable]"]
  G_camp_dune["Camp Impassable Steep Dune<br/>camp_dune<br/>(3, 1) [not enterable]"]
  G_camp_fence["Camel Pen Outer Fence<br/>camp_fence<br/>(0, -2) [not enterable]"]
  G_camp_court ---|road| G_log_tent
  G_camp_court ---|road| G_well_row
  G_camp_court ---|road| G_camel_pen
  G_camp_court ---|road| G_saddle_rack
  G_camp_court ---|road| G_guide_hut
  G_camp_court ---|road| G_camp_gate_lane
  G_well_row ---|road| G_ration_shed
  G_camp_gate_lane ---|road| G_ration_shed
  G_camp_gate_lane ---|road| G_gate_mound
  G_gate_mound ---|road| G_sand_approach
  G_sand_approach ---|road| G_sand_edge
  G_sand_edge ---|road| G_edge_camp
  G_sand_edge ---|road| G_marker_lane
  G_marker_lane ---|road| G_marker_first
```

## Round 2

This round adds a complete subregion and its boundary joints; previous regions persist.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| dune_belt | dune_caravan_graph | Dune Belt | Main road, noon rest, lookout and water-resupply branches | 1 | null | dune_gate, dune_entry_lane, noon_rest, night_approach, night_lane_a, night_mid, night_lane_b, tank_lane, tank_yi, ruin_lane, lookout_ruin, crest_lane, dune_crest, camel_lane, star_path, star_flat, south_lane, dune_south, south_link, quicksand, dune_face |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| dune_gate | dune_belt | Dune Gate | Dune Gate's real spatial cell | (0, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| dune_entry_lane | dune_belt | Dune Entry Lane | Dune Entry Lane's real spatial cell | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| noon_rest | dune_belt | Noon Rest | Noon Rest's real spatial cell | (2, 0) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| night_approach | dune_belt | Night Approach | Night Approach's real spatial cell | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_lane_a | dune_belt | Night Lane A | Night Lane A's real spatial cell | (4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_mid | dune_belt | Night Mid | Night Mid's real spatial cell | (5, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_lane_b | dune_belt | Night Lane B | Night Lane B's real spatial cell | (6, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| tank_lane | dune_belt | Tank Lane | Tank Lane's real spatial cell | (5, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| tank_yi | dune_belt | Tank Yi Bank | Tank Yi Bank's real spatial cell | (4, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| ruin_lane | dune_belt | Ruin Lane | Ruin Lane's real spatial cell | (4, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| lookout_ruin | dune_belt | Lookout Ruin | Lookout Ruin's real spatial cell | (4, -2) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| crest_lane | dune_belt | Crest Lane | Crest Lane's real spatial cell | (3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| dune_crest | dune_belt | Dune Crest | Dune Crest's real spatial cell | (3, -2) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| camel_lane | dune_belt | Camel Lane | Camel Lane's real spatial cell | (6, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| star_path | dune_belt | Star Path | Star Path's real spatial cell | (1, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| star_flat | dune_belt | Star Flat | Star Flat's real spatial cell | (1, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| south_lane | dune_belt | South Lane | South Lane's real spatial cell | (2, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| dune_south | dune_belt | Dune South | Dune South's real spatial cell | (2, 2) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| south_link | dune_belt | South Link | South Link's real spatial cell | (3, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| quicksand | dune_belt | Quicksand | Quicksand's real spatial cell | (3, -3) | sand | [] | true / false | Assets/terrain/Li/sand.json |
| dune_face | dune_belt | Dune Face | Dune Face's real spatial cell | (5, -2) | ridge | [] | true / false | Assets/terrain/Li/ridge.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| dune_gate_dune_entry_lane | dune_gate | dune_entry_lane | road | dune_gate to dune_entry_lane | real passage between adjacent cells | [] | true / true |
| dune_entry_lane_noon_rest | dune_entry_lane | noon_rest | road | dune_entry_lane to noon_rest | real passage between adjacent cells | [] | true / true |
| noon_rest_night_approach | noon_rest | night_approach | road | noon_rest to night_approach | real passage between adjacent cells | [] | true / true |
| night_approach_night_lane_a | night_approach | night_lane_a | road | night_approach to night_lane_a | real passage between adjacent cells | [] | true / true |
| night_lane_a_night_mid | night_lane_a | night_mid | road | night_lane_a to night_mid | real passage between adjacent cells | [] | true / true |
| night_mid_night_lane_b | night_mid | night_lane_b | road | night_mid to night_lane_b | real passage between adjacent cells | [] | true / true |
| night_lane_b_camel_lane | night_lane_b | camel_lane | road | night_lane_b to camel_lane | real passage between adjacent cells | [] | true / true |
| night_lane_b_tank_lane | night_lane_b | tank_lane | road | night_lane_b to tank_lane | real passage between adjacent cells | [] | true / true |
| tank_lane_tank_yi | tank_lane | tank_yi | road | tank_lane to tank_yi | real passage between adjacent cells | [] | true / true |
| night_lane_a_ruin_lane | night_lane_a | ruin_lane | road | night_lane_a to ruin_lane | real passage between adjacent cells | [] | true / true |
| ruin_lane_lookout_ruin | ruin_lane | lookout_ruin | road | ruin_lane to lookout_ruin | real passage between adjacent cells | [] | true / true |
| night_approach_crest_lane | night_approach | crest_lane | road | night_approach to crest_lane | real passage between adjacent cells | [] | true / true |
| crest_lane_dune_crest | crest_lane | dune_crest | road | crest_lane to dune_crest | real passage between adjacent cells | [] | true / true |
| dune_crest_lookout_ruin | dune_crest | lookout_ruin | road | dune_crest to lookout_ruin | real passage between adjacent cells | [] | true / true |
| dune_gate_star_path | dune_gate | star_path | road | dune_gate to star_path | real passage between adjacent cells | [] | true / true |
| star_path_star_flat | star_path | star_flat | road | star_path to star_flat | real passage between adjacent cells | [] | true / true |
| noon_rest_south_lane | noon_rest | south_lane | road | noon_rest to south_lane | real passage between adjacent cells | [] | true / true |
| south_lane_dune_south | south_lane | dune_south | road | south_lane to dune_south | real passage between adjacent cells | [] | true / true |
| dune_south_south_link | dune_south | south_link | road | dune_south to south_link | real passage between adjacent cells | [] | true / true |
| south_link_tank_yi | south_link | tank_yi | road | south_link to tank_yi | real passage between adjacent cells | [] | true / true |
| marker_first_dune_gate | marker_first | dune_gate | road | marker_first to dune_gate | The only cross-region boundary joint between the camp outer edge and Dune Gate; first reach the first-marker ground, never jump from the camp interior into the deep dune | [] | true / true |

```mermaid
flowchart LR
  G_dune_gate["Dune Gate<br/>dune_gate<br/>(0, 0)"]
  G_dune_entry_lane["Dune Entry Lane<br/>dune_entry_lane<br/>(1, 0)"]
  G_noon_rest["Noon Rest<br/>noon_rest<br/>(2, 0)"]
  G_night_approach["Night Approach<br/>night_approach<br/>(3, 0)"]
  G_night_lane_a["Night Lane A<br/>night_lane_a<br/>(4, 0)"]
  G_night_mid["Night Mid<br/>night_mid<br/>(5, 0)"]
  G_night_lane_b["Night Lane B<br/>night_lane_b<br/>(6, 0)"]
  G_tank_lane["Tank Lane<br/>tank_lane<br/>(5, 1)"]
  G_tank_yi["Tank Yi Bank<br/>tank_yi<br/>(4, 2)"]
  G_ruin_lane["Ruin Lane<br/>ruin_lane<br/>(4, -1)"]
  G_lookout_ruin["Lookout Ruin<br/>lookout_ruin<br/>(4, -2)"]
  G_crest_lane["Crest Lane<br/>crest_lane<br/>(3, -1)"]
  G_dune_crest["Dune Crest<br/>dune_crest<br/>(3, -2)"]
  G_camel_lane["Camel Lane<br/>camel_lane<br/>(6, 1)"]
  G_star_path["Star Path<br/>star_path<br/>(1, -1)"]
  G_star_flat["Star Flat<br/>star_flat<br/>(1, -2)"]
  G_south_lane["South Lane<br/>south_lane<br/>(2, 1)"]
  G_dune_south["Dune South<br/>dune_south<br/>(2, 2)"]
  G_south_link["South Link<br/>south_link<br/>(3, 2)"]
  G_quicksand["Quicksand<br/>quicksand<br/>(3, -3) [not enterable]"]
  G_dune_face["Dune Face<br/>dune_face<br/>(5, -2) [not enterable]"]
  G_dune_gate ---|road| G_dune_entry_lane
  G_dune_entry_lane ---|road| G_noon_rest
  G_noon_rest ---|road| G_night_approach
  G_night_approach ---|road| G_night_lane_a
  G_night_lane_a ---|road| G_night_mid
  G_night_mid ---|road| G_night_lane_b
  G_night_lane_b ---|road| G_camel_lane
  G_night_lane_b ---|road| G_tank_lane
  G_tank_lane ---|road| G_tank_yi
  G_night_lane_a ---|road| G_ruin_lane
  G_ruin_lane ---|road| G_lookout_ruin
  G_night_approach ---|road| G_crest_lane
  G_crest_lane ---|road| G_dune_crest
  G_dune_crest ---|road| G_lookout_ruin
  G_dune_gate ---|road| G_star_path
  G_star_path ---|road| G_star_flat
  G_noon_rest ---|road| G_south_lane
  G_south_lane ---|road| G_dune_south
  G_dune_south ---|road| G_south_link
  G_south_link ---|road| G_tank_yi
  G_marker_first ---|road| G_dune_gate
```

## Round 3

This round adds a complete subregion and its boundary joints; previous regions persist.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| dry_canyon | dune_caravan_graph | Dry Canyon | Dry valley for split sheltering, water survey, tracking and the medical tent | 1 | null | canyon_mouth, shelter_fork, rock_path, rock_niche, culvert_path, culvert_hole, vein_path, vein_bend, tank_bing, trace_path, lost_track, canyon_exit, buried_path, buried_row, wind_record, canyon_gather, med_path, med_camp, canyon_wall, vein_water, storm_scour |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| canyon_mouth | dry_canyon | Canyon Mouth | Canyon Mouth's real spatial cell | (0, 0) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| shelter_fork | dry_canyon | Shelter Fork | Shelter Fork's real spatial cell | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| rock_path | dry_canyon | Rock Path | Rock Path's real spatial cell | (2, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| rock_niche | dry_canyon | Rock Niche | Rock Niche's real spatial cell | (3, -2) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| culvert_path | dry_canyon | Culvert Path | Culvert Path's real spatial cell | (1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| culvert_hole | dry_canyon | Culvert Hole | Culvert Hole's real spatial cell | (1, 2) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| vein_path | dry_canyon | Vein Path | Vein Path's real spatial cell | (2, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| vein_bend | dry_canyon | Vein Bend | Vein Bend's real spatial cell | (3, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| tank_bing | dry_canyon | Tank Bing Bank | Tank Bing Bank's real spatial cell | (4, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| trace_path | dry_canyon | Trace Path | Trace Path's real spatial cell | (3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| lost_track | dry_canyon | Lost Track | Lost Track's real spatial cell | (4, -1) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| canyon_exit | dry_canyon | Canyon Exit | Canyon Exit's real spatial cell | (5, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| buried_path | dry_canyon | Buried Path | Buried Path's real spatial cell | (1, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| buried_row | dry_canyon | Buried Row | Buried Row's real spatial cell | (2, -2) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| wind_record | dry_canyon | Wind Record | Wind Record's real spatial cell | (0, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| canyon_gather | dry_canyon | Canyon Gather | Canyon Gather's real spatial cell | (2, 0) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| med_path | dry_canyon | Med Path | Med Path's real spatial cell | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| med_camp | dry_canyon | Med Camp | Med Camp's real spatial cell | (4, 0) | clinic | [] | true / true | Assets/terrain/Li/clinic.json |
| canyon_wall | dry_canyon | Canyon Wall | Canyon Wall's real spatial cell | (2, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| vein_water | dry_canyon | Vein Water | Vein Water's real spatial cell | (3, 3) | river | [] | true / false | Assets/terrain/Li/river.json |
| storm_scour | dry_canyon | Storm Scour | Storm Scour's real spatial cell | (0, 2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| canyon_mouth_shelter_fork | canyon_mouth | shelter_fork | road | canyon_mouth to shelter_fork | real passage between adjacent cells | [] | true / true |
| shelter_fork_rock_path | shelter_fork | rock_path | road | shelter_fork to rock_path | real passage between adjacent cells | [] | true / true |
| rock_path_rock_niche | rock_path | rock_niche | road | rock_path to rock_niche | real passage between adjacent cells | [] | true / true |
| shelter_fork_culvert_path | shelter_fork | culvert_path | road | shelter_fork to culvert_path | real passage between adjacent cells | [] | true / true |
| culvert_path_culvert_hole | culvert_path | culvert_hole | road | culvert_path to culvert_hole | real passage between adjacent cells | [] | true / true |
| culvert_hole_vein_path | culvert_hole | vein_path | road | culvert_hole to vein_path | real passage between adjacent cells | [] | true / true |
| vein_path_vein_bend | vein_path | vein_bend | road | vein_path to vein_bend | real passage between adjacent cells | [] | true / true |
| vein_bend_tank_bing | vein_bend | tank_bing | road | vein_bend to tank_bing | real passage between adjacent cells | [] | true / true |
| rock_path_trace_path | rock_path | trace_path | road | rock_path to trace_path | real passage between adjacent cells | [] | true / true |
| trace_path_lost_track | trace_path | lost_track | road | trace_path to lost_track | real passage between adjacent cells | [] | true / true |
| lost_track_canyon_exit | lost_track | canyon_exit | road | lost_track to canyon_exit | real passage between adjacent cells | [] | true / true |
| canyon_mouth_buried_path | canyon_mouth | buried_path | road | canyon_mouth to buried_path | real passage between adjacent cells | [] | true / true |
| buried_path_buried_row | buried_path | buried_row | road | buried_path to buried_row | real passage between adjacent cells | [] | true / true |
| canyon_mouth_wind_record | canyon_mouth | wind_record | road | canyon_mouth to wind_record | real passage between adjacent cells | [] | true / true |
| shelter_fork_canyon_gather | shelter_fork | canyon_gather | road | shelter_fork to canyon_gather | real passage between adjacent cells | [] | true / true |
| canyon_gather_med_path | canyon_gather | med_path | road | canyon_gather to med_path | real passage between adjacent cells | [] | true / true |
| med_path_med_camp | med_path | med_camp | road | med_path to med_camp | real passage between adjacent cells | [] | true / true |
| med_camp_canyon_exit | med_camp | canyon_exit | road | med_camp to canyon_exit | real passage between adjacent cells | [] | true / true |
| night_lane_b_canyon_mouth | night_lane_b | canyon_mouth | road | night_lane_b to canyon_mouth | Cross-region boundary joint between the end of Night Lane B and the dry-canyon entrance; after entering the canyon mouth you must still follow the fork to Rock Niche or Culvert Hole | [] | true / true |

```mermaid
flowchart LR
  G_canyon_mouth["Canyon Mouth<br/>canyon_mouth<br/>(0, 0)"]
  G_shelter_fork["Shelter Fork<br/>shelter_fork<br/>(1, 0)"]
  G_rock_path["Rock Path<br/>rock_path<br/>(2, -1)"]
  G_rock_niche["Rock Niche<br/>rock_niche<br/>(3, -2)"]
  G_culvert_path["Culvert Path<br/>culvert_path<br/>(1, 1)"]
  G_culvert_hole["Culvert Hole<br/>culvert_hole<br/>(1, 2)"]
  G_vein_path["Vein Path<br/>vein_path<br/>(2, 2)"]
  G_vein_bend["Vein Bend<br/>vein_bend<br/>(3, 2)"]
  G_tank_bing["Tank Bing Bank<br/>tank_bing<br/>(4, 2)"]
  G_trace_path["Trace Path<br/>trace_path<br/>(3, -1)"]
  G_lost_track["Lost Track<br/>lost_track<br/>(4, -1)"]
  G_canyon_exit["Canyon Exit<br/>canyon_exit<br/>(5, -1)"]
  G_buried_path["Buried Path<br/>buried_path<br/>(1, -1)"]
  G_buried_row["Buried Row<br/>buried_row<br/>(2, -2)"]
  G_wind_record["Wind Record<br/>wind_record<br/>(0, 1)"]
  G_canyon_gather["Canyon Gather<br/>canyon_gather<br/>(2, 0)"]
  G_med_path["Med Path<br/>med_path<br/>(3, 0)"]
  G_med_camp["Med Camp<br/>med_camp<br/>(4, 0)"]
  G_canyon_wall["Canyon Wall<br/>canyon_wall<br/>(2, 1) [not enterable]"]
  G_vein_water["Vein Water<br/>vein_water<br/>(3, 3) [not enterable]"]
  G_storm_scour["Storm Scour<br/>storm_scour<br/>(0, 2) [not enterable]"]
  G_canyon_mouth ---|road| G_shelter_fork
  G_shelter_fork ---|road| G_rock_path
  G_rock_path ---|road| G_rock_niche
  G_shelter_fork ---|road| G_culvert_path
  G_culvert_path ---|road| G_culvert_hole
  G_culvert_hole ---|road| G_vein_path
  G_vein_path ---|road| G_vein_bend
  G_vein_bend ---|road| G_tank_bing
  G_rock_path ---|road| G_trace_path
  G_trace_path ---|road| G_lost_track
  G_lost_track ---|road| G_canyon_exit
  G_canyon_mouth ---|road| G_buried_path
  G_buried_path ---|road| G_buried_row
  G_canyon_mouth ---|road| G_wind_record
  G_shelter_fork ---|road| G_canyon_gather
  G_canyon_gather ---|road| G_med_path
  G_med_path ---|road| G_med_camp
  G_med_camp ---|road| G_canyon_exit
  G_night_lane_b ---|road| G_canyon_mouth
```

## Round 4

This round adds a complete subregion and its boundary joints; previous regions persist.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| oasis_green | dune_caravan_graph | Oasis | Arrival, handover, acceptance, storage and case-closing area | 1 | null | marker_end, oasis_approach, oasis_gate, palm_rows, yard_lane, trade_yard, storage_lane, stash_row, weigh_dune, tax_lane, tax_desk, archive_lane, archive_box, guild_lane, guild_hall, oasis_pool, palm_thicket, warehouse_wall |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| marker_end | oasis_green | Marker End | Marker End's real spatial cell | (0, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| oasis_approach | oasis_green | Oasis Approach | Oasis Approach's real spatial cell | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| oasis_gate | oasis_green | Oasis Gate | Oasis Gate's real spatial cell | (2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| palm_rows | oasis_green | Palm Rows | Palm Rows's real spatial cell | (3, 0) | grass | [] | true / true | Assets/terrain/Li/grass.json |
| yard_lane | oasis_green | Yard Lane | Yard Lane's real spatial cell | (3, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| trade_yard | oasis_green | Trade Yard | Trade Yard's real spatial cell | (3, 2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| storage_lane | oasis_green | Storage Lane | Storage Lane's real spatial cell | (4, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| stash_row | oasis_green | Stash Row | Stash Row's real spatial cell | (5, 2) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| weigh_dune | oasis_green | Weigh Dune | Weigh Dune's real spatial cell | (2, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| tax_lane | oasis_green | Tax Lane | Tax Lane's real spatial cell | (4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| tax_desk | oasis_green | Tax Desk Hall | Tax Desk Hall's real spatial cell | (5, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| archive_lane | oasis_green | Archive Lane | Archive Lane's real spatial cell | (4, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| archive_box | oasis_green | Archive Box | Archive Box's real spatial cell | (5, 1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| guild_lane | oasis_green | Guild Lane | Guild Lane's real spatial cell | (2, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| guild_hall | oasis_green | Guild Hall | Guild Hall's real spatial cell | (1, 3) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| oasis_pool | oasis_green | Oasis Pool | Oasis Pool's real spatial cell | (2, -1) | river | [] | true / false | Assets/terrain/Li/river.json |
| palm_thicket | oasis_green | Palm Thicket | Palm Thicket's real spatial cell | (3, -1) | grass | [] | true / false | Assets/terrain/Li/grass.json |
| warehouse_wall | oasis_green | Warehouse Wall | Warehouse Wall's real spatial cell | (6, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| marker_end_oasis_approach | marker_end | oasis_approach | road | marker_end to oasis_approach | real passage between adjacent cells | [] | true / true |
| oasis_approach_oasis_gate | oasis_approach | oasis_gate | road | oasis_approach to oasis_gate | real passage between adjacent cells | [] | true / true |
| oasis_gate_palm_rows | oasis_gate | palm_rows | road | oasis_gate to palm_rows | real passage between adjacent cells | [] | true / true |
| palm_rows_yard_lane | palm_rows | yard_lane | road | palm_rows to yard_lane | real passage between adjacent cells | [] | true / true |
| yard_lane_trade_yard | yard_lane | trade_yard | road | yard_lane to trade_yard | real passage between adjacent cells | [] | true / true |
| oasis_gate_weigh_dune | oasis_gate | weigh_dune | road | oasis_gate to weigh_dune | real passage between adjacent cells | [] | true / true |
| weigh_dune_yard_lane | weigh_dune | yard_lane | road | weigh_dune to yard_lane | real passage between adjacent cells | [] | true / true |
| trade_yard_storage_lane | trade_yard | storage_lane | road | trade_yard to storage_lane | real passage between adjacent cells | [] | true / true |
| storage_lane_stash_row | storage_lane | stash_row | road | storage_lane to stash_row | real passage between adjacent cells | [] | true / true |
| palm_rows_tax_lane | palm_rows | tax_lane | road | palm_rows to tax_lane | real passage between adjacent cells | [] | true / true |
| tax_lane_tax_desk | tax_lane | tax_desk | road | tax_lane to tax_desk | real passage between adjacent cells | [] | true / true |
| yard_lane_archive_lane | yard_lane | archive_lane | road | yard_lane to archive_lane | real passage between adjacent cells | [] | true / true |
| archive_lane_archive_box | archive_lane | archive_box | road | archive_lane to archive_box | real passage between adjacent cells | [] | true / true |
| trade_yard_guild_lane | trade_yard | guild_lane | road | trade_yard to guild_lane | real passage between adjacent cells | [] | true / true |
| guild_lane_guild_hall | guild_lane | guild_hall | road | guild_lane to guild_hall | real passage between adjacent cells | [] | true / true |
| canyon_exit_marker_end | canyon_exit | marker_end | road | canyon_exit to marker_end | Cross-region boundary joint between the dry-canyon exit fork and the oasis end marker; after the end marker you must still take the approach road to the gate | [] | true / true |

```mermaid
flowchart LR
  G_marker_end["Marker End<br/>marker_end<br/>(0, 0)"]
  G_oasis_approach["Oasis Approach<br/>oasis_approach<br/>(1, 0)"]
  G_oasis_gate["Oasis Gate<br/>oasis_gate<br/>(2, 0)"]
  G_palm_rows["Palm Rows<br/>palm_rows<br/>(3, 0)"]
  G_yard_lane["Yard Lane<br/>yard_lane<br/>(3, 1)"]
  G_trade_yard["Trade Yard<br/>trade_yard<br/>(3, 2)"]
  G_storage_lane["Storage Lane<br/>storage_lane<br/>(4, 2)"]
  G_stash_row["Stash Row<br/>stash_row<br/>(5, 2)"]
  G_weigh_dune["Weigh Dune<br/>weigh_dune<br/>(2, 1)"]
  G_tax_lane["Tax Lane<br/>tax_lane<br/>(4, 0)"]
  G_tax_desk["Tax Desk Hall<br/>tax_desk<br/>(5, 0)"]
  G_archive_lane["Archive Lane<br/>archive_lane<br/>(4, 1)"]
  G_archive_box["Archive Box<br/>archive_box<br/>(5, 1)"]
  G_guild_lane["Guild Lane<br/>guild_lane<br/>(2, 2)"]
  G_guild_hall["Guild Hall<br/>guild_hall<br/>(1, 3)"]
  G_oasis_pool["Oasis Pool<br/>oasis_pool<br/>(2, -1) [not enterable]"]
  G_palm_thicket["Palm Thicket<br/>palm_thicket<br/>(3, -1) [not enterable]"]
  G_warehouse_wall["Warehouse Wall<br/>warehouse_wall<br/>(6, 1) [not enterable]"]
  G_marker_end ---|road| G_oasis_approach
  G_oasis_approach ---|road| G_oasis_gate
  G_oasis_gate ---|road| G_palm_rows
  G_palm_rows ---|road| G_yard_lane
  G_yard_lane ---|road| G_trade_yard
  G_oasis_gate ---|road| G_weigh_dune
  G_weigh_dune ---|road| G_yard_lane
  G_trade_yard ---|road| G_storage_lane
  G_storage_lane ---|road| G_stash_row
  G_palm_rows ---|road| G_tax_lane
  G_tax_lane ---|road| G_tax_desk
  G_yard_lane ---|road| G_archive_lane
  G_archive_lane ---|road| G_archive_box
  G_trade_yard ---|road| G_guild_lane
  G_guild_lane ---|road| G_guild_hall
  G_canyon_exit ---|road| G_marker_end
```
