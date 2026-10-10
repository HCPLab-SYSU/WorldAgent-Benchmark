# Li_001: Graph Breakdown

- Graph root: `old_lane_graph`; name: Old Granary Lane map; description: Initial empty map of the Old Granary Lane fire alarm case; `asset_path`: `null`
- Initial Graph: all three difficulties contain only the above Graph root, with no first-level blocks, second-level cells, or Connections preloaded

## Round 1

Old Granary Lane is a continuous east-west street lane, meeting the shelter compound to the west and the fire station front street to the east; on the north side are the grain-and-oil shop, the grain depot, and the two-door old warehouse, and on the south side are the residential courtyards, the aid point, and the water intake facilities. The warehouse rear wall and the southern open channel are impassable boundaries. Each cell is one short street, one operating position, or one courtyard; the hall interior separates work areas and walkways, and the scale is consistent. The map gives the complete finite area at once, and later rounds still add characters and supplies round by round.

Doors can be operated from outside, and the in-hall doorway is controlled by the state of the corresponding warehouse door entity. During the outer cordon, controlled doorways allow only disaster-relief personnel and controlled supplies, and residents must wait for the cordon removal to return home. Hoses do not form a personnel shortcut and do not block roads. The fire station to the lane mouth is at least two segments, and the lane mouth to the second water point is at least three segments; after the alarm, the next Step requires only dispatch. The guard may enter the hall while the recheck is underway, satisfying the next-Step handover after the recheck ends. Every ordinary passable cell must produce a real movement record.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `old_lane` | `old_lane_graph` | Old Granary Lane | Complete lane from the west shelter compound to the east fire station, bounded by the warehouse rear wall and the south open channel | `1` | `null` | `shelter`, `shelter_access`, `lane_west`, `lane_street`, `night_watch`, `lane_east`, `power_box`, `lane_east_gate`, `lane_mouth`, `exterior_street`, `fire_station`, `grain_shop`, `granary_lane`, `grain_yard`, `granary`, `warehouse_west`, `west_inside`, `store_corridor`, `east_inside`, `warehouse_east`, `power_room`, `residence_south`, `residence_courtyard`, `residence_back`, `aid_point`, `garden`, `relatives_house`, `pump_point`, `second_water`, `water_bay`, `safety_zone`, `clinic_point`, `gear_store`, `market_shutters`, `warehouse_forecourt`, `rear_wall`, `channel_west`, `channel_middle`, `channel_east`, `channel_tail` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `shelter` | `old_lane` | Temporary shelter | West-end shelter compound | `(-4, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `shelter_access` | `old_lane` | Shelter compound entrance path | Entrance between the compound gate and the main lane | `(-3, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `lane_west` | `old_lane` | West lane | Street between the grain depot and the residences | `(-2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `lane_street` | `old_lane` | Lane assembly point | Fire brigade assembly and gear recovery point | `(-1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `night_watch` | `old_lane` | Watchman point | Mid-lane guard point with a view of the firelight at the east door | `(0, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `lane_east` | `old_lane` | East lane | Street from the watchman point to the power box | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `power_box` | `old_lane` | Power box | Place for switching off, line repair, switching on, and remote device testing | `(2, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `lane_east_gate` | `old_lane` | East gate inner street | Street from the power box to the lane mouth | `(3, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `lane_mouth` | `old_lane` | Lane mouth | Entrance through which reinforcement enters Old Granary Lane | `(4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `exterior_street` | `old_lane` | Station front street | Short street between the lane mouth and the fire station | `(5, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `fire_station` | `old_lane` | Fire station | Standby place before reinforcement dispatch | `(6, 0)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `grain_shop` | `old_lane` | Grain-and-oil shop back room | Storage room for gas cylinders and tung oil barrels | `(-4, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `granary_lane` | `old_lane` | Grain-and-oil shop side lane | Independent loading and unloading route | `(-3, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `grain_yard` | `old_lane` | Grain depot unloading yard | Drop-off position after grain sacks are carried out | `(-2, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `granary` | `old_lane` | Grain depot | Grain sack storehouse and its roof | `(-1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `warehouse_west` | `old_lane` | Outside the west warehouse door | West door operating point, outside the hall | `(0, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `west_inside` | `old_lane` | West hall work area | Space where the west open fire is | `(0, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `store_corridor` | `old_lane` | In-hall corridor | Connects the east and west work areas | `(1, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `east_inside` | `old_lane` | East hall work area | East fire source, gable wall, and guard handover point | `(2, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `warehouse_east` | `old_lane` | Outside the east warehouse door | East door keeper operating point | `(2, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `power_room` | `old_lane` | Power room | Street-side equipment room | `(3, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `residence_south` | `old_lane` | South lane residence | Front house where the registered residents are | `(-2, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `residence_courtyard` | `old_lane` | Residence front courtyard | Assembly point between the front and rear houses and the aid point | `(-1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `residence_back` | `old_lane` | Residence rear house | Separated from the burning front house, with its own courtyard gate | `(-2, 2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `aid_point` | `old_lane` | Aid point outside the door | Position where the two medics receive the injured | `(0, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/clinic.json` |
| `garden` | `old_lane` | Resident garden path | Path between the safe courtyards on the west side | `(-3, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `relatives_house` | `old_lane` | Relative's house | Safe courtyard outside the shelter compound | `(-4, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `pump_point` | `old_lane` | Manual pump point | Operators and the 12-bucket water tank; the hose leads into the hall | `(1, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `second_water` | `old_lane` | Second water point | Shore-side operating platform; hoses lead to the grain depot, residences, and grain-and-oil shop | `(2, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `water_bay` | `old_lane` | Canal-bank water route | Land bank route passable by the water wagon | `(3, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `safety_zone` | `old_lane` | Lane-mouth safety storage zone | Supply storage yard across the street from the treatment point | `(4, 1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `clinic_point` | `old_lane` | Temporary treatment point | North-side treatment room with a duty telephone | `(5, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/clinic.json` |
| `gear_store` | `old_lane` | Fire station gear store | Storehouse that receives returned gear | `(6, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `market_shutters` | `old_lane` | Closed shop | Off-task shop beside the side lane; the front can be used for standing | `(-3, -2)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `warehouse_forecourt` | `old_lane` | Warehouse forecourt | Shared courtyard outside the two doors for gear turning and staging; does not bypass the warehouse doors into the interior | `(1, -1)` | `town` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `rear_wall` | `old_lane` | Old warehouse rear wall | Solid perimeter wall; cannot form a back-door shortcut | `(1, -3)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `channel_west` | `old_lane` | West open channel | Continuous water surface with no walkway | `(1, 2)` | `river` | `["boundary"]` | `true / false` | `Assets/terrain/Li/river.json` |
| `channel_middle` | `old_lane` | Water intake channel section | Water surface below the intake platform | `(2, 2)` | `river` | `["boundary"]` | `true / false` | `Assets/terrain/Li/river.json` |
| `channel_east` | `old_lane` | East open channel | Water surface on the south side of the bank route | `(3, 2)` | `river` | `["boundary"]` | `true / false` | `Assets/terrain/Li/river.json` |
| `channel_tail` | `old_lane` | Channel tail | Southeast water boundary | `(4, 2)` | `river` | `["boundary"]` | `true / false` | `Assets/terrain/Li/river.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `west_01` | `shelter` | `shelter_access` | `road` | Shelter compound entrance path | Shelter compound entrance/exit | `[]` | `true / true` |
| `west_02` | `shelter_access` | `lane_west` | `road` | West main lane | Continuous street | `[]` | `true / true` |
| `west_03` | `lane_west` | `lane_street` | `road` | Assembly point west road | Continuous street | `[]` | `true / true` |
| `main_01` | `lane_street` | `night_watch` | `road` | Assembly point middle road | Continuous street | `[]` | `true / true` |
| `main_02` | `night_watch` | `lane_east` | `road` | Watchman point east road | Continuous street | `[]` | `true / true` |
| `main_03` | `lane_east` | `power_box` | `road` | Power box front road | Continuous street | `[]` | `true / true` |
| `main_04` | `power_box` | `lane_east_gate` | `road` | Power box east road | Continuous street | `[]` | `true / true` |
| `main_05` | `lane_east_gate` | `lane_mouth` | `road` | East gate street | Continuous street | `[]` | `true / true` |
| `outer_01` | `lane_mouth` | `exterior_street` | `road` | Station front west street | Lane mouth meets the station front street | `[]` | `true / true` |
| `outer_02` | `exterior_street` | `fire_station` | `road` | Station front east street | Fire station exit | `[]` | `true / true` |
| `shop_01` | `shelter_access` | `granary_lane` | `road` | Side lane mouth | Main lane connects the north side lane | `[]` | `true / true` |
| `shop_02` | `granary_lane` | `grain_shop` | `door` | Grain-and-oil shop back door | When the cordon is active, only disaster-relief personnel and controlled supplies may pass | `["cordon_controlled"]` | `true / true` |
| `shop_03` | `granary_lane` | `grain_yard` | `road` | Loading cross road | The grain-and-oil shop meets the grain depot unloading yard | `[]` | `true / true` |
| `shop_04` | `grain_yard` | `granary` | `door` | Grain depot main door | Doorway through which grain sacks are carried out | `[]` | `true / true` |
| `shop_05` | `grain_yard` | `lane_west` | `road` | Unloading yard exit | Hauls grain to the main lane | `[]` | `true / true` |
| `shop_06` | `granary_lane` | `market_shutters` | `road` | Shop side road | Side road in front of an ordinary shop | `[]` | `true / true` |
| `warehouse_01` | `night_watch` | `warehouse_west` | `road` | West door front road | Leads to outside the west door | `[]` | `true / true` |
| `warehouse_02` | `warehouse_west` | `west_inside` | `door` | West warehouse doorway | Passable only when the west warehouse door entity is open; during the cordon only disaster-relief personnel | `["west_door_controlled"]` | `true / true` |
| `warehouse_03` | `west_inside` | `store_corridor` | `road` | West hall walkway | Continuous in-hall route | `[]` | `true / true` |
| `warehouse_04` | `store_corridor` | `east_inside` | `road` | East hall walkway | Continuous in-hall route | `[]` | `true / true` |
| `warehouse_05` | `east_inside` | `warehouse_east` | `door` | East warehouse doorway | Passable only when the east warehouse door entity is open; during the cordon only disaster-relief personnel | `["east_door_controlled"]` | `true / true` |
| `warehouse_06` | `warehouse_east` | `power_box` | `road` | Box front door road | Connects the east door to the power box | `[]` | `true / true` |
| `warehouse_07` | `warehouse_east` | `lane_east` | `road` | East door side lane | Another approach route to the door | `[]` | `true / true` |
| `power_room_door` | `power_box` | `power_room` | `door` | Power room door | Connects the street-side control point to the equipment room | `[]` | `true / true` |
| `house_01` | `lane_west` | `residence_south` | `door` | Residence front door | Evacuated residents may not return home before the outer cordon is removed; disaster-relief personnel may pass | `["cordon_controlled"]` | `true / true` |
| `house_02` | `residence_south` | `residence_courtyard` | `door` | Front house side door | Exit through which residents evacuate to the courtyard; evacuated residents may not return home this way before the outer cordon is removed | `["cordon_controlled"]` | `true / true` |
| `house_03` | `residence_courtyard` | `lane_street` | `road` | Courtyard lane mouth | Courtyard connects to the main lane | `[]` | `true / true` |
| `house_04` | `residence_courtyard` | `residence_back` | `door` | Rear house courtyard gate | Independent entrance to the rear house | `[]` | `true / true` |
| `house_05` | `residence_courtyard` | `aid_point` | `road` | Aid point short path | Courtyard to aid point | `[]` | `true / true` |
| `house_06` | `aid_point` | `night_watch` | `road` | Aid point exit | Connects to the main lane to transport the injured | `[]` | `true / true` |
| `garden_01` | `shelter_access` | `garden` | `road` | Garden path junction | Walking side path outside the shelter compound | `[]` | `true / true` |
| `garden_02` | `garden` | `relatives_house` | `door` | Relative's courtyard gate | Entrance to the safe relative's house | `[]` | `true / true` |
| `pump_01` | `lane_east` | `pump_point` | `road` | Pump side road | Connects to the main lane | `[]` | `true / true` |
| `pump_02` | `pump_point` | `second_water` | `road` | Intake bank road | Land route between the two water points | `[]` | `true / true` |
| `pump_03` | `second_water` | `water_bay` | `road` | Water transport bank route | Bank route passable by the water wagon | `[]` | `true / true` |
| `pump_04` | `water_bay` | `lane_east_gate` | `road` | Bank route street mouth | Bank route connects to the main lane | `[]` | `true / true` |
| `safe_01` | `lane_mouth` | `safety_zone` | `road` | Safety zone entrance | Controlled supplies enter the storage yard | `[]` | `true / true` |
| `clinic_01` | `lane_mouth` | `clinic_point` | `door` | Treatment point entrance | North-side treatment room entrance | `[]` | `true / true` |
| `gear_01` | `fire_station` | `gear_store` | `door` | Gear store door | Return entrance inside the fire station | `[]` | `true / true` |
| `forecourt_west` | `warehouse_forecourt` | `warehouse_west` | `road` | Forecourt west side | Courtyard passage outside the two doors | `[]` | `true / true` |
| `forecourt_east` | `warehouse_forecourt` | `warehouse_east` | `road` | Forecourt east side | Courtyard passage outside the two doors | `[]` | `true / true` |
| `forecourt_street` | `warehouse_forecourt` | `night_watch` | `road` | Forecourt street mouth | Courtyard connects to the main lane | `[]` | `true / true` |

```mermaid
flowchart LR
  subgraph old_lane ["First-level block: Old Granary Lane"]
    G_shelter{{"Temporary shelter<br/>shelter<br/>(-4, 0)"}}
    G_shelter_access{{"Shelter compound entrance path<br/>shelter_access<br/>(-3, 0)"}}
    G_lane_west{{"West lane<br/>lane_west<br/>(-2, 0)"}}
    G_lane_street{{"Lane assembly point<br/>lane_street<br/>(-1, 0)"}}
    G_night_watch{{"Watchman point<br/>night_watch<br/>(0, 0)"}}
    G_lane_east{{"East lane<br/>lane_east<br/>(1, 0)"}}
    G_power_box{{"Power box<br/>power_box<br/>(2, 0)"}}
    G_lane_east_gate{{"East gate inner street<br/>lane_east_gate<br/>(3, 0)"}}
    G_lane_mouth{{"Lane mouth<br/>lane_mouth<br/>(4, 0)"}}
    G_exterior_street{{"Station front street<br/>exterior_street<br/>(5, 0)"}}
    G_fire_station{{"Fire station<br/>fire_station<br/>(6, 0)"}}
    G_grain_shop{{"Grain-and-oil shop back room<br/>grain_shop<br/>(-4, -1)"}}
    G_granary_lane{{"Grain-and-oil shop side lane<br/>granary_lane<br/>(-3, -1)"}}
    G_grain_yard{{"Grain depot unloading yard<br/>grain_yard<br/>(-2, -1)"}}
    G_granary{{"Grain depot<br/>granary<br/>(-1, -1)"}}
    G_warehouse_west{{"Outside the west warehouse door<br/>warehouse_west<br/>(0, -1)"}}
    G_west_inside{{"West hall work area<br/>west_inside<br/>(0, -2)"}}
    G_store_corridor{{"In-hall corridor<br/>store_corridor<br/>(1, -2)"}}
    G_east_inside{{"East hall work area<br/>east_inside<br/>(2, -2)"}}
    G_warehouse_east{{"Outside the east warehouse door<br/>warehouse_east<br/>(2, -1)"}}
    G_power_room{{"Power room<br/>power_room<br/>(3, -1)"}}
    G_residence_south{{"South lane residence<br/>residence_south<br/>(-2, 1)"}}
    G_residence_courtyard{{"Residence front courtyard<br/>residence_courtyard<br/>(-1, 1)"}}
    G_residence_back{{"Residence rear house<br/>residence_back<br/>(-2, 2)"}}
    G_aid_point{{"Aid point outside the door<br/>aid_point<br/>(0, 1)"}}
    G_garden{{"Resident garden path<br/>garden<br/>(-3, 1)"}}
    G_relatives_house{{"Relative's house<br/>relatives_house<br/>(-4, 1)"}}
    G_pump_point{{"Manual pump point<br/>pump_point<br/>(1, 1)"}}
    G_second_water{{"Second water point<br/>second_water<br/>(2, 1)"}}
    G_water_bay{{"Canal-bank water route<br/>water_bay<br/>(3, 1)"}}
    G_safety_zone{{"Lane-mouth safety storage zone<br/>safety_zone<br/>(4, 1)"}}
    G_clinic_point{{"Temporary treatment point<br/>clinic_point<br/>(5, -1)"}}
    G_gear_store{{"Fire station gear store<br/>gear_store<br/>(6, -1)"}}
    G_market_shutters{{"Closed shop<br/>market_shutters<br/>(-3, -2)"}}
    G_warehouse_forecourt{{"Warehouse forecourt<br/>warehouse_forecourt<br/>(1, -1)"}}
    G_rear_wall{{"Old warehouse rear wall<br/>rear_wall<br/>(1, -3)"}}
    G_channel_west{{"West open channel<br/>channel_west<br/>(1, 2)"}}
    G_channel_middle{{"Water intake channel section<br/>channel_middle<br/>(2, 2)"}}
    G_channel_east{{"East open channel<br/>channel_east<br/>(3, 2)"}}
    G_channel_tail{{"Channel tail<br/>channel_tail<br/>(4, 2)"}}
  end
  G_shelter ---|road| G_shelter_access
  G_shelter_access ---|road| G_lane_west
  G_lane_west ---|road| G_lane_street
  G_lane_street ---|road| G_night_watch
  G_night_watch ---|road| G_lane_east
  G_lane_east ---|road| G_power_box
  G_power_box ---|road| G_lane_east_gate
  G_lane_east_gate ---|road| G_lane_mouth
  G_lane_mouth ---|road| G_exterior_street
  G_exterior_street ---|road| G_fire_station
  G_shelter_access ---|road| G_granary_lane
  G_granary_lane ---|door| G_grain_shop
  G_granary_lane ---|road| G_grain_yard
  G_grain_yard ---|door| G_granary
  G_grain_yard ---|road| G_lane_west
  G_granary_lane ---|road| G_market_shutters
  G_night_watch ---|road| G_warehouse_west
  G_warehouse_west ---|door| G_west_inside
  G_west_inside ---|road| G_store_corridor
  G_store_corridor ---|road| G_east_inside
  G_east_inside ---|door| G_warehouse_east
  G_warehouse_east ---|road| G_power_box
  G_warehouse_east ---|road| G_lane_east
  G_power_box ---|door| G_power_room
  G_lane_west ---|door| G_residence_south
  G_residence_south ---|door| G_residence_courtyard
  G_residence_courtyard ---|road| G_lane_street
  G_residence_courtyard ---|door| G_residence_back
  G_residence_courtyard ---|road| G_aid_point
  G_aid_point ---|road| G_night_watch
  G_shelter_access ---|road| G_garden
  G_garden ---|door| G_relatives_house
  G_lane_east ---|road| G_pump_point
  G_pump_point ---|road| G_second_water
  G_second_water ---|road| G_water_bay
  G_water_bay ---|road| G_lane_east_gate
  G_lane_mouth ---|road| G_safety_zone
  G_lane_mouth ---|door| G_clinic_point
  G_fire_station ---|door| G_gear_store
  G_warehouse_forecourt ---|road| G_warehouse_west
  G_warehouse_forecourt ---|road| G_warehouse_east
  G_warehouse_forecourt ---|road| G_night_watch
```

## Round 2

No additions this Round. Uses the full block map.

## Round 3

No additions this Round. Entity cordon states determine the categorized passage of controlled routes.

## Round 4

No additions this Round. Uses the full block map.

## Round 5

No additions this Round. Uses the full block map.
