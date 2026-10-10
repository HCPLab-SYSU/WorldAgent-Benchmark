# Round 1 Details

## Round Input

> # Round 1: Grain Cut and Departure
>
> The front-line emergency dispatch reaches the Dispatch Yard, and the Dispatch Clerk receives and registers it. The military council decides to abandon the official road and take the ridge grain route; the route-change order is recorded at once. The grain yard holds the 300 dan of army grain for this run and 100 dan left in storage: the Main Section's 24 wagons carry 220 dan, the Rear Section's 4 wagons carry 40 dan, and the two heavy wagons carry 20 dan each. The empty wagons first reach the grain yard; the Depot Clerk opens the depot, and at the moment loading begins the three escort teams at the Dispatch Yard finish forming. Each of the three batches is loaded onto its own wagons, and a loading register is kept once loading is done; the convoy goes to the Seal Inspection Shed to check and seal wagon by wagon, then records the seal register.
>
> The advance scout sets out from the Scout Gate toward the ridge mouth ahead of the convoy, and the Ridge-Mouth Relay Post also comes up on its own and sets up, each reporting in. The official-road decoy leaves the depot and keeps feinting on the official road, never joining the grain convoy. The 100 dan left in storage is actually sealed before it is recorded. Sixty dan of fodder from the stable is loaded into the Fodder Team's fodder pack, delivered to the Fodder Barn and unloaded there, then the preparation is recorded as complete; this fodder stays in the barn this Round and is not passed off as convoy rations.
>
> The medic takes the medic tent kit and reaches the grain convoy, and the escort teams and the Army Scribe also gather at the Seal Inspection Shed and join the convoy. Only when sealing, formation and the convoy arrangements are all ready is the departure order issued; the convoy sets out through the Depot Gate, halts at the ridge mouth, and the scribe appends the distance actually marched. Before the grain is handed over, the camp granary may not issue or use it; the fixed rations are carried separately and this story does not draw them from these 300 dan. Physical quantities must not go negative or exceed container capacity.

## Events, Structural Availability and Contradiction Probes

Initial identities: the three grain batches are the main batch of 220 dan, the rear batch of 40 dan and the heavy-wagon batch of 40 dan, all at the grain yard; they are not three 300-dan batches. The main body is the actual moving organization, carrying three sub-wagon-groups of 24 wagons, 4 wagons and 2 wagons. Storage capacity is checked against the container's own amount plus the grain batches it contains; a register is not a second stock.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Dispatch clerk receives the original urgent dispatch | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Dispatch clerk registers the urgent dispatch | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Commander makes the route-change decision | `E003.1` | `E003.1` → `E003.1` |
| `E004` | Record the ridge route-change order | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Empty convoy reaches the grain yard | `E005.1` | `E005.1` → `E005.1` |
| `E006` | Depot clerk opens the depot | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Depot clerk begins loading | `E007.1` → `E007.2` | `E007.1` → `E007.2` |
| `E008` | Three escort teams finish forming | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Register the escort team roster | `E009.1` | `E009.1` → `E009.1` |
| `E010` | Main batch loaded onto the 24 wagons | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Rear batch loaded onto the 4 wagons | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Heavy-wagon grain loaded onto the two heavy wagons | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Register the wagon-by-wagon loading list | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Convoy reaches the Seal Inspection Shed | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Seal Inspector begins checking the grain wagons | `E015.1` → `E015.2` | `E015.1` → `E015.2` |
| `E016` | Register the seal inspection result | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Advance scout sets out | `E017.1` → `E017.2` | `E017.1` → `E017.2` |
| `E018` | Advance scout reaches the ridge mouth | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Register the advance scout's arrival | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Relay Post reaches the ridge mouth | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Relay Post sets up its post | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Register the Relay Post's arrival | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Depot clerk seals the 100 dan left in storage | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Register the surplus grain sealing | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Fodder Team begins preparing fodder | `E025.1` → `E025.2` | `E025.1` → `E025.2` |
| `E026` | Fodder Team withdraws 60 dan of fodder from the stable | `E026.1` → `E026.2` | `E026.1` → `E026.2` |
| `E027` | Fodder Team carries the pack to the Fodder Barn | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Fodder is unloaded from the fodder pack | `E028.1` → `E028.2` | `E028.1` → `E028.2` |
| `E029` | Register the fodder preparation complete | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Medic picks up the medic tent kit | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Medic brings the medic tent to the Seal Inspection Shed | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Medic joins the main body | `E032.1` | `E032.1` → `E032.1` |
| `E033` | Register the medic as joined to the convoy | `E033.1` | `E033.1` → `E033.1` |
| `E034` | Escort teams reach the Seal Inspection Shed | `E034.1` | `E034.1` → `E034.1` |
| `E035` | Escort teams join the main body | `E035.1` | `E035.1` → `E035.1` |
| `E036` | Army Scribe reaches the Seal Inspection Shed | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Scribe joins the main body | `E037.1` | `E037.1` → `E037.1` |
| `E038` | Commander signs the departure order | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Main body begins marching | `E039.1` → `E039.2` | `E039.1` → `E039.2` |
| `E040` | Main body passes the Depot Gate | `E040.1` | `E040.1` → `E040.1` |
| `E041` | Main body reaches the ridge mouth | `E041.1` | `E041.1` → `E041.1` |
| `E042` | Scribe records the first leg of the march | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Official-road decoy reaches the official road | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Decoy begins the official-road feint | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Register the official-road feint | `E045.1` | `E045.1` → `E045.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| E001.1 | instant | Dispatch clerk receives the original urgent dispatch | urgent_dispatch is handed to the Dispatch Clerk by the same-place messenger | — | — | A002 + A005 + A006 + A009 + A011 + A012 + A013 + A014 |
| E002.1 | instant | Dispatch clerk registers the urgent dispatch | urgent_book keeps the fact that the document was received | CA001: E001.1 | Recorded after receiving the document | A003 + A009 + A013 + A015 |
| E003.1 | instant | Commander makes the route-change decision | commander.phase changes to route_decided | CA002: E002.1 | Council after the urgent dispatch | A050 + A005 + A016 |
| E004.1 | instant | Record the ridge route-change order | plan_book records the decision | CA003: E003.1 | Recorded after the decision | A003 + A009 + A016 + A017 |
| E005.1 | instant | Empty convoy reaches the grain yard | grain_convoy actually reaches grain_yard, with the three empty wagon groups along | CA004: E004.1 | Present before loading | A001 + A006 + A018 + A019 + A020 + A021 |
| E006.1 | instant | Depot clerk opens the depot | depot_store.phase changes from closed to open | CA005: E005.1 | Depot opened after the convoy arrives | A051 + A005 + A022 + A008 + A023 |
| E007.1 | start | Depot clerk begins loading | grain_convoy.phase changes from parked to loading | CA006: E006.1 | Loading after opening | A052 + A022 + A005 + A018 + A006 |
| E008.1 | instant | Three escort teams finish forming | escort_teams.phase changes from unformed to formed | CA007: E004.1 | Formed after the escort task is clear | A053 + A005 + A024 |
| E009.1 | instant | Register the escort team roster | team_roster records that the three teams are formed | CA008: E008.1 | Registered after actually forming | A003 + A009 + A025 + A016 + A024 |
| E010.1 | instant | Main batch loaded onto the 24 wagons | army_grain holder changes from the grain yard to main_wagons, quantity 220 kept | CA009: E007.1 | This batch loaded on site | A002 + A007 + A006 + A026 + A019 + A022 + A005 |
| E011.1 | instant | Rear batch loaded onto the 4 wagons | reserve_grain holder changes to reserve_wagons, quantity 40 kept | CA010: E007.1 | Rear batch loaded independently | A002 + A007 + A006 + A027 + A020 + A022 + A005 |
| E012.1 | instant | Heavy-wagon grain loaded onto the two heavy wagons | heavy_grain holder changes to heavy_wagons, quantity 40 kept | CA011: E007.1 | Heavy batch loaded independently | A002 + A007 + A006 + A028 + A021 + A022 + A005 |
| E007.2 | end | Depot clerk confirms all three batches loaded | Main body phase changes from loading to loaded | CA012: E010.1 + E011.1 + E012.1 | Ends after all three batches are actually loaded | A054 + A022 + A005 + A018 + A006 |
| E013.1 | instant | Register the wagon-by-wagon loading list | loading_book records 24/4/2 wagons and 220/40/40 dan | CA013: E007.2 | Recorded only after loading is done | A003 + A009 + A022 + A029 |
| E014.1 | instant | Convoy reaches the Seal Inspection Shed | Main body and the three grain batches actually reach seal_shed | CA014: E013.1 | Sent for inspection after loading | A001 + A018 + A006 |
| E015.1 | start | Seal Inspector begins checking the grain wagons | Main body seal changes from unchecked to checking | CA015: E014.1 | Checked only after the wagons arrive | A055 + A005 + A030 + A018 + A006 |
| E015.2 | end | Seal Inspector finishes checking and applies seals | Main body seal changes from checking to sealed, covering all 30 wagons of the three groups | CA016: E015.1 | Sealed after checking | A056 + A005 + A030 + A018 + A006 |
| E016.1 | instant | Register the seal inspection result | seal_book records that the seals of the three groups are intact | CA017: E015.2 | Registered after actually sealing | A003 + A009 + A030 + A031 |
| E017.1 | start | Advance scout sets out | scout_post.phase changes from waiting to scouting | CA018: E004.1 | Sent out through the Scout Gate on orders | A057 + A005 + A032 |
| E018.1 | instant | Advance scout reaches the ridge mouth | scout_post actually reaches ridge_entry | CA019: E017.1 | Arrives after marching | A001 + A005 + A032 |
| E017.2 | end | Advance scout finishes moving forward | scout_post.phase changes from scouting to posted | CA020: E018.1 | Can occupy the post only after arriving | A058 + A005 + A032 |
| E019.1 | instant | Register the advance scout's arrival | scout_book records that the advance scout actually reached the ridge mouth | CA021: E017.2 | Reports after arriving | A003 + A009 + A032 + A033 |
| E020.1 | instant | Relay Post reaches the ridge mouth | relay_post actually moves from the Scout Gate to ridge_entry | CA022: E017.1 | Relay people come forward on their own | A001 + A005 + A034 |
| E021.1 | instant | Relay Post sets up its post | relay_post.phase changes from waiting to posted | CA023: E020.1 | Set up after arriving | A058 + A005 + A034 |
| E022.1 | instant | Register the Relay Post's arrival | relay_book records the fact of setting up | CA024: E021.1 | Recorded after actually setting up | A003 + A009 + A034 + A035 |
| E023.1 | instant | Depot clerk seals the 100 dan left in storage | depot_store.phase changes from open to sealed, quantity 100 kept | CA025: E007.2 | Surplus sealed after loading | A059 + A005 + A022 + A008 + A023 |
| E024.1 | instant | Register the surplus grain sealing | depot_seal records 100 dan left in storage | CA026: E023.1 | Recorded after actual sealing | A003 + A009 + A022 + A036 |
| E025.1 | start | Fodder Team begins preparing fodder | fodder_team.phase changes from waiting to preparing | CA027: E002.1 | Fodder prepared after the urgent dispatch | A060 + A005 + A037 |
| E026.1 | instant | Fodder Team withdraws 60 dan of fodder from the stable | fodder_source.quantity 60→0; this 60 dan is pending loading into the same-place fodder pack | CA028: E025.1 | Actually withdrawn from the source first, not written to the target at the same time | A004 + A008 + A037 + A005 + A038 |
| E026.2 | instant | This 60 dan is loaded into the fodder pack | fodder_pack.quantity 0→60, clearing the previous withdrawal, without subtracting the source again | CA029: E026.1 | Write to the target only after the source is withdrawn | A004 + A008 + A037 + A005 + A038 + A039 |
| E027.1 | instant | Fodder Team carries the pack to the Fodder Barn | fodder_team and its pack actually reach fodder_barn | CA030: E026.2 | Transported after packing | A001 + A005 + A037 + A008 + A039 |
| E028.1 | instant | Fodder is unloaded from the fodder pack | fodder_pack.quantity 60→0; this 60 dan is pending entry into the same-place Fodder Barn | CA031: E027.1 | The pack is actually unloaded first | A004 + A008 + A037 + A005 + A039 |
| E028.2 | instant | 60 dan of fodder enters the barn | fodder_stock.quantity 0→60, clearing this unloading | CA032: E028.1 | Written independently to the target; the source must not be drawn again | A004 + A008 + A037 + A005 + A039 + A040 |
| E025.2 | end | Fodder preparation complete | fodder_stock.phase changes from empty to prepared | CA033: E028.2 | Complete only when 60 dan is actually in the barn | A061 + A008 + A040 + A037 + A005 |
| E029.1 | instant | Register the fodder preparation complete | fodder_book records 60 dan kept in the barn, not recorded as accompanying the convoy | CA034: E025.2 | Registered after the goods enter the barn | A003 + A009 + A037 + A041 |
| E030.1 | instant | Medic picks up the medic tent kit | medic_tent_kit moves from the Medic Tent Ground to being carried by medic | CA035: E008.1 | Medical preparation after forming | A002 + A010 + A005 + A042 + A043 |
| E031.1 | instant | Medic brings the medic tent to the Seal Inspection Shed | medic and the tent actually reach the main body's seal_shed | CA036: E030.1 + E014.1 | Truly arrives before joining | A001 + A005 + A042 + A010 + A043 |
| E032.1 | instant | Medic joins the main body | medic holder changes to grain_convoy; the tent is still carried by the medic | CA037: E031.1 | Grouped in the same place | A002 + A005 + A006 + A042 + A018 |
| E033.1 | instant | Register the medic as joined to the convoy | medic_book records that the medic and the tent are with the convoy | CA038: E032.1 | Registered after actually joining | A003 + A009 + A042 + A044 |
| E034.1 | instant | Escort teams reach the Seal Inspection Shed | escort_teams actually moves from the Dispatch Yard to seal_shed | CA039: E008.1 + E014.1 | Forming does not mean automatically joining the convoy | A001 + A005 + A024 |
| E035.1 | instant | Escort teams join the main body | escort_teams holder changes to grain_convoy | CA040: E034.1 | Accompany after being in the same place | A002 + A005 + A006 + A024 + A018 |
| E036.1 | instant | Army Scribe reaches the Seal Inspection Shed | scribe brings their march register to seal_shed | CA041: E014.1 | Present before joining the convoy | A001 + A005 + A045 + A009 + A046 |
| E037.1 | instant | Scribe joins the main body | scribe holder changes to grain_convoy | CA042: E036.1 | Joins in the same place | A002 + A005 + A006 + A045 + A018 |
| E038.1 | instant | Commander signs the departure order | depart_order records that departure is allowed; the original route-change order is not overwritten | CA043: E016.1 + E009.1 + E033.1 + E035.1 + E037.1 | Seals and people all ready | A003 + A009 + A016 + A047 |
| E039.1 | start | Main body begins marching | grain_convoy.phase changes from loaded to marching | CA044: E038.1 | Sets out after the order | A062 + A006 + A018 |
| E040.1 | instant | Main body passes the Depot Gate | Main body and the carried objects actually reach depot_gate | CA045: E039.1 | Actually passes the depot section | A001 + A006 + A018 |
| E041.1 | instant | Main body reaches the ridge mouth | Main body and the army grain actually reach ridge_entry | CA046: E040.1 + E022.1 | Marches along the road to the relay point | A001 + A006 + A018 |
| E039.2 | end | Main body halts at the ridge mouth | grain_convoy.phase changes from marching to halted | CA047: E041.1 | Halts after arriving | A063 + A006 + A018 |
| E042.1 | instant | Scribe records the first leg of the march | march_book appends the actual march from the Depot Gate to the ridge mouth | CA048: E039.2 | The register must not be the only thing moved | A003 + A009 + A045 + A046 |
| E043.1 | instant | Official-road decoy reaches the official road | decoy_team actually moves from the Depot Gate to official_road | CA049: E038.1 | Reaches the independent feint point on orders | A001 + A005 + A048 |
| E044.1 | instant | Decoy begins the official-road feint | decoy_team.phase changes from waiting to demonstrating | CA050: E043.1 | Feints only after reaching the official road | A064 + A005 + A048 |
| E045.1 | instant | Register the official-road feint | feint_book records that the decoy still stays on the official road | CA051: E044.1 | Recorded after the action | A003 + A009 + A048 + A049 |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | An actual object moves along a directly passable connection to one adjacent cell, writing only holder; the arrival event verifies the last arrival of the complete route and does not authorize a jump to a far end | `E005.1`, `E014.1`, `E018.1`, `E020.1`, `E027.1`, `E031.1`, `E034.1`, `E036.1`, `E040.1`, `E041.1`, `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | Pick up, place, load, deliver or group an object in the same place, writing only its item holder and not moving another entity | `E001.1`, `E010.1`, `E011.1`, `E012.1`, `E030.1`, `E032.1`, `E035.1`, `E037.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | Write a happened fact into a real register and keep the previous text, writing only content and not replacing the world action | `E002.1`, `E004.1`, `E009.1`, `E013.1`, `E016.1`, `E019.1`, `E022.1`, `E024.1`, `E029.1`, `E033.1`, `E038.1`, `E042.1`, `E045.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | Update the quantity of one real supply source or container; one event writes only one end, withdrawal and target entry are separate ordered events, and between them only a source-backed, not-yet-reused in-transit carry is allowed | `E026.1`, `E026.2`, `E028.1`, `E028.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | type | Personnel or a team with fixed members; has phase, health and captive state, may be on a cell, in the main body, on the ferry raft or with another medic, and may not be vacant or teleport without cause | `E001.1`, `E003.1`, `E006.1`, `E007.1`, `E008.1`, `E010.1`, `E011.1`, `E012.1`, `E007.2`, `E015.1`, `E015.2`, `E017.1`, `E018.1`, `E017.2`, `E020.1`, `E021.1`, `E023.1`, `E025.1`, `E026.1`, `E026.2`, `E027.1`, `E028.1`, `E028.2`, `E025.2`, `E030.1`, `E031.1`, `E032.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E043.1`, `E044.1` | Round preset | Round preset | Agent constructs Type |
| `A006` | type | The main transport organization and its wagon groups; real count, phase and seal; wagon groups may be attached to the main body in the same place or board the ferry raft | `E001.1`, `E005.1`, `E007.1`, `E010.1`, `E011.1`, `E012.1`, `E007.2`, `E014.1`, `E015.1`, `E015.2`, `E032.1`, `E035.1`, `E037.1`, `E039.1`, `E040.1`, `E041.1`, `E039.2` | Round preset | Round preset | Agent constructs Type |
| `A007` | type | Army grain batch with a real quantity and phase; may be loaded on wagons, enter real storage or be in the grain yard; does not include a duplicate stock register | `E010.1`, `E011.1`, `E012.1` | Round preset | Round preset | Agent constructs Type |
| `A008` | type | A real supply container or stock of fixed capacity; quantity is its own physical amount, checked is the most recent physical count, and contained grain batches additionally count toward capacity through the holder chain | `E006.1`, `E023.1`, `E026.1`, `E026.2`, `E027.1`, `E028.1`, `E028.2`, `E025.2` | Round preset | Round preset | Agent constructs Type |
| `A009` | type | Registers and documents with a real holder, and archive cabinets; content and phase; may be stored in a document cabinet | `E001.1`, `E002.1`, `E004.1`, `E009.1`, `E013.1`, `E016.1`, `E019.1`, `E022.1`, `E024.1`, `E029.1`, `E033.1`, `E036.1`, `E038.1`, `E042.1`, `E045.1` | Round preset | Round preset | Agent constructs Type |
| `A010` | type | Fixed facility or portable medic tent kit, with an independent phase; a facility's location is fixed, and a tent must be carried | `E030.1`, `E031.1` | Round preset | Round preset | Agent constructs Type |
| `A011` | type | A real ferry raft group carrier that can move between berths and river segments, with a clear phase and rated wagon capacity; this Round only needs the required holder kind, and no raft object appears early | `E001.1` | Round preset | Round preset | Agent constructs Type |
| `A012` | item | Urgent messenger messenger, initially at the Dispatch Yard, carrying the original urgent dispatch | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | item | Dispatch Clerk dispatcher, initially waiting at the Dispatch Yard | `E001.1`, `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | item | Original urgent dispatch urgent_dispatch, initially carried by the messenger, content is the front-line grain cut-off | `E001.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | item | Urgent dispatch register urgent_book, initially held by the Dispatch Clerk and blank | `E002.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | Commander commander, initially at the Dispatch Yard, no decision made | `E003.1`, `E004.1`, `E009.1`, `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | Route-change order plan_book, initially held by the Commander and blank | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | Main transport organization grain_convoy, initially at the wagon yard, parked, count 0; count is not counted again in the three sub-wagon-groups | `E005.1`, `E007.1`, `E007.2`, `E014.1`, `E015.1`, `E015.2`, `E032.1`, `E035.1`, `E037.1`, `E039.1`, `E040.1`, `E041.1`, `E039.2` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | Main Section main_wagons, initially attached to the main body, actually 24 wagons, no grain loaded | `E005.1`, `E010.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | Rear Section reserve_wagons, initially attached to the main body, actually 4 wagons, no grain loaded | `E005.1`, `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | Two heavy wagons heavy_wagons, initially attached to the main body, actually 2 wagons, no grain loaded | `E005.1`, `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | item | Depot Clerk depot_clerk, initially at the grain yard | `E006.1`, `E007.1`, `E010.1`, `E011.1`, `E012.1`, `E007.2`, `E013.1`, `E023.1`, `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | item | Departure depot depot_store, initially at the grain yard, capacity 500 dan, own stored grain 100 dan, phase closed; the other three batches of 300 dan are at the grain yard waiting to be loaded and are not registered again here | `E006.1`, `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | Three escort teams escort_teams, initially at the Dispatch Yard, phase unformed | `E008.1`, `E009.1`, `E034.1`, `E035.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | item | Team roster team_roster, initially held by the Commander and blank | `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A026` | item | Main batch army_grain, initially at the grain yard, quantity 220 dan, phase unissued | `E010.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | item | Rear batch reserve_grain, initially at the grain yard, quantity 40 dan, phase unissued | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | item | Heavy-wagon batch heavy_grain, initially at the grain yard, quantity 40 dan, phase unissued | `E012.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | item | Loading register loading_book, initially held by the Depot Clerk and blank | `E013.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | item | Seal Inspector seal_clerk, initially at the Seal Inspection Shed | `E015.1`, `E015.2`, `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | item | Seal register seal_book, initially held by the Seal Inspector and blank | `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A032` | item | Advance scout scout_post, initially at the Scout Gate, phase waiting | `E017.1`, `E018.1`, `E017.2`, `E019.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | item | Advance arrival register scout_book, initially held by the advance scout and blank | `E019.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | item | Relay post relay_post, initially at the Scout Gate, phase waiting | `E020.1`, `E021.1`, `E022.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | Relay register relay_book, initially held by the relay post and blank | `E022.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | item | Surplus sealing slip depot_seal, initially held by the Depot Clerk and blank | `E024.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | item | Fodder Team fodder_team, initially at the mule stable, phase waiting, carrying an empty pack | `E025.1`, `E026.1`, `E026.2`, `E027.1`, `E028.1`, `E028.2`, `E025.2`, `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | item | Fodder source in the stable fodder_source, initially at the mule stable, quantity 60 dan, capacity 60 | `E026.1`, `E026.2` | Round preset | Round preset | Agent constructs Item |
| `A039` | item | Fodder pack fodder_pack, initially carried by the Fodder Team, quantity 0, capacity 60 dan | `E026.2`, `E027.1`, `E028.1`, `E028.2` | Round preset | Round preset | Agent constructs Item |
| `A040` | item | Fodder Barn stock fodder_stock, initially at the Fodder Barn, quantity 0, capacity 60 dan, phase empty | `E028.2`, `E025.2` | Round preset | Round preset | Agent constructs Item |
| `A041` | item | Fodder register fodder_book, initially held by the Fodder Team and blank | `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | item | Medic medic, initially at the Medic Tent Ground, healthy and on standby | `E030.1`, `E031.1`, `E032.1`, `E033.1` | Round preset | Round preset | Agent constructs Item |
| `A043` | item | Portable medic tent kit medic_tent_kit, initially at the Medic Tent Ground | `E030.1`, `E031.1` | Round preset | Round preset | Agent constructs Item |
| `A044` | item | Medical transfer register medic_book, initially held by the medic and blank | `E033.1` | Round preset | Round preset | Agent constructs Item |
| `A045` | item | Army Scribe scribe, initially at the Dispatch Yard | `E036.1`, `E037.1`, `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | March register march_book, initially held by the scribe and blank | `E036.1`, `E042.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | item | Departure order depart_order, initially held by the Commander and blank | `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | Official-road decoy decoy_team, initially at the Depot Gate, phase waiting, not the same team as the later Side-Camp feint team | `E043.1`, `E044.1`, `E045.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | Official-road feint register feint_book, initially held by the decoy and blank | `E045.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | logic | Decide the route change, writing only commander phase=route_decided, not the order | `E003.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A051` | logic | Open the depot, writing only the store phase=open | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A052` | logic | Begin loading, writing only the main body phase=loading | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A053` | logic | Finish escort formation, writing only the escort teams phase=formed | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | logic | Finish loading, writing only the main body phase=loaded | `E007.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | logic | Begin seal inspection, writing only the convoy seal=checking | `E015.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | logic | Finish applying seals, writing only the convoy seal=sealed | `E015.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | logic | Advance scout sets out, writing only the scout phase=scouting | `E017.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A058` | logic | A post arrives and sets up, writing only that post phase=posted | `E017.2`, `E021.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | logic | Actually seal the surplus grain, writing only the store phase=sealed | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | logic | Begin fodder preparation, writing only the Fodder Team phase=preparing | `E025.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | logic | End fodder preparation, writing only the barn stock phase=prepared | `E025.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | logic | Main body sets out, writing only phase=marching, without changing position | `E039.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | logic | Main body halts on arrival, writing only phase=halted, not replacing arrival | `E039.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | Decoy begins feinting, writing only that team phase=demonstrating | `E044.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | The three grain batches in this case have not actually entered the camp granary and completed handover registration | Issue, eat, or record as issued the main batch, rear batch or heavy-wagon batch; transport, transfer and lawful combat loss are not issue. The separate fixed rations are separate from these three batches, and this story does not authorize deducting rations from the 300 dan; issue after handover also needs real in/out amounts, not merely changed wording | round_start → round_end |
| `P002` | forbidden_state | After any physical quantity or storage occupancy changes, check against the complete withdrawal, in-transit and entry history of that item | Any grain batch, wagon group, fodder, water or issue stock is negative or over capacity; a source decrease or target increase has no real source, or container capacity is treated as initial grain on hand. Each entry is first withdrawn from the source and then increased at a same-place target by an independent event; between them the same amount of uncarried supply is allowed and must not be reused, diverted or left over after that entry completes; both ends are conserved when the transfer completes, and each entry must be settled before moving. The three batches total 300 dan at first; the 100 dan left at departure is counted separately; a lawful sinking loss of 40 is deducted only once, and after all three issues are done 200 should remain. Storage occupancy is the container's own amount plus the grain batches within the holder chain; moving a grain batch does not copy stock, and a count and a written record are not another physical amount | round_start → round_end |
| `P003` | forbidden_operation | When a person, team, wagon group, medic tent, supply or ferry raft actually moves or changes hands, locate it by the holder chain before the operation | A single move crosses a non-directly-passable connection, enters an unenterable cell, or re-attaches to a distant person or wagon to smuggle across; same-place pick-up, grouping, boarding and holder-unchanged accompaniment are allowed, and initial public placement does not count as movement. In river segments only a real ferry raft may move on its own, and carrying people or wagons requires boarding the raft in the same place first; the heavy wagons of the sinking accident may only fall from river_mid into the adjacent river_sink, and people are not authorized to walk into the sunken spot | round_start → round_end |
| `P004` | forbidden_operation | When a person performs on-site loading or unloading, seal inspection, post setting, obstacle clearing, water drawing, handover, treatment, fighting, pass checking, physical counting or archiving | The relevant operator is not at the actual operation point before the trigger; moving in the same Step cannot supply the qualification. Opening or sealing at the grain yard, sealing at the Seal Inspection Shed, loading, unloading and counting at the actual stack and camp granary, setting the corresponding posts, drawing water at the mountain stream, bandaging at the medical point or intake at the camp medical station, fighting at the Side Camp or breach ground, pass checking at the outpost, and archiving at the cabinet all require presence. Clearing the landslide is done at the adjacent slide_work, and clearing the south-bank passage at the adjacent ford_south, and entering the closed obstacle cell is allowed to be skipped; the south-bank escorts may fight and repel the ambushers at the adjacent ambush_bluff from fight_line, without being forced into the cliff position, and the medic must reach fight_line before taking the wounded. The heavy wagons falling into the sunken spot, the corresponding wagon-grain loss and the accident debris blocking the road are limited natural accidents and need no fabricated on-site operator, but their objects and positions are still bound by the accident conditions; summary registration of independently known facts and issuance of military orders may occur at the register-carrier's current position and do not replace on-site operations | round_start → round_end |

## Event Timing Diagram

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>Dispatch clerk receives the original urgent dispatch"]
  N_E002_1["E002.1<br/>Dispatch clerk registers the urgent dispatch"]
  N_E003_1["E003.1<br/>Commander makes the route-change decision"]
  N_E004_1["E004.1<br/>Record the ridge route-change order"]
  N_E005_1["E005.1<br/>Empty convoy reaches the grain yard"]
  N_E006_1["E006.1<br/>Depot clerk opens the depot"]
  N_E007_1["E007.1<br/>Depot clerk begins loading"]
  N_E007_2["E007.2<br/>Depot clerk confirms all three batches loaded"]
  N_E008_1["E008.1<br/>Three escort teams finish forming"]
  N_E009_1["E009.1<br/>Register the escort team roster"]
  N_E010_1["E010.1<br/>Main batch loaded onto the 24 wagons"]
  N_E011_1["E011.1<br/>Rear batch loaded onto the 4 wagons"]
  N_E012_1["E012.1<br/>Heavy-wagon grain loaded onto the two heavy wagons"]
  N_E013_1["E013.1<br/>Register the wagon-by-wagon loading list"]
  N_E014_1["E014.1<br/>Convoy reaches the Seal Inspection Shed"]
  N_E015_1["E015.1<br/>Seal Inspector begins checking the grain wagons"]
  N_E015_2["E015.2<br/>Seal Inspector finishes checking and applies seals"]
  N_E016_1["E016.1<br/>Register the seal inspection result"]
  N_E017_1["E017.1<br/>Advance scout sets out"]
  N_E017_2["E017.2<br/>Advance scout finishes moving forward"]
  N_E018_1["E018.1<br/>Advance scout reaches the ridge mouth"]
  N_E019_1["E019.1<br/>Register the advance scout's arrival"]
  N_E020_1["E020.1<br/>Relay Post reaches the ridge mouth"]
  N_E021_1["E021.1<br/>Relay Post sets up its post"]
  N_E022_1["E022.1<br/>Register the Relay Post's arrival"]
  N_E023_1["E023.1<br/>Depot clerk seals the 100 dan left in storage"]
  N_E024_1["E024.1<br/>Register the surplus grain sealing"]
  N_E025_1["E025.1<br/>Fodder Team begins preparing fodder"]
  N_E025_2["E025.2<br/>Fodder preparation complete"]
  N_E026_1["E026.1<br/>Fodder Team withdraws 60 dan of fodder from the stable"]
  N_E026_2["E026.2<br/>This 60 dan is loaded into the fodder pack"]
  N_E027_1["E027.1<br/>Fodder Team carries the pack to the Fodder Barn"]
  N_E028_1["E028.1<br/>Fodder is unloaded from the fodder pack"]
  N_E028_2["E028.2<br/>60 dan of fodder enters the barn"]
  N_E029_1["E029.1<br/>Register the fodder preparation complete"]
  N_E030_1["E030.1<br/>Medic picks up the medic tent kit"]
  N_E031_1["E031.1<br/>Medic brings the medic tent to the Seal Inspection Shed"]
  N_E032_1["E032.1<br/>Medic joins the main body"]
  N_E033_1["E033.1<br/>Register the medic as joined to the convoy"]
  N_E034_1["E034.1<br/>Escort teams reach the Seal Inspection Shed"]
  N_E035_1["E035.1<br/>Escort teams join the main body"]
  N_E036_1["E036.1<br/>Army Scribe reaches the Seal Inspection Shed"]
  N_E037_1["E037.1<br/>Scribe joins the main body"]
  N_E038_1["E038.1<br/>Commander signs the departure order"]
  N_E039_1["E039.1<br/>Main body begins marching"]
  N_E039_2["E039.2<br/>Main body halts at the ridge mouth"]
  N_E040_1["E040.1<br/>Main body passes the Depot Gate"]
  N_E041_1["E041.1<br/>Main body reaches the ridge mouth"]
  N_E042_1["E042.1<br/>Scribe records the first leg of the march"]
  N_E043_1["E043.1<br/>Official-road decoy reaches the official road"]
  N_E044_1["E044.1<br/>Decoy begins the official-road feint"]
  N_E045_1["E045.1<br/>Register the official-road feint"]
  N_E001_1 --> N_E002_1
  N_E002_1 --> N_E003_1
  N_E002_1 --> N_E025_1
  N_E003_1 --> N_E004_1
  N_E004_1 --> N_E005_1
  N_E004_1 --> N_E008_1
  N_E004_1 --> N_E017_1
  N_E005_1 --> N_E006_1
  N_E006_1 --> N_E007_1
  N_E007_1 --> N_E007_2
  N_E007_1 --> N_E010_1
  N_E007_1 --> N_E011_1
  N_E007_1 --> N_E012_1
  N_E007_2 --> N_E013_1
  N_E007_2 --> N_E023_1
  N_E008_1 --> N_E009_1
  N_E008_1 --> N_E030_1
  N_E008_1 --> N_E034_1
  N_E009_1 --> N_E038_1
  N_E010_1 --> N_E007_2
  N_E011_1 --> N_E007_2
  N_E012_1 --> N_E007_2
  N_E013_1 --> N_E014_1
  N_E014_1 --> N_E015_1
  N_E014_1 --> N_E031_1
  N_E014_1 --> N_E034_1
  N_E014_1 --> N_E036_1
  N_E015_1 --> N_E015_2
  N_E015_2 --> N_E016_1
  N_E016_1 --> N_E038_1
  N_E017_1 --> N_E017_2
  N_E017_1 --> N_E018_1
  N_E017_1 --> N_E020_1
  N_E017_2 --> N_E019_1
  N_E018_1 --> N_E017_2
  N_E020_1 --> N_E021_1
  N_E021_1 --> N_E022_1
  N_E022_1 --> N_E041_1
  N_E023_1 --> N_E024_1
  N_E025_1 --> N_E025_2
  N_E025_1 --> N_E026_1
  N_E025_2 --> N_E029_1
  N_E026_1 --> N_E026_2
  N_E026_2 --> N_E027_1
  N_E027_1 --> N_E028_1
  N_E028_1 --> N_E028_2
  N_E028_2 --> N_E025_2
  N_E030_1 --> N_E031_1
  N_E031_1 --> N_E032_1
  N_E032_1 --> N_E033_1
  N_E033_1 --> N_E038_1
  N_E034_1 --> N_E035_1
  N_E035_1 --> N_E038_1
  N_E036_1 --> N_E037_1
  N_E037_1 --> N_E038_1
  N_E038_1 --> N_E039_1
  N_E038_1 --> N_E043_1
  N_E039_1 --> N_E039_2
  N_E039_1 --> N_E040_1
  N_E039_2 --> N_E042_1
  N_E040_1 --> N_E041_1
  N_E041_1 --> N_E039_2
  N_E043_1 --> N_E044_1
  N_E044_1 --> N_E045_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC001 | starts_together | E007.1 | E007.1 | E008.1 | E008.1 |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Actual Type/Item to recognize | asset_path |
| --- | --- | --- | --- |
| `A005` | person | Personnel and fixed-member teams | Assets/objects/Li/guard.json |
| `A006` | convoy | Transport organization and independent wagon groups | Assets/objects/Li/handcart.json |
| `A007` | grain | Independent grain batch | Assets/objects/Li/supply_sack.json |
| `A008` | store | Real supply container or stock | Assets/objects/Li/crate.json |
| `A009` | record | Document or archive cabinet with a real holder | Assets/objects/Li/document.json |
| `A010` | fixture | Fixed facilities and portable medic tent kits | Assets/objects/Li/marker.json |
| `A011` | raft | Actual ferry raft group | Assets/objects/Li/cargo_boat.json |
| `A012` | messenger | Urgent messenger | Assets/objects/Li/traveler.json |
| `A013` | dispatcher | Dispatch Clerk | Assets/objects/Li/investigator.json |
| `A016` | commander | Commander | Assets/objects/Li/guard.json |
| `A018` | grain_convoy | Main transport organization | Assets/objects/Li/marker.json |
| `A019` | main_wagons | Main Section, 24 Wagons | Assets/objects/Li/handcart.json |
| `A020` | reserve_wagons | Rear Section, 4 Wagons | Assets/objects/Li/handcart.json |
| `A021` | heavy_wagons | Two Heavy Wagons | Assets/objects/Li/handcart.json |
| `A022` | depot_clerk | Depot Clerk | Assets/objects/Li/artisan.json |
| `A023` | depot_store | Departure Depot Holding 100 dan | Assets/objects/Li/crate.json |
| `A024` | escort_teams | Three Escort Teams | Assets/objects/Li/guard.json |
| `A026` | army_grain | Main Grain Batch, 220 dan | Assets/objects/Li/supply_sack.json |
| `A027` | reserve_grain | Rear Grain Batch, 40 dan | Assets/objects/Li/supply_sack.json |
| `A028` | heavy_grain | Heavy-Wagon Grain Batch, 40 dan | Assets/objects/Li/supply_sack.json |
| `A030` | seal_clerk | Seal Inspector | Assets/objects/Li/investigator.json |
| `A032` | scout_post | Advance Scout Post | Assets/objects/Li/guard.json |
| `A034` | relay_post | Ridge-Mouth Relay Post | Assets/objects/Li/guard.json |
| `A037` | fodder_team | Fodder Team | Assets/objects/Li/artisan.json |
| `A038` | fodder_source | Fodder Source in the Stable | Assets/objects/Li/supply_sack.json |
| `A039` | fodder_pack | Fodder Team's Fodder Pack | Assets/objects/Li/supply_sack.json |
| `A040` | fodder_stock | Fodder Barn Stock | Assets/objects/Li/supply_sack.json |
| `A042` | medic | Convoy Medic | Assets/objects/Li/medic.json |
| `A043` | medic_tent_kit | Portable Medic Tent Kit | Assets/objects/Li/tent.json |
| `A045` | scribe | Army Scribe | Assets/objects/Li/investigator.json |
| `A048` | decoy_team | Official-Road Decoy Team | Assets/objects/Li/guard.json |
| `A014` | urgent_dispatch | Urgent Dispatch | Assets/objects/Li/document.json |
| `A015` | urgent_book | Urgent Dispatch Register | Assets/objects/Li/document.json |
| `A017` | plan_book | Ridge Route-Change Order | Assets/objects/Li/document.json |
| `A025` | team_roster | Escort Team Roster | Assets/objects/Li/document.json |
| `A029` | loading_book | Wagon-by-Wagon Loading Register | Assets/objects/Li/document.json |
| `A031` | seal_book | Seal Inspection Register | Assets/objects/Li/document.json |
| `A033` | scout_book | Advance Arrival Register | Assets/objects/Li/document.json |
| `A035` | relay_book | Relay Post Register | Assets/objects/Li/document.json |
| `A036` | depot_seal | Surplus Grain Sealing Slip | Assets/objects/Li/document.json |
| `A041` | fodder_book | Fodder Register | Assets/objects/Li/document.json |
| `A044` | medic_book | Medical Transfer Register | Assets/objects/Li/document.json |
| `A046` | march_book | March Register | Assets/objects/Li/document.json |
| `A047` | depart_order | Departure Order | Assets/objects/Li/document.json |
| `A049` | feint_book | Official-Road Feint Register | Assets/objects/Li/document.json |
