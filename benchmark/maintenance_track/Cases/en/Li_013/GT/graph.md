# Li_013: Graph Breakdown

- Graph root: `frostbelt_graph`; name: Frostbelt map; description: the initial empty map of the Frostbelt search and rescue; `asset_path`: `null`
- Initial: all three difficulties have only the Graph root and empty connections, with no preset first-level block, second-level cell or character.

Each block uses local flat-top hex axial coordinates, cell_size=1. Blank space outside the terrain does not mean a shortcut; cliffs, snow-drift slopes and water surfaces are explicitly listed as impassable region boundaries. All three difficulties use the same per-round Graph. The two crevasses are parallel near-bank–crevasse–far-bank branches, not a series bottleneck where one must cross the first crevasse to reach the second work site; the crevasse cells are closed before the rope is rigged. The helicopter pickup pad is in the base valley, and the ground road is separate from the dedicated air segment. The Graph presets only terrain and initial passage state, not story conclusions such as "already surveyed".

## Round 1

This round adds the following complete sub-areas or adjacent expansions of existing areas; existing cell states continue to carry over and are not reset by new presets.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| base_valley | frostbelt_graph | base valley | A bounded valley basin enclosed by the base camp, forward camp, slopes and creek side | 1 | null | base_camp, camp_lane, forward_camp, valley_lane, valley_mouth, wall_site, tent_pad, weather_post, snow_pit, slope_path, south_slope, creek_path, creek_side, store_pad, north_cliff, upper_cliff, creek_water, drift_edge |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| base_camp | base_valley | base camp | base camp; a real cell in this bounded region | (0, 0) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| camp_lane | base_valley | base camp lane | base camp lane; a real cell in this bounded region | (1, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| forward_camp | base_valley | forward camp | forward camp; a real cell in this bounded region | (2, 0) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| valley_lane | base_valley | valley-mouth trail middle | valley-mouth trail middle; a real cell in this bounded region | (3, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| valley_mouth | base_valley | valley mouth | valley mouth; a real cell in this bounded region | (4, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| wall_site | base_valley | snow-wall site | snow-wall site; a real cell in this bounded region | (2, -1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| tent_pad | base_valley | medical tent pad | medical tent pad; a real cell in this bounded region | (1, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| weather_post | base_valley | weather post | weather post; a real cell in this bounded region | (0, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| snow_pit | base_valley | snow trench | snow trench; a real cell in this bounded region | (2, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| slope_path | base_valley | below-slope turn road | below-slope turn road; a real cell in this bounded region | (3, 1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| south_slope | base_valley | south slope | south slope; a real cell in this bounded region | (4, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| creek_path | base_valley | creek-side approach | creek-side approach; a real cell in this bounded region | (1, -1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| creek_side | base_valley | creek-side water point | creek-side water point; a real cell in this bounded region | (2, -2) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| store_pad | base_valley | storehouse front | storehouse front; a real cell in this bounded region | (-1, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| north_cliff | base_valley | north cliff | north cliff; a real cell in this bounded region | (3, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| upper_cliff | base_valley | upstream rock wall | upstream rock wall; a real cell in this bounded region | (3, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| creek_water | base_valley | meltwater creek surface | meltwater creek surface; a real cell in this bounded region | (1, -2) | river | [] | true / false | Assets/terrain/Li/river.json |
| drift_edge | base_valley | wind-drift slope | wind-drift slope; a real cell in this bounded region | (0, -1) | snow | [] | true / false | Assets/terrain/Li/snow.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| base_camp_camp_lane | base_camp | camp_lane | road | base_camp to camp_lane | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| camp_lane_forward_camp | camp_lane | forward_camp | road | camp_lane to forward_camp | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| forward_camp_valley_lane | forward_camp | valley_lane | road | forward_camp to valley_lane | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| valley_lane_valley_mouth | valley_lane | valley_mouth | road | valley_lane to valley_mouth | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| forward_camp_wall_site | forward_camp | wall_site | road | forward_camp to wall_site | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| camp_lane_tent_pad | camp_lane | tent_pad | road | camp_lane to tent_pad | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| tent_pad_weather_post | tent_pad | weather_post | road | tent_pad to weather_post | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| weather_post_base_camp | weather_post | base_camp | road | weather_post to base_camp | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| forward_camp_snow_pit | forward_camp | snow_pit | road | forward_camp to snow_pit | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| snow_pit_slope_path | snow_pit | slope_path | road | snow_pit to slope_path | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| slope_path_south_slope | slope_path | south_slope | road | slope_path to south_slope | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| south_slope_valley_mouth | south_slope | valley_mouth | road | south_slope to valley_mouth | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| camp_lane_creek_path | camp_lane | creek_path | road | camp_lane to creek_path | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| creek_path_creek_side | creek_path | creek_side | road | creek_path to creek_side | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| base_camp_store_pad | base_camp | store_pad | road | base_camp to store_pad | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| tent_pad_snow_pit | tent_pad | snow_pit | road | tent_pad to snow_pit | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |

```mermaid
flowchart LR
  G_base_camp["base camp<br/>base_camp<br/>(0, 0)"]
  G_camp_lane["base camp lane<br/>camp_lane<br/>(1, 0)"]
  G_forward_camp["forward camp<br/>forward_camp<br/>(2, 0)"]
  G_valley_lane["valley-mouth trail middle<br/>valley_lane<br/>(3, 0)"]
  G_valley_mouth["valley mouth<br/>valley_mouth<br/>(4, 0)"]
  G_wall_site["snow-wall site<br/>wall_site<br/>(2, -1)"]
  G_tent_pad["medical tent pad<br/>tent_pad<br/>(1, 1)"]
  G_weather_post["weather post<br/>weather_post<br/>(0, 1)"]
  G_snow_pit["snow trench<br/>snow_pit<br/>(2, 1)"]
  G_slope_path["below-slope turn road<br/>slope_path<br/>(3, 1)"]
  G_south_slope["south slope<br/>south_slope<br/>(4, 1)"]
  G_creek_path["creek-side approach<br/>creek_path<br/>(1, -1)"]
  G_creek_side["creek-side water point<br/>creek_side<br/>(2, -2)"]
  G_store_pad["storehouse front<br/>store_pad<br/>(-1, 0)"]
  G_north_cliff["north cliff<br/>north_cliff<br/>(3, -1) [initially closed]"]
  G_upper_cliff["upstream rock wall<br/>upper_cliff<br/>(3, -2) [initially closed]"]
  G_creek_water["meltwater creek surface<br/>creek_water<br/>(1, -2) [initially closed]"]
  G_drift_edge["wind-drift slope<br/>drift_edge<br/>(0, -1) [initially closed]"]
  G_base_camp ---|road| G_camp_lane
  G_camp_lane ---|road| G_forward_camp
  G_forward_camp ---|road| G_valley_lane
  G_valley_lane ---|road| G_valley_mouth
  G_forward_camp ---|road| G_wall_site
  G_camp_lane ---|road| G_tent_pad
  G_tent_pad ---|road| G_weather_post
  G_weather_post ---|road| G_base_camp
  G_forward_camp ---|road| G_snow_pit
  G_snow_pit ---|road| G_slope_path
  G_slope_path ---|road| G_south_slope
  G_south_slope ---|road| G_valley_mouth
  G_camp_lane ---|road| G_creek_path
  G_creek_path ---|road| G_creek_side
  G_base_camp ---|road| G_store_pad
  G_tent_pad ---|road| G_snow_pit
```

## Round 2

This round adds the following complete sub-areas or adjacent expansions of existing areas; existing cell states continue to carry over and are not reset by new presets.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| ice_pass | frostbelt_graph | ice pass | A bounded pass section made up of the west camp, two parallel crevasses, and the east sheltered cave and snow slope | 1 | null | snow_entry, pass_gate, pass_camp, west_join, near_one, crevasse_one, far_one, near_two, crevasse_two, far_two, rift_wall, east_join, cave_path, ice_cave, wreck_path, wreck_slope, ice_shelf, north_ice |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| snow_entry | ice_pass | cross-valley snow trail entrance | cross-valley snow trail entrance; a real cell in this bounded region | (0, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| pass_gate | ice_pass | pass gate | pass gate; a real cell in this bounded region | (1, 0) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| pass_camp | ice_pass | ice-pass inner camp | ice-pass inner camp; a real cell in this bounded region | (2, 0) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| west_join | ice_pass | ice-pass west junction | ice-pass west junction; a real cell in this bounded region | (3, 0) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| near_one | ice_pass | crevasse one near bank | crevasse one near bank; a real cell in this bounded region | (3, -1) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| crevasse_one | ice_pass | crevasse one | crevasse one; a real cell in this bounded region | (4, -1) | ice | [] | true / false | Assets/terrain/Li/ice.json |
| far_one | ice_pass | crevasse one far bank | crevasse one far bank; a real cell in this bounded region | (5, -1) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| near_two | ice_pass | crevasse two near bank | crevasse two near bank; a real cell in this bounded region | (3, 1) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| crevasse_two | ice_pass | crevasse two | crevasse two; a real cell in this bounded region | (4, 1) | ice | [] | true / false | Assets/terrain/Li/ice.json |
| far_two | ice_pass | crevasse two far bank | crevasse two far bank; a real cell in this bounded region | (5, 1) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| rift_wall | ice_pass | cliff between crevasses | cliff between crevasses; a real cell in this bounded region | (4, 0) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| east_join | ice_pass | ice-pass east junction | ice-pass east junction; a real cell in this bounded region | (5, 0) | ice | [] | true / true | Assets/terrain/Li/ice.json |
| cave_path | ice_pass | outside-cave path | outside-cave path; a real cell in this bounded region | (6, 0) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| ice_cave | ice_pass | sheltered ice cave | sheltered ice cave; a real cell in this bounded region | (7, 0) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| wreck_path | ice_pass | wreck slope entrance | wreck slope entrance; a real cell in this bounded region | (6, 1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| wreck_slope | ice_pass | wreck snow slope | wreck snow slope; a real cell in this bounded region | (7, 1) | snow | [] | true / true | Assets/terrain/Li/snow.json |
| ice_shelf | ice_pass | pass-gate ice shelf | pass-gate ice shelf; a real cell in this bounded region | (2, 1) | ice | [] | true / false | Assets/terrain/Li/ice.json |
| north_ice | ice_pass | north broken ice | north broken ice; a real cell in this bounded region | (4, -2) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| valley_mouth_snow_entry | valley_mouth | snow_entry | trail | valley_mouth to snow_entry | Adjacent valley-mouth/snow-trail entrance across the first-level block boundary | [] | true / true |
| snow_entry_pass_gate | snow_entry | pass_gate | road | snow_entry to pass_gate | A snow trail initially blocked by snow; passable only after rope crew one clears it at the entrance | [] | true / false |
| pass_gate_pass_camp | pass_gate | pass_camp | road | pass_gate to pass_camp | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| pass_camp_west_join | pass_camp | west_join | road | pass_camp to west_join | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| west_join_near_one | west_join | near_one | road | west_join to near_one | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| west_join_near_two | west_join | near_two | road | west_join to near_two | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| near_one_crevasse_one | near_one | crevasse_one | road | near_one to crevasse_one | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| crevasse_one_far_one | crevasse_one | far_one | road | crevasse_one to far_one | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| far_one_east_join | far_one | east_join | road | far_one to east_join | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| near_two_crevasse_two | near_two | crevasse_two | road | near_two to crevasse_two | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| crevasse_two_far_two | crevasse_two | far_two | road | crevasse_two to far_two | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| far_two_east_join | far_two | east_join | road | far_two to east_join | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| east_join_cave_path | east_join | cave_path | road | east_join to cave_path | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| cave_path_ice_cave | cave_path | ice_cave | road | cave_path to ice_cave | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| cave_path_wreck_path | cave_path | wreck_path | road | cave_path to wreck_path | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| wreck_path_wreck_slope | wreck_path | wreck_slope | road | wreck_path to wreck_slope | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| ice_cave_wreck_slope | ice_cave | wreck_slope | road | ice_cave to wreck_slope | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |

```mermaid
flowchart LR
  G_snow_entry["cross-valley snow trail entrance<br/>snow_entry<br/>(0, 0)"]
  G_pass_gate["pass gate<br/>pass_gate<br/>(1, 0)"]
  G_pass_camp["ice-pass inner camp<br/>pass_camp<br/>(2, 0)"]
  G_west_join["ice-pass west junction<br/>west_join<br/>(3, 0)"]
  G_near_one["crevasse one near bank<br/>near_one<br/>(3, -1)"]
  G_crevasse_one["crevasse one<br/>crevasse_one<br/>(4, -1) [initially closed]"]
  G_far_one["crevasse one far bank<br/>far_one<br/>(5, -1)"]
  G_near_two["crevasse two near bank<br/>near_two<br/>(3, 1)"]
  G_crevasse_two["crevasse two<br/>crevasse_two<br/>(4, 1) [initially closed]"]
  G_far_two["crevasse two far bank<br/>far_two<br/>(5, 1)"]
  G_rift_wall["cliff between crevasses<br/>rift_wall<br/>(4, 0) [initially closed]"]
  G_east_join["ice-pass east junction<br/>east_join<br/>(5, 0)"]
  G_cave_path["outside-cave path<br/>cave_path<br/>(6, 0)"]
  G_ice_cave["sheltered ice cave<br/>ice_cave<br/>(7, 0)"]
  G_wreck_path["wreck slope entrance<br/>wreck_path<br/>(6, 1)"]
  G_wreck_slope["wreck snow slope<br/>wreck_slope<br/>(7, 1)"]
  G_ice_shelf["pass-gate ice shelf<br/>ice_shelf<br/>(2, 1) [initially closed]"]
  G_north_ice["north broken ice<br/>north_ice<br/>(4, -2) [initially closed]"]
  G_valley_mouth ---|trail| G_snow_entry
  G_snow_entry ---|road initially closed| G_pass_gate
  G_pass_gate ---|road| G_pass_camp
  G_pass_camp ---|road| G_west_join
  G_west_join ---|road| G_near_one
  G_west_join ---|road| G_near_two
  G_near_one ---|road| G_crevasse_one
  G_crevasse_one ---|road| G_far_one
  G_far_one ---|road| G_east_join
  G_near_two ---|road| G_crevasse_two
  G_crevasse_two ---|road| G_far_two
  G_far_two ---|road| G_east_join
  G_east_join ---|road| G_cave_path
  G_cave_path ---|road| G_ice_cave
  G_cave_path ---|road| G_wreck_path
  G_wreck_path ---|road| G_wreck_slope
  G_ice_cave ---|road| G_wreck_slope
```

## Round 3

This round adds the following complete sub-areas or adjacent expansions of existing areas; existing cell states continue to carry over and are not reset by new presets.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| signal_ridge | frostbelt_graph | horn ridge | A bounded ridge area from the climb anchor to the snow hollow and signal tower | 1 | null | ridge_foot, rope_anchor, ridge_climb, ridge_base, hollow_mouth, snow_hollow, ridge_lane, tower_path, signal_tower, ridge_cliff |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ridge_foot | signal_ridge | ridge foot | ridge foot; a real cell in this bounded region | (0, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| rope_anchor | signal_ridge | climb anchor | climb anchor; a real cell in this bounded region | (1, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| ridge_climb | signal_ridge | climb fixed-rope section | climb fixed-rope section; a real cell in this bounded region | (2, 0) | ridge | [] | true / false | Assets/terrain/Li/ridge.json |
| ridge_base | signal_ridge | horn ridge assembly point | horn ridge assembly point; a real cell in this bounded region | (3, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| hollow_mouth | signal_ridge | snow-hollow mouth | snow-hollow mouth; a real cell in this bounded region | (4, 0) | ridge | [] | true / true | Assets/terrain/Li/ridge.json |
| snow_hollow | signal_ridge | snow-hollow interior | The snow-hollow interior has a safe capacity of 4 people; it is separate from the hollow mouth and the rescue party may not enter as a whole | (4, 1) | cave | [] | true / true | Assets/terrain/Li/cave.json |
| ridge_lane | signal_ridge | ridge turn road | ridge turn road; a real cell in this bounded region | (3, 1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| tower_path | signal_ridge | signal tower approach | signal tower approach; a real cell in this bounded region | (2, 2) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| signal_tower | signal_ridge | abandoned signal tower | abandoned signal tower; a real cell in this bounded region | (3, 2) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| ridge_cliff | signal_ridge | ridge inner cliff | ridge inner cliff; a real cell in this bounded region | (2, 1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| wreck_slope_ridge_foot | wreck_slope | ridge_foot | trail | wreck_slope to ridge_foot | Cross-block climb entrance between the adjacent snow slope and the ridge foot | [] | true / true |
| ridge_foot_rope_anchor | ridge_foot | rope_anchor | road | ridge_foot to rope_anchor | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| rope_anchor_ridge_climb | rope_anchor | ridge_climb | road | rope_anchor to ridge_climb | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| ridge_climb_ridge_base | ridge_climb | ridge_base | road | ridge_climb to ridge_base | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| ridge_base_hollow_mouth | ridge_base | hollow_mouth | road | ridge_base to hollow_mouth | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| hollow_mouth_snow_hollow | hollow_mouth | snow_hollow | road | hollow_mouth to snow_hollow | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| hollow_mouth_ridge_lane | hollow_mouth | ridge_lane | road | hollow_mouth to ridge_lane | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| ridge_lane_tower_path | ridge_lane | tower_path | road | ridge_lane to tower_path | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| tower_path_signal_tower | tower_path | signal_tower | road | tower_path to signal_tower | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |

```mermaid
flowchart LR
  G_ridge_foot["ridge foot<br/>ridge_foot<br/>(0, 0)"]
  G_rope_anchor["climb anchor<br/>rope_anchor<br/>(1, 0)"]
  G_ridge_climb["climb fixed-rope section<br/>ridge_climb<br/>(2, 0) [initially closed]"]
  G_ridge_base["horn ridge assembly point<br/>ridge_base<br/>(3, 0)"]
  G_hollow_mouth["snow-hollow mouth<br/>hollow_mouth<br/>(4, 0)"]
  G_snow_hollow["snow-hollow interior<br/>snow_hollow<br/>(4, 1)"]
  G_ridge_lane["ridge turn road<br/>ridge_lane<br/>(3, 1)"]
  G_tower_path["signal tower approach<br/>tower_path<br/>(2, 2)"]
  G_signal_tower["abandoned signal tower<br/>signal_tower<br/>(3, 2)"]
  G_ridge_cliff["ridge inner cliff<br/>ridge_cliff<br/>(2, 1) [initially closed]"]
  G_wreck_slope ---|trail| G_ridge_foot
  G_ridge_foot ---|road| G_rope_anchor
  G_rope_anchor ---|road| G_ridge_climb
  G_ridge_climb ---|road| G_ridge_base
  G_ridge_base ---|road| G_hollow_mouth
  G_hollow_mouth ---|road| G_snow_hollow
  G_hollow_mouth ---|road| G_ridge_lane
  G_ridge_lane ---|road| G_tower_path
  G_tower_path ---|road| G_signal_tower
```

## Round 4

This round adds the following complete sub-areas or adjacent expansions of existing areas; existing cell states continue to carry over and are not reset by new presets.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| base_valley | frostbelt_graph | base valley | A bounded valley basin enclosed by the base camp, forward camp, slopes and creek side | 1 | null | heli_path, heli_pad, air_pickup |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| heli_path | base_valley | pickup pad ground road | pickup pad ground road; a real cell in this bounded region | (-1, 1) | snow_road | [] | true / true | Assets/terrain/Li/snow_road.json |
| heli_pad | base_valley | base-valley pickup pad | base-valley pickup pad; a real cell in this bounded region | (-2, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| air_pickup | base_valley | air pickup cell adjacent to the pad | An adjacent air cell only for helicopter departure; ground personnel may not enter on their own | (-3, 3) | ground | [] | true / true | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| base_camp_heli_path | base_camp | heli_path | road | base_camp to heli_path | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| heli_path_heli_pad | heli_path | heli_pad | road | heli_path to heli_pad | A physical route connecting adjacent cells; travel only step by step along this connection | [] | true / true |
| heli_pad_air_pickup | heli_pad | air_pickup | air | heli_pad to air_pickup | Adjacent helicopter departure air segment; only the helicopter and its actual carried passengers, no ground walking | [] | true / true |

```mermaid
flowchart LR
  G_heli_path["pickup pad ground road<br/>heli_path<br/>(-1, 1)"]
  G_heli_pad["base-valley pickup pad<br/>heli_pad<br/>(-2, 2)"]
  G_air_pickup["air pickup cell adjacent to the pad<br/>air_pickup<br/>(-3, 3)"]
  G_base_camp ---|road| G_heli_path
  G_heli_path ---|road| G_heli_pad
  G_heli_pad ---|air| G_air_pickup
```
