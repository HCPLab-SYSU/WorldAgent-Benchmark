# Ark_002: Graph Breakdown

- Graph root: `north_medical_graph`; name: Northern Medical Relay Zone; description: Medicine store, quarantine post and suburban clinic in the snowstorm; `asset_path`: `null`
- Initial Graph: all three difficulties contain only the Graph root; all cells are added in the first round.

## Round 1

This round lays out the whole continuous 61-cell snow valley at once, without listing ordinary road cells as E or A. The main road and the northern ridge road connect the medicine store and the relay, and the quarantine area has an outdoor path that bypasses the patient's isolation ward; the clinic yard and the indoor acceptance and waiting positions are modeled separately. All Connections are directly adjacent cells, and an adjacent snow slope or wall with no edge must not be treated as a passable shortcut. The surrounding sealed old huts, ice walls and ice-water channel are only visible background and real obstacles.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `north_station` | `north_medical_graph` | North Station | Medicine store, ridge post road, quarantine area and suburban clinic in a continuous snow valley; unlisted snow slopes, walls and sealed huts are not paths | `1.7` | `null` | `snow_west_north`, `radio`, `snow_court`, `ruined_lodge`, `south_snowdrift`, `ice_cliff`, `weather_mast`, `store`, `quarantine_approach`, `quarantine`, `boundary_snow`, `north_ice`, `ridge_watch`, `ridge`, `loading_lane`, `buffer_court`, `ward`, `ward_backwall`, `mountain_spine`, `ridge_shelter`, `bypass`, `workshop`, `service_court`, `quarantine_exit`, `south_lane`, `south_bank`, `north_peak`, `north_drift`, `ridge_pass`, `main_coldroad`, `power_yard`, `south_checkpoint`, `south_turn`, `frozen_marsh`, `ice_stream`, `cliff_field`, `abandoned_hut`, `ridge_descent`, `relay`, `relay_exit`, `clinic_approach`, `road_snowedge`, `fence_line`, `north_rock`, `northern_storeyard`, `northern_storetrail`, `northern_turn`, `clinical_hedge`, `gate`, `courtyard`, `north_forest`, `fuel_depot`, `depot`, `clinic_northdoor`, `clinic`, `garden_path`, `east_rock`, `scrap_bank`, `waste`, `clinic_utility`, `courtyard_windbreak` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `snow_west_north` | `north_station` | West Snow Cliff | Steep snow cliff northwest of the station, impassable | `(-4, 0)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `radio` | `north_station` | Radio Station | Relay coordination post west of the medicine store | `(-4, 1)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `snow_court` | `north_station` | Lee Court | Small walking court below the radio station | `(-4, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `ruined_lodge` | `north_station` | Sealed Lodge | Doors and windows sealed, roof covered in snow, not a shortcut | `(-4, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `south_snowdrift` | `north_station` | Southwest Snowdrift | Road-blocking snowdrift taller than a person | `(-4, 4)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `ice_cliff` | `north_station` | Ice Cliff | Unclimbable ice wall on the outer edge of the ridge | `(-3, -1)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `weather_mast` | `north_station` | Weather Mast Yard | Observation court between the radio station and the ridge entrance | `(-3, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Ark/tower.json` |
| `store` | `north_station` | Medicine Store | Starting point of the two batches and their couriers | `(-3, 1)` | `warehouse` | `["medical"]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `quarantine_approach` | `north_station` | Quarantine Approach | Quarantine footpath south of the medicine store | `(-3, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `quarantine` | `north_station` | Quarantine Gate | Outdoor checkpoint with the observation and quarantine cabinets | `(-3, 3)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `boundary_snow` | `north_station` | South Boundary Snow | Continuous sealed snow boundary south of the station | `(-3, 4)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `north_ice` | `north_station` | North Ice Rock | Steep rock outside the ridge road, cannot be crossed | `(-2, -2)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `ridge_watch` | `north_station` | Ridge Watch | Walking dead end above the ridge entrance | `(-2, -1)` | `high_ground` | `[]` | `true / true` | `Assets/terrain/Ark/high_ground.json` |
| `ridge` | `north_station` | Ridge Entrance | Entrance to the wind-sheltered branch road northeast of the medicine store | `(-2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `loading_lane` | `north_station` | Loading Lane | Main road east of the medicine store leading to the workshop | `(-2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `buffer_court` | `north_station` | Quarantine Buffer Court | Detour court between the medicine store and the quarantine area | `(-2, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `ward` | `north_station` | Isolation Ward | Yeye's isolation room; personal room-leave clearance does not restrict medical passage | `(-2, 3)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `ward_backwall` | `north_station` | Ward Backwall | Sealed back wall and snow, no path | `(-2, 4)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `mountain_spine` | `north_station` | Mountain Spine | Visible but impassable high rock | `(-1, -3)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `ridge_shelter` | `north_station` | Ridge Shelter | Open-air wind shelter beside the ridge branch road | `(-1, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Ark/ground.json` |
| `bypass` | `north_station` | Ridge Bypass | Northern post road bypassing the workshop | `(-1, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `workshop` | `north_station` | Workshop | Holds the faulty generator and the pre-stored spare fuse | `(-1, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `service_court` | `north_station` | Service Court | Work court that can be walked across to the workshop | `(-1, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `quarantine_exit` | `north_station` | Quarantine East Road | Junction road from the isolation ward and buffer court toward the clinic | `(-1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_lane` | `north_station` | South Lane | Outer post road running along the snow wall | `(-1, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_bank` | `north_station` | South Bank | Untreadable snow slope outside the southern post road | `(-1, 4)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `north_peak` | `north_station` | North Peak | Impassable rock peak to the north | `(0, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `north_drift` | `north_station` | North Drift | Overhanging snow cornice covering the rock | `(0, -3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `ridge_pass` | `north_station` | Ridge Pass | Narrow pass crossed by the ridge branch road | `(0, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `main_coldroad` | `north_station` | Main Coldroad | Main road east of the workshop leading to the relay station | `(0, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `power_yard` | `north_station` | Power Yard | Wiring-maintenance yard of the workshop | `(0, 0)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `south_checkpoint` | `north_station` | Eastbound Post Road | Section of the quarantine east road leading to the clinic entrance | `(0, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `south_turn` | `north_station` | South Turn | Bend where the southern detour approaches the clinic again | `(0, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `frozen_marsh` | `north_station` | Frozen Marsh | Mud hollow under thin ice, cannot be crossed | `(0, 3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Ark/ground.json` |
| `ice_stream` | `north_station` | Ice Stream | Ice-water channel with no bridge or stepping stones | `(0, 4)` | `river` | `[]` | `true / false` | `Assets/terrain/Ark/river.json` |
| `cliff_field` | `north_station` | Cliff Field | Rock wall blocking the northern supply direction | `(1, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `abandoned_hut` | `north_station` | Abandoned Hut | Abandoned mountain hut, entrance sealed | `(1, -3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `ridge_descent` | `north_station` | Ridge Descent | Final stretch from the pass down to the relay station | `(1, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `relay` | `north_station` | Relay Station | Holds the blue-tag relay cabinet | `(1, -1)` | `checkpoint` | `[]` | `true / true` | `Assets/terrain/Ark/checkpoint.json` |
| `relay_exit` | `north_station` | Relay East Road | Downhill road from the relay station toward the clinic | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `clinic_approach` | `north_station` | Clinic Approach | Junction of the roads from the relay and the quarantine | `(1, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `road_snowedge` | `north_station` | Road Snowedge | Short walking branch west of the clinic yard | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `fence_line` | `north_station` | Fence Line | Sealed fence south of the road snowedge | `(1, 3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `north_rock` | `north_station` | North Rock | Steep slope beyond the northern storetrail | `(2, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `northern_storeyard` | `north_station` | Northern Storeyard | Temporary stacking area for fuel and equipment to the north | `(2, -3)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `northern_storetrail` | `north_station` | Northern Storetrail | Road from the relay station to the depot | `(2, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `northern_turn` | `north_station` | Northern Turn | Clinic north-gate branch splitting off the storetrail | `(2, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `clinical_hedge` | `north_station` | Clinical Hedge | Walled herb garden, cannot be crossed as a shortcut | `(2, 0)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `gate` | `north_station` | Gate | Meeting point of the clinic's west entrance and the yard entrance | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `courtyard` | `north_station` | Courtyard | Outdoor clinic yard reached by the couriers in Round 4; the clinic interior is not yet entered | `(2, 2)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |
| `north_forest` | `north_station` | North Forest | Pathless dense-forest snowfield | `(3, -4)` | `forest` | `[]` | `true / false` | `Assets/terrain/Ark/forest.json` |
| `fuel_depot` | `north_station` | Fuel Depot | One end of the logistics branch behind the depot | `(3, -3)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Ark/warehouse.json` |
| `depot` | `north_station` | Depot | Equipment storage corridor north of the clinic | `(3, -2)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `clinic_northdoor` | `north_station` | Clinic Northdoor | Path in front of the north door between the depot and the clinic | `(3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `clinic` | `north_station` | Suburban Clinic | Clinic interior holding reception, acceptance and waiting areas; a separate cell from the outdoor yard | `(3, 0)` | `hospital` | `[]` | `true / true` | `Assets/terrain/Ark/hospital.json` |
| `garden_path` | `north_station` | Garden Path | Short walking corridor from the warm-lit courtyard to the clinic's front door | `(3, 1)` | `corridor` | `[]` | `true / true` | `Assets/terrain/Ark/corridor.json` |
| `east_rock` | `north_station` | East Rock | Impassable rock wall outside the logistics area | `(4, -4)` | `high_ground` | `[]` | `true / false` | `Assets/terrain/Ark/high_ground.json` |
| `scrap_bank` | `north_station` | Scrap Bank | Scrap inside a collapsed fence, not a path | `(4, -3)` | `ruins` | `[]` | `true / false` | `Assets/terrain/Ark/ruins.json` |
| `waste` | `north_station` | Waste | Unscored logistics ground east of the clinic | `(4, -2)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Ark/industrial.json` |
| `clinic_utility` | `north_station` | Clinic Utility | Service road connecting the logistics ground and the clinic | `(4, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Ark/road.json` |
| `courtyard_windbreak` | `north_station` | Courtyard Windbreak | Open court outside the garden path | `(4, 0)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Ark/plaza.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `c01` | `store` | `radio` | `road` | Radio Station Road | Medicine store to the radio station to the west | `[]` | `true / true` |
| `c02` | `store` | `loading_lane` | `road` | Medicine Store East Gate Road | Medicine store heading through loading lane to the workshop | `[]` | `true / true` |
| `c03` | `store` | `ridge` | `road` | Ridge Entrance Road | Medicine store joining the northern wind-sheltered branch | `[]` | `true / true` |
| `c04` | `ridge` | `bypass` | `road` | Ridge Road | Entrance to the ridge branch road | `[]` | `true / true` |
| `c05` | `bypass` | `ridge_pass` | `road` | Ridge Pass West Road | Along the branch into the pass | `[]` | `true / true` |
| `c06` | `workshop` | `main_coldroad` | `road` | Main Coldroad West Section | Workshop to the main coldroad | `[]` | `true / true` |
| `c07` | `store` | `quarantine_approach` | `road` | Quarantine North Road | Medicine store heading south onto the quarantine approach | `[]` | `true / true` |
| `c08` | `quarantine` | `ward` | `door` | Ward Door | Medical passage allowed; Yeye's room-leave is bound by personal quarantine and clearance | `[]` | `true / true` |
| `c09` | `ward` | `quarantine_exit` | `door` | Ward East Door | Isolation ward to the quarantine east road; Yeye's room-leave is likewise bound by personal clearance | `[]` | `true / true` |
| `c10` | `relay` | `relay_exit` | `road` | Relay East Road | Downhill descent leaving the relay station | `[]` | `true / true` |
| `c11` | `gate` | `clinic` | `door` | Clinic West Door | Entrance to the interior holding acceptance and waiting areas, not to be confused with a yard position | `[]` | `true / true` |
| `c12` | `relay` | `northern_storetrail` | `road` | Northern Storetrail West Section | Relay station via the northern storetrail to the clinic | `[]` | `true / true` |
| `c13` | `depot` | `clinic_northdoor` | `road` | Depot South Road | Depot to the clinic northdoor front | `[]` | `true / true` |
| `c14` | `clinic_northdoor` | `clinic` | `door` | Clinic North Door | Northdoor front into the clinic interior | `[]` | `true / true` |
| `c15` | `clinic` | `garden_path` | `door` | Clinic Yard Door | Door between the interior and the garden path | `[]` | `true / true` |
| `c16` | `garden_path` | `courtyard_windbreak` | `road` | Courtyard East Walk | Garden path to the courtyard windbreak to the east | `[]` | `true / true` |
| `c17` | `clinic` | `clinic_utility` | `door` | Clinic Service Door | Clinic connected to the clinic utility road to the east | `[]` | `true / true` |
| `c18` | `loading_lane` | `workshop` | `road` | Workshop Road | Loading lane to the workshop | `[]` | `true / true` |
| `c19` | `ridge_pass` | `ridge_descent` | `road` | Ridge Pass East Road | Pass to the ridge descent | `[]` | `true / true` |
| `c20` | `ridge_descent` | `relay` | `road` | Relay North Road | Ridge descent arriving at the relay station | `[]` | `true / true` |
| `c21` | `main_coldroad` | `relay` | `road` | Main Coldroad East Section | Main road arriving at the relay station | `[]` | `true / true` |
| `c22` | `quarantine_approach` | `quarantine` | `road` | Quarantine South Road | Quarantine approach to the checkpoint | `[]` | `true / true` |
| `c23` | `quarantine_exit` | `south_checkpoint` | `road` | Quarantine Post Road | Quarantine east road to the eastbound post road | `[]` | `true / true` |
| `c24` | `south_checkpoint` | `clinic_approach` | `road` | Eastbound Main Road | Post road to the clinic approach | `[]` | `true / true` |
| `c25` | `clinic_approach` | `gate` | `road` | Gate West Road | Clinic approach to the gate | `[]` | `true / true` |
| `c26` | `relay_exit` | `clinic_approach` | `road` | Relay Descent Road | Relay east road to the clinic approach | `[]` | `true / true` |
| `c27` | `northern_storetrail` | `depot` | `road` | Depot West Road | Northern storetrail to the depot | `[]` | `true / true` |
| `c28` | `garden_path` | `courtyard` | `road` | Yard Corridor | Warm-lit courtyard to the corridor at the clinic's front door | `[]` | `true / true` |
| `c29` | `gate` | `courtyard` | `road` | Yard West Entrance | From the gate to the outdoor yard; the clinic interior is not yet entered | `[]` | `true / true` |
| `c30` | `clinic_utility` | `waste` | `road` | Logistics South Road | Clinic utility road to the logistics ground | `[]` | `true / true` |
| `c31` | `clinic_utility` | `courtyard_windbreak` | `road` | East Loop | Service road to the courtyard windbreak to the east | `[]` | `true / true` |
| `c32` | `waste` | `depot` | `road` | Logistics Cross Road | Logistics ground joining the depot | `[]` | `true / true` |
| `c33` | `northern_storetrail` | `northern_turn` | `road` | North Gate Branch West Section | Storetrail fork to the northern turn | `[]` | `true / true` |
| `c34` | `northern_turn` | `clinic_northdoor` | `road` | North Gate Branch East Section | Fork to the clinic northdoor front | `[]` | `true / true` |
| `c35` | `radio` | `snow_court` | `road` | Radio Court Road | Radio station to the lee court below | `[]` | `true / true` |
| `c36` | `snow_court` | `store` | `road` | Store West Court Road | Lee court back to the medicine store | `[]` | `true / true` |
| `c37` | `radio` | `weather_mast` | `road` | Observation Path | Radio station to the weather mast yard | `[]` | `true / true` |
| `c38` | `weather_mast` | `ridge` | `road` | Ridge Observation Road | Observation court joining the ridge entrance | `[]` | `true / true` |
| `c39` | `ridge` | `ridge_watch` | `road` | Watch Shortcut | Ridge entrance to the open watch dead end | `[]` | `true / true` |
| `c40` | `bypass` | `ridge_shelter` | `road` | Shelter Fork | Branch road to the open-air shelter | `[]` | `true / true` |
| `c41` | `loading_lane` | `service_court` | `road` | Workshop South Lane | Loading lane to the service court | `[]` | `true / true` |
| `c42` | `service_court` | `workshop` | `road` | Service Court Workshop Road | Service court to the workshop | `[]` | `true / true` |
| `c43` | `service_court` | `power_yard` | `road` | Power Yard Road | Service court to the wiring-maintenance yard | `[]` | `true / true` |
| `c44` | `power_yard` | `main_coldroad` | `road` | Power Yard North Road | Power yard joining the main coldroad | `[]` | `true / true` |
| `c45` | `loading_lane` | `buffer_court` | `road` | Quarantine Buffer Road | Loading lane south to the buffer court | `[]` | `true / true` |
| `c46` | `buffer_court` | `quarantine` | `road` | Buffer Check Road | Buffer court to the quarantine gate | `[]` | `true / true` |
| `c47` | `buffer_court` | `quarantine_exit` | `road` | Ward Bypass | Outdoor path bypassing the isolation ward without crossing the patient's room | `[]` | `true / true` |
| `c48` | `quarantine_exit` | `south_lane` | `road` | South Lane Entrance | Quarantine east road joining the south lane | `[]` | `true / true` |
| `c49` | `south_lane` | `south_turn` | `road` | Boundary Snow Road | Along the snow wall to the south turn | `[]` | `true / true` |
| `c50` | `south_turn` | `clinic_approach` | `road` | South Turn Rejoin | South lane rejoining the clinic approach | `[]` | `true / true` |
| `c51` | `clinic_approach` | `road_snowedge` | `road` | Road Snowedge North Section | Clinic approach branching off the road snowedge | `[]` | `true / true` |
| `c52` | `road_snowedge` | `courtyard` | `road` | Road Snowedge East Section | From the snowedge into the yard without entering the clinic interior | `[]` | `true / true` |
| `c53` | `depot` | `fuel_depot` | `road` | Fuel Depot Road | Depot to the fuel depot | `[]` | `true / true` |
| `c54` | `fuel_depot` | `northern_storeyard` | `road` | Storeyard Cross Road | Fuel depot to the northern storeyard | `[]` | `true / true` |
| `c55` | `northern_storeyard` | `northern_storetrail` | `road` | Storetrail Yard Branch | Northern storeyard joining the storetrail | `[]` | `true / true` |
| `c56` | `snow_court` | `ruined_lodge` | `door` | Sealed Lodge Door | Lodge door is sealed, cannot be entered | `[]` | `true / false` |
| `c57` | `ridge_descent` | `abandoned_hut` | `door` | Abandoned Hut Door | Abandoned hut entrance is sealed, cannot be entered | `[]` | `true / false` |

```mermaid
flowchart LR
  subgraph north_station ["North Station: continuous snow valley area"]
    snow_west_north{{"West Snow Cliff<br/>snow_west_north<br/>(-4, 0)"}}
    radio{{"Radio Station<br/>radio<br/>(-4, 1)"}}
    snow_court{{"Lee Court<br/>snow_court<br/>(-4, 2)"}}
    ruined_lodge{{"Sealed Lodge<br/>ruined_lodge<br/>(-4, 3)"}}
    south_snowdrift{{"Southwest Snowdrift<br/>south_snowdrift<br/>(-4, 4)"}}
    ice_cliff{{"Ice Cliff<br/>ice_cliff<br/>(-3, -1)"}}
    weather_mast{{"Weather Mast Yard<br/>weather_mast<br/>(-3, 0)"}}
    store{{"Medicine Store<br/>store<br/>(-3, 1)"}}
    quarantine_approach{{"Quarantine Approach<br/>quarantine_approach<br/>(-3, 2)"}}
    quarantine{{"Quarantine Gate<br/>quarantine<br/>(-3, 3)"}}
    boundary_snow{{"South Boundary Snow<br/>boundary_snow<br/>(-3, 4)"}}
    north_ice{{"North Ice Rock<br/>north_ice<br/>(-2, -2)"}}
    ridge_watch{{"Ridge Watch<br/>ridge_watch<br/>(-2, -1)"}}
    ridge{{"Ridge Entrance<br/>ridge<br/>(-2, 0)"}}
    loading_lane{{"Loading Lane<br/>loading_lane<br/>(-2, 1)"}}
    buffer_court{{"Quarantine Buffer Court<br/>buffer_court<br/>(-2, 2)"}}
    ward{{"Isolation Ward<br/>ward<br/>(-2, 3)"}}
    ward_backwall{{"Ward Backwall<br/>ward_backwall<br/>(-2, 4)"}}
    mountain_spine{{"Mountain Spine<br/>mountain_spine<br/>(-1, -3)"}}
    ridge_shelter{{"Ridge Shelter<br/>ridge_shelter<br/>(-1, -2)"}}
    bypass{{"Ridge Bypass<br/>bypass<br/>(-1, -1)"}}
    workshop{{"Workshop<br/>workshop<br/>(-1, 0)"}}
    service_court{{"Service Court<br/>service_court<br/>(-1, 1)"}}
    quarantine_exit{{"Quarantine East Road<br/>quarantine_exit<br/>(-1, 2)"}}
    south_lane{{"South Lane<br/>south_lane<br/>(-1, 3)"}}
    south_bank{{"South Bank<br/>south_bank<br/>(-1, 4)"}}
    north_peak{{"North Peak<br/>north_peak<br/>(0, -4)"}}
    north_drift{{"North Drift<br/>north_drift<br/>(0, -3)"}}
    ridge_pass{{"Ridge Pass<br/>ridge_pass<br/>(0, -2)"}}
    main_coldroad{{"Main Coldroad<br/>main_coldroad<br/>(0, -1)"}}
    power_yard{{"Power Yard<br/>power_yard<br/>(0, 0)"}}
    south_checkpoint{{"Eastbound Post Road<br/>south_checkpoint<br/>(0, 1)"}}
    south_turn{{"South Turn<br/>south_turn<br/>(0, 2)"}}
    frozen_marsh{{"Frozen Marsh<br/>frozen_marsh<br/>(0, 3)"}}
    ice_stream{{"Ice Stream<br/>ice_stream<br/>(0, 4)"}}
    cliff_field{{"Cliff Field<br/>cliff_field<br/>(1, -4)"}}
    abandoned_hut{{"Abandoned Hut<br/>abandoned_hut<br/>(1, -3)"}}
    ridge_descent{{"Ridge Descent<br/>ridge_descent<br/>(1, -2)"}}
    relay{{"Relay Station<br/>relay<br/>(1, -1)"}}
    relay_exit{{"Relay East Road<br/>relay_exit<br/>(1, 0)"}}
    clinic_approach{{"Clinic Approach<br/>clinic_approach<br/>(1, 1)"}}
    road_snowedge{{"Road Snowedge<br/>road_snowedge<br/>(1, 2)"}}
    fence_line{{"Fence Line<br/>fence_line<br/>(1, 3)"}}
    north_rock{{"North Rock<br/>north_rock<br/>(2, -4)"}}
    northern_storeyard{{"Northern Storeyard<br/>northern_storeyard<br/>(2, -3)"}}
    northern_storetrail{{"Northern Storetrail<br/>northern_storetrail<br/>(2, -2)"}}
    northern_turn{{"Northern Turn<br/>northern_turn<br/>(2, -1)"}}
    clinical_hedge{{"Clinical Hedge<br/>clinical_hedge<br/>(2, 0)"}}
    gate{{"Gate<br/>gate<br/>(2, 1)"}}
    courtyard{{"Courtyard<br/>courtyard<br/>(2, 2)"}}
    north_forest{{"North Forest<br/>north_forest<br/>(3, -4)"}}
    fuel_depot{{"Fuel Depot<br/>fuel_depot<br/>(3, -3)"}}
    depot{{"Depot<br/>depot<br/>(3, -2)"}}
    clinic_northdoor{{"Clinic Northdoor<br/>clinic_northdoor<br/>(3, -1)"}}
    clinic{{"Suburban Clinic<br/>clinic<br/>(3, 0)"}}
    garden_path{{"Garden Path<br/>garden_path<br/>(3, 1)"}}
    east_rock{{"East Rock<br/>east_rock<br/>(4, -4)"}}
    scrap_bank{{"Scrap Bank<br/>scrap_bank<br/>(4, -3)"}}
    waste{{"Waste<br/>waste<br/>(4, -2)"}}
    clinic_utility{{"Clinic Utility<br/>clinic_utility<br/>(4, -1)"}}
    courtyard_windbreak{{"Courtyard Windbreak<br/>courtyard_windbreak<br/>(4, 0)"}}
    store ---|road| radio
    store ---|road| loading_lane
    store ---|road| ridge
    ridge ---|road| bypass
    bypass ---|road| ridge_pass
    workshop ---|road| main_coldroad
    store ---|road| quarantine_approach
    quarantine ---|door| ward
    ward ---|door| quarantine_exit
    relay ---|road| relay_exit
    gate ---|door| clinic
    relay ---|road| northern_storetrail
    depot ---|road| clinic_northdoor
    clinic_northdoor ---|door| clinic
    clinic ---|door| garden_path
    garden_path ---|road| courtyard_windbreak
    clinic ---|door| clinic_utility
    loading_lane ---|road| workshop
    ridge_pass ---|road| ridge_descent
    ridge_descent ---|road| relay
    main_coldroad ---|road| relay
    quarantine_approach ---|road| quarantine
    quarantine_exit ---|road| south_checkpoint
    south_checkpoint ---|road| clinic_approach
    clinic_approach ---|road| gate
    relay_exit ---|road| clinic_approach
    northern_storetrail ---|road| depot
    garden_path ---|road| courtyard
    gate ---|road| courtyard
    clinic_utility ---|road| waste
    clinic_utility ---|road| courtyard_windbreak
    waste ---|road| depot
    northern_storetrail ---|road| northern_turn
    northern_turn ---|road| clinic_northdoor
    radio ---|road| snow_court
    snow_court ---|road| store
    radio ---|road| weather_mast
    weather_mast ---|road| ridge
    ridge ---|road| ridge_watch
    bypass ---|road| ridge_shelter
    loading_lane ---|road| service_court
    service_court ---|road| workshop
    service_court ---|road| power_yard
    power_yard ---|road| main_coldroad
    loading_lane ---|road| buffer_court
    buffer_court ---|road| quarantine
    buffer_court ---|road| quarantine_exit
    quarantine_exit ---|road| south_lane
    south_lane ---|road| south_turn
    south_turn ---|road| clinic_approach
    clinic_approach ---|road| road_snowedge
    road_snowedge ---|road| courtyard
    depot ---|road| fuel_depot
    fuel_depot ---|road| northern_storeyard
    northern_storeyard ---|road| northern_storetrail
    snow_court ---|door| ruined_lodge
    ridge_descent ---|door| abandoned_hut
  end
```

## Round 2

First-level block table: no additions this round. Second-level cell table: no additions this round. Connection table: no additions this round. The diagram below shows only the existing cells and real adjacent edges relevant to this round; the full area is defined by the first round, and unplotted cells have not disappeared.

```mermaid
flowchart LR
  subgraph north_station ["North Station: north_station"]
    G_store{{"Medicine Store (existing)<br/>store<br/>(-3, 1)"}}
    G_quarantine_approach{{"Quarantine Approach (existing)<br/>quarantine_approach<br/>(-3, 2)"}}
    G_quarantine{{"Quarantine Gate (existing)<br/>quarantine<br/>(-3, 3)"}}
    G_ridge{{"Ridge Entrance (existing)<br/>ridge<br/>(-2, 0)"}}
    G_loading_lane{{"Loading Lane (existing)<br/>loading_lane<br/>(-2, 1)"}}
    G_ward{{"Isolation Ward (existing)<br/>ward<br/>(-2, 3)"}}
    G_bypass{{"Ridge Bypass (existing)<br/>bypass<br/>(-1, -1)"}}
    G_workshop{{"Workshop (existing)<br/>workshop<br/>(-1, 0)"}}
    G_ridge_pass{{"Ridge Pass (existing)<br/>ridge_pass<br/>(0, -2)"}}
    G_main_coldroad{{"Main Coldroad (existing)<br/>main_coldroad<br/>(0, -1)"}}
    G_ridge_descent{{"Ridge Descent (existing)<br/>ridge_descent<br/>(1, -2)"}}
    G_relay{{"Relay Station (existing)<br/>relay<br/>(1, -1)"}}
  end
  G_store ---|road| G_loading_lane
  G_store ---|road| G_ridge
  G_ridge ---|road| G_bypass
  G_bypass ---|road| G_ridge_pass
  G_workshop ---|road| G_main_coldroad
  G_store ---|road| G_quarantine_approach
  G_quarantine ---|door| G_ward
  G_loading_lane ---|road| G_workshop
  G_ridge_pass ---|road| G_ridge_descent
  G_ridge_descent ---|road| G_relay
  G_main_coldroad ---|road| G_relay
  G_quarantine_approach ---|road| G_quarantine
```

## Round 3

First-level block table: no additions this round. Second-level cell table: no additions this round. Connection table: no additions this round. The diagram below shows only the existing cells and real adjacent edges relevant to this round; the full area is defined by the first round, and unplotted cells have not disappeared.

```mermaid
flowchart LR
  subgraph north_station ["North Station: north_station"]
    G_quarantine{{"Quarantine Gate (existing)<br/>quarantine<br/>(-3, 3)"}}
    G_workshop{{"Workshop (existing)<br/>workshop<br/>(-1, 0)"}}
    G_relay{{"Relay Station (existing)<br/>relay<br/>(1, -1)"}}
  end
```

## Round 4

First-level block table: no additions this round. Second-level cell table: no additions this round. Connection table: no additions this round. The diagram below shows only the existing cells and real adjacent edges relevant to this round; the full area is defined by the first round, and unplotted cells have not disappeared.

```mermaid
flowchart LR
  subgraph north_station ["North Station: north_station"]
    G_quarantine{{"Quarantine Gate (existing)<br/>quarantine<br/>(-3, 3)"}}
    G_buffer_court{{"Quarantine Buffer Court (existing)<br/>buffer_court<br/>(-2, 2)"}}
    G_ward{{"Isolation Ward (existing)<br/>ward<br/>(-2, 3)"}}
    G_quarantine_exit{{"Quarantine East Road (existing)<br/>quarantine_exit<br/>(-1, 2)"}}
    G_south_checkpoint{{"Eastbound Post Road (existing)<br/>south_checkpoint<br/>(0, 1)"}}
    G_relay{{"Relay Station (existing)<br/>relay<br/>(1, -1)"}}
    G_relay_exit{{"Relay East Road (existing)<br/>relay_exit<br/>(1, 0)"}}
    G_clinic_approach{{"Clinic Approach (existing)<br/>clinic_approach<br/>(1, 1)"}}
    G_gate{{"Gate (existing)<br/>gate<br/>(2, 1)"}}
    G_courtyard{{"Courtyard (existing)<br/>courtyard<br/>(2, 2)"}}
    G_clinic{{"Suburban Clinic (existing)<br/>clinic<br/>(3, 0)"}}
    G_garden_path{{"Garden Path (existing)<br/>garden_path<br/>(3, 1)"}}
  end
  G_quarantine ---|door| G_ward
  G_ward ---|door| G_quarantine_exit
  G_relay ---|road| G_relay_exit
  G_gate ---|door| G_clinic
  G_clinic ---|door| G_garden_path
  G_quarantine_exit ---|road| G_south_checkpoint
  G_south_checkpoint ---|road| G_clinic_approach
  G_clinic_approach ---|road| G_gate
  G_relay_exit ---|road| G_clinic_approach
  G_garden_path ---|road| G_courtyard
  G_gate ---|road| G_courtyard
  G_buffer_court ---|road| G_quarantine
  G_buffer_court ---|road| G_quarantine_exit
```

## Round 5

First-level block table: no additions this round. Second-level cell table: no additions this round. Connection table: no additions this round. The diagram below shows only the existing cells and real adjacent edges relevant to this round; the full area is defined by the first round, and unplotted cells have not disappeared.

```mermaid
flowchart LR
  subgraph north_station ["North Station: north_station"]
    G_courtyard{{"Courtyard (existing)<br/>courtyard<br/>(2, 2)"}}
    G_clinic{{"Suburban Clinic (existing)<br/>clinic<br/>(3, 0)"}}
    G_garden_path{{"Garden Path (existing)<br/>garden_path<br/>(3, 1)"}}
    G_waste{{"Waste (existing)<br/>waste<br/>(4, -2)"}}
    G_clinic_utility{{"Clinic Utility (existing)<br/>clinic_utility<br/>(4, -1)"}}
  end
  G_clinic ---|door| G_garden_path
  G_clinic ---|door| G_clinic_utility
  G_garden_path ---|road| G_courtyard
  G_clinic_utility ---|road| G_waste
```
