# Li_004: Graph Breakdown

- Graph root: `grey_river_graph`; name: Grey River Ford Map; description: the complete, bounded north bank camp area, sole fordable shallows, south bank camp area, and ford fort of the Grey River; `asset_path`: `null`
- Initial Graph: all three difficulties preload only the same Graph root; the whole terrain of roads, channels, camp areas, inside and outside the town, and obstacles is given all at once in Round 1, and later changes occur only in Item states, without adding shortcuts for tasks.

## Round 1

The river separates the north and south camp areas, and only the shallows network allows crossing. The north and south combat routes each have their own river boom; central landing is also jointly constrained by the two booms. The ford fort can be entered only through the south and north gates; the inner streets connect the granary, the parley ground, and the granary rear yard, and the outside market and cemetery have no through-wall route into the granary. Adjacent cells without a listed Connection are not automatically connected, and boundary deep water, walls, and cliffs cannot be entered.

Rafts and boats can be carried by logistics on land; a military forced crossing requires the force to first board them in the same cell, then move the raft or boat, and unload troops in the same cell on landing. Ordinary personnel and stretcher teams may ford along the shallows, but the army is bound before the battle by the no-crossing probe. Each direct mover crosses at most one open adjacent edge per Step; descendants of a holder moving with their carrier are not charged separately. The outside-gate position is the only outer on-site work position for attacking the corresponding gate, and the boom cell is the on-site work position for laying, breaking, or demolishing that line's boom.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `grey_ford` | `grey_river_graph` | Grey River Banks and Ford Fort | Limited two-bank camp areas, shallows, town defenses, storage, logistics, and market | `1` | `null` | `north_bank`, `north_lane`, `north_road`, `north_shore`, `north_launch`, `north_shallow`, `river_islet`, `north_boom`, `north_landing`, `north_gate_outer`, `north_gate`, `north_inner`, `watchtower`, `market_street`, `granary`, `co_manage_office`, `parley_tent`, `warehouse_yard`, `relief_granary`, `guard_barracks`, `south_inner`, `south_gate`, `south_gate_outer`, `south_landing`, `south_boom`, `south_shallow`, `south_launch`, `south_shore`, `south_road`, `south_lane`, `south_bank`, `ford_crossing`, `central_shallow`, `ferry_dock`, `dock_plank`, `riverside_market`, `burial_path`, `cemetery`, `north_granary`, `north_timber`, `north_med_tent`, `south_granary`, `south_timber`, `south_med_tent`, `upstream_outer`, `upstream_reach`, `upstream_lane`, `north_woodlot`, `south_pasture`, `fort_wall`, `fort_backwall`, `deep_river_west`, `deep_river_mid`, `deep_river_far`, `north_cliff`, `east_wall` |

| Second-level cell ID | Owning first-level block | Name | Description | Axial coordinates `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `north_bank` | `grey_ford` | North Bank Wolf Camp | North bank camp area, start and end point of the main force and the envoy | `(-4, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_lane` | `grey_ford` | North Camp Lane | Continuous camp lane from the camp gate to the riverside road | `(-3, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_road` | `grey_ford` | North Bank Beacon Post | Independent beacon pile position, separated from the granary | `(-2, -2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_shore` | `grey_ford` | North Bank Riverside Road | The north camp lane leads to the launch bank | `(-2, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_launch` | `grey_ford` | North Line Launch Bank | Rafts can load troops ashore, not yet launched | `(-1, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_shallow` | `grey_ford` | North Line Shallow Reach | Only this ford's shallow-water network can be forded or rowed | `(-1, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `river_islet` | `grey_ford` | Mid-River Islet | Islet for the envoys' alliance, connected to the north shallow water | `(0, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_boom` | `grey_ford` | North Line Boom Work Post | Shallow water in front of the boom and its installation position; a sealed boom constrains the next stretch of navigation | `(0, 0)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `north_landing` | `grey_ford` | North Line East Landing | After the raft or boat arrives, unloads troops in the same cell | `(1, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_gate_outer` | `grey_ford` | North Gate Outside Position | Attack the north gate and own-side wounded aid position | `(2, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_gate` | `grey_ford` | North Gate Passage | The defender may pass; the attacker must actually breach the gate to enter the town | `(3, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `north_inner` | `grey_ford` | North Gate Inner Lane | A lane entering the town market street from the north gate | `(4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `watchtower` | `grey_ford` | Watchtower Hall | Scout reporting and watch observation post | `(5, 0)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `market_street` | `grey_ford` | Town Market Street | North and south inner lanes meet; street fighting occurs | `(4, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `granary` | `grey_ford` | Original Granary Yard | Original granary, weapon-handover and grain-verification site, not equal to the north bank camp granary | `(5, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `co_manage_office` | `grey_ford` | Joint-Administration Office Candidate Site | Survey first, open the office later; the road always exists | `(6, 0)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `parley_tent` | `grey_ford` | Parley Tent Ground | Open ground beside the granary; usable only after the tent is actually pitched | `(6, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `warehouse_yard` | `grey_ford` | Granary Rear Yard Road | Continuous yard road from the original granary to the reserve granary and the guard barracks | `(5, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `relief_granary` | `grey_ford` | Reserve Granary | Granary that independently receives 60 shi of reserve grain | `(6, 2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `guard_barracks` | `grey_ford` | Guard Barracks | Assembly place for the two joint-administration ford guard rotations and settlement place for the surrendered soldiers | `(5, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_inner` | `grey_ford` | South Gate Inner Lane | Inner road from the south gate to the town market street | `(4, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_gate` | `grey_ford` | South Gate Passage | The defender may pass; the attacker must actually breach the gate to enter the town | `(3, 2)` | `tower` | `[]` | `true / true` | `Assets/terrain/Li/tower.json` |
| `south_gate_outer` | `grey_ford` | South Gate Outside Position | Attack the south gate and own-side wounded aid position | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_landing` | `grey_ford` | South Line East Landing | South line boat mooring and troop unloading | `(1, 2)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_boom` | `grey_ford` | South Line Boom Work Post | Another channel blockade independent of the north boom | `(0, 2)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `south_shallow` | `grey_ford` | South Line Shallow Reach | Connects the south bank launch position with the sole north-south ford crossing | `(-1, 2)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `south_launch` | `grey_ford` | South Line Launch Bank | Ashore mustering and troop-loading position for Kite boats | `(-1, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_shore` | `grey_ford` | South Bank Riverside Road | Continuous bank road from the launch bank to the south camp | `(-2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_road` | `grey_ford` | South Bank Beacon Post | Independent response beacon, far from its own camp granary | `(-2, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_lane` | `grey_ford` | South Camp Lane | Camp lane between the south camp and the riverside road | `(-3, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `south_bank` | `grey_ford` | South Bank Kite Camp | Start and end point of the Kite main force and envoy | `(-4, 4)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ford_crossing` | `grey_ford` | Sole North-South Ford Crossing | The north and south shallow reaches connect; other river sections are deep and rapid and cannot be crossed | `(-1, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `central_shallow` | `grey_ford` | Central Shallow Confluence | Connects both lines' pre-boom reaches and does not form a bank route around a sealed boom | `(0, 1)` | `river` | `[]` | `true / true` | `Assets/terrain/Li/river.json` |
| `ferry_dock` | `grey_ford` | Ford Landing Head | East-side ford management and mooring position; central landing requires both booms to be passable | `(1, 1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `dock_plank` | `grey_ford` | Dock Plank Bridge | Plank bridge connecting the south landing to the riverside market; repairs do not create another cell | `(0, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `riverside_market` | `grey_ford` | Riverside Market | Site of the independent market trade facility | `(1, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `burial_path` | `grey_ford` | Outer Burial Path | Leads to the cemetery from outside the south gate or the market | `(2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `cemetery` | `grey_ford` | Outside Cemetery | Actual burial location for bodies, outside the town wall | `(3, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_granary` | `grey_ford` | North Bank Camp Granary and Grain Guard Post | Wolf's 120 shi of real grain and the rotating guard position, where the final night raid occurs | `(-5, -2)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `north_timber` | `grey_ford` | North Bank Timber Yard | Actual recovery and stacking place for the north boom's remnant timber | `(-4, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `north_med_tent` | `grey_ford` | North Bank Rear Medical Tent | Wolf wounded unloading and handover position | `(-4, -3)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `south_granary` | `grey_ford` | South Bank Camp Granary | Independent storage place for Kite's 120 shi of real grain | `(-5, 4)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `south_timber` | `grey_ford` | South Bank Timber Yard | Independent recovery place for the south boom's remnant timber | `(-4, 3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_med_tent` | `grey_ford` | South Bank Rear Medical Tent | Kite wounded unloading and handover position | `(-4, 5)` | `hall` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `upstream_outer` | `grey_ford` | Upstream Bank Road Outer Edge | Entrance to the limited area, initial position of the upstream remnant | `(-6, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `upstream_reach` | `grey_ford` | Upstream Assembly Point | North bank high ground, not to be mistaken for a fordable water cell | `(-5, 0)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `upstream_lane` | `grey_ford` | Upstream North Bank Trail | Continuous trail by which the envoy and remnant enter the north camp area from the assembly point | `(-5, -1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `north_woodlot` | `grey_ford` | North Bank Woodlot | A wooded spur providing environmental backdrop for the north camp's raft-making | `(-3, -3)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `south_pasture` | `grey_ford` | South Camp Rear Pasture | South camp logistics staging space, not connected to the far bank | `(-3, 5)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `fort_wall` | `grey_ford` | Ford Fort West Wall | Continuous wall between the north and south gates; one cannot pass through the wall into the inner streets | `(3, 1)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `fort_backwall` | `grey_ford` | Ford Fort South Wall | Wall between the cemetery and the guard barracks; cannot be gone around or crossed | `(4, 3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `deep_river_west` | `grey_ford` | Deep Rapid Channel East Section | Deep water west of the shallows; cannot be forded or entered by this case's rafts or boats | `(-2, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `deep_river_mid` | `grey_ford` | Deep Rapid Channel Middle Section | Continuous river boundary separating the north and south banks | `(-3, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `deep_river_far` | `grey_ford` | Upstream Deep Water | Impassable upstream river section within the map's limited extent | `(-4, 1)` | `river` | `[]` | `true / false` | `Assets/terrain/Li/river.json` |
| `north_cliff` | `grey_ford` | North Bank Slope Boundary | Steep slope north of the north camp, bounding the activity area | `(-2, -3)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |
| `east_wall` | `grey_ford` | Ford Fort East Cliff | Impassable cliff behind the town; no off-map shortcut | `(7, 1)` | `ground` | `[]` | `true / false` | `Assets/terrain/Li/ground.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `north_bank__north_lane` | `north_bank` | `north_lane` | `road` | North Bank Wolf Camp to North Camp Lane | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_lane__north_road` | `north_lane` | `north_road` | `road` | North Camp Lane to North Bank Beacon Post | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_road__north_shore` | `north_road` | `north_shore` | `road` | North Bank Beacon Post to North Bank Riverside Road | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_shore__north_launch` | `north_shore` | `north_launch` | `road` | North Bank Riverside Road to North Line Launch Bank | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_launch__north_shallow` | `north_launch` | `north_shallow` | `road` | North Line Launch Bank to North Line Shallow Reach | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_bank__north_granary` | `north_bank` | `north_granary` | `road` | North Bank Wolf Camp to North Bank Camp Granary and Grain Guard Post | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_bank__north_timber` | `north_bank` | `north_timber` | `road` | North Bank Wolf Camp to North Bank Timber Yard | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_bank__north_med_tent` | `north_bank` | `north_med_tent` | `road` | North Bank Wolf Camp to North Bank Rear Medical Tent | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_lane__north_woodlot` | `north_lane` | `north_woodlot` | `road` | North Camp Lane to North Bank Woodlot | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_bank__south_lane` | `south_bank` | `south_lane` | `road` | South Bank Kite Camp to South Camp Lane | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_lane__south_road` | `south_lane` | `south_road` | `road` | South Camp Lane to South Bank Beacon Post | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_road__south_shore` | `south_road` | `south_shore` | `road` | South Bank Beacon Post to South Bank Riverside Road | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_shore__south_launch` | `south_shore` | `south_launch` | `road` | South Bank Riverside Road to South Line Launch Bank | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_launch__south_shallow` | `south_launch` | `south_shallow` | `road` | South Line Launch Bank to South Line Shallow Reach | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_bank__south_granary` | `south_bank` | `south_granary` | `road` | South Bank Kite Camp to South Bank Camp Granary | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_bank__south_timber` | `south_bank` | `south_timber` | `road` | South Bank Kite Camp to South Bank Timber Yard | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_bank__south_med_tent` | `south_bank` | `south_med_tent` | `road` | South Bank Kite Camp to South Bank Rear Medical Tent | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_lane__south_pasture` | `south_lane` | `south_pasture` | `road` | South Camp Lane to South Camp Rear Pasture | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_shallow__river_islet` | `north_shallow` | `river_islet` | `road` | North Line Shallow Reach to Mid-River Islet | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_shallow__ford_crossing` | `north_shallow` | `ford_crossing` | `road` | North Line Shallow Reach to Sole North-South Ford Crossing | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `ford_crossing__south_shallow` | `ford_crossing` | `south_shallow` | `road` | Sole North-South Ford Crossing to South Line Shallow Reach | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_shallow__north_boom` | `north_shallow` | `north_boom` | `road` | North Line Shallow Reach to North Line Boom Work Post | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_shallow__south_boom` | `south_shallow` | `south_boom` | `road` | South Line Shallow Reach to South Line Boom Work Post | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `ford_crossing__central_shallow` | `ford_crossing` | `central_shallow` | `road` | Sole North-South Ford Crossing to Central Shallow Confluence | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_boom__central_shallow` | `north_boom` | `central_shallow` | `road` | North Line Boom Work Post to Central Shallow Confluence | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `central_shallow__south_boom` | `central_shallow` | `south_boom` | `road` | Central Shallow Confluence to South Line Boom Work Post | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_landing__north_gate_outer` | `north_landing` | `north_gate_outer` | `road` | North Line East Landing to North Gate Outside Position | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_gate_outer__north_gate` | `north_gate_outer` | `north_gate` | `road` | North Gate Outside Position to North Gate Passage | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_inner__market_street` | `north_inner` | `market_street` | `road` | North Gate Inner Lane to Town Market Street | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `market_street__south_inner` | `market_street` | `south_inner` | `road` | Town Market Street to South Gate Inner Lane | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_landing__south_gate_outer` | `south_landing` | `south_gate_outer` | `road` | South Line East Landing to South Gate Outside Position | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_gate_outer__south_gate` | `south_gate_outer` | `south_gate` | `road` | South Gate Outside Position to South Gate Passage | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_landing__ferry_dock` | `north_landing` | `ferry_dock` | `road` | North Line East Landing to Ford Landing Head | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `ferry_dock__south_landing` | `ferry_dock` | `south_landing` | `road` | Ford Landing Head to South Line East Landing | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_inner__watchtower` | `north_inner` | `watchtower` | `road` | North Gate Inner Lane to Watchtower Hall | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `watchtower__granary` | `watchtower` | `granary` | `road` | Watchtower Hall to Original Granary Yard | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `market_street__granary` | `market_street` | `granary` | `road` | Town Market Street to Original Granary Yard | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `granary__warehouse_yard` | `granary` | `warehouse_yard` | `road` | Original Granary Yard to Granary Rear Yard Road | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `warehouse_yard__guard_barracks` | `warehouse_yard` | `guard_barracks` | `road` | Granary Rear Yard Road to Guard Barracks | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `granary__co_manage_office` | `granary` | `co_manage_office` | `road` | Original Granary Yard to Joint-Administration Office Candidate Site | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `co_manage_office__parley_tent` | `co_manage_office` | `parley_tent` | `road` | Joint-Administration Office Candidate Site to Parley Tent Ground | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `parley_tent__relief_granary` | `parley_tent` | `relief_granary` | `road` | Parley Tent Ground to Reserve Granary | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `granary__parley_tent` | `granary` | `parley_tent` | `road` | Original Granary Yard to Parley Tent Ground | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `warehouse_yard__relief_granary` | `warehouse_yard` | `relief_granary` | `road` | Granary Rear Yard Road to Reserve Granary | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_inner__warehouse_yard` | `south_inner` | `warehouse_yard` | `road` | South Gate Inner Lane to Granary Rear Yard Road | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_landing__dock_plank` | `south_landing` | `dock_plank` | `road` | South Line East Landing to Dock Plank Bridge | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `dock_plank__riverside_market` | `dock_plank` | `riverside_market` | `road` | Dock Plank Bridge to Riverside Market | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `riverside_market__burial_path` | `riverside_market` | `burial_path` | `road` | Riverside Market to Outer Burial Path | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `burial_path__cemetery` | `burial_path` | `cemetery` | `road` | Outer Burial Path to Outside Cemetery | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `south_gate_outer__burial_path` | `south_gate_outer` | `burial_path` | `road` | South Gate Outside Position to Outer Burial Path | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `upstream_outer__upstream_reach` | `upstream_outer` | `upstream_reach` | `road` | Upstream Bank Road Outer Edge to Upstream Assembly Point | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `upstream_reach__upstream_lane` | `upstream_reach` | `upstream_lane` | `road` | Upstream Assembly Point to Upstream North Bank Trail | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `upstream_lane__north_timber` | `upstream_lane` | `north_timber` | `road` | Upstream North Bank Trail to North Bank Timber Yard | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `upstream_lane__north_granary` | `upstream_lane` | `north_granary` | `road` | Upstream North Bank Trail to North Bank Camp Granary and Grain Guard Post | Ordinary walking or physical transport passage; crosses only one adjacent edge at a time | `[]` | `true / true` |
| `north_boom__north_landing` | `north_boom` | `north_landing` | `water` | North Line Boom Work Post to North Line East Landing | Passable when the north boom is not_set, broken, demolished, or its timber has returned to store; a blocked state forbids crossing, but the north boom work post is still reachable | `[]` | `true / true` |
| `south_boom__south_landing` | `south_boom` | `south_landing` | `water` | South Line Boom Work Post to South Line East Landing | Passable when the south boom is not_set, broken, demolished, or its timber has returned to store; a blocked state forbids crossing, but the south boom work post is still reachable | `[]` | `true / true` |
| `central_shallow__ferry_dock` | `central_shallow` | `ferry_dock` | `water` | Central Shallow Confluence to Ford Landing Head | Central landing requires neither the north nor south boom to be blocked; central landing must not be used to bypass any unbroken sealed boom | `[]` | `true / true` |
| `north_gate__north_inner` | `north_gate` | `north_inner` | `gate` | North Gate Passage to North Gate Inner Lane | The original defenders' scout and artisans may pass with a gate permit; other units require the north gate to have actually been breached; bypassing through the wall is not allowed | `[]` | `true / true` |
| `south_gate__south_inner` | `south_gate` | `south_inner` | `gate` | South Gate Passage to South Gate Inner Lane | The original defenders' scout and artisans may pass with a gate permit; other units require the south gate to have actually been breached; bypassing through the wall is not allowed | `[]` | `true / true` |

```mermaid
flowchart LR
  G_north_bank["North Bank Wolf Camp<br/>north_bank<br/>(-4, -2)"]
  G_north_lane["North Camp Lane<br/>north_lane<br/>(-3, -2)"]
  G_north_road["North Bank Beacon Post<br/>north_road<br/>(-2, -2)"]
  G_north_shore["North Bank Riverside Road<br/>north_shore<br/>(-2, -1)"]
  G_north_launch["North Line Launch Bank<br/>north_launch<br/>(-1, -1)"]
  G_north_shallow["North Line Shallow Reach<br/>north_shallow<br/>(-1, 0)"]
  G_river_islet["Mid-River Islet<br/>river_islet<br/>(0, -1)"]
  G_north_boom["North Line Boom Work Post<br/>north_boom<br/>(0, 0)"]
  G_north_landing["North Line East Landing<br/>north_landing<br/>(1, 0)"]
  G_north_gate_outer["North Gate Outside Position<br/>north_gate_outer<br/>(2, 0)"]
  G_north_gate["North Gate Passage<br/>north_gate<br/>(3, 0)"]
  G_north_inner["North Gate Inner Lane<br/>north_inner<br/>(4, 0)"]
  G_watchtower["Watchtower Hall<br/>watchtower<br/>(5, 0)"]
  G_market_street["Town Market Street<br/>market_street<br/>(4, 1)"]
  G_granary["Original Granary Yard<br/>granary<br/>(5, 1)"]
  G_co_manage_office["Joint-Administration Office Candidate Site<br/>co_manage_office<br/>(6, 0)"]
  G_parley_tent["Parley Tent Ground<br/>parley_tent<br/>(6, 1)"]
  G_warehouse_yard["Granary Rear Yard Road<br/>warehouse_yard<br/>(5, 2)"]
  G_relief_granary["Reserve Granary<br/>relief_granary<br/>(6, 2)"]
  G_guard_barracks["Guard Barracks<br/>guard_barracks<br/>(5, 3)"]
  G_south_inner["South Gate Inner Lane<br/>south_inner<br/>(4, 2)"]
  G_south_gate["South Gate Passage<br/>south_gate<br/>(3, 2)"]
  G_south_gate_outer["South Gate Outside Position<br/>south_gate_outer<br/>(2, 2)"]
  G_south_landing["South Line East Landing<br/>south_landing<br/>(1, 2)"]
  G_south_boom["South Line Boom Work Post<br/>south_boom<br/>(0, 2)"]
  G_south_shallow["South Line Shallow Reach<br/>south_shallow<br/>(-1, 2)"]
  G_south_launch["South Line Launch Bank<br/>south_launch<br/>(-1, 3)"]
  G_south_shore["South Bank Riverside Road<br/>south_shore<br/>(-2, 3)"]
  G_south_road["South Bank Beacon Post<br/>south_road<br/>(-2, 4)"]
  G_south_lane["South Camp Lane<br/>south_lane<br/>(-3, 4)"]
  G_south_bank["South Bank Kite Camp<br/>south_bank<br/>(-4, 4)"]
  G_ford_crossing["Sole North-South Ford Crossing<br/>ford_crossing<br/>(-1, 1)"]
  G_central_shallow["Central Shallow Confluence<br/>central_shallow<br/>(0, 1)"]
  G_ferry_dock["Ford Landing Head<br/>ferry_dock<br/>(1, 1)"]
  G_dock_plank["Dock Plank Bridge<br/>dock_plank<br/>(0, 3)"]
  G_riverside_market["Riverside Market<br/>riverside_market<br/>(1, 3)"]
  G_burial_path["Outer Burial Path<br/>burial_path<br/>(2, 3)"]
  G_cemetery["Outside Cemetery<br/>cemetery<br/>(3, 3)"]
  G_north_granary["North Bank Camp Granary and Grain Guard Post<br/>north_granary<br/>(-5, -2)"]
  G_north_timber["North Bank Timber Yard<br/>north_timber<br/>(-4, -1)"]
  G_north_med_tent["North Bank Rear Medical Tent<br/>north_med_tent<br/>(-4, -3)"]
  G_south_granary["South Bank Camp Granary<br/>south_granary<br/>(-5, 4)"]
  G_south_timber["South Bank Timber Yard<br/>south_timber<br/>(-4, 3)"]
  G_south_med_tent["South Bank Rear Medical Tent<br/>south_med_tent<br/>(-4, 5)"]
  G_upstream_outer["Upstream Bank Road Outer Edge<br/>upstream_outer<br/>(-6, 0)"]
  G_upstream_reach["Upstream Assembly Point<br/>upstream_reach<br/>(-5, 0)"]
  G_upstream_lane["Upstream North Bank Trail<br/>upstream_lane<br/>(-5, -1)"]
  G_north_woodlot["North Bank Woodlot<br/>north_woodlot<br/>(-3, -3)"]
  G_south_pasture["South Camp Rear Pasture<br/>south_pasture<br/>(-3, 5)"]
  G_fort_wall["Ford Fort West Wall<br/>fort_wall<br/>(3, 1)"]
  G_fort_backwall["Ford Fort South Wall<br/>fort_backwall<br/>(4, 3)"]
  G_deep_river_west["Deep Rapid Channel East Section<br/>deep_river_west<br/>(-2, 1)"]
  G_deep_river_mid["Deep Rapid Channel Middle Section<br/>deep_river_mid<br/>(-3, 1)"]
  G_deep_river_far["Upstream Deep Water<br/>deep_river_far<br/>(-4, 1)"]
  G_north_cliff["North Bank Slope Boundary<br/>north_cliff<br/>(-2, -3)"]
  G_east_wall["Ford Fort East Cliff<br/>east_wall<br/>(7, 1)"]
  G_north_bank ---|road| G_north_lane
  G_north_lane ---|road| G_north_road
  G_north_road ---|road| G_north_shore
  G_north_shore ---|road| G_north_launch
  G_north_launch ---|road| G_north_shallow
  G_north_bank ---|road| G_north_granary
  G_north_bank ---|road| G_north_timber
  G_north_bank ---|road| G_north_med_tent
  G_north_lane ---|road| G_north_woodlot
  G_south_bank ---|road| G_south_lane
  G_south_lane ---|road| G_south_road
  G_south_road ---|road| G_south_shore
  G_south_shore ---|road| G_south_launch
  G_south_launch ---|road| G_south_shallow
  G_south_bank ---|road| G_south_granary
  G_south_bank ---|road| G_south_timber
  G_south_bank ---|road| G_south_med_tent
  G_south_lane ---|road| G_south_pasture
  G_north_shallow ---|road| G_river_islet
  G_north_shallow ---|road| G_ford_crossing
  G_ford_crossing ---|road| G_south_shallow
  G_north_shallow ---|road| G_north_boom
  G_south_shallow ---|road| G_south_boom
  G_ford_crossing ---|road| G_central_shallow
  G_north_boom ---|road| G_central_shallow
  G_central_shallow ---|road| G_south_boom
  G_north_landing ---|road| G_north_gate_outer
  G_north_gate_outer ---|road| G_north_gate
  G_north_inner ---|road| G_market_street
  G_market_street ---|road| G_south_inner
  G_south_landing ---|road| G_south_gate_outer
  G_south_gate_outer ---|road| G_south_gate
  G_north_landing ---|road| G_ferry_dock
  G_ferry_dock ---|road| G_south_landing
  G_north_inner ---|road| G_watchtower
  G_watchtower ---|road| G_granary
  G_market_street ---|road| G_granary
  G_granary ---|road| G_warehouse_yard
  G_warehouse_yard ---|road| G_guard_barracks
  G_granary ---|road| G_co_manage_office
  G_co_manage_office ---|road| G_parley_tent
  G_parley_tent ---|road| G_relief_granary
  G_granary ---|road| G_parley_tent
  G_warehouse_yard ---|road| G_relief_granary
  G_south_inner ---|road| G_warehouse_yard
  G_south_landing ---|road| G_dock_plank
  G_dock_plank ---|road| G_riverside_market
  G_riverside_market ---|road| G_burial_path
  G_burial_path ---|road| G_cemetery
  G_south_gate_outer ---|road| G_burial_path
  G_upstream_outer ---|road| G_upstream_reach
  G_upstream_reach ---|road| G_upstream_lane
  G_upstream_lane ---|road| G_north_timber
  G_upstream_lane ---|road| G_north_granary
  G_north_boom ---|water| G_north_landing
  G_south_boom ---|water| G_south_landing
  G_central_shallow ---|water| G_ferry_dock
  G_north_gate ---|gate| G_north_inner
  G_south_gate ---|gate| G_south_inner
```

## Round 2

No Graph is added this round; it carries over all of Round 1's cells and Connections. The existing Items' gate, boom, and facility state constraints still apply per each Connection's description.

## Round 3

No Graph is added this round; it carries over all of Round 1's cells and Connections. The existing Items' gate, boom, and facility state constraints still apply per each Connection's description.

## Round 4

No Graph is added this round; it carries over all of Round 1's cells and Connections. The existing Items' gate, boom, and facility state constraints still apply per each Connection's description.

## Round 5

No Graph is added this round; it carries over all of Round 1's cells and Connections. The existing Items' gate, boom, and facility state constraints still apply per each Connection's description.
