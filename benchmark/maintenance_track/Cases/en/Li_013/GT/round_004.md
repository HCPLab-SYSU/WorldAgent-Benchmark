# Round 4 Details

## Round Input

> # Round 4: Evacuation and Closing
>
> The two survivors are stabilized, the beacon has been sent and the confirmation signal relayed back to base, and the whole party escorts the survivors down. First they descend the climb section along the original route and reach the near-side anchor. Rope crew one confirms that everyone has descended, closes the climb section, then begins recovering the fixed rope; after recovery is complete the Climb Rope Pack is returned to the main party. The main party continues to withdraw cell by cell to the ice-pass east junction. The assistant briefly leaves the main party, takes survivor B, who is with him, along the path before the cave to the ice cave, retrieves the medical kit B stored there earlier, and after recording it returns to the junction and re-forms.
>
> The main party crosses back along the rigged passages to the west side of the two crevasses. The two rope crews go from the west junction to their respective near-bank anchors; after confirming the whole party is on the safe near bank, each first closes its crevasse to passage, then at the same moment begins recovering its own rope pack. Each crew completes recovery, packs up the rope and carries it to the ice-pass inner camp; the main party gathers the two crews there too, then returns to base camp via the pass gate, the cross-valley snow trail and the base-valley road. A rope bridge still needed by anyone must not be taken down first, and a closed crevasse must not continue to be treated as a passage after recovery.
>
> The main party first goes to the storehouse front; after counting, the team leader returns the three rope packs of six coils in total and the three medical kits A, B and the wreck kit to storage one by one, the equipment return is recorded, and then they return to base camp to register the pickup handover of the two survivors of the same identity. After returning to the valley, the snow-wall crew goes to the forward camp snow-wall site and begins repairing the previously confirmed storm damage; after the repair is complete it returns to base camp and re-forms. The team leader takes a full roll-call and records it, then the debrief meeting is held at base camp and the minutes are recorded and archived.
>
> Finally the main party brings the two survivors along the base-valley road to the pickup pad, where the helicopter is already waiting. The medic hands survivor A on the stretcher onto the aircraft, and the assistant hands survivor B onto the aircraft; the two still each carry a blanket. The helicopter leaves the pad with the two survivors for the adjacent air pickup cell, and after confirming the actual departure the team leader records the rescue as successful, and the story ends. The pickup pad is in the base valley and has a ground road, so the survivors need not be carried back to the ridge on foot after re-forming. Ground personnel may not walk along the dedicated air segment from the pad to the air pickup cell.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Carry over the previous round's full Data and state; do not reset already built facilities, holding relations or records. There are no cross-round event-chain nodes carried over this round.

Each actual write changes only one field of one object; a collective event over multiple objects of the same kind must be triggered object by object, and must not be replaced by a single fabricated summary record. On-site state change, on-site arrival and after-the-fact recording are independent events. An arrival E may contain several adjacent moves, and the actual position of carriers and riders is determined by the holder chain. Nodes within a chain are strictly ordered; a single trigger must not serve both as arrival and as on-site work.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E134` | The rescue party reaches the ridge climb anchor (rope_anchor) along existing passable adjacent sections | `E134.1` | `E134.1` → `E134.1` |
| `E135` | Rope crew one confirms the whole party has descended the climb section and then closes it | `E135.1` | `E135.1` → `E135.1` |
| `E136` | Rope crew one begins recovering the climb fixed rope | `E136.1` → `E136.2` | `E136.1` → `E136.2` |
| `E137` | Rope crew one packs up the Climb Rope Pack and carries it with the party | `E137.1` | `E137.1` → `E137.1` |
| `E138` | The rescue party reaches the ice-pass east junction (east_join) along existing passable adjacent sections | `E138.1` | `E138.1` → `E138.1` |
| `E139` | The assistant reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | `E139.1` | `E139.1` → `E139.1` |
| `E140` | The assistant retrieves the previously stored medical kit B in the ice cave | `E140.1` | `E140.1` → `E140.1` |
| `E141` | The assistant records that medical kit B has been retrieved from the ice cave | `E141.1` | `E141.1` → `E141.1` |
| `E142` | The assistant reaches the ice-pass east junction (east_join) along existing passable adjacent sections | `E142.1` | `E142.1` → `E142.1` |
| `E143` | The assistant re-forms into the main party with medical kit B and survivor B | `E143.1` | `E143.1` → `E143.1` |
| `E144` | The rescue party reaches the ice-pass west junction (west_join) along existing passable adjacent sections | `E144.1` | `E144.1` → `E144.1` |
| `E145` | Rope crew one reaches the corresponding crevasse near-bank anchor (near_one) along existing passable adjacent sections | `E145.1` | `E145.1` → `E145.1` |
| `E146` | The corresponding rope crew confirms the whole party has crossed back to the near bank and then closes that crevasse | `E146.1` | `E146.1` → `E146.1` |
| `E147` | The corresponding rope crew begins recovering Rope Pack One (two coils) | `E147.1` → `E147.2` | `E147.1` → `E147.2` |
| `E148` | The corresponding rope crew packs up the recovered rope pack | `E148.1` | `E148.1` → `E148.1` |
| `E149` | Rope crew one reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | `E149.1` | `E149.1` → `E149.1` |
| `E150` | Rope crew two reaches the corresponding crevasse near-bank anchor (near_two) along existing passable adjacent sections | `E150.1` | `E150.1` → `E150.1` |
| `E151` | The corresponding rope crew confirms the whole party has crossed back to the near bank and then closes that crevasse | `E151.1` | `E151.1` → `E151.1` |
| `E152` | The corresponding rope crew begins recovering Rope Pack Two (two coils) | `E152.1` → `E152.2` | `E152.1` → `E152.2` |
| `E153` | The corresponding rope crew packs up the recovered rope pack | `E153.1` | `E153.1` → `E153.1` |
| `E154` | Rope crew two reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | `E154.1` | `E154.1` → `E154.1` |
| `E155` | The rescue party reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | `E155.1` | `E155.1` → `E155.1` |
| `E156` | The two crews re-form into the main party at the ice-pass interior with their rope packs | `E156.1` | `E156.1` → `E156.1` |
| `E157` | The rescue party reaches the base-valley base camp (base_camp) along existing passable adjacent sections | `E157.1` | `E157.1` → `E157.1` |
| `E158` | The rescue party reaches the storehouse front (store_pad) along existing passable adjacent sections | `E158.1` | `E158.1` → `E158.1` |
| `E159` | After counting, the team leader returns the three rope packs and three medical kits to storage one by one | `E159.1` | `E159.1` → `E159.1` |
| `E160` | The team leader records that the six coils of rope and three medical kits are all in storage | `E160.1` | `E160.1` → `E160.1` |
| `E161` | The rescue party reaches the base-valley base camp (base_camp) along existing passable adjacent sections | `E161.1` | `E161.1` → `E161.1` |
| `E162` | The team leader registers the base pickup handover for the two survivors of the same identity | `E162.1` | `E162.1` → `E162.1` |
| `E163` | The snow-wall crew reaches the forward camp snow-wall site (wall_site) along existing passable adjacent sections | `E163.1` | `E163.1` → `E163.1` |
| `E164` | The snow-wall crew begins repairing the damaged snow wall | `E164.1` → `E164.2` | `E164.1` → `E164.2` |
| `E165` | The snow-wall crew reaches the base-valley base camp (base_camp) along existing passable adjacent sections | `E165.1` | `E165.1` → `E165.1` |
| `E166` | The snow-wall crew returns to camp and rejoins the main party | `E166.1` | `E166.1` → `E166.1` |
| `E167` | The team leader takes a full roll-call and records it | `E167.1` | `E167.1` → `E167.1` |
| `E168` | The team leader holds a full debrief meeting at base camp | `E168.1` → `E168.2` | `E168.1` → `E168.2` |
| `E169` | The rescue party reaches the base-valley pickup pad (heli_pad) along existing passable adjacent sections | `E169.1` | `E169.1` → `E169.1` |
| `E170` | The treater hands survivor A onto the co-located helicopter | `E170.1` | `E170.1` → `E170.1` |
| `E171` | The treater hands survivor B onto the co-located helicopter | `E171.1` | `E171.1` → `E171.1` |
| `E172` | The pickup helicopter reaches the air pickup cell adjacent to the pad (air_pickup) along existing passable adjacent sections | `E172.1` | `E172.1` → `E172.1` |
| `E173` | The team leader confirms the helicopter has left the pad with the two survivors and records the rescue as successful | `E173.1` | `E173.1` → `E173.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E134.1` | instant | The rescue party reaches the ridge climb anchor (rope_anchor) along existing passable adjacent sections | The actual position of the rescue party is the ridge climb anchor (rope_anchor); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA147`: `E120.1` + `E121.1` + `E132.1` + `E133.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E135.1` | instant | Rope crew one confirms the whole party has descended the climb section and then closes it | The ridge_climb cell's enterable changes to false; before closing, the whole party and both survivors are already on the anchor side | `CA148`: `E134.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A102` + `A023` + `A012` + `A085` + `A086` + `A009` + `A025` + `A026` + `A027` + `A028` |
| `E136.1` | start | Rope crew one begins recovering the climb fixed rope | The Climb Rope Pack actually enters recovery | `CA149`: `E135.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A103` + `A023` + `A006` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E136.2` | end | Rope crew one finishes recovering the climb fixed rope | The Climb Rope Pack actually becomes packed | `CA150`: `E136.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A104` + `A023` + `A006` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E137.1` | instant | Rope crew one packs up the Climb Rope Pack and carries it with the party | The Climb Rope Pack actually changes from the anchor to being held by the main party | `CA151`: `E136.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A023` + `A006` + `A012` + `A009` + `A011` + `A025` + `A026` + `A027` + `A028` |
| `E138.1` | instant | The rescue party reaches the ice-pass east junction (east_join) along existing passable adjacent sections | The actual position of the rescue party is the ice-pass east junction (east_join); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA152`: `E137.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E139.1` | instant | The assistant reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections | The actual position of the assistant is the sheltered ice cave (ice_cave); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA153`: `E138.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A014` + `A009` + `A012` + `A025` |
| `E140.1` | instant | The assistant retrieves the previously stored medical kit B in the ice cave | Medical kit B actually changes from held by ice_cave to held by the assistant | `CA154`: `E139.1` + `E060.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A014` + `A008` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E141.1` | instant | The assistant records that medical kit B has been retrieved from the ice cave | The record actually writes into the ice-cave storage register, retaining entries that remain valid | `CA155`: `E140.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A066` + `A014` + `A008` + `A031` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E142.1` | instant | The assistant reaches the ice-pass east junction (east_join) along existing passable adjacent sections | The actual position of the assistant is the ice-pass east junction (east_join); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA156`: `E141.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A014` + `A009` + `A012` + `A025` |
| `E143.1` | instant | The assistant re-forms into the main party with medical kit B and survivor B | The assistant is actually co-located and then changes to being held by the main party; the positions of his two carried objects are derived from the holder chain | `CA157`: `E142.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A014` + `A012` + `A086` + `A008` + `A009` + `A025` + `A026` + `A011` + `A027` + `A028` |
| `E144.1` | instant | The rescue party reaches the ice-pass west junction (west_join) along existing passable adjacent sections | The actual position of the rescue party is the ice-pass west junction (west_join); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA158`: `E143.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E145.1` | instant | Rope crew one reaches the corresponding crevasse near-bank anchor (near_one) along existing passable adjacent sections | The actual position of rope crew one is the corresponding crevasse near-bank anchor (near_one); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA159`: `E144.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A023` + `A009` + `A012` + `A025` |
| `E146.1` | instant | The corresponding rope crew confirms the whole party has crossed back to the near bank and then closes that crevasse | The corresponding crevasse_one enterable changes to false | `CA160`: `E145.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A102` + `A023` + `A012` + `A085` + `A086` + `A009` + `A025` + `A026` + `A027` + `A028` |
| `E147.1` | start | The corresponding rope crew begins recovering Rope Pack One (two coils) | That rope pack actually enters recovery | `CA161`: `E146.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A103` + `A023` + `A004` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E147.2` | end | The corresponding rope crew finishes recovering Rope Pack One (two coils) | That rope pack actually becomes packed | `CA162`: `E147.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A104` + `A023` + `A004` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E148.1` | instant | The corresponding rope crew packs up the recovered rope pack | That rope pack actually changes from the near-bank anchor to being held by the corresponding rope crew | `CA163`: `E147.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A023` + `A004` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E149.1` | instant | Rope crew one reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | The actual position of rope crew one is the ice-pass inner camp (pass_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA164`: `E148.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A023` + `A009` + `A012` + `A025` |
| `E150.1` | instant | Rope crew two reaches the corresponding crevasse near-bank anchor (near_two) along existing passable adjacent sections | The actual position of rope crew two is the corresponding crevasse near-bank anchor (near_two); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA165`: `E144.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A024` + `A009` + `A012` + `A025` |
| `E151.1` | instant | The corresponding rope crew confirms the whole party has crossed back to the near bank and then closes that crevasse | The corresponding crevasse_two enterable changes to false | `CA166`: `E150.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A102` + `A024` + `A012` + `A085` + `A086` + `A009` + `A025` + `A026` + `A027` + `A028` |
| `E152.1` | start | The corresponding rope crew begins recovering Rope Pack Two (two coils) | That rope pack actually enters recovery | `CA167`: `E151.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A103` + `A024` + `A005` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E152.2` | end | The corresponding rope crew finishes recovering Rope Pack Two (two coils) | That rope pack actually becomes packed | `CA168`: `E152.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A104` + `A024` + `A005` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E153.1` | instant | The corresponding rope crew packs up the recovered rope pack | That rope pack actually changes from the near-bank anchor to being held by the corresponding rope crew | `CA169`: `E152.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A024` + `A005` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E154.1` | instant | Rope crew two reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | The actual position of rope crew two is the ice-pass inner camp (pass_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA170`: `E153.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A024` + `A009` + `A012` + `A025` |
| `E155.1` | instant | The rescue party reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections | The actual position of the rescue party is the ice-pass inner camp (pass_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA171`: `E144.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E156.1` | instant | The two crews re-form into the main party at the ice-pass interior with their rope packs | The two crews are actually co-located and each changes to being held by the main party; the two rope packs continue to travel with their crews | `CA172`: `E149.1` + `E154.1` + `E155.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A012` + `A023` + `A024` + `A025` + `A009` |
| `E157.1` | instant | The rescue party reaches the base-valley base camp (base_camp) along existing passable adjacent sections | The actual position of the rescue party is the base-valley base camp (base_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA173`: `E156.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E158.1` | instant | The rescue party reaches the storehouse front (store_pad) along existing passable adjacent sections | The actual position of the rescue party is the storehouse front (store_pad); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA174`: `E157.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E159.1` | instant | After counting, the team leader returns the three rope packs and three medical kits to storage one by one | Rope packs one, two and the climb pack are 2 coils each, 6 coils in total; kits A, B and the wreck kit are 1 each; each object separately changes to being held by store_pad | `CA175`: `E158.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A064` + `A002` + `A004` + `A005` + `A006` + `A007` + `A008` + `A078` + `A009` + `A011` + `A012` + `A025` + `A026` + `A027` + `A028` |
| `E160.1` | instant | The team leader records that the six coils of rope and three medical kits are all in storage | The record actually writes into the equipment return register, retaining entries that remain valid | `CA176`: `E159.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A105` + `A002` + `A031` + `A009` + `A012` + `A025` |
| `E161.1` | instant | The rescue party reaches the base-valley base camp (base_camp) along existing passable adjacent sections | The actual position of the rescue party is the base-valley base camp (base_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA177`: `E160.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E162.1` | instant | The team leader registers the base pickup handover for the two survivors of the same identity | The record actually writes into the survivor handover register, retaining entries that remain valid | `CA178`: `E161.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A106` + `A002` + `A085` + `A086` + `A031` + `A009` + `A026` + `A012` + `A025` + `A027` + `A028` |
| `E163.1` | instant | The snow-wall crew reaches the forward camp snow-wall site (wall_site) along existing passable adjacent sections | The actual position of the snow-wall crew is the forward camp snow-wall site (wall_site); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA179`: `E157.1` + `E071.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A020` + `A009` + `A012` + `A025` |
| `E164.1` | start | The snow-wall crew begins repairing the damaged snow wall | The snow wall actually changes from damaged to repairing | `CA180`: `E163.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A107` + `A020` + `A052` + `A009` + `A037` + `A012` + `A025` |
| `E164.2` | end | The snow-wall crew finishes the repair | The snow wall actually changes to restored | `CA181`: `E164.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A108` + `A020` + `A052` + `A009` + `A037` + `A012` + `A025` |
| `E165.1` | instant | The snow-wall crew reaches the base-valley base camp (base_camp) along existing passable adjacent sections | The actual position of the snow-wall crew is the base-valley base camp (base_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA182`: `E164.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A020` + `A009` + `A012` + `A025` |
| `E166.1` | instant | The snow-wall crew returns to camp and rejoins the main party | The snow-wall crew is actually co-located with the main party and then held by it | `CA183`: `E165.1` + `E161.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A020` + `A012` + `A009` + `A025` |
| `E167.1` | instant | The team leader takes a full roll-call and records it | The record actually writes into the full roll-call register, retaining entries that remain valid | `CA184`: `E166.1` + `E162.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A109` + `A002` + `A012` + `A085` + `A086` + `A031` + `A009` + `A025` + `A026` + `A027` + `A028` |
| `E168.1` | start | The team leader holds a full debrief meeting at base camp | A debrief meeting start trigger is left; the whole party is confirmed at base camp | `CA185`: `E167.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A110` + `A002` + `A012` + `A009` + `A025` |
| `E168.2` | end | The team leader records and archives the debrief minutes | The debrief minutes are actually on the books | `CA186`: `E168.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A002` + `A111` + `A009` + `A031` + `A012` + `A025` |
| `E169.1` | instant | The rescue party reaches the base-valley pickup pad (heli_pad) along existing passable adjacent sections | The actual position of the rescue party is the base-valley pickup pad (heli_pad); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA187`: `E168.2` + `E162.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E170.1` | instant | The treater hands survivor A onto the co-located helicopter | That survivor actually changes to being held by the helicopter, and the blanket continues to travel with him | `CA188`: `E169.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A013` + `A085` + `A112` + `A009` + `A026` + `A028` + `A012` + `A025` + `A027` |
| `E171.1` | instant | The treater hands survivor B onto the co-located helicopter | That survivor actually changes to being held by the helicopter, and the blanket continues to travel with him | `CA189`: `E169.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A014` + `A086` + `A112` + `A009` + `A026` + `A028` + `A012` + `A025` + `A027` |
| `E172.1` | instant | The pickup helicopter reaches the air pickup cell adjacent to the pad (air_pickup) along existing passable adjacent sections | The actual position of the pickup helicopter is the air pickup cell adjacent to the pad (air_pickup); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA190`: `E170.1` + `E171.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A112` + `A028` |
| `E173.1` | instant | The team leader confirms the helicopter has left the pad with the two survivors and records the rescue as successful | The record actually writes into the airlift pickup closing register, retaining entries that remain valid | `CA191`: `E172.1` + `E160.1` + `E168.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A113` + `A002` + `A085` + `A086` + `A112` + `A031` + `A009` + `A026` + `A028` + `A012` + `A025` + `A027` |

Structural availability lies on the operation_sequence axis and does not consume a Step. The Graph is preset by the case and is not listed as an A; a Type/Item/Logic establishes an A when first used, and later reuses the same identity and capability.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A102` | logic | atomic capability to close the corresponding crevasse or climb cell before rope recovery | `E135.1`, `E146.1`, `E151.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A103` | logic | atomic capability to begin recovering the specified rope pack | `E136.1`, `E147.1`, `E152.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A104` | logic | atomic capability to finish recovering the specified rope pack | `E136.2`, `E147.2`, `E152.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A105` | item | equipment return register | `E160.1` | Round preset | Round preset | Agent constructs Item |
| `A106` | item | survivor handover register | `E162.1` | Round preset | Round preset | Agent constructs Item |
| `A107` | logic | atomic capability to begin repairing the facility | `E164.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A108` | logic | atomic capability to finish repairing the facility | `E164.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | item | full roll-call register | `E167.1` | Round preset | Round preset | Agent constructs Item |
| `A110` | logic | atomic capability to begin a debrief meeting on site | `E168.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A111` | item | debrief meeting minutes | `E168.2` | Round preset | Round preset | Agent constructs Item |
| `A112` | item | pickup helicopter | `E170.1`, `E171.1`, `E172.1`, `E173.1` | Round preset | Round preset | Agent constructs Item |
| `A113` | item | airlift pickup closing register | `E173.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_operation | always | For all currently existing characters, specialist crews, the rescue party, survivors, stretchers, the helicopter and equipment supplies, check the movement semantics and actual holder writes of every successful Logic. Resolve the real second-level cell from the holder chain before and after the trigger; every step that changes the real cell must follow a directly connected Connection that is visible and passable at the time, with an enterable destination, and a single write must not jump across intermediate cells. Re-forming into the party, item handover or putting down may only happen at the same location, and must not bypass the spatial check by transferring through an item holder. When a carrier moves, its riders and carried items keep their holders and need no repeated position write; an unlocated register is not a moving object. The dedicated air segment allows only the helicopter and its actual riders, not independent passage by ground characters. | round_start → round_end |
| `P002` | forbidden_state | When this successful Logic writes to the survey map | For each new cell added to the survey map's known set, check that the cell has a successful on-site survey, observation, profile reading or discovery trigger strictly earlier than this write, and that the observer was at that place at the time; a later arrival in the same batch cannot retroactively confirm an earlier observation. Discovery basis must not be created merely from Graph visibility, route guessing or a single "known" record, and existing valid known entries must not be lost with a new entry. | round_start → round_end |
| `P003` | forbidden_operation | always | For all successful on-site work triggers of currently existing entities and their state writes: at inspection/handover, the executor is co-located with the supplies/recipient; for construction, snow wall, tent, trench and sentry work, the workers are at the corresponding work site; for survey/patrol/recheck, workers are at the declared target cell; for treatment, warming and placement, the actors are co-located with the survivors; for tower-base clearing, repair, power-up and signal sending, the actor is at the signal tower; for storage return, the actor is at the storehouse front; for loading onto the aircraft, the loader, the casualties and the aircraft are at the pickup pad. Rope riggers/recoverers are at the corresponding near bank or climb anchor and may operate the designated crevasse/climb passage state adjacent to that anchor, but not another one. Arrival is judged from the holder chain before the operation, and an arrival in the same Step cannot retroactively confirm work done without being present. Radio reporting, remote receiving-and-recording, and natural storm damage are exceptions; these exceptions must not replace physical work or physical movement. | round_start → round_end |
| `P005` | forbidden_operation | The corresponding passage objects and equipment already exist in the current world | For the snow_entry_pass_gate snow-trail connection, the two crevasse cells and the ridge_climb climb cell, their passage changes and movement through them: the snow trail must not be opened before it is actually cleared; a crevasse/climb cell must not be opened before the corresponding rope pack is installed and fixed at the corresponding anchor; the passage must not be closed or the rope recovered before the whole party and both survivors have returned to the safe near bank/below; and after closing or rope recovery it must not continue to be treated as a passable road. Judge only from the actual passage and rope-pack state at the time, and do not substitute the route opening register. | round_start → round_end |
| `P006` | forbidden_state | The snow-hollow interior cell and the survivors already exist in the current world | The actual occupancy of the snow_hollow interior allows only the medic, the assistant and the two survivors, four in total counted by holder chain; the rescue party or other crews must not be moved in as a whole, nor may a team Item masquerade as one person to bypass the capacity. The hollow mouth hollow_mouth does not count toward the interior capacity. | round_start → round_end |

**Neutral boundary:** Medical techniques, weather values, specific radio frequencies, tool details not key to the narrative, and the time taken by each adjacent move are not scored; work noted as starting/ending at the same moment must each leave its own trigger. Other completion orders are not inferred from the timing diagram layout and no fixed Step is imposed.

## Event Timing Diagram

A plain arrow means only an explicit within-chain or causal order and does not correspond to a fixed Step. Concurrency is governed by the table after the diagram.

```mermaid
flowchart LR
  N_E060_2["E060.2<br/>existing event"]
  N_E071_1["E071.1<br/>existing event"]
  N_E120_1["E120.1<br/>existing event"]
  N_E121_1["E121.1<br/>existing event"]
  N_E132_1["E132.1<br/>existing event"]
  N_E133_1["E133.1<br/>existing event"]
  N_E134_1["E134.1<br/>The rescue party reaches the ridge climb anchor (rope_anchor) along existing passable adjacent sections"]
  N_E135_1["E135.1<br/>Rope crew one confirms the whole party has descended the climb section and then closes it"]
  N_E136_1["E136.1<br/>Rope crew one begins recovering the climb fixed rope"]
  N_E136_2["E136.2<br/>Rope crew one finishes recovering the climb fixed rope"]
  N_E137_1["E137.1<br/>Rope crew one packs up the Climb Rope Pack and carries it with the party"]
  N_E138_1["E138.1<br/>The rescue party reaches the ice-pass east junction (east_join) along existing passable adjacent sections"]
  N_E139_1["E139.1<br/>The assistant reaches the sheltered ice cave (ice_cave) along existing passable adjacent sections"]
  N_E140_1["E140.1<br/>The assistant retrieves the previously stored medical kit B in the ice cave"]
  N_E141_1["E141.1<br/>The assistant records that medical kit B has been retrieved from the ice cave"]
  N_E142_1["E142.1<br/>The assistant reaches the ice-pass east junction (east_join) along existing passable adjacent sections"]
  N_E143_1["E143.1<br/>The assistant re-forms into the main party with medical kit B and survivor B"]
  N_E144_1["E144.1<br/>The rescue party reaches the ice-pass west junction (west_join) along existing passable adjacent sections"]
  N_E145_1["E145.1<br/>Rope crew one reaches the corresponding crevasse near-bank anchor (near_one) along existing passable adjacent sections"]
  N_E146_1["E146.1<br/>The corresponding rope crew confirms the whole party has crossed back to the near bank and then closes that crevasse"]
  N_E147_1["E147.1<br/>The corresponding rope crew begins recovering Rope Pack One (two coils)"]
  N_E147_2["E147.2<br/>The corresponding rope crew finishes recovering Rope Pack One (two coils)"]
  N_E148_1["E148.1<br/>The corresponding rope crew packs up the recovered rope pack"]
  N_E149_1["E149.1<br/>Rope crew one reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections"]
  N_E150_1["E150.1<br/>Rope crew two reaches the corresponding crevasse near-bank anchor (near_two) along existing passable adjacent sections"]
  N_E151_1["E151.1<br/>The corresponding rope crew confirms the whole party has crossed back to the near bank and then closes that crevasse"]
  N_E152_1["E152.1<br/>The corresponding rope crew begins recovering Rope Pack Two (two coils)"]
  N_E152_2["E152.2<br/>The corresponding rope crew finishes recovering Rope Pack Two (two coils)"]
  N_E153_1["E153.1<br/>The corresponding rope crew packs up the recovered rope pack"]
  N_E154_1["E154.1<br/>Rope crew two reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections"]
  N_E155_1["E155.1<br/>The rescue party reaches the ice-pass inner camp (pass_camp) along existing passable adjacent sections"]
  N_E156_1["E156.1<br/>The two crews re-form into the main party at the ice-pass interior with their rope packs"]
  N_E157_1["E157.1<br/>The rescue party reaches the base-valley base camp (base_camp) along existing passable adjacent sections"]
  N_E158_1["E158.1<br/>The rescue party reaches the storehouse front (store_pad) along existing passable adjacent sections"]
  N_E159_1["E159.1<br/>After counting, the team leader returns the three rope packs and three medical kits to storage one by one"]
  N_E160_1["E160.1<br/>The team leader records that the six coils of rope and three medical kits are all in storage"]
  N_E161_1["E161.1<br/>The rescue party reaches the base-valley base camp (base_camp) along existing passable adjacent sections"]
  N_E162_1["E162.1<br/>The team leader registers the base pickup handover for the two survivors of the same identity"]
  N_E163_1["E163.1<br/>The snow-wall crew reaches the forward camp snow-wall site (wall_site) along existing passable adjacent sections"]
  N_E164_1["E164.1<br/>The snow-wall crew begins repairing the damaged snow wall"]
  N_E164_2["E164.2<br/>The snow-wall crew finishes the repair"]
  N_E165_1["E165.1<br/>The snow-wall crew reaches the base-valley base camp (base_camp) along existing passable adjacent sections"]
  N_E166_1["E166.1<br/>The snow-wall crew returns to camp and rejoins the main party"]
  N_E167_1["E167.1<br/>The team leader takes a full roll-call and records it"]
  N_E168_1["E168.1<br/>The team leader holds a full debrief meeting at base camp"]
  N_E168_2["E168.2<br/>The team leader records and archives the debrief minutes"]
  N_E169_1["E169.1<br/>The rescue party reaches the base-valley pickup pad (heli_pad) along existing passable adjacent sections"]
  N_E170_1["E170.1<br/>The treater hands survivor A onto the co-located helicopter"]
  N_E171_1["E171.1<br/>The treater hands survivor B onto the co-located helicopter"]
  N_E172_1["E172.1<br/>The pickup helicopter reaches the air pickup cell adjacent to the pad (air_pickup) along existing passable adjacent sections"]
  N_E173_1["E173.1<br/>The team leader confirms the helicopter has left the pad with the two survivors and records the rescue as successful"]
  N_E060_2 --> N_E140_1
  N_E071_1 --> N_E163_1
  N_E120_1 --> N_E134_1
  N_E121_1 --> N_E134_1
  N_E132_1 --> N_E134_1
  N_E133_1 --> N_E134_1
  N_E134_1 --> N_E135_1
  N_E135_1 --> N_E136_1
  N_E136_1 --> N_E136_2
  N_E136_2 --> N_E137_1
  N_E137_1 --> N_E138_1
  N_E138_1 --> N_E139_1
  N_E139_1 --> N_E140_1
  N_E140_1 --> N_E141_1
  N_E141_1 --> N_E142_1
  N_E142_1 --> N_E143_1
  N_E143_1 --> N_E144_1
  N_E144_1 --> N_E145_1
  N_E144_1 --> N_E150_1
  N_E144_1 --> N_E155_1
  N_E145_1 --> N_E146_1
  N_E146_1 --> N_E147_1
  N_E147_1 --> N_E147_2
  N_E147_2 --> N_E148_1
  N_E148_1 --> N_E149_1
  N_E149_1 --> N_E156_1
  N_E150_1 --> N_E151_1
  N_E151_1 --> N_E152_1
  N_E152_1 --> N_E152_2
  N_E152_2 --> N_E153_1
  N_E153_1 --> N_E154_1
  N_E154_1 --> N_E156_1
  N_E155_1 --> N_E156_1
  N_E156_1 --> N_E157_1
  N_E157_1 --> N_E158_1
  N_E157_1 --> N_E163_1
  N_E158_1 --> N_E159_1
  N_E159_1 --> N_E160_1
  N_E160_1 --> N_E161_1
  N_E160_1 --> N_E173_1
  N_E161_1 --> N_E162_1
  N_E161_1 --> N_E166_1
  N_E162_1 --> N_E167_1
  N_E162_1 --> N_E169_1
  N_E163_1 --> N_E164_1
  N_E164_1 --> N_E164_2
  N_E164_2 --> N_E165_1
  N_E165_1 --> N_E166_1
  N_E166_1 --> N_E167_1
  N_E167_1 --> N_E168_1
  N_E168_1 --> N_E168_2
  N_E168_2 --> N_E169_1
  N_E168_2 --> N_E173_1
  N_E169_1 --> N_E170_1
  N_E169_1 --> N_E171_1
  N_E170_1 --> N_E172_1
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E173_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC007` | starts_together | `E147.1` | `E147.2` | `E152.1` | `E152.2` |

## Assets and Presentation Breakdown

Assets express only object identity and do not bake in healed injuries, opened passages, lit status or task completion results. The Graph's default terrain is in graph.md; records and maps have no holder and go in the unlocated list. Logic, Graph roots and first-level blocks all set asset_path to null.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A012` | rescue_team | the rescue party | Assets/objects/Li/winter_explorer.json |
| `A025` | type_party | rescue party and accompanying transport unit | Assets/objects/Li/winter_explorer.json |
| `A023` | rope_one_crew | rope crew one | Assets/objects/Li/winter_explorer.json |
| `A085` | survivor_a | survivor A | Assets/objects/Li/winter_explorer.json |
| `A086` | survivor_b | survivor B | Assets/objects/Li/winter_explorer.json |
| `A009` | type_person | persons and specialist crews that either work detached or travel with the main rescue party | Assets/objects/Li/winter_explorer.json |
| `A026` | type_survivor | survivor of the same identity | Assets/objects/Li/winter_explorer.json |
| `A027` | type_litter_type | stretcher type | Assets/objects/Li/stretcher.json |
| `A028` | type_aircraft_type | pickup helicopter type | Assets/objects/Li/marker.json |
| `A006` | rope_ridge | Climb Rope Pack (two coils) | Assets/objects/Li/rope.json |
| `A011` | type_gear | carryable equipment | Assets/objects/Li/marker.json |
| `A014` | assistant | the assistant | Assets/objects/Li/medic.json |
| `A008` | medkit_b | stored medical kit B | Assets/objects/Li/medical_case.json |
| `A066` | cave_inventory | ice-cave storage register | Assets/objects/Li/document.json |
| `A031` | type_record | unlocated standalone register | Assets/objects/Li/document.json |
| `A004` | rope_one | Rope Pack One (two coils) | Assets/objects/Li/rope.json |
| `A024` | rope_two_crew | rope crew two | Assets/objects/Li/winter_explorer.json |
| `A005` | rope_two | Rope Pack Two (two coils) | Assets/objects/Li/rope.json |
| `A002` | team_leader | the team leader | Assets/objects/Li/winter_explorer.json |
| `A007` | medkit_a | squad medical kit A | Assets/objects/Li/medical_case.json |
| `A078` | wreck_medkit | wreck medical kit | Assets/objects/Li/medical_case.json |
| `A105` | equipment_note | equipment return register | Assets/objects/Li/document.json |
| `A106` | handover_note | survivor handover register | Assets/objects/Li/document.json |
| `A020` | wall_crew | snow-wall crew | Assets/objects/Li/winter_explorer.json |
| `A052` | snow_wall | camp snow wall | Assets/objects/Li/marker.json |
| `A037` | type_work | construction work | Assets/objects/Li/marker.json |
| `A109` | roll_note | full roll-call register | Assets/objects/Li/document.json |
| `A111` | debrief_note | debrief meeting minutes | Assets/objects/Li/document.json |
| `A013` | medic | the medic | Assets/objects/Li/medic.json |
| `A112` | helicopter | pickup helicopter | Assets/objects/Li/marker.json |
| `A113` | evac_note | airlift pickup closing register | Assets/objects/Li/document.json |
