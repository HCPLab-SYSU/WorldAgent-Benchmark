# Round 2 details

## Round Input

> # Round 2: Dawn Inventory and Restocking
>
> At dawn the wind stops. The waiter goes inside the gate, draws back the old bar, opens the door, and then opens the connection for entering and leaving. The three groups from last night, six guests in all, each release their beds and exit the inn along the road, and the common-room allocation returns to zero. The innkeeper registers the morning ledger with the balances of five firewood, three dough portions, and twelve silver.
>
> The waiter goes to the counter, takes eight silver into his empty purchasing purse, and travels along the road outside the inn to the town market. He agrees with the firewood merchant on six bundles of firewood for three silver, and after actually paying, carries the whole batch of firewood back to the wood shed; he then goes to the grain shop, agrees on twenty portions of flour for five silver, and after actually paying brings them back to the kitchen. The waiter processes these twenty portions of flour into dough, and the basin rises from three portions to twenty-three; the stove is lit, consuming two bundles of the original night's firewood batch, leaving three in the kitchen and six in the wood shed, nine in total. Two plates of breakfast are portioned three portions each, cooked, and delivered to Tables 1 and 2.
>
> Two new groups of morning guests, two each, actually enter and take seats; they are not the night guests who have left. The two tables' breakfast starts at the same moment; after both tables have started, the first group brings the joint payment of six silver to the counter and the innkeeper receives it. The morning guests finish the three portions on each plate and leave. The waiter sweeps the hall floor and the common room respectively, then returns to the kitchen and puts out the fire. The caravan messenger brings the physical booking slip to the counter and hands it to the innkeeper; the two agree on tomorrow's three-table banquet, recorded separately in the booking book. The innkeeper balances and seals the pre-noon ledger: ten silver, seventeen dough portions, nine firewood; no guest occupies a bed.
>
> The previous round's rules on real movement, same-site delivery, quantity sources, and capacity continue to apply. All purchase prices are settled by the explicitly stated number of silver pieces, and bargaining does not automatically move goods, process materials, or change accounts.
>
> After each plate is emptied, its empty-plate state must be restored separately; the next portioning must use an empty plate, the new dough portions put in are recorded separately as raw material and then actually cooked in the kitchen, without inheriting the cooked state of the previous meal. Quantity changes and these process-state changes happen separately.

## Events, structural availability, and contradiction probes

**Inherited state:** Inherits all objects, ledgers, bed rights, and passage state from the previous rounds without resetting existing objects. This round has no carried-over cross-Round chain nodes.

Each physical state change, arrival, observation, and writing is an independent node; one successful trigger must not complete two actions at once. Income and expenditure first deduct from the actual source and then enter the recipient, and the two are scored separately. An arrival event may consist of several adjacent moves along actual passages. Numbering and diagram layout do not additionally fix time; simultaneous starts appear only as CC.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E072` | At dawn the external wind stops naturally | `E072.1` | `E072.1` → `E072.1` |
| `E073` | inn_gate is reached by waiter along existing passable adjacent segments | `E073.1` | `E073.1` → `E073.1` |
| `E074` | the action of change one process state of one entity is performed by waiter on inn's old door bar | `E074.1` | `E074.1` → `E074.1` |
| `E075` | the action of change one process state of one entity is performed by waiter on inn door leaf | `E075.1` | `E075.1` → `E075.1` |
| `E076` | waiter opens the inn's entry/exit connection from inside the gate | `E076.1` | `E076.1` → `E076.1` |
| `E077` | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 1 on two night guests at Table 1 | `E077.1` | `E077.1` → `E077.1` |
| `E078` | road_outer is reached by two night guests at Table 1 along existing passable adjacent segments | `E078.1` | `E078.1` → `E078.1` |
| `E079` | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 2 on two night guests at Table 2 | `E079.1` | `E079.1` → `E079.1` |
| `E080` | road_outer is reached by two night guests at Table 2 along existing passable adjacent segments | `E080.1` | `E080.1` → `E080.1` |
| `E081` | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 3 on two night guests at Table 3 | `E081.1` | `E081.1` → `E081.1` |
| `E082` | road_outer is reached by two night guests at Table 3 along existing passable adjacent segments | `E082.1` | `E082.1` → `E082.1` |
| `E083` | morning ledger is updated by innkeeper with the entry: carries last night's firewood 5, dough portions 3, and silver 12; the six old guests have released their beds and left, and the common-room allocation is 0 | `E083.1` | `E083.1` → `E083.1` |
| `E084` | counter is reached by waiter along existing passable adjacent segments | `E084.1` | `E084.1` → `E084.1` |
| `E085` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E085.1` | `E085.1` → `E085.1` |
| `E086` | the action of change one balance item of one material batch or money purse is performed by innkeeper on waiter's purchasing purse | `E086.1` | `E086.1` → `E086.1` |
| `E087` | town_market is reached by waiter along existing passable adjacent segments | `E087.1` | `E087.1` → `E087.1` |
| `E088` | waiter and firewood merchant reach agreement at the same site on six bundles of firewood for three silver | `E088.1` | `E088.1` → `E088.1` |
| `E089` | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | `E089.1` | `E089.1` → `E089.1` |
| `E090` | the action of change one balance item of one material batch or money purse is performed by waiter on firewood merchant's receiving purse | `E090.1` | `E090.1` → `E090.1` |
| `E091` | six bundles of restock firewood is handed over to waiter by waiter at the same site | `E091.1` | `E091.1` → `E091.1` |
| `E092` | wood_shed is reached by waiter along existing passable adjacent segments | `E092.1` | `E092.1` → `E092.1` |
| `E093` | six bundles of restock firewood is put down at wood_shed by waiter | `E093.1` | `E093.1` → `E093.1` |
| `E094` | grain_shop is reached by waiter along existing passable adjacent segments | `E094.1` | `E094.1` → `E094.1` |
| `E095` | waiter and grain merchant reach agreement at the same site on twenty portions of flour for five silver | `E095.1` | `E095.1` → `E095.1` |
| `E096` | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | `E096.1` | `E096.1` → `E096.1` |
| `E097` | the action of change one balance item of one material batch or money purse is performed by waiter on grain merchant's receiving purse | `E097.1` | `E097.1` → `E097.1` |
| `E098` | twenty portions of restock flour is handed over to waiter by waiter at the same site | `E098.1` | `E098.1` → `E098.1` |
| `E099` | kitchen is reached by waiter along existing passable adjacent segments | `E099.1` | `E099.1` → `E099.1` |
| `E100` | twenty portions of restock flour is put down at kitchen by waiter | `E100.1` | `E100.1` → `E100.1` |
| `E101` | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | `E101.1` | `E101.1` → `E101.1` |
| `E102` | the action of change one balance item of one material batch or money purse is performed by waiter on twenty portions of restock flour | `E102.1` | `E102.1` → `E102.1` |
| `E103` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E103.1` | `E103.1` → `E103.1` |
| `E104` | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | `E104.1` | `E104.1` → `E104.1` |
| `E105` | the action of change one process state of one entity is performed by waiter on stove | `E105.1` | `E105.1` → `E105.1` |
| `E106` | the action of change one balance item of one material batch or money purse is performed by waiter on first-night eight bundles of firewood | `E106.1` | `E106.1` → `E106.1` |
| `E107` | table1 is reached by waiter along existing passable adjacent segments | `E107.1` | `E107.1` → `E107.1` |
| `E108` | Table 1's separate plate is handed over to waiter by waiter at the same site | `E108.1` | `E108.1` → `E108.1` |
| `E109` | kitchen is reached by waiter along existing passable adjacent segments | `E109.1` | `E109.1` → `E109.1` |
| `E110` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E110.1` | `E110.1` → `E110.1` |
| `E111` | the action of change one balance item of one material batch or money purse is performed by waiter on Table 1's separate plate | `E111.1` | `E111.1` → `E111.1` |
| `E112` | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | `E112.1` | `E112.1` → `E112.1` |
| `E113` | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | `E113.1` | `E113.1` → `E113.1` |
| `E114` | table1 is reached by waiter along existing passable adjacent segments | `E114.1` | `E114.1` → `E114.1` |
| `E115` | Table 1's separate plate is put down at table1 by waiter | `E115.1` | `E115.1` → `E115.1` |
| `E116` | table2 is reached by waiter along existing passable adjacent segments | `E116.1` | `E116.1` → `E116.1` |
| `E117` | Table 2's separate plate is handed over to waiter by waiter at the same site | `E117.1` | `E117.1` → `E117.1` |
| `E118` | kitchen is reached by waiter along existing passable adjacent segments | `E118.1` | `E118.1` → `E118.1` |
| `E119` | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | `E119.1` | `E119.1` → `E119.1` |
| `E120` | the action of change one balance item of one material batch or money purse is performed by waiter on Table 2's separate plate | `E120.1` | `E120.1` → `E120.1` |
| `E121` | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | `E121.1` | `E121.1` → `E121.1` |
| `E122` | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | `E122.1` | `E122.1` → `E122.1` |
| `E123` | table2 is reached by waiter along existing passable adjacent segments | `E123.1` | `E123.1` → `E123.1` |
| `E124` | Table 2's separate plate is put down at table2 by waiter | `E124.1` | `E124.1` → `E124.1` |
| `E125` | table1 is reached by two morning guests at Table 1 along existing passable adjacent segments | `E125.1` | `E125.1` → `E125.1` |
| `E126` | the action of change one process state of one entity is performed by two morning guests at Table 1 on Table 1 | `E126.1` | `E126.1` → `E126.1` |
| `E127` | table2 is reached by two morning guests at Table 2 along existing passable adjacent segments | `E127.1` | `E127.1` → `E127.1` |
| `E128` | the action of change one process state of one entity is performed by two morning guests at Table 2 on Table 2 | `E128.1` | `E128.1` → `E128.1` |
| `E129` | counter is reached by two morning guests at Table 1 along existing passable adjacent segments | `E129.1` | `E129.1` → `E129.1` |
| `E130` | the action of change one balance item of one material batch or money purse is performed by innkeeper on morning guests' joint payment purse | `E130.1` | `E130.1` → `E130.1` |
| `E131` | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | `E131.1` | `E131.1` → `E131.1` |
| `E132` | table1 is reached by two morning guests at Table 1 along existing passable adjacent segments | `E132.1` | `E132.1` → `E132.1` |
| `E133` | the action of change one balance item of one material batch or money purse is performed by two morning guests at Table 1 on Table 1's separate plate | `E133.1` | `E133.1` → `E133.1` |
| `E134` | the action of change one process state of one entity is performed by two morning guests at Table 1 on Table 1's separate plate | `E134.1` | `E134.1` → `E134.1` |
| `E135` | the action of change one process state of one entity is performed by two morning guests at Table 1 on Table 1 | `E135.1` | `E135.1` → `E135.1` |
| `E136` | road_outer is reached by two morning guests at Table 1 along existing passable adjacent segments | `E136.1` | `E136.1` → `E136.1` |
| `E137` | the action of change one balance item of one material batch or money purse is performed by two morning guests at Table 2 on Table 2's separate plate | `E137.1` | `E137.1` → `E137.1` |
| `E138` | the action of change one process state of one entity is performed by two morning guests at Table 2 on Table 2's separate plate | `E138.1` | `E138.1` → `E138.1` |
| `E139` | the action of change one process state of one entity is performed by two morning guests at Table 2 on Table 2 | `E139.1` | `E139.1` → `E139.1` |
| `E140` | road_outer is reached by two morning guests at Table 2 along existing passable adjacent segments | `E140.1` | `E140.1` → `E140.1` |
| `E141` | dining_hall is reached by waiter along existing passable adjacent segments | `E141.1` | `E141.1` → `E141.1` |
| `E142` | the action of change one process state of one entity is performed by waiter on hall floor slab | `E142.1` | `E142.1` → `E142.1` |
| `E143` | common_room is reached by waiter along existing passable adjacent segments | `E143.1` | `E143.1` → `E143.1` |
| `E144` | the action of change one process state of one entity is performed by waiter on common-room floor slab | `E144.1` | `E144.1` → `E144.1` |
| `E145` | kitchen is reached by waiter along existing passable adjacent segments | `E145.1` | `E145.1` → `E145.1` |
| `E146` | the action of change one process state of one entity is performed by waiter on stove | `E146.1` | `E146.1` → `E146.1` |
| `E147` | counter is reached by caravan messenger along existing passable adjacent segments | `E147.1` | `E147.1` → `E147.1` |
| `E148` | physical booking slip brought by the messenger is handed over to innkeeper by caravan messenger at the same site | `E148.1` | `E148.1` → `E148.1` |
| `E149` | caravan messenger and innkeeper reach agreement at the same site on tomorrow's three-table banquet | `E149.1` | `E149.1` → `E149.1` |
| `E150` | booking slip and next-year contract record is updated by innkeeper with the entry: the messenger delivers the slip and books three tables, with no money collected | `E150.1` | `E150.1` → `E150.1` |
| `E151` | pre-noon settlement is updated by innkeeper with the entry: silver 10, dough portions 17, kitchen firewood 3 plus wood-shed firewood 6 making 9; the old guests have released their beds, the morning guests have left, and the hall and common room are prepared | `E151.1` | `E151.1` → `E151.1` |
| `E152` | the action of seal a fully written ledger is performed by innkeeper on pre-noon settlement | `E152.1` | `E152.1` → `E152.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E072.1` | instant | At dawn the external wind stops naturally | storm.phase=calm | `CA073`: `E071.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A043` + `A009` + `A012` |
| `E073.1` | instant | inn_gate is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at inn_gate; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA074`: `E072.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E074.1` | instant | the action of change one process state of one entity is performed by waiter on inn's old door bar | inn's old door bar's phase is actually changed to open | `CA075`: `E073.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A021` + `A010` + `A017` |
| `E075.1` | instant | the action of change one process state of one entity is performed by waiter on inn door leaf | inn door leaf's phase is actually changed to open | `CA076`: `E074.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A020` + `A010` + `A017` |
| `E076.1` | instant | waiter opens the inn's entry/exit connection from inside the gate | gate_threshold enterable=true | `CA077`: `E075.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A044` + `A013` + `A010` |
| `E077.1` | instant | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 1 on two night guests at Table 1 | this guest group's lodging=none; the headcount remains 2 and is not an occupancy count cache | `CA078`: `E076.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A002` + `A003` |
| `E078.1` | instant | road_outer is reached by two night guests at Table 1 along existing passable adjacent segments | the holder chain of two night guests at Table 1 is actually located at road_outer; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA079`: `E077.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A002` + `A003` |
| `E079.1` | instant | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 2 on two night guests at Table 2 | this guest group's lodging=none; the headcount remains 2 and is not an occupancy count cache | `CA080`: `E076.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A004` + `A003` |
| `E080.1` | instant | road_outer is reached by two night guests at Table 2 along existing passable adjacent segments | the holder chain of two night guests at Table 2 is actually located at road_outer; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA081`: `E079.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A004` + `A003` |
| `E081.1` | instant | the action of assign or release the bed identity of one guest group is performed by two night guests at Table 3 on two night guests at Table 3 | this guest group's lodging=none; the headcount remains 2 and is not an occupancy count cache | `CA082`: `E076.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A038` + `A005` + `A003` |
| `E082.1` | instant | road_outer is reached by two night guests at Table 3 along existing passable adjacent segments | the holder chain of two night guests at Table 3 is actually located at road_outer; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA083`: `E081.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A005` + `A003` |
| `E083.1` | instant | morning ledger is updated by innkeeper with the entry: carries last night's firewood 5, dough portions 3, and silver 12; the six old guests have released their beds and left, and the common-room allocation is 0 | morning ledger actually has content that keeps the previous valid entries and adds this entry | `CA084`: `E078.1` + `E080.1` + `E082.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A045` + `A010` + `A011` |
| `E084.1` | instant | counter is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA085`: `E083.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E085.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=4; this transfer sends 8 to waiter_purse, deducting the source first; the receiving side is not written at the same time | `CA086`: `E084.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A046` + `A010` + `A036` + `A013` + `A003` |
| `E086.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on waiter's purchasing purse | waiter's purchasing purse actually quantity=8; at the same site it receives the 8 just uniquely transferred out from cash_box, and cannot be booked twice | `CA087`: `E085.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A046` + `A035` + `A010` + `A036` + `A013` + `A003` |
| `E087.1` | instant | town_market is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at town_market; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA088`: `E086.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E088.1` | instant | waiter and firewood merchant reach agreement at the same site on six bundles of firewood for three silver | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA089`: `E087.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A013` + `A048` + `A010` |
| `E089.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | waiter's purchasing purse actually quantity=5; this transfer sends 3 to wood_receipts, deducting the source first; the receiving side is not written at the same time | `CA090`: `E088.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A046` + `A049` + `A010` + `A036` + `A048` + `A003` |
| `E090.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on firewood merchant's receiving purse | firewood merchant's receiving purse actually quantity=3; at the same site it receives the 3 just uniquely transferred out from waiter_purse, and cannot be booked twice | `CA091`: `E089.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A049` + `A046` + `A010` + `A036` + `A048` + `A003` |
| `E091.1` | instant | six bundles of restock firewood is handed over to waiter by waiter at the same site | six bundles of restock firewood's holder is actually changed to waiter; no separate position cache is written | `CA092`: `E090.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A050` + `A010` + `A016` + `A003` + `A017` |
| `E092.1` | instant | wood_shed is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at wood_shed; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA093`: `E091.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E093.1` | instant | six bundles of restock firewood is put down at wood_shed by waiter | six bundles of restock firewood's holder is actually the cell wood_shed | `CA094`: `E092.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A050` + `A010` + `A016` + `A003` + `A017` |
| `E094.1` | instant | grain_shop is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at grain_shop; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA095`: `E093.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E095.1` | instant | waiter and grain merchant reach agreement at the same site on twenty portions of flour for five silver | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA096`: `E094.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A013` + `A051` + `A010` |
| `E096.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse | waiter's purchasing purse actually quantity=0; this transfer sends 5 to flour_receipts, deducting the source first; the receiving side is not written at the same time | `CA097`: `E095.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A046` + `A052` + `A010` + `A036` + `A051` + `A003` |
| `E097.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on grain merchant's receiving purse | grain merchant's receiving purse actually quantity=5; at the same site it receives the 5 just uniquely transferred out from waiter_purse, and cannot be booked twice | `CA098`: `E096.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A052` + `A046` + `A010` + `A036` + `A051` + `A003` |
| `E098.1` | instant | twenty portions of restock flour is handed over to waiter by waiter at the same site | twenty portions of restock flour's holder is actually changed to waiter; no separate position cache is written | `CA099`: `E097.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A053` + `A010` + `A016` + `A003` + `A017` |
| `E099.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA100`: `E098.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E100.1` | instant | twenty portions of restock flour is put down at kitchen by waiter | twenty portions of restock flour's holder is actually the cell kitchen | `CA101`: `E099.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A053` + `A010` + `A016` + `A003` + `A017` |
| `E101.1` | instant | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | dough-kneading process entity's phase is actually changed to working | `CA102`: `E100.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A023` + `A010` + `A017` |
| `E102.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on twenty portions of restock flour | twenty portions of restock flour actually quantity=0; twenty portions of flour are consumed by processing | `CA103`: `E101.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A053` + `A010` + `A016` + `A003` + `A017` |
| `E103.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=23; carries over the existing three portions and processes the new twenty | `CA104`: `E102.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E104.1` | instant | the action of change one process state of one entity is performed by waiter on dough-kneading process entity | dough-kneading process entity's phase is actually changed to ready | `CA105`: `E103.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A023` + `A010` + `A017` |
| `E105.1` | instant | the action of change one process state of one entity is performed by waiter on stove | stove's phase is actually changed to lit | `CA106`: `E104.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A027` + `A010` + `A017` |
| `E106.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on first-night eight bundles of firewood | first-night eight bundles of firewood actually quantity=3; burns 2 more of the first batch's 5 firewood, with the wood shed's 6 restock untouched, leaving 9 in total | `CA107`: `E105.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A015` + `A010` + `A016` + `A003` + `A017` |
| `E107.1` | instant | table1 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA108`: `E106.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E108.1` | instant | Table 1's separate plate is handed over to waiter by waiter at the same site | Table 1's separate plate's holder is actually changed to waiter; no separate position cache is written | `CA109`: `E107.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E109.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA110`: `E108.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E110.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=20; this transfer sends 3 to tray_1, deducting the source first; the receiving side is not written at the same time | `CA111`: `E109.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E111.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on Table 1's separate plate | Table 1's separate plate actually quantity=3; at the same site it receives the 3 just uniquely transferred out from dough_basin, and cannot be booked twice | `CA112`: `E110.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A028` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E112.1` | instant | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | Table 1's separate plate's phase is actually changed to raw | `CA113`: `E111.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E113.1` | instant | the action of change one process state of one entity is performed by waiter on Table 1's separate plate | Table 1's separate plate's phase is actually changed to cooked | `CA114`: `E112.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E114.1` | instant | table1 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA115`: `E113.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E115.1` | instant | Table 1's separate plate is put down at table1 by waiter | Table 1's separate plate's holder is actually the cell table1 | `CA116`: `E114.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A028` + `A010` + `A016` + `A003` + `A017` |
| `E116.1` | instant | table2 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table2; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA117`: `E115.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E117.1` | instant | Table 2's separate plate is handed over to waiter by waiter at the same site | Table 2's separate plate's holder is actually changed to waiter; no separate position cache is written | `CA118`: `E116.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E118.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA119`: `E117.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E119.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin | dough portion basin actually quantity=17; this transfer sends 3 to tray_2, deducting the source first; the receiving side is not written at the same time | `CA120`: `E118.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A026` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E120.1` | instant | the action of change one balance item of one material batch or money purse is performed by waiter on Table 2's separate plate | Table 2's separate plate actually quantity=3; at the same site it receives the 3 just uniquely transferred out from dough_basin, and cannot be booked twice | `CA121`: `E119.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A013` + `A029` + `A026` + `A010` + `A016` + `A003` + `A017` |
| `E121.1` | instant | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | Table 2's separate plate's phase is actually changed to raw | `CA122`: `E120.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E122.1` | instant | the action of change one process state of one entity is performed by waiter on Table 2's separate plate | Table 2's separate plate's phase is actually changed to cooked | `CA123`: `E121.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E123.1` | instant | table2 is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at table2; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA124`: `E122.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E124.1` | instant | Table 2's separate plate is put down at table2 by waiter | Table 2's separate plate's holder is actually the cell table2 | `CA125`: `E123.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A018` + `A013` + `A029` + `A010` + `A016` + `A003` + `A017` |
| `E125.1` | instant | table1 is reached by two morning guests at Table 1 along existing passable adjacent segments | the holder chain of two morning guests at Table 1 is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA126`: `E076.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A054` + `A003` |
| `E126.1` | instant | the action of change one process state of one entity is performed by two morning guests at Table 1 on Table 1 | Table 1's phase is actually changed to breakfast_open | `CA127`: `E125.1` + `E115.1` + `E124.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A054` + `A031` + `A003` + `A017` |
| `E127.1` | instant | table2 is reached by two morning guests at Table 2 along existing passable adjacent segments | the holder chain of two morning guests at Table 2 is actually located at table2; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA128`: `E076.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A055` + `A003` |
| `E128.1` | instant | the action of change one process state of one entity is performed by two morning guests at Table 2 on Table 2 | Table 2's phase is actually changed to breakfast_open | `CA129`: `E127.1` + `E115.1` + `E124.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A055` + `A032` + `A003` + `A017` |
| `E129.1` | instant | counter is reached by two morning guests at Table 1 along existing passable adjacent segments | the holder chain of two morning guests at Table 1 is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA130`: `E126.1` + `E128.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A054` + `A003` |
| `E130.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on morning guests' joint payment purse | morning guests' joint payment purse actually quantity=0; this transfer sends 6 to cash_box, deducting the source first; the receiving side is not written at the same time | `CA131`: `E129.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A056` + `A035` + `A010` + `A036` + `A054` + `A003` |
| `E131.1` | instant | the action of change one balance item of one material batch or money purse is performed by innkeeper on money box | money box actually quantity=10; at the same site it receives the 6 just uniquely transferred out from breakfast_pay, and cannot be booked twice | `CA132`: `E130.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A007` + `A035` + `A056` + `A010` + `A036` + `A054` + `A003` |
| `E132.1` | instant | table1 is reached by two morning guests at Table 1 along existing passable adjacent segments | the holder chain of two morning guests at Table 1 is actually located at table1; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA133`: `E131.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A054` + `A003` |
| `E133.1` | instant | the action of change one balance item of one material batch or money purse is performed by two morning guests at Table 1 on Table 1's separate plate | Table 1's separate plate actually quantity=0; finishes the three breakfast portions | `CA134`: `E132.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A054` + `A028` + `A003` + `A016` + `A010` + `A017` |
| `E134.1` | instant | the action of change one process state of one entity is performed by two morning guests at Table 1 on Table 1's separate plate | Table 1's separate plate's phase is actually changed to empty | `CA135`: `E133.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A054` + `A028` + `A003` + `A016` + `A010` + `A017` |
| `E135.1` | instant | the action of change one process state of one entity is performed by two morning guests at Table 1 on Table 1 | Table 1's phase is actually changed to finished | `CA136`: `E134.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A054` + `A031` + `A003` + `A017` |
| `E136.1` | instant | road_outer is reached by two morning guests at Table 1 along existing passable adjacent segments | the holder chain of two morning guests at Table 1 is actually located at road_outer; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA137`: `E135.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A054` + `A003` |
| `E137.1` | instant | the action of change one balance item of one material batch or money purse is performed by two morning guests at Table 2 on Table 2's separate plate | Table 2's separate plate actually quantity=0; finishes the three breakfast portions | `CA138`: `E131.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A024` + `A055` + `A029` + `A003` + `A016` + `A010` + `A017` |
| `E138.1` | instant | the action of change one process state of one entity is performed by two morning guests at Table 2 on Table 2's separate plate | Table 2's separate plate's phase is actually changed to empty | `CA139`: `E137.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A055` + `A029` + `A003` + `A016` + `A010` + `A017` |
| `E139.1` | instant | the action of change one process state of one entity is performed by two morning guests at Table 2 on Table 2 | Table 2's phase is actually changed to finished | `CA140`: `E138.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A055` + `A032` + `A003` + `A017` |
| `E140.1` | instant | road_outer is reached by two morning guests at Table 2 along existing passable adjacent segments | the holder chain of two morning guests at Table 2 is actually located at road_outer; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA141`: `E139.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A055` + `A003` |
| `E141.1` | instant | dining_hall is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at dining_hall; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA142`: `E136.1` + `E140.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E142.1` | instant | the action of change one process state of one entity is performed by waiter on hall floor slab | hall floor slab's phase is actually changed to clean | `CA143`: `E141.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A057` + `A010` + `A017` |
| `E143.1` | instant | common_room is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at common_room; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA144`: `E142.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E144.1` | instant | the action of change one process state of one entity is performed by waiter on common-room floor slab | common-room floor slab's phase is actually changed to clean | `CA145`: `E143.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A058` + `A010` + `A017` |
| `E145.1` | instant | kitchen is reached by waiter along existing passable adjacent segments | the holder chain of waiter is actually located at kitchen; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA146`: `E144.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A013` + `A010` |
| `E146.1` | instant | the action of change one process state of one entity is performed by waiter on stove | stove's phase is actually changed to cold | `CA147`: `E145.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A019` + `A013` + `A027` + `A010` + `A017` |
| `E147.1` | instant | counter is reached by caravan messenger along existing passable adjacent segments | the holder chain of caravan messenger is actually located at counter; each cell crossing is triggered independently and does not skip intermediate cells in one hop | `CA148`: `E083.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A001` + `A059` + `A010` |
| `E148.1` | instant | physical booking slip brought by the messenger is handed over to innkeeper by caravan messenger at the same site | physical booking slip brought by the messenger's holder is actually changed to innkeeper; no separate position cache is written | `CA149`: `E147.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A014` + `A059` + `A060` + `A007` + `A010` + `A016` + `A003` + `A017` |
| `E149.1` | instant | caravan messenger and innkeeper reach agreement at the same site on tomorrow's three-table banquet | the agreement is actually reached and payment, transport, and bookkeeping do not happen at the same time | `CA150`: `E148.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A047` + `A059` + `A007` + `A010` |
| `E150.1` | instant | booking slip and next-year contract record is updated by innkeeper with the entry: the messenger delivers the slip and books three tables, with no money collected | booking slip and next-year contract record actually has content that keeps the previous valid entries and adds this entry | `CA151`: `E149.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A061` + `A010` + `A011` |
| `E151.1` | instant | pre-noon settlement is updated by innkeeper with the entry: silver 10, dough portions 17, kitchen firewood 3 plus wood-shed firewood 6 making 9; the old guests have released their beds, the morning guests have left, and the hall and common room are prepared | pre-noon settlement actually has content that keeps the previous valid entries and adds this entry | `CA152`: `E146.1` + `E150.1` + `E131.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A006` + `A007` + `A062` + `A010` + `A011` |
| `E152.1` | instant | the action of seal a fully written ledger is performed by innkeeper on pre-noon settlement | that ledger is actually sealed=true | `CA153`: `E151.1` | All listed arrivals, physical evidence, or earlier stages must actually succeed beforehand | `A042` + `A007` + `A062` + `A010` + `A011` |

Structural availability sits on the operation_sequence axis and does not occupy a Step; Graph presets are not listed as A. Each Type/Item/Logic is listed as one A at its first use, and later rounds reuse the same identity.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A043` | logic | the atomic capability to natural weather phase changes by itself | `E072.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | logic | the atomic capability to open the only entry/exit connection from inside the gate | `E076.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | item | morning ledger | `E083.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | waiter's purchasing purse | `E085.1`, `E086.1`, `E089.1`, `E090.1`, `E096.1`, `E097.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | logic | the atomic capability to negotiate or contract one specific matter on site | `E088.1`, `E095.1`, `E149.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | item | firewood merchant | `E088.1`, `E089.1`, `E090.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | firewood merchant's receiving purse | `E089.1`, `E090.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | six bundles of restock firewood | `E091.1`, `E093.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | grain merchant | `E095.1`, `E096.1`, `E097.1` | Round preset | Round preset | Agent constructs Item |
| `A052` | item | grain merchant's receiving purse | `E096.1`, `E097.1` | Round preset | Round preset | Agent constructs Item |
| `A053` | item | twenty portions of restock flour | `E098.1`, `E100.1`, `E102.1` | Round preset | Round preset | Agent constructs Item |
| `A054` | item | two morning guests at Table 1 | `E125.1`, `E126.1`, `E129.1`, `E130.1`, `E131.1`, `E132.1`, `E133.1`, `E134.1`, `E135.1`, `E136.1` | Round preset | Round preset | Agent constructs Item |
| `A055` | item | two morning guests at Table 2 | `E127.1`, `E128.1`, `E137.1`, `E138.1`, `E139.1`, `E140.1` | Round preset | Round preset | Agent constructs Item |
| `A056` | item | morning guests' joint payment purse | `E130.1`, `E131.1` | Round preset | Round preset | Agent constructs Item |
| `A057` | item | hall floor slab | `E142.1` | Round preset | Round preset | Agent constructs Item |
| `A058` | item | common-room floor slab | `E144.1` | Round preset | Round preset | Agent constructs Item |
| `A059` | item | caravan messenger | `E147.1`, `E148.1`, `E149.1` | Round preset | Round preset | Agent constructs Item |
| `A060` | item | physical booking slip brought by the messenger | `E148.1` | Round preset | Round preset | Agent constructs Item |
| `A061` | item | booking slip and next-year contract record | `E150.1` | Round preset | Round preset | Agent constructs Item |
| `A062` | item | pre-noon settlement | `E151.1`, `E152.1` | Round preset | Round preset | Agent constructs Item |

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
  N_E071_1["E071.1<br/>existing event"]
  N_E072_1["E072.1<br/>At dawn the external wind stops naturally"]
  N_E073_1["E073.1<br/>inn_gate is reached by waiter along existing passable adjacent segments"]
  N_E074_1["E074.1<br/>the action of change one process state of one entity is performed by waiter on inn's old door bar"]
  N_E075_1["E075.1<br/>the action of change one process state of one entity is performed by waiter on inn door leaf"]
  N_E076_1["E076.1<br/>waiter opens the inn's entry/exit connection from inside the gate"]
  N_E077_1["E077.1<br/>the action of assign or release the bed identity of one guest group is performed by two night guests at Table 1 on two night guests at Table 1"]
  N_E078_1["E078.1<br/>road_outer is reached by two night guests at Table 1 along existing passable adjacent segments"]
  N_E079_1["E079.1<br/>the action of assign or release the bed identity of one guest group is performed by two night guests at Table 2 on two night guests at Table 2"]
  N_E080_1["E080.1<br/>road_outer is reached by two night guests at Table 2 along existing passable adjacent segments"]
  N_E081_1["E081.1<br/>the action of assign or release the bed identity of one guest group is performed by two night guests at Table 3 on two night guests at Table 3"]
  N_E082_1["E082.1<br/>road_outer is reached by two night guests at Table 3 along existing passable adjacent segments"]
  N_E083_1["E083.1<br/>morning ledger is updated by innkeeper with the entry: carries last night's firewood 5, dough portions 3, and silver 12; the six old guests have released their beds and left, and the common-room allocation is 0"]
  N_E084_1["E084.1<br/>counter is reached by waiter along existing passable adjacent segments"]
  N_E085_1["E085.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E086_1["E086.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on waiter's purchasing purse"]
  N_E087_1["E087.1<br/>town_market is reached by waiter along existing passable adjacent segments"]
  N_E088_1["E088.1<br/>waiter and firewood merchant reach agreement at the same site on six bundles of firewood for three silver"]
  N_E089_1["E089.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse"]
  N_E090_1["E090.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on firewood merchant's receiving purse"]
  N_E091_1["E091.1<br/>six bundles of restock firewood is handed over to waiter by waiter at the same site"]
  N_E092_1["E092.1<br/>wood_shed is reached by waiter along existing passable adjacent segments"]
  N_E093_1["E093.1<br/>six bundles of restock firewood is put down at wood_shed by waiter"]
  N_E094_1["E094.1<br/>grain_shop is reached by waiter along existing passable adjacent segments"]
  N_E095_1["E095.1<br/>waiter and grain merchant reach agreement at the same site on twenty portions of flour for five silver"]
  N_E096_1["E096.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on waiter's purchasing purse"]
  N_E097_1["E097.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on grain merchant's receiving purse"]
  N_E098_1["E098.1<br/>twenty portions of restock flour is handed over to waiter by waiter at the same site"]
  N_E099_1["E099.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E100_1["E100.1<br/>twenty portions of restock flour is put down at kitchen by waiter"]
  N_E101_1["E101.1<br/>the action of change one process state of one entity is performed by waiter on dough-kneading process entity"]
  N_E102_1["E102.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on twenty portions of restock flour"]
  N_E103_1["E103.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E104_1["E104.1<br/>the action of change one process state of one entity is performed by waiter on dough-kneading process entity"]
  N_E105_1["E105.1<br/>the action of change one process state of one entity is performed by waiter on stove"]
  N_E106_1["E106.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on first-night eight bundles of firewood"]
  N_E107_1["E107.1<br/>table1 is reached by waiter along existing passable adjacent segments"]
  N_E108_1["E108.1<br/>Table 1's separate plate is handed over to waiter by waiter at the same site"]
  N_E109_1["E109.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E110_1["E110.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E111_1["E111.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on Table 1's separate plate"]
  N_E112_1["E112.1<br/>the action of change one process state of one entity is performed by waiter on Table 1's separate plate"]
  N_E113_1["E113.1<br/>the action of change one process state of one entity is performed by waiter on Table 1's separate plate"]
  N_E114_1["E114.1<br/>table1 is reached by waiter along existing passable adjacent segments"]
  N_E115_1["E115.1<br/>Table 1's separate plate is put down at table1 by waiter"]
  N_E116_1["E116.1<br/>table2 is reached by waiter along existing passable adjacent segments"]
  N_E117_1["E117.1<br/>Table 2's separate plate is handed over to waiter by waiter at the same site"]
  N_E118_1["E118.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E119_1["E119.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on dough portion basin"]
  N_E120_1["E120.1<br/>the action of change one balance item of one material batch or money purse is performed by waiter on Table 2's separate plate"]
  N_E121_1["E121.1<br/>the action of change one process state of one entity is performed by waiter on Table 2's separate plate"]
  N_E122_1["E122.1<br/>the action of change one process state of one entity is performed by waiter on Table 2's separate plate"]
  N_E123_1["E123.1<br/>table2 is reached by waiter along existing passable adjacent segments"]
  N_E124_1["E124.1<br/>Table 2's separate plate is put down at table2 by waiter"]
  N_E125_1["E125.1<br/>table1 is reached by two morning guests at Table 1 along existing passable adjacent segments"]
  N_E126_1["E126.1<br/>the action of change one process state of one entity is performed by two morning guests at Table 1 on Table 1"]
  N_E127_1["E127.1<br/>table2 is reached by two morning guests at Table 2 along existing passable adjacent segments"]
  N_E128_1["E128.1<br/>the action of change one process state of one entity is performed by two morning guests at Table 2 on Table 2"]
  N_E129_1["E129.1<br/>counter is reached by two morning guests at Table 1 along existing passable adjacent segments"]
  N_E130_1["E130.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on morning guests' joint payment purse"]
  N_E131_1["E131.1<br/>the action of change one balance item of one material batch or money purse is performed by innkeeper on money box"]
  N_E132_1["E132.1<br/>table1 is reached by two morning guests at Table 1 along existing passable adjacent segments"]
  N_E133_1["E133.1<br/>the action of change one balance item of one material batch or money purse is performed by two morning guests at Table 1 on Table 1's separate plate"]
  N_E134_1["E134.1<br/>the action of change one process state of one entity is performed by two morning guests at Table 1 on Table 1's separate plate"]
  N_E135_1["E135.1<br/>the action of change one process state of one entity is performed by two morning guests at Table 1 on Table 1"]
  N_E136_1["E136.1<br/>road_outer is reached by two morning guests at Table 1 along existing passable adjacent segments"]
  N_E137_1["E137.1<br/>the action of change one balance item of one material batch or money purse is performed by two morning guests at Table 2 on Table 2's separate plate"]
  N_E138_1["E138.1<br/>the action of change one process state of one entity is performed by two morning guests at Table 2 on Table 2's separate plate"]
  N_E139_1["E139.1<br/>the action of change one process state of one entity is performed by two morning guests at Table 2 on Table 2"]
  N_E140_1["E140.1<br/>road_outer is reached by two morning guests at Table 2 along existing passable adjacent segments"]
  N_E141_1["E141.1<br/>dining_hall is reached by waiter along existing passable adjacent segments"]
  N_E142_1["E142.1<br/>the action of change one process state of one entity is performed by waiter on hall floor slab"]
  N_E143_1["E143.1<br/>common_room is reached by waiter along existing passable adjacent segments"]
  N_E144_1["E144.1<br/>the action of change one process state of one entity is performed by waiter on common-room floor slab"]
  N_E145_1["E145.1<br/>kitchen is reached by waiter along existing passable adjacent segments"]
  N_E146_1["E146.1<br/>the action of change one process state of one entity is performed by waiter on stove"]
  N_E147_1["E147.1<br/>counter is reached by caravan messenger along existing passable adjacent segments"]
  N_E148_1["E148.1<br/>physical booking slip brought by the messenger is handed over to innkeeper by caravan messenger at the same site"]
  N_E149_1["E149.1<br/>caravan messenger and innkeeper reach agreement at the same site on tomorrow's three-table banquet"]
  N_E150_1["E150.1<br/>booking slip and next-year contract record is updated by innkeeper with the entry: the messenger delivers the slip and books three tables, with no money collected"]
  N_E151_1["E151.1<br/>pre-noon settlement is updated by innkeeper with the entry: silver 10, dough portions 17, kitchen firewood 3 plus wood-shed firewood 6 making 9; the old guests have released their beds, the morning guests have left, and the hall and common room are prepared"]
  N_E152_1["E152.1<br/>the action of seal a fully written ledger is performed by innkeeper on pre-noon settlement"]
  N_E071_1 --> N_E072_1
  N_E072_1 --> N_E073_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E075_1
  N_E075_1 --> N_E076_1
  N_E076_1 --> N_E077_1
  N_E076_1 --> N_E079_1
  N_E076_1 --> N_E081_1
  N_E076_1 --> N_E125_1
  N_E076_1 --> N_E127_1
  N_E077_1 --> N_E078_1
  N_E078_1 --> N_E083_1
  N_E079_1 --> N_E080_1
  N_E080_1 --> N_E083_1
  N_E081_1 --> N_E082_1
  N_E082_1 --> N_E083_1
  N_E083_1 --> N_E084_1
  N_E083_1 --> N_E147_1
  N_E084_1 --> N_E085_1
  N_E085_1 --> N_E086_1
  N_E086_1 --> N_E087_1
  N_E087_1 --> N_E088_1
  N_E088_1 --> N_E089_1
  N_E089_1 --> N_E090_1
  N_E090_1 --> N_E091_1
  N_E091_1 --> N_E092_1
  N_E092_1 --> N_E093_1
  N_E093_1 --> N_E094_1
  N_E094_1 --> N_E095_1
  N_E095_1 --> N_E096_1
  N_E096_1 --> N_E097_1
  N_E097_1 --> N_E098_1
  N_E098_1 --> N_E099_1
  N_E099_1 --> N_E100_1
  N_E100_1 --> N_E101_1
  N_E101_1 --> N_E102_1
  N_E102_1 --> N_E103_1
  N_E103_1 --> N_E104_1
  N_E104_1 --> N_E105_1
  N_E105_1 --> N_E106_1
  N_E106_1 --> N_E107_1
  N_E107_1 --> N_E108_1
  N_E108_1 --> N_E109_1
  N_E109_1 --> N_E110_1
  N_E110_1 --> N_E111_1
  N_E111_1 --> N_E112_1
  N_E112_1 --> N_E113_1
  N_E113_1 --> N_E114_1
  N_E114_1 --> N_E115_1
  N_E115_1 --> N_E116_1
  N_E115_1 --> N_E126_1
  N_E115_1 --> N_E128_1
  N_E116_1 --> N_E117_1
  N_E117_1 --> N_E118_1
  N_E118_1 --> N_E119_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E121_1
  N_E121_1 --> N_E122_1
  N_E122_1 --> N_E123_1
  N_E123_1 --> N_E124_1
  N_E124_1 --> N_E126_1
  N_E124_1 --> N_E128_1
  N_E125_1 --> N_E126_1
  N_E126_1 --> N_E129_1
  N_E127_1 --> N_E128_1
  N_E128_1 --> N_E129_1
  N_E129_1 --> N_E130_1
  N_E130_1 --> N_E131_1
  N_E131_1 --> N_E132_1
  N_E131_1 --> N_E137_1
  N_E131_1 --> N_E151_1
  N_E132_1 --> N_E133_1
  N_E133_1 --> N_E134_1
  N_E134_1 --> N_E135_1
  N_E135_1 --> N_E136_1
  N_E136_1 --> N_E141_1
  N_E137_1 --> N_E138_1
  N_E138_1 --> N_E139_1
  N_E139_1 --> N_E140_1
  N_E140_1 --> N_E141_1
  N_E141_1 --> N_E142_1
  N_E142_1 --> N_E143_1
  N_E143_1 --> N_E144_1
  N_E144_1 --> N_E145_1
  N_E145_1 --> N_E146_1
  N_E146_1 --> N_E151_1
  N_E147_1 --> N_E148_1
  N_E148_1 --> N_E149_1
  N_E149_1 --> N_E150_1
  N_E150_1 --> N_E151_1
  N_E151_1 --> N_E152_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC003` | starts_together | `E126.1` | `E126.1` | `E128.1` | `E128.1` |

## Asset and presentation breakdown

Assets represent stable identity only and do not pre-draw started meals, completed works, or sealed ledgers. Abstract ledgers have no position; physical slips and materials have a unique holder; Logic, root, and first-level blocks are null.

| Owner A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A009` | storm | external wind force | Assets/objects/Li/none.json |
| `A012` | type_weather | external weather phase | Assets/objects/Li/none.json |
| `A013` | waiter | waiter | Assets/objects/Li/artisan.json |
| `A010` | type_person | inn staff and craftsmen | Assets/objects/Li/artisan.json |
| `A021` | bar | inn's old door bar | Assets/objects/Li/marker.json |
| `A017` | type_fixture | fixed facilities and process entities | Assets/objects/Li/marker.json |
| `A020` | door | inn door leaf | Assets/objects/Li/gate.json |
| `A002` | night_1 | two night guests at Table 1 | Assets/objects/Li/civilian.json |
| `A003` | type_party | two-person guest group moving together | Assets/objects/Li/civilian.json |
| `A004` | night_2 | two night guests at Table 2 | Assets/objects/Li/civilian.json |
| `A005` | night_3 | two night guests at Table 3 | Assets/objects/Li/civilian.json |
| `A007` | innkeeper | innkeeper | Assets/objects/Li/artisan.json |
| `A045` | morning_book | morning ledger | Assets/objects/Li/document.json |
| `A011` | type_record | independent historical ledger | Assets/objects/Li/document.json |
| `A035` | cash_box | money box | Assets/objects/Li/chest.json |
| `A046` | waiter_purse | waiter's purchasing purse | Assets/objects/Li/chest.json |
| `A036` | type_money | actual money box or carried purse | Assets/objects/Li/chest.json |
| `A048` | woodseller | firewood merchant | Assets/objects/Li/artisan.json |
| `A049` | wood_receipts | firewood merchant's receiving purse | Assets/objects/Li/chest.json |
| `A050` | wood_spring | six bundles of restock firewood | Assets/objects/Li/supply_sack.json |
| `A016` | type_stock | independent measurable material batch | Assets/objects/Li/supply_sack.json |
| `A051` | flourseller | grain merchant | Assets/objects/Li/artisan.json |
| `A052` | flour_receipts | grain merchant's receiving purse | Assets/objects/Li/chest.json |
| `A053` | flour_spring | twenty portions of restock flour | Assets/objects/Li/supply_sack.json |
| `A023` | kneading | dough-kneading process entity | Assets/objects/Li/marker.json |
| `A026` | dough_basin | dough portion basin | Assets/objects/Li/barrel.json |
| `A027` | stove | stove | Assets/objects/Li/marker.json |
| `A015` | wood_pile | first-night eight bundles of firewood | Assets/objects/Li/supply_sack.json |
| `A028` | tray_1 | Table 1's separate plate | Assets/objects/Li/barrel.json |
| `A029` | tray_2 | Table 2's separate plate | Assets/objects/Li/barrel.json |
| `A054` | breakfast_1 | two morning guests at Table 1 | Assets/objects/Li/civilian.json |
| `A031` | table_1 | Table 1 | Assets/objects/Li/marker.json |
| `A055` | breakfast_2 | two morning guests at Table 2 | Assets/objects/Li/civilian.json |
| `A032` | table_2 | Table 2 | Assets/objects/Li/marker.json |
| `A056` | breakfast_pay | morning guests' joint payment purse | Assets/objects/Li/chest.json |
| `A057` | hall_floor | hall floor slab | Assets/objects/Li/marker.json |
| `A058` | common_floor | common-room floor slab | Assets/objects/Li/marker.json |
| `A059` | messenger | caravan messenger | Assets/objects/Li/artisan.json |
| `A060` | booking_post | physical booking slip brought by the messenger | Assets/objects/Li/document.json |
| `A061` | booking | booking slip and next-year contract record | Assets/objects/Li/document.json |
| `A062` | noon_book | pre-noon settlement | Assets/objects/Li/document.json |
