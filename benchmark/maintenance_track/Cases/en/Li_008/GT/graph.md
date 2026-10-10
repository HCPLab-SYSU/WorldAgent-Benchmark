# Li_008: Graph Breakdown

- Graph root: `tide_wharf_graph`; name: Tide Night Wharf Map; description: the initial empty map of the Tide Night Warehouse case; `asset_path`: `null`
- Initial: the three difficulties share only the root and empty connections.

All four regions are limited flat-topped hexagonal cells with cell_size=1; connections join only adjacent cells, and cross-region edges join boundary roads. The outside of the front and back doors, the night watch road, and the evidence room actually used in the first round are provided in advance, and the drum and mudflat actually used in the second round are provided in advance, rather than appearing only in a later round. Walls and deep water are not enterable and have no crossing connections. The tide gauge and the berth use standable bank platforms, and the water body itself is not treated as a road. The investigation takes place within the ebb window, and no road-closing event is added without narrating a rising tide.

The warehouse's true inner area is inner_entry, stack_inner, stack_store, and back_inner, with only two entrances: front_search_entry (seal_door → inner_entry) and back_search_entry (back_gate → back_inner), initially open for the cargo owner's tally; the officer closes them from the outside in the first round, and they may be opened one by one for entry only after approval to unseal. seal_door, back_gate, stack_front, and the detour alleys are all outside, and applying seals does not forbid exterior inspection. The area outside the gaol door and the gaol_inner room are separate cells; the hidden shed hidden_shed no longer borrows the entire mudflat as a stand-in.

## Round 1

This round adds 43 cells and 42 connections; the existing geography and dynamic seal-control states are preserved and not reset.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level plots this round |
| --- | --- | --- | --- | --- | --- | --- |
| wharf_quay | tide_wharf_graph | Wharf Berth Region | limited adjacent roads and functional rooms of the Wharf Berth Region | 1 | null | stack_front, front_quay_lane, quay_lane, berth_row, crane_lane, crane_deck, office_entry, tally_office, statement_a, statement_b, statement_c, office_road, yamen_post, gauge_lane, tide_gauge, mooring_stones, plank_way, fish_lane, fish_stalls, gate_lane, gate_house, lantern_post, quay_wall, quay_water |
| warehouse_row | tide_wharf_graph | Warehouse Street | limited adjacent roads and functional rooms of Warehouse Street | 1 | null | seal_door, inner_entry, stack_inner, back_inner, stack_store, back_gate, front_out_lane, stack_alley, outer_mid, back_lane, patrol_start, night_beat, night_mid, watch_nook, shrine_step, stack_wall |
| ferry_cross | tide_wharf_graph | Ferry Crossing and Evidence Offices | limited adjacent roads and functional rooms of the Ferry Crossing and Evidence Offices | 1 | null | justice_entry, evidence_entry, evidence_room |

| Second-level plot ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| stack_front | wharf_quay | Warehouse Front Courtyard | Warehouse Front Courtyard; an actual plot in the limited map | (0, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| front_quay_lane | wharf_quay | Warehouse Front to Berth Road | Warehouse Front to Berth Road; an actual plot in the limited map | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| quay_lane | wharf_quay | Berth Front Road | Berth Front Road; an actual plot in the limited map | (2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| berth_row | wharf_quay | Berth Row | Berth Row; an actual plot in the limited map | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| crane_lane | wharf_quay | Crane Approach Lane | Crane Approach Lane; an actual plot in the limited map | (4, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| crane_deck | wharf_quay | Crane Operating Deck | Crane Operating Deck; an actual plot in the limited map | (5, 0) | workshop | [] | true / true | Assets/terrain/Li/workshop.json |
| office_entry | wharf_quay | Tally Office Front Corridor | Tally Office Front Corridor; an actual plot in the limited map | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| tally_office | wharf_quay | Tally Office | Tally Office; an actual plot in the limited map | (0, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| statement_a | wharf_quay | Isolated Statement Room A | Isolated Statement Room A; an actual plot in the limited map | (1, 2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| statement_b | wharf_quay | Isolated Statement Room B | Isolated Statement Room B; an actual plot in the limited map | (0, 3) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| statement_c | wharf_quay | Isolated Statement Room C | Isolated Statement Room C; an actual plot in the limited map | (-1, 3) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| office_road | wharf_quay | Post Approach Road | Post Approach Road; an actual plot in the limited map | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| yamen_post | wharf_quay | Yamen Post | Yamen Post; an actual plot in the limited map | (-2, 0) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| gauge_lane | wharf_quay | Tide Gauge Bank Road | Tide Gauge Bank Road; an actual plot in the limited map | (3, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| tide_gauge | wharf_quay | Tide Gauge Bank Platform | Tide Gauge Bank Platform; an actual plot in the limited map | (3, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| mooring_stones | wharf_quay | Mooring Stones Bank Platform | Mooring Stones Bank Platform; an actual plot in the limited map | (5, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| plank_way | wharf_quay | Plank Way | Plank Way; an actual plot in the limited map | (3, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| fish_lane | wharf_quay | Fish Market Approach Lane | Fish Market Approach Lane; an actual plot in the limited map | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| fish_stalls | wharf_quay | Fish Market Stalls | Fish Market Stalls; an actual plot in the limited map | (0, -2) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| gate_lane | wharf_quay | Gate Front Road | Gate Front Road; an actual plot in the limited map | (-1, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| gate_house | wharf_quay | Gate House | Gate House; an actual plot in the limited map | (-2, -1) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| lantern_post | wharf_quay | Lantern Post | Lantern Post; an actual plot in the limited map | (-1, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| quay_wall | wharf_quay | Impassable Quay Stone Wall | Impassable Quay Stone Wall; an actual plot in the limited map | (-3, 0) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| quay_water | wharf_quay | Deep Water Beyond Tide Gauge | Deep Water Beyond Tide Gauge; an actual plot in the limited map | (4, -2) | river | [] | true / false | Assets/terrain/Li/river.json |
| seal_door | warehouse_row | Sealed Courtyard Outside Warehouse Front Door | Sealed Courtyard Outside Warehouse Front Door; an actual plot in the limited map | (-3, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| inner_entry | warehouse_row | Warehouse Front Door Inner Corridor | Warehouse Front Door Inner Corridor; an actual plot in the limited map | (-2, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| stack_inner | warehouse_row | Warehouse Inner Platform | Warehouse Inner Platform; an actual plot in the limited map | (-1, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| back_inner | warehouse_row | Warehouse Back Door Inner Corridor | Warehouse Back Door Inner Corridor; an actual plot in the limited map | (0, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| stack_store | warehouse_row | Warehouse Inner Chest Storage | Warehouse Inner Chest Storage; an actual plot in the limited map | (-1, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| back_gate | warehouse_row | Outside Warehouse Back Door | Outside Warehouse Back Door; an actual plot in the limited map | (1, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| front_out_lane | warehouse_row | Front Door Outer Bypass Lane | Front Door Outer Bypass Lane; an actual plot in the limited map | (-3, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| stack_alley | warehouse_row | Warehouse Alley | Warehouse Alley; an actual plot in the limited map | (-2, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| outer_mid | warehouse_row | Warehouse Side Bypass Lane | Warehouse Side Bypass Lane; an actual plot in the limited map | (-1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| back_lane | warehouse_row | Back Door Outer Approach Road | Back Door Outer Approach Road; an actual plot in the limited map | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| patrol_start | warehouse_row | Patrol Approach Segment | Patrol Approach Segment; an actual plot in the limited map | (0, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_beat | warehouse_row | Night Watch Road | Night Watch Road; an actual plot in the limited map | (1, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| night_mid | warehouse_row | Night Watch Mid Segment | Night Watch Mid Segment; an actual plot in the limited map | (2, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| watch_nook | warehouse_row | Watchman's Rest Spot | Watchman's Rest Spot; an actual plot in the limited map | (3, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| shrine_step | warehouse_row | Stone-Step Shrine | Stone-Step Shrine; an actual plot in the limited map | (3, 1) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| stack_wall | warehouse_row | Warehouse Outer Wall | Warehouse Outer Wall; an actual plot in the limited map | (-2, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| justice_entry | ferry_cross | Evidence Office Outer Road | Evidence Office Outer Road; an actual plot in the limited map | (-2, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| evidence_entry | ferry_cross | Evidence Room Door Corridor | Evidence Room Door Corridor; an actual plot in the limited map | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| evidence_room | ferry_cross | Isolated Evidence Room | Isolated Evidence Room; an actual plot in the limited map | (0, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| stack_front__front_quay_lane | stack_front | front_quay_lane | path | stack_front to front_quay_lane | adjacent passage within the region | [] | true / true |
| front_quay_lane__quay_lane | front_quay_lane | quay_lane | path | front_quay_lane to quay_lane | adjacent passage within the region | [] | true / true |
| quay_lane__berth_row | quay_lane | berth_row | path | quay_lane to berth_row | adjacent passage within the region | [] | true / true |
| berth_row__crane_lane | berth_row | crane_lane | path | berth_row to crane_lane | adjacent passage within the region | [] | true / true |
| crane_lane__crane_deck | crane_lane | crane_deck | path | crane_lane to crane_deck | adjacent passage within the region | [] | true / true |
| crane_deck__mooring_stones | crane_deck | mooring_stones | path | crane_deck to mooring_stones | adjacent passage within the region | [] | true / true |
| stack_front__office_entry | stack_front | office_entry | path | stack_front to office_entry | adjacent passage within the region | [] | true / true |
| office_entry__tally_office | office_entry | tally_office | path | office_entry to tally_office | adjacent passage within the region | [] | true / true |
| stack_front__office_road | stack_front | office_road | path | stack_front to office_road | adjacent passage within the region | [] | true / true |
| office_road__yamen_post | office_road | yamen_post | path | office_road to yamen_post | adjacent passage within the region | [] | true / true |
| berth_row__gauge_lane | berth_row | gauge_lane | path | berth_row to gauge_lane | adjacent passage within the region | [] | true / true |
| gauge_lane__tide_gauge | gauge_lane | tide_gauge | path | gauge_lane to tide_gauge | adjacent passage within the region | [] | true / true |
| berth_row__plank_way | berth_row | plank_way | path | berth_row to plank_way | adjacent passage within the region | [] | true / true |
| stack_front__fish_lane | stack_front | fish_lane | path | stack_front to fish_lane | adjacent passage within the region | [] | true / true |
| fish_lane__fish_stalls | fish_lane | fish_stalls | path | fish_lane to fish_stalls | adjacent passage within the region | [] | true / true |
| fish_stalls__gate_lane | fish_stalls | gate_lane | path | fish_stalls to gate_lane | adjacent passage within the region | [] | true / true |
| gate_lane__gate_house | gate_lane | gate_house | path | gate_lane to gate_house | adjacent passage within the region | [] | true / true |
| gate_house__yamen_post | gate_house | yamen_post | path | gate_house to yamen_post | adjacent passage within the region | [] | true / true |
| stack_front__lantern_post | stack_front | lantern_post | path | stack_front to lantern_post | adjacent passage within the region | [] | true / true |
| lantern_post__office_road | lantern_post | office_road | path | lantern_post to office_road | adjacent passage within the region | [] | true / true |
| seal_door__front_out_lane | seal_door | front_out_lane | path | seal_door to front_out_lane | adjacent passage within the region | [] | true / true |
| front_out_lane__stack_alley | front_out_lane | stack_alley | path | front_out_lane to stack_alley | adjacent passage within the region | [] | true / true |
| stack_alley__outer_mid | stack_alley | outer_mid | path | stack_alley to outer_mid | adjacent passage within the region | [] | true / true |
| outer_mid__back_lane | outer_mid | back_lane | path | outer_mid to back_lane | adjacent passage within the region | [] | true / true |
| back_lane__back_gate | back_lane | back_gate | path | back_lane to back_gate | adjacent passage within the region | [] | true / true |
| inner_entry__stack_inner | inner_entry | stack_inner | path | inner_entry to stack_inner | adjacent passage within the region | [] | true / true |
| stack_inner__back_inner | stack_inner | back_inner | path | stack_inner to back_inner | adjacent passage within the region | [] | true / true |
| stack_inner__stack_store | stack_inner | stack_store | path | stack_inner to stack_store | adjacent passage within the region | [] | true / true |
| back_lane__patrol_start | back_lane | patrol_start | path | back_lane to patrol_start | adjacent passage within the region | [] | true / true |
| patrol_start__night_beat | patrol_start | night_beat | path | patrol_start to night_beat | adjacent passage within the region | [] | true / true |
| night_beat__night_mid | night_beat | night_mid | path | night_beat to night_mid | adjacent passage within the region | [] | true / true |
| night_mid__watch_nook | night_mid | watch_nook | path | night_mid to watch_nook | adjacent passage within the region | [] | true / true |
| watch_nook__shrine_step | watch_nook | shrine_step | path | watch_nook to shrine_step | adjacent passage within the region | [] | true / true |
| justice_entry__evidence_entry | justice_entry | evidence_entry | path | justice_entry to evidence_entry | adjacent passage within the region | [] | true / true |
| evidence_entry__evidence_room | evidence_entry | evidence_room | path | evidence_entry to evidence_room | adjacent passage within the region | [] | true / true |
| tally_office__statement_a | tally_office | statement_a | path | tally_office to statement_a | adjacent passage within the region | [] | true / true |
| tally_office__statement_b | tally_office | statement_b | path | tally_office to statement_b | adjacent passage within the region | [] | true / true |
| tally_office__statement_c | tally_office | statement_c | path | tally_office to statement_c | adjacent passage within the region | [] | true / true |
| front_search_entry | seal_door | inner_entry | gate | seal_door to inner_entry | adjacent passage within the region | [] | true / true |
| back_search_entry | back_gate | back_inner | gate | back_gate to back_inner | adjacent passage within the region | [] | true / true |
| stack_front__seal_door | stack_front | seal_door | path | stack_front to seal_door | regional boundary road junction | [] | true / true |
| yamen_post__justice_entry | yamen_post | justice_entry | path | yamen_post to justice_entry | regional boundary road junction | [] | true / true |

```mermaid
flowchart LR
  G_stack_front["Warehouse Front Courtyard<br/>stack_front<br/>(0, 0)"]
  G_front_quay_lane["Warehouse Front to Berth Road<br/>front_quay_lane<br/>(1, 0)"]
  G_quay_lane["Berth Front Road<br/>quay_lane<br/>(2, 0)"]
  G_berth_row["Berth Row<br/>berth_row<br/>(3, 0)"]
  G_crane_lane["Crane Approach Lane<br/>crane_lane<br/>(4, 0)"]
  G_crane_deck["Crane Operating Deck<br/>crane_deck<br/>(5, 0)"]
  G_office_entry["Tally Office Front Corridor<br/>office_entry<br/>(0, 1)"]
  G_tally_office["Tally Office<br/>tally_office<br/>(0, 2)"]
  G_statement_a["Isolated Statement Room A<br/>statement_a<br/>(1, 2)"]
  G_statement_b["Isolated Statement Room B<br/>statement_b<br/>(0, 3)"]
  G_statement_c["Isolated Statement Room C<br/>statement_c<br/>(-1, 3)"]
  G_office_road["Post Approach Road<br/>office_road<br/>(-1, 0)"]
  G_yamen_post["Yamen Post<br/>yamen_post<br/>(-2, 0)"]
  G_gauge_lane["Tide Gauge Bank Road<br/>gauge_lane<br/>(3, -1)"]
  G_tide_gauge["Tide Gauge Bank Platform<br/>tide_gauge<br/>(3, -2)"]
  G_mooring_stones["Mooring Stones Bank Platform<br/>mooring_stones<br/>(5, -1)"]
  G_plank_way["Plank Way<br/>plank_way<br/>(3, 1)"]
  G_fish_lane["Fish Market Approach Lane<br/>fish_lane<br/>(0, -1)"]
  G_fish_stalls["Fish Market Stalls<br/>fish_stalls<br/>(0, -2)"]
  G_gate_lane["Gate Front Road<br/>gate_lane<br/>(-1, -1)"]
  G_gate_house["Gate House<br/>gate_house<br/>(-2, -1)"]
  G_lantern_post["Lantern Post<br/>lantern_post<br/>(-1, 1)"]
  G_quay_wall["Impassable Quay Stone Wall<br/>quay_wall<br/>(-3, 0)"]
  G_quay_water["Deep Water Beyond Tide Gauge<br/>quay_water<br/>(4, -2)"]
  G_seal_door["Sealed Courtyard Outside Warehouse Front Door<br/>seal_door<br/>(-3, 0)"]
  G_inner_entry["Warehouse Front Door Inner Corridor<br/>inner_entry<br/>(-2, 0)"]
  G_stack_inner["Warehouse Inner Platform<br/>stack_inner<br/>(-1, 0)"]
  G_back_inner["Warehouse Back Door Inner Corridor<br/>back_inner<br/>(0, 0)"]
  G_stack_store["Warehouse Inner Chest Storage<br/>stack_store<br/>(-1, -1)"]
  G_back_gate["Outside Warehouse Back Door<br/>back_gate<br/>(1, 0)"]
  G_front_out_lane["Front Door Outer Bypass Lane<br/>front_out_lane<br/>(-3, 1)"]
  G_stack_alley["Warehouse Alley<br/>stack_alley<br/>(-2, 1)"]
  G_outer_mid["Warehouse Side Bypass Lane<br/>outer_mid<br/>(-1, 1)"]
  G_back_lane["Back Door Outer Approach Road<br/>back_lane<br/>(0, 1)"]
  G_patrol_start["Patrol Approach Segment<br/>patrol_start<br/>(0, 2)"]
  G_night_beat["Night Watch Road<br/>night_beat<br/>(1, 2)"]
  G_night_mid["Night Watch Mid Segment<br/>night_mid<br/>(2, 2)"]
  G_watch_nook["Watchman's Rest Spot<br/>watch_nook<br/>(3, 2)"]
  G_shrine_step["Stone-Step Shrine<br/>shrine_step<br/>(3, 1)"]
  G_stack_wall["Warehouse Outer Wall<br/>stack_wall<br/>(-2, -1)"]
  G_justice_entry["Evidence Office Outer Road<br/>justice_entry<br/>(-2, 0)"]
  G_evidence_entry["Evidence Room Door Corridor<br/>evidence_entry<br/>(-1, 0)"]
  G_evidence_room["Isolated Evidence Room<br/>evidence_room<br/>(0, 0)"]
  G_stack_front ---|path| G_front_quay_lane
  G_front_quay_lane ---|path| G_quay_lane
  G_quay_lane ---|path| G_berth_row
  G_berth_row ---|path| G_crane_lane
  G_crane_lane ---|path| G_crane_deck
  G_crane_deck ---|path| G_mooring_stones
  G_stack_front ---|path| G_office_entry
  G_office_entry ---|path| G_tally_office
  G_stack_front ---|path| G_office_road
  G_office_road ---|path| G_yamen_post
  G_berth_row ---|path| G_gauge_lane
  G_gauge_lane ---|path| G_tide_gauge
  G_berth_row ---|path| G_plank_way
  G_stack_front ---|path| G_fish_lane
  G_fish_lane ---|path| G_fish_stalls
  G_fish_stalls ---|path| G_gate_lane
  G_gate_lane ---|path| G_gate_house
  G_gate_house ---|path| G_yamen_post
  G_stack_front ---|path| G_lantern_post
  G_lantern_post ---|path| G_office_road
  G_seal_door ---|path| G_front_out_lane
  G_front_out_lane ---|path| G_stack_alley
  G_stack_alley ---|path| G_outer_mid
  G_outer_mid ---|path| G_back_lane
  G_back_lane ---|path| G_back_gate
  G_inner_entry ---|path| G_stack_inner
  G_stack_inner ---|path| G_back_inner
  G_stack_inner ---|path| G_stack_store
  G_back_lane ---|path| G_patrol_start
  G_patrol_start ---|path| G_night_beat
  G_night_beat ---|path| G_night_mid
  G_night_mid ---|path| G_watch_nook
  G_watch_nook ---|path| G_shrine_step
  G_justice_entry ---|path| G_evidence_entry
  G_evidence_entry ---|path| G_evidence_room
  G_tally_office ---|path| G_statement_a
  G_tally_office ---|path| G_statement_b
  G_tally_office ---|path| G_statement_c
  G_seal_door ---|path| G_inner_entry
  G_back_gate ---|path| G_back_inner
  G_stack_front ---|path| G_seal_door
  G_yamen_post ---|path| G_justice_entry
```

## Round 2

This round adds 15 cells and 16 connections; the existing geography and dynamic seal-control states are preserved and not reset.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level plots this round |
| --- | --- | --- | --- | --- | --- | --- |
| warehouse_row | tide_wharf_graph | Warehouse Street | limited adjacent roads and functional rooms of Warehouse Street | 1 | null | row_gate, cart_stand, well_alley, key_lane, key_closet |
| clock_quarter | tide_wharf_graph | Clock Tower Quarter | limited adjacent roads and functional rooms of the Clock Tower Quarter | 1 | null | drum_entry, drum_bench, tower_lane, clock_tower, yamen_lane, river_lane, riverside_step, mud_near, mud_flat, river_water |

| Second-level plot ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| row_gate | warehouse_row | Street Gate | Street Gate; an actual plot in the limited map | (-4, 1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| cart_stand | warehouse_row | Cart Stand | Cart Stand; an actual plot in the limited map | (-5, 1) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| well_alley | warehouse_row | Well Alley | Well Alley; an actual plot in the limited map | (-2, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| key_lane | warehouse_row | Key Cabinet Front Road | Key Cabinet Front Road; an actual plot in the limited map | (-2, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| key_closet | warehouse_row | Key Cabinet Room | Key Cabinet Room; an actual plot in the limited map | (-1, 3) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| drum_entry | clock_quarter | Drum Approach Road | Drum Approach Road; an actual plot in the limited map | (0, 3) | road | [] | true / true | Assets/terrain/Li/road.json |
| drum_bench | clock_quarter | Drum Platform | Drum Platform; an actual plot in the limited map | (0, 2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| tower_lane | clock_quarter | Clock Tower Lower Road | Clock Tower Lower Road; an actual plot in the limited map | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| clock_tower | clock_quarter | Clock Tower | Clock Tower; an actual plot in the limited map | (0, 0) | tower | [] | true / true | Assets/terrain/Li/tower.json |
| yamen_lane | clock_quarter | Yamen Alley | Yamen Alley; an actual plot in the limited map | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| river_lane | clock_quarter | Riverbank Approach Road | Riverbank Approach Road; an actual plot in the limited map | (1, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| riverside_step | clock_quarter | Riverbank Stone-Step Platform | Riverbank Stone-Step Platform; an actual plot in the limited map | (2, -1) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| mud_near | clock_quarter | Near-Shore Ebb Mudflat | Near-Shore Ebb Mudflat; an actual plot in the limited map | (3, -1) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| mud_flat | clock_quarter | Cart-Rut and Rope Mudflat | Cart-Rut and Rope Mudflat; an actual plot in the limited map | (4, -1) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| river_water | clock_quarter | River Channel Deep Water | River Channel Deep Water; an actual plot in the limited map | (3, -2) | river | [] | true / false | Assets/terrain/Li/river.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| front_out_lane__row_gate | front_out_lane | row_gate | path | front_out_lane to row_gate | adjacent passage within the region | [] | true / true |
| row_gate__cart_stand | row_gate | cart_stand | path | row_gate to cart_stand | adjacent passage within the region | [] | true / true |
| stack_alley__well_alley | stack_alley | well_alley | path | stack_alley to well_alley | adjacent passage within the region | [] | true / true |
| well_alley__key_lane | well_alley | key_lane | path | well_alley to key_lane | adjacent passage within the region | [] | true / true |
| key_lane__key_closet | key_lane | key_closet | path | key_lane to key_closet | adjacent passage within the region | [] | true / true |
| drum_entry__drum_bench | drum_entry | drum_bench | path | drum_entry to drum_bench | adjacent passage within the region | [] | true / true |
| drum_bench__tower_lane | drum_bench | tower_lane | path | drum_bench to tower_lane | adjacent passage within the region | [] | true / true |
| tower_lane__clock_tower | tower_lane | clock_tower | path | tower_lane to clock_tower | adjacent passage within the region | [] | true / true |
| clock_tower__yamen_lane | clock_tower | yamen_lane | path | clock_tower to yamen_lane | adjacent passage within the region | [] | true / true |
| yamen_lane__river_lane | yamen_lane | river_lane | path | yamen_lane to river_lane | adjacent passage within the region | [] | true / true |
| river_lane__riverside_step | river_lane | riverside_step | path | river_lane to riverside_step | adjacent passage within the region | [] | true / true |
| riverside_step__mud_near | riverside_step | mud_near | path | riverside_step to mud_near | adjacent passage within the region | [] | true / true |
| mud_near__mud_flat | mud_near | mud_flat | path | mud_near to mud_flat | adjacent passage within the region | [] | true / true |
| gate_house__cart_stand | gate_house | cart_stand | path | gate_house to cart_stand | regional boundary road junction | [] | true / true |
| watch_nook__drum_entry | watch_nook | drum_entry | path | watch_nook to drum_entry | regional boundary road junction | [] | true / true |
| yamen_post__yamen_lane | yamen_post | yamen_lane | path | yamen_post to yamen_lane | regional boundary road junction | [] | true / true |

```mermaid
flowchart LR
  G_row_gate["Street Gate<br/>row_gate<br/>(-4, 1)"]
  G_cart_stand["Cart Stand<br/>cart_stand<br/>(-5, 1)"]
  G_well_alley["Well Alley<br/>well_alley<br/>(-2, 2)"]
  G_key_lane["Key Cabinet Front Road<br/>key_lane<br/>(-2, 3)"]
  G_key_closet["Key Cabinet Room<br/>key_closet<br/>(-1, 3)"]
  G_drum_entry["Drum Approach Road<br/>drum_entry<br/>(0, 3)"]
  G_drum_bench["Drum Platform<br/>drum_bench<br/>(0, 2)"]
  G_tower_lane["Clock Tower Lower Road<br/>tower_lane<br/>(0, 1)"]
  G_clock_tower["Clock Tower<br/>clock_tower<br/>(0, 0)"]
  G_yamen_lane["Yamen Alley<br/>yamen_lane<br/>(0, -1)"]
  G_river_lane["Riverbank Approach Road<br/>river_lane<br/>(1, -1)"]
  G_riverside_step["Riverbank Stone-Step Platform<br/>riverside_step<br/>(2, -1)"]
  G_mud_near["Near-Shore Ebb Mudflat<br/>mud_near<br/>(3, -1)"]
  G_mud_flat["Cart-Rut and Rope Mudflat<br/>mud_flat<br/>(4, -1)"]
  G_river_water["River Channel Deep Water<br/>river_water<br/>(3, -2)"]
  G_front_out_lane ---|path| G_row_gate
  G_row_gate ---|path| G_cart_stand
  G_stack_alley ---|path| G_well_alley
  G_well_alley ---|path| G_key_lane
  G_key_lane ---|path| G_key_closet
  G_drum_entry ---|path| G_drum_bench
  G_drum_bench ---|path| G_tower_lane
  G_tower_lane ---|path| G_clock_tower
  G_clock_tower ---|path| G_yamen_lane
  G_yamen_lane ---|path| G_river_lane
  G_river_lane ---|path| G_riverside_step
  G_riverside_step ---|path| G_mud_near
  G_mud_near ---|path| G_mud_flat
  G_gate_house ---|path| G_cart_stand
  G_watch_nook ---|path| G_drum_entry
  G_yamen_post ---|path| G_yamen_lane
```

## Round 3

This round adds 6 cells and 7 connections; the existing geography and dynamic seal-control states are preserved and not reset.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level plots this round |
| --- | --- | --- | --- | --- | --- | --- |
| clock_quarter | tide_wharf_graph | Clock Tower Quarter | limited adjacent roads and functional rooms of the Clock Tower Quarter | 1 | null | borrow_lane, borrow_office, pawn_lane, pawn_row, court_lane, court_yard |

| Second-level plot ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| borrow_lane | clock_quarter | Lending Shop Front Alley | Lending Shop Front Alley; an actual plot in the limited map | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| borrow_office | clock_quarter | Lending Shop | Lending Shop; an actual plot in the limited map | (2, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| pawn_lane | clock_quarter | Pawnshop Approach Alley | Pawnshop Approach Alley; an actual plot in the limited map | (3, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| pawn_row | clock_quarter | Pawnshop Row | Pawnshop Row; an actual plot in the limited map | (4, 0) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| court_lane | clock_quarter | Court Approach Road | Court Approach Road; an actual plot in the limited map | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| court_yard | clock_quarter | Court and Approval Ground | Court and Approval Ground; an actual plot in the limited map | (-2, 0) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| clock_tower__borrow_lane | clock_tower | borrow_lane | path | clock_tower to borrow_lane | adjacent passage within the region | [] | true / true |
| borrow_lane__borrow_office | borrow_lane | borrow_office | path | borrow_lane to borrow_office | adjacent passage within the region | [] | true / true |
| borrow_office__pawn_lane | borrow_office | pawn_lane | path | borrow_office to pawn_lane | adjacent passage within the region | [] | true / true |
| pawn_lane__pawn_row | pawn_lane | pawn_row | path | pawn_lane to pawn_row | adjacent passage within the region | [] | true / true |
| pawn_row__mud_flat | pawn_row | mud_flat | path | pawn_row to mud_flat | adjacent passage within the region | [] | true / true |
| clock_tower__court_lane | clock_tower | court_lane | path | clock_tower to court_lane | adjacent passage within the region | [] | true / true |
| court_lane__court_yard | court_lane | court_yard | path | court_lane to court_yard | adjacent passage within the region | [] | true / true |

```mermaid
flowchart LR
  G_borrow_lane["Lending Shop Front Alley<br/>borrow_lane<br/>(1, 0)"]
  G_borrow_office["Lending Shop<br/>borrow_office<br/>(2, 0)"]
  G_pawn_lane["Pawnshop Approach Alley<br/>pawn_lane<br/>(3, 0)"]
  G_pawn_row["Pawnshop Row<br/>pawn_row<br/>(4, 0)"]
  G_court_lane["Court Approach Road<br/>court_lane<br/>(-1, 0)"]
  G_court_yard["Court and Approval Ground<br/>court_yard<br/>(-2, 0)"]
  G_clock_tower ---|path| G_borrow_lane
  G_borrow_lane ---|path| G_borrow_office
  G_borrow_office ---|path| G_pawn_lane
  G_pawn_lane ---|path| G_pawn_row
  G_pawn_row ---|path| G_mud_flat
  G_clock_tower ---|path| G_court_lane
  G_court_lane ---|path| G_court_yard
```

## Round 4

This round adds 19 cells and 20 connections; the existing geography and dynamic seal-control states are preserved and not reset.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level plots this round |
| --- | --- | --- | --- | --- | --- | --- |
| clock_quarter | tide_wharf_graph | Clock Tower Quarter | limited adjacent roads and functional rooms of the Clock Tower Quarter | 1 | null | shed_approach, hidden_shed |
| ferry_cross | tide_wharf_graph | Ferry Crossing and Evidence Offices | limited adjacent roads and functional rooms of the Ferry Crossing and Evidence Offices | 1 | null | quay_justice_lane, ferry_steps, ferry_slip, return_lane, return_wharf, merchant_lane1, merchant_lane2, merchant_house, evidence_side, justice_lane, gaol_gate, gaol_inner, archive_steps, archive_hall, archive_loft, gaol_wall, ferry_water |

| Second-level plot ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| shed_approach | clock_quarter | Hidden Shed Approach Mud Path | Hidden Shed Approach Mud Path; an actual plot in the limited map | (5, -1) | sand | [] | true / true | Assets/terrain/Li/sand.json |
| hidden_shed | clock_quarter | Ferry Mudflat Hidden Shed | Ferry Mudflat Hidden Shed; an actual plot in the limited map | (6, -1) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| quay_justice_lane | ferry_cross | Berth to Office Road | Berth to Office Road; an actual plot in the limited map | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| ferry_steps | ferry_cross | Ferry Approach Bank Road | Ferry Approach Bank Road; an actual plot in the limited map | (0, -2) | road | [] | true / true | Assets/terrain/Li/road.json |
| ferry_slip | ferry_cross | Ferry Berthing Platform | Ferry Berthing Platform; an actual plot in the limited map | (0, -3) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| return_lane | ferry_cross | Return Berth Approach Road | Return Berth Approach Road; an actual plot in the limited map | (1, -3) | road | [] | true / true | Assets/terrain/Li/road.json |
| return_wharf | ferry_cross | Return Berth | Return Berth; an actual plot in the limited map | (2, -3) | courtyard | [] | true / true | Assets/terrain/Li/courtyard.json |
| merchant_lane1 | ferry_cross | Merchant House Outer Road | Merchant House Outer Road; an actual plot in the limited map | (2, -2) | road | [] | true / true | Assets/terrain/Li/road.json |
| merchant_lane2 | ferry_cross | Merchant House Front Door Road | Merchant House Front Door Road; an actual plot in the limited map | (2, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| merchant_house | ferry_cross | Cargo Owner Merchant House | Cargo Owner Merchant House; an actual plot in the limited map | (2, 0) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| evidence_side | ferry_cross | Evidence Room Side Corridor | Evidence Room Side Corridor; an actual plot in the limited map | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| justice_lane | ferry_cross | Gaol Outer Corridor | Gaol Outer Corridor; an actual plot in the limited map | (-2, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| gaol_gate | ferry_cross | Gaol Door Outer Checkpoint | Gaol Door Outer Checkpoint; an actual plot in the limited map | (-2, -2) | ground | [] | true / true | Assets/terrain/Li/ground.json |
| gaol_inner | ferry_cross | Gaol Detention Inner Room | Gaol Detention Inner Room; an actual plot in the limited map | (-3, -2) | hall | [] | true / true | Assets/terrain/Li/hall.json |
| archive_steps | ferry_cross | Archive Loft Stairs | Archive Loft Stairs; an actual plot in the limited map | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| archive_hall | ferry_cross | Archive Loft Front Corridor | Archive Loft Front Corridor; an actual plot in the limited map | (0, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| archive_loft | ferry_cross | Archive Loft | Archive Loft; an actual plot in the limited map | (0, 3) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| gaol_wall | ferry_cross | Gaol Impassable Outer Wall | Gaol Impassable Outer Wall; an actual plot in the limited map | (-3, -1) | cliff | [] | true / false | Assets/terrain/Li/cliff.json |
| ferry_water | ferry_cross | Ferry Deep Water | Ferry Deep Water; an actual plot in the limited map | (1, -4) | river | [] | true / false | Assets/terrain/Li/river.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| mud_flat__shed_approach | mud_flat | shed_approach | path | mud_flat to shed_approach | adjacent passage within the region | [] | true / true |
| shed_approach__hidden_shed | shed_approach | hidden_shed | path | shed_approach to hidden_shed | adjacent passage within the region | [] | true / true |
| evidence_room__quay_justice_lane | evidence_room | quay_justice_lane | path | evidence_room to quay_justice_lane | adjacent passage within the region | [] | true / true |
| quay_justice_lane__ferry_steps | quay_justice_lane | ferry_steps | path | quay_justice_lane to ferry_steps | adjacent passage within the region | [] | true / true |
| ferry_steps__ferry_slip | ferry_steps | ferry_slip | path | ferry_steps to ferry_slip | adjacent passage within the region | [] | true / true |
| ferry_slip__return_lane | ferry_slip | return_lane | path | ferry_slip to return_lane | adjacent passage within the region | [] | true / true |
| return_lane__return_wharf | return_lane | return_wharf | path | return_lane to return_wharf | adjacent passage within the region | [] | true / true |
| return_wharf__merchant_lane1 | return_wharf | merchant_lane1 | path | return_wharf to merchant_lane1 | adjacent passage within the region | [] | true / true |
| merchant_lane1__merchant_lane2 | merchant_lane1 | merchant_lane2 | path | merchant_lane1 to merchant_lane2 | adjacent passage within the region | [] | true / true |
| merchant_lane2__merchant_house | merchant_lane2 | merchant_house | path | merchant_lane2 to merchant_house | adjacent passage within the region | [] | true / true |
| merchant_house__evidence_side | merchant_house | evidence_side | path | merchant_house to evidence_side | adjacent passage within the region | [] | true / true |
| evidence_side__evidence_room | evidence_side | evidence_room | path | evidence_side to evidence_room | adjacent passage within the region | [] | true / true |
| justice_entry__justice_lane | justice_entry | justice_lane | path | justice_entry to justice_lane | adjacent passage within the region | [] | true / true |
| justice_lane__gaol_gate | justice_lane | gaol_gate | path | justice_lane to gaol_gate | adjacent passage within the region | [] | true / true |
| gaol_gate__gaol_inner | gaol_gate | gaol_inner | path | gaol_gate to gaol_inner | adjacent passage within the region | [] | true / true |
| evidence_room__archive_steps | evidence_room | archive_steps | path | evidence_room to archive_steps | adjacent passage within the region | [] | true / true |
| archive_steps__archive_hall | archive_steps | archive_hall | path | archive_steps to archive_hall | adjacent passage within the region | [] | true / true |
| archive_hall__archive_loft | archive_hall | archive_loft | path | archive_hall to archive_loft | adjacent passage within the region | [] | true / true |
| berth_row__return_wharf | berth_row | return_wharf | path | berth_row to return_wharf | regional boundary road junction | [] | true / true |
| mud_flat__ferry_slip | mud_flat | ferry_slip | path | mud_flat to ferry_slip | regional boundary road junction | [] | true / true |

```mermaid
flowchart LR
  G_shed_approach["Hidden Shed Approach Mud Path<br/>shed_approach<br/>(5, -1)"]
  G_hidden_shed["Ferry Mudflat Hidden Shed<br/>hidden_shed<br/>(6, -1)"]
  G_quay_justice_lane["Berth to Office Road<br/>quay_justice_lane<br/>(0, -1)"]
  G_ferry_steps["Ferry Approach Bank Road<br/>ferry_steps<br/>(0, -2)"]
  G_ferry_slip["Ferry Berthing Platform<br/>ferry_slip<br/>(0, -3)"]
  G_return_lane["Return Berth Approach Road<br/>return_lane<br/>(1, -3)"]
  G_return_wharf["Return Berth<br/>return_wharf<br/>(2, -3)"]
  G_merchant_lane1["Merchant House Outer Road<br/>merchant_lane1<br/>(2, -2)"]
  G_merchant_lane2["Merchant House Front Door Road<br/>merchant_lane2<br/>(2, -1)"]
  G_merchant_house["Cargo Owner Merchant House<br/>merchant_house<br/>(2, 0)"]
  G_evidence_side["Evidence Room Side Corridor<br/>evidence_side<br/>(1, 0)"]
  G_justice_lane["Gaol Outer Corridor<br/>justice_lane<br/>(-2, -1)"]
  G_gaol_gate["Gaol Door Outer Checkpoint<br/>gaol_gate<br/>(-2, -2)"]
  G_gaol_inner["Gaol Detention Inner Room<br/>gaol_inner<br/>(-3, -2)"]
  G_archive_steps["Archive Loft Stairs<br/>archive_steps<br/>(0, 1)"]
  G_archive_hall["Archive Loft Front Corridor<br/>archive_hall<br/>(0, 2)"]
  G_archive_loft["Archive Loft<br/>archive_loft<br/>(0, 3)"]
  G_gaol_wall["Gaol Impassable Outer Wall<br/>gaol_wall<br/>(-3, -1)"]
  G_ferry_water["Ferry Deep Water<br/>ferry_water<br/>(1, -4)"]
  G_mud_flat ---|path| G_shed_approach
  G_shed_approach ---|path| G_hidden_shed
  G_evidence_room ---|path| G_quay_justice_lane
  G_quay_justice_lane ---|path| G_ferry_steps
  G_ferry_steps ---|path| G_ferry_slip
  G_ferry_slip ---|path| G_return_lane
  G_return_lane ---|path| G_return_wharf
  G_return_wharf ---|path| G_merchant_lane1
  G_merchant_lane1 ---|path| G_merchant_lane2
  G_merchant_lane2 ---|path| G_merchant_house
  G_merchant_house ---|path| G_evidence_side
  G_evidence_side ---|path| G_evidence_room
  G_justice_entry ---|path| G_justice_lane
  G_justice_lane ---|path| G_gaol_gate
  G_gaol_gate ---|path| G_gaol_inner
  G_evidence_room ---|path| G_archive_steps
  G_archive_steps ---|path| G_archive_hall
  G_archive_hall ---|path| G_archive_loft
  G_berth_row ---|path| G_return_wharf
  G_mud_flat ---|path| G_ferry_slip
```
