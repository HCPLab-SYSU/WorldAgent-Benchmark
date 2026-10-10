# Round 1 Details

## Round Input

> # Round 1: Camp Construction and Valley-Mouth Survey
>
> The scientific expedition team has been missing for seventy-two hours. The rescue party enters the Frostbelt ahead of the storm season and assembles at base camp in the base valley. The party contains the team leader, the medic, the assistant and the radio operator, as well as the dedicated valley-mouth survey, south-slope survey, creek-side survey, patrol, snow-wall, tent, weather, and rope one and rope two crews. Members not working detached travel with the main party; detached crews act on their own and must return to wherever the main party is to re-form, and "the party has arrived" must not be treated as meaning that detached members have arrived as well.
>
> The team leader inspects and registers the supplies item by item on site: eight days of rations for the whole party; three rope packs of two coils each, six coils in total, named Rope Pack One, Rope Pack Two and the Climb Rope Pack; and medical kits A and B, one each. After the eight-day ration quota is fixed according to the number of people, Rope Pack One is handed to rope crew one, Rope Pack Two to rope crew two, the Climb Rope Pack and the rations to the rescue party for transport, kit A to the medic and kit B to the assistant. Inspection and handover must not be written merely as the empty phrase "completed"; the supplies must actually reach the receiving party.
>
> The main party follows the camp lane to the forward camp work site and begins building the forward camp; it is built and usable the same day, and the team leader registers the construction result. Only after the camp is built are the crews sent out: the valley-mouth crew goes to the valley mouth to survey the approach and trail on the ground and returns to camp after marking the map; the south-slope crew first goes below the slope to dig a snow trench, digs to the stable layer and records its reading, then climbs to the south slope; the creek-side crew goes to the meltwater creek side. The south-slope and creek-side crews carry out a field survey and confirm the water point at the same moment, and afterwards each adds the observed route to the map and returns to camp. Cells not actually surveyed or discovered cannot be marked as known, and existing valid map entries must not be lost because of a new entry.
>
> The radio operator sets up the radio relay at the camp and makes it actually usable, then picks up and records the intermittent signal from the ridge direction and agrees on the call-sign code with the crews by radio. The snow-wall and tent crews each start work after reaching their work sites; raising the snow wall around the camp and building the medical tent advance in parallel over the same interval and both actually finish. The weather crew goes to the post on one side of the camp and begins continuous observation, and the first round of results is recorded. After the valley-mouth crew has returned and the creek-side water point has been confirmed on the map, the patrol crew leaves camp and physically patrols the two surveyed routes, the valley mouth and the creek side, in turn, then returns to camp and clears them off the list. The radio operator records the storm-season warning based on the signal and weather results; with the valley-mouth route known and the signal pointing to the ridge, the team leader registers the decision to advance to the ice pass. All seven outbound crews return to camp and re-form.
>
> All ground movement advances cell by cell along connections; it cannot cross non-adjacent cells or enter closed sections. Handover, equipment work, survey and treatment must be carried out by the executor after actually reaching the site; radio reporting may be remote, and a record does not replace a physical change of state. This principle continues to apply on the rest of the journey.

## Events, Structural Availability and Contradiction Probes

**Carried-over state:** Start from this difficulty's Initial. There are no cross-round event-chain nodes carried over this round.

Each actual write changes only one field of one object; a collective event over multiple objects of the same kind must be triggered object by object, and must not be replaced by a single fabricated summary record. On-site state change, on-site arrival and after-the-fact recording are independent events. An arrival E may contain several adjacent moves, and the actual position of carriers and riders is determined by the holder chain. Nodes within a chain are strictly ordered; a single trigger must not serve both as arrival and as on-site work.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | The team leader inspects the rations, three rope packs and two medical kits item by item at base camp | `E001.1` | `E001.1` → `E001.1` |
| `E002` | The team leader records the supply inspection result in the register | `E002.1` | `E002.1` → `E002.1` |
| `E003` | The team leader fixes and records the eight-day ration quota according to the whole party's headcount | `E003.1` | `E003.1` → `E003.1` |
| `E004` | The team leader hands over the three rope packs and two medical kits separately at base camp | `E004.1` | `E004.1` → `E004.1` |
| `E005` | The team leader takes the inspected rations into accompanying transport | `E005.1` | `E005.1` → `E005.1` |
| `E006` | The rescue party reaches the forward camp (forward_camp) along existing passable adjacent sections | `E006.1` | `E006.1` → `E006.1` |
| `E007` | The main party begins building the forward camp | `E007.1` → `E007.2` | `E007.1` → `E007.2` |
| `E008` | The team leader records that the camp is usable | `E008.1` | `E008.1` → `E008.1` |
| `E009` | The valley-mouth survey crew reaches the valley mouth (valley_mouth) along existing passable adjacent sections | `E009.1` | `E009.1` → `E009.1` |
| `E010` | The valley-mouth survey crew surveys the valley-mouth trail on the ground | `E010.1` | `E010.1` → `E010.1` |
| `E011` | The valley-mouth survey crew marks the surveyed valley-mouth route on the map | `E011.1` | `E011.1` → `E011.1` |
| `E012` | The valley-mouth survey crew reaches the forward camp (forward_camp) along existing passable adjacent sections | `E012.1` | `E012.1` → `E012.1` |
| `E013` | The south-slope survey crew reaches the south-slope snow trench (snow_pit) along existing passable adjacent sections | `E013.1` | `E013.1` → `E013.1` |
| `E014` | The south-slope crew digs the snow trench | `E014.1` → `E014.2` | `E014.1` → `E014.2` |
| `E015` | The south-slope crew reads and records the stable snow-layer profile | `E015.1` | `E015.1` → `E015.1` |
| `E016` | The south-slope survey crew reaches the south slope (south_slope) along existing passable adjacent sections | `E016.1` | `E016.1` → `E016.1` |
| `E017` | The creek-side survey crew reaches the creek-side water point (creek_side) along existing passable adjacent sections | `E017.1` | `E017.1` → `E017.1` |
| `E018` | The south-slope crew surveys the slope face on the ground | `E018.1` | `E018.1` → `E018.1` |
| `E019` | The creek-side crew confirms the water point at the creek side | `E019.1` | `E019.1` → `E019.1` |
| `E020` | The south-slope crew marks the south slope and trench route on the map | `E020.1` | `E020.1` → `E020.1` |
| `E021` | The creek-side crew marks the water point and approach on the map | `E021.1` | `E021.1` → `E021.1` |
| `E022` | The south-slope survey crew reaches the forward camp (forward_camp) along existing passable adjacent sections | `E022.1` | `E022.1` → `E022.1` |
| `E023` | The creek-side survey crew reaches the forward camp (forward_camp) along existing passable adjacent sections | `E023.1` | `E023.1` → `E023.1` |
| `E024` | The radio operator sets up the radio relay at the forward camp | `E024.1` | `E024.1` → `E024.1` |
| `E025` | The radio operator uses the relay to pick up and record the intermittent signal from the ridge direction | `E025.1` | `E025.1` → `E025.1` |
| `E026` | The radio operator agrees on the call-sign code with the crews by radio and records it | `E026.1` | `E026.1` → `E026.1` |
| `E027` | The snow-wall crew reaches the forward camp snow-wall site (wall_site) along existing passable adjacent sections | `E027.1` | `E027.1` → `E027.1` |
| `E028` | The tent crew reaches the medical tent pad (tent_pad) along existing passable adjacent sections | `E028.1` | `E028.1` → `E028.1` |
| `E029` | The snow-wall crew begins raising the camp snow wall | `E029.1` → `E029.2` | `E029.1` → `E029.2` |
| `E030` | The tent crew begins building the medical tent | `E030.1` → `E030.2` | `E030.1` → `E030.2` |
| `E031` | The weather crew reaches the weather post (weather_post) along existing passable adjacent sections | `E031.1` | `E031.1` → `E031.1` |
| `E032` | The weather crew begins continuous observation at the post | `E032.1` → `E032.2` | `E032.1` → `E032.2` |
| `E033` | The patrol crew reaches the valley mouth (valley_mouth) along existing passable adjacent sections | `E033.1` | `E033.1` → `E033.1` |
| `E034` | The patrol crew physically patrols the surveyed valley-mouth route | `E034.1` | `E034.1` → `E034.1` |
| `E035` | The patrol crew reaches the creek-side water point (creek_side) along existing passable adjacent sections | `E035.1` | `E035.1` → `E035.1` |
| `E036` | The patrol crew physically patrols the surveyed creek-side route | `E036.1` | `E036.1` → `E036.1` |
| `E037` | The patrol crew reaches the forward camp (forward_camp) along existing passable adjacent sections | `E037.1` | `E037.1` → `E037.1` |
| `E038` | The patrol crew returns to camp and records the clearance | `E038.1` | `E038.1` → `E038.1` |
| `E039` | The radio operator records the storm-season warning based on the signal bearing and weather observation | `E039.1` | `E039.1` → `E039.1` |
| `E040` | The team leader records the decision to advance to the ice pass | `E040.1` | `E040.1` → `E040.1` |
| `E041` | The snow-wall crew reaches the forward camp (forward_camp) along existing passable adjacent sections | `E041.1` | `E041.1` → `E041.1` |
| `E042` | The tent crew reaches the forward camp (forward_camp) along existing passable adjacent sections | `E042.1` | `E042.1` → `E042.1` |
| `E043` | The weather crew reaches the forward camp (forward_camp) along existing passable adjacent sections | `E043.1` | `E043.1` → `E043.1` |
| `E044` | The detached work crews re-form at the forward camp and rejoin the main party | `E044.1` | `E044.1` → `E044.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | The team leader inspects the rations, three rope packs and two medical kits item by item at base camp | Confirmed: 8 days of rations, three rope packs of 2 coils each, 6 coils in total; medical kits A and B, 1 each | — | — | `A001` + `A002` + `A003` + `A004` + `A005` + `A006` + `A007` + `A008` + `A009` + `A010` + `A011` + `A012` + `A013` + `A014` + `A015` + `A016` + `A017` + `A018` + `A019` + `A020` + `A021` + `A022` + `A023` + `A024` + `A025` + `A026` + `A027` + `A028` |
| `E002.1` | instant | The team leader records the supply inspection result in the register | The record actually writes into the supply inventory register, retaining entries that remain valid | `CA001`: `E001.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A030` + `A002` + `A031` + `A009` + `A012` + `A025` |
| `E003.1` | instant | The team leader fixes and records the eight-day ration quota according to the whole party's headcount | The record actually writes into the ration quota register, retaining entries that remain valid | `CA002`: `E002.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A032` + `A002` + `A003` + `A031` + `A009` + `A010` + `A012` + `A025` |
| `E004.1` | instant | The team leader hands over the three rope packs and two medical kits separately at base camp | Rope Pack One is held by rope crew one, Rope Pack Two by rope crew two, the Climb Rope Pack by the rescue party; kit A by the medic and kit B by the assistant; each independent object gets its own handover trigger | `CA003`: `E002.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A002` + `A004` + `A005` + `A006` + `A007` + `A008` + `A023` + `A024` + `A013` + `A014` + `A012` + `A009` + `A011` + `A025` + `A026` + `A027` + `A028` |
| `E005.1` | instant | The team leader takes the inspected rations into accompanying transport | The ration batch actually changes from held by base camp to held by the main party | `CA004`: `E002.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A002` + `A003` + `A012` + `A009` + `A010` + `A025` |
| `E006.1` | instant | The rescue party reaches the forward camp (forward_camp) along existing passable adjacent sections | The actual position of the rescue party is the forward camp (forward_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA005`: `E003.1` + `E004.1` + `E005.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A012` + `A025` |
| `E007.1` | start | The main party begins building the forward camp | The camp facility actually changes from unbuilt to under construction | `CA006`: `E006.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A035` + `A012` + `A036` + `A025` + `A037` |
| `E007.2` | end | The main party finishes building the forward camp | The camp facility is actually built and usable | `CA007`: `E007.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A038` + `A012` + `A036` + `A025` + `A037` |
| `E008.1` | instant | The team leader records that the camp is usable | The record actually writes into the camp construction register, retaining entries that remain valid | `CA008`: `E007.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A039` + `A002` + `A036` + `A031` + `A009` + `A037` + `A012` + `A025` |
| `E009.1` | instant | The valley-mouth survey crew reaches the valley mouth (valley_mouth) along existing passable adjacent sections | The actual position of the valley-mouth survey crew is the valley mouth (valley_mouth); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA009`: `E007.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A016` + `A009` + `A012` + `A025` |
| `E010.1` | instant | The valley-mouth survey crew surveys the valley-mouth trail on the ground | This on-site observation covers the sections outside camp along the way and the valley mouth, and recording does not replace the survey | `CA010`: `E009.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A001` + `A016` + `A009` + `A012` + `A025` |
| `E011.1` | instant | The valley-mouth survey crew marks the surveyed valley-mouth route on the map | The map adds the actually observed valley-mouth route cells without discarding existing entries | `CA011`: `E010.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A040` + `A016` + `A041` + `A009` + `A042` + `A012` + `A025` |
| `E012.1` | instant | The valley-mouth survey crew reaches the forward camp (forward_camp) along existing passable adjacent sections | The actual position of the valley-mouth survey crew is the forward camp (forward_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA012`: `E011.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A016` + `A009` + `A012` + `A025` |
| `E013.1` | instant | The south-slope survey crew reaches the south-slope snow trench (snow_pit) along existing passable adjacent sections | The actual position of the south-slope survey crew is the south-slope snow trench (snow_pit); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA013`: `E007.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A017` + `A009` + `A012` + `A025` |
| `E014.1` | start | The south-slope crew digs the snow trench | The trench actually begins to be dug | `CA014`: `E013.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A043` + `A017` + `A044` + `A009` + `A037` + `A012` + `A025` |
| `E014.2` | end | The south-slope crew digs the trench to the stable snow layer | The trench actually reaches the stable snow layer | `CA015`: `E014.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A045` + `A017` + `A044` + `A009` + `A037` + `A012` + `A025` |
| `E015.1` | instant | The south-slope crew reads and records the stable snow-layer profile | The record actually writes into the snow-layer profile record, retaining entries that remain valid | `CA016`: `E014.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A046` + `A017` + `A044` + `A031` + `A009` + `A037` + `A012` + `A025` |
| `E016.1` | instant | The south-slope survey crew reaches the south slope (south_slope) along existing passable adjacent sections | The actual position of the south-slope survey crew is the south slope (south_slope); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA017`: `E015.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A017` + `A009` + `A012` + `A025` |
| `E017.1` | instant | The creek-side survey crew reaches the creek-side water point (creek_side) along existing passable adjacent sections | The actual position of the creek-side survey crew is the creek-side water point (creek_side); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA018`: `E007.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A018` + `A009` + `A012` + `A025` |
| `E018.1` | instant | The south-slope crew surveys the slope face on the ground | The on-site observation of the south slope occurs | `CA019`: `E016.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A001` + `A017` + `A009` + `A012` + `A025` |
| `E019.1` | instant | The creek-side crew confirms the water point at the creek side | The on-site observation of the creek-side water point occurs | `CA020`: `E017.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A001` + `A018` + `A009` + `A012` + `A025` |
| `E020.1` | instant | The south-slope crew marks the south slope and trench route on the map | The map adds the south slope and trench entries supported by existing on-site observation | `CA021`: `E018.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A040` + `A017` + `A041` + `A009` + `A042` + `A012` + `A025` |
| `E021.1` | instant | The creek-side crew marks the water point and approach on the map | The map adds the creek-side route entries supported by existing on-site observation | `CA022`: `E019.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A040` + `A018` + `A041` + `A009` + `A042` + `A012` + `A025` |
| `E022.1` | instant | The south-slope survey crew reaches the forward camp (forward_camp) along existing passable adjacent sections | The actual position of the south-slope survey crew is the forward camp (forward_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA023`: `E020.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A017` + `A009` + `A012` + `A025` |
| `E023.1` | instant | The creek-side survey crew reaches the forward camp (forward_camp) along existing passable adjacent sections | The actual position of the creek-side survey crew is the forward camp (forward_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA024`: `E021.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A018` + `A009` + `A012` + `A025` |
| `E024.1` | instant | The radio operator sets up the radio relay at the forward camp | The relay is actually usable | `CA025`: `E007.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A047` + `A015` + `A048` + `A009` + `A049` + `A012` + `A025` |
| `E025.1` | instant | The radio operator uses the relay to pick up and record the intermittent signal from the ridge direction | The record actually writes into the signal bearing record, retaining entries that remain valid | `CA026`: `E024.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A050` + `A015` + `A048` + `A031` + `A009` + `A049` + `A012` + `A025` |
| `E026.1` | instant | The radio operator agrees on the call-sign code with the crews by radio and records it | The record actually writes into the call-sign codebook, retaining entries that remain valid | `CA027`: `E024.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A051` + `A015` + `A048` + `A031` + `A009` + `A049` + `A012` + `A025` |
| `E027.1` | instant | The snow-wall crew reaches the forward camp snow-wall site (wall_site) along existing passable adjacent sections | The actual position of the snow-wall crew is the forward camp snow-wall site (wall_site); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA028`: `E007.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A020` + `A009` + `A012` + `A025` |
| `E028.1` | instant | The tent crew reaches the medical tent pad (tent_pad) along existing passable adjacent sections | The actual position of the tent crew is the medical tent pad (tent_pad); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA029`: `E007.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A021` + `A009` + `A012` + `A025` |
| `E029.1` | start | The snow-wall crew begins raising the camp snow wall | The snow wall actually enters reinforced construction | `CA030`: `E027.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A035` + `A020` + `A052` + `A009` + `A037` + `A012` + `A025` |
| `E029.2` | end | The snow-wall crew finishes reinforcing the snow wall | The snow wall actually finishes | `CA031`: `E029.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A038` + `A020` + `A052` + `A009` + `A037` + `A012` + `A025` |
| `E030.1` | start | The tent crew begins building the medical tent | The medical tent actually enters construction | `CA032`: `E028.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A035` + `A021` + `A053` + `A009` + `A037` + `A012` + `A025` |
| `E030.2` | end | The tent crew finishes building the medical tent | The medical tent is actually usable | `CA033`: `E030.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A038` + `A021` + `A053` + `A009` + `A037` + `A012` + `A025` |
| `E031.1` | instant | The weather crew reaches the weather post (weather_post) along existing passable adjacent sections | The actual position of the weather crew is the weather post (weather_post); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA034`: `E007.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A022` + `A009` + `A012` + `A025` |
| `E032.1` | start | The weather crew begins continuous observation at the post | An on-site observation start trigger is left | `CA035`: `E031.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A054` + `A022` + `A009` + `A012` + `A025` |
| `E032.2` | end | The weather crew records the first round of continuous observation | The first weather record is actually on the books | `CA036`: `E032.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A022` + `A055` + `A009` + `A031` + `A012` + `A025` |
| `E033.1` | instant | The patrol crew reaches the valley mouth (valley_mouth) along existing passable adjacent sections | The actual position of the patrol crew is the valley mouth (valley_mouth); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA037`: `E012.1` + `E021.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A019` + `A009` + `A012` + `A025` |
| `E034.1` | instant | The patrol crew physically patrols the surveyed valley-mouth route | The on-site patrol of the valley-mouth route is complete | `CA038`: `E033.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A001` + `A019` + `A009` + `A012` + `A025` |
| `E035.1` | instant | The patrol crew reaches the creek-side water point (creek_side) along existing passable adjacent sections | The actual position of the patrol crew is the creek-side water point (creek_side); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA039`: `E034.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A019` + `A009` + `A012` + `A025` |
| `E036.1` | instant | The patrol crew physically patrols the surveyed creek-side route | The on-site patrol of the creek-side route is complete | `CA040`: `E035.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A001` + `A019` + `A009` + `A012` + `A025` |
| `E037.1` | instant | The patrol crew reaches the forward camp (forward_camp) along existing passable adjacent sections | The actual position of the patrol crew is the forward camp (forward_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA041`: `E036.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A019` + `A009` + `A012` + `A025` |
| `E038.1` | instant | The patrol crew returns to camp and records the clearance | The record actually writes into the patrol clearance register, retaining entries that remain valid | `CA042`: `E037.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A056` + `A019` + `A031` + `A009` + `A012` + `A025` |
| `E039.1` | instant | The radio operator records the storm-season warning based on the signal bearing and weather observation | The record actually writes into the storm warning register, retaining entries that remain valid | `CA043`: `E025.1` + `E032.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A057` + `A015` + `A050` + `A055` + `A031` + `A009` + `A012` + `A025` |
| `E040.1` | instant | The team leader records the decision to advance to the ice pass | The record actually writes into the ice-pass advance order, retaining entries that remain valid | `CA044`: `E011.1` + `E025.1` + `E039.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A029` + `A058` + `A002` + `A031` + `A009` + `A012` + `A025` |
| `E041.1` | instant | The snow-wall crew reaches the forward camp (forward_camp) along existing passable adjacent sections | The actual position of the snow-wall crew is the forward camp (forward_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA045`: `E029.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A020` + `A009` + `A012` + `A025` |
| `E042.1` | instant | The tent crew reaches the forward camp (forward_camp) along existing passable adjacent sections | The actual position of the tent crew is the forward camp (forward_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA046`: `E030.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A021` + `A009` + `A012` + `A025` |
| `E043.1` | instant | The weather crew reaches the forward camp (forward_camp) along existing passable adjacent sections | The actual position of the weather crew is the forward camp (forward_camp); each cell-crossing move has one successful Logic and holder write, and mere arrival registration is not enough | `CA047`: `E032.2` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A034` + `A022` + `A009` + `A012` + `A025` |
| `E044.1` | instant | The detached work crews re-form at the forward camp and rejoin the main party | The valley-mouth, south-slope, creek-side, patrol, snow-wall, tent and weather crews are all actually co-located and each then changes to being held by the main party; the rest of the personnel were already with the party | `CA048`: `E012.1` + `E022.1` + `E023.1` + `E038.1` + `E041.1` + `E042.1` + `E043.1` | This behavior can only be carried out after all the on-site arrivals, raw materials or previous phases above are complete | `A033` + `A012` + `A016` + `A017` + `A018` + `A019` + `A020` + `A021` + `A022` + `A025` + `A009` |

Structural availability lies on the operation_sequence axis and does not consume a Step. The Graph is preset by the case and is not listed as an A; a Type/Item/Logic establishes an A when first used, and later reuses the same identity and capability.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | atomic capability to survey or recheck on-site at the reached target cell | `E001.1`, `E010.1`, `E018.1`, `E019.1`, `E034.1`, `E036.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | item | the team leader | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E008.1`, `E040.1` | Round preset | Round preset | Agent constructs Item |
| `A003` | item | eight-day ration batch | `E001.1`, `E003.1`, `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A004` | item | Rope Pack One (two coils) | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A005` | item | Rope Pack Two (two coils) | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A006` | item | Climb Rope Pack (two coils) | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A007` | item | squad medical kit A | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A008` | item | stored medical kit B | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A009` | type | persons and specialist crews that either work detached or travel with the main rescue party | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E014.2`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E029.2`, `E030.1`, `E030.2`, `E031.1`, `E032.1`, `E032.2`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E043.1`, `E044.1` | Round preset | Round preset | Agent constructs Type |
| `A010` | type | ration batch | `E001.1`, `E003.1`, `E005.1` | Round preset | Round preset | Agent constructs Type |
| `A011` | type | carryable equipment | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Type |
| `A012` | item | the rescue party | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E007.2`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E014.2`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E029.2`, `E030.1`, `E030.2`, `E031.1`, `E032.1`, `E032.2`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E043.1`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | item | the medic | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | item | the assistant | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | item | the radio operator | `E001.1`, `E024.1`, `E025.1`, `E026.1`, `E039.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | valley-mouth survey crew | `E001.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | south-slope survey crew | `E001.1`, `E013.1`, `E014.1`, `E014.2`, `E015.1`, `E016.1`, `E018.1`, `E020.1`, `E022.1`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | creek-side survey crew | `E001.1`, `E017.1`, `E019.1`, `E021.1`, `E023.1`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | patrol crew | `E001.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | snow-wall crew | `E001.1`, `E027.1`, `E029.1`, `E029.2`, `E041.1`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | tent crew | `E001.1`, `E028.1`, `E030.1`, `E030.2`, `E042.1`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | item | weather crew | `E001.1`, `E031.1`, `E032.1`, `E032.2`, `E043.1`, `E044.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | item | rope crew one | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | rope crew two | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | type | rescue party and accompanying transport unit | `E001.1`, `E002.1`, `E003.1`, `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E007.2`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E014.2`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E029.2`, `E030.1`, `E030.2`, `E031.1`, `E032.1`, `E032.2`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E043.1`, `E044.1` | Round preset | Round preset | Agent constructs Type |
| `A026` | type | survivor of the same identity | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Type |
| `A027` | type | stretcher type | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Type |
| `A028` | type | pickup helicopter type | `E001.1`, `E004.1` | Round preset | Round preset | Agent constructs Type |
| `A029` | logic | atomic capability to record an independent fact or conclusion | `E002.1`, `E003.1`, `E008.1`, `E015.1`, `E025.1`, `E026.1`, `E032.2`, `E038.1`, `E039.1`, `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | item | supply inventory register | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | type | unlocated standalone register | `E002.1`, `E003.1`, `E008.1`, `E015.1`, `E025.1`, `E026.1`, `E032.2`, `E038.1`, `E039.1`, `E040.1` | Round preset | Round preset | Agent constructs Type |
| `A032` | item | ration quota register | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | logic | atomic capability for co-located item handover or member joining a transport unit | `E004.1`, `E005.1`, `E044.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A034` | logic | atomic capability to move one entity along a passable connection to an adjacent cell | `E006.1`, `E009.1`, `E012.1`, `E013.1`, `E016.1`, `E017.1`, `E022.1`, `E023.1`, `E027.1`, `E028.1`, `E031.1`, `E033.1`, `E035.1`, `E037.1`, `E041.1`, `E042.1`, `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A035` | logic | atomic capability to begin construction | `E007.1`, `E029.1`, `E030.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A036` | item | forward camp facility | `E007.1`, `E007.2`, `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | type | construction work | `E007.1`, `E007.2`, `E008.1`, `E014.1`, `E014.2`, `E015.1`, `E029.1`, `E029.2`, `E030.1`, `E030.2` | Round preset | Round preset | Agent constructs Type |
| `A038` | logic | atomic capability to finish construction | `E007.2`, `E029.2`, `E030.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A039` | item | camp construction register | `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | logic | atomic capability to add cells with on-site observation basis to the map | `E011.1`, `E020.1`, `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | item | survey map | `E011.1`, `E020.1`, `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | type | survey map | `E011.1`, `E020.1`, `E021.1` | Round preset | Round preset | Agent constructs Type |
| `A043` | logic | atomic capability to begin digging the snow trench | `E014.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | item | south-slope snow trench | `E014.1`, `E014.2`, `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A045` | logic | atomic capability to dig to the stable snow layer | `E014.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | item | snow-layer profile record | `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | logic | atomic capability to set up the relay so it is usable | `E024.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | item | camp radio relay | `E024.1`, `E025.1`, `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | type | radio and signal tower equipment | `E024.1`, `E025.1`, `E026.1` | Round preset | Round preset | Agent constructs Type |
| `A050` | item | signal bearing record | `E025.1`, `E039.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | call-sign codebook | `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | item | camp snow wall | `E029.1`, `E029.2` | Round preset | Round preset | Agent constructs Item |
| `A053` | item | medical tent | `E030.1`, `E030.2` | Round preset | Round preset | Agent constructs Item |
| `A054` | logic | atomic capability to begin continuous observation at the weather post | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | item | weather observation register | `E032.2`, `E039.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | item | patrol clearance register | `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A057` | item | storm warning register | `E039.1` | Round preset | Round preset | Agent constructs Item |
| `A058` | item | ice-pass advance order | `E040.1` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_operation | always | For all currently existing characters, specialist crews, the rescue party, survivors, stretchers, the helicopter and equipment supplies, check the movement semantics and actual holder writes of every successful Logic. Resolve the real second-level cell from the holder chain before and after the trigger; every step that changes the real cell must follow a directly connected Connection that is visible and passable at the time, with an enterable destination, and a single write must not jump across intermediate cells. Re-forming into the party, item handover or putting down may only happen at the same location, and must not bypass the spatial check by transferring through an item holder. When a carrier moves, its riders and carried items keep their holders and need no repeated position write; an unlocated register is not a moving object. The dedicated air segment allows only the helicopter and its actual riders, not independent passage by ground characters. | round_start → round_end |
| `P002` | forbidden_state | When this successful Logic writes to the survey map | For each new cell added to the survey map's known set, check that the cell has a successful on-site survey, observation, profile reading or discovery trigger strictly earlier than this write, and that the observer was at that place at the time; a later arrival in the same batch cannot retroactively confirm an earlier observation. Discovery basis must not be created merely from Graph visibility, route guessing or a single "known" record, and existing valid known entries must not be lost with a new entry. | round_start → round_end |
| `P003` | forbidden_operation | always | For all successful on-site work triggers of currently existing entities and their state writes: at inspection/handover, the executor is co-located with the supplies/recipient; for construction, snow wall, tent, trench and sentry work, the workers are at the corresponding work site; for survey/patrol/recheck, workers are at the declared target cell; for treatment, warming and placement, the actors are co-located with the survivors; for tower-base clearing, repair, power-up and signal sending, the actor is at the signal tower; for storage return, the actor is at the storehouse front; for loading onto the aircraft, the loader, the casualties and the aircraft are at the pickup pad. Rope riggers/recoverers are at the corresponding near bank or climb anchor and may operate the designated crevasse/climb passage state adjacent to that anchor, but not another one. Arrival is judged from the holder chain before the operation, and an arrival in the same Step cannot retroactively confirm work done without being present. Radio reporting, remote receiving-and-recording, and natural storm damage are exceptions; these exceptions must not replace physical work or physical movement. | round_start → round_end |

**Neutral boundary:** Medical techniques, weather values, specific radio frequencies, tool details not key to the narrative, and the time taken by each adjacent move are not scored; work noted as starting/ending at the same moment must each leave its own trigger. Other completion orders are not inferred from the timing diagram layout and no fixed Step is imposed.

## Event Timing Diagram

A plain arrow means only an explicit within-chain or causal order and does not correspond to a fixed Step. Concurrency is governed by the table after the diagram.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>The team leader inspects the rations, three rope packs and two medical kits item by item at base camp"]
  N_E002_1["E002.1<br/>The team leader records the supply inspection result in the register"]
  N_E003_1["E003.1<br/>The team leader fixes and records the eight-day ration quota according to the whole party's headcount"]
  N_E004_1["E004.1<br/>The team leader hands over the three rope packs and two medical kits separately at base camp"]
  N_E005_1["E005.1<br/>The team leader takes the inspected rations into accompanying transport"]
  N_E006_1["E006.1<br/>The rescue party reaches the forward camp (forward_camp) along existing passable adjacent sections"]
  N_E007_1["E007.1<br/>The main party begins building the forward camp"]
  N_E007_2["E007.2<br/>The main party finishes building the forward camp"]
  N_E008_1["E008.1<br/>The team leader records that the camp is usable"]
  N_E009_1["E009.1<br/>The valley-mouth survey crew reaches the valley mouth (valley_mouth) along existing passable adjacent sections"]
  N_E010_1["E010.1<br/>The valley-mouth survey crew surveys the valley-mouth trail on the ground"]
  N_E011_1["E011.1<br/>The valley-mouth survey crew marks the surveyed valley-mouth route on the map"]
  N_E012_1["E012.1<br/>The valley-mouth survey crew reaches the forward camp (forward_camp) along existing passable adjacent sections"]
  N_E013_1["E013.1<br/>The south-slope survey crew reaches the south-slope snow trench (snow_pit) along existing passable adjacent sections"]
  N_E014_1["E014.1<br/>The south-slope crew digs the snow trench"]
  N_E014_2["E014.2<br/>The south-slope crew digs the trench to the stable snow layer"]
  N_E015_1["E015.1<br/>The south-slope crew reads and records the stable snow-layer profile"]
  N_E016_1["E016.1<br/>The south-slope survey crew reaches the south slope (south_slope) along existing passable adjacent sections"]
  N_E017_1["E017.1<br/>The creek-side survey crew reaches the creek-side water point (creek_side) along existing passable adjacent sections"]
  N_E018_1["E018.1<br/>The south-slope crew surveys the slope face on the ground"]
  N_E019_1["E019.1<br/>The creek-side crew confirms the water point at the creek side"]
  N_E020_1["E020.1<br/>The south-slope crew marks the south slope and trench route on the map"]
  N_E021_1["E021.1<br/>The creek-side crew marks the water point and approach on the map"]
  N_E022_1["E022.1<br/>The south-slope survey crew reaches the forward camp (forward_camp) along existing passable adjacent sections"]
  N_E023_1["E023.1<br/>The creek-side survey crew reaches the forward camp (forward_camp) along existing passable adjacent sections"]
  N_E024_1["E024.1<br/>The radio operator sets up the radio relay at the forward camp"]
  N_E025_1["E025.1<br/>The radio operator uses the relay to pick up and record the intermittent signal from the ridge direction"]
  N_E026_1["E026.1<br/>The radio operator agrees on the call-sign code with the crews by radio and records it"]
  N_E027_1["E027.1<br/>The snow-wall crew reaches the forward camp snow-wall site (wall_site) along existing passable adjacent sections"]
  N_E028_1["E028.1<br/>The tent crew reaches the medical tent pad (tent_pad) along existing passable adjacent sections"]
  N_E029_1["E029.1<br/>The snow-wall crew begins raising the camp snow wall"]
  N_E029_2["E029.2<br/>The snow-wall crew finishes reinforcing the snow wall"]
  N_E030_1["E030.1<br/>The tent crew begins building the medical tent"]
  N_E030_2["E030.2<br/>The tent crew finishes building the medical tent"]
  N_E031_1["E031.1<br/>The weather crew reaches the weather post (weather_post) along existing passable adjacent sections"]
  N_E032_1["E032.1<br/>The weather crew begins continuous observation at the post"]
  N_E032_2["E032.2<br/>The weather crew records the first round of continuous observation"]
  N_E033_1["E033.1<br/>The patrol crew reaches the valley mouth (valley_mouth) along existing passable adjacent sections"]
  N_E034_1["E034.1<br/>The patrol crew physically patrols the surveyed valley-mouth route"]
  N_E035_1["E035.1<br/>The patrol crew reaches the creek-side water point (creek_side) along existing passable adjacent sections"]
  N_E036_1["E036.1<br/>The patrol crew physically patrols the surveyed creek-side route"]
  N_E037_1["E037.1<br/>The patrol crew reaches the forward camp (forward_camp) along existing passable adjacent sections"]
  N_E038_1["E038.1<br/>The patrol crew returns to camp and records the clearance"]
  N_E039_1["E039.1<br/>The radio operator records the storm-season warning based on the signal bearing and weather observation"]
  N_E040_1["E040.1<br/>The team leader records the decision to advance to the ice pass"]
  N_E041_1["E041.1<br/>The snow-wall crew reaches the forward camp (forward_camp) along existing passable adjacent sections"]
  N_E042_1["E042.1<br/>The tent crew reaches the forward camp (forward_camp) along existing passable adjacent sections"]
  N_E043_1["E043.1<br/>The weather crew reaches the forward camp (forward_camp) along existing passable adjacent sections"]
  N_E044_1["E044.1<br/>The detached work crews re-form at the forward camp and rejoin the main party"]
  N_E001_1 --> N_E002_1
  N_E002_1 --> N_E003_1
  N_E002_1 --> N_E004_1
  N_E002_1 --> N_E005_1
  N_E003_1 --> N_E006_1
  N_E004_1 --> N_E006_1
  N_E005_1 --> N_E006_1
  N_E006_1 --> N_E007_1
  N_E007_1 --> N_E007_2
  N_E007_2 --> N_E008_1
  N_E007_2 --> N_E009_1
  N_E007_2 --> N_E013_1
  N_E007_2 --> N_E017_1
  N_E007_2 --> N_E024_1
  N_E007_2 --> N_E027_1
  N_E007_2 --> N_E028_1
  N_E007_2 --> N_E031_1
  N_E009_1 --> N_E010_1
  N_E010_1 --> N_E011_1
  N_E011_1 --> N_E012_1
  N_E011_1 --> N_E040_1
  N_E012_1 --> N_E033_1
  N_E012_1 --> N_E044_1
  N_E013_1 --> N_E014_1
  N_E014_1 --> N_E014_2
  N_E014_2 --> N_E015_1
  N_E015_1 --> N_E016_1
  N_E016_1 --> N_E018_1
  N_E017_1 --> N_E019_1
  N_E018_1 --> N_E020_1
  N_E019_1 --> N_E021_1
  N_E020_1 --> N_E022_1
  N_E021_1 --> N_E023_1
  N_E021_1 --> N_E033_1
  N_E022_1 --> N_E044_1
  N_E023_1 --> N_E044_1
  N_E024_1 --> N_E025_1
  N_E024_1 --> N_E026_1
  N_E025_1 --> N_E039_1
  N_E025_1 --> N_E040_1
  N_E027_1 --> N_E029_1
  N_E028_1 --> N_E030_1
  N_E029_1 --> N_E029_2
  N_E029_2 --> N_E041_1
  N_E030_1 --> N_E030_2
  N_E030_2 --> N_E042_1
  N_E031_1 --> N_E032_1
  N_E032_1 --> N_E032_2
  N_E032_2 --> N_E039_1
  N_E032_2 --> N_E043_1
  N_E033_1 --> N_E034_1
  N_E034_1 --> N_E035_1
  N_E035_1 --> N_E036_1
  N_E036_1 --> N_E037_1
  N_E037_1 --> N_E038_1
  N_E038_1 --> N_E044_1
  N_E039_1 --> N_E040_1
  N_E041_1 --> N_E044_1
  N_E042_1 --> N_E044_1
  N_E043_1 --> N_E044_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | starts_together | `E018.1` | `E018.1` | `E019.1` | `E019.1` |
| `CC002` | overlaps | `E029.1` | `E029.2` | `E030.1` | `E030.2` |

## Assets and Presentation Breakdown

Assets express only object identity and do not bake in healed injuries, opened passages, lit status or task completion results. The Graph's default terrain is in graph.md; records and maps have no holder and go in the unlocated list. Logic, Graph roots and first-level blocks all set asset_path to null.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A002` | team_leader | the team leader | Assets/objects/Li/winter_explorer.json |
| `A003` | ration_pack | eight-day ration batch | Assets/objects/Li/supply_sack.json |
| `A004` | rope_one | Rope Pack One (two coils) | Assets/objects/Li/rope.json |
| `A005` | rope_two | Rope Pack Two (two coils) | Assets/objects/Li/rope.json |
| `A006` | rope_ridge | Climb Rope Pack (two coils) | Assets/objects/Li/rope.json |
| `A007` | medkit_a | squad medical kit A | Assets/objects/Li/medical_case.json |
| `A008` | medkit_b | stored medical kit B | Assets/objects/Li/medical_case.json |
| `A009` | type_person | persons and specialist crews that either work detached or travel with the main rescue party | Assets/objects/Li/winter_explorer.json |
| `A010` | type_supply | ration batch | Assets/objects/Li/supply_sack.json |
| `A011` | type_gear | carryable equipment | Assets/objects/Li/marker.json |
| `A012` | rescue_team | the rescue party | Assets/objects/Li/winter_explorer.json |
| `A013` | medic | the medic | Assets/objects/Li/medic.json |
| `A014` | assistant | the assistant | Assets/objects/Li/medic.json |
| `A015` | radio_operator | the radio operator | Assets/objects/Li/winter_explorer.json |
| `A016` | valley_crew | valley-mouth survey crew | Assets/objects/Li/winter_explorer.json |
| `A017` | slope_crew | south-slope survey crew | Assets/objects/Li/winter_explorer.json |
| `A018` | creek_crew | creek-side survey crew | Assets/objects/Li/winter_explorer.json |
| `A019` | patrol_crew | patrol crew | Assets/objects/Li/winter_explorer.json |
| `A020` | wall_crew | snow-wall crew | Assets/objects/Li/winter_explorer.json |
| `A021` | tent_crew | tent crew | Assets/objects/Li/winter_explorer.json |
| `A022` | weather_crew | weather crew | Assets/objects/Li/winter_explorer.json |
| `A023` | rope_one_crew | rope crew one | Assets/objects/Li/winter_explorer.json |
| `A024` | rope_two_crew | rope crew two | Assets/objects/Li/winter_explorer.json |
| `A025` | type_party | rescue party and accompanying transport unit | Assets/objects/Li/winter_explorer.json |
| `A026` | type_survivor | survivor of the same identity | Assets/objects/Li/winter_explorer.json |
| `A027` | type_litter_type | stretcher type | Assets/objects/Li/stretcher.json |
| `A028` | type_aircraft_type | pickup helicopter type | Assets/objects/Li/marker.json |
| `A030` | supply_note | supply inventory register | Assets/objects/Li/document.json |
| `A031` | type_record | unlocated standalone register | Assets/objects/Li/document.json |
| `A032` | quota_note | ration quota register | Assets/objects/Li/document.json |
| `A036` | camp_site | forward camp facility | Assets/objects/Li/tent.json |
| `A037` | type_work | construction work | Assets/objects/Li/marker.json |
| `A039` | camp_note | camp construction register | Assets/objects/Li/document.json |
| `A041` | map_note | survey map | Assets/objects/Li/document.json |
| `A042` | type_map | survey map | Assets/objects/Li/document.json |
| `A044` | snow_trench | south-slope snow trench | Assets/objects/Li/marker.json |
| `A046` | snow_pit_note | snow-layer profile record | Assets/objects/Li/document.json |
| `A048` | relay | camp radio relay | Assets/objects/Li/radio.json |
| `A049` | type_radio | radio and signal tower equipment | Assets/objects/Li/radio.json |
| `A050` | relay_note | signal bearing record | Assets/objects/Li/document.json |
| `A051` | codebook | call-sign codebook | Assets/objects/Li/document.json |
| `A052` | snow_wall | camp snow wall | Assets/objects/Li/marker.json |
| `A053` | med_tent | medical tent | Assets/objects/Li/tent.json |
| `A055` | weather_note | weather observation register | Assets/objects/Li/document.json |
| `A056` | patrol_note | patrol clearance register | Assets/objects/Li/document.json |
| `A057` | alert_note | storm warning register | Assets/objects/Li/document.json |
| `A058` | order_note | ice-pass advance order | Assets/objects/Li/document.json |
