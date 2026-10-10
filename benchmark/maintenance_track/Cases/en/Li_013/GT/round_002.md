# Round 2 Details

## Round Input

> # Round 2: Crossing the Ice Pass
>
> The advance decision has been registered and the crews have re-formed. Rope crew one first goes to the cross-valley snow trail entrance, clears the blocked snow trail leading to the pass gate so that the connection is actually passable, then records it. The main party and the trail-breaking crew arrive at the ice-pass inner camp one after the other; this place is separate from the pass gate. Camping runs from start to completion; after the completion is recorded, rope crews one and two bring their own rope packs to the near-bank anchors of the two crevasses. They start at the same moment and finish at the same moment; each fixes its rope pack at the near bank, no longer carrying it with the crew, and then each opens the corresponding crevasse for passage. A crevasse without a rope properly rigged must not be crossed first, and both near banks have a route reachable without crossing a crevasse.
>
> Before the storm, the assistant carries medical kit B along the opened crevasse passage to the sheltered ice cave, actually sets the case down, counts one on site and records it; this is not the medical kit in the wreck. At the same time the patrol crew goes to the pass gate and begins guard duty after setting up the sentry post. The whiteout suddenly rises; the main party, the two rope crews and the pass-gate guard crew enter the ice cave one after the other, the assistant waits inside, all detached members rejoin the main party, and sheltering begins. From after the whole party has gathered and begun sheltering until the whiteout has actually passed, no character, crew, carrier or supply may move across cells; the withdrawal movement occurs before sheltering begins, and the resumption movement occurs after the storm has passed.
>
> After the wind rises, the camp snow wall left in the base valley is actually eroded and damaged by the storm. Once the storm has passed and the main party comes back out to the outside-cave path, the team leader confirms and records the snow-wall damage through a radio report from the base-stay observer, who is not part of the outbound rescue party; the base-stay observer remains at the snow-wall site throughout, and the outbound members need not be teleported back to base. The valley-mouth crew then physically rechecks the route inside the ice pass toward the ridge exit and records it at the wreck slope entrance; the two rope crews go again to their respective near banks and recheck the crevasse surfaces with probes, and the radio operator consolidates the two recheck records.
>
> The main party reaches the wreck snow slope, where the team leader discovers the scientific expedition sledge wreck revealed by the blown snow, records the discovery first and then locates it on the map. The medical kit, the signal mirror and a box of wiring parts with spare battery in the wreck are actually recovered one by one into the rescue party; the marker flag is taken from accompanying transport and planted on the wreck slope as evidence, and the discovery and location file is sealed and archived. The radio operator uses the recovered signal mirror to check that the reflection matches the earlier ridge signal bearing. With both crevasses crossable and the bearing reconfirmed, the team leader records the decision to advance to the ridge; the three outbound recheck crews re-form at the wreck slope.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Carry over the previous round's full Data and state; do not reset already built facilities, holding relations or records. There are no cross-round event-chain nodes carried over this round.

Each actual write changes only one field of one object; a collective event over multiple objects of the same kind must be triggered object by object, and must not be replaced by a single fabricated summary record. On-site state change, on-site arrival and after-the-fact recording are independent events. An arrival E may contain several adjacent moves, and the actual position of carriers and riders is determined by the holder chain. Nodes within a chain are strictly ordered; a single trigger must not serve both as arrival and as on-site work.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E045` | Rope crew one reaches the cross-valley snow trail entrance (snow_entry) along existing passable adjacent sections | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Rope crew one clears the entrance-to-pass-gate snow trail | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Rope crew one records that the snow trail is passable | `E047.1` | `E047.1` → `E047.1` |
| `E048` | The rescue party reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Rope crew one reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | `E049.1` | `E049.1` → `E049.1` |
| `E050` | The main party begins camping at the ice-pass interior | `E050.1` → `E050.2` | `E050.1` → `E050.2` |
| `E051` | The main party records the completion of camping at the ice-pass interior | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Rope crew one reaches the crevasse one near-bank anchor (near_one) along existing passable adjacent sections | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Rope crew two reaches the crevasse two near-bank anchor (near_two) along existing passable adjacent sections | `E053.1` | `E053.1` → `E053.1` |
| `E054` | The corresponding rope crew begins rigging Rope Pack One (two coils) | `E054.1` → `E054.2` | `E054.1` → `E054.2` |
| `E055` | The corresponding rope crew fixes the installed rope pack at the near-bank anchor | `E055.1` | `E055.1` → `E055.1` |
| `E056` | The corresponding rope crew confirms rigging completion and opens the corresponding crevasse | `E056.1` | `E056.1` → `E056.1` |
| `E057` | The corresponding rope crew begins rigging Rope Pack Two (two coils) | `E057.1` → `E057.2` | `E057.1` → `E057.2` |
| `E058` | The corresponding rope crew fixes the installed rope pack at the near-bank anchor | `E058.1` | `E058.1` → `E058.1` |
| `E059` | The corresponding rope crew confirms rigging completion and opens the corresponding crevasse | `E059.1` | `E059.1` → `E059.1` |
| `E060` | The assistant reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | `E060.1` → `E060.2` → `E060.3` | `E060.1` → `E060.3` |
| `E061` | The patrol crew reaches the pass gate (pass_gate) along existing passable adjacent sections | `E061.1` → `E061.2` → `E061.3` | `E061.1` → `E061.3` |
| `E062` | Whiteout storm arrives | `E062.1` | `E062.1` → `E062.1` |
| `E063` | The rescue party reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Rope crew one reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Rope crew two reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | `E065.1` | `E065.1` → `E065.1` |
| `E066` | The patrol crew reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | `E066.1` | `E066.1` → `E066.1` |
| `E067` | The detached work crews re-form into the main party in the ice cave and the whole party begins sheltering | `E067.1` | `E067.1` → `E067.1` |
| `E068` | The storm erodes the camp snow wall far away in the base valley | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Whiteout storm passes | `E069.1` | `E069.1` → `E069.1` |
| `E070` | The rescue party reaches the outside-cave path (cave_path) along existing passable adjacent sections | `E070.1` | `E070.1` → `E070.1` |
| `E071` | The team leader confirms and records the snow-wall damage through the base-stay observer's radio report | `E071.1` | `E071.1` → `E071.1` |
| `E072` | The valley-mouth survey crew reaches the wreck slope entrance (wreck_path) along existing passable adjacent sections | `E072.1` | `E072.1` → `E072.1` |
| `E073` | The valley-mouth survey crew rechecks the in-pass route from the ice pass to the ridge exit | `E073.1` | `E073.1` → `E073.1` |
| `E074` | The valley-mouth survey crew records the in-pass travel route recheck result | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Rope crew one reaches the corresponding crevasse near-bank anchor (near_one) along existing passable adjacent sections | `E075.1` | `E075.1` → `E075.1` |
| `E076` | The corresponding rope crew rechecks crevasse one's surface with a probe | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Rope crew two reaches the corresponding crevasse near-bank anchor (near_two) along existing passable adjacent sections | `E077.1` | `E077.1` → `E077.1` |
| `E078` | The corresponding rope crew rechecks crevasse two's surface with a probe | `E078.1` | `E078.1` → `E078.1` |
| `E079` | The two crews consolidate and record the two crevasse surface rechecks by radio | `E079.1` | `E079.1` → `E079.1` |
| `E080` | The rescue party reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections | `E080.1` | `E080.1` → `E080.1` |
| `E081` | The team leader discovers on the snow slope the scientific expedition sledge wreck exposed by blown snow | `E081.1` | `E081.1` → `E081.1` |
| `E082` | The team leader records the sledge wreck discovery | `E082.1` | `E082.1` → `E082.1` |
| `E083` | The team leader locates the wreck snow slope on the map | `E083.1` | `E083.1` → `E083.1` |
| `E084` | The team leader recovers the wreck medical kit from the wreck | `E084.1` | `E084.1` → `E084.1` |
| `E085` | The team leader recovers the wreck signal mirror from the wreck | `E085.1` | `E085.1` → `E085.1` |
| `E086` | The team leader recovers the wreck wiring, battery and tool box from the wreck | `E086.1` | `E086.1` → `E086.1` |
| `E087` | The team leader plants the marker flag on the wreck snow slope as evidence | `E087.1` | `E087.1` → `E087.1` |
| `E088` | The team leader merges the wreck discovery and location records and seals them for archiving | `E088.1` | `E088.1` → `E088.1` |
| `E089` | The radio operator uses the recovered signal mirror to confirm it matches the earlier ridge signal bearing | `E089.1` | `E089.1` → `E089.1` |
| `E090` | The team leader records the decision to advance to the ridge | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Rope crew one reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Rope crew two reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections | `E092.1` | `E092.1` → `E092.1` |
| `E093` | The valley-mouth survey crew reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections | `E093.1` | `E093.1` → `E093.1` |
| `E094` | The three outbound recheck crews re-form into the main party at the wreck snow slope | `E094.1` | `E094.1` → `E094.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E045.1` | instant | Rope crew one reaches the cross-valley snow trail entrance (snow_entry) along existing passable adjacent sections | The actual position of rope crew one is the cross-valley snow trail entrance (snow_entry); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA049`: `E040.1` + `E044.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A023` + `A009` + `A012` + `A025` |
| `E046.1` | instant | Rope crew one clears the entrance-to-pass-gate snow trail | The enterable of the snow-trail connection snow_entry_pass_gate changes from false to true | `CA050`: `E045.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A059` + `A023` + `A009` + `A012` + `A025` |
| `E047.1` | instant | Rope crew one records that the snow trail is passable | The record actually writes into the route opening record, retaining entries that remain valid | `CA051`: `E046.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A060` + `A023` + `A031` + `A009` + `A012` + `A025` |
| `E048.1` | instant | The rescue party reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | The actual position of the rescue party is the ice-pass inner camp (pass_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA052`: `E046.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E049.1` | instant | Rope crew one reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | The actual position of rope crew one is the ice-pass inner camp (pass_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA053`: `E047.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A023` + `A009` + `A012` + `A025` |
| `E050.1` | start | The main party begins camping at the ice-pass interior | The ice-pass camp facility actually enters construction | `CA054`: `E048.1` + `E049.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A035` + `A012` + `A061` + `A025` + `A037` |
| `E050.2` | end | The main party finishes camping at the ice-pass interior | The ice-pass camp facility is actually usable | `CA055`: `E050.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A038` + `A012` + `A061` + `A025` + `A037` |
| `E051.1` | instant | The main party records the completion of camping at the ice-pass interior | The camping record is actually on the books; the pass gate and the inner camp are not the same cell | `CA056`: `E050.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A012` + `A039` + `A025` + `A031` |
| `E052.1` | instant | Rope crew one reaches the crevasse one near-bank anchor (near_one) along existing passable adjacent sections | The actual position of rope crew one is the crevasse one near-bank anchor (near_one); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA057`: `E051.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A023` + `A009` + `A012` + `A025` |
| `E053.1` | instant | Rope crew two reaches the crevasse two near-bank anchor (near_two) along existing passable adjacent sections | The actual position of rope crew two is the crevasse two near-bank anchor (near_two); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA058`: `E051.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A024` + `A009` + `A012` + `A025` |
| `E054.1` | start | The corresponding rope crew begins rigging Rope Pack One (two coils) | That rope pack changes from carried to being installed | `CA059`: `E052.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A062` + `A023` + `A004` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E054.2` | end | The corresponding rope crew finishes rigging Rope Pack One (two coils) | That rope pack is actually installed, but passage must still be opened separately | `CA060`: `E054.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A063` + `A023` + `A004` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E055.1` | instant | The corresponding rope crew fixes the installed rope pack at the near-bank anchor | The rope pack's holder changes from the work crew to the corresponding near_one anchor and no longer moves with the crew | `CA061`: `E054.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A064` + `A023` + `A004` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E056.1` | instant | The corresponding rope crew confirms rigging completion and opens the corresponding crevasse | The corresponding crevasse_one cell's enterable changes from false to true | `CA062`: `E055.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A065` + `A023` + `A004` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E057.1` | start | The corresponding rope crew begins rigging Rope Pack Two (two coils) | That rope pack changes from carried to being installed | `CA063`: `E053.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A062` + `A024` + `A005` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E057.2` | end | The corresponding rope crew finishes rigging Rope Pack Two (two coils) | That rope pack is actually installed, but passage must still be opened separately | `CA064`: `E057.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A063` + `A024` + `A005` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E058.1` | instant | The corresponding rope crew fixes the installed rope pack at the near-bank anchor | The rope pack's holder changes from the work crew to the corresponding near_two anchor and no longer moves with the crew | `CA065`: `E057.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A064` + `A024` + `A005` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E059.1` | instant | The corresponding rope crew confirms rigging completion and opens the corresponding crevasse | The corresponding crevasse_two cell's enterable changes from false to true | `CA066`: `E058.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A065` + `A024` + `A005` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E060.1` | instant | The assistant reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | The actual position of the assistant is the sheltered ice cave (ice_cave); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA067`: `E056.1` + `E059.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A014` + `A009` + `A012` + `A025` |
| `E060.2` | instant | The assistant puts the carried medical kit B into the ice cave | Medical kit B actually changes from held by the assistant to held by ice_cave; it is not the not-yet-recovered kit at the wreck | `CA068`: `E060.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A064` + `A014` + `A008` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E060.3` | instant | The assistant counts and records one stored medical kit B in the ice cave | The record actually writes into the ice-cave storage register, retaining entries that remain valid | `CA069`: `E060.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A066` + `A014` + `A008` + `A031` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E061.1` | instant | The patrol crew reaches the pass gate (pass_gate) along existing passable adjacent sections | The actual position of the patrol crew is the pass gate (pass_gate); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA070`: `E051.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A019` + `A009` + `A012` + `A025` |
| `E061.2` | instant | The patrol crew sets up the sentry post at the pass gate | The pass-gate sentry post is actually built | `CA071`: `E061.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A038` + `A019` + `A067` + `A009` + `A037` + `A012` + `A025` |
| `E061.3` | instant | The patrol crew begins guard duty at the set-up post | The pass-gate sentry post changes from built to guarding | `CA072`: `E061.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A068` + `A019` + `A067` + `A009` + `A037` + `A012` + `A025` |
| `E062.1` | instant | Whiteout storm arrives | The storm environment actually enters active | `CA073`: `E060.3` + `E061.3` + `E056.1` + `E059.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A069` + `A070` + `A071` |
| `E063.1` | instant | The rescue party reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | The actual position of the rescue party is the sheltered ice cave (ice_cave); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA074`: `E062.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E064.1` | instant | Rope crew one reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | The actual position of rope crew one is the sheltered ice cave (ice_cave); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA075`: `E062.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A023` + `A009` + `A012` + `A025` |
| `E065.1` | instant | Rope crew two reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | The actual position of rope crew two is the sheltered ice cave (ice_cave); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA076`: `E062.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A024` + `A009` + `A012` + `A025` |
| `E066.1` | instant | The patrol crew reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | The actual position of the patrol crew is the sheltered ice cave (ice_cave); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA077`: `E062.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A019` + `A009` + `A012` + `A025` |
| `E067.1` | instant | The detached work crews re-form into the main party in the ice cave and the whole party begins sheltering | The two rope crews, the patrol crew and the assistant are all in the ice cave and each is held by the main party; the state after this event is the start of the sheltering no-movement window | `CA078`: `E063.1` + `E064.1` + `E065.1` + `E066.1` + `E060.3` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A012` + `A023` + `A024` + `A019` + `A014` + `A025` + `A009` |
| `E068.1` | instant | The storm erodes the camp snow wall far away in the base valley | The snow wall entity actually becomes damaged; this natural-environment action does not require personnel on site | `CA079`: `E062.1` + `E029.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A072` + `A070` + `A052` + `A071` + `A037` |
| `E069.1` | instant | Whiteout storm passes | The storm entity's phase changes to passed, and the sheltering window ends here; this event itself does not move the party | `CA080`: `E067.1` + `E068.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A073` + `A070` + `A071` |
| `E070.1` | instant | The rescue party reaches the outside-cave path (cave_path) along existing passable adjacent sections | The actual position of the rescue party is the outside-cave path (cave_path); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA081`: `E069.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E071.1` | instant | The team leader confirms and records the snow-wall damage through the base-stay observer's radio report | The record actually writes into the storm and snow-wall damage confirmation register, retaining entries that remain valid | `CA082`: `E069.1` + `E068.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A074` + `A002` + `A075` + `A052` + `A031` + `A009` + `A037` + `A012` + `A025` |
| `E072.1` | instant | The valley-mouth survey crew reaches the wreck slope entrance (wreck_path) along existing passable adjacent sections | The actual position of the valley-mouth survey crew is the wreck slope entrance (wreck_path); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA083`: `E070.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A016` + `A009` + `A012` + `A025` |
| `E073.1` | instant | The valley-mouth survey crew rechecks the in-pass route from the ice pass to the ridge exit | It physically patrols the existing in-pass passages to the exit and does not claim to have climbed the ridge before the fixed rope is rigged | `CA084`: `E072.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A001` + `A016` + `A009` + `A012` + `A025` |
| `E074.1` | instant | The valley-mouth survey crew records the in-pass travel route recheck result | The record actually writes into the in-pass route recheck register, retaining entries that remain valid | `CA085`: `E073.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A076` + `A016` + `A031` + `A009` + `A012` + `A025` |
| `E075.1` | instant | Rope crew one reaches the corresponding crevasse near-bank anchor (near_one) along existing passable adjacent sections | The actual position of rope crew one is the corresponding crevasse near-bank anchor (near_one); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA086`: `E074.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A023` + `A009` + `A012` + `A025` |
| `E076.1` | instant | The corresponding rope crew rechecks crevasse one's surface with a probe | A real probe observation trigger is left there | `CA087`: `E075.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A001` + `A023` + `A004` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E077.1` | instant | Rope crew two reaches the corresponding crevasse near-bank anchor (near_two) along existing passable adjacent sections | The actual position of rope crew two is the corresponding crevasse near-bank anchor (near_two); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA088`: `E074.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A024` + `A009` + `A012` + `A025` |
| `E078.1` | instant | The corresponding rope crew rechecks crevasse two's surface with a probe | A real probe observation trigger is left there | `CA089`: `E077.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A001` + `A024` + `A005` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E079.1` | instant | The two crews consolidate and record the two crevasse surface rechecks by radio | The record actually writes into the crevasse probe recheck register, retaining entries that remain valid | `CA090`: `E076.1` + `E078.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A077` + `A015` + `A031` + `A009` + `A012` + `A025` |
| `E080.1` | instant | The rescue party reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections | The actual position of the rescue party is the wreck snow slope (wreck_slope); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA091`: `E079.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E081.1` | instant | The team leader discovers on the snow slope the scientific expedition sledge wreck exposed by blown snow | An on-site discovery trigger is left for the wreck and its three supply items | `CA092`: `E080.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A001` + `A002` + `A078` + `A079` + `A080` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E082.1` | instant | The team leader records the sledge wreck discovery | The record actually writes into the wreck discovery and location file, retaining entries that remain valid | `CA093`: `E081.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A081` + `A002` + `A031` + `A009` + `A012` + `A025` |
| `E083.1` | instant | The team leader locates the wreck snow slope on the map | The map adds the wreck snow slope; without discovery basis it must not be marked in advance | `CA094`: `E082.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A040` + `A002` + `A041` + `A009` + `A042` + `A012` + `A025` |
| `E084.1` | instant | The team leader recovers the wreck medical kit from the wreck | The object actually changes from held by the wreck slope to held by the rescue party | `CA095`: `E083.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A002` + `A078` + `A012` + `A009` + `A011` + `A025` + `A026` + `A027` + `A028` |
| `E085.1` | instant | The team leader recovers the wreck signal mirror from the wreck | The object actually changes from held by the wreck slope to held by the rescue party | `CA096`: `E083.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A002` + `A079` + `A012` + `A009` + `A011` + `A025` + `A026` + `A027` + `A028` |
| `E086.1` | instant | The team leader recovers the wreck wiring, battery and tool box from the wreck | The object actually changes from held by the wreck slope to held by the rescue party | `CA097`: `E083.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A002` + `A080` + `A012` + `A009` + `A011` + `A025` + `A026` + `A027` + `A028` |
| `E087.1` | instant | The team leader plants the marker flag on the wreck snow slope as evidence | The marker flag actually changes from held by the main party to held by wreck_slope | `CA098`: `E083.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A064` + `A002` + `A082` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E088.1` | instant | The team leader merges the wreck discovery and location records and seals them for archiving | The record actually writes into the wreck discovery and location file, retaining entries that remain valid | `CA099`: `E087.1` + `E082.1` + `E083.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A081` + `A002` + `A031` + `A009` + `A012` + `A025` |
| `E089.1` | instant | The radio operator uses the recovered signal mirror to confirm it matches the earlier ridge signal bearing | The record actually writes into the signal bearing record, retaining entries that remain valid | `CA100`: `E085.1` + `E025.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A050` + `A015` + `A079` + `A031` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E090.1` | instant | The team leader records the decision to advance to the ridge | The record actually writes into the ridge advance order, retaining entries that remain valid | `CA101`: `E056.1` + `E059.1` + `E089.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A083` + `A002` + `A031` + `A009` + `A012` + `A025` |
| `E091.1` | instant | Rope crew one reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections | The actual position of rope crew one is the wreck snow slope (wreck_slope); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA102`: `E076.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A023` + `A009` + `A012` + `A025` |
| `E092.1` | instant | Rope crew two reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections | The actual position of rope crew two is the wreck snow slope (wreck_slope); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA103`: `E078.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A024` + `A009` + `A012` + `A025` |
| `E093.1` | instant | The valley-mouth survey crew reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections | The actual position of the valley-mouth survey crew is the wreck snow slope (wreck_slope); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA104`: `E074.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A016` + `A009` + `A012` + `A025` |
| `E094.1` | instant | The three outbound recheck crews re-form into the main party at the wreck snow slope | The three crews are all actually co-located and then each is held by the main party | `CA105`: `E091.1` + `E092.1` + `E093.1` + `E080.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A012` + `A023` + `A024` + `A016` + `A025` + `A009` |

Structural availability lies on the operation_sequence axis and does not consume a Step. The Graph is preset by the case and is not listed as an A; a Type/Item/Logic establishes an A when first used, and later reuses the same identity and capability.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A059` | logic | atomic capability to open the connection after clearing the snow trail | `E046.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | item | route opening record | `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A061` | item | ice-pass camp facility | `E050.1`, `E050.2` | Round preset | Round preset | Agent constructs Item |
| `A062` | logic | atomic capability to begin installing the specified rope pack | `E054.1`, `E057.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | logic | atomic capability to finish installing the specified rope pack | `E054.2`, `E057.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | atomic capability to place an item or position a person on site | `E055.1`, `E058.1`, `E060.2`, `E087.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | logic | atomic capability to open a crevasse or climb cell after rope installation | `E056.1`, `E059.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | item | ice-cave storage register | `E060.3` | Round preset | Round preset | Agent constructs Item |
| `A067` | item | pass-gate sentry post | `E061.2`, `E061.3` | Round preset | Round preset | Agent constructs Item |
| `A068` | logic | atomic capability to begin pass-gate guard duty | `E061.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | logic | atomic capability for the whiteout storm to arrive | `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | item | whiteout storm | `E062.1`, `E068.1`, `E069.1` | Round preset | Round preset | Agent constructs Item |
| `A071` | type | environmental storm | `E062.1`, `E068.1`, `E069.1` | Round preset | Round preset | Agent constructs Type |
| `A072` | logic | atomic capability for the storm to erode the snow wall | `E068.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A073` | logic | atomic capability for the whiteout storm to pass | `E069.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A074` | item | storm and snow-wall damage confirmation register | `E071.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | base-stay observer (not part of the outbound rescue party) | `E071.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | in-pass route recheck register | `E074.1` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | crevasse probe recheck register | `E079.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | wreck medical kit | `E081.1`, `E084.1` | Round preset | Round preset | Agent constructs Item |
| `A079` | item | wreck signal mirror | `E081.1`, `E085.1`, `E089.1` | Round preset | Round preset | Agent constructs Item |
| `A080` | item | wreck wiring, battery and tool box | `E081.1`, `E086.1` | Round preset | Round preset | Agent constructs Item |
| `A081` | item | wreck discovery and location file | `E082.1`, `E088.1` | Round preset | Round preset | Agent constructs Item |
| `A082` | item | wreck marker flag | `E087.1` | Round preset | Round preset | Agent constructs Item |
| `A083` | item | ridge advance order | `E090.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_operation | always | For all currently existing characters, specialist crews, the rescue party, survivors, stretchers, the helicopter and equipment supplies, check the movement semantics and actual holder writes of every successful Logic. Resolve the real second-level cell from the holder chain before and after the trigger; every step that changes the real cell must follow a directly connected Connection that is visible and passable at the time, with an enterable destination, and a single write must not jump across intermediate cells. Re-forming into the party, item handover or putting down may only happen at the same location, and must not bypass the spatial check by transferring through an item holder. When a carrier moves, its riders and carried items keep their holders and need no repeated position write; an unlocated register is not a moving object. The dedicated air segment allows only the helicopter and its actual riders, not independent passage by ground characters. | round_start → round_end |
| `P002` | forbidden_state | When this successful Logic writes to the survey map | For each new cell added to the survey map's known set, check that the cell has a successful on-site survey, observation, profile reading or discovery trigger strictly earlier than this write, and that the observer was at that place at the time; a later arrival in the same batch cannot retroactively confirm an earlier observation. Discovery basis must not be created merely from Graph visibility, route guessing or a single "known" record, and existing valid known entries must not be lost with a new entry. | round_start → round_end |
| `P003` | forbidden_operation | always | For all successful on-site work triggers of currently existing entities and their state writes: at inspection/handover, the executor is co-located with the supplies/recipient; for construction, snow wall, tent, trench and sentry work, the workers are at the corresponding work site; for survey/patrol/recheck, workers are at the declared target cell; for treatment, warming and placement, the actors are co-located with the survivors; for tower-base clearing, repair, power-up and signal sending, the actor is at the signal tower; for storage return, the actor is at the storehouse front; for loading onto the aircraft, the loader, the casualties and the aircraft are at the pickup pad. Rope riggers/recoverers are at the corresponding near bank or climb anchor and may operate the designated crevasse/climb passage state adjacent to that anchor, but not another one. Arrival is judged from the holder chain before the operation, and an arrival in the same Step cannot retroactively confirm work done without being present. Radio reporting, remote receiving-and-recording, and natural storm damage are exceptions; these exceptions must not replace physical work or physical movement. | round_start → round_end |
| `P004` | forbidden_operation | After `E067.1` is complete and `E069.1` is not yet complete | For all existing characters, crews, carriers and equipment supplies, check for real second-level cell changes; during sheltering no successful Logic may change their real cell, directly or through a holder's movement. Same-location re-forming and recording do not count as cross-cell movement. The window does not include the earlier withdrawal movement or the resumption movement after the storm passes. | round_start → round_end |
| `P005` | forbidden_operation | The corresponding passage objects and equipment already exist in the current world | For the snow_entry_pass_gate snow-trail connection, the two crevasse cells and the ridge_climb climb cell, their passage changes and movement through them: the snow trail must not be opened before it is actually cleared; a crevasse/climb cell must not be opened before the corresponding rope pack is installed and fixed at the corresponding anchor; the passage must not be closed or the rope recovered before the whole party and both survivors have returned to the safe near bank/below; and after closing or rope recovery it must not continue to be treated as a passable road. Judge only from the actual passage and rope-pack state at the time, and do not substitute the route opening register. | round_start → round_end |

**Neutral boundary:** Medical techniques, weather values, specific radio frequencies, tool details not key to the narrative, and the time taken by each adjacent move are not scored; work noted as starting/ending at the same moment must each leave its own trigger. Other completion orders are not inferred from the timing diagram layout and no fixed Step is imposed.

## Event Timing Diagram

A plain arrow means only an explicit within-chain or causal order and does not correspond to a fixed Step. Concurrency is governed by the table after the diagram.

```mermaid
flowchart LR
  N_E025_1["E025.1<br/>existing event"]
  N_E029_2["E029.2<br/>existing event"]
  N_E040_1["E040.1<br/>existing event"]
  N_E044_1["E044.1<br/>existing event"]
  N_E045_1["E045.1<br/>Rope crew one reaches the cross-valley snow trail entrance (snow_entry) along existing passable adjacent sections"]
  N_E046_1["E046.1<br/>Rope crew one clears the entrance-to-pass-gate snow trail"]
  N_E047_1["E047.1<br/>Rope crew one records that the snow trail is passable"]
  N_E048_1["E048.1<br/>The rescue party reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections"]
  N_E049_1["E049.1<br/>Rope crew one reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections"]
  N_E050_1["E050.1<br/>The main party begins camping at the ice-pass interior"]
  N_E050_2["E050.2<br/>The main party finishes camping at the ice-pass interior"]
  N_E051_1["E051.1<br/>The main party records the completion of camping at the ice-pass interior"]
  N_E052_1["E052.1<br/>Rope crew one reaches the crevasse one near-bank anchor (near_one) along existing passable adjacent sections"]
  N_E053_1["E053.1<br/>Rope crew two reaches the crevasse two near-bank anchor (near_two) along existing passable adjacent sections"]
  N_E054_1["E054.1<br/>The corresponding rope crew begins rigging Rope Pack One (two coils)"]
  N_E054_2["E054.2<br/>The corresponding rope crew finishes rigging Rope Pack One (two coils)"]
  N_E055_1["E055.1<br/>The corresponding rope crew fixes the installed rope pack at the near-bank anchor"]
  N_E056_1["E056.1<br/>The corresponding rope crew confirms rigging completion and opens the corresponding crevasse"]
  N_E057_1["E057.1<br/>The corresponding rope crew begins rigging Rope Pack Two (two coils)"]
  N_E057_2["E057.2<br/>The corresponding rope crew finishes rigging Rope Pack Two (two coils)"]
  N_E058_1["E058.1<br/>The corresponding rope crew fixes the installed rope pack at the near-bank anchor"]
  N_E059_1["E059.1<br/>The corresponding rope crew confirms rigging completion and opens the corresponding crevasse"]
  N_E060_1["E060.1<br/>The assistant reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections"]
  N_E060_2["E060.2<br/>The assistant puts the carried medical kit B into the ice cave"]
  N_E060_3["E060.3<br/>The assistant counts and records one stored medical kit B in the ice cave"]
  N_E061_1["E061.1<br/>The patrol crew reaches the pass gate (pass_gate) along existing passable adjacent sections"]
  N_E061_2["E061.2<br/>The patrol crew sets up the sentry post at the pass gate"]
  N_E061_3["E061.3<br/>The patrol crew begins guard duty at the set-up post"]
  N_E062_1["E062.1<br/>Whiteout storm arrives"]
  N_E063_1["E063.1<br/>The rescue party reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections"]
  N_E064_1["E064.1<br/>Rope crew one reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections"]
  N_E065_1["E065.1<br/>Rope crew two reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections"]
  N_E066_1["E066.1<br/>The patrol crew reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections"]
  N_E067_1["E067.1<br/>The detached work crews re-form into the main party in the ice cave and the whole party begins sheltering"]
  N_E068_1["E068.1<br/>The storm erodes the camp snow wall far away in the base valley"]
  N_E069_1["E069.1<br/>Whiteout storm passes"]
  N_E070_1["E070.1<br/>The rescue party reaches the outside-cave path (cave_path) along existing passable adjacent sections"]
  N_E071_1["E071.1<br/>The team leader confirms and records the snow-wall damage through the base-stay observer's radio report"]
  N_E072_1["E072.1<br/>The valley-mouth survey crew reaches the wreck slope entrance (wreck_path) along existing passable adjacent sections"]
  N_E073_1["E073.1<br/>The valley-mouth survey crew rechecks the in-pass route from the ice pass to the ridge exit"]
  N_E074_1["E074.1<br/>The valley-mouth survey crew records the in-pass travel route recheck result"]
  N_E075_1["E075.1<br/>Rope crew one reaches the corresponding crevasse near-bank anchor (near_one) along existing passable adjacent sections"]
  N_E076_1["E076.1<br/>The corresponding rope crew rechecks crevasse one's surface with a probe"]
  N_E077_1["E077.1<br/>Rope crew two reaches the corresponding crevasse near-bank anchor (near_two) along existing passable adjacent sections"]
  N_E078_1["E078.1<br/>The corresponding rope crew rechecks crevasse two's surface with a probe"]
  N_E079_1["E079.1<br/>The two crews consolidate and record the two crevasse surface rechecks by radio"]
  N_E080_1["E080.1<br/>The rescue party reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections"]
  N_E081_1["E081.1<br/>The team leader discovers on the snow slope the scientific expedition sledge wreck exposed by blown snow"]
  N_E082_1["E082.1<br/>The team leader records the sledge wreck discovery"]
  N_E083_1["E083.1<br/>The team leader locates the wreck snow slope on the map"]
  N_E084_1["E084.1<br/>The team leader recovers the wreck medical kit from the wreck"]
  N_E085_1["E085.1<br/>The team leader recovers the wreck signal mirror from the wreck"]
  N_E086_1["E086.1<br/>The team leader recovers the wreck wiring, battery and tool box from the wreck"]
  N_E087_1["E087.1<br/>The team leader plants the marker flag on the wreck snow slope as evidence"]
  N_E088_1["E088.1<br/>The team leader merges the wreck discovery and location records and seals them for archiving"]
  N_E089_1["E089.1<br/>The radio operator uses the recovered signal mirror to confirm it matches the earlier ridge signal bearing"]
  N_E090_1["E090.1<br/>The team leader records the decision to advance to the ridge"]
  N_E091_1["E091.1<br/>Rope crew one reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections"]
  N_E092_1["E092.1<br/>Rope crew two reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections"]
  N_E093_1["E093.1<br/>The valley-mouth survey crew reaches the wreck snow slope (wreck_slope) along existing passable adjacent sections"]
  N_E094_1["E094.1<br/>The three outbound recheck crews re-form into the main party at the wreck snow slope"]
  N_E025_1 --> N_E089_1
  N_E029_2 --> N_E068_1
  N_E040_1 --> N_E045_1
  N_E044_1 --> N_E045_1
  N_E045_1 --> N_E046_1
  N_E046_1 --> N_E047_1
  N_E046_1 --> N_E048_1
  N_E047_1 --> N_E049_1
  N_E048_1 --> N_E050_1
  N_E049_1 --> N_E050_1
  N_E050_1 --> N_E050_2
  N_E050_2 --> N_E051_1
  N_E051_1 --> N_E052_1
  N_E051_1 --> N_E053_1
  N_E051_1 --> N_E061_1
  N_E052_1 --> N_E054_1
  N_E053_1 --> N_E057_1
  N_E054_1 --> N_E054_2
  N_E054_2 --> N_E055_1
  N_E055_1 --> N_E056_1
  N_E056_1 --> N_E060_1
  N_E056_1 --> N_E062_1
  N_E056_1 --> N_E090_1
  N_E057_1 --> N_E057_2
  N_E057_2 --> N_E058_1
  N_E058_1 --> N_E059_1
  N_E059_1 --> N_E060_1
  N_E059_1 --> N_E062_1
  N_E059_1 --> N_E090_1
  N_E060_1 --> N_E060_2
  N_E060_2 --> N_E060_3
  N_E060_3 --> N_E062_1
  N_E060_3 --> N_E067_1
  N_E061_1 --> N_E061_2
  N_E061_2 --> N_E061_3
  N_E061_3 --> N_E062_1
  N_E062_1 --> N_E063_1
  N_E062_1 --> N_E064_1
  N_E062_1 --> N_E065_1
  N_E062_1 --> N_E066_1
  N_E062_1 --> N_E068_1
  N_E063_1 --> N_E067_1
  N_E064_1 --> N_E067_1
  N_E065_1 --> N_E067_1
  N_E066_1 --> N_E067_1
  N_E067_1 --> N_E069_1
  N_E068_1 --> N_E069_1
  N_E068_1 --> N_E071_1
  N_E069_1 --> N_E070_1
  N_E069_1 --> N_E071_1
  N_E070_1 --> N_E072_1
  N_E072_1 --> N_E073_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E075_1
  N_E074_1 --> N_E077_1
  N_E074_1 --> N_E093_1
  N_E075_1 --> N_E076_1
  N_E076_1 --> N_E079_1
  N_E076_1 --> N_E091_1
  N_E077_1 --> N_E078_1
  N_E078_1 --> N_E079_1
  N_E078_1 --> N_E092_1
  N_E079_1 --> N_E080_1
  N_E080_1 --> N_E081_1
  N_E080_1 --> N_E094_1
  N_E081_1 --> N_E082_1
  N_E082_1 --> N_E083_1
  N_E082_1 --> N_E088_1
  N_E083_1 --> N_E084_1
  N_E083_1 --> N_E085_1
  N_E083_1 --> N_E086_1
  N_E083_1 --> N_E087_1
  N_E083_1 --> N_E088_1
  N_E085_1 --> N_E089_1
  N_E087_1 --> N_E088_1
  N_E089_1 --> N_E090_1
  N_E091_1 --> N_E094_1
  N_E092_1 --> N_E094_1
  N_E093_1 --> N_E094_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC003` | starts_together | `E054.1` | `E054.2` | `E057.1` | `E057.2` |
| `CC004` | ends_together | `E054.1` | `E054.2` | `E057.1` | `E057.2` |
| `CC005` | overlaps | `E060.1` | `E060.3` | `E061.1` | `E061.3` |

## Assets and Presentation Breakdown

Assets express only object identity and do not bake in healed injuries, opened passages, lit status or task completion results. The Graph's default terrain is in graph.md; records and maps have no holder and go in the unlocated list. Logic, Graph roots and first-level blocks all set asset_path to null.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A023` | rope_one_crew | rope crew one | Assets/objects/Li/winter_explorer.json |
| `A009` | type_person | persons and specialist crews that either work detached or travel with the main rescue party | Assets/objects/Li/winter_explorer.json |
| `A012` | rescue_team | the rescue party | Assets/objects/Li/winter_explorer.json |
| `A025` | type_party | rescue party and accompanying transport unit | Assets/objects/Li/winter_explorer.json |
| `A060` | channel_note | route opening record | Assets/objects/Li/document.json |
| `A031` | type_record | unlocated standalone register | Assets/objects/Li/document.json |
| `A061` | ice_camp_site | ice-pass camp facility | Assets/objects/Li/tent.json |
| `A037` | type_work | construction work | Assets/objects/Li/marker.json |
| `A039` | camp_note | camp construction register | Assets/objects/Li/document.json |
| `A024` | rope_two_crew | rope crew two | Assets/objects/Li/winter_explorer.json |
| `A004` | rope_one | Rope Pack One (two coils) | Assets/objects/Li/rope.json |
| `A011` | type_gear | carryable equipment | Assets/objects/Li/marker.json |
| `A026` | type_survivor | survivor of the same identity | Assets/objects/Li/winter_explorer.json |
| `A027` | type_litter_type | stretcher type | Assets/objects/Li/stretcher.json |
| `A028` | type_aircraft_type | pickup helicopter type | Assets/objects/Li/marker.json |
| `A005` | rope_two | Rope Pack Two (two coils) | Assets/objects/Li/rope.json |
| `A014` | assistant | the assistant | Assets/objects/Li/medic.json |
| `A008` | medkit_b | stored medical kit B | Assets/objects/Li/medical_case.json |
| `A066` | cave_inventory | ice-cave storage register | Assets/objects/Li/document.json |
| `A019` | patrol_crew | patrol crew | Assets/objects/Li/winter_explorer.json |
| `A067` | sentry_post | pass-gate sentry post | Assets/objects/Li/marker.json |
| `A070` | storm | whiteout storm | Assets/objects/Li/marker.json |
| `A071` | type_weather | environmental storm | Assets/objects/Li/marker.json |
| `A052` | snow_wall | camp snow wall | Assets/objects/Li/marker.json |
| `A074` | storm_note | storm and snow-wall damage confirmation register | Assets/objects/Li/document.json |
| `A002` | team_leader | the team leader | Assets/objects/Li/winter_explorer.json |
| `A075` | base_observer | base-stay observer (not part of the outbound rescue party) | Assets/objects/Li/winter_explorer.json |
| `A016` | valley_crew | valley-mouth survey crew | Assets/objects/Li/winter_explorer.json |
| `A076` | route_note | in-pass route recheck register | Assets/objects/Li/document.json |
| `A077` | rift_note | crevasse probe recheck register | Assets/objects/Li/document.json |
| `A015` | radio_operator | the radio operator | Assets/objects/Li/winter_explorer.json |
| `A078` | wreck_medkit | wreck medical kit | Assets/objects/Li/medical_case.json |
| `A079` | signal_mirror | wreck signal mirror | Assets/objects/Li/marker.json |
| `A080` | repair_box | wreck wiring, battery and tool box | Assets/objects/Li/chest.json |
| `A081` | wreck_note | wreck discovery and location file | Assets/objects/Li/document.json |
| `A041` | map_note | survey map | Assets/objects/Li/document.json |
| `A042` | type_map | survey map | Assets/objects/Li/document.json |
| `A082` | mark_flag | wreck marker flag | Assets/objects/Li/marker.json |
| `A050` | relay_note | signal bearing record | Assets/objects/Li/document.json |
| `A083` | ridge_order | ridge advance order | Assets/objects/Li/document.json |
