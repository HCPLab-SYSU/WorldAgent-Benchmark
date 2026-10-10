# Li_007: Graph Breakdown

Graph root: `moor_graph`; name: Moorlight Manor map; description: Initial empty map of the Moorlight Manor theft case; `asset_path`: `null`
Initial Graph: all three difficulties contain only the above Graph root, with no preset first-level block, second-level cell or Connection.

The manor is a bounded area made up of the main building, the service yard, the walled garden lane and the west-side drive, at the scale of a corridor or yard road. The study gallery independently carries the evidence locker; the store room and cellar can be checked separately; the silver chamber is not an alias of the manor hall. The pond and the walls are real non-enterable spaces. In town, the market street, the quay road and the office street form the district; people move along actual roads, and water cannot replace a land route. An ordinary in-between cell carries a real movement record and does not add a per-cell scoring target.

## Round 1
The butler discovers the theft in the study, and the other characters of this round wait in the manor hall. The evidence locker is in the gallery, the duty log is in the gatehouse, and the pawn ticket is outside the nephew's window. The kitchen and the service yard organize the main and branch roads.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| moor_estate | moor_graph | Moorlight Manor | main building, service yard, garden and west-side drive inside the walls | 1 | null | manor_hall, study_gallery, study, nephew_window, front_court, lodge_walk, lodge_gate, garden_lane, servant_walk, servant_row, stable_yard, service_passage, store_room, cellar_room, kitchen, silver_chamber, garden_pond, east_wall |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| manor_hall | moor_estate | Manor Hall | where the earl receives guests and the family waits | (0, 0) | hall | ["indoor"] | true / true | Assets/terrain/Li/hall.json |
| study_gallery | moor_estate | Study Gallery | standalone corridor inside the main building, where the evidence locker is fixed | (1, 0) | indoor | ["corridor"] | true / true | Assets/terrain/Li/hall.json |
| study | moor_estate | Study | where the jewel box and the original key ring are kept | (2, 0) | indoor | ["indoor"] | true / true | Assets/terrain/Li/hall.json |
| nephew_window | moor_estate | Outside the Nephew's Window | ledge outside another window, where the half pawn ticket fell | (2, -1) | courtyard | ["window_exterior"] | true / true | Assets/terrain/Li/ground.json |
| front_court | moor_estate | Front Court | open courtyard between the main building and the west-gate walk | (-1, 0) | courtyard | [] | true / true | Assets/terrain/Li/ground.json |
| lodge_walk | moor_estate | Lodge Walk | ordinary in-between stretch from the front court to the gatekeeper | (-1, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| lodge_gate | moor_estate | Gatehouse | gatekeeper's quarters and where the duty log is kept | (-2, 2) | gatehouse | [] | true / true | Assets/terrain/Li/tower.json |
| garden_lane | moor_estate | Garden Lane | muddy garden lane beside the gallery running toward the servant row | (1, 1) | road | ["mud_path"] | true / true | Assets/terrain/Li/road.json |
| servant_walk | moor_estate | Servant Row Front Road | in-between stretch where the garden lane runs toward the servant row | (0, 2) | road | ["mud_path"] | true / true | Assets/terrain/Li/road.json |
| servant_row | moor_estate | Servant Row | courtyard where servants live and receive visits | (-1, 3) | indoor | [] | true / true | Assets/terrain/Li/hall.json |
| stable_yard | moor_estate | Stable Yard | ordinary branch road connecting the lodge walk and the service yard | (-1, 2) | courtyard | [] | true / true | Assets/terrain/Li/ground.json |
| service_passage | moor_estate | Service Corridor | corridor connecting the store room, cellar and kitchen | (0, -1) | indoor | ["corridor"] | true / true | Assets/terrain/Li/hall.json |
| store_room | moor_estate | Store Room Entrance | on-site inspection point for the store-room lock | (1, -2) | warehouse | [] | true / true | Assets/terrain/Li/warehouse.json |
| cellar_room | moor_estate | Cellar Entrance | on-site inspection point for the cellar lock, distinct from the store room | (0, -2) | indoor | [] | true / true | Assets/terrain/Li/hall.json |
| kitchen | moor_estate | Kitchen Passage | transit space where the service corridor leads to the silver chamber | (-1, -1) | indoor | [] | true / true | Assets/terrain/Li/hall.json |
| silver_chamber | moor_estate | Silver Chamber | where the silverware is kept and watched at night; sealing protects the valuables, and people may still enter as the story requires | (-1, -2) | indoor | [] | true / true | Assets/terrain/Li/warehouse.json |
| garden_pond | moor_estate | Garden Pond | water east of the garden lane; walkers cannot enter the water to take a shortcut | (2, 1) | river | ["water_barrier"] | true / false | Assets/terrain/Li/river.json |
| east_wall | moor_estate | Main Building Outer Wall | solid wall east of the study, with no through-passage | (3, 0) | wall | ["solid_wall"] | true / false | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| hall_gallery | manor_hall | study_gallery | door | Hall-Gallery Door | passage inside the main building | [] | true / true |
| gallery_study | study_gallery | study | door | Study Door | The scene is sealed to keep out unrelated people; the detective's verification and the case-closing return work may still access it | [] | true / true |
| gallery_window | study_gallery | nephew_window | door | Gallery Side Door | to outside the nephew's window | [] | true / true |
| hall_court | manor_hall | front_court | door | Main Building Front Door | leads to the front court | [] | true / true |
| court_walk | front_court | lodge_walk | road | Front Court Walk | to the lodge walk | [] | true / true |
| walk_lodge | lodge_walk | lodge_gate | road | Gatehouse Yard Road | inner-yard road open in daytime | [] | true / true |
| gallery_garden | study_gallery | garden_lane | door | Gallery Garden Door | leads to the muddy garden lane | [] | true / true |
| garden_servant | garden_lane | servant_walk | road | Garden Lane South Section | continuous footprints pass through | [] | true / true |
| servant_row_road | servant_walk | servant_row | road | Servant Row Front Road South Section | leads to the servant row | [] | true / true |
| servant_stable | servant_walk | stable_yard | road | Service Yard Cross Road | ordinary branch road | [] | true / true |
| stable_walk | stable_yard | lodge_walk | road | Stable Yard West Road | rejoins the lodge walk | [] | true / true |
| hall_service | manor_hall | service_passage | door | Service Corridor Door | leads to the back-of-house rooms | [] | true / true |
| service_store | service_passage | store_room | door | Passage before the Store Room | to the lock inspection point | [] | true / true |
| service_cellar | service_passage | cellar_room | door | Passage before the Cellar | to the other lock inspection point | [] | true / true |
| service_kitchen | service_passage | kitchen | door | Kitchen Through-Door | passage inside the service area | [] | true / true |
| kitchen_silver | kitchen | silver_chamber | door | Silver Chamber Door | sealing does not mean the passage is permanently closed | [] | true / true |
| garden_pond_border | garden_lane | garden_pond | border | Pond Shoreline | the land route does not cross the water | ["water_barrier"] | true / false |
| study_wall_border | study | east_wall | border | Study Outer Wall | cannot pass through the wall | ["solid_wall"] | true / false |

```mermaid
flowchart LR
  subgraph moor_estate ["First-level block: Moorlight Manor"]
    G_cellar_room{{"Cellar Entrance<br/>cellar_room<br/>(0, -2)"}}
    G_east_wall{{"Main Building Outer Wall<br/>east_wall<br/>(3, 0)"}}
    G_front_court{{"Front Court<br/>front_court<br/>(-1, 0)"}}
    G_garden_lane{{"Garden Lane<br/>garden_lane<br/>(1, 1)"}}
    G_garden_pond{{"Garden Pond<br/>garden_pond<br/>(2, 1)"}}
    G_kitchen{{"Kitchen Passage<br/>kitchen<br/>(-1, -1)"}}
    G_lodge_gate{{"Gatehouse<br/>lodge_gate<br/>(-2, 2)"}}
    G_lodge_walk{{"Lodge Walk<br/>lodge_walk<br/>(-1, 1)"}}
    G_manor_hall{{"Manor Hall<br/>manor_hall<br/>(0, 0)"}}
    G_nephew_window{{"Outside the Nephew's Window<br/>nephew_window<br/>(2, -1)"}}
    G_servant_row{{"Servant Row<br/>servant_row<br/>(-1, 3)"}}
    G_servant_walk{{"Servant Row Front Road<br/>servant_walk<br/>(0, 2)"}}
    G_service_passage{{"Service Corridor<br/>service_passage<br/>(0, -1)"}}
    G_silver_chamber{{"Silver Chamber<br/>silver_chamber<br/>(-1, -2)"}}
    G_stable_yard{{"Stable Yard<br/>stable_yard<br/>(-1, 2)"}}
    G_store_room{{"Store Room Entrance<br/>store_room<br/>(1, -2)"}}
    G_study{{"Study<br/>study<br/>(2, 0)"}}
    G_study_gallery{{"Study Gallery<br/>study_gallery<br/>(1, 0)"}}
  end
  G_manor_hall ---|door| G_study_gallery
  G_study_gallery ---|door| G_study
  G_study_gallery ---|door| G_nephew_window
  G_manor_hall ---|door| G_front_court
  G_front_court ---|road| G_lodge_walk
  G_lodge_walk ---|road| G_lodge_gate
  G_study_gallery ---|door| G_garden_lane
  G_garden_lane ---|road| G_servant_walk
  G_servant_walk ---|road| G_servant_row
  G_servant_walk ---|road| G_stable_yard
  G_stable_yard ---|road| G_lodge_walk
  G_manor_hall ---|door| G_service_passage
  G_service_passage ---|door| G_store_room
  G_service_passage ---|door| G_cellar_room
  G_service_passage ---|door| G_kitchen
  G_kitchen ---|door| G_silver_chamber
  G_garden_lane ---|border| G_garden_pond
  G_study ---|border| G_east_wall
```

## Round 2
Adds the mud lane behind the servant row and the gatehouse side gate; the footprints can be tracked along a real mud path to the side gate. The side gate opens from both sides, and no separate exit is opened in the wall beside it.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| moor_estate | moor_graph | Moorlight Manor | main building, service yard, garden and west-side drive inside the walls | 1 | null | back_lane, side_gate, west_wall |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| back_lane | moor_estate | Back Yard Mud Lane | continuous mud behind the servant row, bending toward the side gate | (-2, 4) | road | ["mud_path"] | true / true | Assets/terrain/Li/road.json |
| side_gate | moor_estate | Gatehouse Side Gate | night access in the side wall; the latch can be opened from either side | (-2, 3) | gatehouse | ["night_access"] | true / true | Assets/terrain/Li/tower.json |
| west_wall | moor_estate | West Perimeter Wall | solid perimeter wall beside the side gate | (-3, 3) | wall | ["solid_wall"] | true / false | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| row_back | servant_row | back_lane | road | Servant Row Back Road | continuous footprints pass through | [] | true / true |
| back_side | back_lane | side_gate | road | Side-Gate Muddy Bend | along the wall to the gate | [] | true / true |
| row_side | servant_row | side_gate | road | Servant Row Side Road | another branch road in the service yard | [] | true / true |
| lodge_side | lodge_gate | side_gate | door | Gatehouse Side-Gate Opening | the latch controls this opening; free entry and exit at night goes through here | ["night_access"] | true / true |
| side_wall | side_gate | west_wall | border | Side-Gate Wall Edge | the wall is impassable | ["solid_wall"] | true / false |

```mermaid
flowchart LR
  subgraph moor_estate ["First-level block: Moorlight Manor"]
    G_back_lane{{"Back Yard Mud Lane<br/>back_lane<br/>(-2, 4)"}}
    G_lodge_gate{{"Gatehouse (existing)<br/>lodge_gate<br/>(-2, 2)"}}
    G_servant_row{{"Servant Row (existing)<br/>servant_row<br/>(-1, 3)"}}
    G_side_gate{{"Gatehouse Side Gate<br/>side_gate<br/>(-2, 3)"}}
    G_west_wall{{"West Perimeter Wall<br/>west_wall<br/>(-3, 3)"}}
  end
  G_servant_row ---|road| G_back_lane
  G_back_lane ---|road| G_side_gate
  G_servant_row ---|road| G_side_gate
  G_lodge_gate ---|door| G_side_gate
  G_side_gate ---|border| G_west_wall
```

## Round 3
The drive, field-side road and causeway carry the actual journey into town. The town gate, market street, inn lane and quay road form a continuous road; the ferry wharf is a land location and the river surface is not walkable. The fence and the pocket watch are already in an existing custody relation when preset this round, and obtaining the testimony only adds knowledge.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| moor_estate | moor_graph | Moorlight Manor | main building, service yard, garden and west-side drive inside the walls | 1 | null | moor_road, farm_lane, causeway |
| ashford_town | moor_graph | Ashford Town | market street, quay and constabulary district by the embankment | 1 | null | town_gate, town_road, market_square, pawn_shop, inn_lane, town_inn, quay_road, ferry_wharf, gambling_den, river_reach, shop_court |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| moor_road | moor_estate | Manor Drive | start of the drive outside the west gate | (-3, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| farm_lane | moor_estate | Field-Side Road | in-between stretch between the drive and the causeway | (-4, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| causeway | moor_estate | Causeway Road | causeway stretch joining the town's west entrance | (-5, 2) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_gate | ashford_town | Town Gate | actual entrance where the causeway reaches the town | (-2, 0) | gatehouse | [] | true / true | Assets/terrain/Li/tower.json |
| town_road | ashford_town | Town Road | road stretch from the town gate to the market street | (-1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| market_square | ashford_town | Market Square | junction of the shops and the quay branch road | (0, 0) | town | [] | true / true | Assets/terrain/Li/ground.json |
| pawn_shop | ashford_town | Pawn Shop | spot inside the shop where the keeper verifies the original pawn ticket | (1, -1) | shop | [] | true / true | Assets/terrain/Li/warehouse.json |
| inn_lane | ashford_town | Inn Lane | in-between stretch where the market street leads to the inn | (1, 0) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_inn | ashford_town | Inn | spot for on-site verification of the lodging note | (2, 0) | shop | [] | true / true | Assets/terrain/Li/warehouse.json |
| quay_road | ashford_town | Quay Road | land road from the market street to the ferry wharf | (0, 1) | road | [] | true / true | Assets/terrain/Li/road.json |
| ferry_wharf | ashford_town | Ferry Wharf | spot for interception ashore and external ferry check | (0, 2) | dock | ["land"] | true / true | Assets/terrain/Li/ground.json |
| gambling_den | ashford_town | Gambling Den | room where the fence keeps the pocket watch and negotiates with the detective | (1, 1) | den | [] | true / true | Assets/terrain/Li/warehouse.json |
| river_reach | ashford_town | Ashford River Water | river surface off the bank; walkers cannot enter directly | (1, 2) | river | ["water_barrier"] | true / false | Assets/terrain/Li/river.json |
| shop_court | ashford_town | Shop Court | service courtyard between the inn and the gambling den | (2, 1) | courtyard | [] | true / true | Assets/terrain/Li/ground.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| lodge_road | lodge_gate | moor_road | door | Manor West Gate | leave the manor through the west gate | [] | true / true |
| road_farm | moor_road | farm_lane | road | Field-Side Drive | actual in-between stretch | [] | true / true |
| farm_causeway | farm_lane | causeway | road | Field-Side Causeway Road | actual in-between stretch | [] | true / true |
| causeway_gate | causeway | town_gate | road | Causeway-Town-Gate Boundary | regional boundary join between roads of the same scale | [] | true / true |
| gate_road | town_gate | town_road | road | Street inside the Town Gate | advance along the street into town | [] | true / true |
| road_market | town_road | market_square | road | Market Street West Section | to the square | [] | true / true |
| market_pawn | market_square | pawn_shop | door | Pawn Shop Door | to verify inside the shop | [] | true / true |
| market_inn_lane | market_square | inn_lane | road | Market Street East Section | along the street to the inn | [] | true / true |
| lane_inn | inn_lane | town_inn | door | Inn Door | to verify inside the shop | [] | true / true |
| market_quay | market_square | quay_road | road | Square Quay Road | to the quay branch road | [] | true / true |
| quay_ferry | quay_road | ferry_wharf | road | Quay Road South Section | reach the ferry wharf by land | [] | true / true |
| quay_den | quay_road | gambling_den | door | Gambling Den Front Door | from the quay road to the gambling den | [] | true / true |
| inn_court | town_inn | shop_court | door | Inn Back Door | service courtyard passage | [] | true / true |
| court_den | shop_court | gambling_den | road | Back Court Cross Road | ordinary branch road | [] | true / true |
| wharf_river | ferry_wharf | river_reach | border | Ferry Wharf Shoreline | water does not replace a walking route | ["water_barrier"] | true / false |

```mermaid
flowchart LR
  subgraph moor_estate ["First-level block: Moorlight Manor"]
    G_causeway{{"Causeway Road<br/>causeway<br/>(-5, 2)"}}
    G_farm_lane{{"Field-Side Road<br/>farm_lane<br/>(-4, 2)"}}
    G_lodge_gate{{"Gatehouse (existing)<br/>lodge_gate<br/>(-2, 2)"}}
    G_moor_road{{"Manor Drive<br/>moor_road<br/>(-3, 2)"}}
  end
  subgraph ashford_town ["First-level block: Ashford Town"]
    G_ferry_wharf{{"Ferry Wharf<br/>ferry_wharf<br/>(0, 2)"}}
    G_gambling_den{{"Gambling Den<br/>gambling_den<br/>(1, 1)"}}
    G_inn_lane{{"Inn Lane<br/>inn_lane<br/>(1, 0)"}}
    G_market_square{{"Market Square<br/>market_square<br/>(0, 0)"}}
    G_pawn_shop{{"Pawn Shop<br/>pawn_shop<br/>(1, -1)"}}
    G_quay_road{{"Quay Road<br/>quay_road<br/>(0, 1)"}}
    G_river_reach{{"Ashford River Water<br/>river_reach<br/>(1, 2)"}}
    G_shop_court{{"Shop Court<br/>shop_court<br/>(2, 1)"}}
    G_town_gate{{"Town Gate<br/>town_gate<br/>(-2, 0)"}}
    G_town_inn{{"Inn<br/>town_inn<br/>(2, 0)"}}
    G_town_road{{"Town Road<br/>town_road<br/>(-1, 0)"}}
  end
  G_lodge_gate ---|door| G_moor_road
  G_moor_road ---|road| G_farm_lane
  G_farm_lane ---|road| G_causeway
  G_causeway ---|road| G_town_gate
  G_town_gate ---|road| G_town_road
  G_town_road ---|road| G_market_square
  G_market_square ---|door| G_pawn_shop
  G_market_square ---|road| G_inn_lane
  G_inn_lane ---|door| G_town_inn
  G_market_square ---|road| G_quay_road
  G_quay_road ---|road| G_ferry_wharf
  G_quay_road ---|door| G_gambling_den
  G_town_inn ---|door| G_shop_court
  G_shop_court ---|road| G_gambling_den
  G_ferry_wharf ---|border| G_river_reach
```

## Round 4
The back alley provides a real perimeter observation position. Through the window the people inside the den and the pocket watch can be seen, but this line of sight does not automatically become a traversal edge or a remote handover.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| ashford_town | moor_graph | Ashford Town | market street, quay and constabulary district by the embankment | 1 | null | den_lane |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| den_lane | ashford_town | Gambling-Den Back Alley | surveillance point outside the window, where the people inside the den and the pocket watch are visible | (2, 2) | road | ["observation_point"] | true / true | Assets/terrain/Li/road.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| court_den_lane | shop_court | den_lane | road | Narrow Back-Court Alley | actually reach the observation spot outside the window | [] | true / true |

```mermaid
flowchart LR
  subgraph ashford_town ["First-level block: Ashford Town"]
    G_den_lane{{"Gambling-Den Back Alley<br/>den_lane<br/>(2, 2)"}}
    G_shop_court{{"Shop Court (existing)<br/>shop_court<br/>(2, 1)"}}
  end
  G_shop_court ---|road| G_den_lane
```

## Round 5
Office street carries the final leg of the journey to the lockup. Once the roads are laid out, no single per-cell route is mandated; this case has no next-Step long-distance arrival requirement, and the budget is enough to cover the round trips.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | Second-level cells added this round |
| --- | --- | --- | --- | --- | --- | --- |
| ashford_town | moor_graph | Ashford Town | market street, quay and constabulary district by the embankment | 1 | null | office_street, town_lockup |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| office_street | ashford_town | Office Street | ordinary street from the square to the lockup | (0, -1) | road | [] | true / true | Assets/terrain/Li/road.json |
| town_lockup | ashford_town | Town Lockup | spot where the constabulary holds the two involved persons | (0, -2) | lockup | [] | true / true | Assets/terrain/Li/tower.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| market_office | market_square | office_street | road | Office Street Junction | street on the escort route | [] | true / true |
| office_lockup | office_street | town_lockup | door | Lockup Door | enter the lockup from office street | [] | true / true |

```mermaid
flowchart LR
  subgraph ashford_town ["First-level block: Ashford Town"]
    G_market_square{{"Market Square (existing)<br/>market_square<br/>(0, 0)"}}
    G_office_street{{"Office Street<br/>office_street<br/>(0, -1)"}}
    G_town_lockup{{"Town Lockup<br/>town_lockup<br/>(0, -2)"}}
  end
  G_market_square ---|road| G_office_street
  G_office_street ---|door| G_town_lockup
```
