# Round 2 Details

## Round Input

> # Round 2: March Along the Ridge
>
> The convoy has halted at the ridge mouth; the Relay Post checks the seals on the thirty wagons and records them as intact. The escort teams leave the convoy to set up posts at the Wind Gap and the flank guard position respectively, then return to the ridge mouth to rejoin; the advance scout goes to the official road to watch for cavalry movement and returns to the ridge mouth to report. The convoy reaches the Ridge-Top Transfer Stack upstream of the landslide; after unsealing, the three batches of 300 dan of army grain are unloaded into the stack separately, counted without discrepancy and registered, and only then does reloading begin. The stack holds 400 dan and was empty before it was opened; capacity is not treated as grain on hand.
>
> During reloading the engineers go from the ridge mouth to the landslide upstream work site and begin clearing, and only when it is actually cleared is the landslide road section opened. Clearing and reloading run in parallel, but the hands for loading and for clearing are independent of each other. The three grain batches are reloaded onto their original wagon groups, and the end of reloading is registered; the engineers return to the stack and rejoin the convoy. Only when the road and the reloading are both ready does the convoy pass the landslide section, reach the ridge waist and make camp, and the camp is registered.
>
> The Road Marker Team leaves camp, reaches the forward marker row and actually extends the markers before returning; the Water Team takes empty water skins to the mountain stream and draws twenty units of water, then returns to camp with the convoy. The spring may give twenty units this time and the water skin holds twenty; drawing water and the register cannot add water from nothing. Before the grain is handed over it is still not drawn upon, and quantities must not be negative or over capacity.

## Events, Structural Availability and Contradiction Probes

Carried-over real 30 wagons, 300 dan and people holders; the two posts are different facilities on different cells, and the post facility remains after the setting-up people return. The engineers, the Road Marker Team and the Water Team are independent hands, and the whole main body is not remote-controlled to different places.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E046` | Relay Post inspects the convoy arriving at the ridge mouth | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Record the ridge-mouth handover check | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Escort teams reach the Wind Gap | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Set up the Wind Gap guard post | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Escort teams reach the flank guard post | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Set up the second guard post | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Escort teams return to the ridge mouth | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Escort teams rejoin the convoy | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Advance scout reaches the official-road observation point | `E054.1` | `E054.1` → `E054.1` |
| `E055` | Advance scout observes the cavalry | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Advance scout returns to the ridge mouth | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Register the official-road cavalry intelligence | `E057.1` | `E057.1` → `E057.1` |
| `E058` | Main body sets out again | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Main body reaches the upstream stack | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Main body halts at the unloading point | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Stack clerk unseals | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Stack clerk begins unloading grain | `E062.1` → `E062.2` | `E062.1` → `E062.2` |
| `E063` | Main batch unloaded into the stack | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Rear batch unloaded into the stack | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Heavy-wagon batch unloaded into the stack | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Stack clerk counts the stored grain | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Register the entry into the stack and the count result | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Stack clerk begins reloading | `E068.1` → `E068.2` | `E068.1` → `E068.2` |
| `E069` | Main batch reloaded onto the main wagons | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Rear batch reloaded onto the rear wagons | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Heavy-wagon batch reloaded onto the heavy wagons | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Register the reloading complete | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Engineers reach the landslide upstream work site | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Engineers begin clearing the landslide | `E074.1` → `E074.2` | `E074.1` → `E074.2` |
| `E075` | Open the landslide cell | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Engineers return to the stack | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Engineers join the main body | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Main body sets out from the stack | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Main body actually passes the cleared landslide | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Main body reaches the ridge-waist camp | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Main body makes camp | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Register the ridge-waist camp | `E082.1` | `E082.1` → `E082.1` |
| `E083` | Road Marker Team reaches the forward markers | `E083.1` | `E083.1` → `E083.1` |
| `E084` | Actually extend the markers | `E084.1` | `E084.1` → `E084.1` |
| `E085` | Road Marker Team returns to camp | `E085.1` | `E085.1` → `E085.1` |
| `E086` | Road Marker Team rejoins | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Water Team brings the empty skins to the mountain stream | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Withdraw twenty units from the spring water | `E088.1` → `E088.2` | `E088.1` → `E088.2` |
| `E089` | Water Team returns to camp with full skins | `E089.1` | `E089.1` → `E089.1` |
| `E090` | Water Team rejoins | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Record the markers and the water resupply | `E091.1` | `E091.1` → `E091.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E046.1 | instant | Relay Post inspects the convoy arriving at the ridge mouth | Main body seal changes from sealed to verified | CA052: E039.2 + E021.1 | People and wagons must be at the ridge mouth before the handover check | A079 + A005 + A034 + A018 + A006 |
| E047.1 | instant | Record the ridge-mouth handover check | relay_book appends that the seals of 30 wagons are intact | CA053: E046.1 | Recorded after the on-site check | A003 + A009 + A034 + A035 |
| E048.1 | instant | Escort teams reach the Wind Gap | escort_teams leaves the main body and moves along the road to wind_gap | CA054: E047.1 | Reaches the first post | A001 + A005 + A024 |
| E049.1 | instant | Set up the Wind Gap guard post | guard_post_a.phase changes from unset to posted | CA055: E048.1 | First on-site post setting | A080 + A010 + A066 + A024 + A005 |
| E050.1 | instant | Escort teams reach the flank guard post | escort_teams actually reaches guard_post_r | CA056: E049.1 | Reaches the second site | A001 + A005 + A024 |
| E051.1 | instant | Set up the second guard post | guard_post_b.phase changes from unset to posted | CA057: E050.1 | Separate posts cannot be written as one | A080 + A010 + A067 + A024 + A005 |
| E052.1 | instant | Escort teams return to the ridge mouth | escort_teams actually reaches ridge_entry | CA058: E051.1 | Returns to the convoy | A001 + A005 + A024 |
| E053.1 | instant | Escort teams rejoin the convoy | escort_teams holder changes back to grain_convoy | CA059: E052.1 | Reforms in the same place | A002 + A005 + A006 + A024 + A018 |
| E054.1 | instant | Advance scout reaches the official-road observation point | scout_post actually reaches official_road | CA060: E047.1 | Scouting is not knowledge from afar | A001 + A005 + A032 |
| E055.1 | instant | Advance scout observes the cavalry | scout_post.phase changes from posted to observed | CA061: E054.1 | Observes on the public official road | A081 + A005 + A032 |
| E056.1 | instant | Advance scout returns to the ridge mouth | scout_post actually reaches ridge_entry | CA062: E055.1 | Returns to report | A001 + A005 + A032 |
| E057.1 | instant | Register the official-road cavalry intelligence | enemy_report records what was actually observed | CA063: E056.1 | Observe first, then report | A003 + A009 + A032 + A068 |
| E058.1 | instant | Main body sets out again | Main body phase changes from halted to marching | CA064: E053.1 + E057.1 | Escorts back and intelligence clear | A062 + A006 + A018 |
| E059.1 | instant | Main body reaches the upstream stack | Main body and the three grain batches reach stack_hut, not passing the closed landslide first | CA065: E058.1 | Present before unloading | A001 + A006 + A018 |
| E060.1 | instant | Main body halts at the unloading point | Main body phase changes to halted | CA066: E059.1 | Halts after arriving | A063 + A006 + A018 |
| E061.1 | instant | Stack clerk unseals | Main body seal changes from verified to opened | CA067: E060.1 | Opened after the on-site check | A082 + A005 + A069 + A018 + A006 |
| E062.1 | start | Stack clerk begins unloading grain | ridge_stack.phase changes from empty to unloading | CA068: E061.1 | Unloads only after unsealing | A083 + A008 + A070 + A069 + A005 |
| E063.1 | instant | Main batch unloaded into the stack | army_grain holder changes from main_wagons to ridge_stack, 220 dan kept | CA069: E062.1 | Main batch unloaded independently in the same place | A002 + A007 + A008 + A026 + A070 + A069 + A005 |
| E064.1 | instant | Rear batch unloaded into the stack | reserve_grain holder changes to ridge_stack, 40 dan kept | CA070: E062.1 | Rear batch unloaded independently in the same place | A002 + A007 + A008 + A027 + A070 + A069 + A005 |
| E065.1 | instant | Heavy-wagon batch unloaded into the stack | heavy_grain holder changes to ridge_stack, 40 dan kept | CA071: E062.1 | Heavy batch unloaded independently in the same place | A002 + A007 + A008 + A028 + A070 + A069 + A005 |
| E062.2 | end | Unloading complete | ridge_stack.phase changes from unloading to stored, actual content 300 | CA072: E063.1 + E064.1 + E065.1 | All three batches entered the stack | A084 + A008 + A070 + A069 + A005 |
| E066.1 | instant | Stack clerk counts the stored grain | ridge_stack.checked changes from 0 to 300, not treating the count as new stock | CA073: E062.2 | Counted only after the goods enter the stack | A065 + A008 + A070 + A069 + A005 |
| E067.1 | instant | Register the entry into the stack and the count result | stack_book records that the three batches of 300 dan have entered the stack and been counted | CA074: E066.1 | Recorded after entry and count | A003 + A009 + A071 + A069 |
| E068.1 | start | Stack clerk begins reloading | ridge_stack.phase changes from stored to reloading | CA075: E067.1 | Reloads after counting | A085 + A008 + A070 + A069 + A005 |
| E069.1 | instant | Main batch reloaded onto the main wagons | army_grain holder returns to main_wagons, 220 unchanged | CA076: E068.1 | Actually reloaded | A002 + A007 + A006 + A026 + A019 + A069 + A005 |
| E070.1 | instant | Rear batch reloaded onto the rear wagons | reserve_grain holder returns to reserve_wagons, 40 unchanged | CA077: E068.1 | Reloaded independently | A002 + A007 + A006 + A027 + A020 + A069 + A005 |
| E071.1 | instant | Heavy-wagon batch reloaded onto the heavy wagons | heavy_grain holder returns to heavy_wagons, 40 unchanged | CA078: E068.1 | Reloaded independently | A002 + A007 + A006 + A028 + A021 + A069 + A005 |
| E068.2 | end | Reloading complete | ridge_stack.phase changes to emptied and its contained grain actually to zero; checked 300 is kept as the last-check history | CA079: E069.1 + E070.1 + E071.1 | Ends after all are reloaded | A086 + A008 + A070 + A069 + A005 |
| E072.1 | instant | Register the reloading complete | stack_book keeps the entry record and appends that the three batches have been reloaded and the stack is now empty | CA080: E068.2 | Does not overwrite earlier facts | A003 + A009 + A071 + A069 |
| E073.1 | instant | Engineers reach the landslide upstream work site | engineer_team moves from the ridge mouth to slide_work | CA081: E057.1 | Present before clearing | A001 + A005 + A072 |
| E074.1 | start | Engineers begin clearing the landslide | slide_obstacle.phase changes from blocked to clearing | CA082: E073.1 | In position at the work site | A087 + A010 + A073 + A072 + A005 |
| E074.2 | end | Engineers finish clearing the landslide | slide_obstacle.phase changes to cleared | CA083: E074.1 | Truly finishes the work | A088 + A010 + A073 + A072 + A005 |
| E075.1 | instant | Open the landslide cell | slide_wash.state.enterable changes from false to true | CA084: E074.2 | Passable only after clearing | A089 + A072 + A005 + A073 + A010 |
| E076.1 | instant | Engineers return to the stack | engineer_team actually reaches stack_hut | CA085: E075.1 | Regroups after work | A001 + A005 + A072 |
| E077.1 | instant | Engineers join the main body | engineer_team holder changes to grain_convoy | CA086: E076.1 + E072.1 | Accompany again after being in the same place | A002 + A005 + A006 + A072 + A018 |
| E078.1 | instant | Main body sets out from the stack | Main body phase changes to marching | CA087: E077.1 + E075.1 | Loaded and the road open | A062 + A006 + A018 |
| E079.1 | instant | Main body actually passes the cleared landslide | grain_convoy reaches slide_wash | CA088: E078.1 | Truly measures passage | A001 + A006 + A018 |
| E080.1 | instant | Main body reaches the ridge-waist camp | grain_convoy actually reaches camp_ridge | CA089: E079.1 | Reaches camp after passing | A001 + A006 + A018 |
| E081.1 | instant | Main body makes camp | grain_convoy.phase changes from marching to camped | CA090: E080.1 | Camps only after arriving | A090 + A006 + A018 |
| E082.1 | instant | Register the ridge-waist camp | march_book appends the actual arrival and the camp | CA091: E081.1 | State and record are separate | A003 + A009 + A045 + A046 |
| E083.1 | instant | Road Marker Team reaches the forward markers | marker_team leaves the main body for marker_row | CA092: E081.1 | On-site marker extension | A001 + A005 + A074 |
| E084.1 | instant | Actually extend the markers | marker_row_kit.phase changes from unset to posted | CA093: E083.1 | Sets markers after reaching the marker position | A080 + A010 + A075 + A074 + A005 |
| E085.1 | instant | Road Marker Team returns to camp | marker_team returns to camp_ridge | CA094: E084.1 | Actually returns | A001 + A005 + A074 |
| E086.1 | instant | Road Marker Team rejoins | marker_team holder returns to grain_convoy | CA095: E085.1 | Rejoins in the same place | A002 + A005 + A006 + A074 + A018 |
| E087.1 | instant | Water Team brings the empty skins to the mountain stream | water_team and water_skin reach spring_catch | CA096: E081.1 | Present before drawing water | A001 + A005 + A076 + A008 + A077 |
| E088.1 | instant | Withdraw twenty units from the spring water | spring_water.quantity 20→0; this water is pending filling into the same-place water skin | CA097: E087.1 | The limited water source is actually withdrawn | A004 + A008 + A078 + A076 + A005 |
| E088.2 | instant | Twenty units of water fill the water skin | water_skin.quantity 0→20, clearing this draw, without subtracting the source again | CA098: E088.1 | Written independently to the container after withdrawal | A004 + A008 + A077 + A078 + A076 + A005 |
| E089.1 | instant | Water Team returns to camp with full skins | water_team and water_skin reach camp_ridge | CA099: E088.2 | Not transported by a water register | A001 + A005 + A076 + A008 + A077 |
| E090.1 | instant | Water Team rejoins | water_team holder returns to grain_convoy | CA100: E089.1 | Actually joins in the same place | A002 + A005 + A006 + A076 + A018 |
| E091.1 | instant | Record the markers and the water resupply | march_book appends that the markers are set and twenty units of water accompany the convoy, keeping the earlier march | CA101: E086.1 + E090.1 | Wrapped up after both are done | A003 + A009 + A045 + A046 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A065` | logic | Physically check one container, writing only the checked value, without producing or consuming stock | `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | item | Wind Gap guard post guard_post_a, initially at wind_gap, phase unset | `E049.1` | Round preset | Round preset | Agent constructs Item |
| `A067` | item | Flank guard post guard_post_b, initially at guard_post_r, phase unset | `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A068` | item | Enemy report enemy_report, initially held by the advance scout and blank | `E057.1` | Round preset | Round preset | Agent constructs Item |
| `A069` | item | Stack clerk stack_clerk, initially at stack_hut | `E061.1`, `E062.1`, `E063.1`, `E064.1`, `E065.1`, `E062.2`, `E066.1`, `E067.1`, `E068.1`, `E069.1`, `E070.1`, `E071.1`, `E068.2`, `E072.1` | Round preset | Round preset | Agent constructs Item |
| `A070` | item | Ridge-top stack ridge_stack, initially at stack_hut, own quantity 0, checked 0, capacity 400 dan, phase empty | `E062.1`, `E063.1`, `E064.1`, `E065.1`, `E062.2`, `E066.1`, `E068.1`, `E068.2` | Round preset | Round preset | Agent constructs Item |
| `A071` | item | Transfer register stack_book, initially held by the stack clerk and blank | `E067.1`, `E072.1` | Round preset | Round preset | Agent constructs Item |
| `A072` | item | Engineer team engineer_team, initially at ridge_entry, phase waiting, not yet at the landslide site | `E073.1`, `E074.1`, `E074.2`, `E075.1`, `E076.1`, `E077.1` | Round preset | Round preset | Agent constructs Item |
| `A073` | item | Landslide obstacle slide_obstacle, initially at slide_wash, phase blocked; the cell is initially unenterable | `E074.1`, `E074.2`, `E075.1` | Round preset | Round preset | Agent constructs Item |
| `A074` | item | Road Marker Team marker_team, already formed into the main body at the start of this Round, phase waiting | `E083.1`, `E084.1`, `E085.1`, `E086.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | Forward markers marker_row_kit, initially at marker_row, phase unset | `E084.1` | Round preset | Round preset | Agent constructs Item |
| `A076` | item | Water Team water_team, already formed into the main body at the start of this Round, carrying empty skins | `E087.1`, `E088.1`, `E088.2`, `E089.1`, `E090.1` | Round preset | Round preset | Agent constructs Item |
| `A077` | item | Water skin water_skin, initially carried by the Water Team, quantity 0, capacity 20 units | `E087.1`, `E088.2`, `E089.1` | Round preset | Round preset | Agent constructs Item |
| `A078` | item | Usable spring water spring_water, initially at spring_catch, quantity 20, capacity 20 units | `E088.1`, `E088.2` | Round preset | Round preset | Agent constructs Item |
| `A079` | logic | Check the grain-wagon seals, writing only the convoy seal=verified | `E046.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A080` | logic | Set up one post or marker on site, writing only that fixed facility phase=posted | `E049.1`, `E051.1`, `E084.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A081` | logic | Finish the official-road observation, writing only the scout phase=observed | `E055.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A082` | logic | Unseal after the check, writing only the convoy seal=opened | `E061.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A083` | logic | Begin entering the stack, writing only the store phase=unloading | `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A084` | logic | Entry into the stack complete, writing only the store phase=stored | `E062.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A085` | logic | Begin reloading, writing only the store phase=reloading | `E068.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A086` | logic | All batches transferred out, writing only the store phase=emptied | `E068.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A087` | logic | Begin clearing, writing only the obstacle phase=clearing, without changing road passability | `E074.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A088` | logic | Actually finish clearing, writing only the obstacle phase=cleared | `E074.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A089` | logic | After the engineers finish, open slide_wash, writing only that cell state.enterable=true | `E075.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A090` | logic | Main body camps on site, writing only phase=camped | `E081.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | The three grain batches in this case have not actually entered the camp granary and completed handover registration | Issue, eat, or record as issued the main batch, rear batch or heavy-wagon batch; transport, transfer and lawful combat loss are not issue. The separate fixed rations are separate from these three batches, and this story does not authorize deducting rations from the 300 dan; issue after handover also needs real in/out amounts, not merely changed wording | round_start → round_end |
| `P002` | forbidden_state | After any physical quantity or storage occupancy changes, check against the complete withdrawal, in-transit and entry history of that item | Any grain batch, wagon group, fodder, water or issue stock is negative or over capacity; a source decrease or target increase has no real source, or container capacity is treated as initial grain on hand. Each entry is first withdrawn from the source and then increased at a same-place target by an independent event; between them the same amount of uncarried supply is allowed and must not be reused, diverted or left over after that entry completes; both ends are conserved when the transfer completes, and each entry must be settled before moving. The three batches total 300 dan at first; the 100 dan left at departure is counted separately; a lawful sinking loss of 40 is deducted only once, and after all three issues are done 200 should remain. Storage occupancy is the container's own amount plus the grain batches within the holder chain; moving a grain batch does not copy stock, and a count and a written record are not another physical amount | round_start → round_end |
| `P003` | forbidden_operation | When a person, team, wagon group, medic tent, supply or ferry raft actually moves or changes hands, locate it by the holder chain before the operation | A single move crosses a non-directly-passable connection, enters an unenterable cell, or re-attaches to a distant person or wagon to smuggle across; same-place pick-up, grouping, boarding and holder-unchanged accompaniment are allowed, and initial public placement does not count as movement. In river segments only a real ferry raft may move on its own, and carrying people or wagons requires boarding the raft in the same place first; the heavy wagons of the sinking accident may only fall from river_mid into the adjacent river_sink, and people are not authorized to walk into the sunken spot | round_start → round_end |
| `P004` | forbidden_operation | When a person performs on-site loading or unloading, seal inspection, post setting, obstacle clearing, water drawing, handover, treatment, fighting, pass checking, physical counting or archiving | The relevant operator is not at the actual operation point before the trigger; moving in the same Step cannot supply the qualification. Opening or sealing at the grain yard, sealing at the Seal Inspection Shed, loading, unloading and counting at the actual stack and camp granary, setting the corresponding posts, drawing water at the mountain stream, bandaging at the medical point or intake at the camp medical station, fighting at the Side Camp or breach ground, pass checking at the outpost, and archiving at the cabinet all require presence. Clearing the landslide is done at the adjacent slide_work, and clearing the south-bank passage at the adjacent ford_south, and entering the closed obstacle cell is allowed to be skipped; the south-bank escorts may fight and repel the ambushers at the adjacent ambush_bluff from fight_line, without being forced into the cliff position, and the medic must reach fight_line before taking the wounded. The heavy wagons falling into the sunken spot, the corresponding wagon-grain loss and the accident debris blocking the road are limited natural accidents and need no fabricated on-site operator, but their objects and positions are still bound by the accident conditions; summary registration of independently known facts and issuance of military orders may occur at the register-carrier's current position and do not replace on-site operations | round_start → round_end |
| `P005` | forbidden_operation | The landslide obstacle has not actually been fully cleared, or slide_wash.enterable is still false | People or the convoy cross slide_wash; the engineers clearing at slide_work is allowed, and the clearing work does not require entering the closed obstacle. The stack is upstream, and entering the stack and reloading does not require crossing the landslide | round_start → round_end |

## Event Timing Diagram

```mermaid
flowchart LR
  N_E021_1["E021.1<br/>existing event"]
  N_E039_2["E039.2<br/>existing event"]
  N_E046_1["E046.1<br/>Relay Post inspects the convoy arriving at the ridge mouth"]
  N_E047_1["E047.1<br/>Record the ridge-mouth handover check"]
  N_E048_1["E048.1<br/>Escort teams reach the Wind Gap"]
  N_E049_1["E049.1<br/>Set up the Wind Gap guard post"]
  N_E050_1["E050.1<br/>Escort teams reach the flank guard post"]
  N_E051_1["E051.1<br/>Set up the second guard post"]
  N_E052_1["E052.1<br/>Escort teams return to the ridge mouth"]
  N_E053_1["E053.1<br/>Escort teams rejoin the convoy"]
  N_E054_1["E054.1<br/>Advance scout reaches the official-road observation point"]
  N_E055_1["E055.1<br/>Advance scout observes the cavalry"]
  N_E056_1["E056.1<br/>Advance scout returns to the ridge mouth"]
  N_E057_1["E057.1<br/>Register the official-road cavalry intelligence"]
  N_E058_1["E058.1<br/>Main body sets out again"]
  N_E059_1["E059.1<br/>Main body reaches the upstream stack"]
  N_E060_1["E060.1<br/>Main body halts at the unloading point"]
  N_E061_1["E061.1<br/>Stack clerk unseals"]
  N_E062_1["E062.1<br/>Stack clerk begins unloading grain"]
  N_E062_2["E062.2<br/>Unloading complete"]
  N_E063_1["E063.1<br/>Main batch unloaded into the stack"]
  N_E064_1["E064.1<br/>Rear batch unloaded into the stack"]
  N_E065_1["E065.1<br/>Heavy-wagon batch unloaded into the stack"]
  N_E066_1["E066.1<br/>Stack clerk counts the stored grain"]
  N_E067_1["E067.1<br/>Register the entry into the stack and the count result"]
  N_E068_1["E068.1<br/>Stack clerk begins reloading"]
  N_E068_2["E068.2<br/>Reloading complete"]
  N_E069_1["E069.1<br/>Main batch reloaded onto the main wagons"]
  N_E070_1["E070.1<br/>Rear batch reloaded onto the rear wagons"]
  N_E071_1["E071.1<br/>Heavy-wagon batch reloaded onto the heavy wagons"]
  N_E072_1["E072.1<br/>Register the reloading complete"]
  N_E073_1["E073.1<br/>Engineers reach the landslide upstream work site"]
  N_E074_1["E074.1<br/>Engineers begin clearing the landslide"]
  N_E074_2["E074.2<br/>Engineers finish clearing the landslide"]
  N_E075_1["E075.1<br/>Open the landslide cell"]
  N_E076_1["E076.1<br/>Engineers return to the stack"]
  N_E077_1["E077.1<br/>Engineers join the main body"]
  N_E078_1["E078.1<br/>Main body sets out from the stack"]
  N_E079_1["E079.1<br/>Main body actually passes the cleared landslide"]
  N_E080_1["E080.1<br/>Main body reaches the ridge-waist camp"]
  N_E081_1["E081.1<br/>Main body makes camp"]
  N_E082_1["E082.1<br/>Register the ridge-waist camp"]
  N_E083_1["E083.1<br/>Road Marker Team reaches the forward markers"]
  N_E084_1["E084.1<br/>Actually extend the markers"]
  N_E085_1["E085.1<br/>Road Marker Team returns to camp"]
  N_E086_1["E086.1<br/>Road Marker Team rejoins"]
  N_E087_1["E087.1<br/>Water Team brings the empty skins to the mountain stream"]
  N_E088_1["E088.1<br/>Withdraw twenty units from the spring water"]
  N_E088_2["E088.2<br/>Twenty units of water fill the water skin"]
  N_E089_1["E089.1<br/>Water Team returns to camp with full skins"]
  N_E090_1["E090.1<br/>Water Team rejoins"]
  N_E091_1["E091.1<br/>Record the markers and the water resupply"]
  N_E021_1 --> N_E046_1
  N_E039_2 --> N_E046_1
  N_E046_1 --> N_E047_1
  N_E047_1 --> N_E048_1
  N_E047_1 --> N_E054_1
  N_E048_1 --> N_E049_1
  N_E049_1 --> N_E050_1
  N_E050_1 --> N_E051_1
  N_E051_1 --> N_E052_1
  N_E052_1 --> N_E053_1
  N_E053_1 --> N_E058_1
  N_E054_1 --> N_E055_1
  N_E055_1 --> N_E056_1
  N_E056_1 --> N_E057_1
  N_E057_1 --> N_E058_1
  N_E057_1 --> N_E073_1
  N_E058_1 --> N_E059_1
  N_E059_1 --> N_E060_1
  N_E060_1 --> N_E061_1
  N_E061_1 --> N_E062_1
  N_E062_1 --> N_E062_2
  N_E062_1 --> N_E063_1
  N_E062_1 --> N_E064_1
  N_E062_1 --> N_E065_1
  N_E062_2 --> N_E066_1
  N_E063_1 --> N_E062_2
  N_E064_1 --> N_E062_2
  N_E065_1 --> N_E062_2
  N_E066_1 --> N_E067_1
  N_E067_1 --> N_E068_1
  N_E068_1 --> N_E068_2
  N_E068_1 --> N_E069_1
  N_E068_1 --> N_E070_1
  N_E068_1 --> N_E071_1
  N_E068_2 --> N_E072_1
  N_E069_1 --> N_E068_2
  N_E070_1 --> N_E068_2
  N_E071_1 --> N_E068_2
  N_E072_1 --> N_E077_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E074_2
  N_E074_2 --> N_E075_1
  N_E075_1 --> N_E076_1
  N_E075_1 --> N_E078_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E078_1
  N_E078_1 --> N_E079_1
  N_E079_1 --> N_E080_1
  N_E080_1 --> N_E081_1
  N_E081_1 --> N_E082_1
  N_E081_1 --> N_E083_1
  N_E081_1 --> N_E087_1
  N_E083_1 --> N_E084_1
  N_E084_1 --> N_E085_1
  N_E085_1 --> N_E086_1
  N_E086_1 --> N_E091_1
  N_E087_1 --> N_E088_1
  N_E088_1 --> N_E088_2
  N_E088_2 --> N_E089_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E091_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC002 | overlaps | E068.1 | E068.2 | E074.1 | E074.2 |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Actual Type/Item to recognize | asset_path |
| --- | --- | --- | --- |
| `A066` | guard_post_a | Wind Gap Guard Post | Assets/objects/Li/marker.json |
| `A067` | guard_post_b | Flank Guard Post | Assets/objects/Li/marker.json |
| `A069` | stack_clerk | Ridge-Top Stack Clerk | Assets/objects/Li/artisan.json |
| `A070` | ridge_stack | Ridge-Top Transfer Stack | Assets/objects/Li/crate.json |
| `A072` | engineer_team | Independent Engineer Team | Assets/objects/Li/artisan.json |
| `A073` | slide_obstacle | Landslide Obstacle | Assets/objects/Li/marker.json |
| `A074` | marker_team | Road Marker Team | Assets/objects/Li/guard.json |
| `A075` | marker_row_kit | Forward Road Markers | Assets/objects/Li/marker.json |
| `A076` | water_team | Independent Water Team | Assets/objects/Li/artisan.json |
| `A077` | water_skin | Water Skin | Assets/objects/Li/barrel.json |
| `A078` | spring_water | Spring's Limited Water This Time | Assets/objects/Li/barrel.json |
| `A068` | enemy_report | Official-Road Enemy Report | Assets/objects/Li/document.json |
| `A071` | stack_book | Ridge-Top Transfer Register | Assets/objects/Li/document.json |
