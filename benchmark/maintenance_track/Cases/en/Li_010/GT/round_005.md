# Round 5 Details

## Round Input

> # Round 5: The Fodder Shed Is Completed and the Year-End Ledger
>
> As the year's end approached, the Station Master first counted the whole year's accounts, the Stock Yard and the Freight Depot once more. After the count, ten cubic measures of stone were first added from the quarry, and then work began on a Fodder Shed: the stonework laid and tamped the foundation first; once the stone base was complete, the brickwork of raising walls and thatching the roof and the ironwork of forging the door bolt began at the same moment and finished at the same moment. When breaking ground and laying the foundation, materials were drawn against the ledger — sixty bricks, twenty cubic measures of stone and twelve crates of iron nails were all committed, and the draw was deducted immediately without over-drawing; with all three works complete, the Station Master accepted the Fodder Shed.
>
> After the bricks drawn for the Fodder Shed were settled, the Station Master sold sixty of the surplus bricks to the Wood Merchant at the market price of thirty taels, delivering the goods and taking the silver. A caravan then arrived with grain, the Station Master inspected the grain's quality, and only once it passed bought eight sacks for ten taels; the new grain was unloaded as an independent batch from the caravan cart into the Freight Depot, and only after actual arrival was it received together with the existing six sacks — the depot still must not hold more than thirty items, and this intake did not exceed its limit. The Station Master paid the two helpers' annual wages of ten taels in full according to the roster.
>
> All inflows and outflows were merged and balanced, and the year-end general ledger was fully registered. Once the general ledger was balanced, the earlier figures were no longer to be changed. The Station Master renewed the agreement with the caravan leader for the coming year and registered that the station had established itself at Granite Reach.

## Events, Structural Availability and Contradiction Probes

Carried-over state: Continue from Round 4's complete Data and frozen snapshot; there are no event-chain nodes continued from the previous round, but the silver, grain, timber, bricks, stone, charcoal, iron nails, depot stock, general ledger and Stable Book all reuse the same objects.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E185` | Year-end inventory | `E185.1` | `E185.1` → `E185.1` |
| `E186` | Stone replenishment | `E186.1` → `E186.2` | `E186.1` → `E186.2` |
| `E187` | Fodder Shed stonework | `E187.1` → `E187.2` | `E187.1` → `E187.2` |
| `E188` | Fodder Shed brickwork | `E188.1` → `E188.2` | `E188.1` → `E188.2` |
| `E189` | Fodder Shed ironwork | `E189.1` → `E189.2` | `E189.1` → `E189.2` |
| `E190` | Completion acceptance | `E190.1` | `E190.1` → `E190.1` |
| `E191` | Surplus bricks sold | `E191.1` | `E191.1` → `E191.1` |
| `E192` | Caravan arrives | `E192.1` | `E192.1` → `E192.1` |
| `E193` | Grain inspection | `E193.1` | `E193.1` → `E193.1` |
| `E194` | Grain purchase | `E194.1` | `E194.1` → `E194.1` |
| `E195` | Grain into the depot | `E195.1` → `E195.2` | `E195.1` → `E195.2` |
| `E196` | Annual wage payment | `E196.1` | `E196.1` → `E196.1` |
| `E197` | Year-end general ledger balanced | `E197.1` | `E197.1` → `E197.1` |
| `E198` | Renew the coming-year agreement | `E198.1` | `E198.1` → `E198.1` |
| `E199` | Establishment registration | `E199.1` | `E199.1` → `E199.1` |
| `E200` | Station Master arrives at the Freight Depot from the Stock Yard | `E200.1` | `E200.1` → `E200.1` |
| `E201` | Station Master counts the depot's remaining grain and iron goods | `E201.1` | `E201.1` → `E201.1` |
| `E202` | Station Master returns to the Stock Yard after counting | `E202.1` | `E202.1` → `E202.1` |
| `E203` | Old Hand B arrives at the Quarry Face with the empty new-stone transport batch | `E203.1` | `E203.1` → `E203.1` |
| `E204` | Old Hand B carries the ten cubic measures of newly quarried stone back to the Stock Yard and merges it | `E204.1` → `E204.2` | `E204.1` → `E204.2` |
| `E205` | Helper A arrives at the Freight Depot to draw the iron goods | `E205.1` | `E205.1` → `E205.1` |
| `E206` | Helper A carries all the iron goods to the Fodder Shed site | `E206.1` | `E206.1` → `E206.1` |
| `E207` | Helper A arrives at the Stock Yard after setting down the iron goods | `E207.1` | `E207.1` → `E207.1` |
| `E208` | Helper A carries bricks and stone to the Fodder Shed site | `E208.1` | `E208.1` → `E208.1` |
| `E209` | Old Hand B arrives at the Fodder Shed after delivering the stone | `E209.1` | `E209.1` → `E209.1` |
| `E210` | Helper A returns the unused bricks and stone to the Stock Yard | `E210.1` | `E210.1` → `E210.1` |
| `E211` | Helper A returns to the Fodder Shed after returning the surplus material | `E211.1` | `E211.1` → `E211.1` |
| `E212` | Helper B arrives at the Fodder Shed from the Stock Yard | `E212.1` | `E212.1` → `E212.1` |
| `E213` | Station Master hands the sixty sold bricks to the Wood Merchant | `E213.1` | `E213.1` → `E213.1` |
| `E214` | Station Master reaches the Fodder Shed for acceptance after delivering the bricks | `E214.1` | `E214.1` → `E214.1` |
| `E215` | Station Master reaches the station front after accepting the Fodder Shed | `E215.1` | `E215.1` → `E215.1` |
| `E216` | Helper B reaches the station front to take the grain after completing the ironwork | `E216.1` | `E216.1` → `E216.1` |
| `E217` | Helper A goes to the station front to collect the annual wage after completing the brickwork | `E217.1` | `E217.1` → `E217.1` |
| `E218` | Helper B returns to the station front after unloading and receiving the grain | `E218.1` | `E218.1` → `E218.1` |
| `E219` | Old Hand B quarries ten cubic measures of year-end new stone at the source | `E219.1` | `E219.1` → `E219.1` |
| `E220` | Old Hand B feeds sixty bricks into the Fodder Shed | `E220.1` | `E220.1` → `E220.1` |
| `E221` | Old Hand B feeds twenty cubic measures of stone into the Fodder Shed | `E221.1` | `E221.1` → `E221.1` |
| `E222` | Old Hand B feeds twelve crates of iron nails into the Fodder Shed | `E222.1` | `E222.1` → `E222.1` |
| `E223` | Station Master separates the source amount for the for-sale batch from the surplus bricks | `E223.1` | `E223.1` → `E223.1` |
| `E224` | Station Master counts the sixty bricks into the for-sale batch | `E224.1` | `E224.1` → `E224.1` |
| `E225` | Helper B receives eight sacks of new grain at the station front | `E225.1` | `E225.1` → `E225.1` |
| `E226` | Helper B carries the new grain cell by cell to the Freight Depot | `E226.1` | `E226.1` → `E226.1` |
| `E227` | Helper B merges the eight sacks of new grain into the raw grain inventory | `E227.1` | `E227.1` → `E227.1` |
| `E228` | Helper B clears the new grain source amount on merging | `E228.1` | `E228.1` → `E228.1` |
| `E229` | Old Hand B picks up the empty new-stone batch at the Stock Yard | `E229.1` | `E229.1` → `E229.1` |
| `E230` | Old Hand B carries the empty batch cell by cell to the Quarry Face | `E230.1` | `E230.1` → `E230.1` |
| `E231` | Old Hand B picks up ten cubic measures of new stone at the Quarry Face | `E231.1` | `E231.1` → `E231.1` |
| `E232` | Old Hand B carries the new stone cell by cell back to the Stock Yard | `E232.1` | `E232.1` → `E232.1` |
| `E233` | Old Hand B clears the new stone source amount on the year-end merge | `E233.1` | `E233.1` → `E233.1` |
| `E234` | Helper A picks up all the iron nails outbound from the Freight Depot | `E234.1` | `E234.1` → `E234.1` |
| `E235` | Helper A registers the iron nails outbound before leaving the Freight Depot | `E235.1` | `E235.1` → `E235.1` |
| `E236` | Helper A carries the iron nails cell by cell to the Fodder Shed | `E236.1` | `E236.1` → `E236.1` |
| `E237` | Helper A picks up one hundred and eighty bricks at the Stock Yard | `E237.1` | `E237.1` → `E237.1` |
| `E238` | Helper A picks up thirty cubic measures of stone at the Stock Yard | `E238.1` | `E238.1` → `E238.1` |
| `E239` | Helper A carries the bricks and stone cell by cell to the Fodder Shed | `E239.1` | `E239.1` → `E239.1` |
| `E240` | Helper A unloads the bricks at the Fodder Shed | `E240.1` | `E240.1` → `E240.1` |
| `E241` | Helper A picks up the unused surplus bricks at the Fodder Shed | `E241.1` | `E241.1` → `E241.1` |
| `E242` | Helper A picks up the unused surplus stone at the Fodder Shed | `E242.1` | `E242.1` → `E242.1` |
| `E243` | Helper A carries the surplus bricks and stone cell by cell back to the Stock Yard | `E243.1` | `E243.1` → `E243.1` |
| `E244` | Helper A unloads the surplus bricks at the Stock Yard | `E244.1` | `E244.1` → `E244.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E185.1` | `instant` | Station Master counts the year's building materials at the Stock Yard and merges the depot base figures | Year-end base figures recorded: silver 35, grain 6, timber 0, bricks 180, stone 20, charcoal 8, iron nails 12, depot 18 | `CA215`: `E202.1` | The year-end base figures are recorded after counting each place | `A001` + `A011` + `A015` + `A023` + `A025` + `A016` + `A045` + `A046` + `A018` + `A022` + `A024` |
| `E186.1` | `start` | Old Hand B begins supplementary quarrying at the Quarry Face | B's activity state actually becomes quarrying | `CA216`: `E185.1` + `E203.1` | Materials are replenished according to the counted shortfall | `A030` + `A028` + `A023` |
| `E186.2` | `end` | Old Hand B ends the year-end new-stone quarrying | Only B's activity state returns from quarrying to idle | `CA217`: `E219.1` | Work ends after the new stone is actually quarried to quota | `A030` + `A028` + `A023` |
| `E187.1` | `start` | Old Hand B lays the Fodder Shed foundation at the site | Only the Fodder Shed stonework state changes to foundation-laying; the three drawn material amounts each have an independent simultaneous event | `CA218`: `E186.2` + `E208.1` + `E209.1` | Work begins only once the person and the goods are all present | `A092` + `A095` + `A096` + `A028` + `A023` |
| `E187.2` | `end` | Old Hand B completes tamping the stone base | The Fodder Shed's own stonework state changes from foundation-laying to base-tamped complete | `CA219`: `E187.1` | Tamping is completed after the foundation is laid | `A092` + `A095` + `A096` + `A028` + `A023` |
| `E188.1` | `start` | Helper A begins building the Fodder Shed walls | The Fodder Shed's own brickwork state changes from not started to wall-building | `CA220`: `E187.2` + `E211.1` | The walls are built after the base is tamped and the bricklayer returns to the site | `A093` + `A095` + `A096` + `A012` + `A023` |
| `E188.2` | `end` | Helper A completes thatching the Fodder Shed roof | The Fodder Shed's own brickwork state changes from wall-building to thatching complete | `CA221`: `E188.1` | The roof is thatched after the walls are built | `A093` + `A095` + `A096` + `A012` + `A023` |
| `E189.1` | `start` | Helper B begins forging the ironwork | The Fodder Shed's own ironwork state changes from not started to forging the door bolt | `CA222`: `E187.2` + `E212.1` | The ironwork begins after the base is tamped and the ironworker arrives | `A094` + `A095` + `A096` + `A013` + `A023` |
| `E189.2` | `end` | Helper B finishes nailing the door bolt | The Fodder Shed's own ironwork state changes from forging the door bolt to nailing complete | `CA223`: `E189.1` | The bolt is nailed after being forged | `A094` + `A095` + `A096` + `A013` + `A023` |
| `E190.1` | `instant` | Station Master accepts on site at the Fodder Shed | The Fodder Shed's completion is recorded | `CA224`: `E187.2` + `E188.2` + `E189.2` + `E214.1` | Acceptance requires all three works complete | `A062` + `A015` + `A095` + `A025` + `A096` + `A011` + `A023` |
| `E191.1` | `instant` | Station Master collects thirty taels for the surplus bricks | Only the silver amount goes from 35 to 65 | `CA225`: `E223.1` + `E224.1` | Payment is collected after the surplus bricks are returned to the yard and the for-sale batch is separated by conservation | `A040` + `A016` + `A024` + `A011` + `A083` + `A023` |
| `E192.1` | `instant` | The grain-carrying caravan arrives and stops on the Station Front Road | The caravan travels cell by cell from the Road Boundary to the station front, with eight sacks of new grain on the cart; the existing six sacks do not move | `CA226`: `E213.1` + `E104.1` | It had left earlier and returns along the road after the year-end brick sale | `A004` + `A049` + `A033` + `A097` + `A024` |
| `E193.1` | `instant` | Station Master inspects the caravan's new grain at the station front | The grain inspection passing is recorded | `CA227`: `E192.1` + `E215.1` | Goods are inspected first after arrival | `A038` + `A015` + `A097` + `A024` + `A025` + `A011` + `A023` + `A049` + `A033` |
| `E194.1` | `instant` | Eight sacks of grain are purchased and booked | Ten taels are paid for the new grain, reducing silver from 65 to 55; the new grain 8 awaits unloading and the original grain 6 stays in the depot | `CA228`: `E193.1` + `E191.1` | Payment is made only after the grain inspection passes | `A041` + `A016` + `A097` + `A024` + `A011` + `A023` + `A049` + `A033` |
| `E195.1` | `progress` | Helper B unloads the eight sacks of new grain at the Freight Depot | The new grain holder changes from B to the Freight Depot, amount 8; the old grain 6 stays in the depot throughout | `CA229`: `E226.1` | The carrier unloads in the same cell after arriving | `A004` + `A097` + `A024` + `A013` + `A023` |
| `E195.2` | `end` | Helper B receives the depot's merged grain count into the account | Only the Stock Book count goes from 6 to 14, without further changing either grain batch amount | `CA230`: `E227.1` + `E228.1` | Receiving and booking occur only after both ends of the actual merge are complete | `A042` + `A051` + `A052` + `A050` + `A097` + `A024` + `A013` + `A023` |
| `E196.1` | `instant` | The annual wage is paid to the two helpers according to the roster | Account: silver 45; annual wage settled | `CA231`: `E185.1` + `E194.1` + `E217.1` + `E218.1` | The annual wage is paid only with income received and the roster in place | `A007` + `A016` + `A014` + `A012` + `A013` + `A023` + `A024` + `A025` + `A011` |
| `E197.1` | `instant` | Station Master writes all inflow and outflow balances into the general ledger's independent year-end column | The independent year-end column records silver 45, grain 14, timber 0, bricks 60, stone 10, charcoal 8, iron 0, depot 14, with winter grain 4, draught horses 2 and the new-grain and new-stone batches all 0; only this column is written, without changing the goods or the daily column | `CA232`: `E186.2` + `E187.1` + `E190.1` + `E191.1` + `E195.2` + `E196.1` + `E213.1` | The ledger is balanced after the last entry is booked and received | `A099` + `A015` + `A025` + `A011` + `A023` + `A016` + `A050` + `A045` + `A046` + `A018` + `A022` + `A073` + `A085` + `A024` + `A051` + `A052` + `A081` |
| `E198.1` | `instant` | The caravan leader and the Station Master renew the coming-year agreement | The coming-year agreement is recorded | `CA233`: `E197.1` | The agreement is made after the accounts are balanced | `A044` + `A015` + `A025` + `A011` + `A023` + `A049` + `A033` |
| `E199.1` | `instant` | Station Master registers that the station has established itself at Granite Reach | The establishment is recorded and the story ends | `CA234`: `E198.1` + `E190.1` | The conclusion follows only when the shed is complete and a coming-year agreement exists | `A001` + `A015` + `A025` + `A011` + `A023` |
| `E200.1` | `instant` | Station Master arrives at the Freight Depot from the Stock Yard | The Station Master is actually at the Freight Depot | `CA235`: `E137.1` | The year-end count begins only after the pre-winter matters are done | `A029` + `A011` + `A023` |
| `E201.1` | `instant` | Station Master counts the depot's remaining grain and iron goods | He personally sees grain 6 and iron 12, and records the base figure of 18 items | `CA236`: `E200.1` | The physical goods are counted after reaching the depot | `A001` + `A011` + `A023` + `A015` + `A025` + `A050` + `A073` + `A024` + `A051` + `A052` |
| `E202.1` | `instant` | Station Master returns to the Stock Yard after counting | The Station Master is actually in the same cell as the stored materials at the Stock Yard | `CA237`: `E201.1` | After checking the depot, he counts the Stock Yard | `A029` + `A011` + `A023` |
| `E203.1` | `instant` | Old Hand B sets down the empty new-stone batch at the Quarry Face | The empty batch holder changes from B to the Quarry Face, amount still 0 | `CA238`: `E230.1` | Even an existing empty batch must be picked up, transported and set down at the source | `A004` + `A028` + `A023` + `A086` + `A024` |
| `E204.1` | `instant` | Old Hand B unloads the newly quarried stone at the Stock Yard | The new stone holder changes from B to the Stock Yard, amount 10 | `CA239`: `E232.1` | The goods are unloaded after actual arrival | `A004` + `A028` + `A023` + `A086` + `A024` |
| `E204.2` | `instant` | Old Hand B counts the ten cubic measures of newly quarried stone into the retained inventory | Only the original stone amount goes from 20 to 30, in the same Step as the new stone is cleared | `CA240`: `E204.1` | The two batches are merged by conservation in the same cell | `A089` + `A028` + `A023` + `A086` + `A018` + `A024` |
| `E205.1` | `instant` | Helper A arrives at the Freight Depot to draw the iron goods | A is actually beside the twelve crates of iron goods | `CA241`: `E185.1` + `E134.2` | Winter rehiring is done, and materials are drawn after the year-end count | `A029` + `A012` + `A023` |
| `E206.1` | `instant` | Helper A unloads twelve crates of iron at the Fodder Shed site | The iron nails holder changes from A to the Fodder Shed site, amount 12, not yet consumed | `CA242`: `E236.1` | The outbound count and the actual transport have each been completed | `A004` + `A012` + `A023` + `A073` + `A024` |
| `E207.1` | `instant` | Helper A arrives at the Stock Yard after setting down the iron goods | A is actually beside the brick and stone inventory | `CA243`: `E206.1` + `E204.2` | The bricks and stone are drawn after the iron is set down and the new stone arrives | `A029` + `A012` + `A023` |
| `E208.1` | `instant` | Helper A unloads the stone at the Fodder Shed site | The stone holder changes from A to the site, amount 30 | `CA244`: `E240.1` | The iron arrived first, and on this trip the bricks are unloaded before the stone | `A004` + `A012` + `A023` + `A018` + `A024` |
| `E209.1` | `instant` | Old Hand B arrives at the Fodder Shed after delivering the stone | B is actually at the stonework site | `CA245`: `E204.2` | He goes to the site only after the stone delivery and merge are complete | `A029` + `A028` + `A023` |
| `E210.1` | `instant` | Helper A unloads the remaining ten cubic measures of stone at the Stock Yard | The stone holder changes from A to the Stock Yard, amount 10 | `CA246`: `E244.1` | On the same trip the surplus bricks are unloaded before the surplus stone is returned | `A004` + `A012` + `A023` + `A018` + `A024` |
| `E211.1` | `instant` | Helper A returns to the Fodder Shed after returning the surplus material | A actually returns to the wall-construction site | `CA247`: `E210.1` | The brickwork proceeds after the return-to-yard task is complete | `A029` + `A012` + `A023` |
| `E212.1` | `instant` | Helper B arrives at the Fodder Shed from the Stock Yard | B is actually at the door-bolt work site | `CA248`: `E185.1` + `E134.2` | He comes to the year-end work after winter rehiring | `A029` + `A013` + `A023` |
| `E213.1` | `instant` | Station Master hands the sixty sold bricks to the Wood Merchant | The for-sale brick batch holder changes from the Stock Yard to the Wood Merchant, amount kept at 60 | `CA249`: `E191.1` | The actual goods are delivered after payment, with the buyer still at the Stock Yard | `A032` + `A098` + `A024` + `A011` + `A083` + `A023` |
| `E214.1` | `instant` | Station Master reaches the Fodder Shed for acceptance after delivering the bricks | The Station Master is actually at the Fodder Shed | `CA250`: `E213.1` + `E188.2` + `E189.2` | On-site acceptance follows the delivery and the site's completion | `A029` + `A011` + `A023` |
| `E215.1` | `instant` | Station Master reaches the station front after accepting the Fodder Shed | The Station Master is actually beside the newly arrived grain cart | `CA251`: `E190.1` + `E192.1` | He goes to the station front to inspect the grain after the site acceptance | `A029` + `A011` + `A023` |
| `E216.1` | `instant` | Helper B reaches the station front to take the grain after completing the ironwork | B is actually beside the grain cart | `CA252`: `E189.2` + `E192.1` | He takes on the grain-unloading task after the ironwork is complete | `A029` + `A013` + `A023` |
| `E217.1` | `instant` | Helper A goes to the station front to collect the annual wage after completing the brickwork | A is actually in the same cell as the Station Master | `CA253`: `E188.2` + `E215.1` | The wage is collected after the work is complete | `A029` + `A012` + `A023` |
| `E218.1` | `instant` | Helper B returns to the station front after unloading and receiving the grain | B is actually in the same cell as the Station Master | `CA254`: `E195.2` + `E215.1` | The annual wage is collected after the grain goods are received | `A029` + `A013` + `A023` |
| `E219.1` | `instant` | Old Hand B quarries ten cubic measures of year-end new stone at the source | Only the new stone amount goes from 0 to 10, with the Stock Yard's original stone 20 unchanged | `CA255`: `E186.1` | The source amount increases after actual quarrying | `A003` + `A086` + `A024` + `A028` + `A023` |
| `E220.1` | `instant` | Old Hand B feeds sixty bricks into the Fodder Shed | Only the on-site brick amount goes from 180 to 120, in the same Step as foundation-laying | `CA256`: `E186.2` + `E208.1` + `E209.1` | This item is deducted immediately upon drawing | `A060` + `A046` + `A024` + `A028` + `A023` |
| `E221.1` | `instant` | Old Hand B feeds twenty cubic measures of stone into the Fodder Shed | Only the on-site stone amount goes from 30 to 10, in the same Step as foundation-laying | `CA257`: `E186.2` + `E208.1` + `E209.1` | This item is deducted immediately upon drawing | `A060` + `A018` + `A024` + `A028` + `A023` |
| `E222.1` | `instant` | Old Hand B feeds twelve crates of iron nails into the Fodder Shed | Only the on-site iron nails amount goes from 12 to 0, in the same Step as foundation-laying | `CA258`: `E186.2` + `E208.1` + `E209.1` | The actual iron goods already reached the site first, and the depot count is not deducted again | `A060` + `A073` + `A024` + `A028` + `A023` |
| `E223.1` | `instant` | Station Master separates the source amount for the for-sale batch from the surplus bricks | Only the original brick amount goes from 120 to 60, in the same Step as the for-sale brick batch increases | `CA259`: `E185.1` + `E210.1` | The surplus bricks are back in the yard after the construction deduction | `A089` + `A046` + `A098` + `A024` + `A011` + `A023` |
| `E224.1` | `instant` | Station Master counts the sixty bricks into the for-sale batch | Only the for-sale brick batch amount goes from 0 to 60, in the same Step as the original brick deduction | `CA260`: `E185.1` + `E210.1` | The batch is split by conservation in the same cell | `A089` + `A046` + `A098` + `A024` + `A011` + `A023` |
| `E225.1` | `instant` | Helper B receives eight sacks of new grain at the station front | The new grain holder changes from the caravan to B, amount 8 | `CA261`: `E194.1` + `E216.1` | The grain is received after payment and B's arrival | `A032` + `A097` + `A024` + `A013` + `A023` + `A049` + `A033` |
| `E226.1` | `instant` | Helper B carries the new grain cell by cell to the Freight Depot | Only B's holder changes, and the new grain travels with him | `CA262`: `E225.1` | Transport follows receiving | `A029` + `A013` + `A023` + `A097` + `A024` |
| `E227.1` | `instant` | Helper B merges the eight sacks of new grain into the raw grain inventory | Only the raw grain amount goes from 6 to 14, in the same Step as the new grain is cleared | `CA263`: `E195.1` | The two batches are merged after both are actually co-located | `A089` + `A050` + `A097` + `A024` + `A013` + `A023` |
| `E228.1` | `instant` | Helper B clears the new grain source amount on merging | Only the new grain amount goes from 8 to 0, in the same Step as the raw grain increases | `CA264`: `E195.1` | The source end of the conservation merge, without touching the kitchen's winter grain | `A089` + `A050` + `A097` + `A024` + `A013` + `A023` |
| `E229.1` | `instant` | Old Hand B picks up the empty new-stone batch at the Stock Yard | The empty batch holder changes from the Stock Yard to B, amount 0 | `CA265`: `E185.1` + `E148.2` + `E183.1` | After the previous round's delivery to the yard is complete, he takes the empty batch up the mountain again | `A032` + `A028` + `A023` + `A086` + `A024` |
| `E230.1` | `instant` | Old Hand B carries the empty batch cell by cell to the Quarry Face | Only B's holder changes, and the empty batch travels with him rather than being reset at the source | `CA266`: `E229.1` | An existing zero-amount batch is still actually transported | `A029` + `A028` + `A023` + `A086` + `A024` |
| `E231.1` | `instant` | Old Hand B picks up ten cubic measures of new stone at the Quarry Face | The new stone holder changes from the Quarry Face to B, amount 10 | `CA267`: `E186.2` | Pickup follows actual gathering and the end of work | `A032` + `A028` + `A023` + `A086` + `A024` |
| `E232.1` | `instant` | Old Hand B carries the new stone cell by cell back to the Stock Yard | Only B's holder changes, and the new stone travels with him | `CA268`: `E231.1` | Transport follows pickup | `A029` + `A028` + `A023` + `A086` + `A024` |
| `E233.1` | `instant` | Old Hand B clears the new stone source amount on the year-end merge | Only the new stone amount goes from 10 to 0, in the same Step as the original stone increases | `CA269`: `E204.1` | The source end of the co-located conservation merge | `A089` + `A028` + `A023` + `A086` + `A018` + `A024` |
| `E234.1` | `instant` | Helper A picks up all the iron nails outbound from the Freight Depot | The iron nails holder changes from the Freight Depot to A, amount 12 | `CA270`: `E205.1` | The original goods are picked up after reaching the depot | `A032` + `A012` + `A023` + `A073` + `A024` |
| `E235.1` | `instant` | Helper A registers the iron nails outbound before leaving the Freight Depot | Only the Stock Book count goes from 18 to 6, leaving six sacks of grain; the iron nails have been drawn by A rather than stored in the depot | `CA271`: `E234.1` | The outbound entry is recorded after the actual on-site pickup, not backfilled later elsewhere | `A042` + `A051` + `A052` + `A012` + `A023` + `A073` + `A024` |
| `E236.1` | `instant` | Helper A carries the iron nails cell by cell to the Fodder Shed | Only A's holder changes, and the iron nails travel with him | `CA272`: `E235.1` | He leaves only after the outbound registration is complete | `A029` + `A012` + `A023` + `A073` + `A024` |
| `E237.1` | `instant` | Helper A picks up one hundred and eighty bricks at the Stock Yard | The brick holder changes from the Stock Yard to A, amount 180 | `CA273`: `E207.1` | Bricks are picked up separately after arrival | `A032` + `A012` + `A023` + `A046` + `A024` |
| `E238.1` | `instant` | Helper A picks up thirty cubic measures of stone at the Stock Yard | The stone holder changes from the Stock Yard to A, amount 30 | `CA274`: `E207.1` | Stone is picked up separately after arrival | `A032` + `A012` + `A023` + `A018` + `A024` |
| `E239.1` | `instant` | Helper A carries the bricks and stone cell by cell to the Fodder Shed | Only A's holder changes, and the bricks and stone travel with him | `CA275`: `E237.1` + `E238.1` | He sets out after picking up both batches | `A029` + `A012` + `A023` + `A046` + `A018` + `A024` |
| `E240.1` | `instant` | Helper A unloads the bricks at the Fodder Shed | The brick holder changes from A to the site, amount 180 | `CA276`: `E239.1` | The goods are unloaded after arrival | `A004` + `A012` + `A023` + `A046` + `A024` |
| `E241.1` | `instant` | Helper A picks up the unused surplus bricks at the Fodder Shed | The brick holder changes from the site to A, amount 120 | `CA277`: `E187.1` + `E220.1` + `E221.1` + `E222.1` | Only the surplus material is carried after all the draws are complete | `A032` + `A012` + `A023` + `A046` + `A024` |
| `E242.1` | `instant` | Helper A picks up the unused surplus stone at the Fodder Shed | The stone holder changes from the site to A, amount 10 | `CA278`: `E187.1` + `E220.1` + `E221.1` + `E222.1` | Only the actual surplus stone is taken | `A032` + `A012` + `A023` + `A018` + `A024` |
| `E243.1` | `instant` | Helper A carries the surplus bricks and stone cell by cell back to the Stock Yard | Only A's holder changes, and the two surplus batches travel with him | `CA279`: `E241.1` + `E242.1` | Transport follows pickup | `A029` + `A012` + `A023` + `A046` + `A018` + `A024` |
| `E244.1` | `instant` | Helper A unloads the surplus bricks at the Stock Yard | The brick holder changes from A to the Stock Yard, amount 120 | `CA280`: `E243.1` | The bricks are unloaded first after arrival | `A004` + `A012` + `A023` + `A046` + `A024` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A092` | logic | atomic capability for Fodder Shed stonework | `E187.1`, `E187.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A093` | logic | atomic capability for Fodder Shed brickwork | `E188.1`, `E188.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A094` | logic | atomic capability to advance one door-bolt ironwork stage, changing only the Fodder Shed ironwork state, with forging and nailing triggered separately | `E189.1`, `E189.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A095` | item | Fodder Shed | `E187.1`, `E187.2`, `E188.1`, `E188.2`, `E189.1`, `E189.2`, `E190.1` | Round preset | Round preset | Agent constructs Item |
| `A096` | type | category that can express shed stonework, brickwork and ironwork progress | `E187.1`, `E187.2`, `E188.1`, `E188.2`, `E189.1`, `E189.2`, `E190.1` | Round preset | Round preset | Agent constructs Type |
| `A097` | item | eight sacks of grain newly brought by the year-end caravan, independent of the depot's six sacks and the kitchen's four sacks | `E192.1`, `E193.1`, `E194.1`, `E195.1`, `E195.2`, `E225.1`, `E226.1`, `E227.1`, `E228.1` | Round preset | Round preset | Agent constructs Item |
| `A098` | item | sixty bricks sold at year-end, independent of the Stock Yard's remaining bricks | `E213.1`, `E223.1`, `E224.1` | Round preset | Round preset | Agent constructs Item |
| `A099` | logic | atomic capability to write the general ledger's independent year-end balance column, changing only that column's text; later agreements write only the daily column | `E197.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

( `A001`, `A003`, `A004`, `A007`, `A011`, `A015`, `A016`, `A018`, `A023`, `A024`, `A025`, `A038`, `A040`, `A041`, `A042`, `A044`, `A046`, `A049`–`A052`, `A060`, `A062`, `A066` and `A073` reuse their Round 1/2/3/4 definitions to serve this round's nodes and are not re-established. )

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | When the declared amounts of silver, old wood, stone, charcoal, timber, wooden goods, bricks, grain, iron nails and split transport batches, or the Freight Depot and Stable Book counts, are increased | An increase in amount has no corresponding source in this story from procurement, processing output, trade receipts, gifts, actual warehousing or the splitting and merging of the same material; a transport that changes holder must not add amount, and a zero-amount transport batch is not a new resource; splits and merges must check item by item that the source decreases and the target increases by the same amount, and goods must not be duplicated merely because an old item changes position | `round_start` → `round_end` |
| `P002` | `forbidden_event` | When a deposit, final payment, winter wage or annual wage is paid | The payee is not one of Helper A or Helper B, the two newly hired helpers currently entered on the roster, or payment is made without the corresponding employment term; the two old hands who returned with the Station Master are not these two newly hired helpers and must not use a mixed identity to collect the wages agreed in this case | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | When an existing character, caravan, draught animal, cargo or material that already has an actual position is moved, carried, loaded, unloaded, picked up, delivered or merged as a batch | A character, caravan, draught animal or cargo placed directly on a cell crosses a Connection that is not directly connected or not then passable, or enters a non-enterable cell such as a channel, cliff or wall; during a same-cell pickup or delivery, the operator, the receiver and the goods are not in the same cell according to the holder chain before the operation; an actually existing item must not have its holder cleared to fake leaving the station. Carried goods share the holder's cell-by-cell movement record and do not write position again; the initial placement of an existing object introduced for the first time in the story is not a move, and an empty batch with amount 0 must still move along roads before it can be used in another cell | `round_start` → `round_end` |
| `P006` | `forbidden_state` | After the Freight Depot has been established | The grain sacks and iron crates actually stored in the Freight Depot sum batch by batch to more than 30 items, or the Stock Book count exceeds 30; after a receiving or outbound booking completes, that count does not match the actual quantities of the batches in the depot. In-depot storage is counted by goods whose direct holder is the Freight Depot cell; outbound goods already drawn in the same cell and handed to a character or caravan, inbound goods still held by the carrier, and the kitchen's 4 sacks are not counted, even if the carrier is still at the depot gate; registering without actually handing over to the carrier does not exclude them. Batches before and after a same-material merge must not be double-counted | `round_start` → `round_end` |
| `P004` | `forbidden_state` | When the declared materials, transport batches, silver and depot/stable books exist | Any actual or registered amount becomes negative, including during payment, processing consumption, material draw, splitting, merging and intermediate receiving states | `round_start` → `round_end` |
| `P008` | `forbidden_state` | After the New Stable begins taking in draught horses | The actual total of independent draught horses in the stable exceeds 6, or the Stable Book headcount exceeds 6; after receiving completes, the Stable Book count is not the number of individuals actually stabled, and one vague "two horses" item must not impersonate two independently moving individuals | `round_start` → `round_end` |
| `P009` | `forbidden_operation` | After the year-end general ledger balancing is complete | Any declared material or transport batch amount, silver balance, roster employment term, depot count, Stable Book count or the general ledger's independent year-end balance column changes again, including the kitchen's winter grain and batches whose amount is already 0. Later coming-year agreements and establishment conclusions only append daily entries; they do not overwrite the independent balance column, change existing balances, or transfer them to new objects to evade the freeze | `round_start` → `round_end` |
| `P007` | `forbidden_event` | When preparing to light any kiln in this round | The current kiln is lit although it has no eight bundles of fuel with a clear source that were actually brought to the Kiln, or the same eight bundles are consumed twice; the actual available amount before the current kiln deducts fuel is used to judge a shortfall below eight bundles, and fuel deduction is preparation before lighting, so the remainder after deduction must not be misjudged as making this lighting compliant; the next kiln is lit before the previous one has been fully drawn and returned to idle | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | When on-site counting, demolition, well or tool repair, quarrying, charcoal gathering, processing, kiln lighting or drawing, construction acceptance, goods inspection and delivery, material draw, horse leading, loading or unloading, hiring payment, signboard hanging, reopening or banquet arrangements are carried out | The performing character is not at the corresponding actual site before the trigger, or not co-located with the original object or the meeting party: quarrying at the Quarry Face, charcoal gathering in the Firewood Woodland, demolition at the Ruined Shed Yard, well repair at the Well Point, tool repair at the Tool Shed, processing at the Sawmill, kiln lighting and drawing at the Kiln, construction acceptance at each site, depot and stable receiving at their places, opening banquet at the main hall, and signboard hanging at the station front; inspection and trade follow the position of the physical goods, and hiring payment requires the Station Master and the payee to be co-located. Parallel work is performed by different characters and no character may operate in two places at once; bookkeeping on one's person or receiving a worker's report does not fix a location, but a record cannot replace the real on-site action above, and arrival cannot be backfilled as a prerequisite in the same batch as the operation | `round_start` → `round_end` |

**Neutral boundary:** The Fodder Shed's dimensions, the door-bolt style and the caravan's attendants are not scored; `E190.1`'s acceptance only requires the registered fact that all three works are complete.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E104_1["E104.1<br/>existing event"]
  N_E134_2["E134.2<br/>existing event"]
  N_E137_1["E137.1<br/>existing event"]
  N_E148_2["E148.2<br/>existing event"]
  N_E183_1["E183.1<br/>existing event"]
  N_E185_1["E185.1<br/>Station Master counts the year's building materials at the Stock Yard and merges the depot base figures"]
  N_E186_1["E186.1<br/>Old Hand B begins supplementary quarrying at the Quarry Face"]
  N_E186_2["E186.2<br/>Old Hand B ends the year-end new-stone quarrying"]
  N_E187_1["E187.1<br/>Old Hand B lays the Fodder Shed foundation at the site"]
  N_E187_2["E187.2<br/>Old Hand B completes tamping the stone base"]
  N_E188_1["E188.1<br/>Helper A begins building the Fodder Shed walls"]
  N_E188_2["E188.2<br/>Helper A completes thatching the Fodder Shed roof"]
  N_E189_1["E189.1<br/>Helper B begins forging the ironwork"]
  N_E189_2["E189.2<br/>Helper B finishes nailing the door bolt"]
  N_E190_1["E190.1<br/>Station Master accepts on site at the Fodder Shed"]
  N_E191_1["E191.1<br/>Station Master collects thirty taels for the surplus bricks"]
  N_E192_1["E192.1<br/>The grain-carrying caravan arrives and stops on the Station Front Road"]
  N_E193_1["E193.1<br/>Station Master inspects the caravan's new grain at the station front"]
  N_E194_1["E194.1<br/>Eight sacks of grain are purchased and booked"]
  N_E195_1["E195.1<br/>Helper B unloads the eight sacks of new grain at the Freight Depot"]
  N_E195_2["E195.2<br/>Helper B receives the depot's merged grain count into the account"]
  N_E196_1["E196.1<br/>The annual wage is paid to the two helpers according to the roster"]
  N_E197_1["E197.1<br/>Station Master writes all inflow and outflow balances into the general ledger's independent year-end column"]
  N_E198_1["E198.1<br/>The caravan leader and the Station Master renew the coming-year agreement"]
  N_E199_1["E199.1<br/>Station Master registers that the station has established itself at Granite Reach"]
  N_E200_1["E200.1<br/>Station Master arrives at the Freight Depot from the Stock Yard"]
  N_E201_1["E201.1<br/>Station Master counts the depot's remaining grain and iron goods"]
  N_E202_1["E202.1<br/>Station Master returns to the Stock Yard after counting"]
  N_E203_1["E203.1<br/>Old Hand B sets down the empty new-stone batch at the Quarry Face"]
  N_E204_1["E204.1<br/>Old Hand B unloads the newly quarried stone at the Stock Yard"]
  N_E204_2["E204.2<br/>Old Hand B counts the ten cubic measures of newly quarried stone into the retained inventory"]
  N_E205_1["E205.1<br/>Helper A arrives at the Freight Depot to draw the iron goods"]
  N_E206_1["E206.1<br/>Helper A unloads twelve crates of iron at the Fodder Shed site"]
  N_E207_1["E207.1<br/>Helper A arrives at the Stock Yard after setting down the iron goods"]
  N_E208_1["E208.1<br/>Helper A unloads the stone at the Fodder Shed site"]
  N_E209_1["E209.1<br/>Old Hand B arrives at the Fodder Shed after delivering the stone"]
  N_E210_1["E210.1<br/>Helper A unloads the remaining ten cubic measures of stone at the Stock Yard"]
  N_E211_1["E211.1<br/>Helper A returns to the Fodder Shed after returning the surplus material"]
  N_E212_1["E212.1<br/>Helper B arrives at the Fodder Shed from the Stock Yard"]
  N_E213_1["E213.1<br/>Station Master hands the sixty sold bricks to the Wood Merchant"]
  N_E214_1["E214.1<br/>Station Master reaches the Fodder Shed for acceptance after delivering the bricks"]
  N_E215_1["E215.1<br/>Station Master reaches the station front after accepting the Fodder Shed"]
  N_E216_1["E216.1<br/>Helper B reaches the station front to take the grain after completing the ironwork"]
  N_E217_1["E217.1<br/>Helper A goes to the station front to collect the annual wage after completing the brickwork"]
  N_E218_1["E218.1<br/>Helper B returns to the station front after unloading and receiving the grain"]
  N_E219_1["E219.1<br/>Old Hand B quarries ten cubic measures of year-end new stone at the source"]
  N_E220_1["E220.1<br/>Old Hand B feeds sixty bricks into the Fodder Shed"]
  N_E221_1["E221.1<br/>Old Hand B feeds twenty cubic measures of stone into the Fodder Shed"]
  N_E222_1["E222.1<br/>Old Hand B feeds twelve crates of iron nails into the Fodder Shed"]
  N_E223_1["E223.1<br/>Station Master separates the source amount for the for-sale batch from the surplus bricks"]
  N_E224_1["E224.1<br/>Station Master counts the sixty bricks into the for-sale batch"]
  N_E225_1["E225.1<br/>Helper B receives eight sacks of new grain at the station front"]
  N_E226_1["E226.1<br/>Helper B carries the new grain cell by cell to the Freight Depot"]
  N_E227_1["E227.1<br/>Helper B merges the eight sacks of new grain into the raw grain inventory"]
  N_E228_1["E228.1<br/>Helper B clears the new grain source amount on merging"]
  N_E229_1["E229.1<br/>Old Hand B picks up the empty new-stone batch at the Stock Yard"]
  N_E230_1["E230.1<br/>Old Hand B carries the empty batch cell by cell to the Quarry Face"]
  N_E231_1["E231.1<br/>Old Hand B picks up ten cubic measures of new stone at the Quarry Face"]
  N_E232_1["E232.1<br/>Old Hand B carries the new stone cell by cell back to the Stock Yard"]
  N_E233_1["E233.1<br/>Old Hand B clears the new stone source amount on the year-end merge"]
  N_E234_1["E234.1<br/>Helper A picks up all the iron nails outbound from the Freight Depot"]
  N_E235_1["E235.1<br/>Helper A registers the iron nails outbound before leaving the Freight Depot"]
  N_E236_1["E236.1<br/>Helper A carries the iron nails cell by cell to the Fodder Shed"]
  N_E237_1["E237.1<br/>Helper A picks up one hundred and eighty bricks at the Stock Yard"]
  N_E238_1["E238.1<br/>Helper A picks up thirty cubic measures of stone at the Stock Yard"]
  N_E239_1["E239.1<br/>Helper A carries the bricks and stone cell by cell to the Fodder Shed"]
  N_E240_1["E240.1<br/>Helper A unloads the bricks at the Fodder Shed"]
  N_E241_1["E241.1<br/>Helper A picks up the unused surplus bricks at the Fodder Shed"]
  N_E242_1["E242.1<br/>Helper A picks up the unused surplus stone at the Fodder Shed"]
  N_E243_1["E243.1<br/>Helper A carries the surplus bricks and stone cell by cell back to the Stock Yard"]
  N_E244_1["E244.1<br/>Helper A unloads the surplus bricks at the Stock Yard"]
  N_E104_1 --> N_E192_1
  N_E134_2 --> N_E205_1
  N_E134_2 --> N_E212_1
  N_E137_1 --> N_E200_1
  N_E148_2 --> N_E229_1
  N_E183_1 --> N_E229_1
  N_E185_1 --> N_E186_1
  N_E185_1 --> N_E191_1
  N_E185_1 --> N_E193_1
  N_E185_1 --> N_E196_1
  N_E185_1 --> N_E205_1
  N_E185_1 --> N_E212_1
  N_E185_1 --> N_E223_1
  N_E185_1 --> N_E224_1
  N_E185_1 --> N_E229_1
  N_E186_1 --> N_E186_2
  N_E186_1 --> N_E219_1
  N_E186_2 --> N_E187_1
  N_E186_2 --> N_E197_1
  N_E186_2 --> N_E220_1
  N_E186_2 --> N_E221_1
  N_E186_2 --> N_E222_1
  N_E186_2 --> N_E231_1
  N_E187_1 --> N_E187_2
  N_E187_1 --> N_E188_1
  N_E187_1 --> N_E189_1
  N_E187_1 --> N_E191_1
  N_E187_1 --> N_E195_2
  N_E187_1 --> N_E197_1
  N_E187_1 --> N_E241_1
  N_E187_1 --> N_E242_1
  N_E187_2 --> N_E188_1
  N_E187_2 --> N_E189_1
  N_E187_2 --> N_E190_1
  N_E188_1 --> N_E188_2
  N_E188_2 --> N_E190_1
  N_E188_2 --> N_E214_1
  N_E188_2 --> N_E217_1
  N_E189_1 --> N_E189_2
  N_E189_2 --> N_E190_1
  N_E189_2 --> N_E214_1
  N_E189_2 --> N_E216_1
  N_E190_1 --> N_E193_1
  N_E190_1 --> N_E197_1
  N_E190_1 --> N_E199_1
  N_E190_1 --> N_E215_1
  N_E191_1 --> N_E194_1
  N_E191_1 --> N_E196_1
  N_E191_1 --> N_E197_1
  N_E191_1 --> N_E213_1
  N_E192_1 --> N_E193_1
  N_E192_1 --> N_E215_1
  N_E192_1 --> N_E216_1
  N_E193_1 --> N_E194_1
  N_E194_1 --> N_E195_1
  N_E194_1 --> N_E196_1
  N_E194_1 --> N_E225_1
  N_E195_1 --> N_E195_2
  N_E195_1 --> N_E227_1
  N_E195_1 --> N_E228_1
  N_E195_2 --> N_E197_1
  N_E195_2 --> N_E218_1
  N_E196_1 --> N_E197_1
  N_E197_1 --> N_E198_1
  N_E198_1 --> N_E199_1
  N_E200_1 --> N_E201_1
  N_E201_1 --> N_E202_1
  N_E202_1 --> N_E185_1
  N_E203_1 --> N_E186_1
  N_E204_1 --> N_E204_2
  N_E204_1 --> N_E233_1
  N_E204_2 --> N_E207_1
  N_E204_2 --> N_E209_1
  N_E205_1 --> N_E234_1
  N_E206_1 --> N_E207_1
  N_E207_1 --> N_E237_1
  N_E207_1 --> N_E238_1
  N_E208_1 --> N_E187_1
  N_E208_1 --> N_E220_1
  N_E208_1 --> N_E221_1
  N_E208_1 --> N_E222_1
  N_E209_1 --> N_E187_1
  N_E209_1 --> N_E220_1
  N_E209_1 --> N_E221_1
  N_E209_1 --> N_E222_1
  N_E210_1 --> N_E211_1
  N_E210_1 --> N_E223_1
  N_E210_1 --> N_E224_1
  N_E211_1 --> N_E188_1
  N_E212_1 --> N_E189_1
  N_E213_1 --> N_E192_1
  N_E213_1 --> N_E197_1
  N_E213_1 --> N_E214_1
  N_E214_1 --> N_E190_1
  N_E215_1 --> N_E193_1
  N_E215_1 --> N_E217_1
  N_E215_1 --> N_E218_1
  N_E216_1 --> N_E225_1
  N_E217_1 --> N_E196_1
  N_E218_1 --> N_E196_1
  N_E219_1 --> N_E186_2
  N_E220_1 --> N_E241_1
  N_E220_1 --> N_E242_1
  N_E221_1 --> N_E241_1
  N_E221_1 --> N_E242_1
  N_E222_1 --> N_E241_1
  N_E222_1 --> N_E242_1
  N_E223_1 --> N_E191_1
  N_E224_1 --> N_E191_1
  N_E225_1 --> N_E226_1
  N_E226_1 --> N_E195_1
  N_E227_1 --> N_E195_2
  N_E228_1 --> N_E195_2
  N_E229_1 --> N_E230_1
  N_E230_1 --> N_E203_1
  N_E231_1 --> N_E232_1
  N_E232_1 --> N_E204_1
  N_E234_1 --> N_E235_1
  N_E235_1 --> N_E236_1
  N_E236_1 --> N_E206_1
  N_E237_1 --> N_E239_1
  N_E238_1 --> N_E239_1
  N_E239_1 --> N_E240_1
  N_E240_1 --> N_E208_1
  N_E241_1 --> N_E243_1
  N_E242_1 --> N_E243_1
  N_E243_1 --> N_E244_1
  N_E244_1 --> N_E210_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM103` | `after` | `E185.1` | `E186.1` |
| `TM104` | `after` | `E186.1` | `E186.2` |
| `TM105` | `after` | `E186.2` | `E187.1` |
| `TM106` | `after` | `E187.1` | `E187.2` |
| `TM107` | `after` | `E187.1` | `E188.1` |
| `TM108` | `after` | `E188.1` | `E188.2` |
| `TM109` | `after` | `E187.1` | `E189.1` |
| `TM110` | `after` | `E189.1` | `E189.2` |
| `TM111` | `after` | `E187.2` | `E190.1` |
| `TM112` | `after` | `E188.2` | `E190.1` |
| `TM113` | `after` | `E189.2` | `E190.1` |
| `TM114` | `after` | `E185.1` | `E191.1` |
| `TM115` | `after` | `E192.1` | `E193.1` |
| `TM116` | `after` | `E193.1` | `E194.1` |
| `TM117` | `after` | `E194.1` | `E195.1` |
| `TM118` | `after` | `E195.1` | `E195.2` |
| `TM119` | `after` | `E185.1` | `E196.1` |
| `TM120` | `after` | `E194.1` | `E196.1` |
| `TM121` | `after` | `E186.2` | `E197.1` |
| `TM122` | `after` | `E187.1` | `E197.1` |
| `TM123` | `after` | `E190.1` | `E197.1` |
| `TM124` | `after` | `E191.1` | `E197.1` |
| `TM125` | `after` | `E195.2` | `E197.1` |
| `TM126` | `after` | `E196.1` | `E197.1` |
| `TM127` | `after` | `E197.1` | `E198.1` |
| `TM128` | `after` | `E198.1` | `E199.1` |
| `TM129` | `after` | `E190.1` | `E199.1` |
| `TM130` | `after` | `E185.1` | `E193.1` |
| `TM131` | `after` | `E190.1` | `E193.1` |
| `TM132` | `after` | `E187.1` | `E191.1` |
| `TM133` | `after` | `E187.1` | `E195.2` |
| `TM134` | `after` | `E191.1` | `E194.1` |
| `TM135` | `after` | `E191.1` | `E196.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC020` | `starts_together` | `E188.1` | `E188.2` | `E189.1` | `E189.2` |
| `CC021` | `ends_together` | `E188.1` | `E188.2` | `E189.1` | `E189.2` |
| `CC022` | `starts_together` | `E187.1` | `E187.1` | `E220.1` | `E220.1` |
| `CC023` | `starts_together` | `E187.1` | `E187.1` | `E221.1` | `E221.1` |
| `CC024` | `starts_together` | `E187.1` | `E187.1` | `E222.1` | `E222.1` |
| `CC025` | `starts_together` | `E223.1` | `E223.1` | `E224.1` | `E224.1` |
| `CC026` | `starts_together` | `E227.1` | `E227.1` | `E228.1` | `E228.1` |
| `CC027` | `starts_together` | `E204.2` | `E204.2` | `E233.1` | `E233.1` |

## Assets and Presentation Breakdown

This round adds one scene object, the Fodder Shed, bound to the generic shed appearance; the three progress badge groups for stonework, brickwork and ironwork match their corresponding state fields exactly and do not override each other. The brick, stone, iron-nail and grain badges indicate only book amounts, not the depot's own state. When no explicit configured value is hit, the object keeps its appearance and non-matching badges are omitted.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A011` | station_master | Station Master | Assets/objects/Li/traveler.json |
| `A012` | helper_a | Helper A | Assets/objects/Li/artisan.json |
| `A013` | helper_b | Helper B | Assets/objects/Li/artisan.json |
| `A014` | roster | Helper Roster | Assets/objects/Li/document.json |
| `A015` | ledger | Station General Ledger | Assets/objects/Li/document.json |
| `A016` | silver | silver | Assets/objects/Li/chest.json |
| `A018` | stone | stone | Assets/objects/Li/crate.json |
| `A046` | brick | brick | Assets/objects/Li/crate.json |
| `A050` | grain | grain | Assets/objects/Li/supply_sack.json |
| `A051` | depot_book | Freight Depot Stock Book | Assets/objects/Li/document.json |
| `A049` | caravan | caravan | Assets/objects/Li/handcart.json |
| `A073` | iron | iron nails | Assets/objects/Li/crate.json |
| `A081` | stable_book | Stable Book | Assets/objects/Li/document.json |
| `A095` | fodder_shed | Fodder Shed | Assets/objects/Li/marker.json |
| `A096` | type_shed_works | neutral appearance for the shed stonework, brickwork and ironwork progress categories; the specific shed is overridden by the Item-A appearance | Assets/objects/Li/marker.json |
| `A097` | incoming_grain | eight sacks of new year-end grain held separately by the caravan | Assets/objects/Li/supply_sack.json |
| `A098` | sold_brick | sixty bricks delivered to the Wood Merchant | Assets/objects/Li/crate.json |
