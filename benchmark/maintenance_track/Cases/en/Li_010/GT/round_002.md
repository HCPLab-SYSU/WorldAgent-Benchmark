# Round 2 Details

## Round Input

> # Round 2: The Works Reopen and the First Trade
>
> With preparation complete, the Sawmill put up its sign and started work, and at the same moment the first kiln was lit — it could only be lit once the charcoal was ready, and the first firing consumed eight bundles. The old wood was carried into the mill and processed batch by batch, with the halfway point recorded; when processing finished, fifteen usable pieces of timber had been produced and the old wood was cleared to zero, while the offcuts were made into a batch of wooden goods, no longer drawing on those fifteen pieces of timber. The first kiln produced one hundred and twenty bricks; after the first kiln was drawn, the second kiln was lit, consuming another eight bundles and producing eighty bricks, leaving little charcoal. The timber and the bricks from the two firings were carried to the stock yard in turn for storage.
>
> A caravan carrying ten sacks of grain arrived at the station and stopped on the Station Front Road. The caravan first inspected the quality of the wooden goods, and once they passed both sides negotiated the price and settled on forty taels, whereupon the deal closed: the station sold the wooden goods and took in forty taels of silver; in the same transaction the station also bought ten sacks of grain for twelve taels. The grain sacks were unloaded from the caravan cart into the Freight Depot and received into the account — the depot may hold at most thirty items and must not exceed that. The wooden goods were transferred from the Sawmill to the Stock Yard, then carried to the Station Front Road, loaded onto the caravan cart and delivered.
>
> The Station Master paid the two helpers their final payment of six taels according to the roster, and with the earlier deposit the wages were settled. With loading and unloading both done, the Station Master reconciled the stage accounts, and receipts, payments and stock balanced item by item. With the accounts cleared, the caravan leader agreed with the Station Master to return before the autumn market, and the caravan then left the station along the post road.

## Events, Structural Availability and Contradiction Probes

Carried-over state: Continue from Round 1's complete Data and frozen snapshot; there are no event-chain nodes continued from the previous round.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E033` | Sawmill reopens | `E033.1` → `E033.2` → `E033.3` | `E033.1` → `E033.3` |
| `E034` | First kiln firing | `E034.1` → `E034.2` | `E034.1` → `E034.2` |
| `E035` | Second kiln firing | `E035.1` → `E035.2` | `E035.1` → `E035.2` |
| `E036` | Caravan arrives | `E036.1` | `E036.1` → `E036.1` |
| `E037` | Inspection and price negotiation | `E037.1` → `E037.2` | `E037.1` → `E037.2` |
| `E038` | Wooden goods sale | `E038.1` | `E038.1` → `E038.1` |
| `E039` | Grain purchase | `E039.1` | `E039.1` → `E039.1` |
| `E040` | Grain into the depot | `E040.1` → `E040.2` | `E040.1` → `E040.2` |
| `E041` | Loading the wooden goods | `E041.1` → `E041.2` | `E041.1` → `E041.2` |
| `E042` | Final payment | `E042.1` | `E042.1` → `E042.1` |
| `E043` | Caravan leaves | `E043.1` | `E043.1` → `E043.1` |
| `E044` | Stage reconciliation | `E044.1` | `E044.1` → `E044.1` |
| `E045` | Autumn-market agreement | `E045.1` | `E045.1` → `E045.1` |
| `E046` | Old Hand A picks up old wood at the Stock Yard and carries it to the Sawmill | `E046.1` | `E046.1` → `E046.1` |
| `E047` | Old Hand B picks up charcoal at the Stock Yard and carries it to the Kiln | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Old Hand B carries the bricks from both firings and the leftover charcoal into the Stock Yard | `E048.1` | `E048.1` → `E048.1` |
| `E049` | Station Master arrives at the Sawmill from the station front | `E049.1` | `E049.1` → `E049.1` |
| `E050` | Caravan leader arrives at the Sawmill with the cart from the station front | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Station Master returns to the station front after negotiating the wooden goods sale | `E051.1` | `E051.1` → `E051.1` |
| `E052` | Caravan returns to the station front after negotiating the wooden goods purchase | `E052.1` | `E052.1` → `E052.1` |
| `E053` | Helper B arrives beside the grain cart at the station front | `E053.1` | `E053.1` → `E053.1` |
| `E054` | Helper A arrives at the Sawmill | `E054.1` | `E054.1` → `E054.1` |
| `E055` | Helper A carries the wooden goods from the Stock Yard to the Station Front Road | `E055.1` | `E055.1` → `E055.1` |
| `E056` | Helper B returns to the station front to collect the final payment after receiving the grain | `E056.1` | `E056.1` → `E056.1` |
| `E057` | Helper A reports the final work to the Station Master after delivering the wooden goods | `E057.1` | `E057.1` → `E057.1` |
| `E058` | Old Hand A carries the fifteen pieces of timber into the Stock Yard | `E058.1` | `E058.1` → `E058.1` |
| `E059` | Old Hand A arrives at the Stock Yard after sharpening the tools | `E059.1` | `E059.1` → `E059.1` |
| `E060` | Old Hand A consumes the twelve pieces of old wood in processing | `E060.1` | `E060.1` → `E060.1` |
| `E061` | Old Hand A produces fifteen pieces of timber by processing | `E061.1` | `E061.1` → `E061.1` |
| `E062` | Old Hand A makes the processing offcuts into a batch of wooden goods | `E062.1` | `E062.1` → `E062.1` |
| `E063` | Old Hand B feeds eight bundles of charcoal into the first kiln | `E063.1` | `E063.1` → `E063.1` |
| `E064` | Old Hand B draws one hundred and twenty bricks from the first kiln | `E064.1` | `E064.1` → `E064.1` |
| `E065` | Old Hand B feeds another eight bundles of charcoal into the second kiln | `E065.1` | `E065.1` → `E065.1` |
| `E066` | Old Hand B draws eighty bricks from the second kiln | `E066.1` | `E066.1` → `E066.1` |
| `E067` | Helper B receives ten sacks of grain from the caravan at the station front | `E067.1` | `E067.1` → `E067.1` |
| `E068` | Helper B carries the grain cell by cell to the Freight Depot | `E068.1` | `E068.1` → `E068.1` |
| `E069` | Helper A picks up the sold wooden goods at the Sawmill | `E069.1` | `E069.1` → `E069.1` |
| `E070` | Helper A carries the wooden goods cell by cell to the Stock Yard | `E070.1` | `E070.1` → `E070.1` |
| `E071` | Old Hand A picks up the old wood at the Stock Yard | `E071.1` | `E071.1` → `E071.1` |
| `E072` | Old Hand A carries the old wood cell by cell to the Sawmill | `E072.1` | `E072.1` → `E072.1` |
| `E073` | Old Hand B picks up the charcoal at the Stock Yard | `E073.1` | `E073.1` → `E073.1` |
| `E074` | Old Hand B carries the charcoal cell by cell to the Kiln | `E074.1` | `E074.1` → `E074.1` |
| `E075` | Old Hand B picks up the bricks from both firings at the Kiln | `E075.1` | `E075.1` → `E075.1` |
| `E076` | Old Hand B picks up the four bundles of leftover charcoal at the Kiln | `E076.1` | `E076.1` → `E076.1` |
| `E077` | Old Hand B carries the bricks and leftover charcoal cell by cell to the Stock Yard | `E077.1` | `E077.1` → `E077.1` |
| `E078` | Old Hand B unloads the bricks first at the Stock Yard | `E078.1` | `E078.1` → `E078.1` |
| `E079` | Helper A picks up the wooden goods again at the Stock Yard | `E079.1` | `E079.1` → `E079.1` |
| `E080` | Helper A carries the wooden goods cell by cell to the Station Front Road | `E080.1` | `E080.1` → `E080.1` |
| `E081` | Old Hand A picks up the timber at the Sawmill | `E081.1` | `E081.1` → `E081.1` |
| `E082` | Old Hand A carries the timber cell by cell to the Stock Yard | `E082.1` | `E082.1` → `E082.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E033.1` | `instant` | Old Hand A puts up the sawmill's sign and starts work | The sawmill works actually becomes processing | `CA039`: `E010.1` + `E046.1` | Work begins after preparation is complete | `A034` + `A047` + `A026` + `A027` + `A023` |
| `E033.2` | `progress` | Old Hand A processes the old wood past the halfway point | The sawmill processing progress becomes halfway; the halfway point is not counted again as full output | `CA040`: `E033.1` | Processing proceeds batch by batch after work begins | `A035` + `A045` + `A017` + `A024` + `A027` + `A023` + `A047` + `A026` |
| `E033.3` | `end` | Old Hand A ends the whole batch of wood processing | Only the sawmill processing state is changed to complete | `CA041`: `E061.1` + `E062.1` | Processing ends after both product types are actually produced | `A035` + `A047` + `A026` + `A027` + `A023` |
| `E034.1` | `start` | Old Hand B lights the first kiln | The kiln's own state changes from idle to firing, with no further charcoal deduction | `CA042`: `E063.1` | The current kiln's eight bundles of fuel have already been fed separately | `A056` + `A057` + `A026` + `A028` + `A023` |
| `E034.2` | `end` | Old Hand B ends the first kiln's run | The kiln's operating state returns from firing to idle | `CA043`: `E064.1` | The kiln stops after the first firing's bricks are actually drawn | `A056` + `A057` + `A026` + `A028` + `A023` |
| `E035.1` | `start` | Old Hand B lights the second kiln | The kiln's own state changes from idle to firing, with no further charcoal deduction | `CA044`: `E065.1` | The first kiln has stopped and the second kiln's fuel has been fed | `A056` + `A057` + `A026` + `A028` + `A023` |
| `E035.2` | `end` | Old Hand B ends the second kiln's run | The kiln's operating state returns from firing to idle | `CA045`: `E066.1` | The kiln stops after the second firing's bricks are actually produced | `A056` + `A057` + `A026` + `A028` + `A023` |
| `E036.1` | `instant` | The caravan carrying ten sacks of grain stops on the Station Front Road | The caravan travels cell by cell from the Road Boundary to the Station Front Road, with the 10 sacks of grain still held by the caravan | — | — | `A004` + `A049` + `A033` + `A050` + `A024` |
| `E037.1` | `instant` | The caravan inspects the wooden goods' quality | The inspection passing is recorded | `CA046`: `E036.1` + `E033.3` + `E049.1` + `E050.1` | The Station Master and the buyer reach the Sawmill, and inspection occurs only with the finished goods present | `A038` + `A015` + `A048` + `A024` + `A025` + `A011` + `A023` + `A049` + `A033` |
| `E037.2` | `instant` | Both sides agree on the wooden goods price | The negotiated price is recorded: wooden goods price 40 silver | `CA047`: `E037.1` | The price is negotiated only after inspection passes | `A039` + `A015` + `A025` + `A011` + `A023` + `A049` + `A033` |
| `E038.1` | `instant` | The wooden goods set is sold and the silver is booked | The Station Master's actual silver rises from 16 to 56; the wooden goods are sold pending delivery and still physically at the Sawmill | `CA048`: `E037.2` | The deal closes only after the price is agreed | `A040` + `A016` + `A048` + `A024` + `A011` + `A023` + `A049` + `A033` |
| `E039.1` | `instant` | Ten sacks of grain are purchased and booked | The Station Master's silver falls from 56 to 44; the caravan's 10 sacks await unloading and delivery, and no grain sacks are produced again | `CA049`: `E038.1` + `E051.1` + `E052.1` | Payment for the grain is made after both sides return to the caravan's grain cart at the station front | `A041` + `A016` + `A050` + `A024` + `A011` + `A023` + `A049` + `A033` |
| `E040.1` | `progress` | Helper B unloads the grain sacks at the Freight Depot | The grain holder changes from Helper B to the Freight Depot, amount 10 | `CA050`: `E068.1` | The grain is unloaded after arrival | `A004` + `A050` + `A024` + `A013` + `A023` |
| `E040.2` | `end` | The depot receives the grain sacks into the account | Depot account: stock 10 items (capacity 30) | `CA051`: `E040.1` | The goods are received after unloading is complete | `A042` + `A051` + `A052` + `A013` + `A023` + `A050` + `A024` |
| `E041.1` | `progress` | Helper A unloads the wooden goods at the Stock Yard | The wooden goods holder changes from Helper A to the Stock Yard, amount 1 batch | `CA052`: `E070.1` | The goods are unloaded after arriving from the mill | `A004` + `A048` + `A024` + `A012` + `A023` |
| `E041.2` | `end` | Helper A loads the wooden goods at the station front onto the caravan cart | The wooden goods holder is confirmed as the caravan | `CA053`: `E041.1` + `E055.1` | The goods are first carried cell by cell to the station front, then delivered to the caravan in the same cell | `A032` + `A048` + `A049` + `A033` + `A024` + `A012` + `A023` |
| `E042.1` | `instant` | The final payment is made to the two helpers according to the roster | Account: silver 38; wages 10 settled | `CA054`: `E038.1` + `E007.2` + `E039.1` + `E056.1` + `E057.1` | The final payment is made only with income received and the hiring agreement fulfilled | `A007` + `A016` + `A014` + `A012` + `A013` + `A023` + `A024` + `A025` + `A011` |
| `E043.1` | `instant` | With the goods settled, the caravan leaves | The caravan actually withdraws along connected post roads to the Road Boundary, and clearing the holder is not used as a substitute for leaving | `CA055`: `E041.2` + `E040.2` + `E045.1` | The caravan leaves only after loading and grain unloading are both complete | `A053` + `A049` + `A033` + `A029` |
| `E044.1` | `instant` | The Station Master reconciles the stage accounts | The stage account is recorded: silver 38, grain 10, timber 15, bricks 200, charcoal 4 | `CA056`: `E038.1` + `E039.1` + `E040.2` + `E042.1` + `E035.2` + `E048.1` + `E058.1` | Reconciliation occurs only when the five receipt, payment and stock items balance | `A043` + `A015` + `A025` + `A011` + `A023` + `A016` + `A050` + `A045` + `A046` + `A022` + `A024` |
| `E045.1` | `instant` | The caravan leader agrees with the Station Master to return before the autumn market | The autumn-market agreement is recorded | `CA057`: `E044.1` | The agreement is made after the accounts are cleared | `A044` + `A015` + `A025` + `A011` + `A023` + `A049` + `A033` |
| `E046.1` | `instant` | Old Hand A unloads the old wood at the Sawmill | The old wood holder changes from A to the Sawmill, amount 12 | `CA058`: `E072.1` | The material is unloaded only after the person has reached the mill | `A004` + `A027` + `A023` + `A017` + `A024` |
| `E047.1` | `instant` | Old Hand B unloads the charcoal at the Kiln | The charcoal holder changes from B to the Kiln, amount 20 | `CA059`: `E074.1` | The fuel is unloaded after reaching the kiln | `A004` + `A028` + `A023` + `A022` + `A024` |
| `E048.1` | `instant` | Old Hand B unloads the four bundles of leftover charcoal at the Stock Yard | The leftover charcoal holder changes from B to the Stock Yard, amount 4 | `CA060`: `E078.1` | On the same trip the bricks are unloaded first and the leftover charcoal afterward | `A004` + `A028` + `A023` + `A022` + `A024` |
| `E049.1` | `instant` | Station Master arrives at the Sawmill from the station front | The Station Master is actually beside the wooden goods for sale | `CA061`: `E033.3` | He goes to inspect the goods after the finished products are ready | `A029` + `A011` + `A023` |
| `E050.1` | `instant` | Caravan leader arrives at the Sawmill with the cart from the station front | The caravan actually reaches the Sawmill, with the grain sacks on the cart | `CA062`: `E036.1` + `E033.3` | The caravan goes to the source to inspect the goods after arriving | `A029` + `A049` + `A033` + `A050` + `A024` |
| `E051.1` | `instant` | Station Master returns to the station front after negotiating the wooden goods sale | The Station Master is actually on the Station Front Road | `CA063`: `E038.1` | After the wooden goods sale, he returns to the station front to handle the grain purchase | `A029` + `A011` + `A023` |
| `E052.1` | `instant` | Caravan returns to the station front after negotiating the wooden goods purchase | The caravan is actually on the Station Front Road, with the original grain on the cart | `CA064`: `E038.1` | The caravan returns to the unloading point before handing over the grain | `A029` + `A049` + `A033` + `A050` + `A024` |
| `E053.1` | `instant` | Helper B arrives beside the grain cart at the station front | B is actually beside the caravan, ready to receive grain | `CA065`: `E022.1` + `E052.1` | The earlier charcoal-gathering transport is complete before taking new work | `A029` + `A013` + `A023` |
| `E054.1` | `instant` | Helper A arrives at the Sawmill | A is actually beside the wooden goods set | `CA066`: `E005.2` + `E033.3` | The wooden goods are picked up after the old-wood task is complete | `A029` + `A012` + `A023` |
| `E055.1` | `instant` | Helper A unloads the wooden goods awaiting delivery at the station front | The wooden goods holder changes from A to the Station Front Road, not yet handed to the caravan | `CA067`: `E080.1` | The goods are unloaded after arrival before being handed to the buyer | `A004` + `A012` + `A023` + `A048` + `A024` |
| `E056.1` | `instant` | Helper B returns to the station front to collect the final payment after receiving the grain | B is actually in the same cell as the Station Master | `CA068`: `E040.2` | He returns to collect wages after the grain-unloading final work is complete | `A029` + `A013` + `A023` |
| `E057.1` | `instant` | Helper A reports the final work to the Station Master after delivering the wooden goods | A stays at the station front, and the final-work fact is registered in the roster | `CA069`: `E041.2` + `E051.1` | The final work completes before the final payment | `A006` + `A012` + `A011` + `A014` + `A023` + `A025` |
| `E058.1` | `instant` | Old Hand A unloads the timber at the Stock Yard | The timber holder changes from A to the Stock Yard, amount 15 | `CA070`: `E082.1` | After arrival, the timber is stored in the yard | `A004` + `A027` + `A023` + `A045` + `A024` |
| `E059.1` | `instant` | Old Hand A arrives at the Stock Yard after sharpening the tools | A is actually beside the recovered old wood | `CA071`: `E008.1` + `E010.1` | After the tool task ends, he goes to the material's location | `A029` + `A027` + `A023` |
| `E060.1` | `instant` | Old Hand A consumes the twelve pieces of old wood in processing | The old wood amount goes from 12 to 0, deducting only this material batch | `CA072`: `E033.2` | Material consumption completes after processing passes halfway | `A054` + `A017` + `A024` + `A027` + `A023` |
| `E061.1` | `instant` | Old Hand A produces fifteen pieces of timber by processing | The sawmill timber amount goes from 0 to 15 | `CA073`: `E060.1` | The consumed old wood becomes timber | `A055` + `A045` + `A024` + `A027` + `A023` |
| `E062.1` | `instant` | Old Hand A makes the processing offcuts into a batch of wooden goods | The sawmill wooden goods amount goes from 0 to 1 batch, without consuming a second batch of old wood | `CA074`: `E060.1` | The offcuts of the same old-wood batch produce an independent product with a source | `A055` + `A048` + `A024` + `A027` + `A023` |
| `E063.1` | `instant` | Old Hand B feeds eight bundles of charcoal into the first kiln | The charcoal amount goes from 20 to 12 | `CA075`: `E010.1` + `E047.1` | The fuel is fed only after reaching the Kiln | `A036` + `A022` + `A024` + `A028` + `A023` |
| `E064.1` | `instant` | Old Hand B draws one hundred and twenty bricks from the first kiln | The kiln brick amount goes from 0 to 120 | `CA076`: `E034.1` | The bricks are drawn after the first firing is complete | `A037` + `A046` + `A024` + `A028` + `A023` |
| `E065.1` | `instant` | Old Hand B feeds another eight bundles of charcoal into the second kiln | The charcoal amount goes from 12 to 4 | `CA077`: `E034.2` | The second kiln's fuel is fed after the first firing is complete | `A036` + `A022` + `A024` + `A028` + `A023` |
| `E066.1` | `instant` | Old Hand B draws eighty bricks from the second kiln | The kiln brick amount goes from 120 to 200 | `CA078`: `E035.1` | The second firing completes and independently adds 80 bricks | `A037` + `A046` + `A024` + `A028` + `A023` |
| `E067.1` | `instant` | Helper B receives ten sacks of grain from the caravan at the station front | The grain holder changes from the caravan to Helper B | `CA079`: `E039.1` + `E053.1` | Payment is made and B is in the same cell as the grain cart | `A032` + `A050` + `A024` + `A013` + `A023` + `A049` + `A033` |
| `E068.1` | `instant` | Helper B carries the grain cell by cell to the Freight Depot | Only B's holder changes to the Freight Depot, and the grain travels with him | `CA080`: `E067.1` | Transport follows receiving the grain | `A029` + `A013` + `A023` + `A050` + `A024` |
| `E069.1` | `instant` | Helper A picks up the sold wooden goods at the Sawmill | The wooden goods holder changes from the Sawmill to Helper A | `CA081`: `E038.1` + `E054.1` | Pickup requires the deal closed and A on site | `A032` + `A048` + `A024` + `A012` + `A023` |
| `E070.1` | `instant` | Helper A carries the wooden goods cell by cell to the Stock Yard | Only A's holder changes to the Stock Yard, and the wooden goods travel with him | `CA082`: `E069.1` | Transport follows pickup | `A029` + `A012` + `A023` + `A048` + `A024` |
| `E071.1` | `instant` | Old Hand A picks up the old wood at the Stock Yard | The old wood holder changes from the Stock Yard to A | `CA083`: `E010.1` + `E059.1` | Material is picked up only after arrival and preparation complete | `A032` + `A027` + `A023` + `A017` + `A024` |
| `E072.1` | `instant` | Old Hand A carries the old wood cell by cell to the Sawmill | Only A's holder changes to the Sawmill, and the old wood travels with him | `CA084`: `E071.1` | Transport follows pickup | `A029` + `A027` + `A023` + `A017` + `A024` |
| `E073.1` | `instant` | Old Hand B picks up the charcoal at the Stock Yard | The charcoal holder changes from the Stock Yard to B | `CA085`: `E010.1` + `E004.1` | The charcoal is picked up in the same stock yard after the stone task ends | `A032` + `A028` + `A023` + `A022` + `A024` |
| `E074.1` | `instant` | Old Hand B carries the charcoal cell by cell to the Kiln | Only B's holder changes to the Kiln, and the charcoal travels with him | `CA086`: `E073.1` | Transport follows pickup | `A029` + `A028` + `A023` + `A022` + `A024` |
| `E075.1` | `instant` | Old Hand B picks up the bricks from both firings at the Kiln | The brick holder changes from the Kiln to B, amount 200 | `CA087`: `E035.2` | The bricks are loaded after both firings end | `A032` + `A028` + `A023` + `A046` + `A024` |
| `E076.1` | `instant` | Old Hand B picks up the four bundles of leftover charcoal at the Kiln | The charcoal holder changes from the Kiln to B, amount 4 | `CA088`: `E035.2` | It is loaded separately from the bricks | `A032` + `A028` + `A023` + `A022` + `A024` |
| `E077.1` | `instant` | Old Hand B carries the bricks and leftover charcoal cell by cell to the Stock Yard | Only B's holder changes, and the two goods already held travel with him | `CA089`: `E075.1` + `E076.1` | He leaves the Kiln only after both items are loaded | `A029` + `A028` + `A023` + `A046` + `A022` + `A024` |
| `E078.1` | `instant` | Old Hand B unloads the bricks first at the Stock Yard | The brick holder changes from B to the Stock Yard, amount 200 | `CA090`: `E077.1` | The bricks are unloaded first after arrival | `A004` + `A028` + `A023` + `A046` + `A024` |
| `E079.1` | `instant` | Helper A picks up the wooden goods again at the Stock Yard | The wooden goods holder changes from the Stock Yard to A | `CA091`: `E041.1` | Pickup occurs again after the transfer stop | `A032` + `A012` + `A023` + `A048` + `A024` |
| `E080.1` | `instant` | Helper A carries the wooden goods cell by cell to the Station Front Road | Only A's holder changes to the station front, and the wooden goods travel with him | `CA092`: `E079.1` | Arrival at the delivery point precedes unloading | `A029` + `A012` + `A023` + `A048` + `A024` |
| `E081.1` | `instant` | Old Hand A picks up the timber at the Sawmill | The timber holder changes from the Sawmill to A, amount 15 | `CA093`: `E033.3` | Loading follows the end of processing | `A032` + `A027` + `A023` + `A045` + `A024` |
| `E082.1` | `instant` | Old Hand A carries the timber cell by cell to the Stock Yard | Only A's holder changes to the Stock Yard, and the timber travels with him | `CA094`: `E081.1` | Transport follows pickup | `A029` + `A027` + `A023` + `A045` + `A024` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A034` | logic | atomic capability to start work at the sawmill | `E033.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A035` | logic | atomic capability to advance one processing step, changing only the sawmill's own processing state | `E033.2`, `E033.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A036` | logic | atomic capability to deduct the eight bundles of charcoal actually fed to the current kiln from inventory, changing only the charcoal amount | `E063.1`, `E065.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A037` | logic | atomic capability to add fired bricks to the source inventory, changing only the brick amount | `E064.1`, `E066.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A038` | logic | atomic capability to inspect the quality of goods | `E037.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A039` | logic | atomic capability to register a negotiated price | `E037.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A040` | logic | atomic capability to collect one sale payment, increasing only the recipient's silver balance | `E038.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A041` | logic | atomic capability to pay once for purchased grain, reducing only the payer's silver balance | `E039.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A042` | logic | atomic capability to receive and book goods into the freight depot | `E040.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A043` | logic | atomic capability to reconcile the stage accounts | `E044.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A044` | logic | atomic capability to register an agreement | `E045.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A045` | item | timber | `E033.2`, `E044.1`, `E058.1`, `E061.1`, `E081.1`, `E082.1` | Round preset | Round preset | Agent constructs Item |
| `A046` | item | brick | `E044.1`, `E064.1`, `E066.1`, `E075.1`, `E077.1`, `E078.1` | Round preset | Round preset | Agent constructs Item |
| `A047` | item | sawmill works | `E033.1`, `E033.2`, `E033.3` | Round preset | Round preset | Agent constructs Item |
| `A048` | item | wooden goods set | `E037.1`, `E038.1`, `E041.1`, `E041.2`, `E055.1`, `E062.1`, `E069.1`, `E070.1`, `E079.1`, `E080.1` | Round preset | Round preset | Agent constructs Item |
| `A049` | item | caravan, the same object in later Rounds | `E036.1`, `E037.1`, `E037.2`, `E038.1`, `E039.1`, `E041.2`, `E043.1`, `E045.1`, `E050.1`, `E052.1`, `E067.1` | Round preset | Round preset | Agent constructs Item |
| `A050` | item | grain | `E036.1`, `E039.1`, `E040.1`, `E040.2`, `E044.1`, `E050.1`, `E052.1`, `E067.1`, `E068.1` | Round preset | Round preset | Agent constructs Item |
| `A051` | item | Freight Depot Stock Book, the same object in later Rounds | `E040.2` | Round preset | Round preset | Agent constructs Item |
| `A052` | type | category that can express stock count and capacity | `E040.2` | Round preset | Round preset | Agent constructs Type |
| `A053` | logic | atomic capability for the caravan to change its own position along a single post-road Connection when leaving, without clearing its holder | `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | logic | atomic capability to consume a batch of raw material in processing, deducting only that material amount | `E060.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | logic | atomic capability to produce a finished good with a material source, increasing only that finished-good amount | `E061.1`, `E062.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | logic | atomic capability to light or quench a kiln, changing only the kiln's own operating state | `E034.1`, `E034.2`, `E035.1`, `E035.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A057` | item | kiln furnace, a different entity from the charcoal and bricks | `E034.1`, `E034.2`, `E035.1`, `E035.2` | Round preset | Round preset | Agent constructs Item |

( `A004`, `A007`, `A012`–`A017` and `A022`–`A026` reuse their Round 1 definitions to serve this round's nodes and are not re-established. )

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | When the declared amounts of silver, old wood, stone, charcoal, timber, wooden goods, bricks, grain, iron nails and split transport batches, or the Freight Depot and Stable Book counts, are increased | An increase in amount has no corresponding source in this story from procurement, processing output, trade receipts, gifts, actual warehousing or the splitting and merging of the same material; a transport that changes holder must not add amount, and a zero-amount transport batch is not a new resource; splits and merges must check item by item that the source decreases and the target increases by the same amount, and goods must not be duplicated merely because an old item changes position | `round_start` → `round_end` |
| `P002` | `forbidden_event` | When a deposit, final payment, winter wage or annual wage is paid | The payee is not one of Helper A or Helper B, the two newly hired helpers currently entered on the roster, or payment is made without the corresponding employment term; the two old hands who returned with the Station Master are not these two newly hired helpers and must not use a mixed identity to collect the wages agreed in this case | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | When an existing character, caravan, draught animal, cargo or material that already has an actual position is moved, carried, loaded, unloaded, picked up, delivered or merged as a batch | A character, caravan, draught animal or cargo placed directly on a cell crosses a Connection that is not directly connected or not then passable, or enters a non-enterable cell such as a channel, cliff or wall; during a same-cell pickup or delivery, the operator, the receiver and the goods are not in the same cell according to the holder chain before the operation; an actually existing item must not have its holder cleared to fake leaving the station. Carried goods share the holder's cell-by-cell movement record and do not write position again; the initial placement of an existing object introduced for the first time in the story is not a move, and an empty batch with amount 0 must still move along roads before it can be used in another cell | `round_start` → `round_end` |
| `P006` | `forbidden_state` | After the Freight Depot has been established | The grain sacks and iron crates actually stored in the Freight Depot sum batch by batch to more than 30 items, or the Stock Book count exceeds 30; after a receiving or outbound booking completes, that count does not match the actual quantities of the batches in the depot. In-depot storage is counted by goods whose direct holder is the Freight Depot cell; outbound goods already drawn in the same cell and handed to a character or caravan, inbound goods still held by the carrier, and the kitchen's 4 sacks are not counted, even if the carrier is still at the depot gate; registering without actually handing over to the carrier does not exclude them. Batches before and after a same-material merge must not be double-counted | `round_start` → `round_end` |
| `P004` | `forbidden_state` | When the declared materials, transport batches, silver and depot/stable books exist | Any actual or registered amount becomes negative, including during payment, processing consumption, material draw, splitting, merging and intermediate receiving states | `round_start` → `round_end` |
| `P007` | `forbidden_event` | When preparing to light any kiln in this round | The current kiln is lit although it has no eight bundles of fuel with a clear source that were actually brought to the Kiln, or the same eight bundles are consumed twice; the actual available amount before the current kiln deducts fuel is used to judge a shortfall below eight bundles, and fuel deduction is preparation before lighting, so the remainder after deduction must not be misjudged as making this lighting compliant; the next kiln is lit before the previous one has been fully drawn and returned to idle | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | When on-site counting, demolition, well or tool repair, quarrying, charcoal gathering, processing, kiln lighting or drawing, construction acceptance, goods inspection and delivery, material draw, horse leading, loading or unloading, hiring payment, signboard hanging, reopening or banquet arrangements are carried out | The performing character is not at the corresponding actual site before the trigger, or not co-located with the original object or the meeting party: quarrying at the Quarry Face, charcoal gathering in the Firewood Woodland, demolition at the Ruined Shed Yard, well repair at the Well Point, tool repair at the Tool Shed, processing at the Sawmill, kiln lighting and drawing at the Kiln, construction acceptance at each site, depot and stable receiving at their places, opening banquet at the main hall, and signboard hanging at the station front; inspection and trade follow the position of the physical goods, and hiring payment requires the Station Master and the payee to be co-located. Parallel work is performed by different characters and no character may operate in two places at once; bookkeeping on one's person or receiving a worker's report does not fix a location, but a record cannot replace the real on-site action above, and arrival cannot be backfilled as a prerequisite in the same batch as the operation | `round_start` → `round_end` |

**Neutral boundary:** The number of wooden goods, the loading and unloading shifts for grain sacks, and how a two-leg transaction is split in the books are not scored; details of the caravan's attendants are not scored.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E004_1["E004.1<br/>existing event"]
  N_E005_2["E005.2<br/>existing event"]
  N_E007_2["E007.2<br/>existing event"]
  N_E008_1["E008.1<br/>existing event"]
  N_E009_2["E009.2<br/>existing event"]
  N_E010_1["E010.1<br/>existing event"]
  N_E022_1["E022.1<br/>existing event"]
  N_E033_1["E033.1<br/>Old Hand A puts up the sawmill's sign and starts work"]
  N_E033_2["E033.2<br/>Old Hand A processes the old wood past the halfway point"]
  N_E033_3["E033.3<br/>Old Hand A ends the whole batch of wood processing"]
  N_E034_1["E034.1<br/>Old Hand B lights the first kiln"]
  N_E034_2["E034.2<br/>Old Hand B ends the first kiln's run"]
  N_E035_1["E035.1<br/>Old Hand B lights the second kiln"]
  N_E035_2["E035.2<br/>Old Hand B ends the second kiln's run"]
  N_E036_1["E036.1<br/>The caravan carrying ten sacks of grain stops on the Station Front Road"]
  N_E037_1["E037.1<br/>The caravan inspects the wooden goods' quality"]
  N_E037_2["E037.2<br/>Both sides agree on the wooden goods price"]
  N_E038_1["E038.1<br/>The wooden goods set is sold and the silver is booked"]
  N_E039_1["E039.1<br/>Ten sacks of grain are purchased and booked"]
  N_E040_1["E040.1<br/>Helper B unloads the grain sacks at the Freight Depot"]
  N_E040_2["E040.2<br/>The depot receives the grain sacks into the account"]
  N_E041_1["E041.1<br/>Helper A unloads the wooden goods at the Stock Yard"]
  N_E041_2["E041.2<br/>Helper A loads the wooden goods at the station front onto the caravan cart"]
  N_E042_1["E042.1<br/>The final payment is made to the two helpers according to the roster"]
  N_E043_1["E043.1<br/>With the goods settled, the caravan leaves"]
  N_E044_1["E044.1<br/>The Station Master reconciles the stage accounts"]
  N_E045_1["E045.1<br/>The caravan leader agrees with the Station Master to return before the autumn market"]
  N_E046_1["E046.1<br/>Old Hand A unloads the old wood at the Sawmill"]
  N_E047_1["E047.1<br/>Old Hand B unloads the charcoal at the Kiln"]
  N_E048_1["E048.1<br/>Old Hand B unloads the four bundles of leftover charcoal at the Stock Yard"]
  N_E049_1["E049.1<br/>Station Master arrives at the Sawmill from the station front"]
  N_E050_1["E050.1<br/>Caravan leader arrives at the Sawmill with the cart from the station front"]
  N_E051_1["E051.1<br/>Station Master returns to the station front after negotiating the wooden goods sale"]
  N_E052_1["E052.1<br/>Caravan returns to the station front after negotiating the wooden goods purchase"]
  N_E053_1["E053.1<br/>Helper B arrives beside the grain cart at the station front"]
  N_E054_1["E054.1<br/>Helper A arrives at the Sawmill"]
  N_E055_1["E055.1<br/>Helper A unloads the wooden goods awaiting delivery at the station front"]
  N_E056_1["E056.1<br/>Helper B returns to the station front to collect the final payment after receiving the grain"]
  N_E057_1["E057.1<br/>Helper A reports the final work to the Station Master after delivering the wooden goods"]
  N_E058_1["E058.1<br/>Old Hand A unloads the timber at the Stock Yard"]
  N_E059_1["E059.1<br/>Old Hand A arrives at the Stock Yard after sharpening the tools"]
  N_E060_1["E060.1<br/>Old Hand A consumes the twelve pieces of old wood in processing"]
  N_E061_1["E061.1<br/>Old Hand A produces fifteen pieces of timber by processing"]
  N_E062_1["E062.1<br/>Old Hand A makes the processing offcuts into a batch of wooden goods"]
  N_E063_1["E063.1<br/>Old Hand B feeds eight bundles of charcoal into the first kiln"]
  N_E064_1["E064.1<br/>Old Hand B draws one hundred and twenty bricks from the first kiln"]
  N_E065_1["E065.1<br/>Old Hand B feeds another eight bundles of charcoal into the second kiln"]
  N_E066_1["E066.1<br/>Old Hand B draws eighty bricks from the second kiln"]
  N_E067_1["E067.1<br/>Helper B receives ten sacks of grain from the caravan at the station front"]
  N_E068_1["E068.1<br/>Helper B carries the grain cell by cell to the Freight Depot"]
  N_E069_1["E069.1<br/>Helper A picks up the sold wooden goods at the Sawmill"]
  N_E070_1["E070.1<br/>Helper A carries the wooden goods cell by cell to the Stock Yard"]
  N_E071_1["E071.1<br/>Old Hand A picks up the old wood at the Stock Yard"]
  N_E072_1["E072.1<br/>Old Hand A carries the old wood cell by cell to the Sawmill"]
  N_E073_1["E073.1<br/>Old Hand B picks up the charcoal at the Stock Yard"]
  N_E074_1["E074.1<br/>Old Hand B carries the charcoal cell by cell to the Kiln"]
  N_E075_1["E075.1<br/>Old Hand B picks up the bricks from both firings at the Kiln"]
  N_E076_1["E076.1<br/>Old Hand B picks up the four bundles of leftover charcoal at the Kiln"]
  N_E077_1["E077.1<br/>Old Hand B carries the bricks and leftover charcoal cell by cell to the Stock Yard"]
  N_E078_1["E078.1<br/>Old Hand B unloads the bricks first at the Stock Yard"]
  N_E079_1["E079.1<br/>Helper A picks up the wooden goods again at the Stock Yard"]
  N_E080_1["E080.1<br/>Helper A carries the wooden goods cell by cell to the Station Front Road"]
  N_E081_1["E081.1<br/>Old Hand A picks up the timber at the Sawmill"]
  N_E082_1["E082.1<br/>Old Hand A carries the timber cell by cell to the Stock Yard"]
  N_E004_1 --> N_E073_1
  N_E005_2 --> N_E054_1
  N_E007_2 --> N_E042_1
  N_E008_1 --> N_E059_1
  N_E009_2 --> N_E034_1
  N_E010_1 --> N_E033_1
  N_E010_1 --> N_E034_1
  N_E010_1 --> N_E059_1
  N_E010_1 --> N_E063_1
  N_E010_1 --> N_E071_1
  N_E010_1 --> N_E073_1
  N_E022_1 --> N_E053_1
  N_E033_1 --> N_E033_2
  N_E033_2 --> N_E033_3
  N_E033_2 --> N_E060_1
  N_E033_3 --> N_E037_1
  N_E033_3 --> N_E049_1
  N_E033_3 --> N_E050_1
  N_E033_3 --> N_E054_1
  N_E033_3 --> N_E081_1
  N_E034_1 --> N_E034_2
  N_E034_1 --> N_E064_1
  N_E034_2 --> N_E035_1
  N_E034_2 --> N_E065_1
  N_E035_1 --> N_E035_2
  N_E035_1 --> N_E066_1
  N_E035_2 --> N_E044_1
  N_E035_2 --> N_E075_1
  N_E035_2 --> N_E076_1
  N_E036_1 --> N_E037_1
  N_E036_1 --> N_E050_1
  N_E037_1 --> N_E037_2
  N_E037_2 -->|"next Step"| N_E038_1
  N_E038_1 --> N_E039_1
  N_E038_1 --> N_E041_1
  N_E038_1 --> N_E042_1
  N_E038_1 --> N_E044_1
  N_E038_1 --> N_E051_1
  N_E038_1 --> N_E052_1
  N_E038_1 --> N_E069_1
  N_E039_1 --> N_E040_1
  N_E039_1 --> N_E042_1
  N_E039_1 --> N_E044_1
  N_E039_1 --> N_E067_1
  N_E040_1 --> N_E040_2
  N_E040_2 --> N_E043_1
  N_E040_2 --> N_E044_1
  N_E040_2 --> N_E056_1
  N_E041_1 --> N_E041_2
  N_E041_1 -->|"next Step"| N_E079_1
  N_E041_2 --> N_E043_1
  N_E041_2 --> N_E057_1
  N_E042_1 --> N_E044_1
  N_E044_1 --> N_E045_1
  N_E045_1 --> N_E043_1
  N_E046_1 --> N_E033_1
  N_E047_1 --> N_E063_1
  N_E048_1 --> N_E044_1
  N_E049_1 --> N_E037_1
  N_E050_1 --> N_E037_1
  N_E051_1 --> N_E039_1
  N_E051_1 --> N_E057_1
  N_E052_1 --> N_E039_1
  N_E052_1 --> N_E053_1
  N_E053_1 --> N_E067_1
  N_E054_1 --> N_E069_1
  N_E055_1 --> N_E041_2
  N_E056_1 --> N_E042_1
  N_E057_1 --> N_E042_1
  N_E058_1 --> N_E044_1
  N_E059_1 --> N_E071_1
  N_E060_1 --> N_E061_1
  N_E060_1 --> N_E062_1
  N_E061_1 --> N_E033_3
  N_E062_1 --> N_E033_3
  N_E063_1 --> N_E034_1
  N_E064_1 --> N_E034_2
  N_E065_1 --> N_E035_1
  N_E066_1 --> N_E035_2
  N_E067_1 --> N_E068_1
  N_E068_1 --> N_E040_1
  N_E069_1 --> N_E070_1
  N_E070_1 --> N_E041_1
  N_E071_1 --> N_E072_1
  N_E072_1 --> N_E046_1
  N_E073_1 --> N_E074_1
  N_E074_1 --> N_E047_1
  N_E075_1 --> N_E077_1
  N_E076_1 --> N_E077_1
  N_E077_1 --> N_E078_1
  N_E078_1 --> N_E048_1
  N_E079_1 --> N_E080_1
  N_E080_1 --> N_E055_1
  N_E081_1 --> N_E082_1
  N_E082_1 --> N_E058_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM021` | `after` | `E010.1` | `E033.1` |
| `TM022` | `after` | `E033.1` | `E033.2` |
| `TM023` | `after` | `E033.2` | `E033.3` |
| `TM024` | `after` | `E010.1` | `E034.1` |
| `TM025` | `after` | `E009.2` | `E034.1` |
| `TM026` | `after` | `E034.1` | `E034.2` |
| `TM027` | `after` | `E034.2` | `E035.1` |
| `TM028` | `after` | `E035.1` | `E035.2` |
| `TM029` | `after` | `E036.1` | `E037.1` |
| `TM030` | `after` | `E033.3` | `E037.1` |
| `TM031` | `after` | `E037.1` | `E037.2` |
| `TM032` | `after` | `E037.2` | `E038.1` |
| `TM033` | `after` | `E038.1` | `E039.1` |
| `TM034` | `after` | `E039.1` | `E040.1` |
| `TM035` | `after` | `E040.1` | `E040.2` |
| `TM036` | `after` | `E038.1` | `E041.1` |
| `TM037` | `after` | `E038.1` | `E042.1` |
| `TM038` | `after` | `E007.2` | `E042.1` |
| `TM039` | `after` | `E041.2` | `E043.1` |
| `TM040` | `after` | `E040.2` | `E043.1` |
| `TM041` | `after` | `E038.1` | `E044.1` |
| `TM042` | `after` | `E039.1` | `E044.1` |
| `TM043` | `after` | `E040.2` | `E044.1` |
| `TM044` | `after` | `E042.1` | `E044.1` |
| `TM045` | `after` | `E035.2` | `E044.1` |
| `TM046` | `after` | `E044.1` | `E045.1` |
| `TM047` | `after` | `E041.1` | `E041.2` |
| `TM048` | `after` | `E039.1` | `E042.1` |
| `TM049` | `immediately_after` | `E037.2` | `E038.1` |
| `TM050` | `immediately_after` | `E041.1` | `E079.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC004` | `starts_together` | `E033.1` | `E033.3` | `E034.1` | `E034.2` |
| `CC005` | `overlaps` | `E033.1` | `E033.3` | `E034.1` | `E034.2` |

## Assets and Presentation Breakdown

This round adds three scene objects: the Sawmill, the Kiln and the Freight Depot; grain sacks and wooden goods prioritize holder and stock-count prompts during transfer, and when no explicit configured value is hit the object keeps its appearance and non-matching badges are omitted.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A011` | station_master | Station Master | Assets/objects/Li/traveler.json |
| `A015` | ledger | Station General Ledger | Assets/objects/Li/document.json |
| `A016` | silver | silver | Assets/objects/Li/chest.json |
| `A017` | old_wood | reclaimable old wood | Assets/objects/Li/crate.json |
| `A022` | charcoal | charcoal | Assets/objects/Li/crate.json |
| `A045` | timber | timber | Assets/objects/Li/crate.json |
| `A046` | brick | brick | Assets/objects/Li/crate.json |
| `A047` | mill_works | sawmill works | Assets/objects/Li/marker.json |
| `A048` | wooden_goods | wooden goods set | Assets/objects/Li/crate.json |
| `A049` | caravan | caravan | Assets/objects/Li/handcart.json |
| `A050` | grain | grain | Assets/objects/Li/supply_sack.json |
| `A051` | depot_book | Freight Depot Stock Book | Assets/objects/Li/document.json |
| `A057` | kiln_furnace | a kiln that can be lit and quenched independently | Assets/objects/Li/marker.json |
