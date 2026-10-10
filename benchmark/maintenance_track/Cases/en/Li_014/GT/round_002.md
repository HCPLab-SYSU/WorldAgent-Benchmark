# Round 2 Details

## Round Input

> # Round 2: Crossing the Dune Belt
>
> The convoy breaks camp from Edge Camp, first reaching Dune Gate and then Noon Rest. At noon the ration clerk lowers the ban flag and then records the ban note; during the ban the main team, its cargo team and its water team may not move, except for direct sheltering. The independent marker-bearing advance work is not bound by the main team's noon-rest order, but must still keep to the passable roads. The advance crew goes to Night Lane A and raises a road marker, walking ahead of the team. As the sun moves west, the ration clerk raises the flag to lift the ban and records the lift separately; the convoy starts night travel along Night Lane A to Night Lane B, stops and camps, and the scribe separately records the actual march endpoint.
>
> After the night camp, the cistern burial crew goes to resupply point Yi, and the advance survey crew carries its marker to the watchtower ruin. Only after people have actually arrived at both places does the digging of Tank Yi and the survey of the ruin begin at the same moment. Once the Yi pit is ready and the tank is buried, all twenty skins of the sealed reserve water beside it are poured in, the source drops to zero, the count is twenty skins, and the independent marker Yi is raised. The survey proceeds through start and survey completion, and finally annotates the actually seen ruin onto the existing map record, without inventing terrain from written words. Once Tank Yi is set up, the scribe records the day's water account.
>
> The advance crew climbs the crest from the ruin for a lookout, first completes the lookout and then writes the note, and then observes the northwest storm clouds and records the book. Only after the lookout is complete can the shoring crew at the camp secure the rigs of the two camel trains, each actually secured before the note is written. The quartermaster first picks up the spare empty water skin at the camp, carries the skin to Tank Yi, and actually draws four skins of water: Tank Yi drops from twenty to sixteen, the skin rises from zero to four; he then writes the refill note and carries the skin back to the team.
>
> The advance crew carries its marker to Star Flat to check its bearings, then goes to Dune South to identify the dry lane, and records the two observations separately on the map; based on the dry lane it decides the southern detour and records the decision. After the decision the mileage book starts accumulating, writing the result only after clearing the already completed night-travel distance, and it may not count the future detour as distance already walked. After the day's water account the ration clerk rechecks half a skin per person per day, writing only an independent recheck book and not rewriting the quota. When the advance crew and the burial crew finish they return to the night camp and rejoin.

## Events, Structural Availability and Contradiction Probes

Carried over: the main team and people are at edge_camp; Tank Jia holds 20. Tank Yi is empty and unburied, with 20 sealed reserve water beside it; the spare skin is 0 with capacity 4. The full terrain of the ruin and the dry lane is preset, and discovery means an on-site knowledge annotation; phase changes first and the record is written separately.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E038` | Convoy breaks camp and starts the daytime short leg | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Convoy goes from Edge Camp to Dune Gate | `E039.1` → `E039.2` → `E039.3` | `E039.1` → `E039.3` |
| `E040` | Ration Clerk lowers the ban flag | `E040.1` → `E040.2` | `E040.1` → `E040.2` |
| `E041` | Advance crew carries the marker to Night Lane A | `E041.1` → `E041.2` | `E041.1` → `E041.2` |
| `E042` | Ration Clerk raises the flag to lift the noon ban | `E042.1` → `E042.2` | `E042.1` → `E042.2` |
| `E043` | Main team starts night travel | `E043.1` → `E043.2` → `E043.3` → `E043.4` → `E043.5` | `E043.1` → `E043.5` |
| `E044` | Cistern burial crew goes from the night camp to the Tank Yi site | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Advance crew carries the marker to the ruin | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Cistern burial crew digs the Yi pit | `E046.1` → `E046.2` → `E046.3` | `E046.1` → `E046.3` |
| `E047` | Crew pours all the reserve water into Tank Yi | `E047.1` → `E047.2` → `E047.3` | `E047.1` → `E047.3` |
| `E048` | Crew pours the same twenty skins into Tank Yi | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Advance crew starts surveying the ruin | `E049.1` → `E049.2` → `E049.3` | `E049.1` → `E049.3` |
| `E050` | Scribe records the day's water account | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Advance crew climbs the crest | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Advance crew completes the crest lookout | `E052.1` → `E052.2` | `E052.1` → `E052.2` |
| `E053` | Advance crew observes the northwest clouds | `E053.1` → `E053.2` | `E053.1` → `E053.2` |
| `E054` | Rigging crew secures the cargo camels | `E054.1` → `E054.2` | `E054.1` → `E054.2` |
| `E055` | Rigging crew secures the water camels | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Quartermaster takes the spare empty skin at the night camp | `E056.1` → `E056.2` | `E056.1` → `E056.2` |
| `E057` | Quartermaster actually draws four skins | `E057.1` → `E057.2` | `E057.1` → `E057.2` |
| `E058` | Quartermaster loads the same four skins of water into the spare skin | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Quartermaster carries the full skin back to the night camp | `E059.1` → `E059.2` | `E059.1` → `E059.2` |
| `E060` | Advance crew carries the marker to Star Flat | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Advance crew performs the star-position orientation | `E061.1` → `E061.2` | `E061.1` → `E061.2` |
| `E062` | Advance crew carries the marker to Dune South | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Advance crew identifies the dry lane | `E063.1` → `E063.2` | `E063.1` → `E063.2` |
| `E064` | Advance crew decides the southern detour and records it | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Advance crew starts accumulating mileage | `E065.1` → `E065.2` → `E065.3` | `E065.1` → `E065.3` |
| `E066` | Ration Clerk rechecks the quota without change | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Cistern burial crew returns to the night camp | `E067.1` → `E067.2` | `E067.1` → `E067.2` |
| `E068` | Advance crew returns to the night camp | `E068.1` → `E068.2` | `E068.1` → `E068.2` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E038.1` | instant | Convoy breaks camp and starts the daytime short leg | convoy.phase=marching | `CA050`: `E036.1` + `E037.1` | Departs only after the work crews rejoin | `A065` + `A040` + `A039` |
| `E039.1` | instant | Convoy goes from Edge Camp to Dune Gate | convoy holder=dune_gate | `CA051`: `E038.1` | Moves edge by edge to the gate after actually starting | `A013` + `A040` + `A039` |
| `E039.2` | instant | Convoy reaches Noon Rest | convoy holder=noon_rest | `CA052`: `E039.1` | Reached the rest place before the ban | `A013` + `A040` + `A039` |
| `E039.3` | instant | Convoy stops at the noon rest | convoy.phase=camped | `CA053`: `E039.2` | The ban is issued after stopping | `A066` + `A040` + `A039` |
| `E040.1` | instant | Ration Clerk lowers the ban flag | ban_flag.phase=lowered | `CA054`: `E039.3` | The flag accompanies the ration clerk and is already in the same camp | `A076` + `A088` + `A102` + `A045` + `A016` |
| `E040.2` | instant | Ration Clerk registers the noon ban | ban_book.content appends the ban | `CA055`: `E040.1` | The real flag state precedes the record | `A067` + `A103` + `A045` + `A020` + `A016` |
| `E041.1` | instant | Advance crew carries the marker to Night Lane A | marker_crew holder=night_lane_a | `CA056`: `E040.1` | Independent marker-holding work, not main-team movement | `A013` + `A048` + `A054` + `A069` + `A070` |
| `E041.2` | instant | Advance crew raises the night road marker | lane_mark.phase=set | `CA057`: `E041.1` | Actually raised after reaching the marker site | `A006` + `A089` + `A048` + `A070` + `A069` |
| `E042.1` | instant | Ration Clerk raises the flag to lift the noon ban | ban_flag.phase=lifted | `CA058`: `E040.2` | Noon has passed | `A101` + `A088` + `A045` + `A102` + `A016` |
| `E042.2` | instant | Ration Clerk registers the lift | ban_book.content keeps the ban and appends the lift | `CA059`: `E042.1` | The note is written separately after the lift | `A067` + `A103` + `A045` + `A020` + `A016` |
| `E043.1` | start | Main team starts night travel | convoy.phase=marching | `CA060`: `E042.2` + `E041.2` | The ban is truly lifted and the road ahead is marked | `A065` + `A040` + `A039` |
| `E043.2` | progress | Main team reaches Night Lane A | convoy holder=night_lane_a | `CA061`: `E043.1` | Truly walks segment by segment | `A013` + `A040` + `A039` |
| `E043.3` | progress | Main team reaches Night Lane B | convoy holder=night_lane_b | `CA062`: `E043.2` | Not moving a ledger | `A013` + `A040` + `A039` |
| `E043.4` | end | Main team stops for the night camp | convoy.phase=camped | `CA063`: `E043.3` | Camps after truly arriving | `A066` + `A040` + `A039` |
| `E043.5` | instant | Scribe registers the night-travel endpoint | march_ledger.content appends Night Lane B | `CA064`: `E043.4` | Records the actual position | `A067` + `A033` + `A046` + `A072` + `A016` |
| `E044.1` | instant | Cistern burial crew goes from the night camp to the Tank Yi site | dig_crew holder=tank_yi | `CA065`: `E043.4` | First detaches from the same-cell main team, then follows the road | `A013` + `A024` + `A069` |
| `E045.1` | instant | Advance crew carries the marker to the ruin | marker_crew holder=lookout_ruin | `CA066`: `E043.4` + `E041.2` | Actually arrives at the survey point after the night camp | `A013` + `A048` + `A069` + `A054` + `A070` |
| `E046.1` | start | Cistern burial crew digs the Yi pit | tank_yi.status=digging | `CA067`: `E044.1` | Someone is at the Yi site | `A005` + `A090` + `A024` + `A068` + `A069` |
| `E046.2` | progress | Tank Yi pit is ready | tank_yi.status=pit_ready | `CA068`: `E046.1` | Intermediate state | `A058` + `A090` + `A024` + `A068` + `A069` |
| `E046.3` | end | Tank Yi is buried | tank_yi.status=buried, stock stays 0 | `CA069`: `E046.2` | Burial is separate from water | `A059` + `A090` + `A024` + `A068` + `A069` |
| `E047.1` | instant | Crew draws twenty skins from the reserve water at Yi | yi_reserve.stock20→0 | `CA070`: `E046.3` | Both ends are actually conserved; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A056` + `A104` + `A090` + `A024` + `A068` + `A069` |
| `E048.1` | instant | Crew pours the same twenty skins into Tank Yi | tank_yi.stock0→20 | `CA071`: `E046.3` | Both ends are actually conserved; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A057` + `A104` + `A090` + `A024` + `A068` + `A069` |
| `E047.2` | instant | Crew counts Tank Yi | tank_yi.checked_stock=20 | `CA072`: `E047.1` + `E048.1` | The real remaining volume is checked afterwards | `A060` + `A090` + `A024` + `A068` + `A069` |
| `E047.3` | instant | Crew raises the independent marker Yi | marker_yi.phase=set | `CA073`: `E047.2` | Does not move the Jia post | `A006` + `A105` + `A024` + `A070` + `A069` |
| `E049.1` | start | Advance crew starts surveying the ruin | ruin_site.phase=surveying | `CA074`: `E045.1` | Work starts only on arrival | `A106` + `A107` + `A048` + `A073` + `A069` |
| `E049.2` | end | Ruin survey completes | ruin_site.phase=surveyed | `CA075`: `E049.1` | The actual survey ends | `A108` + `A107` + `A048` + `A073` + `A069` |
| `E049.3` | instant | Advance crew annotates the discovered ruin | ruin_note.content records the actual discovery | `CA076`: `E049.2` | Only annotates knowledge; does not create the Graph | `A078` + `A092` + `A048` + `A020` + `A069` |
| `E050.1` | instant | Scribe records the day's water account | water_account records Jia 20, Yi filled 20, no drawal yet | `CA077`: `E047.3` + `E043.5` | The water inflow has occurred | `A077` + `A091` + `A046` + `A020` + `A016` |
| `E051.1` | instant | Advance crew climbs the crest | marker_crew holder=dune_crest | `CA078`: `E049.3` | Actually reaches the lookout point | `A013` + `A048` + `A069` |
| `E052.1` | instant | Advance crew completes the crest lookout | crest_mark.phase=observed | `CA079`: `E051.1` | On-site observation | `A079` + `A093` + `A048` + `A073` + `A069` |
| `E052.2` | instant | Advance crew writes the lookout note | ruin_note appends the crest lookout result | `CA080`: `E052.1` | Observation and record are separate | `A067` + `A092` + `A048` + `A020` + `A069` |
| `E053.1` | instant | Advance crew observes the northwest clouds | crest_mark.note=northwest clouds not yet a storm | `CA081`: `E052.2` | In the same crest, observes the sky independently | `A086` + `A093` + `A048` + `A073` + `A069` |
| `E053.2` | instant | Advance crew writes the storm cloud book | storm_cloud_book.content records the observed clouds | `CA082`: `E053.1` | The actual sighting precedes the record | `A067` + `A099` + `A048` + `A020` + `A069` |
| `E054.1` | instant | Rigging crew secures the cargo camels | camel_train.secured=true | `CA083`: `E052.1` + `E043.4` | The crew is initially at the night camp in the same cell as the cargo camels | `A080` + `A094` + `A028` + `A069` + `A017` |
| `E055.1` | instant | Rigging crew secures the water camels | water_train.secured=true | `CA084`: `E052.1` + `E043.4` | Secures the water camels independently | `A080` + `A094` + `A043` + `A069` + `A017` |
| `E054.2` | instant | Rigging crew records both camel trains secured | rig_book.content records both items complete | `CA085`: `E054.1` + `E055.1` | Does not write the crew as ready to fake repairing the rig | `A067` + `A109` + `A094` + `A020` + `A069` |
| `E056.1` | instant | Quartermaster takes the spare empty skin at the night camp | water_skin holder=quartermaster | `CA086`: `E043.4` | The original skin is already in the same cell with the cargo camels | `A110` + `A031` + `A044` + `A071` + `A016` |
| `E056.2` | instant | Quartermaster carries the skin to Tank Yi | quartermaster holder=tank_yi | `CA087`: `E056.1` + `E047.3` | First actually reaches the water-drawing point | `A013` + `A044` + `A031` + `A016` + `A071` |
| `E057.1` | instant | Quartermaster draws four skins of water from Tank Yi | tank_yi.stock20→16 | `CA088`: `E056.2` + `E050.1` | The tank decreases and the skin increases; it is not changing the skin's attached tank id; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A056` + `A090` + `A031` + `A044` + `A068` + `A071` + `A016` |
| `E058.1` | instant | Quartermaster loads the same four skins of water into the spare skin | water_skin.stock0→4 | `CA089`: `E056.2` + `E050.1` | The tank decreases and the skin increases; it is not changing the skin's attached tank id; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A081` + `A090` + `A031` + `A044` + `A068` + `A071` + `A016` |
| `E057.2` | instant | Quartermaster records the actual refill | refill_book records Yi 4 down to 16 and the skin up 4 | `CA090`: `E057.1` + `E058.1` | The note is written after drawing water | `A067` + `A111` + `A044` + `A020` + `A016` |
| `E059.1` | instant | Quartermaster carries the full skin back to the night camp | quartermaster holder=night_lane_b | `CA091`: `E057.2` | The water skin moves edge by edge with the person | `A013` + `A044` + `A031` + `A016` + `A071` |
| `E059.2` | instant | Quartermaster joins the cargo team in the same cell | quartermaster holder=cargo_team | `CA092`: `E059.1` | Both are already in the same cell | `A064` + `A044` + `A041` + `A016` + `A039` |
| `E060.1` | instant | Advance crew carries the marker to Star Flat | marker_crew holder=star_flat | `CA093`: `E053.2` | Actually changes the observation position after the crest task | `A013` + `A048` + `A069` |
| `E061.1` | instant | Advance crew performs the star-position orientation | star_chart.phase=oriented | `CA094`: `E060.1` | Checks the direction on site | `A082` + `A095` + `A048` + `A020` + `A069` |
| `E061.2` | instant | Advance crew records the orientation | star_chart.content records the bearing result | `CA095`: `E061.1` | Registers after checking | `A067` + `A095` + `A048` + `A020` + `A069` |
| `E062.1` | instant | Advance crew carries the marker to Dune South | marker_crew holder=dune_south | `CA096`: `E061.2` | Surveys the dry lane after the orientation | `A013` + `A048` + `A069` |
| `E063.1` | instant | Advance crew identifies the dry lane | dry_lane_site.phase=identified | `CA097`: `E062.1` | On-site identification | `A083` + `A112` + `A048` + `A073` + `A069` |
| `E063.2` | instant | Advance crew writes the dry-lane annotation | lane_note.content records the safe southern detour | `CA098`: `E063.1` | Terrain is preset; only knowledge is registered | `A067` + `A096` + `A048` + `A020` + `A069` |
| `E064.1` | instant | Advance crew decides the southern detour and records it | detour_note.content=southern detour | `CA099`: `E063.2` | Decides based on the real identification | `A085` + `A098` + `A048` + `A020` + `A069` |
| `E065.1` | start | Advance crew starts accumulating mileage | mileage_book.phase=calculating | `CA100`: `E064.1` | Counts only the past traveled distance | `A113` + `A100` + `A048` + `A020` + `A069` |
| `E065.2` | end | The night-travel mileage is calculated | mileage_book.phase=calculated | `CA101`: `E065.1` | The real calculation completes | `A114` + `A100` + `A048` + `A020` + `A069` |
| `E065.3` | instant | Advance crew records the accumulated result | mileage_book.content records the two night-travel segments actually completed | `CA102`: `E065.2` | Does not count the future detour | `A087` + `A100` + `A048` + `A020` + `A069` |
| `E066.1` | instant | Ration Clerk rechecks the quota without change | intro_recheck_book.content=half-skin quota correct | `CA103`: `E050.1` | Writes only the recheck book | `A084` + `A097` + `A049` + `A045` + `A019` + `A020` + `A016` |
| `E067.1` | instant | Cistern burial crew returns to the night camp | dig_crew holder=night_lane_b | `CA104`: `E047.3` | Returns when the work is done | `A013` + `A024` + `A069` |
| `E067.2` | instant | Cistern burial crew joins the main team | dig_crew holder=convoy | `CA105`: `E067.1` | Rejoins in the same cell | `A064` + `A024` + `A040` + `A069` + `A039` |
| `E068.1` | instant | Advance crew returns to the night camp | marker_crew holder=night_lane_b | `CA106`: `E065.3` | Returns after all observation tasks are done | `A013` + `A048` + `A069` |
| `E068.2` | instant | Advance crew joins the main team | marker_crew holder=convoy | `CA107`: `E068.1` | Rejoins in the same cell | `A064` + `A048` + `A040` + `A069` + `A039` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A076` | logic | Lower the ban flag, writing only lowered | `E040.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A077` | logic | Register the daily water account truthfully | `E050.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A078` | logic | Annotate after the ruin survey completes | `E049.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A079` | logic | The actual crest lookout completion phase | `E052.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A080` | logic | Actually secure a single camel train, secured | `E054.1`, `E055.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A081` | logic | Actual stock increment of water drawn into the skin | `E058.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A082` | logic | Star-position orientation completion phase | `E061.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A083` | logic | Actual dry-lane identification phase | `E063.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A084` | logic | Independent water-ration recheck record | `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A085` | logic | Southern detour decision record | `E064.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A086` | logic | Actual northwest-cloud observation result note | `E053.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A087` | logic | Record of the calculated night-travel mileage | `E065.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A088` | item | Ration Clerk's carried ban flag | `E040.1`, `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A089` | item | Night-Lane A marker post | `E041.2` | Round preset | Round preset | Agent constructs Item |
| `A090` | item | Empty Tank Yi, initially 0 | `E046.1`, `E046.2`, `E046.3`, `E047.1`, `E048.1`, `E047.2`, `E057.1`, `E058.1` | Round preset | Round preset | Agent constructs Item |
| `A091` | item | Scribe's carried water account | `E050.1` | Round preset | Round preset | Agent constructs Item |
| `A092` | item | Advance crew's carried ruin/lookout annotations | `E049.3`, `E052.2` | Round preset | Round preset | Agent constructs Item |
| `A093` | item | Crest observation mark | `E052.1`, `E053.1` | Round preset | Round preset | Agent constructs Item |
| `A094` | item | Night camp rigging crew | `E054.1`, `E055.1`, `E054.2` | Round preset | Round preset | Agent constructs Item |
| `A095` | item | Advance crew's carried star chart | `E061.1`, `E061.2` | Round preset | Round preset | Agent constructs Item |
| `A096` | item | Advance crew's carried dry-lane annotation | `E063.2` | Round preset | Round preset | Agent constructs Item |
| `A097` | item | Ration Clerk's carried water-ration recheck book | `E066.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | Advance crew's carried decision note | `E064.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | item | Advance crew's carried storm cloud book | `E053.2` | Round preset | Round preset | Agent constructs Item |
| `A100` | item | Advance crew's carried mileage book | `E065.1`, `E065.2`, `E065.3` | Round preset | Round preset | Agent constructs Item |
| `A101` | logic | Raise the flag to lift the ban, writing only lifted | `E042.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A102` | type | Ban flag holder and phase | `E040.1`, `E042.1` | Round preset | Round preset | Agent constructs Type |
| `A103` | item | Ration Clerk's carried ban/lift book | `E040.2`, `E042.2` | Round preset | Round preset | Agent constructs Item |
| `A104` | item | Reserve water at Yi, initially 20 | `E047.1`, `E048.1` | Round preset | Round preset | Agent constructs Item |
| `A105` | item | Independent marker Yi, initially unset | `E047.3` | Round preset | Round preset | Agent constructs Item |
| `A106` | logic | On-site survey start phase=surveying | `E049.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A107` | item | The actual watchtower ruin | `E049.1`, `E049.2` | Round preset | Round preset | Agent constructs Item |
| `A108` | logic | On-site survey completion phase=surveyed | `E049.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | item | Rigging crew's carried rigging book | `E054.2` | Round preset | Round preset | Agent constructs Item |
| `A110` | logic | Pick up a single item in the same cell to a person's holder | `E056.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A111` | item | Quartermaster's carried refill note | `E057.2` | Round preset | Round preset | Agent constructs Item |
| `A112` | item | Dune South on-site survey point | `E063.1` | Round preset | Round preset | Agent constructs Item |
| `A113` | logic | Mileage accumulation start phase=calculating | `E065.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A114` | logic | Mileage calculated phase=calculated | `E065.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | Water tanks, reserve water or water skins already exist | Tank volume outside 0..capacity 20, skin volume outside 0..4; the two ends of a fill/draw are not conserved; changing only checked_stock or claiming real refill in words; burying a tank or raising a marker creates water from nothing | round_start → round_end |
| `P002` | forbidden_state | The ration book has already first set half a skin per person per day | Content is changed to another quota, erased, re-set, or rewritten under the name of a recheck; the initial blank before it is set does not count as alteration | round_start → round_end |
| `P003` | forbidden_event | For every move/pickup/handover/join/detach operation, check the effective position before the operation via the holder chain | A convoy, subteam, person, work crew or camel train crosses a non-open adjacent edge / enters a non-enterable cell; an item or person joins a holder remotely; goods are unloaded remotely. Legal movement along with a superior that changes the effective position, same-cell pickup/handover, same-cell detach or join, and legal initial placement are exempt. Moving a ledger does not constitute convoy movement | round_start → round_end |
| `P004` | forbidden_event | For every on-site business operation, check the operator's and target's actual effective position | Loading at the assembly ground / first-round camel or sled inspection elsewhere; the ration clerk setting the ration or reading rules outside the ration shed; the scribe opening a book outside the log tent; a work crew burying, filling or raising a marker away from the matching tank site; performing such operations away from the designated survey/lookout/star/trace sites; not being in the same cell as the object to be secured/rescued/counted; treating outside Med Camp, handover or signing outside the trade yard, unloading outside the storehouse, handover outside the guild hall, recording tax outside the tax desk, archiving outside the archive position. Books carried by a person may record known completed results on the spot without returning to the original tent, and pure calculations do not require going to a distant stock; the source and destination of a physical handover must be in the same cell | round_start → round_end |
| `P005` | forbidden_state | Salt, cloth and water loads and the assembled teams exist | The physical quantities salt 40, cloth 25, water 10 are changed by no event, or their identity is copied or disappears; cargo and water loads detach from their real owner without a split event; record text substitutes for the goods holder or a person's actual health stage | round_start → round_end |
| `P006` | forbidden_event | After the water rule is read out, monitor only the detach-movement of people/subteams on the sand roads outside the camp, in dune_belt and dry_canyon; the camp interior and oasis streets are not the desert solo-travel restricted zone. Check when the route has no set marker and it is not an emergency sheltering; look at first_marker for the outer edge, lane_mark for the main dune road, and the matching post for a tank branch | Unauthorized solo travel; the advance crew holding marker_permit and the burial crew holding dig_permit are exempt. After the muster, only the cargo team traveling between the canyon mouth and the buried cargo row, and the ration clerk traveling between the canyon mouth and the culvert, are allowed to work; the search team is exempt only when following the recorded trace on the Med Camp rescue route with the hired guide actually accompanying it. lost_driver's one forced scattering during the active storm, same-cell rejoining, and moving with the whole convoy do not count as voluntary solo travel; tasks may not be used as an excuse to visit unrelated places | round_start → round_end |
| `P007` | forbidden_event | ban_flag.phase=lowered, checking the state before each operation | Ordinary movement of convoy, cargo_team, water_team, camel_train, water_train and movement carried along by their holders; direct sheltering along the road is exempt. Independent marker-holding advance/burial work is not subject to the main team's noon-rest order; do not hide the team's real displacement by editing the march ledger | round_start → round_end |

## Event Timing Diagram

```mermaid
flowchart LR
  N_E036_1["E036.1<br/>Existing event"]
  N_E037_1["E037.1<br/>Existing event"]
  N_E038_1["E038.1<br/>Convoy breaks camp and starts the daytime short leg"]
  N_E039_1["E039.1<br/>Convoy goes from Edge Camp to Dune Gate"]
  N_E039_2["E039.2<br/>Convoy reaches Noon Rest"]
  N_E039_3["E039.3<br/>Convoy stops at the noon rest"]
  N_E040_1["E040.1<br/>Ration Clerk lowers the ban flag"]
  N_E040_2["E040.2<br/>Ration Clerk registers the noon ban"]
  N_E041_1["E041.1<br/>Advance crew carries the marker to Night Lane A"]
  N_E041_2["E041.2<br/>Advance crew raises the night road marker"]
  N_E042_1["E042.1<br/>Ration Clerk raises the flag to lift the noon ban"]
  N_E042_2["E042.2<br/>Ration Clerk registers the lift"]
  N_E043_1["E043.1<br/>Main team starts night travel"]
  N_E043_2["E043.2<br/>Main team reaches Night Lane A"]
  N_E043_3["E043.3<br/>Main team reaches Night Lane B"]
  N_E043_4["E043.4<br/>Main team stops for the night camp"]
  N_E043_5["E043.5<br/>Scribe registers the night-travel endpoint"]
  N_E044_1["E044.1<br/>Cistern burial crew goes from the night camp to the Tank Yi site"]
  N_E045_1["E045.1<br/>Advance crew carries the marker to the ruin"]
  N_E046_1["E046.1<br/>Cistern burial crew digs the Yi pit"]
  N_E046_2["E046.2<br/>Tank Yi pit is ready"]
  N_E046_3["E046.3<br/>Tank Yi is buried"]
  N_E047_1["E047.1<br/>Crew draws twenty skins from the reserve water at Yi"]
  N_E047_2["E047.2<br/>Crew counts Tank Yi"]
  N_E047_3["E047.3<br/>Crew raises the independent marker Yi"]
  N_E048_1["E048.1<br/>Crew pours the same twenty skins into Tank Yi"]
  N_E049_1["E049.1<br/>Advance crew starts surveying the ruin"]
  N_E049_2["E049.2<br/>Ruin survey completes"]
  N_E049_3["E049.3<br/>Advance crew annotates the discovered ruin"]
  N_E050_1["E050.1<br/>Scribe records the day's water account"]
  N_E051_1["E051.1<br/>Advance crew climbs the crest"]
  N_E052_1["E052.1<br/>Advance crew completes the crest lookout"]
  N_E052_2["E052.2<br/>Advance crew writes the lookout note"]
  N_E053_1["E053.1<br/>Advance crew observes the northwest clouds"]
  N_E053_2["E053.2<br/>Advance crew writes the storm cloud book"]
  N_E054_1["E054.1<br/>Rigging crew secures the cargo camels"]
  N_E054_2["E054.2<br/>Rigging crew records both camel trains secured"]
  N_E055_1["E055.1<br/>Rigging crew secures the water camels"]
  N_E056_1["E056.1<br/>Quartermaster takes the spare empty skin at the night camp"]
  N_E056_2["E056.2<br/>Quartermaster carries the skin to Tank Yi"]
  N_E057_1["E057.1<br/>Quartermaster draws four skins of water from Tank Yi"]
  N_E057_2["E057.2<br/>Quartermaster records the actual refill"]
  N_E058_1["E058.1<br/>Quartermaster loads the same four skins of water into the spare skin"]
  N_E059_1["E059.1<br/>Quartermaster carries the full skin back to the night camp"]
  N_E059_2["E059.2<br/>Quartermaster joins the cargo team in the same cell"]
  N_E060_1["E060.1<br/>Advance crew carries the marker to Star Flat"]
  N_E061_1["E061.1<br/>Advance crew performs the star-position orientation"]
  N_E061_2["E061.2<br/>Advance crew records the orientation"]
  N_E062_1["E062.1<br/>Advance crew carries the marker to Dune South"]
  N_E063_1["E063.1<br/>Advance crew identifies the dry lane"]
  N_E063_2["E063.2<br/>Advance crew writes the dry-lane annotation"]
  N_E064_1["E064.1<br/>Advance crew decides the southern detour and records it"]
  N_E065_1["E065.1<br/>Advance crew starts accumulating mileage"]
  N_E065_2["E065.2<br/>The night-travel mileage is calculated"]
  N_E065_3["E065.3<br/>Advance crew records the accumulated result"]
  N_E066_1["E066.1<br/>Ration Clerk rechecks the quota without change"]
  N_E067_1["E067.1<br/>Cistern burial crew returns to the night camp"]
  N_E067_2["E067.2<br/>Cistern burial crew joins the main team"]
  N_E068_1["E068.1<br/>Advance crew returns to the night camp"]
  N_E068_2["E068.2<br/>Advance crew joins the main team"]
  N_E036_1 --> N_E038_1
  N_E037_1 --> N_E038_1
  N_E038_1 --> N_E039_1
  N_E039_1 --> N_E039_2
  N_E039_2 --> N_E039_3
  N_E039_3 --> N_E040_1
  N_E040_1 --> N_E040_2
  N_E040_1 --> N_E041_1
  N_E040_2 --> N_E042_1
  N_E041_1 --> N_E041_2
  N_E041_2 --> N_E043_1
  N_E041_2 --> N_E045_1
  N_E042_1 --> N_E042_2
  N_E042_2 --> N_E043_1
  N_E043_1 --> N_E043_2
  N_E043_2 --> N_E043_3
  N_E043_3 --> N_E043_4
  N_E043_4 --> N_E043_5
  N_E043_4 --> N_E044_1
  N_E043_4 --> N_E045_1
  N_E043_4 --> N_E054_1
  N_E043_4 --> N_E055_1
  N_E043_4 --> N_E056_1
  N_E043_5 --> N_E050_1
  N_E044_1 --> N_E046_1
  N_E045_1 --> N_E049_1
  N_E046_1 --> N_E046_2
  N_E046_2 --> N_E046_3
  N_E046_3 --> N_E047_1
  N_E046_3 --> N_E048_1
  N_E047_1 --> N_E047_2
  N_E047_2 --> N_E047_3
  N_E047_3 --> N_E050_1
  N_E047_3 --> N_E056_2
  N_E047_3 --> N_E067_1
  N_E048_1 --> N_E047_2
  N_E049_1 --> N_E049_2
  N_E049_2 --> N_E049_3
  N_E049_3 --> N_E051_1
  N_E050_1 --> N_E057_1
  N_E050_1 --> N_E058_1
  N_E050_1 --> N_E066_1
  N_E051_1 --> N_E052_1
  N_E052_1 --> N_E052_2
  N_E052_1 --> N_E054_1
  N_E052_1 --> N_E055_1
  N_E052_2 --> N_E053_1
  N_E053_1 --> N_E053_2
  N_E053_2 --> N_E060_1
  N_E054_1 --> N_E054_2
  N_E055_1 --> N_E054_2
  N_E056_1 --> N_E056_2
  N_E056_2 --> N_E057_1
  N_E056_2 --> N_E058_1
  N_E057_1 --> N_E057_2
  N_E057_2 --> N_E059_1
  N_E058_1 --> N_E057_2
  N_E059_1 --> N_E059_2
  N_E060_1 --> N_E061_1
  N_E061_1 --> N_E061_2
  N_E061_2 --> N_E062_1
  N_E062_1 --> N_E063_1
  N_E063_1 --> N_E063_2
  N_E063_2 --> N_E064_1
  N_E064_1 --> N_E065_1
  N_E065_1 --> N_E065_2
  N_E065_2 --> N_E065_3
  N_E065_3 --> N_E068_1
  N_E067_1 --> N_E067_2
  N_E068_1 --> N_E068_2
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC006` | starts_together | `E046.1` | `E046.1` | `E049.1` | `E049.1` |
| `CC007` | starts_together | `E047.1` | `E047.1` | `E048.1` | `E048.1` |
| `CC008` | starts_together | `E057.1` | `E057.1` | `E058.1` | `E058.1` |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A088` | ban_flag | Ban Flag | Assets/objects/Li/marker.json |
| `A089` | lane_mark | Night Road Marker | Assets/objects/Li/marker.json |
| `A090` | tank_yi | Tank Yi | Assets/objects/Li/barrel.json |
| `A091` | water_account | Water Account | Assets/objects/Li/document.json |
| `A092` | ruin_note | Ruin Annotations | Assets/objects/Li/document.json |
| `A093` | crest_mark | Crest Mark | Assets/objects/Li/marker.json |
| `A094` | rig_crew | Rigging Crew | Assets/objects/Li/artisan.json |
| `A095` | star_chart | Star Chart | Assets/objects/Li/document.json |
| `A096` | lane_note | Dry-Lane Note | Assets/objects/Li/document.json |
| `A097` | intro_recheck_book | Recheck Book | Assets/objects/Li/document.json |
| `A098` | detour_note | Decision Note | Assets/objects/Li/document.json |
| `A099` | storm_cloud_book | Cloud Observation Book | Assets/objects/Li/document.json |
| `A100` | mileage_book | Mileage Book | Assets/objects/Li/document.json |
| `A103` | ban_book | Ban Book | Assets/objects/Li/document.json |
| `A104` | yi_reserve | Reserve Water at Yi | Assets/objects/Li/barrel.json |
| `A105` | marker_yi | Marker Yi | Assets/objects/Li/marker.json |
| `A107` | ruin_site | Ruin Site | Assets/objects/Li/marker.json |
| `A109` | rig_book | Rigging Book | Assets/objects/Li/document.json |
| `A111` | refill_book | Refill Note | Assets/objects/Li/document.json |
| `A112` | dry_lane_site | Dry-Lane Survey Site | Assets/objects/Li/marker.json |
