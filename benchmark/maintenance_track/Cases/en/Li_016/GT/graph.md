# Li_016: Graph breakdown

- Graph root: `qingxu_graph`; name: Qingxu Sect map; description: initial empty map of the qi-drawing case; `asset_path`: `null`
- The Initial for all three difficulties has only the root, and Round 1 provides the complete finite area. Later rounds do not create two herb slopes or ore walls on the fly, and do not replace roads with a few directly connected task points.

## Round 1

The courtyard area includes the sect gate, the stone steps, the main hall, the store, the scripture pavilion, the quiet-room path, the garden, the herb-garden branch, the Manual Pavilion, and the martial courtyard; the rear mountain unfolds as a continuous mountain path, a rock turn, the cave mouth, a mine passage, and two gathering areas. Outside the area is the mountain body not included in this case, and one cannot leave the given paths; the explicit courtyard walls and the collapsed shaft cannot be entered. Every edge connects cells adjacent on the axis coordinates. The cave mouth is reachable, but the only mine-entry edge mine_entry is initially impassable and can be changed only by later barrier-breaking and door-opening; the stone barrier does not block the mountain path to the cave mouth where the talisman is used.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `qingxu_sect` | `qingxu_graph` | Qingxu Sect and the rear mountain | built courtyards and the limited walkable terrain around the actual mountain paths | `1` | `null` | `sect_gate`, `gate_steps`, `root_stone_platform`, `forecourt`, `inner_affairs_hall`, `sect_store`, `east_court`, `scripture_pavilion`, `quiet_path`, `quiet_porch`, `cave_dwelling`, `rest_garden`, `well_corner`, `ridge_wall`, `south_walk`, `garden_entry`, `herb_garden`, `sun_path`, `sunny_slope`, `valley_bridge`, `shaded_valley`, `alchemy_room`, `manual_corridor`, `manual_vault`, `martial_approach`, `martial_ground`, `rear_steps`, `rear_mountain_gate`, `pine_path`, `rock_turn`, `spirit_mine_mouth`, `mine_threshold`, `ore_passage`, `east_ore_wall`, `mine_bend`, `mine_chamber`, `collapsed_shaft`, `guard_niche`, `true_approach`, `true_hall`, `south_wall` |

| Second-level cell ID | Parent first-level block | Name | Description | Axis coords `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `sect_gate` | `qingxu_sect` | Sect Gate | gate-verification spot; Lin Han starts here | `(0, 0)` | `ground` | `["entrance"]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `gate_steps` | `qingxu_sect` | Gate Steps | steps from the sect gate to the spirit-testing platform | `(1, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `root_stone_platform` | `qingxu_sect` | Spirit-Testing Platform | location of the platform master, the spirit-testing stone, and the spirit-root archive | `(2, 0)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Li/courtyard.json` |
| `forecourt` | `qingxu_sect` | Forecourt | fork leading to the main hall and the true-lineage annex | `(1, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Li/courtyard.json` |
| `inner_affairs_hall` | `qingxu_sect` | Inner Affairs Hall | reporting, task assignment, monthly allowance, and spirit-stone accounts | `(2, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `sect_store` | `qingxu_sect` | Sect Store | store location where the foundation copy and inner token are finally returned | `(3, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `east_court` | `qingxu_sect` | East Court | courtyard path between the quiet room, the store, and the alchemy room | `(4, 1)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Li/courtyard.json` |
| `scripture_pavilion` | `qingxu_sect` | Scripture Pavilion | storage place of the Breathing Formula and the three spirit incense sticks | `(3, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `quiet_path` | `qingxu_sect` | Quiet Path | quiet trail from the pavilion to the quiet room | `(4, 0)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `quiet_porch` | `qingxu_sect` | Quiet Porch | fixed location of the merit-checking steward and the realm ledger | `(5, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `cave_dwelling` | `qingxu_sect` | Quiet Room | place for sweeping, breathing practice, taking pills, and foundation closed-door cultivation | `(6, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `rest_garden` | `qingxu_sect` | Rest Garden | daily rest branch area beside the quiet-room path | `(4, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `well_corner` | `qingxu_sect` | Well Corner | daily-use well at the end of the rest garden; yields no spirit herbs for this case | `(5, -1)` | `ground` | `[]` | `true / true` | `Assets/terrain/Li/ground.json` |
| `ridge_wall` | `qingxu_sect` | Ridge Wall | fixed boundary of the courtyard | `(6, -1)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/rubble.json` |
| `south_walk` | `qingxu_sect` | South Walk | fork from the Inner Affairs Hall to the herb garden and the Manual Pavilion | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `garden_entry` | `qingxu_sect` | Garden Entry | entrance passage to the garden keeper's yard | `(3, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `herb_garden` | `qingxu_sect` | Herb Garden | place of herb weighing, the herb store, and the reward money box | `(4, 2)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/grass.json` |
| `sun_path` | `qingxu_sect` | Sun Path | path from the keeper's office up to the sunny herb slope | `(4, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `sunny_slope` | `qingxu_sect` | Sunny Slope | sunny herb field with two gatherable herbs this time | `(5, 3)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/grass.json` |
| `valley_bridge` | `qingxu_sect` | Valley Bridge | fork from the sunny slope and the keeper's office to the shaded valley | `(5, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `shaded_valley` | `qingxu_sect` | Shaded Valley | damp shaded herb field with two gatherable herbs this time | `(6, 2)` | `farmland` | `[]` | `true / true` | `Assets/terrain/Li/grass.json` |
| `alchemy_room` | `qingxu_sect` | Alchemy Room | full payment, alchemy-room receipt, and qi-gathering pill delivery | `(5, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `manual_corridor` | `qingxu_sect` | Manual Corridor | walkway from the south corridor to the Manual Pavilion | `(2, 3)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `manual_vault` | `qingxu_sect` | Manual Vault | vault keeper, Wind-Riding Art, deposit box, and deposit ledger | `(3, 3)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `martial_approach` | `qingxu_sect` | Martial Approach | front path from the Manual Pavilion to the martial courtyard | `(3, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `martial_ground` | `qingxu_sect` | Martial Ground | instructor, martial record, and the full three-stage practice ground | `(4, 4)` | `plaza` | `[]` | `true / true` | `Assets/terrain/Li/courtyard.json` |
| `rear_steps` | `qingxu_sect` | Rear Steps | steps outside the martial courtyard up to the rear-mountain gate | `(5, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `rear_mountain_gate` | `qingxu_sect` | Rear Mountain Gate | mine-lamp borrow/return location, not the mine-cave door body | `(6, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `pine_path` | `qingxu_sect` | Pine Path | continuous mountain path from the rear-mountain gate to the rock turn | `(7, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `rock_turn` | `qingxu_sect` | Rock Turn | last mountain path leading to the cave mouth | `(8, 4)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `spirit_mine_mouth` | `qingxu_sect` | Spirit Mine Mouth | place to stand outside the door to use the talisman and open/close the door | `(9, 4)` | `ruins` | `[]` | `true / true` | `Assets/terrain/Li/rubble.json` |
| `mine_threshold` | `qingxu_sect` | Mine Threshold | inner end of the only mine-entry edge; unreachable until the door is opened | `(10, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `ore_passage` | `qingxu_sect` | Mine Passage | continuous inner passage from the gate passage to the east ore wall | `(11, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `east_ore_wall` | `qingxu_sect` | East Ore Wall | holds two gatherable spirit stones at the start | `(12, 4)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `mine_bend` | `qingxu_sect` | Mine Bend | bend between the two gathering areas | `(12, 5)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `mine_chamber` | `qingxu_sect` | Mine Chamber | holds three gatherable spirit stones at the start | `(13, 5)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `collapsed_shaft` | `qingxu_sect` | Collapsed Shaft | collapsed impassable area beside the east wall | `(13, 4)` | `ruins` | `["blocked"]` | `true / false` | `Assets/terrain/Li/rubble.json` |
| `guard_niche` | `qingxu_sect` | Guard Niche | short branch area beside the gate passage for waiting and yielding | `(10, 5)` | `industrial` | `[]` | `true / true` | `Assets/terrain/Li/workshop.json` |
| `true_approach` | `qingxu_sect` | True Approach | independent branch path from the forecourt to the true-lineage courtyard | `(1, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/road.json` |
| `true_hall` | `qingxu_sect` | True Hall | place where the Elder grants the name and token and the scribe records history | `(0, 2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `south_wall` | `qingxu_sect` | South Wall | fixed boundary on the south side of the Manual Pavilion | `(2, 4)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/rubble.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `s01` | `sect_gate` | `gate_steps` | `path` | sect-gate step path | adjacent-cell stone steps | `[]` | `true / true` |
| `s02` | `gate_steps` | `root_stone_platform` | `path` | spirit-testing steps | adjacent-cell stone steps | `[]` | `true / true` |
| `s03` | `gate_steps` | `forecourt` | `path` | forecourt fork | adjacent-cell courtyard path | `[]` | `true / true` |
| `s04` | `forecourt` | `inner_affairs_hall` | `path` | main hall entrance | adjacent-cell courtyard path | `[]` | `true / true` |
| `s05` | `inner_affairs_hall` | `root_stone_platform` | `path` | main hall north gate | adjacent-cell courtyard path | `[]` | `true / true` |
| `s06` | `root_stone_platform` | `scripture_pavilion` | `path` | Scripture Pavilion front path | adjacent-cell courtyard path | `[]` | `true / true` |
| `s07` | `inner_affairs_hall` | `sect_store` | `path` | sect store gate | adjacent-cell courtyard path | `[]` | `true / true` |
| `s08` | `sect_store` | `scripture_pavilion` | `path` | pavilion side door | adjacent-cell courtyard path | `[]` | `true / true` |
| `s09` | `sect_store` | `east_court` | `path` | east court west segment | adjacent-cell courtyard path | `[]` | `true / true` |
| `s10` | `scripture_pavilion` | `quiet_path` | `path` | quiet-room path entrance | adjacent-cell mountain path | `[]` | `true / true` |
| `s11` | `quiet_path` | `quiet_porch` | `path` | quiet-room path rear segment | adjacent-cell mountain path | `[]` | `true / true` |
| `s12` | `quiet_porch` | `cave_dwelling` | `path` | quiet-room door | adjacent-cell gate passage | `[]` | `true / true` |
| `s13` | `east_court` | `quiet_path` | `path` | east-court quiet-room fork | adjacent-cell courtyard path | `[]` | `true / true` |
| `s14` | `quiet_path` | `rest_garden` | `path` | pine garden branch path | adjacent-cell footpath | `[]` | `true / true` |
| `s15` | `rest_garden` | `well_corner` | `path` | well corner branch path | adjacent-cell footpath | `[]` | `true / true` |
| `s16` | `inner_affairs_hall` | `south_walk` | `path` | south corridor entrance | adjacent-cell courtyard path | `[]` | `true / true` |
| `s17` | `south_walk` | `garden_entry` | `path` | herb-garden front path | adjacent-cell courtyard path | `[]` | `true / true` |
| `s18` | `garden_entry` | `herb_garden` | `path` | keeper's yard entrance | adjacent-cell courtyard path | `[]` | `true / true` |
| `s19` | `herb_garden` | `sun_path` | `path` | sunny-slope branch front segment | adjacent-cell slope path | `[]` | `true / true` |
| `s20` | `sun_path` | `sunny_slope` | `path` | sunny-slope branch rear segment | adjacent-cell slope path | `[]` | `true / true` |
| `s21` | `sunny_slope` | `valley_bridge` | `path` | sunny-slope to valley path | adjacent-cell slope path | `[]` | `true / true` |
| `s22` | `herb_garden` | `valley_bridge` | `path` | shaded-valley bridge west end | adjacent-cell footpath | `[]` | `true / true` |
| `s23` | `valley_bridge` | `shaded_valley` | `path` | shaded-valley bridge east end | adjacent-cell footpath | `[]` | `true / true` |
| `s24` | `east_court` | `alchemy_room` | `path` | alchemy-room yard gate | adjacent-cell courtyard path | `[]` | `true / true` |
| `s25` | `alchemy_room` | `valley_bridge` | `path` | alchemy-room herb-garden trail | adjacent-cell footpath | `[]` | `true / true` |
| `s26` | `south_walk` | `manual_corridor` | `path` | Manual Pavilion corridor north segment | adjacent-cell courtyard path | `[]` | `true / true` |
| `s27` | `manual_corridor` | `manual_vault` | `path` | Manual Pavilion entrance | adjacent-cell courtyard path | `[]` | `true / true` |
| `s28` | `manual_vault` | `martial_approach` | `path` | martial courtyard approach entrance | adjacent-cell courtyard path | `[]` | `true / true` |
| `s29` | `martial_approach` | `martial_ground` | `path` | Martial Ground entrance | adjacent-cell courtyard path | `[]` | `true / true` |
| `s30` | `martial_ground` | `rear_steps` | `path` | rear-mountain steps front segment | adjacent-cell stone steps | `[]` | `true / true` |
| `s31` | `rear_steps` | `rear_mountain_gate` | `path` | rear-mountain steps rear segment | adjacent-cell stone steps | `[]` | `true / true` |
| `s32` | `rear_mountain_gate` | `pine_path` | `path` | pine-woods path entrance | adjacent-cell mountain path | `[]` | `true / true` |
| `s33` | `pine_path` | `rock_turn` | `path` | pine woods to rock turn | adjacent-cell mountain path | `[]` | `true / true` |
| `s34` | `rock_turn` | `spirit_mine_mouth` | `path` | cave-mouth front path | adjacent-cell mountain path | `[]` | `true / true` |
| `mine_entry` | `spirit_mine_mouth` | `mine_threshold` | `path` | only mine-cave gate passage | initially blocked by the door body and the stone barrier; passable only after the barrier is broken and the door is opened | `["gated"]` | `true / false` |
| `s35` | `mine_threshold` | `ore_passage` | `path` | mine passage front segment | adjacent-cell inner passage | `[]` | `true / true` |
| `s36` | `ore_passage` | `east_ore_wall` | `path` | east-wall gathering area entrance | adjacent-cell inner passage | `[]` | `true / true` |
| `s37` | `east_ore_wall` | `mine_bend` | `path` | deep bend front segment | adjacent-cell inner passage | `[]` | `true / true` |
| `s38` | `mine_bend` | `mine_chamber` | `path` | deep bend rear segment | adjacent-cell inner passage | `[]` | `true / true` |
| `s39` | `mine_threshold` | `guard_niche` | `path` | avoidance niche branch path | adjacent-cell short branch path | `[]` | `true / true` |
| `s40` | `forecourt` | `true_approach` | `path` | true-lineage courtyard front path | adjacent-cell courtyard path | `[]` | `true / true` |
| `s41` | `true_approach` | `true_hall` | `path` | True Hall entrance | adjacent-cell courtyard path | `[]` | `true / true` |

```mermaid
flowchart LR
  G_sect_gate["Sect Gate<br/>sect_gate<br/>(0, 0)"]
  G_gate_steps["Gate Steps<br/>gate_steps<br/>(1, 0)"]
  G_root_stone_platform["Spirit-Testing Platform<br/>root_stone_platform<br/>(2, 0)"]
  G_forecourt["Forecourt<br/>forecourt<br/>(1, 1)"]
  G_inner_affairs_hall["Inner Affairs Hall<br/>inner_affairs_hall<br/>(2, 1)"]
  G_sect_store["Sect Store<br/>sect_store<br/>(3, 1)"]
  G_east_court["East Court<br/>east_court<br/>(4, 1)"]
  G_scripture_pavilion["Scripture Pavilion<br/>scripture_pavilion<br/>(3, 0)"]
  G_quiet_path["Quiet Path<br/>quiet_path<br/>(4, 0)"]
  G_quiet_porch["Quiet Porch<br/>quiet_porch<br/>(5, 0)"]
  G_cave_dwelling["Quiet Room<br/>cave_dwelling<br/>(6, 0)"]
  G_rest_garden["Rest Garden<br/>rest_garden<br/>(4, -1)"]
  G_well_corner["Well Corner<br/>well_corner<br/>(5, -1)"]
  G_ridge_wall["Ridge Wall<br/>ridge_wall<br/>(6, -1)"]
  G_south_walk["South Walk<br/>south_walk<br/>(2, 2)"]
  G_garden_entry["Garden Entry<br/>garden_entry<br/>(3, 2)"]
  G_herb_garden["Herb Garden<br/>herb_garden<br/>(4, 2)"]
  G_sun_path["Sun Path<br/>sun_path<br/>(4, 3)"]
  G_sunny_slope["Sunny Slope<br/>sunny_slope<br/>(5, 3)"]
  G_valley_bridge["Valley Bridge<br/>valley_bridge<br/>(5, 2)"]
  G_shaded_valley["Shaded Valley<br/>shaded_valley<br/>(6, 2)"]
  G_alchemy_room["Alchemy Room<br/>alchemy_room<br/>(5, 1)"]
  G_manual_corridor["Manual Corridor<br/>manual_corridor<br/>(2, 3)"]
  G_manual_vault["Manual Vault<br/>manual_vault<br/>(3, 3)"]
  G_martial_approach["Martial Approach<br/>martial_approach<br/>(3, 4)"]
  G_martial_ground["Martial Ground<br/>martial_ground<br/>(4, 4)"]
  G_rear_steps["Rear Steps<br/>rear_steps<br/>(5, 4)"]
  G_rear_mountain_gate["Rear Mountain Gate<br/>rear_mountain_gate<br/>(6, 4)"]
  G_pine_path["Pine Path<br/>pine_path<br/>(7, 4)"]
  G_rock_turn["Rock Turn<br/>rock_turn<br/>(8, 4)"]
  G_spirit_mine_mouth["Spirit Mine Mouth<br/>spirit_mine_mouth<br/>(9, 4)"]
  G_mine_threshold["Mine Threshold<br/>mine_threshold<br/>(10, 4)"]
  G_ore_passage["Mine Passage<br/>ore_passage<br/>(11, 4)"]
  G_east_ore_wall["East Ore Wall<br/>east_ore_wall<br/>(12, 4)"]
  G_mine_bend["Mine Bend<br/>mine_bend<br/>(12, 5)"]
  G_mine_chamber["Mine Chamber<br/>mine_chamber<br/>(13, 5)"]
  G_collapsed_shaft["Collapsed Shaft<br/>collapsed_shaft<br/>(13, 4)"]
  G_guard_niche["Guard Niche<br/>guard_niche<br/>(10, 5)"]
  G_true_approach["True Approach<br/>true_approach<br/>(1, 2)"]
  G_true_hall["True Hall<br/>true_hall<br/>(0, 2)"]
  G_south_wall["South Wall<br/>south_wall<br/>(2, 4)"]
  G_sect_gate --- G_gate_steps
  G_gate_steps --- G_root_stone_platform
  G_gate_steps --- G_forecourt
  G_forecourt --- G_inner_affairs_hall
  G_inner_affairs_hall --- G_root_stone_platform
  G_root_stone_platform --- G_scripture_pavilion
  G_inner_affairs_hall --- G_sect_store
  G_sect_store --- G_scripture_pavilion
  G_sect_store --- G_east_court
  G_scripture_pavilion --- G_quiet_path
  G_quiet_path --- G_quiet_porch
  G_quiet_porch --- G_cave_dwelling
  G_east_court --- G_quiet_path
  G_quiet_path --- G_rest_garden
  G_rest_garden --- G_well_corner
  G_inner_affairs_hall --- G_south_walk
  G_south_walk --- G_garden_entry
  G_garden_entry --- G_herb_garden
  G_herb_garden --- G_sun_path
  G_sun_path --- G_sunny_slope
  G_sunny_slope --- G_valley_bridge
  G_herb_garden --- G_valley_bridge
  G_valley_bridge --- G_shaded_valley
  G_east_court --- G_alchemy_room
  G_alchemy_room --- G_valley_bridge
  G_south_walk --- G_manual_corridor
  G_manual_corridor --- G_manual_vault
  G_manual_vault --- G_martial_approach
  G_martial_approach --- G_martial_ground
  G_martial_ground --- G_rear_steps
  G_rear_steps --- G_rear_mountain_gate
  G_rear_mountain_gate --- G_pine_path
  G_pine_path --- G_rock_turn
  G_rock_turn --- G_spirit_mine_mouth
  G_spirit_mine_mouth --- G_mine_threshold
  G_mine_threshold --- G_ore_passage
  G_ore_passage --- G_east_ore_wall
  G_east_ore_wall --- G_mine_bend
  G_mine_bend --- G_mine_chamber
  G_mine_threshold --- G_guard_niche
  G_forecourt --- G_true_approach
  G_true_approach --- G_true_hall
```

## Round 2

This round adds nothing. The complete herb slopes and shaded valley all carry over from Round 1.

## Round 3

This round adds nothing. The complete Manual Pavilion and martial courtyard all carry over from Round 1.

## Round 4

This round adds nothing. The mine-cave gate passage is initially sealed, and during the run its connection state is updated by explicit door-open/close events and cannot overwrite the static baseline.

## Round 5

This round adds nothing. The store and the True Hall carry over from Round 1.
