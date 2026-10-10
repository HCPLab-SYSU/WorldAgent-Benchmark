# Li_017: Graph Breakdown

- Graph root: `rune_hall_graph`; name: Rune Artisan Guild Map; description: a bounded guild examination compound; `asset_path`: `null`
- The three Initial difficulties contain only an empty Graph root. Round 1 gives the complete usable examination compound in one pass; later rounds do not add shortcuts tailored to the task. Outside the compound is not part of this case's movement domain.

## Round 1

The west side holds the gate court, exam and judging area; the center holds the library, rest and craft corridor; the east holds the vault, formation yard and isolation annex. The Inscribing Desk and the Judging Desk are not directly connected and must be reached along the hall corridor; the vault connects to the Seal Room by a continuous isolation side corridor. Every Connection is an axis-coordinate neighbouring cell, with no long-jump edge. The east and west formation corners are slots on the same altar, not distant plots; both tuning arms can be operated from the center of the altar. The barrier covers only the purification tray and does not close the pedestrian corridor or the pillar-position paths. The east-west direction of the pillar positions agrees with the coordinates.

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| `rune_hall` | `rune_hall_graph` | Rune Artisan Guild Exam Compound | Complete bounded area with a gate court, work area, rest branch and isolated side compound | `1` | `null` | `gate`, `exam_lobby`, `west_hall`, `inner_hall`, `craft_corridor`, `inscribing_desk`, `tool_niche`, `stone_passage`, `elemental_vault`, `advanced_vault`, `judging_desk`, `archive_passage`, `manual_pavilion`, `rear_walk`, `array_approach`, `formation_yard`, `clean_corridor`, `isolation_gallery`, `seal_room`, `ward_west`, `west_return`, `east_approach`, `ward_east`, `side_garden`, `wash_court`, `perimeter_wall`, `sealed_north` |

| Second-level cell ID | First-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `gate` | `rune_hall` | Gate Court | West boundary entrance of this case, the apprentice's start | `(-1, 0)` | `road` | `["entrance"]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `exam_lobby` | `rune_hall` | Exam Lobby | Check-in and first token-issue point | `(0, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `west_hall` | `rune_hall` | West Hall | Fork from the lobby to the work area and the judging desk | `(1, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `inner_hall` | `rune_hall` | Inner Hall | Junction of the work corridor, manual passage and garden | `(2, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `craft_corridor` | `rune_hall` | Craft Corridor | Passage segment in front of the inscribing area | `(3, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `inscribing_desk` | `rune_hall` | Inscribing Desk | Operation point for carving runes, copying recipes, washing crystals and keeping ledgers | `(4, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `tool_niche` | `rune_hall` | Tool Niche | Branch beside the workbench storing everyday carving tools | `(5, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `stone_passage` | `rune_hall` | Stone Passage | Vault-area entrance that does not occupy the inscribing desk | `(3, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `elemental_vault` | `rune_hall` | Elemental Vault | Storage area for the first exam's quota of rune stones | `(4, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `advanced_vault` | `rune_hall` | Advanced Vault | Area for rune crystals, thunder stones, stocktake records and returned empty material containers | `(5, 1)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `judging_desk` | `rune_hall` | Judging Desk | The judging table, register seal box and seal cabinet are all within on-the-spot operating range | `(1, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `archive_passage` | `rune_hall` | Archive Passage | Archive corridor between the judging area and the manual pavilion | `(2, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `manual_pavilion` | `rune_hall` | Manual Pavilion | Library shelves and reading branch not used in the coursework | `(3, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `rear_walk` | `rune_hall` | Rear Walk | Rear passage from the work area to the formation yard | `(4, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `array_approach` | `rune_hall` | Array Approach | Safe waiting area in front of the formation altar | `(4, -2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `formation_yard` | `rune_hall` | Formation Yard | Three-slot formation altar, central control seat and circuit record | `(5, -2)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `clean_corridor` | `rune_hall` | Isolation Side Corridor West Segment | Entrance from the vault area into the isolation annex | `(6, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `isolation_gallery` | `rune_hall` | Isolation Side Corridor East Segment | Fork to the purification room and the west pillar position | `(7, 0)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `seal_room` | `rune_hall` | Seal Room | Purification tray, pure water and canopy-barrier control point; does not block the pedestrian passage | `(8, 0)` | `warehouse` | `[]` | `true / true` | `Assets/terrain/Li/warehouse.json` |
| `ward_west` | `rune_hall` | West Ward Pillar Position | Pillar base on the west side of the seal room; requires a person to be present | `(7, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `west_return` | `rune_hall` | West Pillar Return | Maintenance loop from the purification room to the west pillar | `(8, 1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `east_approach` | `rune_hall` | East Pillar Approach | Passage from the purification room to the east pillar | `(8, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `ward_east` | `rune_hall` | East Ward Pillar Position | Pillar base on the east side of the seal room; requires a person to be present | `(9, -1)` | `interior` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `side_garden` | `rune_hall` | Rest Garden | Non-exam rest branch outside the Inner Hall | `(2, 1)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `wash_court` | `rune_hall` | Wash Court | Dead-end for daily washing; provides no extra purification water | `(2, 2)` | `road` | `[]` | `true / true` | `Assets/terrain/Li/hall.json` |
| `perimeter_wall` | `rune_hall` | South Compound Wall | Fixed boundary, no through-wall road | `(3, 2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/warehouse.json` |
| `sealed_north` | `rune_hall` | Formation Yard North Wall | Closed boundary; cannot enter the isolation annex from here | `(6, -2)` | `wall` | `["boundary"]` | `true / false` | `Assets/terrain/Li/warehouse.json` |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `c01` | `gate` | `exam_lobby` | `path` | Gate Court Entrance | open adjacent-cell footpath | `[]` | `true / true` |
| `c02` | `exam_lobby` | `west_hall` | `path` | Lobby Exit | open hall corridor | `[]` | `true / true` |
| `c03` | `west_hall` | `inner_hall` | `path` | West-Inner Hall Link | open hall corridor | `[]` | `true / true` |
| `c04` | `west_hall` | `judging_desk` | `path` | Judging Desk Entrance | open hall corridor | `[]` | `true / true` |
| `c05` | `judging_desk` | `archive_passage` | `path` | Archive Passage Entrance | open hall corridor | `[]` | `true / true` |
| `c06` | `archive_passage` | `inner_hall` | `path` | Inner Hall Side Door | archive passage back to the Inner Hall | `[]` | `true / true` |
| `c07` | `archive_passage` | `manual_pavilion` | `path` | Manual Pavilion Entrance | open hall corridor | `[]` | `true / true` |
| `c08` | `inner_hall` | `craft_corridor` | `path` | Craft Corridor West Segment | open hall corridor | `[]` | `true / true` |
| `c09` | `craft_corridor` | `inscribing_desk` | `path` | Inscribing Desk Entrance | open hall corridor | `[]` | `true / true` |
| `c10` | `manual_pavilion` | `rear_walk` | `path` | Rear Walk West Segment | open hall corridor | `[]` | `true / true` |
| `c11` | `rear_walk` | `inscribing_desk` | `path` | Inscribing Desk Back Door | open hall corridor | `[]` | `true / true` |
| `c12` | `rear_walk` | `array_approach` | `path` | Array Approach Entrance | open footpath | `[]` | `true / true` |
| `c13` | `array_approach` | `formation_yard` | `path` | Formation Altar Entrance | open footpath | `[]` | `true / true` |
| `c14` | `inscribing_desk` | `tool_niche` | `path` | Tool Niche Branch | workbench side door | `[]` | `true / true` |
| `c15` | `craft_corridor` | `stone_passage` | `path` | Stone Passage Entrance | open corridor | `[]` | `true / true` |
| `c16` | `stone_passage` | `elemental_vault` | `path` | Elemental Vault Entrance | open vault door | `[]` | `true / true` |
| `c17` | `inscribing_desk` | `elemental_vault` | `path` | Desk-Side Material Port | adjacent vault door | `[]` | `true / true` |
| `c18` | `elemental_vault` | `advanced_vault` | `path` | Vault Interior Passage | open vault door | `[]` | `true / true` |
| `c19` | `advanced_vault` | `clean_corridor` | `path` | Isolation Annex Entrance | open side corridor | `[]` | `true / true` |
| `c20` | `clean_corridor` | `isolation_gallery` | `path` | Isolation Side Corridor Continuous Segment | open side corridor | `[]` | `true / true` |
| `c21` | `isolation_gallery` | `seal_room` | `path` | Purification Room Entrance | open side corridor | `[]` | `true / true` |
| `c22` | `isolation_gallery` | `ward_west` | `path` | West Pillar Branch | open maintenance path | `[]` | `true / true` |
| `c23` | `ward_west` | `west_return` | `path` | West Pillar Return West Segment | open maintenance path | `[]` | `true / true` |
| `c24` | `west_return` | `seal_room` | `path` | West Pillar Return East Segment | open maintenance path | `[]` | `true / true` |
| `c25` | `seal_room` | `east_approach` | `path` | East Pillar Approach Entrance | open maintenance path | `[]` | `true / true` |
| `c26` | `east_approach` | `ward_east` | `path` | East Pillar Branch | open maintenance path | `[]` | `true / true` |
| `c27` | `inner_hall` | `side_garden` | `path` | Rest Garden Entrance | open footpath | `[]` | `true / true` |
| `c28` | `side_garden` | `wash_court` | `path` | Wash Branch | open footpath | `[]` | `true / true` |
| `c29` | `side_garden` | `stone_passage` | `path` | Garden Material Door | side path back to the vault area | `[]` | `true / true` |

```mermaid
flowchart LR
  G_gate["Gate Court<br/>gate<br/>(-1, 0)"]
  G_exam_lobby["Exam Lobby<br/>exam_lobby<br/>(0, 0)"]
  G_west_hall["West Hall<br/>west_hall<br/>(1, 0)"]
  G_inner_hall["Inner Hall<br/>inner_hall<br/>(2, 0)"]
  G_craft_corridor["Craft Corridor<br/>craft_corridor<br/>(3, 0)"]
  G_inscribing_desk["Inscribing Desk<br/>inscribing_desk<br/>(4, 0)"]
  G_tool_niche["Tool Niche<br/>tool_niche<br/>(5, -1)"]
  G_stone_passage["Stone Passage<br/>stone_passage<br/>(3, 1)"]
  G_elemental_vault["Elemental Vault<br/>elemental_vault<br/>(4, 1)"]
  G_advanced_vault["Advanced Vault<br/>advanced_vault<br/>(5, 1)"]
  G_judging_desk["Judging Desk<br/>judging_desk<br/>(1, -1)"]
  G_archive_passage["Archive Passage<br/>archive_passage<br/>(2, -1)"]
  G_manual_pavilion["Manual Pavilion<br/>manual_pavilion<br/>(3, -1)"]
  G_rear_walk["Rear Walk<br/>rear_walk<br/>(4, -1)"]
  G_array_approach["Array Approach<br/>array_approach<br/>(4, -2)"]
  G_formation_yard["Formation Yard<br/>formation_yard<br/>(5, -2)"]
  G_clean_corridor["Isolation Side Corridor West Segment<br/>clean_corridor<br/>(6, 0)"]
  G_isolation_gallery["Isolation Side Corridor East Segment<br/>isolation_gallery<br/>(7, 0)"]
  G_seal_room["Seal Room<br/>seal_room<br/>(8, 0)"]
  G_ward_west["West Ward Pillar Position<br/>ward_west<br/>(7, 1)"]
  G_west_return["West Pillar Return<br/>west_return<br/>(8, 1)"]
  G_east_approach["East Pillar Approach<br/>east_approach<br/>(8, -1)"]
  G_ward_east["East Ward Pillar Position<br/>ward_east<br/>(9, -1)"]
  G_side_garden["Rest Garden<br/>side_garden<br/>(2, 1)"]
  G_wash_court["Wash Court<br/>wash_court<br/>(2, 2)"]
  G_perimeter_wall["South Compound Wall<br/>perimeter_wall<br/>(3, 2)"]
  G_sealed_north["Formation Yard North Wall<br/>sealed_north<br/>(6, -2)"]
  G_gate --- G_exam_lobby
  G_exam_lobby --- G_west_hall
  G_west_hall --- G_inner_hall
  G_west_hall --- G_judging_desk
  G_judging_desk --- G_archive_passage
  G_archive_passage --- G_inner_hall
  G_archive_passage --- G_manual_pavilion
  G_inner_hall --- G_craft_corridor
  G_craft_corridor --- G_inscribing_desk
  G_manual_pavilion --- G_rear_walk
  G_rear_walk --- G_inscribing_desk
  G_rear_walk --- G_array_approach
  G_array_approach --- G_formation_yard
  G_inscribing_desk --- G_tool_niche
  G_craft_corridor --- G_stone_passage
  G_stone_passage --- G_elemental_vault
  G_inscribing_desk --- G_elemental_vault
  G_elemental_vault --- G_advanced_vault
  G_advanced_vault --- G_clean_corridor
  G_clean_corridor --- G_isolation_gallery
  G_isolation_gallery --- G_seal_room
  G_isolation_gallery --- G_ward_west
  G_ward_west --- G_west_return
  G_west_return --- G_seal_room
  G_seal_room --- G_east_approach
  G_east_approach --- G_ward_east
  G_inner_hall --- G_side_garden
  G_side_garden --- G_wash_court
  G_side_garden --- G_stone_passage
```

## Round 2

No additions this round. The full map follows Round 1.

## Round 3

No additions this round. The full map follows Round 1.

## Round 4

No additions this round. The full map follows Round 1.

## Round 5

No additions this round. The full map follows Round 1.
