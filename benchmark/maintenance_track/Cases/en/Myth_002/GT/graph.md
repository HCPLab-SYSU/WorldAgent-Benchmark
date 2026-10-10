# Myth_002: Graph Breakdown

Graph root: `double_stage`, name "Two-Tier Theater", description "front-of-house sightlines, understage scene changes and independent custody spaces", `asset_path: null`.
All three Initial Graphs contain only this root and an empty Connection set.

## Round 1

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| theater | double_stage | front-of-house and audience level | stage, wing, audience passages and control room; cell size 1.6 m | 1.6 | null | upper, front, side, console, rigging_room, service_gallery, control_entry, wing_storage, sound_wall, backstage_wall, left_wing, proscenium, dressing_room, curtain_store, front_aisle, audience_exit, loading_balcony, side_aisle, foyer |
| understage | double_stage | understage working level | personnel stairs, independent carrier positions and a segmented rear-transfer track; cell size 1.6 m | 1.6 | null | side_bottom, crew_landing, control_landing, lower, front_side_port, side_track, lift_fence, control_steps, rear_track, rear_turn, passage, workbench, prop_rack, rear_gate |
| inquiry | double_stage | investigation annex | soundproof inquiry room, examination loop corridor and original-film custody room; cell size 1.6 m | 1.6 | null | public_entry, waiting, records, desk, quiet_buffer, record_vest, interior_hall, scale_prep, lab, supply, wash, archive_wall |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| upper | theater | upper stage | upper end of the front-lift position and the box display spot; the upper camera keeps this identity position | (0, 0) | stage | [] | true / true | Assets/terrain/Myth/stage.json |
| front | theater | audience side | front observation viewpoint; during evidence collection the linked soundproof door set closes the proscenium lower section and the audience-area side door; once closed it is soundproof against the outside, and once open the stage sightline is restored | (2, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| side | theater | side stage | top of the personnel descent; one cannot cross the equipment lift shaft from here | (0, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| console | theater | control room | only one normal entrance at the control vestibule; the selector and the paired start are operated here, and the existing front-lift line and rear-transfer line may also be jogged separately | (1, -1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| rigging_room | theater | rigging room | rigging storage space beside the stage service gallery | (0, -2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| service_gallery | theater | control service gallery | middle passage from the side stage to the control vestibule | (1, -2) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| control_entry | theater | control vestibule | entrance where the control room joins the rear-corridor personnel stairs | (2, -2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| wing_storage | theater | wing prop room | small-prop storage room beside the left wing | (-1, -1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| sound_wall | theater | control partition wall | no direct doorway between the control room and the audience side | (2, -1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| backstage_wall | theater | stage west wall | outer boundary of the wing; provides no extra outside entrance | (-2, 0) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| left_wing | theater | left wing | distribution area from the upper stage to the side stage and curtain room | (-1, 0) | stage | [] | true / true | Assets/terrain/Myth/stage.json |
| proscenium | theater | proscenium front | stepped section between the upper stage and the front observation spot | (1, 0) | stage | [] | true / true | Assets/terrain/Myth/stage.json |
| dressing_room | theater | dressing room | inner actor preparation space; the outer wall has no entrance | (-2, 1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| curtain_store | theater | curtain room | auxiliary room between the left wing and the side aisle | (-1, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| front_aisle | theater | front aisle | personnel road from the foyer to the stage and audience area | (0, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| audience_exit | theater | audience-area vestibule | buffer position from the audience side into the foyer | (1, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| loading_balcony | theater | inner scenery-prep platform | scenery-prep floor beside the curtain room; not an outdoor loading opening | (-2, 2) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| side_aisle | theater | side aisle | another internal personnel route from the foyer to the curtain room | (-1, 2) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| foyer | theater | theater foyer | shared entrance space between the audience level and the investigation annex | (0, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| side_bottom | understage | side-stage stair bottom | lower landing reached by the upper side-stage stairs | (0, -1) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| crew_landing | understage | crew passage | alternative internal route between the two personnel stair groups | (1, -1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| control_landing | understage | control stair bottom | landing descended from the control vestibule | (2, -1) | corridor | ["stairs"] | true / true | Assets/terrain/Myth/corridor.json |
| lower | understage | lower stage | front-lift carrier position and the rear edge of the scenery rack; the independent cart is rear-transferred from here; the front-lift line has a local jog control point | (0, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| front_side_port | understage | front side-port receiving position | horizontal receiving position on the understage front side, the endpoint of the rear line's front-of-house setting; not the same place as the upper display stage; personnel may enter from the side-stage stair bottom | (-1, 0) | platform | ["front_track"] | true / true | Assets/terrain/Myth/platform.json |
| side_track | understage | side-transfer track section | horizontal branch turning off the shared first section of the rear-rolling cart toward the front side port, with a personnel safety strip alongside; does not lead to the freight lift or storage area | (-1, 1) | corridor | ["front_track"] | true / true | Assets/terrain/Myth/corridor.json |
| lift_fence | understage | lift-shaft railing | no traversable floor; personnel cannot cross the shaft opening | (1, 0) | void | ["barrier"] | true / false | Assets/terrain/Myth/void.json |
| control_steps | understage | rear-corridor stair front section | personnel walking section between the control stair bottom and the rear corridor | (2, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| rear_track | understage | rear-transfer track first section | shared first section and divergence of the rear-rolling-cart line: west through the side-transfer section to the front side port, east through the corner into the rear corridor; independent from the vertical lift line, with a personnel safety strip alongside | (0, 1) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| rear_turn | understage | rear-transfer track corner | turning section before the cart enters the rear corridor | (1, 1) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| passage | understage | rear corridor | working corridor through which the rear-transfer track passes; the rear camera is initially placed here; the rear-transfer line has a local jog control point where the operator can move the box/cart section by section | (2, 1) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| workbench | understage | crew side bench | personnel maintenance area beside the track; the rear wheel connects to the storage-area maintenance passage | (0, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| prop_rack | understage | fixed scenery rack | fixed barrier placed along the rear-transfer route; the cart cannot cut through the rack | (1, 2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| rear_gate | understage | rear-transfer door front section | door-side floor at the end of the rear corridor; the storage area is not yet open | (2, 2) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| public_entry | inquiry | annex vestibule | enters the investigation annex from the theater foyer | (0, -1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| waiting | inquiry | waiting area | space where visitors wait outside the inquiry room | (1, -1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| records | inquiry | records room | custody location for the original film, original pages and the final-round evidence cabinet | (2, -1) | archive | [] | true / true | Assets/terrain/Myth/archive.json |
| desk | inquiry | inquiry room | independent evidence-collection and inference-sorting room; the linked soundproof door set covers both the inquiry inner door and the inquiry south door; once closed there is no other entrance or exit | (0, 0) | study | [] | true / true | Assets/terrain/Myth/study.json |
| quiet_buffer | inquiry | inquiry vestibule | closed for soundproofing during questioning; sound does not pass to the audience side | (1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| record_vest | inquiry | record vestibule | handover passage between the original-film custody room and the examination area | (2, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| interior_hall | inquiry | annex inner corridor | road from the inquiry room south door to the inspection preparation bench | (0, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| scale_prep | inquiry | inspection preparation bench | placement spot for the two boxes before they enter the twin-scale room | (1, 1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| lab | inquiry | examination room | twin-scale cross-measurement bench; equipment enters from the preparation bench | (2, 1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| supply | inquiry | examination supply room | auxiliary equipment space beside the inner corridor | (0, 2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| wash | inquiry | wash room | alternative service route of the examination room | (1, 2) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| archive_wall | inquiry | annex outer wall | boundary without a doorway; does not lead to the backstage storage | (2, 2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| upper_proscenium | upper | proscenium | stairs | proscenium upper section | enters the proscenium front from the box display spot | [] | true / true |
| proscenium_front | proscenium | front | stairs | proscenium lower section | soundproof doorway at the foot of the steps, linked with the audience-area side door; controlled by the state.setting of front_inquiry_door, impassable when closed | ["front_inquiry_door"] | true / true |
| front_exit | front | audience_exit | door | audience-area side door | soundproof doorway from the audience side to the vestibule; controlled by the state.setting of front_inquiry_door, impassable when closed | ["front_inquiry_door"] | true / true |
| exit_foyer | audience_exit | foyer | road | foyer east road | audience vestibule to foyer | [] | true / true |
| foyer_front_aisle | foyer | front_aisle | road | front aisle south section | theater foyer connects to the front aisle | [] | true / true |
| aisle_proscenium | front_aisle | proscenium | road | front aisle east branch | connects to the proscenium front | [] | true / true |
| aisle_upper | front_aisle | upper | stairs | front aisle steps | reachable from the front aisle to the upper stage | [] | true / true |
| foyer_side_aisle | foyer | side_aisle | road | foyer west road | connects to the inner side aisle | [] | true / true |
| side_curtain | side_aisle | curtain_store | door | curtain-room south door | alternative personnel route from the foyer to the wing | [] | true / true |
| curtain_wing | curtain_store | left_wing | door | curtain-room north door | curtain room connects to the left wing | [] | true / true |
| upper_wing | upper | left_wing | door | wing door | upper stage connects to the wing | [] | true / true |
| wing_side | left_wing | side | road | side-stage passage | wing to the top of the personnel stairs | [] | true / true |
| wing_storage_door | left_wing | wing_storage | door | prop-room door | auxiliary route inside the wing | [] | true / true |
| storage_rigging | wing_storage | rigging_room | door | rigging-room side door | prop room to rigging room | [] | true / true |
| rigging_gallery | rigging_room | service_gallery | door | rigging-room gallery door | another access point of the service gallery | [] | true / true |
| side_gallery | side | service_gallery | road | control service gallery first section | circulation from the side stage toward the control room | [] | true / true |
| gallery_control_entry | service_gallery | control_entry | road | control service gallery last section | reaches the control vestibule | [] | true / true |
| entry_console | control_entry | console | door | control-room door | normal entrance to the room containing the selector | [] | true / true |
| curtain_dressing | curtain_store | dressing_room | door | dressing-room door | leads only to the inner actor preparation room | [] | true / true |
| curtain_loading | curtain_store | loading_balcony | door | scenery-prep platform door | internal temporary storage route | [] | true / true |
| side_loading | side_aisle | loading_balcony | road | scenery-prep side path | side aisle enters the inner scenery-prep platform | [] | true / true |
| side_lower_entry | side | side_bottom | detail | side-stage stairs | personnel route between levels; hand-carried equipment may come along | ["person_route"] | true / true |
| side_bottom_lower | side_bottom | lower | door | lower-stage side door | the bottom of the stairs reaches the floor beside the lift position | [] | true / true |
| stage_lift | lower | upper | lift | stage-surface lift opening | vertical passage of the independent front-lift carrier; people and rear-rolling carts may not ride | ["stage_lift", "equipment_only"] | true / true |
| side_crew | side_bottom | crew_landing | road | crew first section | personnel route bypassing the lift shaft | ["person_route"] | true / true |
| crew_control | crew_landing | control_landing | road | crew last section | passage between the two stair bottoms | ["person_route"] | true / true |
| control_floor_stairs | control_entry | control_landing | detail | control rear stairs | personnel stairs from the control vestibule to the understage | ["person_route"] | true / true |
| landing_steps | control_landing | control_steps | stairs | rear-corridor stair section | descends along the stair section to before the rear corridor | ["person_route"] | true / true |
| steps_passage | control_steps | passage | road | rear-corridor personnel entrance | joins the equipment rear-transfer line without crossing the lift shaft | [] | true / true |
| lower_rear_track | lower | rear_track | road | rear transfer first section | independent rear-transfer track with a personnel safety strip alongside | ["rear_track"] | true / true |
| track_rear_turn | rear_track | rear_turn | road | rear-transfer turning section | the cart alone reaches the corner section by section | ["rear_track"] | true / true |
| turn_passage | rear_turn | passage | road | rear-transfer corridor-entering section | the cart enters the rear corridor from the corner | ["rear_track"] | true / true |
| passage_rear_gate | passage | rear_gate | road | rear-corridor last section | reaches the door-side floor before the not-yet-open storage area | ["rear_track"] | true / true |
| track_side_branch | rear_track | side_track | road | front side-transfer branch | the front-of-house direction of the rear-rolling-cart line; in independent jog mode the cart may traverse this branch section by section | ["front_track"] | true / true |
| side_track_port | side_track | front_side_port | road | front side-transfer last section | reaches the front side-port receiving position horizontally, without rising to the display stage | ["front_track"] | true / true |
| side_bottom_port | side_bottom | front_side_port | door | side-port personnel door | personnel enter the receiving position from the stair bottom; carts do not use the personnel stairs | ["person_route"] | true / true |
| track_workbench | rear_track | workbench | door | crew side-bench entrance | for personnel and hand-carried equipment; carts do not pass | ["person_route"] | true / true |
| foyer_inquiry | foyer | public_entry | detail | annex entrance | actual threshold between the foyer and the investigation annex | [] | true / true |
| entry_waiting | public_entry | waiting | road | annex vestibule road | enters the waiting area | [] | true / true |
| waiting_buffer | waiting | quiet_buffer | door | inquiry outer door | outer door from the waiting area to the soundproof buffer vestibule; does not replace closing the inquiry room's own two openings | [] | true / true |
| buffer_desk | quiet_buffer | desk | door | inquiry inner door | inquiry room north opening, linked with the south door; controlled by the state.setting of inquiry_door, impassable when closed | ["inquiry_door"] | true / true |
| buffer_record_vest | quiet_buffer | record_vest | road | record vestibule first section | inspection can be delivered without passing through the inquiry room | [] | true / true |
| vest_records | record_vest | records | door | records-room door | original-film custody entrance | [] | true / true |
| desk_interior_hall | desk | interior_hall | door | inquiry south door | inquiry room south opening, linked with the inner door; controlled by the state.setting of inquiry_door, impassable when closed | ["inquiry_door"] | true / true |
| hall_scale_prep | interior_hall | scale_prep | road | inspection inner corridor | reaches the box preparation bench | [] | true / true |
| prep_lab | scale_prep | lab | door | twin-scale room door | preparation bench to the two independent scales | [] | true / true |
| prep_vest | scale_prep | record_vest | road | record-examination connecting corridor | normal walking section between the original film and the weighing area | [] | true / true |
| lab_vest | lab | record_vest | door | examination side door | the twin-scale room's other normal entrance | [] | true / true |
| hall_supply | interior_hall | supply | door | supply-room door | examination auxiliary route | [] | true / true |
| supply_wash | supply | wash | door | wash-room inner door | supplies to the washing area | [] | true / true |
| wash_lab | wash | lab | door | wash side door | examination room south service entrance | [] | true / true |
| buffer_prep | quiet_buffer | scale_prep | road | annex central corridor | inquiry vestibule leads directly to the inspection preparation area | [] | true / true |

```mermaid
flowchart LR
 subgraph theater["front-of-house and audience level"]
 upper{{"upper stage<br/>upper<br/>(0, 0)"}}
 front{{"audience side<br/>front<br/>(2, 0)"}}
 side{{"side stage<br/>side<br/>(0, -1)"}}
 console{{"control room<br/>console<br/>(1, -1)"}}
 rigging_room{{"rigging room<br/>rigging_room<br/>(0, -2)"}}
 service_gallery{{"control service gallery<br/>service_gallery<br/>(1, -2)"}}
 control_entry{{"control vestibule<br/>control_entry<br/>(2, -2)"}}
 wing_storage{{"wing prop room<br/>wing_storage<br/>(-1, -1)"}}
 sound_wall{{"control partition wall<br/>sound_wall<br/>(2, -1)"}}
 backstage_wall{{"stage west wall<br/>backstage_wall<br/>(-2, 0)"}}
 left_wing{{"left wing<br/>left_wing<br/>(-1, 0)"}}
 proscenium{{"proscenium front<br/>proscenium<br/>(1, 0)"}}
 dressing_room{{"dressing room<br/>dressing_room<br/>(-2, 1)"}}
 curtain_store{{"curtain room<br/>curtain_store<br/>(-1, 1)"}}
 front_aisle{{"front aisle<br/>front_aisle<br/>(0, 1)"}}
 audience_exit{{"audience-area vestibule<br/>audience_exit<br/>(1, 1)"}}
 loading_balcony{{"inner scenery-prep platform<br/>loading_balcony<br/>(-2, 2)"}}
 side_aisle{{"side aisle<br/>side_aisle<br/>(-1, 2)"}}
 foyer{{"theater foyer<br/>foyer<br/>(0, 2)"}}
 end
 subgraph understage["understage working level"]
 side_bottom{{"side-stage stair bottom<br/>side_bottom<br/>(0, -1)"}}
 crew_landing{{"crew passage<br/>crew_landing<br/>(1, -1)"}}
 control_landing{{"control stair bottom<br/>control_landing<br/>(2, -1)"}}
 lower{{"lower stage<br/>lower<br/>(0, 0)"}}
 front_side_port{{"front side-port receiving position<br/>front_side_port<br/>(-1, 0)"}}
 side_track{{"side-transfer track section<br/>side_track<br/>(-1, 1)"}}
 lift_fence{{"lift-shaft railing<br/>lift_fence<br/>(1, 0)"}}
 control_steps{{"rear-corridor stair front section<br/>control_steps<br/>(2, 0)"}}
 rear_track{{"rear-transfer track first section<br/>rear_track<br/>(0, 1)"}}
 rear_turn{{"rear-transfer track corner<br/>rear_turn<br/>(1, 1)"}}
 passage{{"rear corridor<br/>passage<br/>(2, 1)"}}
 workbench{{"crew side bench<br/>workbench<br/>(0, 2)"}}
 prop_rack{{"fixed scenery rack<br/>prop_rack<br/>(1, 2)"}}
 rear_gate{{"rear-transfer door front section<br/>rear_gate<br/>(2, 2)"}}
 end
 subgraph inquiry["investigation annex"]
 public_entry{{"annex vestibule<br/>public_entry<br/>(0, -1)"}}
 waiting{{"waiting area<br/>waiting<br/>(1, -1)"}}
 records{{"records room<br/>records<br/>(2, -1)"}}
 desk{{"inquiry room<br/>desk<br/>(0, 0)"}}
 quiet_buffer{{"inquiry vestibule<br/>quiet_buffer<br/>(1, 0)"}}
 record_vest{{"record vestibule<br/>record_vest<br/>(2, 0)"}}
 interior_hall{{"annex inner corridor<br/>interior_hall<br/>(0, 1)"}}
 scale_prep{{"inspection preparation bench<br/>scale_prep<br/>(1, 1)"}}
 lab{{"examination room<br/>lab<br/>(2, 1)"}}
 supply{{"examination supply room<br/>supply<br/>(0, 2)"}}
 wash{{"wash room<br/>wash<br/>(1, 2)"}}
 archive_wall{{"annex outer wall<br/>archive_wall<br/>(2, 2)"}}
 end
 upper ---|stairs| proscenium
 proscenium ---|stairs| front
 front ---|door| audience_exit
 audience_exit ---|road| foyer
 foyer ---|road| front_aisle
 front_aisle ---|road| proscenium
 front_aisle ---|stairs| upper
 foyer ---|road| side_aisle
 side_aisle ---|door| curtain_store
 curtain_store ---|door| left_wing
 upper ---|door| left_wing
 left_wing ---|road| side
 left_wing ---|door| wing_storage
 wing_storage ---|door| rigging_room
 rigging_room ---|door| service_gallery
 side ---|road| service_gallery
 service_gallery ---|road| control_entry
 control_entry ---|door| console
 curtain_store ---|door| dressing_room
 curtain_store ---|door| loading_balcony
 side_aisle ---|road| loading_balcony
 side ---|detail| side_bottom
 side_bottom ---|door| lower
 lower ---|lift| upper
 side_bottom ---|road| crew_landing
 crew_landing ---|road| control_landing
 control_entry ---|detail| control_landing
 control_landing ---|stairs| control_steps
 control_steps ---|road| passage
 lower ---|road| rear_track
 rear_track ---|road| rear_turn
 rear_turn ---|road| passage
 passage ---|road| rear_gate
 rear_track ---|road| side_track
 side_track ---|road| front_side_port
 side_bottom ---|door| front_side_port
 rear_track ---|door| workbench
 foyer ---|detail| public_entry
 public_entry ---|road| waiting
 waiting ---|door| quiet_buffer
 quiet_buffer ---|door| desk
 quiet_buffer ---|road| record_vest
 record_vest ---|door| records
 desk ---|door| interior_hall
 interior_hall ---|road| scale_prep
 scale_prep ---|door| lab
 scale_prep ---|road| record_vest
 lab ---|door| record_vest
 interior_hall ---|door| supply
 supply ---|door| wash
 wash ---|door| lab
 quiet_buffer ---|road| scale_prep
```


Map control and sightlines: `front_inquiry_door` is the linked soundproof door set of the audience side's two openings, controlling `proscenium_front` and `front_exit`; `inquiry_door` is the linked soundproof door set of the inquiry room's two openings, controlling `buffer_desk` and `desk_interior_hall`. Both door sets are fixed in their respective evidence areas, and their `state.setting` is the unified open/closed state: passage is allowed only when it is `open` and the road itself is enterable; when `closed` both openings are soundproof and impassable at the same time; no separate open/closed state is stored again in the Connection. After questioning is complete, the door must be opened first before leaving; the audience side must also be opened in later experiments to restore the front sightline.

The rear-rolling cart shares `lower → rear_track`; the front-of-house direction continues to `side_track → front_side_port`, and the rear-corridor direction continues to `rear_turn → passage → rear_gate`, with Round 4 further connecting the freight lift and storage area. Both horizontal branches have a personnel safety strip; the cart may travel only along its own horizontal track and cannot take a personnel stair or vertical lift opening as a shortcut. The control room's paired start drives the rear line according to the selector's setting while also driving the independent front-lift line; a maintenance independent jog controls existing lines separately and is not the same as starting the paired drive, nor does a selector test turn replace an actual box/cart displacement. Round 3's and Round 6's observations both use the rear-corridor branch. When `front` is open one can see the front of the upper-stage box, and a lit gauze hides the understage rear-rolling platform; the observation position at the rear edge of `lower` can distinguish the front carrier position rising from the rear cart leaving, but does not mean one can see through the freight lift or the storeroom.

## Round 2

First-level blocks, second-level cells, Connections: no additions this round.
```mermaid
flowchart LR
 subgraph inquiry["investigation annex (existing)"]
 L{{"examination room (existing)<br/>lab<br/>(2, 1)"}}
 V{{"record vestibule (existing)<br/>record_vest<br/>(2, 0)"}}
 R{{"records room (existing)<br/>records<br/>(2, -1)"}}
 end
 L ---|door| V
 V ---|door| R
```

## Round 3

First-level blocks, second-level cells, Connections: no additions this round.
```mermaid
flowchart LR
 subgraph theater["front-of-house and audience level (existing)"]
 U{{"upper stage (existing)<br/>upper<br/>(0, 0)"}}
 end
 subgraph understage["understage working level (existing)"]
 L{{"lower stage (existing)<br/>lower<br/>(0, 0)"}}
 T{{"rear-transfer track first section (existing)<br/>rear_track<br/>(0, 1)"}}
 R{{"rear-transfer track corner (existing)<br/>rear_turn<br/>(1, 1)"}}
 P{{"rear corridor (existing)<br/>passage<br/>(2, 1)"}}
 end
 L ---|lift| U
 L ---|road| T
 T ---|road| R
 R ---|road| P
```

## Round 4

| First-level block ID | Graph root ID | Name | Description | `cell_size` | `asset_path` | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| scenery | double_stage | old scenery storage area | freight-lift convergence point, straight transfer corridor and a physically bounded storage area; cell size 1.6 m | 1.6 | null | freight_entry, freight, store_entry, store, maintenance_landing, freight_wall, rack_lane, east_stack, packing, fire_wall, rack_south, outer_wall |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate `(q, r)` | `terrain` | `tags` | `visible / enterable` | `asset_path` |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| freight_entry | scenery | freight-lift entry section | the first track section outside the rear-transfer door | (0, 0) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| freight | scenery | freight-lift room | goods and maintenance personnel routes converge here; the rear camera covers the convergence point and the straight store door | (1, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| store_entry | scenery | scenery transfer corridor | straight road between the freight-lift room and the store door; the store door and evidence bench are visible along it | (2, 0) | corridor | ["rear_track"] | true / true | Assets/terrain/Myth/corridor.json |
| store | scenery | old scenery store | the No. 17 red box is on the evidence bench inside the door facing the transfer corridor | (3, 0) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| maintenance_landing | scenery | maintenance passage landing | personnel passage from the crew side bench; entering the storeroom still requires passing the freight-lift room | (0, 1) | corridor | ["person_route"] | true / true | Assets/terrain/Myth/corridor.json |
| freight_wall | scenery | freight-lift side partition wall | prevents maintenance personnel from bypassing the recording convergence point into the storage area | (1, 1) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| rack_lane | scenery | scenery-rack aisle | complete between-rack road on one side of the storeroom; the entrance is still after the transfer corridor | (2, 1) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| east_stack | scenery | east scenery position | working floor in the store holding scenery; no outer door | (3, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| packing | scenery | maintenance rest spot | paved space beside the maintenance passage; does not connect to the in-store scenery-rack aisle | (0, 2) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| fire_wall | scenery | fire partition wall | complete partition wall between the maintenance rest spot and the scenery rack | (1, 2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |
| rack_south | scenery | south scenery-rack position | working position at the end of the scenery-rack aisle | (2, 2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| outer_wall | scenery | storage-area outer wall | no external route at the rear; evidence cannot be planted from here | (3, 2) | wall | ["barrier"] | true / false | Assets/terrain/Myth/wall.json |

| Connection ID | `a_id` | `b_id` | `form` | Name | Description | `tags` | `visible / enterable` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| rear_gate_freight_entry | rear_gate | freight_entry | detail | rear-corridor freight-lift door | the rear-transfer threshold opened this round; connects only to the freight-lift entry section | ["rear_track"] | true / true |
| freight_entry_center | freight_entry | freight | road | freight-lift entry section | the rear-transfer line enters the monitored convergence point | ["rear_track"] | true / true |
| freight_store_entry | freight | store_entry | road | scenery transfer first section | first segment of the straight corridor | ["rear_track"] | true / true |
| store_entry_room | store_entry | store | road | scenery transfer last section | reaches the evidence bench through the store door; the corridor cannot be skipped | ["rear_track"] | true / true |
| workbench_maintenance | workbench | maintenance_landing | detail | personnel maintenance passage | only personnel and hand-carried equipment may pass; carts may not | ["person_route"] | true / true |
| maintenance_freight | maintenance_landing | freight | stairs | freight-lift maintenance stairs | maintenance personnel reach the same recording convergence point | ["person_route"] | true / true |
| maintenance_packing | maintenance_landing | packing | door | maintenance rest-spot door | dead-end auxiliary space with no hidden door into the storage area | [] | true / true |
| entry_rack_lane | store_entry | rack_lane | door | between-rack side door | in-store branch usable only after passing the freight-lift convergence point | [] | true / true |
| store_east_stack | store | east_stack | door | in-store east door | evidence bench leads to the east scenery position | [] | true / true |
| rack_east | rack_lane | east_stack | road | scenery-rack cross aisle | in-store alternative route | [] | true / true |
| rack_south_lane | rack_lane | rack_south | road | scenery-rack last section | in-store south working section | [] | true / true |
| east_south_stack | east_stack | rack_south | road | scenery-rack south corner | in-store loop that does not reach the outer wall | [] | true / true |

```mermaid
flowchart LR
 subgraph understage["understage working level (existing)"]
 P{{"rear-transfer door front section (existing)<br/>rear_gate<br/>(2, 2)"}}
 L{{"crew side bench (existing)<br/>workbench<br/>(0, 2)"}}
 end
 subgraph scenery["old scenery storage area"]
 E{{"freight-lift entry section<br/>freight_entry<br/>(0, 0)"}}
 F{{"freight-lift room<br/>freight<br/>(1, 0)"}}
 V{{"scenery transfer corridor<br/>store_entry<br/>(2, 0)"}}
 S{{"old scenery store<br/>store<br/>(3, 0)"}}
 M{{"maintenance passage landing<br/>maintenance_landing<br/>(0, 1)"}}
 W{{"freight-lift side partition wall<br/>freight_wall<br/>(1, 1)"}}
 R{{"scenery-rack aisle<br/>rack_lane<br/>(2, 1)"}}
 X{{"east scenery position<br/>east_stack<br/>(3, 1)"}}
 K{{"maintenance rest spot<br/>packing<br/>(0, 2)"}}
 B{{"fire partition wall<br/>fire_wall<br/>(1, 2)"}}
 N{{"south scenery-rack position<br/>rack_south<br/>(2, 2)"}}
 O{{"storage-area outer wall<br/>outer_wall<br/>(3, 2)"}}
 end
 P ---|detail| E
 E ---|road| F
 F ---|road| V
 V ---|road| S
 L ---|detail| M
 M ---|stairs| F
 M ---|door| K
 V ---|door| R
 S ---|door| X
 R ---|road| X
 R ---|road| N
 X ---|road| N
```

## Round 5

First-level blocks, second-level cells, Connections: no additions this round.
```mermaid
flowchart LR
 subgraph theater["front-of-house and audience level (existing)"]
 C{{"control room (existing)<br/>console<br/>(1, -1)"}}
 E{{"control vestibule (existing)<br/>control_entry<br/>(2, -2)"}}
 end
 subgraph understage["understage working level (existing)"]
 L{{"control stair bottom (existing)<br/>control_landing<br/>(2, -1)"}}
 T{{"rear-corridor stair front section (existing)<br/>control_steps<br/>(2, 0)"}}
 P{{"rear corridor (existing)<br/>passage<br/>(2, 1)"}}
 end
 C ---|door| E
 E ---|detail| L
 L ---|stairs| T
 T ---|road| P
```

## Round 6

First-level blocks, second-level cells, Connections: no additions this round.
```mermaid
flowchart LR
 subgraph theater["front-of-house and audience level (existing)"]
 U{{"upper stage (existing)<br/>upper<br/>(0, 0)"}}
 end
 subgraph understage["understage working level (existing)"]
 L{{"lower stage (existing)<br/>lower<br/>(0, 0)"}}
 T{{"rear-transfer track first section (existing)<br/>rear_track<br/>(0, 1)"}}
 R{{"rear-transfer track corner (existing)<br/>rear_turn<br/>(1, 1)"}}
 P{{"rear corridor (existing)<br/>passage<br/>(2, 1)"}}
 G{{"rear-transfer door front section (existing)<br/>rear_gate<br/>(2, 2)"}}
 end
 subgraph scenery["old scenery storage area (existing)"]
 E{{"freight-lift entry section (existing)<br/>freight_entry<br/>(0, 0)"}}
 F{{"freight-lift room (existing)<br/>freight<br/>(1, 0)"}}
 V{{"scenery transfer corridor (existing)<br/>store_entry<br/>(2, 0)"}}
 S{{"old scenery store (existing)<br/>store<br/>(3, 0)"}}
 end
 L ---|lift| U
 L ---|road| T
 T ---|road| R
 R ---|road| P
 P ---|road| G
 G ---|detail| E
 E ---|road| F
 F ---|road| V
 V ---|road| S
```
