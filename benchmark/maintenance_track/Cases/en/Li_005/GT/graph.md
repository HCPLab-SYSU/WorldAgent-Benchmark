# Li_005: Graph Breakdown

- Graph root: `siege_city_graph`; name: Remnant-City Siege Map; description: limited camps, moat and walls, inner city, and both sides of the water gate; `asset_path`: `null`
- The three difficulties share the same empty Initial root; the full map is given in Round 1, and no shortcut is added later for a task. Every plot and connection is public, and adjacent cells without a listed connection are not automatically passable.

## Round 1

The camp logistics, the outside moat bridge, the north gate land route, the independent inner-city store and residential courtyards, and the outer-river water gate are all complete limited areas. From outside to the inner city there are only the restricted entrances of the north gate or the water gate; the letter-firing line of sight is not a walking shortcut. The land sluice-watch sentry goes along the bank path to the platform, not via the boat navigation channel. Ordinary passages are continuous cell by cell in axial coordinates, and boundary walls, deep water, and steep slopes are not enterable. Each direct subject crosses at most one edge per Step, with holder descendants following. A fixed facility's work station is the same as its identity location; only the explicitly stated bridging outside the moat, striking an adjacent gate from the ram lane, attacking the wall from a ladder position, breaking the barricade from outside, and attacking below the sluice are allowed to act on a neighboring target from the corresponding outside station.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level plots this round |
| --- | --- | --- | --- | --- | --- | --- |
| `siege_region` | `siege_city_graph` | Remnant-City Limited Siege Zone | Complete camps, inner and outer city, granaries, dwellings, land and water routes, and no-entry boundaries | `1` | `null` | `main_camp`, `camp_lane`, `camp_gate`, `approach_road`, `parley_field`, `moat_outer`, `moat_bridge`, `moat_inner`, `ram_lane`, `north_gate_outer`, `north_gate_pass`, `gate_yard`, `first_street_west`, `first_street_mid`, `first_street_end`, `official_lane`, `prefect_gate`, `staff_desk`, `camp_granary`, `supply_entry`, `infirmary`, `east_camp`, `west_camp`, `ladder_shop`, `ram_shop`, `workshop_yard`, `wood_yard`, `trebuchet_position`, `spy_post`, `camp_pasture`, `north_bypass`, `homeward_gather`, `north_road_out`, `ladder_a`, `ladder_b`, `ladder_c`, `shield_line`, `wall_parapet`, `wall_stair`, `arrow_store`, `notice_wall`, `city_granary`, `grain_shed`, `treasury_front`, `treasury_inside`, `mustering_court`, `guard_barracks`, `lane_a`, `home_a`, `lane_b`, `home_b`, `barricade_view`, `barricade_corner`, `back_lane`, `shore_path`, `watch_path`, `watchtower_sluce`, `boat_berth`, `boat_slip`, `outer_river_west`, `outer_river_mid`, `water_gate_outer`, `water_gate_inner`, `inner_canal`, `canal_stair`, `retreat_bay`, `retreat_reach`, `north_wall`, `west_wall`, `city_north_boundary`, `city_south_boundary`, `deep_water`, `camp_cliff` |

| Second-level plot ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `main_camp` | `siege_region` | Central Army Main Camp | Central Army Main Camp; an actual plot in the limited map | `(-8, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `camp_lane` | `siege_region` | Central Camp Lane | Central Camp Lane; an actual plot in the limited map | `(-7, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `camp_gate` | `siege_region` | Curfew Camp Gate | Curfew Camp Gate; an actual plot in the limited map | `(-6, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `approach_road` | `siege_region` | Approach March Road | Approach March Road; an actual plot in the limited map | `(-5, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `parley_field` | `siege_region` | Frontline Parley and Letter-Shooting Position | Frontline Parley and Letter-Shooting Position; an actual plot in the limited map | `(-4, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `moat_outer` | `siege_region` | Outer-Moat Outside Material-Prep Station | Outer-Moat Outside Material-Prep Station; an actual plot in the limited map | `(-3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `moat_bridge` | `siege_region` | Moat-Bridge Span | Moat-Bridge Span; an actual plot in the limited map | `(-2, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `moat_inner` | `siege_region` | Outer-Moat City-Side Road | Outer-Moat City-Side Road; an actual plot in the limited map | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `ram_lane` | `siege_region` | Ram Lane and Battering Station | Ram Lane and Battering Station; an actual plot in the limited map | `(0, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_gate_outer` | `siege_region` | North Gate Outer Door-Leaf Breach Station | North Gate Outer Door-Leaf Breach Station; an actual plot in the limited map | `(1, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `north_gate_pass` | `siege_region` | North Gate Passage | North Gate Passage; an actual plot in the limited map | `(2, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `gate_yard` | `siege_region` | Barbican Alley Mouth | Barbican Alley Mouth; an actual plot in the limited map | `(3, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `first_street_west` | `siege_region` | First Street West Section | First Street West Section; an actual plot in the limited map | `(4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `first_street_mid` | `siege_region` | First Street Middle | First Street Middle; an actual plot in the limited map | `(5, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `first_street_end` | `siege_region` | First Street East End | First Street East End; an actual plot in the limited map | `(6, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `official_lane` | `siege_region` | Prefect Office Front Street | Prefect Office Front Street; an actual plot in the limited map | `(7, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `prefect_gate` | `siege_region` | Prefect Office Front | Prefect Office Front; an actual plot in the limited map | `(8, 0)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `staff_desk` | `siege_region` | Army Document Desk | Army Document Desk; an actual plot in the limited map | `(-8, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `camp_granary` | `siege_region` | Camp Granary | Camp Granary; an actual plot in the limited map | `(-9, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `supply_entry` | `siege_region` | Grain and Forage Supply Entrance | Grain and Forage Supply Entrance; an actual plot in the limited map | `(-10, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `infirmary` | `siege_region` | Rear Wounded Camp | Rear Wounded Camp; an actual plot in the limited map | `(-8, -1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `east_camp` | `siege_region` | East Camp Ground | East Camp Ground; an actual plot in the limited map | `(-7, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `west_camp` | `siege_region` | West Camp Ground | West Camp Ground; an actual plot in the limited map | `(-9, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ladder_shop` | `siege_region` | Independent Ladder Workshop | Independent Ladder Workshop; an actual plot in the limited map | `(-7, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `ram_shop` | `siege_region` | Independent Ram Workshop | Independent Ram Workshop; an actual plot in the limited map | `(-6, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `workshop_yard` | `siege_region` | Workshop-Outside Material Path | Workshop-Outside Material Path; an actual plot in the limited map | `(-5, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `wood_yard` | `siege_region` | Bridge-Timber Yard | Bridge-Timber Yard; an actual plot in the limited map | `(-4, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `trebuchet_position` | `siege_region` | Trebuchet Deployment Position | Trebuchet Deployment Position; an actual plot in the limited map | `(-3, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `spy_post` | `siege_region` | City-Outside Scout Post | City-Outside Scout Post; an actual plot in the limited map | `(-4, -1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `camp_pasture` | `siege_region` | Camp Rear Pasture | Camp Rear Pasture; an actual plot in the limited map | `(-9, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_bypass` | `siege_region` | City-Outside North Post Road | City-Outside North Post Road; an actual plot in the limited map | `(-5, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `homeward_gather` | `siege_region` | Homeward Rally Point | Homeward Rally Point; an actual plot in the limited map | `(-6, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_road_out` | `siege_region` | Withdrawal North Road Exit | Withdrawal North Road Exit; an actual plot in the limited map | `(-6, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `ladder_a` | `siege_region` | North Gate Ladder Position 1 | North Gate Ladder Position 1; an actual plot in the limited map | `(0, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ladder_b` | `siege_region` | North Gate Ladder Position 2 | North Gate Ladder Position 2; an actual plot in the limited map | `(1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ladder_c` | `siege_region` | North Gate Ladder Position 3 | North Gate Ladder Position 3; an actual plot in the limited map | `(0, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `shield_line` | `siege_region` | Outer-Moat City-Side Shield Line | Outer-Moat City-Side Shield Line; an actual plot in the limited map | `(-1, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `wall_parapet` | `siege_region` | Wall-Top Letter-Receiving and Defense Position | Wall-Top Letter-Receiving and Defense Position; an actual plot in the limited map | `(1, 1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `wall_stair` | `siege_region` | Inner Wall-Ascent Stair | Inner Wall-Ascent Stair; an actual plot in the limited map | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `arrow_store` | `siege_region` | Independent Inner-City Arrow Store | Independent Inner-City Arrow Store; an actual plot in the limited map | `(2, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `notice_wall` | `siege_region` | City Center Notice Wall | City Center Notice Wall; an actual plot in the limited map | `(5, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `city_granary` | `siege_region` | Independent City Granary | Independent City Granary; an actual plot in the limited map | `(6, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `grain_shed` | `siege_region` | Inner-City Flat-Sale Grain Shed | Inner-City Flat-Sale Grain Shed; an actual plot in the limited map | `(5, 2)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `treasury_front` | `siege_region` | Treasury-Front Seal-Inspection Station | Treasury-Front Seal-Inspection Station; an actual plot in the limited map | `(7, 1)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `treasury_inside` | `siege_region` | Treasury Inner Vault | Treasury Inner Vault; an actual plot in the limited map | `(7, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `mustering_court` | `siege_region` | Parade Ground and City-Defense Handover Platform | Parade Ground and City-Defense Handover Platform; an actual plot in the limited map | `(8, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `guard_barracks` | `siege_region` | Relief Barracks | Relief Barracks; an actual plot in the limited map | `(8, 2)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `lane_a` | `siege_region` | Alley A Courtyard-Outside Public Entrance | Alley A Courtyard-Outside Public Entrance; an actual plot in the limited map | `(6, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `home_a` | `siege_region` | Courtyard A Interior | Courtyard A Interior; an actual plot in the limited map | `(6, -2)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `lane_b` | `siege_region` | Alley B Courtyard-Outside Public Entrance | Alley B Courtyard-Outside Public Entrance; an actual plot in the limited map | `(7, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `home_b` | `siege_region` | Courtyard B Interior | Courtyard B Interior; an actual plot in the limited map | `(7, -2)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `barricade_view` | `siege_region` | Barricade-Outside Observation and Breaching Station | Barricade-Outside Observation and Breaching Station; an actual plot in the limited map | `(4, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `barricade_corner` | `siege_region` | Barricade-Held Side Alley | Barricade-Held Side Alley; an actual plot in the limited map | `(4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `back_lane` | `siege_region` | Refusing-Enemy Back Alley | Refusing-Enemy Back Alley; an actual plot in the limited map | `(4, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `shore_path` | `siege_region` | Boatyard-Outside Land Bank Path | Boatyard-Outside Land Bank Path; an actual plot in the limited map | `(-4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `watch_path` | `siege_region` | Sluice-Watch Platform Ascent Path | Sluice-Watch Platform Ascent Path; an actual plot in the limited map | `(-3, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `watchtower_sluce` | `siege_region` | Land Sluice-Watch Tower | Land Sluice-Watch Tower; an actual plot in the limited map | `(-2, 2)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `boat_berth` | `siege_region` | Eight-Boat Outer Berth | Eight-Boat Outer Berth; an actual plot in the limited map | `(-5, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `boat_slip` | `siege_region` | Boatyard Slip and Torch-Discard Shore | Boatyard Slip and Torch-Discard Shore; an actual plot in the limited map | `(-4, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `outer_river_west` | `siege_region` | Outer River West Reach | Outer River West Reach; an actual plot in the limited map | `(-3, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `outer_river_mid` | `siege_region` | Outer River Middle Reach | Outer River Middle Reach; an actual plot in the limited map | `(-2, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `water_gate_outer` | `siege_region` | Water Gate Outer Below-Sluice | Water Gate Outer Below-Sluice; an actual plot in the limited map | `(-1, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `water_gate_inner` | `siege_region` | Water Gate Inner City Canal | Water Gate Inner City Canal; an actual plot in the limited map | `(0, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `inner_canal` | `siege_region` | Inner-City Canal Bank | Inner-City Canal Bank; an actual plot in the limited map | `(1, 3)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `canal_stair` | `siege_region` | Inner-City Canal Bank Stair | Inner-City Canal Bank Stair; an actual plot in the limited map | `(2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `retreat_bay` | `siege_region` | Outer Retreat Bay | Outer Retreat Bay; an actual plot in the limited map | `(-1, 4)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `retreat_reach` | `siege_region` | Outer Return Reach | Outer Return Reach; an actual plot in the limited map | `(-2, 4)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `north_wall` | `siege_region` | North City Wall (Impassable) | North City Wall (Impassable); an actual plot in the limited map | `(2, -1)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `west_wall` | `siege_region` | Wall Between Water and Land Gates | Wall Between Water and Land Gates; an actual plot in the limited map | `(0, 2)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `city_north_boundary` | `siege_region` | Inner-City North Wall | Inner-City North Wall; an actual plot in the limited map | `(8, -1)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `city_south_boundary` | `siege_region` | Inner-City South Boundary | Inner-City South Boundary; an actual plot in the limited map | `(6, 3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `deep_water` | `siege_region` | Outer River Deep-Water Boundary | Outer River Deep-Water Boundary; an actual plot in the limited map | `(-3, 4)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `camp_cliff` | `siege_region` | Main Camp North Steep Slope | Main Camp North Steep Slope; an actual plot in the limited map | `(-8, -2)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `main_camp__camp_lane` | `main_camp` | `camp_lane` | `road` | Central Army Main Camp to Central Camp Lane | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `camp_lane__camp_gate` | `camp_lane` | `camp_gate` | `road` | Central Camp Lane to Curfew Camp Gate | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `camp_gate__approach_road` | `camp_gate` | `approach_road` | `road` | Curfew Camp Gate to Approach March Road | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `approach_road__parley_field` | `approach_road` | `parley_field` | `road` | Approach March Road to Frontline Parley and Letter-Shooting Position | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `parley_field__moat_outer` | `parley_field` | `moat_outer` | `road` | Frontline Parley and Letter-Shooting Position to Outer-Moat Outside Material-Prep Station | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `moat_bridge__moat_inner` | `moat_bridge` | `moat_inner` | `road` | Moat-Bridge Span to Outer-Moat City-Side Road | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `moat_inner__ram_lane` | `moat_inner` | `ram_lane` | `road` | Outer-Moat City-Side Road to Ram Lane and Battering Station | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `ram_lane__north_gate_outer` | `ram_lane` | `north_gate_outer` | `road` | Ram Lane and Battering Station to North Gate Outer Door-Leaf Breach Station | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `north_gate_pass__gate_yard` | `north_gate_pass` | `gate_yard` | `road` | North Gate Passage to Barbican Alley Mouth | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `gate_yard__first_street_west` | `gate_yard` | `first_street_west` | `road` | Barbican Alley Mouth to First Street West Section | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `first_street_west__first_street_mid` | `first_street_west` | `first_street_mid` | `road` | First Street West Section to First Street Middle | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `first_street_mid__first_street_end` | `first_street_mid` | `first_street_end` | `road` | First Street Middle to First Street East End | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `first_street_end__official_lane` | `first_street_end` | `official_lane` | `road` | First Street East End to Prefect Office Front Street | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `official_lane__prefect_gate` | `official_lane` | `prefect_gate` | `road` | Prefect Office Front Street to Prefect Office Front | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `prefect_gate__mustering_court` | `prefect_gate` | `mustering_court` | `road` | Prefect Office Front to Parade Ground and City-Defense Handover Platform | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `mustering_court__guard_barracks` | `mustering_court` | `guard_barracks` | `road` | Parade Ground and City-Defense Handover Platform to Relief Barracks | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `supply_entry__camp_granary` | `supply_entry` | `camp_granary` | `road` | Grain and Forage Supply Entrance to Camp Granary | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `camp_granary__staff_desk` | `camp_granary` | `staff_desk` | `road` | Camp Granary to Army Document Desk | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `staff_desk__ladder_shop` | `staff_desk` | `ladder_shop` | `road` | Army Document Desk to Independent Ladder Workshop | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `ladder_shop__ram_shop` | `ladder_shop` | `ram_shop` | `road` | Independent Ladder Workshop to Independent Ram Workshop | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `ram_shop__workshop_yard` | `ram_shop` | `workshop_yard` | `road` | Independent Ram Workshop to Workshop-Outside Material Path | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `workshop_yard__wood_yard` | `workshop_yard` | `wood_yard` | `road` | Workshop-Outside Material Path to Bridge-Timber Yard | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `main_camp__staff_desk` | `main_camp` | `staff_desk` | `road` | Central Army Main Camp to Army Document Desk | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `main_camp__west_camp` | `main_camp` | `west_camp` | `road` | Central Army Main Camp to West Camp Ground | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `main_camp__infirmary` | `main_camp` | `infirmary` | `road` | Central Army Main Camp to Rear Wounded Camp | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `infirmary__east_camp` | `infirmary` | `east_camp` | `road` | Rear Wounded Camp to East Camp Ground | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `east_camp__camp_lane` | `east_camp` | `camp_lane` | `road` | East Camp Ground to Central Camp Lane | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `west_camp__camp_pasture` | `west_camp` | `camp_pasture` | `road` | West Camp Ground to Camp Rear Pasture | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `approach_road__north_bypass` | `approach_road` | `north_bypass` | `road` | Approach March Road to City-Outside North Post Road | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `north_bypass__homeward_gather` | `north_bypass` | `homeward_gather` | `road` | City-Outside North Post Road to Homeward Rally Point | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `homeward_gather__north_road_out` | `homeward_gather` | `north_road_out` | `road` | Homeward Rally Point to Withdrawal North Road Exit | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `north_bypass__spy_post` | `north_bypass` | `spy_post` | `road` | City-Outside North Post Road to City-Outside Scout Post | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `spy_post__trebuchet_position` | `spy_post` | `trebuchet_position` | `road` | City-Outside Scout Post to Trebuchet Deployment Position | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `trebuchet_position__moat_outer` | `trebuchet_position` | `moat_outer` | `road` | Trebuchet Deployment Position to Outer-Moat Outside Material-Prep Station | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `wood_yard__moat_outer` | `wood_yard` | `moat_outer` | `road` | Bridge-Timber Yard to Outer-Moat Outside Material-Prep Station | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `ram_shop__camp_gate` | `ram_shop` | `camp_gate` | `road` | Independent Ram Workshop to Curfew Camp Gate | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `moat_inner__shield_line` | `moat_inner` | `shield_line` | `road` | Outer-Moat City-Side Road to Outer-Moat City-Side Shield Line | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `shield_line__ladder_c` | `shield_line` | `ladder_c` | `road` | Outer-Moat City-Side Shield Line to North Gate Ladder Position 3 | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `ram_lane__ladder_a` | `ram_lane` | `ladder_a` | `road` | Ram Lane and Battering Station to North Gate Ladder Position 1 | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `ladder_a__ladder_b` | `ladder_a` | `ladder_b` | `road` | North Gate Ladder Position 1 to North Gate Ladder Position 2 | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `ladder_b__north_gate_outer` | `ladder_b` | `north_gate_outer` | `road` | North Gate Ladder Position 2 to North Gate Outer Door-Leaf Breach Station | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `gate_yard__wall_stair` | `gate_yard` | `wall_stair` | `road` | Barbican Alley Mouth to Inner Wall-Ascent Stair | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `wall_stair__wall_parapet` | `wall_stair` | `wall_parapet` | `road` | Inner Wall-Ascent Stair to Wall-Top Letter-Receiving and Defense Position | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `wall_stair__arrow_store` | `wall_stair` | `arrow_store` | `road` | Inner Wall-Ascent Stair to Independent Inner-City Arrow Store | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `arrow_store__canal_stair` | `arrow_store` | `canal_stair` | `road` | Independent Inner-City Arrow Store to Inner-City Canal Bank Stair | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `first_street_mid__notice_wall` | `first_street_mid` | `notice_wall` | `road` | First Street Middle to City Center Notice Wall | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `notice_wall__grain_shed` | `notice_wall` | `grain_shed` | `road` | City Center Notice Wall to Inner-City Flat-Sale Grain Shed | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `grain_shed__city_granary` | `grain_shed` | `city_granary` | `road` | Inner-City Flat-Sale Grain Shed to Independent City Granary | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `city_granary__treasury_front` | `city_granary` | `treasury_front` | `road` | Independent City Granary to Treasury-Front Seal-Inspection Station | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `treasury_front__mustering_court` | `treasury_front` | `mustering_court` | `road` | Treasury-Front Seal-Inspection Station to Parade Ground and City-Defense Handover Platform | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `first_street_end__city_granary` | `first_street_end` | `city_granary` | `road` | First Street East End to Independent City Granary | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `first_street_end__lane_a` | `first_street_end` | `lane_a` | `road` | First Street East End to Alley A Courtyard-Outside Public Entrance | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `lane_a__lane_b` | `lane_a` | `lane_b` | `road` | Alley A Courtyard-Outside Public Entrance to Alley B Courtyard-Outside Public Entrance | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `lane_b__official_lane` | `lane_b` | `official_lane` | `road` | Alley B Courtyard-Outside Public Entrance to Prefect Office Front Street | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `first_street_west__barricade_view` | `first_street_west` | `barricade_view` | `road` | First Street West Section to Barricade-Outside Observation and Breaching Station | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `barricade_corner__back_lane` | `barricade_corner` | `back_lane` | `road` | Barricade-Held Side Alley to Refusing-Enemy Back Alley | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `wood_yard__shore_path` | `wood_yard` | `shore_path` | `road` | Bridge-Timber Yard to Boatyard-Outside Land Bank Path | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `shore_path__watch_path` | `shore_path` | `watch_path` | `road` | Boatyard-Outside Land Bank Path to Sluice-Watch Platform Ascent Path | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `watch_path__watchtower_sluce` | `watch_path` | `watchtower_sluce` | `road` | Sluice-Watch Platform Ascent Path to Land Sluice-Watch Tower | Publicly adjacent passage; each subject crosses at most one edge per Step | `[]` | `true / true` |
| `moat_outer__moat_bridge` | `moat_outer` | `moat_bridge` | `bridge` | Outer-Moat Outside Material-Prep Station to Moat-Bridge Span | Passable only after the outer moat is actually filled and moat_bridge.status is route-complete; engineers work only at the outside station beforehand and cannot cross the moat early | `[]` | `true / true` |
| `north_gate_outer__north_gate_pass` | `north_gate_outer` | `north_gate_pass` | `gate` | North Gate Outer Door-Leaf Breach Station to North Gate Passage | Rebel-Suppression personnel, equipment, and cargo may pass only when the north gate.status is breached; original inner-city personnel do not use this to open the gate for the attackers | `[]` | `true / true` |
| `barricade_view__barricade_corner` | `barricade_view` | `barricade_corner` | `gate` | Barricade-Outside Observation and Breaching Station to Barricade-Held Side Alley | The back side alley may be entered only after barricade.status is broken; the breacher operates at the outside station | `[]` | `true / true` |
| `lane_a__home_a` | `lane_a` | `home_a` | `door` | Alley A Courtyard-Outside Public Entrance to Courtyard A Interior | Original residents pass freely; Rebel-Suppression personnel require the Courtyard A marker to be posted and must be an approved pacification officer or attendant; other troops may not force entry | `[]` | `true / true` |
| `lane_b__home_b` | `lane_b` | `home_b` | `door` | Alley B Courtyard-Outside Public Entrance to Courtyard B Interior | Original residents pass freely; Rebel-Suppression personnel require the Courtyard B marker to be posted and must be an approved pacification officer or attendant; the Courtyard A marker cannot substitute | `[]` | `true / true` |
| `treasury_front__treasury_inside` | `treasury_front` | `treasury_inside` | `door` | Treasury-Front Seal-Inspection Station to Treasury Inner Vault | While the treasury is sealed, carrying property across this door is forbidden; only in-place inspection that does not change stock and the unsealing procedure after seal inspection are allowed | `[]` | `true / true` |
| `boat_berth__boat_slip` | `boat_berth` | `boat_slip` | `water` | Eight-Boat Outer Berth to Boatyard Slip and Torch-Discard Shore | Only manned fleets and their accompanying holder descendants may navigate; ordinary land people and teams cannot cross water cells unassisted | `[]` | `true / true` |
| `boat_slip__outer_river_west` | `boat_slip` | `outer_river_west` | `water` | Boatyard Slip and Torch-Discard Shore to Outer River West Reach | Only manned fleets and their accompanying holder descendants may navigate; ordinary land people and teams cannot cross water cells unassisted | `[]` | `true / true` |
| `outer_river_west__outer_river_mid` | `outer_river_west` | `outer_river_mid` | `water` | Outer River West Reach to Outer River Middle Reach | Only manned fleets and their accompanying holder descendants may navigate; ordinary land people and teams cannot cross water cells unassisted | `[]` | `true / true` |
| `outer_river_mid__water_gate_outer` | `outer_river_mid` | `water_gate_outer` | `water` | Outer River Middle Reach to Water Gate Outer Below-Sluice | Only manned fleets and their accompanying holder descendants may navigate; ordinary land people and teams cannot cross water cells unassisted | `[]` | `true / true` |
| `water_gate_outer__retreat_bay` | `water_gate_outer` | `retreat_bay` | `water` | Water Gate Outer Below-Sluice to Outer Retreat Bay | Only manned fleets and their accompanying holder descendants may navigate; ordinary land people and teams cannot cross water cells unassisted | `[]` | `true / true` |
| `retreat_bay__retreat_reach` | `retreat_bay` | `retreat_reach` | `water` | Outer Retreat Bay to Outer Return Reach | Only manned fleets and their accompanying holder descendants may navigate; ordinary land people and teams cannot cross water cells unassisted | `[]` | `true / true` |
| `retreat_reach__outer_river_mid` | `retreat_reach` | `outer_river_mid` | `water` | Outer Return Reach to Outer River Middle Reach | Only manned fleets and their accompanying holder descendants may navigate; ordinary land people and teams cannot cross water cells unassisted | `[]` | `true / true` |
| `shore_path__boat_slip` | `shore_path` | `boat_slip` | `dock` | Boatyard-Outside Land Bank Path to Boatyard Slip and Torch-Discard Shore | Only loading or unloading and boarding at the boatyard shore; a shore person may work at the same-cell boatyard shore but cannot enter the outer river unassisted | `[]` | `true / true` |
| `water_gate_outer__water_gate_inner` | `water_gate_outer` | `water_gate_inner` | `gate` | Water Gate Outer Below-Sluice to Water Gate Inner City Canal | Even with the iron sluice suspended, attackers, fleets, and cargo may not enter while the water gate is unbreached, and certainly may not cross when the iron sluice is dropped | `[]` | `true / true` |
| `water_gate_inner__inner_canal` | `water_gate_inner` | `inner_canal` | `water` | Water Gate Inner City Canal to Inner-City Canal Bank | Inner-city defender canal passage; must not be used as an attacker entrance while the water gate is unbreached | `[]` | `true / true` |
| `inner_canal__canal_stair` | `inner_canal` | `canal_stair` | `dock` | Inner-City Canal Bank to Inner-City Canal Bank Stair | Inner-city canal bank stair; no sluice-bypassing path to the outer river | `[]` | `true / true` |
| `parley_field__wall_parapet` | `parley_field` | `wall_parapet` | `projectile` | Frontline Parley and Letter-Shooting Position to Wall-Top Letter-Receiving and Defense Position | Public letter-firing field: only the letter arrow and its bound document may be shot from the frontline to the wall top; it is not a passage for personnel, boats, equipment, or other cargo | `[]` | `true / true` |

```mermaid
graph LR
  main_camp["Central Army Main Camp"]
  camp_lane["Central Camp Lane"]
  camp_gate["Curfew Camp Gate"]
  approach_road["Approach March Road"]
  parley_field["Frontline Parley and Letter-Shooting Position"]
  moat_outer["Outer-Moat Outside Material-Prep Station"]
  moat_bridge["Moat-Bridge Span"]
  moat_inner["Outer-Moat City-Side Road"]
  ram_lane["Ram Lane and Battering Station"]
  north_gate_outer["North Gate Outer Door-Leaf Breach Station"]
  north_gate_pass["North Gate Passage"]
  gate_yard["Barbican Alley Mouth"]
  first_street_west["First Street West Section"]
  first_street_mid["First Street Middle"]
  first_street_end["First Street East End"]
  official_lane["Prefect Office Front Street"]
  prefect_gate["Prefect Office Front"]
  staff_desk["Army Document Desk"]
  camp_granary["Camp Granary"]
  supply_entry["Grain and Forage Supply Entrance"]
  infirmary["Rear Wounded Camp"]
  east_camp["East Camp Ground"]
  west_camp["West Camp Ground"]
  ladder_shop["Independent Ladder Workshop"]
  ram_shop["Independent Ram Workshop"]
  workshop_yard["Workshop-Outside Material Path"]
  wood_yard["Bridge-Timber Yard"]
  trebuchet_position["Trebuchet Deployment Position"]
  spy_post["City-Outside Scout Post"]
  camp_pasture["Camp Rear Pasture"]
  north_bypass["City-Outside North Post Road"]
  homeward_gather["Homeward Rally Point"]
  north_road_out["Withdrawal North Road Exit"]
  ladder_a["North Gate Ladder Position 1"]
  ladder_b["North Gate Ladder Position 2"]
  ladder_c["North Gate Ladder Position 3"]
  shield_line["Outer-Moat City-Side Shield Line"]
  wall_parapet["Wall-Top Letter-Receiving and Defense Position"]
  wall_stair["Inner Wall-Ascent Stair"]
  arrow_store["Independent Inner-City Arrow Store"]
  notice_wall["City Center Notice Wall"]
  city_granary["Independent City Granary"]
  grain_shed["Inner-City Flat-Sale Grain Shed"]
  treasury_front["Treasury-Front Seal-Inspection Station"]
  treasury_inside["Treasury Inner Vault"]
  mustering_court["Parade Ground and City-Defense Handover Platform"]
  guard_barracks["Relief Barracks"]
  lane_a["Alley A Courtyard-Outside Public Entrance"]
  home_a["Courtyard A Interior"]
  lane_b["Alley B Courtyard-Outside Public Entrance"]
  home_b["Courtyard B Interior"]
  barricade_view["Barricade-Outside Observation and Breaching Station"]
  barricade_corner["Barricade-Held Side Alley"]
  back_lane["Refusing-Enemy Back Alley"]
  shore_path["Boatyard-Outside Land Bank Path"]
  watch_path["Sluice-Watch Platform Ascent Path"]
  watchtower_sluce["Land Sluice-Watch Tower"]
  boat_berth["Eight-Boat Outer Berth"]
  boat_slip["Boatyard Slip and Torch-Discard Shore"]
  outer_river_west["Outer River West Reach"]
  outer_river_mid["Outer River Middle Reach"]
  water_gate_outer["Water Gate Outer Below-Sluice"]
  water_gate_inner["Water Gate Inner City Canal"]
  inner_canal["Inner-City Canal Bank"]
  canal_stair["Inner-City Canal Bank Stair"]
  retreat_bay["Outer Retreat Bay"]
  retreat_reach["Outer Return Reach"]
  north_wall["North City Wall (Impassable)"]
  west_wall["Wall Between Water and Land Gates"]
  city_north_boundary["Inner-City North Wall"]
  city_south_boundary["Inner-City South Boundary"]
  deep_water["Outer River Deep-Water Boundary"]
  camp_cliff["Main Camp North Steep Slope"]
  main_camp --- camp_lane
  camp_lane --- camp_gate
  camp_gate --- approach_road
  approach_road --- parley_field
  parley_field --- moat_outer
  moat_bridge --- moat_inner
  moat_inner --- ram_lane
  ram_lane --- north_gate_outer
  north_gate_pass --- gate_yard
  gate_yard --- first_street_west
  first_street_west --- first_street_mid
  first_street_mid --- first_street_end
  first_street_end --- official_lane
  official_lane --- prefect_gate
  prefect_gate --- mustering_court
  mustering_court --- guard_barracks
  supply_entry --- camp_granary
  camp_granary --- staff_desk
  staff_desk --- ladder_shop
  ladder_shop --- ram_shop
  ram_shop --- workshop_yard
  workshop_yard --- wood_yard
  main_camp --- staff_desk
  main_camp --- west_camp
  main_camp --- infirmary
  infirmary --- east_camp
  east_camp --- camp_lane
  west_camp --- camp_pasture
  approach_road --- north_bypass
  north_bypass --- homeward_gather
  homeward_gather --- north_road_out
  north_bypass --- spy_post
  spy_post --- trebuchet_position
  trebuchet_position --- moat_outer
  wood_yard --- moat_outer
  ram_shop --- camp_gate
  moat_inner --- shield_line
  shield_line --- ladder_c
  ram_lane --- ladder_a
  ladder_a --- ladder_b
  ladder_b --- north_gate_outer
  gate_yard --- wall_stair
  wall_stair --- wall_parapet
  wall_stair --- arrow_store
  arrow_store --- canal_stair
  first_street_mid --- notice_wall
  notice_wall --- grain_shed
  grain_shed --- city_granary
  city_granary --- treasury_front
  treasury_front --- mustering_court
  first_street_end --- city_granary
  first_street_end --- lane_a
  lane_a --- lane_b
  lane_b --- official_lane
  first_street_west --- barricade_view
  barricade_corner --- back_lane
  wood_yard --- shore_path
  shore_path --- watch_path
  watch_path --- watchtower_sluce
  moat_outer --- moat_bridge
  north_gate_outer --- north_gate_pass
  barricade_view --- barricade_corner
  lane_a --- home_a
  lane_b --- home_b
  treasury_front --- treasury_inside
  boat_berth --- boat_slip
  boat_slip --- outer_river_west
  outer_river_west --- outer_river_mid
  outer_river_mid --- water_gate_outer
  water_gate_outer --- retreat_bay
  retreat_bay --- retreat_reach
  retreat_reach --- outer_river_mid
  shore_path --- boat_slip
  water_gate_outer --- water_gate_inner
  water_gate_inner --- inner_canal
  inner_canal --- canal_stair
  parley_field --- wall_parapet
```

## Round 2

No Graph increment this round; the complete limited map is inherited. Passage differences are judged only by the actual Item states above and the specific subject's eligibility.

## Round 3

No Graph increment this round; the complete limited map is inherited. Passage differences are judged only by the actual Item states above and the specific subject's eligibility.

## Round 4

No Graph increment this round; the complete limited map is inherited. Passage differences are judged only by the actual Item states above and the specific subject's eligibility.

## Round 5

No Graph increment this round; the complete limited map is inherited. Passage differences are judged only by the actual Item states above and the specific subject's eligibility.
