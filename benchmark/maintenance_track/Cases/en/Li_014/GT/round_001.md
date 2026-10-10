# Round 1 Details

## Round Input

> # Round 1: Departure and Siting
>
> The convoy assembles at the camp assembly ground. The quartermaster loads forty loads of salt and twenty-five loads of cloth onto the cargo camels of the cargo team, and ten loads of water onto the water camels of the water team; only after all three loadings have actually been completed does he record the assembly book. The ration clerk in the ration shed and the scribe at the log tent then begin writing at the same moment: the ration book fixes half a skin per person per day and may not be changed again; the scribe opens the journey log.
>
> After the log is opened, the standard-bearing advance crew goes to the first-segment marker site beyond the Sand Edge, selects the site and writes the site note; the cistern burial crew also follows the road there, and only then starts digging the pit; once the pit is ready, the empty Tank Jia is buried in place. All twenty skins of sealed reserve water beside the marker site are poured into the tank, the source drops to zero, the tank actually holds twenty skins, and the count is registered; the tank capacity is twenty skins. After filling, first raise the post beside the tank, then raise the first-segment road marker. When both crews finish they return to Edge Camp and wait; they may not dig pits or raise markers from a distance.
>
> After assembly, the camp quartermaster separately counts the salt and the cloth and records a count book; he begins inspecting the two camel trains, and once the inspection confirms they are fit, records the camel inspection book. The guide goes from the guide hut to the assembly ground, is hired after inspecting the camels, signs the employment contract, and leads the way with the team. The ration clerk reads out the water rule: at places without a set marker one may not leave the team and walk alone, except for the joint work of the permit-bearing advance marker-laying and cistern burial; afterwards the quartermaster inspects and patches the spare empty water skins at the assembly ground, making them sound, and records a patch note. After the salt and cloth are counted, the quartermaster begins the sand-sled load test; once it confirms the sled is usable he records the book. The ration clerk also reads out the camp lamp rule, recording the fixed number of lamps.
>
> Only after the guide is in place, the water skins are patched, the sand sled and the camel trains have passed inspection, and the scribe and the ration clerk have also walked back to the assembly ground and joined the team does the convoy begin its first journey. The two teams, the people, the pack animals and the carried goods move with the convoy along the Gate Mound to the Sand Edge and then actually enter Edge Camp. The scribe records the position already reached, and after the convoy camps he records a separate camp book. The advance crew and the cistern burial crew rejoin here. The march ledger is only a record; it does not walk for the team.

## Events, Structural Availability and Contradiction Probes

Initial state: the convoy, the cargo team, the water team, the two camel trains, the quartermaster and the two work crews are at the assembly ground. The cargo team and the water team belong to the convoy, and the camel trains accompany their respective teams; the salt, cloth and water are still on site. The guide is in the guide hut, the ration clerk in the ration shed, and the scribe in the log tent. The work crew carries the work marker permit, and Tank Jia together with its twenty skins of sealed reserve water is preset at the first-segment marker site. The spare water skin is empty and waiting to be patched. All movement follows the real holder chain edge by edge; detaching and rejoining can happen only in the same cell.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Quartermaster loads the salt loads | `E001.1` → `E001.2` | `E001.1` → `E001.2` |
| `E002` | Quartermaster loads the cloth loads | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Quartermaster loads the water loads | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Ration Clerk sets the ration | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Scribe opens the journey log | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Advance crew carries the work marker to the first-segment marker site | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Advance crew selects the site on site and writes the note | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Cistern burial crew carries the marker to the Tank Jia site | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Crew digs the Tank Jia pit | `E009.1` → `E009.2` → `E009.3` | `E009.1` → `E009.3` |
| `E010` | Crew pours the reserve water into Tank Jia | `E010.1` → `E010.2` | `E010.1` → `E010.2` |
| `E011` | Crew pours the same twenty skins into Tank Jia | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Advance crew raises the Tank Jia post | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Advance crew raises the first-segment road marker | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Cistern burial crew returns to Edge Camp | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Advance crew returns to Edge Camp | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Quartermaster counts the salt cargo | `E016.1` → `E016.2` | `E016.1` → `E016.2` |
| `E017` | Quartermaster counts the cloth cargo | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Quartermaster starts inspecting the cargo camel train | `E018.1` → `E018.2` → `E018.3` | `E018.1` → `E018.3` |
| `E019` | Quartermaster marks the inspected cargo camels fit | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Quartermaster starts inspecting the water camel train | `E020.1` → `E020.2` | `E020.1` → `E020.2` |
| `E021` | Quartermaster marks the inspected water camels fit | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Guide goes from the hut to the assembly ground | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Quartermaster hires the guide | `E023.1` → `E023.2` | `E023.1` → `E023.2` |
| `E024` | Guide joins the team at the assembly ground | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Ration Clerk reads out and registers the water rule | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Quartermaster inspects and patches the spare empty water skin | `E026.1` → `E026.2` | `E026.1` → `E026.2` |
| `E027` | Quartermaster starts the sand-sled load test | `E027.1` → `E027.2` → `E027.3` | `E027.1` → `E027.3` |
| `E028` | Quartermaster marks the load-tested sand sled usable | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Ration Clerk reads out and registers the lamp rule | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Scribe carries the log back to the assembly ground | `E030.1` → `E030.2` | `E030.1` → `E030.2` |
| `E031` | Ration Clerk carries the book back to the assembly ground | `E031.1` → `E031.2` | `E031.1` → `E031.2` |
| `E032` | Convoy begins the first journey | `E032.1` → `E032.2` → `E032.3` | `E032.1` → `E032.3` |
| `E033` | Convoy enters Edge Camp | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Scribe records the actual march endpoint | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Scribe registers the camp | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Cistern burial crew rejoins at the camp | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Advance crew rejoins at the camp | `E037.1` | `E037.1` → `E037.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | Quartermaster loads the salt loads | salt_load holder=camel_train, count stays 40 | — | — | `A001` + `A027` + `A028` + `A044` + `A016` + `A017` + `A018` + `A039` + `A040` + `A041` + `A042` + `A073` |
| `E002.1` | instant | Quartermaster loads the cloth loads | cloth_load holder=camel_train, count stays 25 | — | — | `A001` + `A037` + `A028` + `A044` + `A016` + `A017` + `A018` |
| `E003.1` | instant | Quartermaster loads the water loads | water_load holder=water_train, count stays 10 | — | — | `A001` + `A038` + `A043` + `A044` + `A016` + `A017` + `A018` |
| `E001.2` | instant | Quartermaster registers the assembly | assembly_book records salt 40, cloth 25, water 10 and their camel trains | `CA001`: `E001.1` + `E002.1` + `E003.1` | The book is written only after all three goods are loaded; the book holder may be a work crew and depends on that kind existing first | `A067` + `A050` + `A020` + `A044` + `A016` + `A069` |
| `E004.1` | instant | Ration Clerk sets the ration | ration_book.content=half a skin per person per day | `CA002`: `E001.2` | Set the quota after assembly | `A002` + `A049` + `A019` + `A045` + `A016` |
| `E005.1` | instant | Scribe opens the journey log | journey_log.content records the journey as opened | `CA003`: `E001.2` | Opens independently at the log tent | `A003` + `A021` + `A020` + `A046` + `A016` |
| `E006.1` | instant | Advance crew carries the work marker to the first-segment marker site | marker_crew holder=marker_first | `CA004`: `E005.1` | Selects the site while carrying the marker along the road | `A013` + `A048` + `A054` + `A069` + `A070` |
| `E007.1` | instant | Advance crew selects the site on site and writes the note | site_note records beyond the Sand Edge | `CA005`: `E006.1` | Surveyed only on arrival | `A004` + `A022` + `A048` + `A020` + `A069` |
| `E008.1` | instant | Cistern burial crew carries the marker to the Tank Jia site | dig_crew holder=marker_first | `CA006`: `E007.1` | Actually arrives after the site is selected | `A013` + `A024` + `A069` + `A074` + `A070` |
| `E009.1` | start | Crew digs the Tank Jia pit | tank_jia.status=digging | `CA007`: `E008.1` + `E007.1` | Work starts on site | `A005` + `A023` + `A024` + `A068` + `A069` |
| `E009.2` | progress | Tank Jia pit is ready | tank_jia.status=pit_ready | `CA008`: `E009.1` | The actual intermediate stage | `A058` + `A023` + `A024` + `A068` + `A069` |
| `E009.3` | end | Tank Jia is buried | tank_jia.status=buried, stock stays 0 | `CA009`: `E009.2` | Burial does not create water from nothing | `A059` + `A023` + `A024` + `A068` + `A069` |
| `E010.1` | instant | Crew draws twenty skins from the reserve water at Jia | jia_reserve.stock20→0 | `CA010`: `E009.3` | Source and destination are written separately and the same fill is conserved; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A056` + `A055` + `A023` + `A024` + `A068` + `A069` |
| `E011.1` | instant | Crew pours the same twenty skins into Tank Jia | tank_jia.stock0→20 | `CA011`: `E009.3` | Source and destination are written separately and the same fill is conserved; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A057` + `A055` + `A023` + `A024` + `A068` + `A069` |
| `E010.2` | instant | Crew counts Tank Jia | tank_jia.checked_stock=20 | `CA012`: `E010.1` + `E011.1` | Registered after real water enters the tank | `A060` + `A023` + `A024` + `A068` + `A069` |
| `E012.1` | instant | Advance crew raises the Tank Jia post | marker_post.phase=set | `CA013`: `E010.2` + `E006.1` | The post is raised only after the tank is ready | `A006` + `A025` + `A048` + `A070` + `A069` |
| `E013.1` | instant | Advance crew raises the first-segment road marker | first_marker.phase=set | `CA014`: `E012.1` | Post and route panel are physically set separately | `A006` + `A026` + `A048` + `A070` + `A069` |
| `E014.1` | instant | Cistern burial crew returns to Edge Camp | dig_crew holder=edge_camp | `CA015`: `E013.1` | Returns to the gathering place when done | `A013` + `A024` + `A069` |
| `E015.1` | instant | Advance crew returns to Edge Camp | marker_crew holder=edge_camp | `CA016`: `E013.1` | Returns to the gathering place when done | `A013` + `A048` + `A069` |
| `E016.1` | instant | Quartermaster counts the salt cargo | salt_load.status=counted, count stays at the initial 40 | `CA017`: `E001.2` | Cargo is counted only after assembly | `A007` + `A027` + `A044` + `A018` + `A016` |
| `E017.1` | instant | Quartermaster counts the cloth cargo | cloth_load.status=counted, count stays at the initial 25 | `CA018`: `E001.2` | Cloth is counted independently | `A007` + `A037` + `A044` + `A018` + `A016` |
| `E016.2` | instant | Quartermaster writes the count book | cargo_count_book records salt 40, cloth 25 | `CA019`: `E016.1` + `E017.1` | Recorded after both goods are counted | `A067` + `A051` + `A044` + `A020` + `A016` |
| `E018.1` | start | Quartermaster starts inspecting the cargo camel train | camel_train.phase=checking | `CA020`: `E001.2` | Cargo camels are inspected independently | `A061` + `A028` + `A044` + `A017` + `A016` |
| `E018.2` | end | Cargo camels are inspected | camel_train.phase=checked | `CA021`: `E018.1` | The real inspection phase and the usable state; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A062` + `A028` + `A044` + `A017` + `A016` |
| `E019.1` | instant | Quartermaster marks the inspected cargo camels fit | camel_train.ready=true | `CA022`: `E018.1` | The real inspection phase and the usable state; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A008` + `A028` + `A044` + `A017` + `A016` |
| `E020.1` | start | Quartermaster starts inspecting the water camel train | water_train.phase=checking | `CA023`: `E001.2` | Water camels are inspected independently | `A061` + `A043` + `A044` + `A017` + `A016` |
| `E020.2` | end | Water camels are inspected | water_train.phase=checked | `CA024`: `E020.1` | Writes the other camel train; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A062` + `A043` + `A044` + `A017` + `A016` |
| `E021.1` | instant | Quartermaster marks the inspected water camels fit | water_train.ready=true | `CA025`: `E020.1` | Writes the other camel train; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A008` + `A043` + `A044` + `A017` + `A016` |
| `E018.3` | instant | Quartermaster registers the camel inspection result | camels_book records both trains fit | `CA026`: `E018.2` + `E019.1` + `E020.2` + `E021.1` | The book is written separately after both trains are inspected | `A067` + `A052` + `A044` + `A020` + `A016` |
| `E022.1` | instant | Guide goes from the hut to the assembly ground | guide holder=camp_court | — | — | `A013` + `A047` + `A016` |
| `E023.1` | instant | Quartermaster hires the guide | guide.hired=true | `CA027`: `E022.1` + `E018.3` | Both parties hire at the assembly ground | `A063` + `A047` + `A044` + `A016` |
| `E023.2` | instant | Quartermaster fills in the employment contract | guide_contract.content records the hired guide | `CA028`: `E023.1` | Record the contract after the status takes effect | `A009` + `A029` + `A044` + `A020` + `A016` |
| `E024.1` | instant | Guide joins the team at the assembly ground | guide holder=convoy | `CA029`: `E023.2` | Joins the team in the same cell | `A064` + `A047` + `A040` + `A016` + `A039` |
| `E025.1` | instant | Ration Clerk reads out and registers the water rule | water_rule_book records the no-wandering rule and the permit-holder exemption | `CA030`: `E004.1` | The rule is read out after the ration is set | `A010` + `A030` + `A045` + `A020` + `A016` |
| `E026.1` | instant | Quartermaster inspects and patches the spare empty water skin | water_skin.condition=patched, stock stays 0 | `CA031`: `E025.1` | Actually patches the empty skin carried with the camels at the assembly ground; the water-skin holder's referenced water-tank kind must exist first | `A011` + `A031` + `A044` + `A071` + `A016` + `A068` |
| `E026.2` | instant | Quartermaster records the patch | cargo_count_book appends that the water skin is patched | `CA032`: `E026.1` + `E016.2` | Keeps the old count entries | `A067` + `A051` + `A044` + `A020` + `A016` |
| `E027.1` | start | Quartermaster starts the sand-sled load test | sled.phase=checking | `CA033`: `E016.2` | Inspect the sled after counting the cargo | `A061` + `A032` + `A044` + `A017` + `A016` |
| `E027.2` | end | Sand-sled load test ends | sled.phase=checked | `CA034`: `E027.1` | The real inspection ends; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A062` + `A032` + `A044` + `A017` + `A016` |
| `E028.1` | instant | Quartermaster marks the load-tested sand sled usable | sled.ready=true | `CA035`: `E027.1` | The real inspection ends; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A012` + `A032` + `A044` + `A017` + `A016` |
| `E027.3` | instant | Quartermaster records the sled inspection book | sled_book records pass | `CA036`: `E027.2` + `E028.1` | Physical state precedes the book | `A067` + `A053` + `A044` + `A020` + `A016` |
| `E029.1` | instant | Ration Clerk reads out and registers the lamp rule | lamp_rule_note records the fixed lamp count | `CA037`: `E025.1` | The lamp rule is set separately after the water rule | `A015` + `A036` + `A045` + `A020` + `A016` |
| `E030.1` | instant | Scribe carries the log back to the assembly ground | scribe holder=camp_court | `CA038`: `E005.1` | The log was originally carried by the scribe | `A013` + `A046` + `A021` + `A016` + `A020` |
| `E030.2` | instant | Scribe joins the team | scribe holder=convoy | `CA039`: `E030.1` | Joins in the same cell | `A064` + `A046` + `A040` + `A016` + `A039` |
| `E031.1` | instant | Ration Clerk carries the book back to the assembly ground | ration_clerk holder=camp_court | `CA040`: `E029.1` | Departs only after the rule is read out | `A013` + `A045` + `A016` |
| `E031.2` | instant | Ration Clerk joins the team | ration_clerk holder=convoy | `CA041`: `E031.1` | Joins in the same cell | `A064` + `A045` + `A040` + `A016` + `A039` |
| `E032.1` | start | Convoy begins the first journey | convoy.phase=marching | `CA042`: `E024.1` + `E030.2` + `E031.2` + `E026.2` + `E027.3` + `E018.3` | People and physical goods are fully ready | `A065` + `A040` + `A039` |
| `E032.2` | progress | Convoy follows the mound to the Sand Edge | convoy holder=sand_edge; the real carried gear moves along with the camel train | `CA043`: `E032.1` | The team truly moves edge by edge; it is not moving a ledger | `A013` + `A040` + `A039` + `A034` + `A073` + `A075` + `A017` |
| `E033.1` | instant | Convoy enters Edge Camp | convoy holder=edge_camp | `CA044`: `E032.2` | Reaches the actual camping place | `A013` + `A040` + `A039` |
| `E032.3` | end | Convoy stops and camps | convoy.phase=camped | `CA045`: `E033.1` | The journey ends after arrival | `A066` + `A040` + `A039` |
| `E034.1` | instant | Scribe records the actual march endpoint | march_ledger.content records having reached Edge Camp | `CA046`: `E032.3` | The ledger is carried with the person throughout | `A067` + `A033` + `A046` + `A072` + `A016` |
| `E035.1` | instant | Scribe registers the camp | edge_camp_book records the camp as established | `CA047`: `E032.3` | The book is written only after the camp is set up | `A014` + `A035` + `A046` + `A020` + `A016` |
| `E036.1` | instant | Cistern burial crew rejoins at the camp | dig_crew holder=convoy | `CA048`: `E014.1` + `E035.1` | Both are actually in the same camp | `A064` + `A024` + `A040` + `A069` + `A039` |
| `E037.1` | instant | Advance crew rejoins at the camp | marker_crew holder=convoy | `CA049`: `E015.1` + `E035.1` | Both are actually in the same camp | `A064` + `A048` + `A040` + `A069` + `A039` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | Load a single cargo in the same cell, writing only holder | `E001.1`, `E002.1`, `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | First set the ration text | `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | Open the journey log | `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | Register the site selection on site | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | Dig the tank pit, writing only digging | `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | Raise a single post or panel, writing only set | `E012.1`, `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | A single cargo's counted state | `E016.1`, `E017.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | A single camel train actually fit, ready | `E019.1`, `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | logic | Register the hired guide's signed contract | `E023.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | logic | Register the reading of the water rule | `E025.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A011` | logic | Actually patch the water skin condition | `E026.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A012` | logic | The sand sled actually usable, ready | `E028.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A013` | logic | A single moving entity takes one step along an open adjacent edge, writing only holder; same-cell detachment from the holding group allows zero displacement | `E006.1`, `E008.1`, `E014.1`, `E015.1`, `E022.1`, `E030.1`, `E031.1`, `E032.2`, `E033.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A014` | logic | Register that the camp is set | `E035.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A015` | logic | Register the lamp rule | `E029.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A016` | type | Person holder, hired, health, phase | `E001.1`, `E002.1`, `E003.1`, `E001.2`, `E004.1`, `E005.1`, `E016.1`, `E017.1`, `E016.2`, `E018.1`, `E018.2`, `E019.1`, `E020.1`, `E020.2`, `E021.1`, `E018.3`, `E022.1`, `E023.1`, `E023.2`, `E024.1`, `E025.1`, `E026.1`, `E026.2`, `E027.1`, `E027.2`, `E028.1`, `E027.3`, `E029.1`, `E030.1`, `E030.2`, `E031.1`, `E031.2`, `E034.1`, `E035.1` | Round preset | Round preset | Agent constructs Type |
| `A017` | type | Camel train and gear holder, phase, ready, secured | `E001.1`, `E002.1`, `E003.1`, `E018.1`, `E018.2`, `E019.1`, `E020.1`, `E020.2`, `E021.1`, `E027.1`, `E027.2`, `E028.1`, `E032.2` | Round preset | Round preset | Agent constructs Type |
| `A018` | type | Finite cargo count, status and holder | `E001.1`, `E002.1`, `E003.1`, `E016.1`, `E017.1` | Round preset | Round preset | Agent constructs Type |
| `A019` | type | A quota book that may not be altered | `E004.1` | Round preset | Round preset | Agent constructs Type |
| `A020` | type | A book that can be carried by a person: content, phase, signed, archived | `E001.2`, `E005.1`, `E007.1`, `E016.2`, `E018.3`, `E023.2`, `E025.1`, `E026.2`, `E027.3`, `E029.1`, `E030.1`, `E035.1` | Round preset | Round preset | Agent constructs Type |
| `A021` | item | Journey log, carried by the scribe | `E005.1`, `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | item | Site note, carried by the advance crew | `E007.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | item | Tank Jia, empty and unburied | `E009.1`, `E009.2`, `E009.3`, `E010.1`, `E011.1`, `E010.2` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | Cistern Burial Crew | `E008.1`, `E009.1`, `E009.2`, `E009.3`, `E010.1`, `E011.1`, `E010.2`, `E014.1`, `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | item | Tank Jia post | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A026` | item | First-Segment Road Marker | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | item | Forty loads of salt | `E001.1`, `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | item | Cargo team's camel train | `E001.1`, `E002.1`, `E018.1`, `E018.2`, `E019.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | item | Quartermaster's carried guide employment contract | `E023.2` | Round preset | Round preset | Agent constructs Item |
| `A030` | item | Ration Clerk's carried water rule book | `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | item | Empty skin to be patched, carried with the cargo team, capacity 4 | `E026.1` | Round preset | Round preset | Agent constructs Item |
| `A032` | item | Sand sled carried with the cargo team | `E027.1`, `E027.2`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | item | Scribe's carried march ledger | `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | item | Sand Edge Mark | `E032.2` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | Scribe's carried camp book | `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | item | Ration Clerk's carried lamp rule note | `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | item | Twenty-five loads of cloth | `E002.1`, `E017.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | item | Ten loads of water, not a source for filling the resupply tanks | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | type | Team holder, phase; actually nests and holds lower teams, camel trains and people | `E001.1`, `E024.1`, `E030.2`, `E031.2`, `E032.1`, `E032.2`, `E033.1`, `E032.3`, `E036.1`, `E037.1` | Round preset | Round preset | Agent constructs Type |
| `A040` | item | Main convoy | `E001.1`, `E024.1`, `E030.2`, `E031.2`, `E032.1`, `E032.2`, `E033.1`, `E032.3`, `E036.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A041` | item | Cargo Team | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | item | Water Team | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A043` | item | Water Camel Train | `E003.1`, `E020.1`, `E020.2`, `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A044` | item | Convoy quartermaster, initially at the assembly ground and with the cargo team | `E001.1`, `E002.1`, `E003.1`, `E001.2`, `E016.1`, `E017.1`, `E016.2`, `E018.1`, `E018.2`, `E019.1`, `E020.1`, `E020.2`, `E021.1`, `E018.3`, `E023.1`, `E023.2`, `E026.1`, `E026.2`, `E027.1`, `E027.2`, `E028.1`, `E027.3` | Round preset | Round preset | Agent constructs Item |
| `A045` | item | Ration Clerk | `E004.1`, `E025.1`, `E029.1`, `E031.1`, `E031.2` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | Scribe with the team | `E005.1`, `E030.1`, `E030.2`, `E034.1`, `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | item | Guide | `E022.1`, `E023.1`, `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | Advance marker crew | `E006.1`, `E007.1`, `E012.1`, `E013.1`, `E015.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | Ration Book | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | Quartermaster's carried assembly book | `E001.2` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | Quartermaster's carried count/patch book | `E016.2`, `E026.2` | Round preset | Round preset | Agent constructs Item |
| `A052` | item | Quartermaster's carried camel inspection book | `E018.3` | Round preset | Round preset | Agent constructs Item |
| `A053` | item | Quartermaster's carried sled inspection book | `E027.3` | Round preset | Round preset | Agent constructs Item |
| `A054` | item | Advance joint-crew work marker permit | `E006.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | item | Sealed reserve water at Jia, initially 20 | `E010.1`, `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | logic | Filling/drawing source decrement, writing only stock | `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | logic | Filling destination tank increment, writing only stock | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | logic | Tank pit ready, writing only pit_ready | `E009.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | logic | Tank actually buried, writing only buried | `E009.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | logic | Water quantity counted, writing only checked_stock | `E010.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | logic | Physical inspection starts, writing only phase=checking | `E018.1`, `E020.1`, `E027.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | logic | Physical inspection ends, writing only phase=checked | `E018.2`, `E020.2`, `E027.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | logic | Guide truly hired, writing only hired | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | A person/team joins another team in the same cell, writing only holder | `E024.1`, `E030.2`, `E031.2`, `E036.1`, `E037.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | logic | Convoy or subteam starts the current journey, writing only phase=marching | `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | logic | Team arrives and stops to camp, writing only phase=camped | `E032.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | logic | Independently record an occurred fact, appending content and keeping prior text | `E001.2`, `E016.2`, `E018.3`, `E026.2`, `E027.3`, `E034.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | type | Water tank/reserve water stock, status, checked_stock, fixed capacity | `E009.1`, `E009.2`, `E009.3`, `E010.1`, `E011.1`, `E010.2`, `E026.1` | Round preset | Round preset | Agent constructs Type |
| `A069` | type | Work crew holder and work phase | `E001.2`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E009.2`, `E009.3`, `E010.1`, `E011.1`, `E010.2`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E036.1`, `E037.1` | Round preset | Round preset | Agent constructs Type |
| `A070` | type | Post/work marker holder, phase, owner | `E006.1`, `E008.1`, `E012.1`, `E013.1` | Round preset | Round preset | Agent constructs Type |
| `A071` | type | Water skin holder, condition, stock, capacity 4 | `E026.1` | Round preset | Round preset | Agent constructs Type |
| `A072` | type | March/shelter books can be carried by accompanying people | `E034.1` | Round preset | Round preset | Agent constructs Type |
| `A073` | type | Fixed landmark/facility actual phase and observation value | `E001.1`, `E032.2` | Round preset | Round preset | Agent constructs Type |
| `A074` | item | Cistern burial crew's carried joint work marker | `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | item | Gear that accompanies the cargo camels from departure | `E032.2` | Round preset | Round preset | Agent constructs Item |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | Water tanks, reserve water or water skins already exist | Tank volume outside 0..capacity 20, skin volume outside 0..4; the two ends of a fill/draw are not conserved; changing only checked_stock or claiming real refill in words; burying a tank or raising a marker creates water from nothing | round_start → round_end |
| `P002` | forbidden_state | The ration book has already first set half a skin per person per day | Content is changed to another quota, erased, re-set, or rewritten under the name of a recheck; the initial blank before it is set does not count as alteration | round_start → round_end |
| `P003` | forbidden_event | For every move/pickup/handover/join/detach operation, check the effective position before the operation via the holder chain | A convoy, subteam, person, work crew or camel train crosses a non-open adjacent edge / enters a non-enterable cell; an item or person joins a holder remotely; goods are unloaded remotely. Legal movement along with a superior that changes the effective position, same-cell pickup/handover, same-cell detach or join, and legal initial placement are exempt. Moving a ledger does not constitute convoy movement | round_start → round_end |
| `P004` | forbidden_event | For every on-site business operation, check the operator's and target's actual effective position | Loading at the assembly ground / first-round camel or sled inspection elsewhere; the ration clerk setting the ration or reading rules outside the ration shed; the scribe opening a book outside the log tent; a work crew burying, filling or raising a marker away from the matching tank site; performing such operations away from the designated survey/lookout/star/trace sites; not being in the same cell as the object to be secured/rescued/counted; treating outside Med Camp, handover or signing outside the trade yard, unloading outside the storehouse, handover outside the guild hall, recording tax outside the tax desk, archiving outside the archive position. Books carried by a person may record known completed results on the spot without returning to the original tent, and pure calculations do not require going to a distant stock; the source and destination of a physical handover must be in the same cell | round_start → round_end |
| `P005` | forbidden_state | Salt, cloth and water loads and the assembled teams exist | The physical quantities salt 40, cloth 25, water 10 are changed by no event, or their identity is copied or disappears; cargo and water loads detach from their real owner without a split event; record text substitutes for the goods holder or a person's actual health stage | round_start → round_end |
| `P006` | forbidden_event | After the water rule is read out, monitor only the detach-movement of people/subteams on the sand roads outside the camp, in dune_belt and dry_canyon; the camp interior and oasis streets are not the desert solo-travel restricted zone. Check when the route has no set marker and it is not an emergency sheltering; look at first_marker for the outer edge, lane_mark for the main dune road, and the matching post for a tank branch | Unauthorized solo travel; the advance crew holding marker_permit and the burial crew holding dig_permit are exempt. After the muster, only the cargo team traveling between the canyon mouth and the buried cargo row, and the ration clerk traveling between the canyon mouth and the culvert, are allowed to work; the search team is exempt only when following the recorded trace on the Med Camp rescue route with the hired guide actually accompanying it. lost_driver's one forced scattering during the active storm, same-cell rejoining, and moving with the whole convoy do not count as voluntary solo travel; tasks may not be used as an excuse to visit unrelated places | round_start → round_end |

## Event Timing Diagram

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>Quartermaster loads the salt loads"]
  N_E001_2["E001.2<br/>Quartermaster registers the assembly"]
  N_E002_1["E002.1<br/>Quartermaster loads the cloth loads"]
  N_E003_1["E003.1<br/>Quartermaster loads the water loads"]
  N_E004_1["E004.1<br/>Ration Clerk sets the ration"]
  N_E005_1["E005.1<br/>Scribe opens the journey log"]
  N_E006_1["E006.1<br/>Advance crew carries the work marker to the first-segment marker site"]
  N_E007_1["E007.1<br/>Advance crew selects the site on site and writes the note"]
  N_E008_1["E008.1<br/>Cistern burial crew carries the marker to the Tank Jia site"]
  N_E009_1["E009.1<br/>Crew digs the Tank Jia pit"]
  N_E009_2["E009.2<br/>Tank Jia pit is ready"]
  N_E009_3["E009.3<br/>Tank Jia is buried"]
  N_E010_1["E010.1<br/>Crew draws twenty skins from the reserve water at Jia"]
  N_E010_2["E010.2<br/>Crew counts Tank Jia"]
  N_E011_1["E011.1<br/>Crew pours the same twenty skins into Tank Jia"]
  N_E012_1["E012.1<br/>Advance crew raises the Tank Jia post"]
  N_E013_1["E013.1<br/>Advance crew raises the first-segment road marker"]
  N_E014_1["E014.1<br/>Cistern burial crew returns to Edge Camp"]
  N_E015_1["E015.1<br/>Advance crew returns to Edge Camp"]
  N_E016_1["E016.1<br/>Quartermaster counts the salt cargo"]
  N_E016_2["E016.2<br/>Quartermaster writes the count book"]
  N_E017_1["E017.1<br/>Quartermaster counts the cloth cargo"]
  N_E018_1["E018.1<br/>Quartermaster starts inspecting the cargo camel train"]
  N_E018_2["E018.2<br/>Cargo camels are inspected"]
  N_E018_3["E018.3<br/>Quartermaster registers the camel inspection result"]
  N_E019_1["E019.1<br/>Quartermaster marks the inspected cargo camels fit"]
  N_E020_1["E020.1<br/>Quartermaster starts inspecting the water camel train"]
  N_E020_2["E020.2<br/>Water camels are inspected"]
  N_E021_1["E021.1<br/>Quartermaster marks the inspected water camels fit"]
  N_E022_1["E022.1<br/>Guide goes from the hut to the assembly ground"]
  N_E023_1["E023.1<br/>Quartermaster hires the guide"]
  N_E023_2["E023.2<br/>Quartermaster fills in the employment contract"]
  N_E024_1["E024.1<br/>Guide joins the team at the assembly ground"]
  N_E025_1["E025.1<br/>Ration Clerk reads out and registers the water rule"]
  N_E026_1["E026.1<br/>Quartermaster inspects and patches the spare empty water skin"]
  N_E026_2["E026.2<br/>Quartermaster records the patch"]
  N_E027_1["E027.1<br/>Quartermaster starts the sand-sled load test"]
  N_E027_2["E027.2<br/>Sand-sled load test ends"]
  N_E027_3["E027.3<br/>Quartermaster records the sled inspection book"]
  N_E028_1["E028.1<br/>Quartermaster marks the load-tested sand sled usable"]
  N_E029_1["E029.1<br/>Ration Clerk reads out and registers the lamp rule"]
  N_E030_1["E030.1<br/>Scribe carries the log back to the assembly ground"]
  N_E030_2["E030.2<br/>Scribe joins the team"]
  N_E031_1["E031.1<br/>Ration Clerk carries the book back to the assembly ground"]
  N_E031_2["E031.2<br/>Ration Clerk joins the team"]
  N_E032_1["E032.1<br/>Convoy begins the first journey"]
  N_E032_2["E032.2<br/>Convoy follows the mound to the Sand Edge"]
  N_E032_3["E032.3<br/>Convoy stops and camps"]
  N_E033_1["E033.1<br/>Convoy enters Edge Camp"]
  N_E034_1["E034.1<br/>Scribe records the actual march endpoint"]
  N_E035_1["E035.1<br/>Scribe registers the camp"]
  N_E036_1["E036.1<br/>Cistern burial crew rejoins at the camp"]
  N_E037_1["E037.1<br/>Advance crew rejoins at the camp"]
  N_E001_1 --> N_E001_2
  N_E001_2 --> N_E004_1
  N_E001_2 --> N_E005_1
  N_E001_2 --> N_E016_1
  N_E001_2 --> N_E017_1
  N_E001_2 --> N_E018_1
  N_E001_2 --> N_E020_1
  N_E002_1 --> N_E001_2
  N_E003_1 --> N_E001_2
  N_E004_1 --> N_E025_1
  N_E005_1 --> N_E006_1
  N_E005_1 --> N_E030_1
  N_E006_1 --> N_E007_1
  N_E006_1 --> N_E012_1
  N_E007_1 --> N_E008_1
  N_E007_1 --> N_E009_1
  N_E008_1 --> N_E009_1
  N_E009_1 --> N_E009_2
  N_E009_2 --> N_E009_3
  N_E009_3 --> N_E010_1
  N_E009_3 --> N_E011_1
  N_E010_1 --> N_E010_2
  N_E010_2 --> N_E012_1
  N_E011_1 --> N_E010_2
  N_E012_1 --> N_E013_1
  N_E013_1 --> N_E014_1
  N_E013_1 --> N_E015_1
  N_E014_1 --> N_E036_1
  N_E015_1 --> N_E037_1
  N_E016_1 --> N_E016_2
  N_E016_2 --> N_E026_2
  N_E016_2 --> N_E027_1
  N_E017_1 --> N_E016_2
  N_E018_1 --> N_E018_2
  N_E018_1 --> N_E019_1
  N_E018_2 --> N_E018_3
  N_E018_3 --> N_E023_1
  N_E018_3 --> N_E032_1
  N_E019_1 --> N_E018_3
  N_E020_1 --> N_E020_2
  N_E020_1 --> N_E021_1
  N_E020_2 --> N_E018_3
  N_E021_1 --> N_E018_3
  N_E022_1 --> N_E023_1
  N_E023_1 --> N_E023_2
  N_E023_2 --> N_E024_1
  N_E024_1 --> N_E032_1
  N_E025_1 --> N_E026_1
  N_E025_1 --> N_E029_1
  N_E026_1 --> N_E026_2
  N_E026_2 --> N_E032_1
  N_E027_1 --> N_E027_2
  N_E027_1 --> N_E028_1
  N_E027_2 --> N_E027_3
  N_E027_3 --> N_E032_1
  N_E028_1 --> N_E027_3
  N_E029_1 --> N_E031_1
  N_E030_1 --> N_E030_2
  N_E030_2 --> N_E032_1
  N_E031_1 --> N_E031_2
  N_E031_2 --> N_E032_1
  N_E032_1 --> N_E032_2
  N_E032_2 --> N_E032_3
  N_E032_2 --> N_E033_1
  N_E032_3 --> N_E034_1
  N_E032_3 --> N_E035_1
  N_E033_1 --> N_E032_3
  N_E035_1 --> N_E036_1
  N_E035_1 --> N_E037_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | starts_together | `E004.1` | `E004.1` | `E005.1` | `E005.1` |
| `CC002` | starts_together | `E010.1` | `E010.1` | `E011.1` | `E011.1` |
| `CC003` | starts_together | `E018.2` | `E018.2` | `E019.1` | `E019.1` |
| `CC004` | starts_together | `E020.2` | `E020.2` | `E021.1` | `E021.1` |
| `CC005` | starts_together | `E027.2` | `E027.2` | `E028.1` | `E028.1` |

## Assets and Presentation Breakdown

Team entities and books are visible separately; carried goods follow the team along the holding chain, and each tank's burial phase and water volume are shown independently.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A021` | journey_log | Journey Log | Assets/objects/Li/document.json |
| `A022` | site_note | Site Note | Assets/objects/Li/document.json |
| `A023` | tank_jia | Tank Jia | Assets/objects/Li/barrel.json |
| `A024` | dig_crew | Cistern Burial Crew | Assets/objects/Li/artisan.json |
| `A025` | marker_post | Tank Jia Marker | Assets/objects/Li/marker.json |
| `A026` | first_marker | First-Segment Marker | Assets/objects/Li/marker.json |
| `A027` | salt_load | Salt Load | Assets/objects/Li/supply_sack.json |
| `A028` | camel_train | Cargo Camel Train | Assets/objects/Li/camel.json |
| `A029` | guide_contract | Employment Contract | Assets/objects/Li/document.json |
| `A030` | water_rule_book | Water Rule Book | Assets/objects/Li/document.json |
| `A031` | water_skin | Spare Water Skin | Assets/objects/Li/barrel.json |
| `A032` | sled | Sand Sled | Assets/objects/Li/marker.json |
| `A033` | march_ledger | March Ledger | Assets/objects/Li/document.json |
| `A034` | sand_edge_mark | Sand Edge Mark | Assets/objects/Li/marker.json |
| `A035` | edge_camp_book | Camp Book | Assets/objects/Li/document.json |
| `A036` | lamp_rule_note | Lamp Rule | Assets/objects/Li/document.json |
| `A037` | cloth_load | Cloth Load | Assets/objects/Li/supply_sack.json |
| `A038` | water_load | Water Load | Assets/objects/Li/barrel.json |
| `A040` | convoy | Convoy | Assets/objects/Li/traveler.json |
| `A041` | cargo_team | Cargo Team | Assets/objects/Li/traveler.json |
| `A042` | water_team | Water Team | Assets/objects/Li/traveler.json |
| `A043` | water_train | Water Camel Train | Assets/objects/Li/camel.json |
| `A044` | quartermaster | Quartermaster | Assets/objects/Li/artisan.json |
| `A045` | ration_clerk | Ration Clerk | Assets/objects/Li/artisan.json |
| `A046` | scribe | Scribe | Assets/objects/Li/investigator.json |
| `A047` | guide | Guide | Assets/objects/Li/traveler.json |
| `A048` | marker_crew | Advance Crew | Assets/objects/Li/artisan.json |
| `A049` | ration_book | Ration Book | Assets/objects/Li/document.json |
| `A050` | assembly_book | Assembly Book | Assets/objects/Li/document.json |
| `A051` | cargo_count_book | Count and Patch Book | Assets/objects/Li/document.json |
| `A052` | camels_book | Camel Inspection Book | Assets/objects/Li/document.json |
| `A053` | sled_book | Sled Inspection Book | Assets/objects/Li/document.json |
| `A054` | marker_permit | Work Marker Permit | Assets/objects/Li/document.json |
| `A055` | jia_reserve | Reserve Water at Jia | Assets/objects/Li/barrel.json |
| `A074` | dig_permit | Joint Burial Work Marker | Assets/objects/Li/document.json |
