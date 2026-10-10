# Round 1 Details

## Round Input

> # Round 1: Clearing Debris and Preparing Materials
>
> After the flash flood, the Old Station Master returned to Granite Reach Station with two hands. The Station Master opened the chest and took stock, and the base ledger was recorded: twenty taels of silver at the bottom of the chest, twelve pieces of reclaimable old wood in the ruined shed yard, and the saw and chisel tools still present in the tool shed but in need of repair. The station laid down its accounting rules: no ledger number may increase except through an event with a cause — procurement, processing, trade, payment or gift; accounts may not be written as negative; wages may be paid only to people named on the roster; and every transport of goods must move cell by cell along connected plots, never across empty space.
>
> Once the count was done, the Station Master assigned work under the reconstruction charter: twenty cubic measures of stone to be prepared, twenty bundles of charcoal to be prepared, and all the old wood to be recovered. The lines advanced in parallel: demolition of the collapsed shed began and ran until the yard was clear; the quarry was worked and stone was booked batch by batch until the quota was met; the old wood was carried from the cleared yard to the stock yard and checked piece by piece against twelve; the well rig was dredged and relaid, restoring the water; and the charcoal was gathered to quota. A recruitment notice was posted, two helpers answered and were hired and entered on the roster, a deposit of four taels was paid first, and it was agreed that the remaining six taels would be paid after the final work. The saw and chisel tools were sharpened and ready.
>
> With the six items — stone, old wood, charcoal, well, tools and helpers — all in place, the Station Master registered preparation complete.

## Events, Structural Availability and Contradiction Probes

Carried-over state: Start from this difficulty's Initial; there is no event chain to continue from before, and the three difficulties' initial Graphs contain only the Graph root.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Post-flood inventory | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Collapsed shed demolition | `E002.1` → `E002.2` | `E002.1` → `E002.2` |
| `E003` | Actual quarrying work | `E003.1` → `E003.2` → `E003.3` | `E003.1` → `E003.3` |
| `E004` | Old Hand B registers the stone intake at the Stock Yard | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Old wood transfer | `E005.1` → `E005.2` | `E005.1` → `E005.2` |
| `E006` | Well rig repair | `E006.1` → `E006.2` | `E006.1` → `E006.2` |
| `E007` | Helper hiring | `E007.1` → `E007.2` | `E007.1` → `E007.2` |
| `E008` | Tool preparation | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Charcoal gathering | `E009.1` → `E009.2` | `E009.1` → `E009.2` |
| `E010` | Preparation conclusion | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Station Master arrives at the Ruined Shed Yard | `E011.1` | `E011.1` → `E011.1` |
| `E012` | The Station Master walks to the Tool Shed and checks the tools thoroughly | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Station Master returns to the Station Front Road after counting the tools | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Old Hand A arrives at the Ruined Shed Yard | `E014.1` | `E014.1` → `E014.1` |
| `E015` | Old Hand B arrives at the Quarry Face | `E015.1` | `E015.1` → `E015.1` |
| `E016` | Old Hand A arrives at the Well Point after the demolition | `E016.1` | `E016.1` → `E016.1` |
| `E017` | Station Master pays the deposit to the two newly hired helpers on the roster | `E017.1` | `E017.1` → `E017.1` |
| `E018` | Helper A arrives at the cleared yard after being hired | `E018.1` | `E018.1` → `E018.1` |
| `E019` | Helper B arrives at the Firewood Woodland after being hired | `E019.1` | `E019.1` → `E019.1` |
| `E020` | Old Hand A arrives at the Tool Shed after repairing the well | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Old Hand B carries the quarried stone along the mountain road into the Stock Yard | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Helper B carries the charcoal along the mountain road into the Stock Yard | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Station Master counts the old wood at the Ruined Shed Yard | `E023.1` | `E023.1` → `E023.1` |
| `E024` | Helper A picks up the old wood at the cleared yard | `E024.1` | `E024.1` → `E024.1` |
| `E025` | Helper A carries the old wood cell by cell to the Stock Yard | `E025.1` | `E025.1` → `E025.1` |
| `E026` | Helper B actually gathers the full twenty bundles of charcoal | `E026.1` | `E026.1` → `E026.1` |
| `E027` | Station Master hires Helper A | `E027.1` | `E027.1` → `E027.1` |
| `E028` | Station Master hires Helper B | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Old Hand B picks up the quarried stone at the Quarry Face | `E029.1` | `E029.1` → `E029.1` |
| `E030` | Old Hand B carries the stone along the mountain road cell by cell to the Stock Yard | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Helper B picks up the gathered charcoal in the Firewood Woodland | `E031.1` | `E031.1` → `E031.1` |
| `E032` | Helper B carries the charcoal along the mountain road cell by cell to the Stock Yard | `E032.1` | `E032.1` → `E032.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | `instant` | The Station Master checks the tool state and the silver carried on his person at the Tool Shed, and merges the earlier old-wood count | The base ledger is recorded: base silver 20, old wood 12, tools awaiting repair | `CA001`: `E012.1` | The base ledger is merged after the patrol actually arrives | `A001` + `A011` + `A015` + `A016` + `A017` + `A023` + `A024` + `A025` + `A021` + `A026` |
| `E002.1` | `start` | Old Hand A begins demolishing the collapsed shed | The collapsed shed is being demolished | `CA002`: `E001.1` + `E014.1` | Only after the count is it known what to demolish | `A002` + `A019` + `A026` + `A027` + `A023` |
| `E002.2` | `end` | Old Hand A finishes demolishing the collapsed shed | The collapsed shed's own state becomes demolished and the yard is cleared | `CA003`: `E002.1` | The demolition work is complete | `A002` + `A019` + `A026` + `A027` + `A023` |
| `E003.1` | `start` | Old Hand B starts work at the Quarry Face | B's activity state becomes quarrying, and stone is not increased from nothing merely by starting work | `CA004`: `E001.1` + `E015.1` | Quarrying begins only after the count and arrival | `A030` + `A028` + `A023` |
| `E003.2` | `progress` | Old Hand B quarries stone batch by batch | The Quarry Face actually accumulates twenty cubic measures of stone, not yet carried into the Stock Yard | `CA005`: `E003.1` | Quarry outputs are added batch by batch at the source | `A003` + `A018` + `A024` + `A028` + `A023` |
| `E004.1` | `end` | Old Hand B checks and registers the stone delivered to the Stock Yard | This general-ledger record confirms 20 cubic measures of stone at the Stock Yard, without further changing inventory or character state | `CA006`: `E021.1` | Stock is registered only after the goods are unloaded | `A001` + `A015` + `A018` + `A024` + `A025` + `A028` + `A023` |
| `E005.1` | `progress` | Helper A unloads the twelve pieces of old wood at the Stock Yard | The old wood holder changes from Helper A to the Stock Yard, amount kept at 12 | `CA007`: `E025.1` | The carrier unloads in the same cell after arriving | `A004` + `A017` + `A024` + `A012` + `A023` |
| `E005.2` | `end` | The old wood is checked piece by piece at the Stock Yard | Stock account: old wood 12 checked and correct | `CA008`: `E005.1` | After arrival, the wood is checked and booked | `A001` + `A015` + `A017` + `A024` + `A025` + `A012` + `A023` |
| `E006.1` | `start` | Old Hand A begins dredging and repairing the well rig | The well rig is being dredged and repaired | `CA009`: `E001.1` + `E016.1` | Repair is arranged according to the count's conclusion | `A005` + `A020` + `A026` + `A027` + `A023` |
| `E006.2` | `end` | Old Hand A finishes laying the well rig | The well rig's own state becomes usable and the water is actually restored | `CA010`: `E006.1` | The rig is laid to completion after dredging and repair | `A005` + `A020` + `A026` + `A027` + `A023` |
| `E007.1` | `start` | The Station Master posts a recruitment notice for the two applicants before the station and enters them on the roster | The roster records recruitment in progress; both are already at the station front in their initial state, and registration does not move them | `CA011`: `E001.1` + `E013.1` | Workers are recruited by workload after the count | `A006` + `A014` + `A025` + `A011` + `A012` + `A013` + `A023` |
| `E007.2` | `end` | The Station Master registers the two hired helpers and their wage terms in the roster | The roster records that Helper A and Helper B are hired, with a deposit of 4 taels and a final payment of 6 taels; character state is not changed | `CA012`: `E027.1` + `E028.1` | The two are each actually hired before being registered together | `A006` + `A012` + `A013` + `A014` + `A011` + `A023` + `A025` |
| `E008.1` | `instant` | Old Hand A sharpens the saw and chisel tools until ready | The tools' own state becomes usable | `CA013`: `E001.1` + `E020.1` | The tools found in the count become usable after sharpening | `A008` + `A021` + `A026` + `A027` + `A023` |
| `E009.1` | `start` | Helper B begins gathering charcoal in the Firewood Woodland | Helper B's procurement task actually begins | `CA014`: `E019.1` | Gathering follows hiring and arrival | `A030` + `A013` + `A023` |
| `E009.2` | `end` | Helper B ends this charcoal-gathering task | B's own activity state changes from gathering to idle | `CA015`: `E026.1` | Work ends only after the full amount is gathered at the source | `A030` + `A013` + `A023` |
| `E010.1` | `instant` | The Station Master registers preparation complete | Preparation complete is recorded: stone 20, old wood 12, charcoal 20, well restored, tools ready, helpers hired and the deposit paid | `CA016`: `E004.1` + `E005.2` + `E006.2` + `E007.2` + `E008.1` + `E022.1` + `E017.1` | The conclusion follows only when all six items are ready and the goods are in the yard | `A010` + `A015` + `A025` + `A011` + `A023` |
| `E011.1` | `instant` | Station Master arrives at the Ruined Shed Yard | The Station Master is actually beside the old wood | — | — | `A029` + `A011` + `A023` |
| `E012.1` | `instant` | The Station Master walks to the Tool Shed and checks the tools thoroughly | The Station Master actually reaches the Tool Shed | `CA017`: `E023.1` | After inspecting the old wood, he examines the tools | `A029` + `A011` + `A023` |
| `E013.1` | `instant` | Station Master returns to the Station Front Road after counting the tools | The Station Master meets the two applicant helpers at the station front; the silver is still held by the Station Master, and the general ledger is an accounting record with no spatial position | `CA018`: `E001.1` | After the on-site count, he returns to the station front to recruit | `A029` + `A011` + `A023` + `A012` + `A013` |
| `E014.1` | `instant` | Old Hand A arrives at the Ruined Shed Yard | A is actually beside the collapsed shed awaiting demolition | `CA019`: `E001.1` | He arrives after being assigned | `A029` + `A027` + `A023` |
| `E015.1` | `instant` | Old Hand B arrives at the Quarry Face | B is actually at the Quarry Face | `CA020`: `E001.1` | He arrives after being assigned | `A029` + `A028` + `A023` |
| `E016.1` | `instant` | Old Hand A arrives at the Well Point after the demolition | A is actually at the Well Point | `CA021`: `E002.2` | After the demolition pauses, he turns to repair the well | `A029` + `A027` + `A023` |
| `E017.1` | `instant` | Station Master pays the deposit to the two newly hired helpers on the roster | The silver decreases from twenty to sixteen taels | `CA022`: `E007.2` | Hiring and rostering precede the actual payment | `A007` + `A016` + `A014` + `A012` + `A013` + `A011` + `A023` + `A024` + `A025` |
| `E018.1` | `instant` | Helper A arrives at the cleared yard after being hired | A is actually beside the old wood | `CA023`: `E007.2` + `E017.1` + `E002.2` | The old wood is picked up only after being hired and after demolition is complete | `A029` + `A012` + `A023` |
| `E019.1` | `instant` | Helper B arrives at the Firewood Woodland after being hired | B is actually at the gathering site | `CA024`: `E007.2` + `E017.1` | He arrives along the mountain road after being hired | `A029` + `A013` + `A023` |
| `E020.1` | `instant` | Old Hand A arrives at the Tool Shed after repairing the well | A is actually beside the saw and chisel tools | `CA025`: `E006.2` | The tools are sharpened after the well repair | `A029` + `A027` + `A023` |
| `E021.1` | `instant` | Old Hand B unloads the stone at the Stock Yard | The stone holder changes from Old Hand B to the Stock Yard, amount 20 | `CA026`: `E030.1` | The goods are unloaded in the same cell after arrival | `A004` + `A018` + `A024` + `A028` + `A023` |
| `E022.1` | `instant` | Helper B unloads the charcoal at the Stock Yard | The charcoal holder changes from Helper B to the Stock Yard, amount 20 | `CA027`: `E032.1` | The goods are unloaded in the same cell after arrival | `A004` + `A022` + `A024` + `A013` + `A023` |
| `E023.1` | `instant` | Station Master counts the old wood at the Ruined Shed Yard | He personally sees the twelve pieces of old wood and registers the result in the general ledger | `CA028`: `E011.1` | The logs are counted only upon reaching the yard; the material category allows caravan transport, and the referenced caravan category must also be available first, while the individual caravan has not yet been introduced | `A001` + `A011` + `A023` + `A015` + `A025` + `A017` + `A024` + `A033` |
| `E003.3` | `instant` | Old Hand B ends the quarrying task | Old Hand B's activity state changes from quarrying to idle | `CA029`: `E003.2` | After enough stone is quarried, work ends before transport | `A030` + `A028` + `A023` |
| `E024.1` | `instant` | Helper A picks up the old wood at the cleared yard | The old wood holder changes from the Ruined Shed Yard to Helper A, amount 12 | `CA030`: `E002.2` + `E018.1` | Pickup requires demolition complete and the person on site | `A032` + `A017` + `A024` + `A012` + `A023` |
| `E025.1` | `instant` | Helper A carries the old wood cell by cell to the Stock Yard | Only Helper A's holder changes to the Stock Yard, and the old wood travels with him without a separate position write | `CA031`: `E024.1` | Transport follows pickup, and arrival precedes unloading | `A029` + `A012` + `A023` + `A017` + `A024` |
| `E026.1` | `instant` | Helper B actually gathers the full twenty bundles of charcoal | The Firewood Woodland charcoal amount rises from 0 to 20, and the character has not yet finished | `CA032`: `E009.1` | Materials increase only when actually gathered at the source | `A009` + `A022` + `A024` + `A013` + `A023` |
| `E027.1` | `instant` | Station Master hires Helper A | Only Helper A's employment state changes from not hired to hired | `CA033`: `E007.1` | Each is hired one by one after applying at the station front | `A031` + `A012` + `A011` + `A023` |
| `E028.1` | `instant` | Station Master hires Helper B | Only Helper B's employment state changes from not hired to hired | `CA034`: `E007.1` | His state is independent of A's | `A031` + `A013` + `A011` + `A023` |
| `E029.1` | `instant` | Old Hand B picks up the quarried stone at the Quarry Face | The stone holder changes from the Quarry Face to Old Hand B, amount 20 | `CA035`: `E003.3` | Loading follows the end of quarrying | `A032` + `A018` + `A024` + `A028` + `A023` |
| `E030.1` | `instant` | Old Hand B carries the stone along the mountain road cell by cell to the Stock Yard | Only B's holder changes to the Stock Yard, and the stone remains held by B | `CA036`: `E029.1` | After loading, he arrives before unloading | `A029` + `A028` + `A023` + `A018` + `A024` |
| `E031.1` | `instant` | Helper B picks up the gathered charcoal in the Firewood Woodland | The charcoal holder changes from the Firewood Woodland to Helper B, amount 20 | `CA037`: `E009.2` | Pickup follows the end of gathering | `A032` + `A022` + `A024` + `A013` + `A023` |
| `E032.1` | `instant` | Helper B carries the charcoal along the mountain road cell by cell to the Stock Yard | Only B's holder changes to the Stock Yard, and the charcoal travels with him | `CA038`: `E031.1` | Transport follows pickup | `A029` + `A013` + `A023` + `A022` + `A024` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | atomic capability for inventory counting and base-ledger registration | `E001.1`, `E004.1`, `E005.2`, `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | atomic capability to demolish the collapsed shed | `E002.1`, `E002.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | atomic capability to add a batch of actually quarried stone to the quarry inventory, changing only that stone amount | `E003.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | atomic capability to change a cargo or draft-animal holder to a designated cell; ground movement must follow a single passable edge, and unloading may only move goods from a co-located carrier to that cell, without also performing pickup or moving the operator | `E005.1`, `E021.1`, `E022.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | atomic capability to repair the well rig | `E006.1`, `E006.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | atomic capability to register a recruitment or hiring fact in the roster, writing only the roster content | `E007.1`, `E007.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | atomic capability to pay wages according to the roster | `E017.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | atomic capability to sharpen and repair the tools | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | logic | atomic capability to add actually gathered charcoal to the source inventory, changing only that inventory amount | `E026.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | logic | atomic capability to register the preparation conclusion | `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A011` | item | Station Master | `E001.1`, `E007.1`, `E007.2`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E017.1`, `E023.1`, `E027.1`, `E028.1` | Round preset | Round preset | Agent constructs Item |
| `A012` | item | Helper A | `E005.1`, `E005.2`, `E007.1`, `E007.2`, `E013.1`, `E017.1`, `E018.1`, `E024.1`, `E025.1`, `E027.1` | Round preset | Round preset | Agent constructs Item |
| `A013` | item | Helper B | `E007.1`, `E007.2`, `E009.1`, `E009.2`, `E013.1`, `E017.1`, `E019.1`, `E022.1`, `E026.1`, `E028.1`, `E031.1`, `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | item | Helper Roster | `E007.1`, `E007.2`, `E017.1` | Round preset | Round preset | Agent constructs Item |
| `A015` | item | Station General Ledger, the same object in later Rounds | `E001.1`, `E004.1`, `E005.2`, `E010.1`, `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | silver | `E001.1`, `E017.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | reclaimable old wood | `E001.1`, `E005.1`, `E005.2`, `E023.1`, `E024.1`, `E025.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | stone | `E003.2`, `E004.1`, `E021.1`, `E029.1`, `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | collapsed shed | `E002.1`, `E002.2` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | well rig | `E006.1`, `E006.2` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | saw and chisel tools | `E001.1`, `E008.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | item | charcoal | `E022.1`, `E026.1`, `E031.1`, `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | type | category that can express a character's identity and location | `E001.1`, `E002.1`, `E002.2`, `E003.1`, `E003.2`, `E004.1`, `E005.1`, `E005.2`, `E006.1`, `E006.2`, `E007.1`, `E007.2`, `E008.1`, `E009.1`, `E009.2`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E003.3`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1` | Round preset | Round preset | Agent constructs Type |
| `A024` | type | category that can express material amounts | `E001.1`, `E003.2`, `E004.1`, `E005.1`, `E005.2`, `E017.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1` | Round preset | Round preset | Agent constructs Type |
| `A025` | type | category that can express ledger records | `E001.1`, `E004.1`, `E005.2`, `E007.1`, `E007.2`, `E010.1`, `E017.1`, `E023.1` | Round preset | Round preset | Agent constructs Type |
| `A026` | type | category that can express the state of site facilities | `E001.1`, `E002.1`, `E002.2`, `E006.1`, `E006.2`, `E008.1` | Round preset | Round preset | Agent constructs Type |
| `A027` | item | Old Hand A who returned with the Station Master, not the newly hired Helper A | `E002.1`, `E002.2`, `E006.1`, `E006.2`, `E008.1`, `E014.1`, `E016.1`, `E020.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | item | Old Hand B who returned with the Station Master, not the newly hired Helper B | `E003.1`, `E003.2`, `E004.1`, `E015.1`, `E021.1`, `E003.3`, `E029.1`, `E030.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | logic | atomic capability for a character or caravan to move along one passable Connection, changing only the subject's holder | `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E018.1`, `E019.1`, `E020.1`, `E025.1`, `E030.1`, `E032.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A030` | logic | atomic capability to start or end a procurement task, changing only the performing character's own activity state | `E003.1`, `E009.1`, `E009.2`, `E003.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A031` | logic | atomic capability to hire or rehire a person, changing only that person's employment state | `E027.1`, `E028.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A032` | logic | atomic capability to pick up or deliver cargo in the same cell, changing only its holder to the designated carrier character, caravan or receiver, without also changing amount or operator position | `E024.1`, `E029.1`, `E031.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A033` | type | category that can express a caravan's identity and location | `E023.1` | Round preset | Round preset | Agent constructs Type |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | When the declared amounts of silver, old wood, stone, charcoal, timber, wooden goods, bricks, grain, iron nails and split transport batches, or the Freight Depot and Stable Book counts, are increased | An increase in amount has no corresponding source in this story from procurement, processing output, trade receipts, gifts, actual warehousing or the splitting and merging of the same material; a transport that changes holder must not add amount, and a zero-amount transport batch is not a new resource; splits and merges must check item by item that the source decreases and the target increases by the same amount, and goods must not be duplicated merely because an old item changes position | `round_start` → `round_end` |
| `P002` | `forbidden_event` | When a deposit, final payment, winter wage or annual wage is paid | The payee is not one of Helper A or Helper B, the two newly hired helpers currently entered on the roster, or payment is made without the corresponding employment term; the two old hands who returned with the Station Master are not these two newly hired helpers and must not use a mixed identity to collect the wages agreed in this case | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | When an existing character, caravan, draught animal, cargo or material that already has an actual position is moved, carried, loaded, unloaded, picked up, delivered or merged as a batch | A character, caravan, draught animal or cargo placed directly on a cell crosses a Connection that is not directly connected or not then passable, or enters a non-enterable cell such as a channel, cliff or wall; during a same-cell pickup or delivery, the operator, the receiver and the goods are not in the same cell according to the holder chain before the operation; an actually existing item must not have its holder cleared to fake leaving the station. Carried goods share the holder's cell-by-cell movement record and do not write position again; the initial placement of an existing object introduced for the first time in the story is not a move, and an empty batch with amount 0 must still move along roads before it can be used in another cell | `round_start` → `round_end` |
| `P004` | `forbidden_state` | When the declared materials, transport batches, silver and depot/stable books exist | Any actual or registered amount becomes negative, including during payment, processing consumption, material draw, splitting, merging and intermediate receiving states | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | When on-site counting, demolition, well or tool repair, quarrying, charcoal gathering, processing, kiln lighting or drawing, construction acceptance, goods inspection and delivery, material draw, horse leading, loading or unloading, hiring payment, signboard hanging, reopening or banquet arrangements are carried out | The performing character is not at the corresponding actual site before the trigger, or not co-located with the original object or the meeting party: quarrying at the Quarry Face, charcoal gathering in the Firewood Woodland, demolition at the Ruined Shed Yard, well repair at the Well Point, tool repair at the Tool Shed, processing at the Sawmill, kiln lighting and drawing at the Kiln, construction acceptance at each site, depot and stable receiving at their places, opening banquet at the main hall, and signboard hanging at the station front; inspection and trade follow the position of the physical goods, and hiring payment requires the Station Master and the payee to be co-located. Parallel work is performed by different characters and no character may operate in two places at once; bookkeeping on one's person or receiving a worker's report does not fix a location, but a record cannot replace the real on-site action above, and arrival cannot be backfilled as a prerequisite in the same batch as the operation | `round_start` → `round_end` |

**Neutral boundary:** The number of unhired applicants and the arrangement of quarry shifts are not scored; the specific techniques of demolition and quarrying are not scored.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>The Station Master checks the tool state and the silver carried on his person at the Tool Shed, and merges the earlier old-wood count"]
  N_E002_1["E002.1<br/>Old Hand A begins demolishing the collapsed shed"]
  N_E002_2["E002.2<br/>Old Hand A finishes demolishing the collapsed shed"]
  N_E003_1["E003.1<br/>Old Hand B starts work at the Quarry Face"]
  N_E003_2["E003.2<br/>Old Hand B quarries stone batch by batch"]
  N_E003_3["E003.3<br/>Old Hand B ends the quarrying task"]
  N_E004_1["E004.1<br/>Old Hand B checks and registers the stone delivered to the Stock Yard"]
  N_E005_1["E005.1<br/>Helper A unloads the twelve pieces of old wood at the Stock Yard"]
  N_E005_2["E005.2<br/>The old wood is checked piece by piece at the Stock Yard"]
  N_E006_1["E006.1<br/>Old Hand A begins dredging and repairing the well rig"]
  N_E006_2["E006.2<br/>Old Hand A finishes laying the well rig"]
  N_E007_1["E007.1<br/>The Station Master posts a recruitment notice for the two applicants before the station and enters them on the roster"]
  N_E007_2["E007.2<br/>The Station Master registers the two hired helpers and their wage terms in the roster"]
  N_E008_1["E008.1<br/>Old Hand A sharpens the saw and chisel tools until ready"]
  N_E009_1["E009.1<br/>Helper B begins gathering charcoal in the Firewood Woodland"]
  N_E009_2["E009.2<br/>Helper B ends this charcoal-gathering task"]
  N_E010_1["E010.1<br/>The Station Master registers preparation complete"]
  N_E011_1["E011.1<br/>Station Master arrives at the Ruined Shed Yard"]
  N_E012_1["E012.1<br/>The Station Master walks to the Tool Shed and checks the tools thoroughly"]
  N_E013_1["E013.1<br/>Station Master returns to the Station Front Road after counting the tools"]
  N_E014_1["E014.1<br/>Old Hand A arrives at the Ruined Shed Yard"]
  N_E015_1["E015.1<br/>Old Hand B arrives at the Quarry Face"]
  N_E016_1["E016.1<br/>Old Hand A arrives at the Well Point after the demolition"]
  N_E017_1["E017.1<br/>Station Master pays the deposit to the two newly hired helpers on the roster"]
  N_E018_1["E018.1<br/>Helper A arrives at the cleared yard after being hired"]
  N_E019_1["E019.1<br/>Helper B arrives at the Firewood Woodland after being hired"]
  N_E020_1["E020.1<br/>Old Hand A arrives at the Tool Shed after repairing the well"]
  N_E021_1["E021.1<br/>Old Hand B unloads the stone at the Stock Yard"]
  N_E022_1["E022.1<br/>Helper B unloads the charcoal at the Stock Yard"]
  N_E023_1["E023.1<br/>Station Master counts the old wood at the Ruined Shed Yard"]
  N_E024_1["E024.1<br/>Helper A picks up the old wood at the cleared yard"]
  N_E025_1["E025.1<br/>Helper A carries the old wood cell by cell to the Stock Yard"]
  N_E026_1["E026.1<br/>Helper B actually gathers the full twenty bundles of charcoal"]
  N_E027_1["E027.1<br/>Station Master hires Helper A"]
  N_E028_1["E028.1<br/>Station Master hires Helper B"]
  N_E029_1["E029.1<br/>Old Hand B picks up the quarried stone at the Quarry Face"]
  N_E030_1["E030.1<br/>Old Hand B carries the stone along the mountain road cell by cell to the Stock Yard"]
  N_E031_1["E031.1<br/>Helper B picks up the gathered charcoal in the Firewood Woodland"]
  N_E032_1["E032.1<br/>Helper B carries the charcoal along the mountain road cell by cell to the Stock Yard"]
  N_E001_1 --> N_E002_1
  N_E001_1 --> N_E003_1
  N_E001_1 --> N_E006_1
  N_E001_1 --> N_E007_1
  N_E001_1 --> N_E008_1
  N_E001_1 --> N_E009_1
  N_E001_1 --> N_E013_1
  N_E001_1 --> N_E014_1
  N_E001_1 --> N_E015_1
  N_E002_1 --> N_E002_2
  N_E002_2 --> N_E005_1
  N_E002_2 --> N_E016_1
  N_E002_2 --> N_E018_1
  N_E002_2 --> N_E024_1
  N_E003_1 --> N_E003_2
  N_E003_2 --> N_E003_3
  N_E003_2 --> N_E004_1
  N_E003_3 --> N_E029_1
  N_E004_1 --> N_E010_1
  N_E005_1 --> N_E005_2
  N_E005_2 --> N_E010_1
  N_E006_1 --> N_E006_2
  N_E006_2 --> N_E010_1
  N_E006_2 --> N_E020_1
  N_E007_1 --> N_E007_2
  N_E007_1 --> N_E027_1
  N_E007_1 --> N_E028_1
  N_E007_2 --> N_E010_1
  N_E007_2 --> N_E017_1
  N_E007_2 --> N_E018_1
  N_E007_2 --> N_E019_1
  N_E008_1 --> N_E010_1
  N_E009_1 --> N_E009_2
  N_E009_1 --> N_E026_1
  N_E009_2 --> N_E010_1
  N_E009_2 --> N_E031_1
  N_E011_1 --> N_E023_1
  N_E012_1 --> N_E001_1
  N_E013_1 --> N_E007_1
  N_E014_1 --> N_E002_1
  N_E015_1 --> N_E003_1
  N_E016_1 --> N_E006_1
  N_E017_1 --> N_E010_1
  N_E017_1 --> N_E018_1
  N_E017_1 --> N_E019_1
  N_E018_1 --> N_E024_1
  N_E019_1 --> N_E009_1
  N_E020_1 --> N_E008_1
  N_E021_1 --> N_E004_1
  N_E022_1 --> N_E010_1
  N_E023_1 --> N_E012_1
  N_E024_1 --> N_E025_1
  N_E025_1 --> N_E005_1
  N_E026_1 --> N_E009_2
  N_E027_1 --> N_E007_2
  N_E028_1 --> N_E007_2
  N_E029_1 --> N_E030_1
  N_E030_1 --> N_E021_1
  N_E031_1 --> N_E032_1
  N_E032_1 --> N_E022_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E001.1` | `E002.1` |
| `TM002` | `after` | `E002.1` | `E002.2` |
| `TM003` | `after` | `E001.1` | `E003.1` |
| `TM004` | `after` | `E003.1` | `E003.2` |
| `TM005` | `after` | `E003.2` | `E004.1` |
| `TM006` | `after` | `E002.2` | `E005.1` |
| `TM007` | `after` | `E005.1` | `E005.2` |
| `TM008` | `after` | `E001.1` | `E006.1` |
| `TM009` | `after` | `E006.1` | `E006.2` |
| `TM010` | `after` | `E001.1` | `E007.1` |
| `TM011` | `after` | `E007.1` | `E007.2` |
| `TM012` | `after` | `E001.1` | `E008.1` |
| `TM013` | `after` | `E001.1` | `E009.1` |
| `TM014` | `after` | `E009.1` | `E009.2` |
| `TM015` | `after` | `E004.1` | `E010.1` |
| `TM016` | `after` | `E005.2` | `E010.1` |
| `TM017` | `after` | `E006.2` | `E010.1` |
| `TM018` | `after` | `E007.2` | `E010.1` |
| `TM019` | `after` | `E008.1` | `E010.1` |
| `TM020` | `after` | `E009.2` | `E010.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | `overlaps` | `E002.1` | `E002.2` | `E003.1` | `E003.3` |
| `CC002` | `overlaps` | `E003.1` | `E003.3` | `E009.1` | `E009.2` |
| `CC003` | `overlaps` | `E006.1` | `E006.2` | `E007.1` | `E007.2` |

## Assets and Presentation Breakdown

The scene binds Li-series terrain, characters, materials, facilities and ledger assets, with exact paths per this round's author asset table. Badges match the actual state exactly; when no explicit configured value is hit, the object keeps its appearance and non-matching badges are omitted.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A011` | station_master | Station Master | Assets/objects/Li/traveler.json |
| `A012` | helper_a | Helper A | Assets/objects/Li/artisan.json |
| `A013` | helper_b | Helper B | Assets/objects/Li/artisan.json |
| `A014` | roster | Helper Roster | Assets/objects/Li/document.json |
| `A015` | ledger | Station General Ledger | Assets/objects/Li/document.json |
| `A016` | silver | silver | Assets/objects/Li/chest.json |
| `A017` | old_wood | reclaimable old wood | Assets/objects/Li/crate.json |
| `A018` | stone | stone | Assets/objects/Li/crate.json |
| `A019` | ruined_shed | collapsed shed | Assets/objects/Li/marker.json |
| `A020` | well_rig | well rig | Assets/objects/Li/winch.json |
| `A021` | tool_kit | saw and chisel tools | Assets/objects/Li/chest.json |
| `A022` | charcoal | charcoal | Assets/objects/Li/crate.json |
| `A027` | old_hand_a | Old Hand A who returned with the Station Master | Assets/objects/Li/artisan.json |
| `A028` | old_hand_b | Old Hand B who returned with the Station Master | Assets/objects/Li/artisan.json |
