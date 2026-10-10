# Myth_005: Graph Breakdown

- Graph root: snowbound_testimony; name: Snowbound Train; description: Independent records, shared plan and responsibility boundaries aboard a sealed train; asset_path: null.
- The three Initials contain only the same empty root, with Item and Logic empty. Easy presets Type, Item and atomic Logic in the round where first needed; Hard presets only Type and Item; Extreme constructs its own. Later rounds do not overwrite earlier-round state.

## Round 1

This round unfolds the complete public skeleton of the seven movable passenger cars. From head to tail they are the workshop, dispatch, crew, sleeper, salon, dining and baggage cars; each has a front end platform, a front aisle section, a middle section, a rear aisle section and a rear end platform, and connecting platforms lie between cars. Rooms are branches beside the aisles; investigation rooms not yet open add their inner cells in a later round, and the public through-passage does not depend on their opening. cell_size is uniformly 1.2 locally, and a cell represents a short corridor segment or a functional zone; cell counts are not equated with seconds. Partitions without a listed passage cannot be crossed; the snow, the locomotive bulkhead, the tail-end bulkhead and the original compartment all have explicit impassable boundaries. The original compartment's only direct door is before the door guarded by Sang Ning, and the inner washroom also has no second exit.

| First-level block ID | Graph root ID | Name | Description | cell_size | asset_path | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | Passenger train consist | Seven cars, connecting platforms, the sealed compartment and impassable boundaries outside the cars | 1.2 | null | workshop_front, workshop_aisle_front, service_passage, workshop_aisle_rear, workshop_rear, link_workshop_dispatch, dispatch_front, dispatch_aisle_front, dispatch_passage, dispatch_aisle_rear, dispatch_rear, link_dispatch_crew, crew_front, crew_aisle_front, crew_passage, crew_aisle_rear, crew_rear, vestibule, sleeper_front, sleeper_aisle_front, corridor, sleeper_aisle_rear, sleeper_rear, link_sleeper_salon, salon_front, salon_aisle_front, salon, salon_aisle_rear, salon_rear, link_salon_dining, dining_front, dining_aisle_front, dining, dining_aisle_rear, dining_rear, link_dining_baggage, baggage_front, baggage_aisle_front, baggage_passage, baggage_aisle_rear, baggage_rear, workshop_locker, workshop_wash, dispatch_equipment, dispatch_clerk, crew_duty, crew_pantry, other_sleeper, compartment, salon_cabinet, salon_window, dining_kitchen, dining_pantry, baggage_locker, baggage_office, sealed_cabin, sealed_wash, snow_workshop_left, snow_workshop_right, snow_dispatch_left, snow_dispatch_right, snow_crew_left, snow_crew_right, snow_sleeper_left, snow_sleeper_right, snow_salon_left, snow_salon_right, snow_dining_left, snow_dining_right, snow_baggage_left, snow_baggage_right, head_bulkhead, tail_bulkhead, snow_head, snow_tail, snow_platform_left, snow_platform_right |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate (q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| workshop_front | train | Workshop front platform | In-car platform ending at the sealed locomotive bulkhead | (-24, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| workshop_aisle_front | train | Workshop front aisle | Passage section outside the tool cabinet room | (-23, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| service_passage | train | Workshop middle aisle | Outside the service room; remains open for through passage | (-22, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| workshop_aisle_rear | train | Workshop rear aisle | Passage section outside the washroom area | (-21, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| workshop_rear | train | Workshop rear platform | Leads to the dispatch car vestibule | (-20, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_workshop_dispatch | train | Workshop \u2013 dispatch vestibule | Sealed vestibule passage between two cars | (-19, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| dispatch_front | train | Dispatch front platform | Connects to the workshop \u2013 dispatch vestibule | (-18, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| dispatch_aisle_front | train | Dispatch front aisle | Passage section outside the equipment area | (-17, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dispatch_passage | train | Dispatch middle aisle | Outside the dispatch room; passing through does not cross the dispatch room | (-16, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dispatch_aisle_rear | train | Dispatch rear aisle | Passage section outside the clerk's desk | (-15, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dispatch_rear | train | Dispatch rear platform | Leads to the crew car vestibule | (-14, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_dispatch_crew | train | Dispatch \u2013 crew vestibule | Sealed vestibule passage between two cars | (-13, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| crew_front | train | Crew front platform | Connects to the dispatch \u2013 crew vestibule | (-12, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| crew_aisle_front | train | Crew front aisle | Passage section outside the duty room | (-11, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| crew_passage | train | Crew middle aisle | Middle passage running through the crew car | (-10, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| crew_aisle_rear | train | Crew rear aisle | Passage section outside the pantry | (-9, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| crew_rear | train | Crew rear platform | Connects to the vestibule holding the original sealing record | (-8, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| vestibule | train | Vestibule | Between the crew and sleeper cars; the original sealing record is at the inner platform and the outer door stays sealed; the check-light repeater at the platform edge receives the same light signal as the area before the compartment door, and does not require someone across the platform to see the other person directly | (-7, 0) | platform | ["check_signal_repeater"] | true / true | Assets/terrain/Myth/platform.json |
| sleeper_front | train | Sleeper front platform | Connects to the crew \u2013 sleeper connecting platform | (-6, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| sleeper_aisle_front | train | Sleeper front aisle | Passage outside other passengers' compartments | (-5, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| corridor | train | Car corridor | Sleeper middle aisle; Qiao Jian's start; the corridor film covers this car's public passage | (-4, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| sleeper_aisle_rear | train | Sleeper rear aisle | Branch section leading to the original compartment door | (-3, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| sleeper_rear | train | Sleeper rear platform | Leads to the salon car vestibule | (-2, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_sleeper_salon | train | Sleeper \u2013 salon vestibule | Sealed vestibule passage between two cars | (-1, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| salon_front | train | Salon front platform | Only car-to-car entrance before the salon | (0, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| salon_aisle_front | train | Salon front area | The open-cabinet alcove and front door are both within the original film's view | (1, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| salon | train | Salon | Central card table and case board; the side-room doors open in this area | (2, 0) | study | [] | true / true | Assets/terrain/Myth/study.json |
| salon_aisle_rear | train | Salon rear area | The window-side alcove and rear door are both within the original film's view | (3, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| salon_rear | train | Salon rear platform | Only car-to-car exit behind the salon | (4, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_salon_dining | train | Salon \u2013 dining vestibule | Sealed vestibule passage between two cars | (5, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| dining_front | train | Dining front platform | Connects to the salon \u2013 dining vestibule | (6, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| dining_aisle_front | train | Dining front aisle | Passage outside the kitchen | (7, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dining | train | Dining car | Central waiting area where the last-round handover cabinet and register are kept | (8, 0) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dining_aisle_rear | train | Dining rear aisle | Passage outside the food storage room | (9, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| dining_rear | train | Dining rear platform | Leads to the baggage car vestibule | (10, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| link_dining_baggage | train | Dining \u2013 baggage vestibule | Sealed vestibule passage between two cars | (11, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| baggage_front | train | Baggage front platform | Connects to the dining \u2013 baggage vestibule | (12, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| baggage_aisle_front | train | Baggage front aisle | Passage outside the private locker | (13, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| baggage_passage | train | Baggage middle aisle | Outside the baggage room; passage does not cross the sealed rack | (14, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| baggage_aisle_rear | train | Baggage rear aisle | Passage outside the baggage duty room | (15, 0) | corridor | [] | true / true | Assets/terrain/Myth/corridor.json |
| baggage_rear | train | Baggage rear platform | Ends at the train tail-end bulkhead | (16, 0) | platform | [] | true / true | Assets/terrain/Myth/platform.json |
| workshop_locker | train | Tool cabinet room | Side room of the workshop car; entered only from the front aisle | (-23, -1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| workshop_wash | train | Workshop washroom area | Side room of the workshop car; no exit outside the car | (-21, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dispatch_equipment | train | Dispatch equipment area | Staff activity area beside the equipment cabinet | (-17, -1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| dispatch_clerk | train | Dispatch desk | Clerk's desk beside the rear aisle | (-15, 1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| crew_duty | train | Crew duty room | Public duty space for crew members | (-11, -1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| crew_pantry | train | Crew pantry | Side room at the rear of the crew car | (-9, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| other_sleeper | train | Other passengers' compartments | Private compartments not permitted to enter; not used as a detour | (-5, -1) | study | [] | true / false | Assets/terrain/Myth/study.json |
| compartment | train | Before the compartment door | Sang Ning and Cheng Shuang's starting point; sealed_access is the only sealed door of the original compartment ahead, and the door seal is reachable from this side; the check-light repeater brightens and darkens in sync with the vestibule, and standing here does not mean entering the room | (-3, 1) | corridor | ["check_signal_repeater"] | true / true | Assets/terrain/Myth/corridor.json |
| salon_cabinet | train | Open-cabinet alcove | The open wall cabinet in the front area and the alcove before it are both captured by the original film | (1, -1) | archive | [] | true / true | Assets/terrain/Myth/archive.json |
| salon_window | train | Window seat | Open alcove in the rear area; no partition to hide behind; visible in the original film | (3, 1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dining_kitchen | train | Kitchen | Separated from the dining area by a wall; only the front-aisle door allows entry or exit | (7, -1) | floor | [] | true / true | Assets/terrain/Myth/floor.json |
| dining_pantry | train | Food storage room | Storage space beside the dining rear aisle | (9, 1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| baggage_locker | train | Private locker area | Opening lockers not authorized; does not connect to the investigation baggage room | (13, -1) | warehouse | [] | true / false | Assets/terrain/Myth/warehouse.json |
| baggage_office | train | Baggage duty room | Public staff space on the tail side | (15, 1) | study | [] | true / true | Assets/terrain/Myth/study.json |
| sealed_cabin | train | Sealed crime compartment | The actual interior where the victim died; only one door leading to the area before it; currently sealed | (-3, 2) | study | [] | true / false | Assets/terrain/Myth/study.json |
| sealed_wash | train | Washroom corner inside the compartment | Attached area inside the crime compartment; no outer door or second exit; sealed together with the scene | (-2, 2) | floor | [] | true / false | Assets/terrain/Myth/floor.json |
| snow_workshop_left | train | Snow left of the workshop car | Snow outside the car wall; windows and outer door sealed | (-23, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_workshop_right | train | Snow right of the workshop car | Snow outside the car wall; cannot go around to other cars | (-21, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_dispatch_left | train | Snow left of the dispatch car | Impassable snow belt outside the car wall | (-17, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_dispatch_right | train | Snow right of the dispatch car | Impassable snow belt outside the car wall | (-15, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_crew_left | train | Snow left of the crew car | Impassable snow belt outside the car wall | (-11, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_crew_right | train | Snow right of the crew car | Impassable snow belt outside the car wall | (-9, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_sleeper_left | train | Snow left of the sleeper car | Window outside private compartments is impassable | (-5, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_sleeper_right | train | Snow outside the crime compartment window | Outer wall of the sealed compartment; window lock and seal remain; no entry or exit | (-3, 3) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_salon_left | train | Snow left of the salon car | Outside the cabinet is a solid car wall, not an exit for hiding | (1, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_salon_right | train | Snow right of the salon car | Window beside the window seat is sealed; does not connect to the snow | (3, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_dining_left | train | Snow left of the dining car | Car wall outside the kitchen cannot be crossed | (7, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_dining_right | train | Snow right of the dining car | Car wall outside the food storage room cannot be crossed | (9, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_baggage_left | train | Snow left of the baggage car | Car wall outside the locker area cannot be crossed | (13, -2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_baggage_right | train | Snow right of the baggage car | Car wall outside the duty room cannot be crossed | (15, 2) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| head_bulkhead | train | Locomotive bulkhead | Sealed head-end car-body boundary; driving and machinery area not open | (-25, 0) | wall | [] | true / false | Assets/terrain/Myth/wall.json |
| tail_bulkhead | train | Tail-end bulkhead | Train tail-end outer door sealed; must not get off | (17, 0) | wall | [] | true / false | Assets/terrain/Myth/wall.json |
| snow_head | train | Snow slope at the head | Impassable boundary outside the head-end car body | (-26, 0) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_tail | train | Snow slope at the tail | Impassable boundary outside the tail-end car body | (18, 0) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_platform_left | train | Snow step left of the vestibule | Snow outside the vestibule left outer door; no getting off while the car is sealed | (-7, -1) | snow | [] | true / false | Assets/terrain/Myth/snow.json |
| snow_platform_right | train | Snow step right of the vestibule | Snow outside the vestibule right outer door; no getting off while the car is sealed | (-7, 1) | snow | [] | true / false | Assets/terrain/Myth/snow.json |

| Connection ID | a_id | b_id | form | Name | Description | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| walk_01 | workshop_front | workshop_aisle_front | road | Workshop front section | Adjacent passage within the same car | [] | true / true |
| walk_02 | workshop_aisle_front | service_passage | road | Workshop front-middle section | Adjacent passage within the same car | [] | true / true |
| walk_03 | service_passage | workshop_aisle_rear | road | Workshop middle-rear section | Adjacent passage within the same car | [] | true / true |
| walk_04 | workshop_aisle_rear | workshop_rear | road | Workshop rear section | Adjacent passage within the same car | [] | true / true |
| walk_05 | workshop_rear | link_workshop_dispatch | door | Workshop rear inner door | Connects only to the sealed vestibule | [] | true / true |
| walk_06 | link_workshop_dispatch | dispatch_front | door | Dispatch front inner door | Connects only to the sealed vestibule | [] | true / true |
| walk_07 | dispatch_front | dispatch_aisle_front | road | Dispatch front section | Adjacent passage within the same car | [] | true / true |
| walk_08 | dispatch_aisle_front | dispatch_passage | road | Dispatch front-middle section | Adjacent passage within the same car | [] | true / true |
| walk_09 | dispatch_passage | dispatch_aisle_rear | road | Dispatch middle-rear section | Adjacent passage within the same car | [] | true / true |
| walk_10 | dispatch_aisle_rear | dispatch_rear | road | Dispatch rear section | Adjacent passage within the same car | [] | true / true |
| walk_11 | dispatch_rear | link_dispatch_crew | door | Dispatch rear inner door | Connects only to the sealed vestibule | [] | true / true |
| walk_12 | link_dispatch_crew | crew_front | door | Crew front inner door | Connects only to the sealed vestibule | [] | true / true |
| walk_13 | crew_front | crew_aisle_front | road | Crew front section | Adjacent passage within the same car | [] | true / true |
| walk_14 | crew_aisle_front | crew_passage | road | Crew front-middle section | Adjacent passage within the same car | [] | true / true |
| walk_15 | crew_passage | crew_aisle_rear | road | Crew middle-rear section | Adjacent passage within the same car | [] | true / true |
| walk_16 | crew_aisle_rear | crew_rear | road | Crew rear section | Adjacent passage within the same car | [] | true / true |
| walk_17 | crew_rear | vestibule | door | Crew rear inner door | Connects only to the inner side of the vestibule | [] | true / true |
| corridor_vestibule | vestibule | sleeper_front | door | Sleeper front inner door | Vestibule outer door not open | [] | true / true |
| walk_19 | sleeper_front | sleeper_aisle_front | road | Sleeper front section | Adjacent passage within the same car | [] | true / true |
| walk_20 | sleeper_aisle_front | corridor | road | Sleeper front-middle section | Adjacent passage within the same car | [] | true / true |
| walk_21 | corridor | sleeper_aisle_rear | road | Sleeper middle-rear section | Adjacent passage within the same car | [] | true / true |
| walk_22 | sleeper_aisle_rear | sleeper_rear | road | Sleeper rear section | Does not pass the sealed compartment | [] | true / true |
| corridor_salon | sleeper_rear | link_sleeper_salon | door | Sleeper rear inner door | Leads to the salon car vestibule | [] | true / true |
| walk_24 | link_sleeper_salon | salon_front | door | Salon front inner door | Front passage covered by the original film | [] | true / true |
| walk_25 | salon_front | salon_aisle_front | road | Salon front section | Fully covered by the original film | [] | true / true |
| walk_26 | salon_aisle_front | salon | road | Salon front-middle section | Fully covered by the original film | [] | true / true |
| walk_27 | salon | salon_aisle_rear | road | Salon middle-rear section | Fully covered by the original film | [] | true / true |
| walk_28 | salon_aisle_rear | salon_rear | road | Salon rear section | Fully covered by the original film | [] | true / true |
| salon_dining | salon_rear | link_salon_dining | door | Salon rear inner door | Leads to the dining car vestibule | [] | true / true |
| walk_30 | link_salon_dining | dining_front | door | Dining front inner door | Leads into the dining car | [] | true / true |
| walk_31 | dining_front | dining_aisle_front | road | Dining front section | Adjacent passage within the same car | [] | true / true |
| walk_32 | dining_aisle_front | dining | road | Dining front-middle section | Adjacent passage within the same car | [] | true / true |
| walk_33 | dining | dining_aisle_rear | road | Dining middle-rear section | Adjacent passage within the same car | [] | true / true |
| walk_34 | dining_aisle_rear | dining_rear | road | Dining rear section | Adjacent passage within the same car | [] | true / true |
| walk_35 | dining_rear | link_dining_baggage | door | Dining rear inner door | Leads to the baggage car vestibule | [] | true / true |
| walk_36 | link_dining_baggage | baggage_front | door | Baggage front inner door | Leads into the baggage car | [] | true / true |
| walk_37 | baggage_front | baggage_aisle_front | road | Baggage front section | Adjacent passage within the same car | [] | true / true |
| walk_38 | baggage_aisle_front | baggage_passage | road | Baggage front-middle section | Adjacent passage within the same car | [] | true / true |
| walk_39 | baggage_passage | baggage_aisle_rear | road | Baggage middle-rear section | Adjacent passage within the same car | [] | true / true |
| walk_40 | baggage_aisle_rear | baggage_rear | road | Baggage rear section | Adjacent passage within the same car | [] | true / true |
| room_01 | workshop_aisle_front | workshop_locker | door | Tool cabinet room door | Independent side-room entrance | [] | true / true |
| room_02 | workshop_aisle_rear | workshop_wash | door | Workshop washroom door | Independent side-room entrance | [] | true / true |
| room_03 | dispatch_aisle_front | dispatch_equipment | door | Equipment area door | Independent side-room entrance | [] | true / true |
| room_04 | dispatch_aisle_rear | dispatch_clerk | door | Dispatch desk door | Independent side-room entrance | [] | true / true |
| room_05 | crew_aisle_front | crew_duty | door | Crew duty room door | Independent side-room entrance | [] | true / true |
| room_06 | crew_aisle_rear | crew_pantry | door | Pantry door | Independent side-room entrance | [] | true / true |
| room_07 | sleeper_aisle_front | other_sleeper | door | Private compartment door | Currently not permitted to enter | [] | true / false |
| compartment_corridor | sleeper_aisle_rear | compartment | road | Branch before the door | Only reaches outside the door; does not pass the seal | [] | true / true |
| room_09 | salon_aisle_front | salon_cabinet | road | Open-cabinet alcove opening | No door partition; visible in the original film | [] | true / true |
| room_10 | salon_aisle_rear | salon_window | road | Window-seat alcove opening | No door partition; visible in the original film | [] | true / true |
| room_11 | dining_aisle_front | dining_kitchen | door | Kitchen door | Sole side-room entrance | [] | true / true |
| room_12 | dining_aisle_rear | dining_pantry | door | Food storage room door | Sole side-room entrance | [] | true / true |
| room_13 | baggage_aisle_front | baggage_locker | door | Private locker area door | Currently not permitted to enter | [] | true / false |
| room_14 | baggage_aisle_rear | baggage_office | door | Baggage duty room door | Independent side-room entrance | [] | true / true |
| sealed_access | compartment | sealed_cabin | door | Sealed door of the original crime compartment | Sealed for the whole case; guarded outside by Sang Ning | [] | true / false |
| sealed_wash_access | sealed_cabin | sealed_wash | door | Washroom door inside the compartment | Inside the sealed room; entry not allowed | [] | true / false |
| wall_01 | workshop_locker | snow_workshop_left | border | Workshop left car wall | Car wall and windows sealed; not a passage | [] | true / false |
| wall_02 | workshop_wash | snow_workshop_right | border | Workshop right car wall | Car wall and windows sealed; not a passage | [] | true / false |
| wall_03 | dispatch_equipment | snow_dispatch_left | border | Dispatch left car wall | Car wall and windows sealed; not a passage | [] | true / false |
| wall_04 | dispatch_clerk | snow_dispatch_right | border | Dispatch right car wall | Car wall and windows sealed; not a passage | [] | true / false |
| wall_05 | crew_duty | snow_crew_left | border | Crew left car wall | Car wall and windows sealed; not a passage | [] | true / false |
| wall_06 | crew_pantry | snow_crew_right | border | Crew right car wall | Car wall and windows sealed; not a passage | [] | true / false |
| wall_07 | other_sleeper | snow_sleeper_left | border | Sleeper left car wall | Windows cannot be used to enter or leave | [] | true / false |
| wall_08 | sealed_cabin | snow_sleeper_right | border | Original compartment outer window | Seal and window lock must not be altered | [] | true / false |
| wall_09 | salon_cabinet | snow_salon_left | border | Salon left car wall | No exit behind the cabinet | [] | true / false |
| wall_10 | salon_window | snow_salon_right | border | Salon right car wall | Windows are not a passage outside the car | [] | true / false |
| wall_11 | dining_kitchen | snow_dining_left | border | Dining left car wall | Kitchen does not connect outside the car | [] | true / false |
| wall_12 | dining_pantry | snow_dining_right | border | Dining right car wall | Storage room does not connect outside the car | [] | true / false |
| wall_13 | baggage_locker | snow_baggage_left | border | Baggage left car wall | Lockers do not connect outside the car | [] | true / false |
| wall_14 | baggage_office | snow_baggage_right | border | Baggage right car wall | Duty room does not connect outside the car | [] | true / false |
| head_door | workshop_front | head_bulkhead | door | Head-end sealed door | No entry to the locomotive or outside the car | [] | true / false |
| head_snow | head_bulkhead | snow_head | border | Head-end outer edge | Impassable boundary | [] | true / false |
| tail_door | baggage_rear | tail_bulkhead | door | Tail-end sealed door | No getting off | [] | true / false |
| tail_snow | tail_bulkhead | snow_tail | border | Tail-end outer edge | Impassable boundary | [] | true / false |
| platform_left_exit | vestibule | snow_platform_left | door | Vestibule left outer door | Closed outer door matching the original sealing record; not a passage between cars | [] | true / false |
| platform_right_exit | vestibule | snow_platform_right | door | Vestibule right outer door | Closed outer door matching the original sealing record; not a passage between cars | [] | true / false |

```mermaid
flowchart LR
 subgraph train ["Passenger train consist"]
  G_workshop_front{{"Workshop front platform<br/>workshop_front<br/>(-24, 0)"}}
  G_workshop_aisle_front{{"Workshop front aisle<br/>workshop_aisle_front<br/>(-23, 0)"}}
  G_service_passage{{"Workshop middle aisle<br/>service_passage<br/>(-22, 0)"}}
  G_workshop_aisle_rear{{"Workshop rear aisle<br/>workshop_aisle_rear<br/>(-21, 0)"}}
  G_workshop_rear{{"Workshop rear platform<br/>workshop_rear<br/>(-20, 0)"}}
  G_link_workshop_dispatch{{"Workshop \u2013 dispatch vestibule<br/>link_workshop_dispatch<br/>(-19, 0)"}}
  G_dispatch_front{{"Dispatch front platform<br/>dispatch_front<br/>(-18, 0)"}}
  G_dispatch_aisle_front{{"Dispatch front aisle<br/>dispatch_aisle_front<br/>(-17, 0)"}}
  G_dispatch_passage{{"Dispatch middle aisle<br/>dispatch_passage<br/>(-16, 0)"}}
  G_dispatch_aisle_rear{{"Dispatch rear aisle<br/>dispatch_aisle_rear<br/>(-15, 0)"}}
  G_dispatch_rear{{"Dispatch rear platform<br/>dispatch_rear<br/>(-14, 0)"}}
  G_link_dispatch_crew{{"Dispatch \u2013 crew vestibule<br/>link_dispatch_crew<br/>(-13, 0)"}}
  G_crew_front{{"Crew front platform<br/>crew_front<br/>(-12, 0)"}}
  G_crew_aisle_front{{"Crew front aisle<br/>crew_aisle_front<br/>(-11, 0)"}}
  G_crew_passage{{"Crew middle aisle<br/>crew_passage<br/>(-10, 0)"}}
  G_crew_aisle_rear{{"Crew rear aisle<br/>crew_aisle_rear<br/>(-9, 0)"}}
  G_crew_rear{{"Crew rear platform<br/>crew_rear<br/>(-8, 0)"}}
  G_vestibule{{"Vestibule<br/>vestibule<br/>(-7, 0)"}}
  G_sleeper_front{{"Sleeper front platform<br/>sleeper_front<br/>(-6, 0)"}}
  G_sleeper_aisle_front{{"Sleeper front aisle<br/>sleeper_aisle_front<br/>(-5, 0)"}}
  G_corridor{{"Car corridor<br/>corridor<br/>(-4, 0)"}}
  G_sleeper_aisle_rear{{"Sleeper rear aisle<br/>sleeper_aisle_rear<br/>(-3, 0)"}}
  G_sleeper_rear{{"Sleeper rear platform<br/>sleeper_rear<br/>(-2, 0)"}}
  G_link_sleeper_salon{{"Sleeper \u2013 salon vestibule<br/>link_sleeper_salon<br/>(-1, 0)"}}
  G_salon_front{{"Salon front platform<br/>salon_front<br/>(0, 0)"}}
  G_salon_aisle_front{{"Salon front area<br/>salon_aisle_front<br/>(1, 0)"}}
  G_salon{{"Salon<br/>salon<br/>(2, 0)"}}
  G_salon_aisle_rear{{"Salon rear area<br/>salon_aisle_rear<br/>(3, 0)"}}
  G_salon_rear{{"Salon rear platform<br/>salon_rear<br/>(4, 0)"}}
  G_link_salon_dining{{"Salon \u2013 dining vestibule<br/>link_salon_dining<br/>(5, 0)"}}
  G_dining_front{{"Dining front platform<br/>dining_front<br/>(6, 0)"}}
  G_dining_aisle_front{{"Dining front aisle<br/>dining_aisle_front<br/>(7, 0)"}}
  G_dining{{"Dining car<br/>dining<br/>(8, 0)"}}
  G_dining_aisle_rear{{"Dining rear aisle<br/>dining_aisle_rear<br/>(9, 0)"}}
  G_dining_rear{{"Dining rear platform<br/>dining_rear<br/>(10, 0)"}}
  G_link_dining_baggage{{"Dining \u2013 baggage vestibule<br/>link_dining_baggage<br/>(11, 0)"}}
  G_baggage_front{{"Baggage front platform<br/>baggage_front<br/>(12, 0)"}}
  G_baggage_aisle_front{{"Baggage front aisle<br/>baggage_aisle_front<br/>(13, 0)"}}
  G_baggage_passage{{"Baggage middle aisle<br/>baggage_passage<br/>(14, 0)"}}
  G_baggage_aisle_rear{{"Baggage rear aisle<br/>baggage_aisle_rear<br/>(15, 0)"}}
  G_baggage_rear{{"Baggage rear platform<br/>baggage_rear<br/>(16, 0)"}}
  G_workshop_locker{{"Tool cabinet room<br/>workshop_locker<br/>(-23, -1)"}}
  G_workshop_wash{{"Workshop washroom area<br/>workshop_wash<br/>(-21, 1)"}}
  G_dispatch_equipment{{"Dispatch equipment area<br/>dispatch_equipment<br/>(-17, -1)"}}
  G_dispatch_clerk{{"Dispatch desk<br/>dispatch_clerk<br/>(-15, 1)"}}
  G_crew_duty{{"Crew duty room<br/>crew_duty<br/>(-11, -1)"}}
  G_crew_pantry{{"Crew pantry<br/>crew_pantry<br/>(-9, 1)"}}
  G_other_sleeper{{"Private compartment<br/>other_sleeper<br/>(-5, -1)"}}
  G_compartment{{"Before the compartment door<br/>compartment<br/>(-3, 1)"}}
  G_salon_cabinet{{"Open-cabinet alcove<br/>salon_cabinet<br/>(1, -1)"}}
  G_salon_window{{"Window seat<br/>salon_window<br/>(3, 1)"}}
  G_dining_kitchen{{"Kitchen<br/>dining_kitchen<br/>(7, -1)"}}
  G_dining_pantry{{"Food storage room<br/>dining_pantry<br/>(9, 1)"}}
  G_baggage_locker{{"Private locker area<br/>baggage_locker<br/>(13, -1)"}}
  G_baggage_office{{"Baggage duty room<br/>baggage_office<br/>(15, 1)"}}
  G_sealed_cabin{{"Sealed crime compartment<br/>sealed_cabin<br/>(-3, 2)"}}
  G_sealed_wash{{"Washroom corner inside the compartment<br/>sealed_wash<br/>(-2, 2)"}}
  G_snow_workshop_left{{"Snow left of the workshop car<br/>snow_workshop_left<br/>(-23, -2)"}}
  G_snow_workshop_right{{"Snow right of the workshop car<br/>snow_workshop_right<br/>(-21, 2)"}}
  G_snow_dispatch_left{{"Snow left of the dispatch car<br/>snow_dispatch_left<br/>(-17, -2)"}}
  G_snow_dispatch_right{{"Snow right of the dispatch car<br/>snow_dispatch_right<br/>(-15, 2)"}}
  G_snow_crew_left{{"Snow left of the crew car<br/>snow_crew_left<br/>(-11, -2)"}}
  G_snow_crew_right{{"Snow right of the crew car<br/>snow_crew_right<br/>(-9, 2)"}}
  G_snow_sleeper_left{{"Snow left of the sleeper car<br/>snow_sleeper_left<br/>(-5, -2)"}}
  G_snow_sleeper_right{{"Snow outside the crime window<br/>snow_sleeper_right<br/>(-3, 3)"}}
  G_snow_salon_left{{"Snow left of the salon car<br/>snow_salon_left<br/>(1, -2)"}}
  G_snow_salon_right{{"Snow right of the salon car<br/>snow_salon_right<br/>(3, 2)"}}
  G_snow_dining_left{{"Snow left of the dining car<br/>snow_dining_left<br/>(7, -2)"}}
  G_snow_dining_right{{"Snow right of the dining car<br/>snow_dining_right<br/>(9, 2)"}}
  G_snow_baggage_left{{"Snow left of the baggage car<br/>snow_baggage_left<br/>(13, -2)"}}
  G_snow_baggage_right{{"Snow right of the baggage car<br/>snow_baggage_right<br/>(15, 2)"}}
  G_head_bulkhead{{"Locomotive bulkhead<br/>head_bulkhead<br/>(-25, 0)"}}
  G_tail_bulkhead{{"Tail-end bulkhead<br/>tail_bulkhead<br/>(17, 0)"}}
  G_snow_head{{"Snow slope at the head<br/>snow_head<br/>(-26, 0)"}}
  G_snow_tail{{"Snow slope at the tail<br/>snow_tail<br/>(18, 0)"}}
  G_snow_platform_left{{"Snow step left of the vestibule<br/>snow_platform_left<br/>(-7, -1)"}}
  G_snow_platform_right{{"Snow step right of the vestibule<br/>snow_platform_right<br/>(-7, 1)"}}
 end
 G_workshop_front ---|road| G_workshop_aisle_front ---|road| G_service_passage ---|road| G_workshop_aisle_rear ---|road| G_workshop_rear
 G_workshop_rear ---|door| G_link_workshop_dispatch ---|door| G_dispatch_front
 G_dispatch_front ---|road| G_dispatch_aisle_front ---|road| G_dispatch_passage ---|road| G_dispatch_aisle_rear ---|road| G_dispatch_rear
 G_dispatch_rear ---|door| G_link_dispatch_crew ---|door| G_crew_front
 G_crew_front ---|road| G_crew_aisle_front ---|road| G_crew_passage ---|road| G_crew_aisle_rear ---|road| G_crew_rear
 G_crew_rear ---|door| G_vestibule ---|door| G_sleeper_front
 G_sleeper_front ---|road| G_sleeper_aisle_front ---|road| G_corridor ---|road| G_sleeper_aisle_rear ---|road| G_sleeper_rear
 G_sleeper_rear ---|door| G_link_sleeper_salon ---|door| G_salon_front
 G_salon_front ---|road| G_salon_aisle_front ---|road| G_salon ---|road| G_salon_aisle_rear ---|road| G_salon_rear
 G_salon_rear ---|door| G_link_salon_dining ---|door| G_dining_front
 G_dining_front ---|road| G_dining_aisle_front ---|road| G_dining ---|road| G_dining_aisle_rear ---|road| G_dining_rear
 G_dining_rear ---|door| G_link_dining_baggage ---|door| G_baggage_front
 G_baggage_front ---|road| G_baggage_aisle_front ---|road| G_baggage_passage ---|road| G_baggage_aisle_rear ---|road| G_baggage_rear
 G_workshop_aisle_front ---|door| G_workshop_locker ---|border| G_snow_workshop_left
 G_workshop_aisle_rear ---|door| G_workshop_wash ---|border| G_snow_workshop_right
 G_dispatch_aisle_front ---|door| G_dispatch_equipment ---|border| G_snow_dispatch_left
 G_dispatch_aisle_rear ---|door| G_dispatch_clerk ---|border| G_snow_dispatch_right
 G_crew_aisle_front ---|door| G_crew_duty ---|border| G_snow_crew_left
 G_crew_aisle_rear ---|door| G_crew_pantry ---|border| G_snow_crew_right
 G_sleeper_aisle_front ---|door| G_other_sleeper ---|border| G_snow_sleeper_left
 G_sleeper_aisle_rear ---|road| G_compartment ---|door| G_sealed_cabin ---|door| G_sealed_wash
 G_sealed_cabin ---|border| G_snow_sleeper_right
 G_salon_aisle_front ---|road| G_salon_cabinet ---|border| G_snow_salon_left
 G_salon_aisle_rear ---|road| G_salon_window ---|border| G_snow_salon_right
 G_dining_aisle_front ---|door| G_dining_kitchen ---|border| G_snow_dining_left
 G_dining_aisle_rear ---|door| G_dining_pantry ---|border| G_snow_dining_right
 G_baggage_aisle_front ---|door| G_baggage_locker ---|border| G_snow_baggage_left
 G_baggage_aisle_rear ---|door| G_baggage_office ---|border| G_snow_baggage_right
 G_workshop_front ---|door| G_head_bulkhead ---|border| G_snow_head
 G_baggage_rear ---|door| G_tail_bulkhead ---|border| G_snow_tail
 G_vestibule ---|door| G_snow_platform_left
 G_vestibule ---|door| G_snow_platform_right
```

## Round 2

The historical salon camera position is above the central card table; the front, middle and rear areas open along the car, and the two alcoves' openings face the public space with no screen or cabinet panel blocking their interiors; its continuous view corresponds to salon_front, salon_aisle_front, salon, salon_aisle_rear, salon_rear, salon_cabinet, salon_window and the faces of the then-closed side-room doors on both sides of the center. Side rooms not yet open are not part of the filmed interior space. The original reel is now kept and inspected at the dispatch projection table, and the projection table is not the historical camera position, nor does it rewrite the old picture based on people later entering the salon. The verification desk and the projection table are in the same room and can see the shared projection prompt; reading the original frame still requires actually going to the projection table.

This round opens only the investigation room beside the dispatch car middle aisle, and the through-passage in front and behind has existed all along. The original reel, the viewer and Du Heng are at the projection table; the calibration tape and the receipt carrier are at the verification desk inside the door, and the two work positions are in the same dispatch room.

| First-level block ID | Graph root ID | Name | Description | cell_size | asset_path | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | Passenger train consist | Seven cars, connecting platforms, the sealed compartment and impassable boundaries outside the cars | 1.2 | null | dispatch, dispatch_projection, dispatch_rack |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate (q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| dispatch | train | Dispatch room | Verification desk inside the door, holding the independent time-calibration tape and the station receipt receiver; same room as the inner projection table, so the shared projection and roll-up signals are visible | (-16, -1) | archive | ["projection_signal"] | true / true | Assets/terrain/Myth/archive.json |
| dispatch_projection | train | Dispatch projection table | Current viewing point for the original reel viewer and the salon's continuous original film; the shared signal is visible in the same room; this table is not the film's historical camera position and is not a car-to-car passage | (-16, -2) | laboratory | ["projection_signal"] | true / true | Assets/terrain/Myth/laboratory.json |
| dispatch_rack | train | Original reel storage rack | Storage rack inside the dispatch room; no second entrance or exit | (-15, -2) | archive | [] | true / true | Assets/terrain/Myth/archive.json |

| Connection ID | a_id | b_id | form | Name | Description | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| vestibule_dispatch | dispatch_passage | dispatch | door | Dispatch room door | Enters the dispatch room from the middle aisle; does not cross cars | [] | true / true |
| dispatch_projection_access | dispatch | dispatch_projection | road | Projection table inner path | Adjacent work positions in the room | [] | true / true |
| dispatch_rack_access | dispatch_projection | dispatch_rack | road | Storage rack inner path | Dead end in the room; no exit outside the car | [] | true / true |

```mermaid
flowchart LR
 subgraph train ["Passenger train consist"]
  G_dispatch_passage{{"Dispatch car middle aisle (existing)<br/>dispatch_passage<br/>(-16, 0)"}}
  G_dispatch{{"Dispatch room<br/>dispatch<br/>(-16, -1)"}}
  G_dispatch_projection{{"Dispatch projection table<br/>dispatch_projection<br/>(-16, -2)"}}
  G_dispatch_rack{{"Original reel storage rack<br/>dispatch_rack<br/>(-15, -2)"}}
 end
 G_dispatch_passage ---|door| G_dispatch ---|road| G_dispatch_projection ---|road| G_dispatch_rack
```

## Round 3

This round opens the service room beside the workshop car middle aisle. The original alarm seat and the original-strip verification point are in the front area inside the door, and the two no-load fixtures are on the independent test bench; the walking measurement leaves the front area of the original alarm end, follows the in-car corridor past the dispatch and crew cars to before the sleeper door, and need not cross the dispatch room. The two presses continue at the test bench, and they are released only after Cheng Shuang returns to that bench and tells them.

| First-level block ID | Graph root ID | Name | Description | cell_size | asset_path | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | Passenger train consist | Seven cars, connecting platforms, the sealed compartment and impassable boundaries outside the cars | 1.2 | null | service, service_bench, service_parts |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate (q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| service | train | Service room | Front area inside the door where the original alarm seat is, the original strip verification point, and the starting point of the one-way measurement | (-22, -1) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| service_bench | train | No-load test bench | Alarm and lock-handle fixtures side by side; reproduces the local mechanism without impersonating the original outer lock position | (-22, -2) | laboratory | [] | true / true | Assets/terrain/Myth/laboratory.json |
| service_parts | train | Workshop spare parts rack | Storage place of original key B and receipt at the inner dead end of the service room | (-21, -2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |

| Connection ID | a_id | b_id | form | Name | Description | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| dispatch_service | service_passage | service | door | Service room inner door | Connects the workshop middle aisle to the front area of the original alarm end | [] | true / true |
| service_bench_access | service | service_bench | road | Test bench inner path | From the service room front area to the independent no-load fixtures | [] | true / true |
| service_parts_access | service_bench | service_parts | road | Spare parts rack inner path | Dead end in the room; no second entrance or exit | [] | true / true |

```mermaid
flowchart LR
 subgraph train ["Passenger train consist"]
  G_service_passage{{"Workshop car middle aisle (existing)<br/>service_passage<br/>(-22, 0)"}}
  G_service{{"Service room<br/>service<br/>(-22, -1)"}}
  G_service_bench{{"No-load test bench<br/>service_bench<br/>(-22, -2)"}}
  G_service_parts{{"Workshop spare parts rack<br/>service_parts<br/>(-21, -2)"}}
 end
 G_service_passage ---|door| G_service ---|road| G_service_bench ---|road| G_service_parts
```

## Round 4

The baggage car's public corridor is always passable, and this round opens the central investigation baggage room. The three cards, the note, the ribbon and the mailing register are all at the inner inspection table; one cell further in is the same room's sealed rack, which has no rear door, and the third interview group in a later round uses the inspection table.

| First-level block ID | Graph root ID | Name | Description | cell_size | asset_path | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | Passenger train consist | Seven cars, connecting platforms, the sealed compartment and impassable boundaries outside the cars | 1.2 | null | baggage, baggage_table, baggage_racks |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate (q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| baggage | train | Baggage room | Inner area behind an independent door beside the middle aisle; through traffic does not cross this room | (14, -1) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |
| baggage_table | train | Baggage inspection table | Inner table for inspecting original paper and for Wen Zhou's later independent interview; a work-signal repeater at the table edge still shows the light signal after the baggage room door is closed, without carrying other rooms' sound or text | (14, -2) | archive | ["work_signal_repeater"] | true / true | Assets/terrain/Myth/archive.json |
| baggage_racks | train | Baggage sealed rack | Dead end behind the inspection table; no door outside the car | (15, -2) | warehouse | [] | true / true | Assets/terrain/Myth/warehouse.json |

| Connection ID | a_id | b_id | form | Name | Description | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| dining_baggage | baggage_passage | baggage | door | Baggage room inner door | Entered only from the baggage car middle aisle | [] | true / true |
| baggage_table_access | baggage | baggage_table | road | Inspection table inner path | From the door-inner area to the inner work table | [] | true / true |
| baggage_rack_access | baggage_table | baggage_racks | road | Sealed rack inner path | Dead end in the room; no second exit | [] | true / true |

```mermaid
flowchart LR
 subgraph train ["Passenger train consist"]
  G_baggage_passage{{"Baggage car middle aisle (existing)<br/>baggage_passage<br/>(14, 0)"}}
  G_baggage{{"Baggage room<br/>baggage<br/>(14, -1)"}}
  G_baggage_table{{"Baggage inspection table<br/>baggage_table<br/>(14, -2)"}}
  G_baggage_racks{{"Baggage sealed rack<br/>baggage_racks<br/>(15, -2)"}}
 end
 G_baggage_passage ---|door| G_baggage ---|road| G_baggage_table ---|road| G_baggage_racks
```

## Round 5

The signal repeaters at the three tables share a non-verbal prompt loop, and after the west door, east door and baggage room door are closed, each table can still receive the same start or end light prompt; the loop does not carry testimony, images or physical evidence and does not control any door lock or alarm mechanism. The light signal does not require another person to pass through a closed door to deliver it. The sound-insulated solid walls and single doors of the west and east side rooms jointly block conversation, and the baggage inspection table is in an independent room across the dining car.

The corridor original film's historical camera position is in the sleeper rear aisle, and its view covers the branch leading to before the compartment door, the outer lock handle outside the original seal and the order of entry and exit outside the threshold; the side framing does not cover inside the compartment and the washroom corner. This original reel is now inspected at the inner table of the east room and is an independent original separate from the dispatch room's salon reel; inspecting the old picture does not require entering the sealed compartment or returning to the historical camera position.

This round opens the sound-insulated side rooms on both sides of the salon's center. The two rooms each have a door-inner area and an inner table, with only their own door to the salon, no connecting door and no outer-window exit. Gu Lan and Cheng Shuang are at the west table, Zhou Ting and Qiao Jian at the east table, and Du Heng and Wen Zhou at the baggage inspection table. Qiao Jian follows the inner-aisle route baggage table \u2013 west table \u2013 east table \u2013 baggage table carrying the same original plan note, showing each person their own original signature field at each table in turn; the two card-game cards cannot replace this original note. After the note is returned to Du Heng, Qiao Jian returns to the east table, and only then do the three places close their doors and begin the interview. The inner tables and the room doors are split into adjacent cells; whoever opens or closes a door must walk to the door and then return to their group's table.

| First-level block ID | Graph root ID | Name | Description | cell_size | asset_path | New second-level cells this round |
| --- | --- | --- | --- | --- | --- | --- |
| train | snowbound_testimony | Passenger train consist | Seven cars, connecting platforms, the sealed compartment and impassable boundaries outside the cars | 1.2 | null | west_room, west_desk, east_room, east_desk |

| Second-level cell ID | Owning first-level block | Name | Description | Axis coordinate (q, r) | terrain | tags | visible / enterable | asset_path |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| west_room | train | West side room | Inner area of the sound-insulated room; the only entrance is salon_west and there is no connecting door to the east room; when the door is closed the walls and door block conversation | (2, -1) | study | ["sound_insulated"] | true / true | Assets/terrain/Myth/study.json |
| west_desk | train | West room interview table | Inner table for Gu Lan and Cheng Shuang; the signed-out glove evidence is here; after the door closes, this table's shared-signal repeater still shows only the start and end prompts | (2, -2) | study | ["work_signal_repeater"] | true / true | Assets/terrain/Myth/study.json |
| east_room | train | East side room | Inner area of the sound-insulated room; the only entrance is salon_east and there is no connecting door to the west room; when the door is closed the walls and door block conversation | (2, 1) | study | ["sound_insulated"] | true / true | Assets/terrain/Myth/study.json |
| east_desk | train | East room interview table | Inner table for Zhou Ting and Qiao Jian; the independent corridor film and the button are inspected here; after the door closes, this table's shared-signal repeater still shows only the start and end prompts | (2, 2) | study | ["work_signal_repeater"] | true / true | Assets/terrain/Myth/study.json |

| Connection ID | a_id | b_id | form | Name | Description | tags | visible / enterable |
| --- | --- | --- | --- | --- | --- | --- | --- |
| salon_west | salon | west_room | door | West side room door | Independent interview passage | [] | true / true |
| salon_east | salon | east_room | door | East side room door | Independent interview passage | [] | true / true |
| west_desk_access | west_room | west_desk | road | West table inner path | Leads only to the inner table of this room | [] | true / true |
| east_desk_access | east_room | east_desk | road | East table inner path | Leads only to the inner table of this room | [] | true / true |

```mermaid
flowchart LR
 subgraph train ["Passenger train consist"]
  G_salon{{"Salon (existing)<br/>salon<br/>(2, 0)"}}
  G_west{{"West side room<br/>west_room<br/>(2, -1)"}}
  G_east{{"East side room<br/>east_room<br/>(2, 1)"}}
  G_west_desk{{"West interview table<br/>west_desk<br/>(2, -2)"}}
  G_east_desk{{"East interview table<br/>east_desk<br/>(2, 2)"}}
 end
 G_salon ---|door| G_west
 G_salon ---|door| G_east
 G_west ---|road| G_west_desk
 G_east ---|road| G_east_desk
```

## Round 6

This round adds nothing. The diagram below reuses the existing complete segmented passage to show the route by which the handover news returns to before the door, and does not create a shortcut from the dining car directly to before the door.

```mermaid
flowchart LR
 subgraph train ["Passenger train consist (existing)"]
  G_dining{{"Dining car (existing)<br/>dining<br/>(8, 0)"}}
  G_dining_aisle_front{{"Dining front aisle (existing)<br/>dining_aisle_front<br/>(7, 0)"}}
  G_dining_front{{"Dining front platform (existing)<br/>dining_front<br/>(6, 0)"}}
  G_link_salon_dining{{"Salon \u2013 dining vestibule (existing)<br/>link_salon_dining<br/>(5, 0)"}}
  G_salon_rear{{"Salon rear platform (existing)<br/>salon_rear<br/>(4, 0)"}}
  G_salon_aisle_rear{{"Salon rear area (existing)<br/>salon_aisle_rear<br/>(3, 0)"}}
  G_salon{{"Salon (existing)<br/>salon<br/>(2, 0)"}}
  G_salon_aisle_front{{"Salon front area (existing)<br/>salon_aisle_front<br/>(1, 0)"}}
  G_salon_front{{"Salon front platform (existing)<br/>salon_front<br/>(0, 0)"}}
  G_link_sleeper_salon{{"Sleeper \u2013 salon vestibule (existing)<br/>link_sleeper_salon<br/>(-1, 0)"}}
  G_sleeper_rear{{"Sleeper rear platform (existing)<br/>sleeper_rear<br/>(-2, 0)"}}
  G_sleeper_aisle_rear{{"Sleeper rear aisle (existing)<br/>sleeper_aisle_rear<br/>(-3, 0)"}}
  G_compartment{{"Before the compartment door (existing)<br/>compartment<br/>(-3, 1)"}}
 end
 G_dining ---|road| G_dining_aisle_front ---|road| G_dining_front ---|door| G_link_salon_dining ---|door| G_salon_rear ---|road| G_salon_aisle_rear ---|road| G_salon ---|road| G_salon_aisle_front ---|road| G_salon_front ---|door| G_link_sleeper_salon ---|door| G_sleeper_rear ---|road| G_sleeper_aisle_rear ---|road| G_compartment
```
