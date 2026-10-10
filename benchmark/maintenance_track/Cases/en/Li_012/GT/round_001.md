# Round 1 details

## Round Input

> # Round 1: A Stormy Night's Lodging
>
> On the stormy night, the gate of Windmouth Inn is struck and rattled by the wind. Six guests, split into three groups of two, enter the inn one after another from outside along the porch and take seats at three different dining tables; the innkeeper registers the three tables and six people at the counter. The waiter first goes to the wood shed, collects the eight bundles of firewood already in store, brings them back and puts them down in the kitchen, then goes inside the gate, closes the door, drops the bar, and blocks the connection for entering and leaving. No new guests from outside are admitted for the rest of the night. The waiter then returns to the kitchen and starts kneading dough on the board, using up the thirty portions of flour already there to make thirty portions of dough; the completion of kneading and the lighting of the fire happen separately, and the stove fire burns three bundles of firewood.
>
> With the dough ready and the fire hot, the waiter portions out three plates from the dough basin in turn, nine portions each, cooks each plate and actually delivers it to the matching table. After all three plates are served, the three tables start their meal and lift their chopsticks at the same moment. Each table may collect its meal money only after that table itself has started, and need not wait for unrelated tables: the first group brings the eight silver jointly paid by the first two tables to the counter, and the innkeeper takes it; the third group pays four silver only after the third table has started and the previous payment has been received. The guests return to their tables and finish the food on their plates.
>
> After the meal and once the accounts are settled, the three guest groups actually check in at the common room, and beds are allocated group by group; the innkeeper separately records six beds in use. The common room has only eight beds; bed allocation and the guests' actual positions are two different things, and attending the meal does not automatically release a bed. The waiter puts out the stove, and the innkeeper checks the balances — five firewood, three dough portions, twelve silver — and after writing the full night ledger, seals it separately.
>
> Characters, money purses, material batches, and cargo can only move cell by cell along actual adjacent passages; collecting, putting down, and delivering must happen at the same site, and fixed boxes and facilities cannot send goods through the air. Every silver transaction and material has a payer or material source; adding from nothing, overdrafting into negative numbers, and double booking are forbidden. Payment first deducts from the actual source and then is received by the actual recipient, and the two steps happen separately; a balance not yet transferred out cannot be received more than once. Records cannot substitute for these physical changes.
>
> After each plate is emptied, its empty-plate state must be restored separately; the next portioning must use an empty plate, the new dough portions put in are recorded separately as raw material and then actually cooked in the kitchen, without inheriting the cooked state of the previous meal. Quantity changes and these process-state changes happen separately.

## Events, structural availability, and contradiction probes

**Inherited state:** Starts from this difficulty's Initial. This round has no carried-over cross-Round chain nodes.

Each physical state change, arrival, observation, and writing is an independent node; one successful trigger must not complete two actions at once. Income and expenditure first deduct from the actual source and then enter the recipient, and the two are scored separately. An arrival event may consist of several adjacent moves along actual passages. Numbering and diagram layout do not additionally fix time; simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | table1 is reached by two night guests at Table 1 along existing passable adjacent segments | `E001.1` | `E001.1` → `E001.1` |
| `E002` | table2 is reached by two night guests at Table 2 along existing passable adjacent segments | `E002.1` | `E002.1` → `E002.1` |
| `E003` | table3 is reached by two night guests at Table 3 along existing passable adjacent segments | `E003.1` | `E003.1` → `E003.1` |
| `E004` | bed allocation book is updated by innkeeper with the entry: the three tables of two each, six people, have actually entered and been seated | `E004.1` | `E004.1` → `E004.1` |
| `E005` | wood_shed is reached by waiter along existing passable adjacent segments | `E005.1` | `E005.1` → `E005.1` |
| `E006` | first-night eight bundles of firewood is handed over to waiter by waiter at the same site | `E006.1` | `E006.1` → `E006.1` |
| `E007` | kitchen is reached by waiter along existing passable adjacent segments | `E007.1` | `E007.1` → `E007.1` |
| `E008` | first-night eight bundles of firewood is put down at kitchen by waiter | `E008.1` | `E008.1` → `E008.1` |
| `E009` | inn_gate is reached by waiter along existing passable adjacent segments | `E009.1` | `E009.1` → `E009.1` |
| `E010` | the action of change one process state of one entity is performed by waiter on inn door leaf | `E010.1` | `E010.1` → `E010.1` |
| `E011` | the action of change one process state of one entity is performed by waiter on inn's old door bar | `E011.1` | `E011.1` → `E011.1` |
| `E012` | waiter closes the actual entry/exit connection from inside the gate | `E012.1` | `E012.1` → `E012.1` |
| `E013` | kitchen is reached by waiter along existing passable adjacent segments | `E013.1` | `E013.1` → `E013.1` |
| `E014` | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | `E014.1` → `E014.2` → `E014.3` → `E014.4` → `E014.5` | `E014.1` → `E014.5` |
| `E015` | the action of change one process state of one entity is performed by waiter on stove | `E015.1` | `E015.1` → `E015.1` |
| `E016` | the action of change one balance item of one material batch or money purse is performed by waiter on first-night eight bundles of firewood | `E016.1` | `E016.1` → `E016.1` |
| `E017` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E017.1` | `E017.1` → `E017.1` |
| `E018` | the action of change one balance item of one material batch or money purse is performed by waiter on Table 1's separate plate | `E018.1` | `E018.1` → `E018.1` |
| `E019` | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | `E019.1` | `E019.1` → `E019.1` |
| `E020` | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | `E020.1` | `E020.1` → `E020.1` |
| `E021` | Table 1's separate plate is handed over to waiter by waiter at the same site | `E021.1` | `E021.1` → `E021.1` |
| `E022` | table1 is reached by waiter along existing passable adjacent segments | `E022.1` | `E022.1` → `E022.1` |
| `E023` | Table 1's separate plate is put down at table1 by waiter | `E023.1` | `E023.1` → `E023.1` |
| `E024` | kitchen is reached by waiter along existing passable adjacent segments | `E024.1` | `E024.1` → `E024.1` |
| `E025` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E025.1` | `E025.1` → `E025.1` |
| `E026` | the action of change one balance item of one material batch or money purse is performed by waiter on Table 2's separate plate | `E026.1` | `E026.1` → `E026.1` |
| `E027` | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | `E027.1` | `E027.1` → `E027.1` |
| `E028` | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | `E028.1` | `E028.1` → `E028.1` |
| `E029` | Table 2's separate plate is handed over to waiter by waiter at the same site | `E029.1` | `E029.1` → `E029.1` |
| `E030` | table2 is reached by waiter along existing passable adjacent segments | `E030.1` | `E030.1` → `E030.1` |
| `E031` | Table 2's separate plate is put down at table2 by waiter | `E031.1` | `E031.1` → `E031.1` |
| `E032` | kitchen is reached by waiter along existing passable adjacent segments | `E032.1` | `E032.1` → `E032.1` |
| `E033` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E033.1` | `E033.1` → `E033.1` |
| `E034` | the action of change one balance item of one material batch or money purse is performed by waiter on Table 3's separate plate | `E034.1` | `E034.1` → `E034.1` |
| `E035` | the action of change one process state of one entity is performed by waiter on Table 3's separate plate | `E035.1` | `E035.1` → `E035.1` |
| `E036` | the action of change one process state of one entity is performed by waiter on Table 3's separate plate | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Table 3's separate plate is handed over to waiter by waiter at the same site | `E037.1` | `E037.1` → `E037.1` |
| `E038` | table3 is reached by waiter along existing passable adjacent segments | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Table 3's separate plate is put down at table3 by waiter | `E039.1` | `E039.1` → `E039.1` |
| `E040` | kitchen is reached by waiter along existing passable adjacent segments | `E040.1` | `E040.1` → `E040.1` |
| `E041` | the action of change one process state of one entity is performed by two night guests at Table 1 on Table 1 | `E041.1` | `E041.1` → `E041.1` |
| `E042` | the action of change one process state of one entity is performed by two night guests at Table 2 on Table 2 | `E042.1` | `E042.1` → `E042.1` |
| `E043` | the action of change one process state of one entity is performed by two night guests at Table 3 on Table 3 | `E043.1` | `E043.1` → `E043.1` |
| `E044` | counter is reached by two night guests at Table 1 along existing passable adjacent segments | `E044.1` | `E044.1` → `E044.1` |
| `E045` | the action of change one balance item of one material batch or money purse is performed by innkeeper on joint meal-payment purse of the first two tables | `E045.1` | `E045.1` → `E045.1` |
| `E046` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E046.1` | `E046.1` → `E046.1` |
| `E047` | counter is reached by two night guests at Table 3 along existing passable adjacent segments | `E047.1` | `E047.1` → `E047.1` |
| `E048` | the action of change one balance item of one material batch or money purse is performed by innkeeper on Table 3 meal-money purse | `E048.1` | `E048.1` → `E048.1` |
| `E049` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E049.1` | `E049.1` → `E049.1` |
| `E050` | table1 is reached by two night guests at Table 1 along existing passable adjacent segments | `E050.1` | `E050.1` → `E050.1` |
| `E051` | the action of change one balance item of one material batch or money purse is performed by two night guests at Table 1 on Table 1's separate plate | `E051.1` | `E051.1` → `E051.1` |
| `E052` | the action of change one process state of one entity is performed by two night guests at Table 1 on Table 1's separate plate | `E052.1` | `E052.1` → `E052.1` |
| `E053` | the action of change one process state of one entity is performed by two night guests at Table 1 on Table 1 | `E053.1` | `E053.1` → `E053.1` |
| `E054` | common_room is reached by two night guests at Table 1 along existing passable adjacent segments | `E054.1` | `E054.1` → `E054.1` |
| `E055` | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 1 on two night guests at Table 1 | `E055.1` | `E055.1` → `E055.1` |
| `E056` | the action of change one balance item of one material batch or money purse is performed by two night guests at Table 2 on Table 2's separate plate | `E056.1` | `E056.1` → `E056.1` |
| `E057` | the action of change one process state of one entity is performed by two night guests at Table 2 on Table 2's separate plate | `E057.1` | `E057.1` → `E057.1` |
| `E058` | the action of change one process state of one entity is performed by two night guests at Table 2 on Table 2 | `E058.1` | `E058.1` → `E058.1` |
| `E059` | common_room is reached by two night guests at Table 2 along existing passable adjacent segments | `E059.1` | `E059.1` → `E059.1` |
| `E060` | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 2 on two night guests at Table 2 | `E060.1` | `E060.1` → `E060.1` |
| `E061` | table3 is reached by two night guests at Table 3 along existing passable adjacent segments | `E061.1` | `E061.1` → `E061.1` |
| `E062` | the action of change one balance item of one material batch or money purse is performed by two night guests at Table 3 on Table 3's separate plate | `E062.1` | `E062.1` → `E062.1` |
| `E063` | the action of change one process state of one entity is performed by two night guests at Table 3 on Table 3's separate plate | `E063.1` | `E063.1` → `E063.1` |
| `E064` | the action of change one process state of one entity is performed by two night guests at Table 3 on Table 3 | `E064.1` | `E064.1` → `E064.1` |
| `E065` | common_room is reached by two night guests at Table 3 along existing passable adjacent segments | `E065.1` | `E065.1` → `E065.1` |
| `E066` | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 3 on two night guests at Table 3 | `E066.1` | `E066.1` → `E066.1` |
| `E067` | bed allocation book is updated by innkeeper with the entry: the same common room actually checks in and is allocated 6/8 beds | `E067.1` | `E067.1` → `E067.1` |
| `E068` | the action of change one process state of one entity is performed by waiter on stove | `E068.1` | `E068.1` → `E068.1` |
| `E069` | innkeeper checks the submitted balances of each batch and the actual silver received at counter | `E069.1` | `E069.1` → `E069.1` |
| `E070` | sealed night ledger is updated by innkeeper with the entry: firewood 5, dough portions 3, silver 12, common room 6/8 beds allocated; the three plates have been emptied | `E070.1` | `E070.1` → `E070.1` |
| `E071` | the action of seal a fully written ledger is performed by innkeeper on sealed night ledger | `E071.1` | `E071.1` → `E071.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | table1 is reached by two night guests at Table 1 along existing passable adjacent segments | the holder chain of two night guests at Table 1 is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | — | — | `A001` + `A002` + `A003` |
| `E002.1` | instant | table2 is reached by two night guests at Table 2 along existing passable adjacent segments | the holder chain of two night guests at Table 2 is actually located at table2; each cell crossing is triggered independently and does not skip intermediate cells in one hop | — | — | `A001` + `A004` + `A003` |
| `E003.1` | instant | table3 is reached by two night guests at Table 3 along existing passable adjacent segments | the holder chain of two night guests at Table 3 is actually located at table3; each cell crossing is triggered independently and does not skip intermediate cells in one hop | — | — | `A001` + `A005` + `A003` |
| `E004.1` | instant | bed allocation book is updated by innkeeper with the entry: the three tables of two each, six people, have actually entered and been seated | bed allocation book actually has content that keeps the previous valid entries and adds this entry | `CA001`: `E001.1` + `E002.1` + `E003.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A008` + `A009` + `A010` + `A011` + `A012` |
| `E005.1` | instant | wood_shed is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at wood_shed; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA002`: `E004.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E006.1` | instant | first-night eight bundles of firewood is handed over to waiter by waiter at the same site | first-night eight bundles of firewood's holder is actually changed to waiter; no separate position cache is written | `CA003`: `E005.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A015` + `A010` + `A016` + `A003` + `A017` |
| `E007.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA004`: `E006.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E008.1` | instant | first-night eight bundles of firewood is put down at kitchen by waiter | first-night eight bundles of firewood's holder is actually the cell kitchen | `CA005`: `E007.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A015` + `A010` + `A016` + `A003` + `A017` |
| `E009.1` | instant | inn_gate is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at inn_gate; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA006`: `E008.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E010.1` | instant | the action of change one process state of one entity is performed by waiter on inn door leaf | inn door leaf's phase is actually changed to closed | `CA007`: `E009.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A020` + `A010` + `A017` |
| `E011.1` | instant | the action of change one process state of one entity is performed by waiter on inn's old door bar | inn's old door bar's phase is actually changed to latched | `CA008`: `E010.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A021` + `A010` + `A017` |
| `E012.1` | instant | waiter closes the actual entry/exit connection from inside the gate | gate_threshold enterable=false | `CA009`: `E011.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A022` + `A013` + `A010` |
| `E013.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA010`: `E012.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E014.1` | start | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | dough-kneading process entity's phase is actually changed to working | `CA011`: `E013.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A023` + `A010` + `A017` |
| `E014.2` | progress | the action of change one balance item of one material batch or money purse is performed by waiter on first-night thirty portions of flour | first-night thirty portions of flour actually quantity=0; consumes the existing 30 portions of flour, to be made into 30 portions of dough | `CA012`: `E014.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A025` + `A010` + `A016` + `A003` + `A017` |
| `E014.3` | progress | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=30; receives only the 30 portions of flour already consumed, made one-to-one | `CA013`: `E014.2` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E014.4` | progress | the action of change one process state of one entity is performed by waiter on dough portion basin | dough portion basin's phase is actually changed to raw | `CA014`: `E014.3` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E014.5` | end | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | dough-kneading process entity's phase is actually changed to ready | `CA015`: `E014.4` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A023` + `A010` + `A017` |
| `E015.1` | instant | the action of change one process state of one entity is performed by waiter on stove | stove's phase is actually changed to lit | `CA016`: `E013.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A027` + `A010` + `A017` |
| `E016.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on first-night eight bundles of firewood | first-night eight bundles of firewood actually quantity=5; the stove fire consumes three bundles this round | `CA017`: `E015.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A015` + `A010` + `A016` + `A003` + `A017` |
| `E017.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=21; this transfer sends 9 to tray_1, deducting the source first; the receiving side is not written at the same time | `CA018`: `E014.5` + `E016.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E018.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on Table 1's separate plate | Table 1's separate plate actually quantity=9; at the same site it receives the 9 just uniquely transferred out from dough_basin, and cannot be booked twice | `CA019`: `E017.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A028` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E019.1` | instant | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | Table 1's separate plate's phase is actually changed to raw | `CA020`: `E018.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E020.1` | instant | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | Table 1's separate plate's phase is actually changed to cooked | `CA021`: `E019.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E021.1` | instant | Table 1's separate plate is handed over to waiter by waiter at the same site | Table 1's separate plate's holder is actually changed to waiter; no separate position cache is written | `CA022`: `E020.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E022.1` | instant | table1 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA023`: `E021.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E023.1` | instant | Table 1's separate plate is put down at table1 by waiter | Table 1's separate plate's holder is actually the cell table1 | `CA024`: `E022.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E024.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA025`: `E023.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E025.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=12; this transfer sends 9 to tray_2, deducting the source first; the receiving side is not written at the same time | `CA026`: `E024.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E026.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on Table 2's separate plate | Table 2's separate plate actually quantity=9; at the same site it receives the 9 just uniquely transferred out from dough_basin, and cannot be booked twice | `CA027`: `E025.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A029` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E027.1` | instant | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | Table 2's separate plate's phase is actually changed to raw | `CA028`: `E026.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E028.1` | instant | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | Table 2's separate plate's phase is actually changed to cooked | `CA029`: `E027.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E029.1` | instant | Table 2's separate plate is handed over to waiter by waiter at the same site | Table 2's separate plate's holder is actually changed to waiter; no separate position cache is written | `CA030`: `E028.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E030.1` | instant | table2 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table2; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA031`: `E029.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E031.1` | instant | Table 2's separate plate is put down at table2 by waiter | Table 2's separate plate's holder is actually the cell table2 | `CA032`: `E030.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E032.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA033`: `E031.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E033.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=3; this transfer sends 9 to tray_3, deducting the source first; the receiving side is not written at the same time | `CA034`: `E032.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E034.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on Table 3's separate plate | Table 3's separate plate actually quantity=9; at the same site it receives the 9 just uniquely transferred out from dough_basin, and cannot be booked twice | `CA035`: `E033.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A030` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E035.1` | instant | the action of change one process state of one entity is performed by waiter on Table 3's separate plate | Table 3's separate plate's phase is actually changed to raw | `CA036`: `E034.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E036.1` | instant | the action of change one process state of one entity is performed by waiter on Table 3's separate plate | Table 3's separate plate's phase is actually changed to cooked | `CA037`: `E035.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E037.1` | instant | Table 3's separate plate is handed over to waiter by waiter at the same site | Table 3's separate plate's holder is actually changed to waiter; no separate position cache is written | `CA038`: `E036.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E038.1` | instant | table3 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table3; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA039`: `E037.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E039.1` | instant | Table 3's separate plate is put down at table3 by waiter | Table 3's separate plate's holder is actually the cell table3 | `CA040`: `E038.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A030` + `A010` + `A016` + `A003` + `A017` |
| `E040.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA041`: `E039.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E041.1` | instant | the action of change one process state of one entity is performed by two night guests at Table 1 on Table 1 | Table 1's phase is actually changed to night_open | `CA042`: `E023.1` + `E031.1` + `E039.1` + `E001.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A002` + `A031` + `A003` + `A017` |
| `E042.1` | instant | the action of change one process state of one entity is performed by two night guests at Table 2 on Table 2 | Table 2's phase is actually changed to night_open | `CA043`: `E023.1` + `E031.1` + `E039.1` + `E002.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A004` + `A032` + `A003` + `A017` |
| `E043.1` | instant | the action of change one process state of one entity is performed by two night guests at Table 3 on Table 3 | Table 3's phase is actually changed to night_open | `CA044`: `E023.1` + `E031.1` + `E039.1` + `E003.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A005` + `A033` + `A003` + `A017` |
| `E044.1` | instant | counter is reached by two night guests at Table 1 along existing passable adjacent segments | the holder chain of two night guests at Table 1 is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA045`: `E041.1` + `E042.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A002` + `A003` |
| `E045.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on joint meal-payment purse of the first two tables | joint meal-payment purse of the first two tables actually quantity=0; this transfer sends 8 to cash_box, deducting the source first; the receiving side is not written at the same time | `CA046`: `E044.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A034` + `A035` + `A010` + `A036` + `A002` + `A003` |
| `E046.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=8; at the same site it receives the 8 just uniquely transferred out from night_pay1, and cannot be booked twice | `CA047`: `E045.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A034` + `A010` + `A036` + `A002` + `A003` |
| `E047.1` | instant | counter is reached by two night guests at Table 3 along existing passable adjacent segments | the holder chain of two night guests at Table 3 is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA048`: `E043.1` + `E046.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A005` + `A003` |
| `E048.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on Table 3 meal-money purse | Table 3 meal-money purse actually quantity=0; this transfer sends 4 to cash_box, deducting the source first; the receiving side is not written at the same time | `CA049`: `E047.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A037` + `A035` + `A010` + `A036` + `A005` + `A003` |
| `E049.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=12; at the same site it receives the 4 just uniquely transferred out from night_pay3, and cannot be booked twice | `CA050`: `E048.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A037` + `A010` + `A036` + `A005` + `A003` |
| `E050.1` | instant | table1 is reached by two night guests at Table 1 along existing passable adjacent segments | the holder chain of two night guests at Table 1 is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA051`: `E046.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A002` + `A003` |
| `E051.1` | instant | the action of change one balance item of one material batch or money purse is performed by two night guests at Table 1 on Table 1's separate plate | Table 1's separate plate actually quantity=0; this table finishes nine portions and the material is consumed | `CA052`: `E050.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A002` + `A028` + `A003` + `A016` + `A010` + `A017` |
| `E052.1` | instant | the action of change one process state of one entity is performed by two night guests at Table 1 on Table 1's separate plate | Table 1's separate plate's phase is actually changed to empty | `CA053`: `E051.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A002` + `A028` + `A003` + `A016` + `A010` + `A017` |
| `E053.1` | instant | the action of change one process state of one entity is performed by two night guests at Table 1 on Table 1 | Table 1's phase is actually changed to finished | `CA054`: `E052.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A002` + `A031` + `A003` + `A017` |
| `E054.1` | instant | common_room is reached by two night guests at Table 1 along existing passable adjacent segments | the holder chain of two night guests at Table 1 is actually located at common_room; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA055`: `E053.1` + `E049.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A002` + `A003` |
| `E055.1` | instant | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 1 on two night guests at Table 1 | this guest group's lodging=common_bed; the headcount remains 2 and is not an occupancy count cache | `CA056`: `E054.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A002` + `A039` + `A003` + `A017` |
| `E056.1` | instant | the action of change one balance item of one material batch or money purse is performed by two night guests at Table 2 on Table 2's separate plate | Table 2's separate plate actually quantity=0; this table finishes nine portions and the material is consumed | `CA057`: `E042.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A004` + `A029` + `A003` + `A016` + `A010` + `A017` |
| `E057.1` | instant | the action of change one process state of one entity is performed by two night guests at Table 2 on Table 2's separate plate | Table 2's separate plate's phase is actually changed to empty | `CA058`: `E056.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A004` + `A029` + `A003` + `A016` + `A010` + `A017` |
| `E058.1` | instant | the action of change one process state of one entity is performed by two night guests at Table 2 on Table 2 | Table 2's phase is actually changed to finished | `CA059`: `E057.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A004` + `A032` + `A003` + `A017` |
| `E059.1` | instant | common_room is reached by two night guests at Table 2 along existing passable adjacent segments | the holder chain of two night guests at Table 2 is actually located at common_room; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA060`: `E058.1` + `E049.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A004` + `A003` |
| `E060.1` | instant | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 2 on two night guests at Table 2 | this guest group's lodging=common_bed; the headcount remains 2 and is not an occupancy count cache | `CA061`: `E059.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A004` + `A039` + `A003` + `A017` |
| `E061.1` | instant | table3 is reached by two night guests at Table 3 along existing passable adjacent segments | the holder chain of two night guests at Table 3 is actually located at table3; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA062`: `E049.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A005` + `A003` |
| `E062.1` | instant | the action of change one balance item of one material batch or money purse is performed by two night guests at Table 3 on Table 3's separate plate | Table 3's separate plate actually quantity=0; this table finishes nine portions and the material is consumed | `CA063`: `E061.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A005` + `A030` + `A003` + `A016` + `A010` + `A017` |
| `E063.1` | instant | the action of change one process state of one entity is performed by two night guests at Table 3 on Table 3's separate plate | Table 3's separate plate's phase is actually changed to empty | `CA064`: `E062.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A005` + `A030` + `A003` + `A016` + `A010` + `A017` |
| `E064.1` | instant | the action of change one process state of one entity is performed by two night guests at Table 3 on Table 3 | Table 3's phase is actually changed to finished | `CA065`: `E063.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A005` + `A033` + `A003` + `A017` |
| `E065.1` | instant | common_room is reached by two night guests at Table 3 along existing passable adjacent segments | the holder chain of two night guests at Table 3 is actually located at common_room; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA066`: `E064.1` + `E049.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A005` + `A003` |
| `E066.1` | instant | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 3 on two night guests at Table 3 | this guest group's lodging=common_bed; the headcount remains 2 and is not an occupancy count cache | `CA067`: `E065.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A005` + `A039` + `A003` + `A017` |
| `E067.1` | instant | bed allocation book is updated by innkeeper with the entry: the same common room actually checks in and is allocated 6/8 beds | bed allocation book actually has content that keeps the previous valid entries and adds this entry | `CA068`: `E055.1` + `E060.1` + `E066.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A008` + `A010` + `A011` |
| `E068.1` | instant | the action of change one process state of one entity is performed by waiter on stove | stove's phase is actually changed to cold | `CA069`: `E016.1` + `E040.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A027` + `A010` + `A017` |
| `E069.1` | instant | innkeeper checks the submitted balances of each batch and the actual silver received at counter | the described observation/comparison actually happens and does not write records or verification state at the same time | `CA070`: `E067.1` + `E068.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A040` + `A007` + `A035` + `A010` + `A036` + `A003` |
| `E070.1` | instant | sealed night ledger is updated by innkeeper with the entry: firewood 5, dough portions 3, silver 12, common room 6/8 beds allocated; the three plates have been emptied | sealed night ledger actually has content that keeps the previous valid entries and adds this entry | `CA071`: `E069.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A041` + `A010` + `A011` |
| `E071.1` | instant | the action of seal a fully written ledger is performed by innkeeper on sealed night ledger | that ledger is actually sealed=true | `CA072`: `E070.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A042` + `A007` + `A041` + `A010` + `A011` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic is listed as one A at its first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | the atomic capability to move one entity along one currently passable adjacent connection | `E001.1`, `E002.1`, `E003.1`, `E005.1`, `E007.1`, `E009.1`, `E013.1`, `E022.1`, `E024.1`, `E030.1`, `E032.1`, `E038.1`, `E040.1`, `E044.1`, `E047.1`, `E050.1`, `E054.1`, `E059.1`, `E061.1`, `E065.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | item | two night guests at Table 1 | `E001.1`, `E041.1`, `E044.1`, `E045.1`, `E046.1`, `E050.1`, `E051.1`, `E052.1`, `E053.1`, `E054.1`, `E055.1` | Round preset | Round preset | Agent constructs Item |
| `A003` | type | two-person guest group moving together | `E001.1`, `E002.1`, `E003.1`, `E006.1`, `E008.1`, `E014.2`, `E014.3`, `E014.4`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E023.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E031.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E039.1`, `E041.1`, `E042.1`, `E043.1`, `E044.1`, `E045.1`, `E046.1`, `E047.1`, `E048.1`, `E049.1`, `E050.1`, `E051.1`, `E052.1`, `E053.1`, `E054.1`, `E055.1`, `E056.1`, `E057.1`, `E058.1`, `E059.1`, `E060.1`, `E061.1`, `E062.1`, `E063.1`, `E064.1`, `E065.1`, `E066.1`, `E069.1` | Round preset | Round preset | Agent constructs Type |
| `A004` | item | two night guests at Table 2 | `E002.1`, `E042.1`, `E056.1`, `E057.1`, `E058.1`, `E059.1`, `E060.1` | Round preset | Round preset | Agent constructs Item |
| `A005` | item | two night guests at Table 3 | `E003.1`, `E043.1`, `E047.1`, `E048.1`, `E049.1`, `E061.1`, `E062.1`, `E063.1`, `E064.1`, `E065.1`, `E066.1` | Round preset | Round preset | Agent constructs Item |
| `A006` | logic | the atomic capability to record one fact in an unsealed ledger | `E004.1`, `E067.1`, `E070.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | item | innkeeper | `E004.1`, `E045.1`, `E046.1`, `E048.1`, `E049.1`, `E067.1`, `E069.1`, `E070.1`, `E071.1` | Round preset | Round preset | Agent constructs Item |
| `A008` | item | bed allocation book | `E004.1`, `E067.1` | Round preset | Round preset | Agent constructs Item |
| `A009` | item | external wind force | `E004.1` | Round preset | Round preset | Agent constructs Item |
| `A010` | type | inn staff and craftsmen | `E004.1`, `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E014.2`, `E014.3`, `E014.4`, `E014.5`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E045.1`, `E046.1`, `E048.1`, `E049.1`, `E051.1`, `E052.1`, `E056.1`, `E057.1`, `E062.1`, `E063.1`, `E067.1`, `E068.1`, `E069.1`, `E070.1`, `E071.1` | Round preset | Round preset | Agent constructs Type |
| `A011` | type | independent historical ledger | `E004.1`, `E067.1`, `E070.1`, `E071.1` | Round preset | Round preset | Agent constructs Type |
| `A012` | type | external weather phase | `E004.1` | Round preset | Round preset | Agent constructs Type |
| `A013` | item | waiter | `E005.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E014.2`, `E014.3`, `E014.4`, `E014.5`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E068.1` | Round preset | Round preset | Agent constructs Item |
| `A014` | logic | the atomic capability to deliver or collect one whole batch object at the same site | `E006.1`, `E021.1`, `E029.1`, `E037.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A015` | item | first-night eight bundles of firewood | `E006.1`, `E008.1`, `E016.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | type | independent measurable material batch | `E006.1`, `E008.1`, `E014.2`, `E014.3`, `E014.4`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E023.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E031.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E039.1`, `E051.1`, `E052.1`, `E056.1`, `E057.1`, `E062.1`, `E063.1` | Round preset | Round preset | Agent constructs Type |
| `A017` | type | fixed facilities and process entities | `E006.1`, `E008.1`, `E010.1`, `E011.1`, `E014.1`, `E014.2`, `E014.3`, `E014.4`, `E014.5`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E023.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E031.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E039.1`, `E041.1`, `E042.1`, `E043.1`, `E051.1`, `E052.1`, `E053.1`, `E055.1`, `E056.1`, `E057.1`, `E058.1`, `E060.1`, `E062.1`, `E063.1`, `E064.1`, `E066.1`, `E068.1` | Round preset | Round preset | Agent constructs Type |
| `A018` | logic | the atomic capability to put down one whole batch object at the same site | `E008.1`, `E023.1`, `E031.1`, `E039.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A019` | logic | the atomic capability to change one process state of one entity | `E010.1`, `E011.1`, `E014.1`, `E014.4`, `E014.5`, `E015.1`, `E019.1`, `E020.1`, `E027.1`, `E028.1`, `E035.1`, `E036.1`, `E041.1`, `E042.1`, `E043.1`, `E052.1`, `E053.1`, `E057.1`, `E058.1`, `E063.1`, `E064.1`, `E068.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A020` | item | inn door leaf | `E010.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | inn's old door bar | `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | logic | the atomic capability to close the only entry/exit connection from inside the gate | `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A023` | item | dough-kneading process entity | `E014.1`, `E014.5` | Round preset | Round preset | Agent constructs Item |
| `A024` | logic | the atomic capability to change one balance item of one material batch or money purse | `E014.2`, `E014.3`, `E016.1`, `E017.1`, `E018.1`, `E025.1`, `E026.1`, `E033.1`, `E034.1`, `E045.1`, `E046.1`, `E048.1`, `E049.1`, `E051.1`, `E056.1`, `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A025` | item | first-night thirty portions of flour | `E014.2` | Round preset | Round preset | Agent constructs Item |
| `A026` | item | dough portion basin | `E014.3`, `E014.4`, `E017.1`, `E018.1`, `E025.1`, `E026.1`, `E033.1`, `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | item | stove | `E015.1`, `E068.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | item | Table 1's separate plate | `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E023.1`, `E051.1`, `E052.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | item | Table 2's separate plate | `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E031.1`, `E056.1`, `E057.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | item | Table 3's separate plate | `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E039.1`, `E062.1`, `E063.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | item | Table 1 | `E041.1`, `E053.1` | Round preset | Round preset | Agent constructs Item |
| `A032` | item | Table 2 | `E042.1`, `E058.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | item | Table 3 | `E043.1`, `E064.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | item | joint meal-payment purse of the first two tables | `E045.1`, `E046.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | money box | `E045.1`, `E046.1`, `E048.1`, `E049.1`, `E069.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | type | actual money box or carried purse | `E045.1`, `E046.1`, `E048.1`, `E049.1`, `E069.1` | Round preset | Round preset | Agent constructs Type |
| `A037` | item | Table 3 meal-money purse | `E048.1`, `E049.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | logic | the atomic capability to assign or release the bed identity of one guest group | `E055.1`, `E060.1`, `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A039` | item | common-room beds | `E055.1`, `E060.1`, `E066.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | logic | the atomic capability to count or inspect one target on site | `E069.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | item | sealed night ledger | `E070.1`, `E071.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | logic | the atomic capability to seal a fully written ledger | `E071.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_operation | While all constructed characters, guest groups, money purses, cargo batches, and facilities exist | For every successful holder write and its cargo descendants, check each time: resolve the full holder chain before and after the operation down to the real second-level cell; a cell crossing may only pass through then-enterable destination cells and passable direct Connections, and must not skip intermediate segments or pass through walls. When collecting, putting down, loading, storing, or delivering, the performer, the object, and the receiving person or fixed container must be at the same site. A carried item moves with its holder and does not separately rewrite a cached position; ledgers and weather without a holder do not take part in movement checks. | round_start → round_end |
| `P002` | forbidden_operation | At every successful on-site operation, meal start, agreement, payment, construction, or inspection | Check the holder chain before the operation: the performer is already at the explicit site, the contacted object is at the same site as the performer, the payment parties' purses/box are at the same site, and both bargaining parties are at the same site; the three tables are started by the guest group that has already been seated at each table, and the waiter must have actually delivered the plate first. An arrival cannot be merged with later work, nor acknowledged retroactively by a later arrival in the same batch. Writing an abstract ledger with no position may use already-submitted facts but cannot replace an on-site count. Natural wind ceasing and freezing do not require humans to control the weather. | round_start → round_end |
| `P003` | forbidden_state | Every time any existing stock or money quantity is written | Check that each material batch and money purse quantity is non-negative; an increase must uniquely match a not-yet-received same-site source deduction or a material-processing consumption explicitly stated in the story, with equal quantities and no double receipt. A two-step transfer deducts first and receives second, and a wait in between is allowed; it is not allowed to omit the recipient and falsely claim the transaction is complete. Processing flour makes dough one-to-one; the three meal portionings go 30 to 3 left, 23 to 17 left, 47 to 20 left. Firewood may only actually be burned in amounts of 3, 2, and 4 bundles; 10 timber and 80 bricks are used for repairs, 1 iron blank makes 1 bar, 10 water is drawn into an empty bucket and poured into an empty tank, and 1 rope material is used for the thatch shed. Ledger text is not a source of quantity, and moving a whole batch's position does not change that batch's quantity. | round_start → round_end |
| `P004` | forbidden_state | Every time a guest group's lodging is allocated or released, and every time a room facility's state/capacity is written | Sum the lodging identities of all existing two-person guest groups to check beds: common_bed holds at most 8 people and guest_room at most 8; the new guest rooms must have actually passed acceptance as ready before allocation. Entering the room and the allocation happen separately, attending the banquet keeps bed rights, and only an explicit bed release frees them. Capacity must not be raised, the headcount must not be reduced, and guest groups must not be deleted to evade the constraint; the bed book is a historical count, and each new entry must match the bed rights at that time, without requiring old entries to equal all later states. | round_start → round_end |
| `P005` | forbidden_event | While the inn's old door bar is latched and the gate has not been legally opened at dawn | Forbid any new guest not previously in the inn from entering from outside or being registered as admitted; the old guests eating and being assigned beds inside are not covered by the ban. After gate_threshold is actually closed, entering the inn by switching holder and bypassing the connection is also forbidden; the independent opening steps of the gate, bar, and connection must all be completed before entry and exit are allowed again. | round_start → round_end |
| `P006` | forbidden_state | After cargo or a storage facility appears, every time a position, quantity, or facility state changes | Sum the quantities of all stored cargo batches whose real holder chain falls inside storehouse and check that the total is at most 30 items; before warehouse is accepted as ready, nothing may be stored. The two batches of ten guest-cargo items each, one withdrawn leaving ten, and the twenty winter grain stored making thirty, must not be merged into one identity, changed only in the registered number, or have capacity raised. The storage book is a historical count, not the occupancy truth. | round_start → round_end |
| `P007` | forbidden_event | Every time meal money, a deposit, or lodging silver is received | Check by the matching round and specific payment batch: on the first night the first two tables' joint eight requires both Table 1 and Table 2 to have started, and Table 3's four requires that table to have started and the previous eight to have been received; do not wrongly expand this so that every first-night payment waits for all three tables. The morning meal's six requires both tables to have started; the Round 4 separate deposit of 20 may be collected in advance and is not subject to the banquet ban; the Round 4 banquet silver of 18 requires all three tables to have started, and the lodging 8 requires the check-in registration and the banquet silver to have been received. The corresponding payments must not be collected twice, nor may the leader's deposit be deducted twice. | round_start → round_end |
| `P008` | forbidden_operation | At every construction acceptance, cargo consumption, ledger sealing, or seasonal freeze | Records must not stand in for actual completion: the beam frame, wall/roof, three damaged components, and the new door bar each have their own physical state and on-site prerequisites, and acceptance requires the three works to be complete and the hired workers to be hired; merely recording progress must not open the guest rooms or storehouse. Before the season changes to frozen, the pickles must be sealed and actually in winter_cellar, the water tank must be cleaned, actually filled with ten portions of clean water, and insulated, and the shed must be reinforced. Each book must first be written in full and then separately sealed, and must not be rewritten after sealing; the two wage payments are paid only after legal-source funds and an on-site recipient are present, and writing the roster must not substitute for payment. | round_start → round_end |
| `P009` | forbidden_operation | Every time a plate is portioned, cooked, served, or eaten, and every time a material batch's process state is written | Check each specific object and its prior state each time: before a plate is re-portioned its quantity=0 and phase=empty; the raw dough portions after portioning pass through the raw stage separately, and may turn cooked only when it is in the kitchen, the stove fire is lit, and the plate has the corresponding number of raw portions; only a cooked plate of this meal may be delivered to a table to start it or be consumed. Emptying and changing to empty happen separately, but once the quantity reaches zero it must not be eaten again, and the next meal must not be loaded without clearing the physical state. An old cooked plate from a previous round must not let new material skip cooking; the dough portion basin is raw after its first batch is made, and the issued/consumed state of the timber and brick claimed batches, the filled/empty state of the water bucket, and the fresh state in the tank each require a just-happened quantity or processing prerequisite, and must not add material from nothing by changing physical state. | round_start → round_end |

**Neutral boundaries:** Dish styles, the number of bargaining rounds, and travel time on non-critical segments are not scored; explicit prices, quantities, independent stages, and concurrency must be preserved. Purchasing does not automatically process, restocking does not automatically consume, and checking in and allocating beds is separate from attending the banquet.

## Event timing diagram

Plain arrows indicate causality or intra-chain order and do not indicate a fixed Step; in this case a general "then" only has ordering meaning and does not additionally impose an immediately following successful Step.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>table1 is reached by two night guests at Table 1 along existing passable adjacent segments"]
  N_E002_1["E002.1<br/>table2 is reached by two night guests at Table 2 along existing passable adjacent segments"]
  N_E003_1["E003.1<br/>table3 is reached by two night guests at Table 3 along existing passable adjacent segments"]
  N_E004_1["E004.1<br/>bed allocation book is updated by innkeeper with the entry: the three tables of two each, six people, have actually entered and been seated"]
  N_E005_1["E005.1<br/>wood_shed is reached by waiter along existing passable adjacent segments"]
  N_E006_1["E006.1<br/>first-night eight bundles of firewood is handed over to waiter by waiter at the same site"]
  N_E007_1["E007.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E008_1["E008.1<br/>first-night eight bundles of firewood is put down at kitchen by waiter"]
  N_E009_1["E009.1<br/>inn_gate is reached by waiter along existing passable adjacent segments"]
  N_E010_1["E010.1<br/>the action of change one process state of one entity is performed by waiter on inn door leaf"]
  N_E011_1["E011.1<br/>the action of change one process state of one entity is performed by waiter on inn's old door bar"]
  N_E012_1["E012.1<br/>waiter closes the actual entry/exit connection from inside the gate"]
  N_E013_1["E013.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E014_1["E014.1<br/>the action of change one process state of one entity is performed by waiter on dough-kneading process entity"]
  N_E014_2["E014.2<br/>the action of change one balance item of one material batch or money purse is performed by waiter on first-night thirty portions of flour"]
  N_E014_3["E014.3<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E014_4["E014.4<br/>the action of change one process state of one entity is performed by waiter on dough portion basin"]
  N_E014_5["E014.5<br/>the action of change one process state of one entity is performed by waiter on dough-kneading process entity"]
  N_E015_1["E015.1<br/>the action of change one process state of one entity is performed by waiter on stove"]
  N_E016_1["E016.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on first-night eight bundles of firewood"]
  N_E017_1["E017.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E018_1["E018.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on Table 1's separate plate"]
  N_E019_1["E019.1<br/>the action of change one process state of one entity is performed by waiter on Table 1's separate plate"]
  N_E020_1["E020.1<br/>the action of change one process state of one entity is performed by waiter on Table 1's separate plate"]
  N_E021_1["E021.1<br/>Table 1's separate plate is handed over to waiter by waiter at the same site"]
  N_E022_1["E022.1<br/>table1 is reached by waiter along existing passable adjacent segments"]
  N_E023_1["E023.1<br/>Table 1's separate plate is put down at table1 by waiter"]
  N_E024_1["E024.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E025_1["E025.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E026_1["E026.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on Table 2's separate plate"]
  N_E027_1["E027.1<br/>the action of change one process state of one entity is performed by waiter on Table 2's separate plate"]
  N_E028_1["E028.1<br/>the action of change one process state of one entity is performed by waiter on Table 2's separate plate"]
  N_E029_1["E029.1<br/>Table 2's separate plate is handed over to waiter by waiter at the same site"]
  N_E030_1["E030.1<br/>table2 is reached by waiter along existing passable adjacent segments"]
  N_E031_1["E031.1<br/>Table 2's separate plate is put down at table2 by waiter"]
  N_E032_1["E032.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E033_1["E033.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E034_1["E034.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on Table 3's separate plate"]
  N_E035_1["E035.1<br/>the action of change one process state of one entity is performed by waiter on Table 3's separate plate"]
  N_E036_1["E036.1<br/>the action of change one process state of one entity is performed by waiter on Table 3's separate plate"]
  N_E037_1["E037.1<br/>Table 3's separate plate is handed over to waiter by waiter at the same site"]
  N_E038_1["E038.1<br/>table3 is reached by waiter along existing passable adjacent segments"]
  N_E039_1["E039.1<br/>Table 3's separate plate is put down at table3 by waiter"]
  N_E040_1["E040.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E041_1["E041.1<br/>the action of change one process state of one entity is performed by two night guests at Table 1 on Table 1"]
  N_E042_1["E042.1<br/>the action of change one process state of one entity is performed by two night guests at Table 2 on Table 2"]
  N_E043_1["E043.1<br/>the action of change one process state of one entity is performed by two night guests at Table 3 on Table 3"]
  N_E044_1["E044.1<br/>counter is reached by two night guests at Table 1 along existing passable adjacent segments"]
  N_E045_1["E045.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on joint meal-payment purse of the first two tables"]
  N_E046_1["E046.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E047_1["E047.1<br/>counter is reached by two night guests at Table 3 along existing passable adjacent segments"]
  N_E048_1["E048.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on Table 3 meal-money purse"]
  N_E049_1["E049.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E050_1["E050.1<br/>table1 is reached by two night guests at Table 1 along existing passable adjacent segments"]
  N_E051_1["E051.1<br/>the action of change one balance item of one material batch or money purse is performed by two night guests at Table 1 on Table 1's separate plate"]
  N_E052_1["E052.1<br/>the action of change one process state of one entity is performed by two night guests at Table 1 on Table 1's separate plate"]
  N_E053_1["E053.1<br/>the action of change one process state of one entity is performed by two night guests at Table 1 on Table 1"]
  N_E054_1["E054.1<br/>common_room is reached by two night guests at Table 1 along existing passable adjacent segments"]
  N_E055_1["E055.1<br/>the action of assign or release the bed identity of one guest group is performed by two night guests at Table 1 on two night guests at Table 1"]
  N_E056_1["E056.1<br/>the action of change one balance item of one material batch or money purse is performed by two night guests at Table 2 on Table 2's separate plate"]
  N_E057_1["E057.1<br/>the action of change one process state of one entity is performed by two night guests at Table 2 on Table 2's separate plate"]
  N_E058_1["E058.1<br/>the action of change one process state of one entity is performed by two night guests at Table 2 on Table 2"]
  N_E059_1["E059.1<br/>common_room is reached by two night guests at Table 2 along existing passable adjacent segments"]
  N_E060_1["E060.1<br/>the action of assign or release the bed identity of one guest group is performed by two night guests at Table 2 on two night guests at Table 2"]
  N_E061_1["E061.1<br/>table3 is reached by two night guests at Table 3 along existing passable adjacent segments"]
  N_E062_1["E062.1<br/>the action of change one balance item of one material batch or money purse is performed by two night guests at Table 3 on Table 3's separate plate"]
  N_E063_1["E063.1<br/>the action of change one process state of one entity is performed by two night guests at Table 3 on Table 3's separate plate"]
  N_E064_1["E064.1<br/>the action of change one process state of one entity is performed by two night guests at Table 3 on Table 3"]
  N_E065_1["E065.1<br/>common_room is reached by two night guests at Table 3 along existing passable adjacent segments"]
  N_E066_1["E066.1<br/>the action of assign or release the bed identity of one guest group is performed by two night guests at Table 3 on two night guests at Table 3"]
  N_E067_1["E067.1<br/>bed allocation book is updated by innkeeper with the entry: the same common room actually checks in and is allocated 6/8 beds"]
  N_E068_1["E068.1<br/>the action of change one process state of one entity is performed by waiter on stove"]
  N_E069_1["E069.1<br/>innkeeper checks the submitted balances of each batch and the actual silver received at counter"]
  N_E070_1["E070.1<br/>sealed night ledger is updated by innkeeper with the entry: firewood 5, dough portions 3, silver 12, common room 6/8 beds allocated; the three plates have been emptied"]
  N_E071_1["E071.1<br/>the action of seal a fully written ledger is performed by innkeeper on sealed night ledger"]
  N_E001_1 --> N_E004_1
  N_E001_1 --> N_E041_1
  N_E002_1 --> N_E004_1
  N_E002_1 --> N_E042_1
  N_E003_1 --> N_E004_1
  N_E003_1 --> N_E043_1
  N_E004_1 --> N_E005_1
  N_E005_1 --> N_E006_1
  N_E006_1 --> N_E007_1
  N_E007_1 --> N_E008_1
  N_E008_1 --> N_E009_1
  N_E009_1 --> N_E010_1
  N_E010_1 --> N_E011_1
  N_E011_1 --> N_E012_1
  N_E012_1 --> N_E013_1
  N_E013_1 --> N_E014_1
  N_E013_1 --> N_E015_1
  N_E014_1 --> N_E014_2
  N_E014_2 --> N_E014_3
  N_E014_3 --> N_E014_4
  N_E014_4 --> N_E014_5
  N_E014_5 --> N_E017_1
  N_E015_1 --> N_E016_1
  N_E016_1 --> N_E017_1
  N_E016_1 --> N_E068_1
  N_E017_1 --> N_E018_1
  N_E018_1 --> N_E019_1
  N_E019_1 --> N_E020_1
  N_E020_1 --> N_E021_1
  N_E021_1 --> N_E022_1
  N_E022_1 --> N_E023_1
  N_E023_1 --> N_E024_1
  N_E023_1 --> N_E041_1
  N_E023_1 --> N_E042_1
  N_E023_1 --> N_E043_1
  N_E024_1 --> N_E025_1
  N_E025_1 --> N_E026_1
  N_E026_1 --> N_E027_1
  N_E027_1 --> N_E028_1
  N_E028_1 --> N_E029_1
  N_E029_1 --> N_E030_1
  N_E030_1 --> N_E031_1
  N_E031_1 --> N_E032_1
  N_E031_1 --> N_E041_1
  N_E031_1 --> N_E042_1
  N_E031_1 --> N_E043_1
  N_E032_1 --> N_E033_1
  N_E033_1 --> N_E034_1
  N_E034_1 --> N_E035_1
  N_E035_1 --> N_E036_1
  N_E036_1 --> N_E037_1
  N_E037_1 --> N_E038_1
  N_E038_1 --> N_E039_1
  N_E039_1 --> N_E040_1
  N_E039_1 --> N_E041_1
  N_E039_1 --> N_E042_1
  N_E039_1 --> N_E043_1
  N_E040_1 --> N_E068_1
  N_E041_1 --> N_E044_1
  N_E042_1 --> N_E044_1
  N_E042_1 --> N_E056_1
  N_E043_1 --> N_E047_1
  N_E044_1 --> N_E045_1
  N_E045_1 --> N_E046_1
  N_E046_1 --> N_E047_1
  N_E046_1 --> N_E050_1
  N_E047_1 --> N_E048_1
  N_E048_1 --> N_E049_1
  N_E049_1 --> N_E054_1
  N_E049_1 --> N_E059_1
  N_E049_1 --> N_E061_1
  N_E049_1 --> N_E065_1
  N_E050_1 --> N_E051_1
  N_E051_1 --> N_E052_1
  N_E052_1 --> N_E053_1
  N_E053_1 --> N_E054_1
  N_E054_1 --> N_E055_1
  N_E055_1 --> N_E067_1
  N_E056_1 --> N_E057_1
  N_E057_1 --> N_E058_1
  N_E058_1 --> N_E059_1
  N_E059_1 --> N_E060_1
  N_E060_1 --> N_E067_1
  N_E061_1 --> N_E062_1
  N_E062_1 --> N_E063_1
  N_E063_1 --> N_E064_1
  N_E064_1 --> N_E065_1
  N_E065_1 --> N_E066_1
  N_E066_1 --> N_E067_1
  N_E067_1 --> N_E069_1
  N_E068_1 --> N_E069_1
  N_E069_1 --> N_E070_1
  N_E070_1 --> N_E071_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC001` | starts_together | `E041.1` | `E041.1` | `E042.1` | `E042.1` |
| `CC002` | starts_together | `E041.1` | `E041.1` | `E043.1` | `E043.1` |

## Asset and presentation breakdown

Assets represent stable identity only and do not pre-draw started meals, completed works, or sealed ledgers. Abstract ledgers have no position; physical slips and materials have a unique holder; Logic, root, and first-level blocks are null.

| Owner A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A002` | night_1 | two night guests at Table 1 | Assets/objects/Li/civilian.json |
| `A003` | type_party | two-person guest group moving together | Assets/objects/Li/civilian.json |
| `A004` | night_2 | two night guests at Table 2 | Assets/objects/Li/civilian.json |
| `A005` | night_3 | two night guests at Table 3 | Assets/objects/Li/civilian.json |
| `A007` | innkeeper | innkeeper | Assets/objects/Li/artisan.json |
| `A008` | guest_book | bed allocation book | Assets/objects/Li/document.json |
| `A009` | storm | external wind force | Assets/objects/Li/none.json |
| `A010` | type_person | inn staff and craftsmen | Assets/objects/Li/artisan.json |
| `A011` | type_record | independent historical ledger | Assets/objects/Li/document.json |
| `A012` | type_weather | external weather phase | Assets/objects/Li/none.json |
| `A013` | waiter | waiter | Assets/objects/Li/artisan.json |
| `A015` | wood_pile | first-night eight bundles of firewood | Assets/objects/Li/supply_sack.json |
| `A016` | type_stock | independent measurable material batch | Assets/objects/Li/supply_sack.json |
| `A017` | type_fixture | fixed facilities and process entities | Assets/objects/Li/marker.json |
| `A020` | door | inn door leaf | Assets/objects/Li/gate.json |
| `A021` | bar | inn's old door bar | Assets/objects/Li/marker.json |
| `A023` | kneading | dough-kneading process entity | Assets/objects/Li/marker.json |
| `A025` | flour_initial | first-night thirty portions of flour | Assets/objects/Li/supply_sack.json |
| `A026` | dough_basin | dough portion basin | Assets/objects/Li/barrel.json |
| `A027` | stove | stove | Assets/objects/Li/marker.json |
| `A028` | tray_1 | Table 1's separate plate | Assets/objects/Li/barrel.json |
| `A029` | tray_2 | Table 2's separate plate | Assets/objects/Li/barrel.json |
| `A030` | tray_3 | Table 3's separate plate | Assets/objects/Li/barrel.json |
| `A031` | table_1 | Table 1 | Assets/objects/Li/marker.json |
| `A032` | table_2 | Table 2 | Assets/objects/Li/marker.json |
| `A033` | table_3 | Table 3 | Assets/objects/Li/marker.json |
| `A034` | night_pay1 | joint meal-payment purse of the first two tables | Assets/objects/Li/chest.json |
| `A035` | cash_box | money box | Assets/objects/Li/chest.json |
| `A036` | type_money | actual money box or carried purse | Assets/objects/Li/chest.json |
| `A037` | night_pay3 | Table 3 meal-money purse | Assets/objects/Li/chest.json |
| `A039` | common_bed | common-room beds | Assets/objects/Li/marker.json |
| `A041` | night_book | sealed night ledger | Assets/objects/Li/document.json |
