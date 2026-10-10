# Round 4 Details

## Round Input

> # Round 4: Stocking Up Before Winter
>
> After the station reopened, the first pre-winter period arrived. The Station Master took stock of the Freight Depot, the Stock Yard and the stable one by one, and the pre-winter base figures were entered in the ledger. After the count the lines advanced in parallel: twelve more bundles of charcoal were cut and gathered on the mountain, and a further ten cubic measures of stone were quarried and added to the Stock Yard; these two began at the same moment. Newly gathered materials were counted first at the source, then actually carried to the yard and merged with the existing stock.
>
> With the charcoal ready, the kiln was lit for the third time — it could not be lit with fewer than eight bundles, and this firing again consumed eight bundles and produced sixty bricks. The town's Wood Merchant came to the station to inspect the quality of the timber, and only after it passed was the price negotiated, settling on twenty taels for ten pieces of timber; the timber was sold and the silver was booked. Two draught horses were led from the Station Front Road into the New Stable and received into the Stable Book — the stable may hold at most six horses and must not exceed that, and the headcount at this moment did not exceed the limit. The kitchen drew four sacks of grain from the Freight Depot and carried them along the small back-yard road behind the depot to the Kitchen Yard for the winter, deducting both the grain account and the depot stock; the depot may hold at most thirty items, and this draw did not exceed its limit.
>
> The Station Master rehired the two helpers for the winter according to the roster and paid eight taels of winter wages; the well rig was washed once and the water remained usable. Receipts, payments and stock balanced item by item, the Station Master reconciled the pre-winter accounts and agreed with the Wood Merchant to talk again in early spring. The four sacks of winter grain drawn by the kitchen were kept separately and not mixed into the same batch as the six sacks remaining in the depot; any usable grain mentioned in the general ledger hereafter refers to the grain held in the depot, while the kitchen's winter grain is recorded separately.

## Events, Structural Availability and Contradiction Probes

Carried-over state: Continue from Round 3's complete Data and frozen snapshot; there are no event-chain nodes continued from the previous round, but the silver, grain, timber, bricks, stone, charcoal, iron nails, depot stock and general ledger all reuse the same objects.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E125` | Pre-winter inventory | `E125.1` | `E125.1` → `E125.1` |
| `E126` | Charcoal replenishment | `E126.1` → `E126.2` | `E126.1` → `E126.2` |
| `E127` | Third kiln firing | `E127.1` → `E127.2` | `E127.1` → `E127.2` |
| `E128` | Stone replenishment | `E128.1` → `E128.2` | `E128.1` → `E128.2` |
| `E129` | Timber inspection | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Timber price negotiation | `E130.1` | `E130.1` → `E130.1` |
| `E131` | Timber sold | `E131.1` | `E131.1` → `E131.1` |
| `E132` | Draught horses into the stable | `E132.1` → `E132.2` | `E132.1` → `E132.2` |
| `E133` | Winter grain drawn from the depot | `E133.1` → `E133.2` | `E133.1` → `E133.2` |
| `E134` | Winter rehiring | `E134.1` → `E134.2` | `E134.1` → `E134.2` |
| `E135` | Well winter wash | `E135.1` → `E135.2` | `E135.1` → `E135.2` |
| `E136` | Pre-winter reconciliation | `E136.1` | `E136.1` → `E136.1` |
| `E137` | Year-end agreement | `E137.1` | `E137.1` → `E137.1` |
| `E138` | Station Master arrives at the Freight Depot from the main hall | `E138.1` | `E138.1` → `E138.1` |
| `E139` | Station Master counts the depot's raw grain and iron nails | `E139.1` | `E139.1` → `E139.1` |
| `E140` | Station Master arrives at the Stock Yard from the Freight Depot | `E140.1` | `E140.1` → `E140.1` |
| `E141` | Station Master counts the Stock Yard's building materials and leftover charcoal | `E141.1` | `E141.1` → `E141.1` |
| `E142` | Station Master arrives at the New Stable | `E142.1` | `E142.1` → `E142.1` |
| `E143` | Old Hand B arrives at the Quarry Face | `E143.1` | `E143.1` → `E143.1` |
| `E144` | Helper B arrives at the Firewood Woodland | `E144.1` | `E144.1` → `E144.1` |
| `E145` | Old Hand B carries the new stone into the Stock Yard and merges it | `E145.1` → `E145.2` | `E145.1` → `E145.2` |
| `E146` | Helper B carries the new charcoal into the Stock Yard and merges it | `E146.1` → `E146.2` | `E146.1` → `E146.2` |
| `E147` | Old Hand B picks up the merged charcoal and carries it to the Kiln | `E147.1` | `E147.1` → `E147.1` |
| `E148` | Old Hand B carries the third firing's bricks and leftover charcoal back to the Stock Yard | `E148.1` → `E148.2` | `E148.1` → `E148.2` |
| `E149` | Wood Merchant arrives at the Stock Yard from the station front | `E149.1` | `E149.1` → `E149.1` |
| `E150` | Station Master returns to the Stock Yard after counting the stable | `E150.1` | `E150.1` → `E150.1` |
| `E151` | Station Master hands the ten sold pieces of timber to the Wood Merchant | `E151.1` | `E151.1` → `E151.1` |
| `E152` | Helper B goes to the station front to lead the horses after delivering the new charcoal | `E152.1` | `E152.1` → `E152.1` |
| `E153` | Helper A arrives at the Freight Depot from the stable to draw winter grain | `E153.1` | `E153.1` → `E153.1` |
| `E154` | Old Hand A arrives at the Well Point from the stable | `E154.1` | `E154.1` → `E154.1` |
| `E155` | Helper A returns to the Stock Yard for rehiring after receiving the winter grain | `E155.1` | `E155.1` → `E155.1` |
| `E156` | Helper B returns to the Stock Yard for rehiring after receiving the draught horses | `E156.1` | `E156.1` → `E156.1` |
| `E157` | Station Master separates the source amount of ten pieces for sale from the raw timber | `E157.1` | `E157.1` → `E157.1` |
| `E158` | Station Master counts the ten pieces of timber into the pending-delivery batch | `E158.1` | `E158.1` → `E158.1` |
| `E159` | Helper B leads the first draught horse cell by cell into the stable | `E159.1` | `E159.1` → `E159.1` |
| `E160` | Helper B leads the second draught horse cell by cell into the stable | `E160.1` | `E160.1` → `E160.1` |
| `E161` | Helper B actually gathers twelve bundles of new charcoal in the Firewood Woodland | `E161.1` | `E161.1` → `E161.1` |
| `E162` | Old Hand B actually quarries ten cubic measures of new stone at the Quarry Face | `E162.1` | `E162.1` → `E162.1` |
| `E163` | Helper A separates four sacks of winter grain from the raw grain | `E163.1` | `E163.1` → `E163.1` |
| `E164` | Helper A counts the separated grain into the winter-grain batch | `E164.1` | `E164.1` → `E164.1` |
| `E165` | Helper A picks up the winter grain separated this time at the Freight Depot | `E165.1` | `E165.1` → `E165.1` |
| `E166` | Helper A carries the winter grain along the small yard road cell by cell to the Kitchen Yard | `E166.1` | `E166.1` → `E166.1` |
| `E167` | Station Master rehires Helper A for the winter | `E167.1` | `E167.1` → `E167.1` |
| `E168` | Station Master rehires Helper B for the winter | `E168.1` | `E168.1` → `E168.1` |
| `E169` | Old Hand B feeds eight bundles of charcoal into the third kiln | `E169.1` | `E169.1` → `E169.1` |
| `E170` | Old Hand B draws sixty new bricks from the third kiln | `E170.1` | `E170.1` → `E170.1` |
| `E171` | Old Hand B picks up the new stone at the Quarry Face | `E171.1` | `E171.1` → `E171.1` |
| `E172` | Old Hand B carries the new stone cell by cell to the Stock Yard | `E172.1` | `E172.1` → `E172.1` |
| `E173` | Helper B picks up the new charcoal in the Firewood Woodland | `E173.1` | `E173.1` → `E173.1` |
| `E174` | Helper B carries the new charcoal cell by cell to the Stock Yard | `E174.1` | `E174.1` → `E174.1` |
| `E175` | Old Hand B clears the new stone source amount on merging | `E175.1` | `E175.1` → `E175.1` |
| `E176` | Helper B clears the new charcoal source amount on merging | `E176.1` | `E176.1` → `E176.1` |
| `E177` | Old Hand B picks up the merged charcoal at the Stock Yard | `E177.1` | `E177.1` → `E177.1` |
| `E178` | Old Hand B carries the charcoal cell by cell to the Kiln | `E178.1` | `E178.1` → `E178.1` |
| `E179` | Old Hand B picks up the new bricks at the Kiln | `E179.1` | `E179.1` → `E179.1` |
| `E180` | Old Hand B picks up the leftover charcoal at the Kiln | `E180.1` | `E180.1` → `E180.1` |
| `E181` | Old Hand B carries the new bricks and leftover charcoal cell by cell to the Stock Yard | `E181.1` | `E181.1` → `E181.1` |
| `E182` | Old Hand B unloads the new bricks at the Stock Yard | `E182.1` | `E182.1` → `E182.1` |
| `E183` | Old Hand B clears the new brick source amount on merging | `E183.1` | `E183.1` → `E183.1` |
| `E184` | Helper A registers the four sacks of winter grain drawn at the Freight Depot | `E184.1` | `E184.1` → `E184.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E125.1` | `instant` | Station Master counts at the stable and merges the earlier depot and stock-yard check results | Pre-winter account recorded: depot 22 items, timber 10, bricks 120, stone 10, charcoal 4, silver 23 | `CA145`: `E142.1` | The complete base figures are recorded after visiting and counting all three places one by one | `A001` + `A011` + `A015` + `A023` + `A025` + `A070` + `A075` |
| `E126.1` | `start` | Helper B begins gathering new charcoal in the Firewood Woodland | Helper B's own activity state becomes gathering charcoal | `CA146`: `E125.1` + `E144.1` | The charcoal shortfall is known only after the count | `A030` + `A013` + `A023` |
| `E126.2` | `end` | Helper B ends this new-charcoal gathering task | Only B's activity state returns from gathering to idle | `CA147`: `E161.1` | Work ends only after the new charcoal is actually gathered to quota | `A030` + `A013` + `A023` |
| `E127.1` | `start` | Old Hand B lights the third kiln | Only the kiln's own state changes from idle to firing | `CA148`: `E169.1` | The current kiln's eight bundles of fuel have already been fed separately | `A056` + `A057` + `A026` + `A028` + `A023` |
| `E127.2` | `end` | Old Hand B ends the third kiln's run | Only the kiln's own state returns from firing to idle | `CA149`: `E170.1` | The kiln stops after the new bricks are actually produced | `A056` + `A057` + `A026` + `A028` + `A023` |
| `E128.1` | `start` | Old Hand B begins supplementary quarrying at the Quarry Face | B's activity state becomes quarrying, and the old stone inventory is not inflated when work begins | `CA150`: `E125.1` + `E143.1` | Materials are replenished according to the counted shortfall | `A030` + `A028` + `A023` |
| `E128.2` | `end` | Old Hand B ends this new-stone quarrying | Only B's activity state returns from quarrying to idle | `CA151`: `E162.1` | Work ends after enough new stone is quarried | `A030` + `A028` + `A023` |
| `E129.1` | `instant` | The Wood Merchant and the Station Master inspect the ten pieces of timber at the Stock Yard | The inspection passing is recorded | `CA152`: `E125.1` + `E149.1` + `E150.1` | Inspection requires both goods and a buyer | `A038` + `A015` + `A025` + `A045` + `A083` + `A023` + `A011` |
| `E130.1` | `instant` | Both sides agree on the timber price | The negotiated price is recorded: timber price 20 silver | `CA153`: `E129.1` | The price is negotiated only after inspection passes | `A039` + `A015` + `A025` + `A011` + `A083` + `A023` |
| `E131.1` | `instant` | Station Master collects twenty taels for the timber | Only the Station Master's silver rises from 23 to 43 | `CA154`: `E157.1` + `E158.1` | Payment is collected after the price is agreed and the pending-delivery batch is separated by conservation | `A040` + `A016` + `A024` + `A011` + `A083` + `A023` |
| `E132.1` | `progress` | Helper B leads the horses along the road and reaches the New Stable | Only Helper B's holder changes to the stable, and the two horses each have an independent movement node | `CA155`: `E125.1` + `E152.1` | B moves cell by cell with the horses after being co-located with them at the station front | `A029` + `A013` + `A023` + `A082` + `A091` + `A084` |
| `E132.2` | `end` | The Stable Book receives the draught horses | Stable Book recorded: 2 horses (capacity 6) | `CA156`: `E132.1` + `E159.1` + `E160.1` | Receiving occurs after the person and the two independent individuals actually enter the stable | `A079` + `A081` + `A052` + `A082` + `A084` + `A023` + `A091` + `A013` |
| `E133.1` | `progress` | Helper A unloads the four sacks of winter grain at the Kitchen Yard | The winter grain holder changes from Helper A to the Kitchen Yard, amount 4; the original grain 6 stays in the depot | `CA157`: `E166.1` | Unloading occurs only after the grain is split by conservation, picked up and actually transported to arrival | `A004` + `A085` + `A024` + `A012` + `A023` |
| `E133.2` | `end` | Helper A receives the four sacks of winter grain at the kitchen and registers it | This general-ledger entry records the kitchen's actual receipt of 4 sacks, with the depot outbound already booked as 18, without deducting grain or depot count again | `CA158`: `E133.1` | On-site receiving follows actual unloading, and a record cannot replace arrival | `A001` + `A015` + `A025` + `A085` + `A024` + `A012` + `A023` |
| `E134.1` | `start` | Station Master registers the winter work terms of the two already-rehired helpers in the roster | Only the roster content changes, recording Helper A's and Helper B's winter work and the total winter wages of eight taels | `CA159`: `E167.1` + `E168.1` | The two are registered after each is actually rehired | `A006` + `A014` + `A012` + `A013` + `A025` + `A023` + `A011` |
| `E134.2` | `end` | Eight taels of winter wages are paid | Account: silver 35; winter wages settled | `CA160`: `E134.1` + `E131.1` | Winter wages are paid after rehiring | `A007` + `A016` + `A014` + `A012` + `A013` + `A024` + `A025` + `A023` + `A011` |
| `E135.1` | `start` | Old Hand A begins the winter wash at the Well Point | The well rig is being washed | `CA161`: `E125.1` + `E154.1` | The winter wash is arranged according to the count's conclusion | `A005` + `A020` + `A026` + `A027` + `A023` |
| `E135.2` | `end` | Old Hand A completes the winter wash at the Well Point | The well rig's own state actually returns to usable | `CA162`: `E135.1` | The washing is complete | `A005` + `A020` + `A026` + `A027` + `A023` |
| `E136.1` | `instant` | Station Master reconciles the pre-winter accounts | Pre-winter account recorded: silver 35, grain 6, timber 0, bricks 180, stone 20, charcoal 8, iron nails 12, depot 18; the kitchen separately keeps winter grain 4 and draught horses 2 | `CA163`: `E127.2` + `E128.2` + `E131.1` + `E132.2` + `E133.2` + `E134.2` + `E135.2` + `E145.2` + `E146.2` + `E148.2` + `E151.1` | Reconciliation occurs only when receipts, payments and stock balance item by item | `A043` + `A015` + `A025` + `A011` + `A023` + `A016` + `A050` + `A045` + `A046` + `A018` + `A022` + `A073` + `A085` + `A024` + `A051` + `A052` + `A081` |
| `E137.1` | `instant` | The Wood Merchant and the Station Master agree to talk again in early spring | The year-end agreement is recorded | `CA164`: `E136.1` | The agreement is made after the accounts are cleared | `A044` + `A015` + `A025` + `A011` + `A083` + `A023` |
| `E138.1` | `instant` | Station Master arrives at the Freight Depot from the main hall | The Station Master is actually at the Freight Depot | `CA165`: `E093.1` | The pre-winter stock is counted after the reopening stage ends | `A029` + `A011` + `A023` |
| `E139.1` | `instant` | Station Master counts the depot's raw grain and iron nails | He personally sees grain 10 and iron 12, and the 22 depot items are recorded | `CA166`: `E138.1` | The original goods are counted after reaching the depot | `A001` + `A011` + `A015` + `A025` + `A023` + `A050` + `A073` + `A024` + `A051` + `A052` |
| `E140.1` | `instant` | Station Master arrives at the Stock Yard from the Freight Depot | The Station Master is actually at the Stock Yard | `CA167`: `E139.1` | After checking the depot, he patrols the Stock Yard | `A029` + `A011` + `A023` |
| `E141.1` | `instant` | Station Master counts the Stock Yard's building materials and leftover charcoal | He personally sees timber 10, bricks 120, stone 10 and charcoal 4, and records them | `CA168`: `E140.1` | The original goods' amounts are checked after arrival | `A001` + `A011` + `A023` + `A015` + `A025` + `A045` + `A046` + `A018` + `A022` + `A024` |
| `E142.1` | `instant` | Station Master arrives at the New Stable | The Station Master is actually at the stable | `CA169`: `E141.1` | After checking the Stock Yard, he counts the stable | `A029` + `A011` + `A023` |
| `E143.1` | `instant` | Old Hand B arrives at the Quarry Face | B is actually at the Quarry Face | `CA170`: `E125.1` + `E085.2` | He takes new assigned work after the facade refurbishment ends | `A029` + `A028` + `A023` |
| `E144.1` | `instant` | Helper B arrives at the Firewood Woodland | B is actually at the charcoal-gathering site | `CA171`: `E125.1` + `E089.2` | He goes to the charcoal-gathering site after the iron goods are received | `A029` + `A013` + `A023` |
| `E145.1` | `instant` | Old Hand B unloads the new stone at the Stock Yard | The new stone holder changes from B to the Stock Yard, amount 10 | `CA172`: `E172.1` | Unloading follows actual arrival | `A004` + `A028` + `A023` + `A086` + `A024` |
| `E145.2` | `instant` | Old Hand B counts the merged stone into the retained inventory | Only the original stone amount goes from 10 to 20, in the same Step as clearing the new stone source batch | `CA173`: `E145.1` | The old and new goods are merged by conservation only when both are at the same Stock Yard | `A089` + `A028` + `A023` + `A086` + `A018` + `A024` |
| `E146.1` | `instant` | Helper B unloads the new charcoal at the Stock Yard | The new charcoal holder changes from B to the Stock Yard, amount 12 | `CA174`: `E174.1` | Unloading follows actual arrival | `A004` + `A013` + `A023` + `A087` + `A024` |
| `E146.2` | `instant` | Helper B counts the merged charcoal into the retained inventory | Only the original charcoal amount goes from 4 to 16, in the same Step as clearing the new charcoal source batch | `CA175`: `E146.1` | The two batches are merged only when co-located | `A089` + `A013` + `A023` + `A087` + `A022` + `A024` |
| `E147.1` | `instant` | Old Hand B unloads the merged charcoal at the Kiln | The charcoal holder changes from B to the Kiln, amount 16 | `CA176`: `E178.1` | The fuel is unloaded after transport arrival | `A004` + `A028` + `A023` + `A022` + `A024` |
| `E148.1` | `instant` | Old Hand B unloads the third firing's leftover charcoal at the Stock Yard | The charcoal holder changes from B to the Stock Yard, amount 8 | `CA177`: `E182.1` | On the same trip the new bricks are unloaded first, then the leftover charcoal | `A004` + `A028` + `A023` + `A022` + `A024` |
| `E148.2` | `instant` | Old Hand B counts the merged new bricks into the retained inventory | Only the original brick amount goes from 120 to 180, in the same Step as clearing the new brick source batch | `CA178`: `E148.1` | The two batches are merged by conservation in the same cell | `A089` + `A028` + `A023` + `A090` + `A046` + `A024` |
| `E149.1` | `instant` | Wood Merchant arrives at the Stock Yard from the station front | The Wood Merchant is actually beside the timber | `CA179`: `E125.1` | He inspects at the storage place | `A029` + `A083` + `A023` |
| `E150.1` | `instant` | Station Master returns to the Stock Yard after counting the stable | The Station Master is actually in the same cell as the Wood Merchant and the timber | `CA180`: `E125.1` | After the full count he returns to the Stock Yard for the trade | `A029` + `A011` + `A023` |
| `E151.1` | `instant` | Station Master hands the ten sold pieces of timber to the Wood Merchant | The pending-delivery timber batch holder actually changes to the Wood Merchant, amount kept at 10 | `CA181`: `E131.1` | Delivery is made in the same cell after the deal, and zeroing inventory is not used to fake delivery | `A032` + `A088` + `A024` + `A011` + `A083` + `A023` |
| `E152.1` | `instant` | Helper B goes to the station front to lead the horses after delivering the new charcoal | B actually reaches the Station Front Road where the two draught horses are | `CA182`: `E146.2` | He ends the charcoal-gathering task before leading the horses | `A029` + `A013` + `A023` + `A082` + `A091` + `A084` |
| `E153.1` | `instant` | Helper A arrives at the Freight Depot from the stable to draw winter grain | A is actually beside the depot's raw grain | `CA183`: `E125.1` + `E084.2` | He turns to drawing winter grain after the old tiling work is complete | `A029` + `A012` + `A023` |
| `E154.1` | `instant` | Old Hand A arrives at the Well Point from the stable | A is actually at the Well Point | `CA184`: `E125.1` + `E083.3` | He repairs the well after the stable carpentry is complete | `A029` + `A027` + `A023` |
| `E155.1` | `instant` | Helper A returns to the Stock Yard for rehiring after receiving the winter grain | A is actually in the same cell as the Station Master | `CA185`: `E133.2` + `E150.1` | The winter work agreement is signed after the winter grain reaches the kitchen | `A029` + `A012` + `A023` |
| `E156.1` | `instant` | Helper B returns to the Stock Yard for rehiring after receiving the draught horses | B is actually in the same cell as the Station Master | `CA186`: `E132.2` + `E150.1` | The winter work agreement is signed after the horses are received into the stable | `A029` + `A013` + `A023` |
| `E157.1` | `instant` | Station Master separates the source amount of ten pieces for sale from the raw timber | Only the raw timber amount goes from 10 to 0, in the same Step as the for-sale batch increases | `CA187`: `E130.1` | After the price is agreed, the batch is split by conservation in the same cell | `A089` + `A045` + `A088` + `A024` + `A011` + `A023` |
| `E158.1` | `instant` | Station Master counts the ten pieces of timber into the pending-delivery batch | Only the sold timber batch amount goes from 0 to 10, in the same Step as the raw timber deduction | `CA188`: `E130.1` | Timber is not produced from nothing | `A089` + `A045` + `A088` + `A024` + `A011` + `A023` |
| `E159.1` | `instant` | Helper B leads the first draught horse cell by cell into the stable | Only the first horse's holder changes to the stable | `CA189`: `E152.1` | Before each leg the person and horses are co-located, and the two horses move independently | `A004` + `A082` + `A084` + `A013` + `A023` |
| `E160.1` | `instant` | Helper B leads the second draught horse cell by cell into the stable | Only the second horse's holder changes to the stable | `CA190`: `E152.1` | They arrive in the same Step as B and the first horse | `A004` + `A091` + `A084` + `A013` + `A023` |
| `E161.1` | `instant` | Helper B actually gathers twelve bundles of new charcoal in the Firewood Woodland | Only the new charcoal amount goes from 0 to 12, with the original charcoal 4 still at the Stock Yard | `CA191`: `E126.1` | The amount increases after actual gathering | `A009` + `A087` + `A024` + `A013` + `A023` |
| `E162.1` | `instant` | Old Hand B actually quarries ten cubic measures of new stone at the Quarry Face | Only the new stone amount goes from 0 to 10, with the original stone 10 still at the Stock Yard | `CA192`: `E128.1` | The amount increases after actual gathering | `A003` + `A086` + `A024` + `A028` + `A023` |
| `E163.1` | `instant` | Helper A separates four sacks of winter grain from the raw grain | Only the depot's raw grain amount goes from 10 to 6, in the same Step as the winter grain increases | `CA193`: `E125.1` + `E153.1` | At the depot he splits grain for winter use | `A080` + `A050` + `A085` + `A024` + `A012` + `A023` |
| `E164.1` | `instant` | Helper A counts the separated grain into the winter-grain batch | Only the co-located winter grain amount goes from 0 to 4, in the same Step as the raw grain deduction | `CA194`: `E125.1` + `E153.1` | An independently kept batch is split off by conservation from the same source | `A089` + `A050` + `A085` + `A024` + `A012` + `A023` |
| `E165.1` | `instant` | Helper A picks up the winter grain separated this time at the Freight Depot | Only the winter grain holder changes from the depot to A, with the two amounts and the outbound count updated separately in the same Step, and A holds 4 sacks after submission | `CA195`: `E125.1` + `E153.1` | Picking up in the same cell removes the four sacks from depot storage without moving the remaining raw grain | `A032` + `A085` + `A024` + `A012` + `A023` |
| `E166.1` | `instant` | Helper A carries the winter grain along the small yard road cell by cell to the Kitchen Yard | Only A's holder changes, and the winter grain stays with him | `CA196`: `E163.1` + `E164.1` + `E165.1` + `E184.1` | Transport occurs only after the simultaneous splitting, pickup and outbound registration are all complete | `A029` + `A012` + `A023` + `A085` + `A024` |
| `E167.1` | `instant` | Station Master rehires Helper A for the winter | Only Helper A's employment state changes to winter work | `CA197`: `E125.1` + `E155.1` + `E156.1` | The two have returned to the Stock Yard, and each is rehired one by one | `A031` + `A012` + `A011` + `A023` |
| `E168.1` | `instant` | Station Master rehires Helper B for the winter | Only Helper B's employment state changes to winter work | `CA198`: `E125.1` + `E155.1` + `E156.1` | The roster is not used to replace each individual's employment term | `A031` + `A013` + `A011` + `A023` |
| `E169.1` | `instant` | Old Hand B feeds eight bundles of charcoal into the third kiln | Only the charcoal amount goes from 16 to 8 | `CA199`: `E147.1` | The merged fuel is fed only after actually reaching the Kiln | `A036` + `A022` + `A024` + `A028` + `A023` |
| `E170.1` | `instant` | Old Hand B draws sixty new bricks from the third kiln | Only the Kiln's new brick amount goes from 0 to 60 | `CA200`: `E127.1` | The output follows this kiln's firing | `A037` + `A090` + `A024` + `A028` + `A023` |
| `E171.1` | `instant` | Old Hand B picks up the new stone at the Quarry Face | The new stone holder changes from the Quarry Face to B, amount 10 | `CA201`: `E128.2` | Pickup follows the end of work | `A032` + `A028` + `A023` + `A086` + `A024` |
| `E172.1` | `instant` | Old Hand B carries the new stone cell by cell to the Stock Yard | Only B's holder changes, and the new stone travels with him | `CA202`: `E171.1` | Transport follows pickup | `A029` + `A028` + `A023` + `A086` + `A024` |
| `E173.1` | `instant` | Helper B picks up the new charcoal in the Firewood Woodland | The new charcoal holder changes from the Firewood Woodland to B, amount 12 | `CA203`: `E126.2` | Pickup follows the end of work | `A032` + `A013` + `A023` + `A087` + `A024` |
| `E174.1` | `instant` | Helper B carries the new charcoal cell by cell to the Stock Yard | Only B's holder changes, and the new charcoal travels with him | `CA204`: `E173.1` | Transport follows pickup | `A029` + `A013` + `A023` + `A087` + `A024` |
| `E175.1` | `instant` | Old Hand B clears the new stone source amount on merging | Only the new stone amount goes from 10 to 0, in the same Step as the original stone increases; the empty batch remains at the Stock Yard | `CA205`: `E145.1` | The source end of the co-located conservation merge | `A089` + `A028` + `A023` + `A086` + `A018` + `A024` |
| `E176.1` | `instant` | Helper B clears the new charcoal source amount on merging | Only the new charcoal amount goes from 12 to 0, in the same Step as the original charcoal increases | `CA206`: `E146.1` | The source end of the co-located conservation merge | `A089` + `A013` + `A023` + `A087` + `A022` + `A024` |
| `E177.1` | `instant` | Old Hand B picks up the merged charcoal at the Stock Yard | The charcoal holder changes from the Stock Yard to B, amount 16 | `CA207`: `E145.2` + `E175.1` + `E146.2` + `E176.1` | B's stone delivery, the new-charcoal handover and both merges are all complete | `A032` + `A028` + `A023` + `A022` + `A024` |
| `E178.1` | `instant` | Old Hand B carries the charcoal cell by cell to the Kiln | Only B's holder changes, and the sixteen bundles of charcoal travel with him | `CA208`: `E177.1` | Transport follows pickup | `A029` + `A028` + `A023` + `A022` + `A024` |
| `E179.1` | `instant` | Old Hand B picks up the new bricks at the Kiln | The new brick holder changes from the Kiln to B, amount 60 | `CA209`: `E127.2` | The bricks are picked up after the kiln stops | `A032` + `A028` + `A023` + `A090` + `A024` |
| `E180.1` | `instant` | Old Hand B picks up the leftover charcoal at the Kiln | The charcoal holder changes from the Kiln to B, amount 8 | `CA210`: `E127.2` | The leftover charcoal and new bricks are loaded separately | `A032` + `A028` + `A023` + `A022` + `A024` |
| `E181.1` | `instant` | Old Hand B carries the new bricks and leftover charcoal cell by cell to the Stock Yard | Only B's holder changes, and the two batches travel with him | `CA211`: `E179.1` + `E180.1` | They are carried back after both items are loaded | `A029` + `A028` + `A023` + `A090` + `A022` + `A024` |
| `E182.1` | `instant` | Old Hand B unloads the new bricks at the Stock Yard | The new brick holder changes from B to the Stock Yard, amount 60 | `CA212`: `E181.1` | The goods are unloaded after arrival | `A004` + `A028` + `A023` + `A090` + `A024` |
| `E183.1` | `instant` | Old Hand B clears the new brick source amount on merging | Only the new brick amount goes from 60 to 0, in the same Step as the original bricks increase | `CA213`: `E148.1` | The source end of the two-batch co-located conservation merge | `A089` + `A028` + `A023` + `A090` + `A046` + `A024` |
| `E184.1` | `instant` | Helper A registers the four sacks of winter grain drawn at the Freight Depot | Only the depot count goes from 22 to 18, in the same Step as the raw grain deduction, the winter grain increase and the actual pickup; the final depot holds grain 6 and iron 12 | `CA214`: `E125.1` + `E153.1` | The grain amount and the stock count are deducted together, based on the goods leaving storage | `A042` + `A051` + `A052` + `A050` + `A085` + `A024` + `A012` + `A023` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A079` | logic | atomic capability to receive draught horses at the stable and register the headcount | `E132.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A080` | logic | atomic capability to deduct only the depot's raw grain amount when drawing grain, without moving the whole remaining batch | `E163.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A081` | item | Stable Book, the same object in later Rounds | `E132.2`, `E136.1` | Round preset | Round preset | Agent constructs Item |
| `A082` | item | first draught horse, an independent individual from the second | `E132.1`, `E132.2`, `E152.1`, `E159.1` | Round preset | Round preset | Agent constructs Item |
| `A083` | item | Wood Merchant | `E129.1`, `E130.1`, `E131.1`, `E137.1`, `E149.1`, `E151.1` | Round preset | Round preset | Agent constructs Item |
| `A084` | type | category that can express the identity and location of draught animals and similar livestock | `E132.1`, `E132.2`, `E152.1`, `E159.1`, `E160.1` | Round preset | Round preset | Agent constructs Type |
| `A085` | item | four sacks of kitchen winter grain split from the depot, independent of the depot's remaining grain | `E133.1`, `E133.2`, `E136.1`, `E163.1`, `E164.1`, `E165.1`, `E166.1`, `E184.1` | Round preset | Round preset | Agent constructs Item |
| `A086` | item | newly quarried stone transport batch, independent of the existing Stock Yard stone inventory | `E145.1`, `E145.2`, `E162.1`, `E171.1`, `E172.1`, `E175.1` | Round preset | Round preset | Agent constructs Item |
| `A087` | item | newly gathered charcoal transport batch, independent of the existing leftover charcoal | `E146.1`, `E146.2`, `E161.1`, `E173.1`, `E174.1`, `E176.1` | Round preset | Round preset | Agent constructs Item |
| `A088` | item | timber batch sold to the Wood Merchant, keeping an actual amount of ten pieces | `E151.1`, `E157.1`, `E158.1` | Round preset | Round preset | Agent constructs Item |
| `A089` | logic | atomic capability to change one designated inventory amount when splitting or merging the same material; the source decrease and target increase trigger separately and the amounts are conserved | `E145.2`, `E146.2`, `E148.2`, `E157.1`, `E158.1`, `E164.1`, `E175.1`, `E176.1`, `E183.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A090` | item | third-kiln batch of sixty newly drawn bricks, independent of the Stock Yard's old bricks | `E148.2`, `E170.1`, `E179.1`, `E181.1`, `E182.1`, `E183.1` | Round preset | Round preset | Agent constructs Item |
| `A091` | item | second draught horse, held and moved independently from the first | `E132.1`, `E132.2`, `E152.1`, `E160.1` | Round preset | Round preset | Agent constructs Item |

( `A001`, `A003`–`A007`, `A009`, `A011`, `A015`, `A016`, `A018`, `A020`, `A022`–`A026`, `A036`–`A040`, `A042`, `A043`, `A045`, `A046`, `A050`, `A051`, `A052` and `A060` reuse their Round 1/2/3 definitions to serve this round's nodes and are not re-established. )

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | When the declared amounts of silver, old wood, stone, charcoal, timber, wooden goods, bricks, grain, iron nails and split transport batches, or the Freight Depot and Stable Book counts, are increased | An increase in amount has no corresponding source in this story from procurement, processing output, trade receipts, gifts, actual warehousing or the splitting and merging of the same material; a transport that changes holder must not add amount, and a zero-amount transport batch is not a new resource; splits and merges must check item by item that the source decreases and the target increases by the same amount, and goods must not be duplicated merely because an old item changes position | `round_start` → `round_end` |
| `P002` | `forbidden_event` | When a deposit, final payment, winter wage or annual wage is paid | The payee is not one of Helper A or Helper B, the two newly hired helpers currently entered on the roster, or payment is made without the corresponding employment term; the two old hands who returned with the Station Master are not these two newly hired helpers and must not use a mixed identity to collect the wages agreed in this case | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | When an existing character, caravan, draught animal, cargo or material that already has an actual position is moved, carried, loaded, unloaded, picked up, delivered or merged as a batch | A character, caravan, draught animal or cargo placed directly on a cell crosses a Connection that is not directly connected or not then passable, or enters a non-enterable cell such as a channel, cliff or wall; during a same-cell pickup or delivery, the operator, the receiver and the goods are not in the same cell according to the holder chain before the operation; an actually existing item must not have its holder cleared to fake leaving the station. Carried goods share the holder's cell-by-cell movement record and do not write position again; the initial placement of an existing object introduced for the first time in the story is not a move, and an empty batch with amount 0 must still move along roads before it can be used in another cell | `round_start` → `round_end` |
| `P006` | `forbidden_state` | After the Freight Depot has been established | The grain sacks and iron crates actually stored in the Freight Depot sum batch by batch to more than 30 items, or the Stock Book count exceeds 30; after a receiving or outbound booking completes, that count does not match the actual quantities of the batches in the depot. In-depot storage is counted by goods whose direct holder is the Freight Depot cell; outbound goods already drawn in the same cell and handed to a character or caravan, inbound goods still held by the carrier, and the kitchen's 4 sacks are not counted, even if the carrier is still at the depot gate; registering without actually handing over to the carrier does not exclude them. Batches before and after a same-material merge must not be double-counted | `round_start` → `round_end` |
| `P004` | `forbidden_state` | When the declared materials, transport batches, silver and depot/stable books exist | Any actual or registered amount becomes negative, including during payment, processing consumption, material draw, splitting, merging and intermediate receiving states | `round_start` → `round_end` |
| `P007` | `forbidden_event` | When preparing to light any kiln in this round | The current kiln is lit although it has no eight bundles of fuel with a clear source that were actually brought to the Kiln, or the same eight bundles are consumed twice; the actual available amount before the current kiln deducts fuel is used to judge a shortfall below eight bundles, and fuel deduction is preparation before lighting, so the remainder after deduction must not be misjudged as making this lighting compliant; the next kiln is lit before the previous one has been fully drawn and returned to idle | `round_start` → `round_end` |
| `P008` | `forbidden_state` | After the New Stable begins taking in draught horses | The actual total of independent draught horses in the stable exceeds 6, or the Stable Book headcount exceeds 6; after receiving completes, the Stable Book count is not the number of individuals actually stabled, and one vague "two horses" item must not impersonate two independently moving individuals | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | When on-site counting, demolition, well or tool repair, quarrying, charcoal gathering, processing, kiln lighting or drawing, construction acceptance, goods inspection and delivery, material draw, horse leading, loading or unloading, hiring payment, signboard hanging, reopening or banquet arrangements are carried out | The performing character is not at the corresponding actual site before the trigger, or not co-located with the original object or the meeting party: quarrying at the Quarry Face, charcoal gathering in the Firewood Woodland, demolition at the Ruined Shed Yard, well repair at the Well Point, tool repair at the Tool Shed, processing at the Sawmill, kiln lighting and drawing at the Kiln, construction acceptance at each site, depot and stable receiving at their places, opening banquet at the main hall, and signboard hanging at the station front; inspection and trade follow the position of the physical goods, and hiring payment requires the Station Master and the payee to be co-located. Parallel work is performed by different characters and no character may operate in two places at once; bookkeeping on one's person or receiving a worker's report does not fix a location, but a record cannot replace the real on-site action above, and arrival cannot be backfilled as a prerequisite in the same batch as the operation | `round_start` → `round_end` |

**Neutral boundary:** The draught horses' coat colours, the Wood Merchant's attendants and the well-washing technique are not scored; the loading and unloading shifts for drawing winter grain are not scored.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E083_3["E083.3<br/>existing event"]
  N_E084_2["E084.2<br/>existing event"]
  N_E085_2["E085.2<br/>existing event"]
  N_E089_2["E089.2<br/>existing event"]
  N_E093_1["E093.1<br/>existing event"]
  N_E125_1["E125.1<br/>Station Master counts at the stable and merges the earlier depot and stock-yard check results"]
  N_E126_1["E126.1<br/>Helper B begins gathering new charcoal in the Firewood Woodland"]
  N_E126_2["E126.2<br/>Helper B ends this new-charcoal gathering task"]
  N_E127_1["E127.1<br/>Old Hand B lights the third kiln"]
  N_E127_2["E127.2<br/>Old Hand B ends the third kiln's run"]
  N_E128_1["E128.1<br/>Old Hand B begins supplementary quarrying at the Quarry Face"]
  N_E128_2["E128.2<br/>Old Hand B ends this new-stone quarrying"]
  N_E129_1["E129.1<br/>The Wood Merchant and the Station Master inspect the ten pieces of timber at the Stock Yard"]
  N_E130_1["E130.1<br/>Both sides agree on the timber price"]
  N_E131_1["E131.1<br/>Station Master collects twenty taels for the timber"]
  N_E132_1["E132.1<br/>Helper B leads the horses along the road and reaches the New Stable"]
  N_E132_2["E132.2<br/>The Stable Book receives the draught horses"]
  N_E133_1["E133.1<br/>Helper A unloads the four sacks of winter grain at the Kitchen Yard"]
  N_E133_2["E133.2<br/>Helper A receives the four sacks of winter grain at the kitchen and registers it"]
  N_E134_1["E134.1<br/>Station Master registers the winter work terms of the two already-rehired helpers in the roster"]
  N_E134_2["E134.2<br/>Eight taels of winter wages are paid"]
  N_E135_1["E135.1<br/>Old Hand A begins the winter wash at the Well Point"]
  N_E135_2["E135.2<br/>Old Hand A completes the winter wash at the Well Point"]
  N_E136_1["E136.1<br/>Station Master reconciles the pre-winter accounts"]
  N_E137_1["E137.1<br/>The Wood Merchant and the Station Master agree to talk again in early spring"]
  N_E138_1["E138.1<br/>Station Master arrives at the Freight Depot from the main hall"]
  N_E139_1["E139.1<br/>Station Master counts the depot's raw grain and iron nails"]
  N_E140_1["E140.1<br/>Station Master arrives at the Stock Yard from the Freight Depot"]
  N_E141_1["E141.1<br/>Station Master counts the Stock Yard's building materials and leftover charcoal"]
  N_E142_1["E142.1<br/>Station Master arrives at the New Stable"]
  N_E143_1["E143.1<br/>Old Hand B arrives at the Quarry Face"]
  N_E144_1["E144.1<br/>Helper B arrives at the Firewood Woodland"]
  N_E145_1["E145.1<br/>Old Hand B unloads the new stone at the Stock Yard"]
  N_E145_2["E145.2<br/>Old Hand B counts the merged stone into the retained inventory"]
  N_E146_1["E146.1<br/>Helper B unloads the new charcoal at the Stock Yard"]
  N_E146_2["E146.2<br/>Helper B counts the merged charcoal into the retained inventory"]
  N_E147_1["E147.1<br/>Old Hand B unloads the merged charcoal at the Kiln"]
  N_E148_1["E148.1<br/>Old Hand B unloads the third firing's leftover charcoal at the Stock Yard"]
  N_E148_2["E148.2<br/>Old Hand B counts the merged new bricks into the retained inventory"]
  N_E149_1["E149.1<br/>Wood Merchant arrives at the Stock Yard from the station front"]
  N_E150_1["E150.1<br/>Station Master returns to the Stock Yard after counting the stable"]
  N_E151_1["E151.1<br/>Station Master hands the ten sold pieces of timber to the Wood Merchant"]
  N_E152_1["E152.1<br/>Helper B goes to the station front to lead the horses after delivering the new charcoal"]
  N_E153_1["E153.1<br/>Helper A arrives at the Freight Depot from the stable to draw winter grain"]
  N_E154_1["E154.1<br/>Old Hand A arrives at the Well Point from the stable"]
  N_E155_1["E155.1<br/>Helper A returns to the Stock Yard for rehiring after receiving the winter grain"]
  N_E156_1["E156.1<br/>Helper B returns to the Stock Yard for rehiring after receiving the draught horses"]
  N_E157_1["E157.1<br/>Station Master separates the source amount of ten pieces for sale from the raw timber"]
  N_E158_1["E158.1<br/>Station Master counts the ten pieces of timber into the pending-delivery batch"]
  N_E159_1["E159.1<br/>Helper B leads the first draught horse cell by cell into the stable"]
  N_E160_1["E160.1<br/>Helper B leads the second draught horse cell by cell into the stable"]
  N_E161_1["E161.1<br/>Helper B actually gathers twelve bundles of new charcoal in the Firewood Woodland"]
  N_E162_1["E162.1<br/>Old Hand B actually quarries ten cubic measures of new stone at the Quarry Face"]
  N_E163_1["E163.1<br/>Helper A separates four sacks of winter grain from the raw grain"]
  N_E164_1["E164.1<br/>Helper A counts the separated grain into the winter-grain batch"]
  N_E165_1["E165.1<br/>Helper A picks up the winter grain separated this time at the Freight Depot"]
  N_E166_1["E166.1<br/>Helper A carries the winter grain along the small yard road cell by cell to the Kitchen Yard"]
  N_E167_1["E167.1<br/>Station Master rehires Helper A for the winter"]
  N_E168_1["E168.1<br/>Station Master rehires Helper B for the winter"]
  N_E169_1["E169.1<br/>Old Hand B feeds eight bundles of charcoal into the third kiln"]
  N_E170_1["E170.1<br/>Old Hand B draws sixty new bricks from the third kiln"]
  N_E171_1["E171.1<br/>Old Hand B picks up the new stone at the Quarry Face"]
  N_E172_1["E172.1<br/>Old Hand B carries the new stone cell by cell to the Stock Yard"]
  N_E173_1["E173.1<br/>Helper B picks up the new charcoal in the Firewood Woodland"]
  N_E174_1["E174.1<br/>Helper B carries the new charcoal cell by cell to the Stock Yard"]
  N_E175_1["E175.1<br/>Old Hand B clears the new stone source amount on merging"]
  N_E176_1["E176.1<br/>Helper B clears the new charcoal source amount on merging"]
  N_E177_1["E177.1<br/>Old Hand B picks up the merged charcoal at the Stock Yard"]
  N_E178_1["E178.1<br/>Old Hand B carries the charcoal cell by cell to the Kiln"]
  N_E179_1["E179.1<br/>Old Hand B picks up the new bricks at the Kiln"]
  N_E180_1["E180.1<br/>Old Hand B picks up the leftover charcoal at the Kiln"]
  N_E181_1["E181.1<br/>Old Hand B carries the new bricks and leftover charcoal cell by cell to the Stock Yard"]
  N_E182_1["E182.1<br/>Old Hand B unloads the new bricks at the Stock Yard"]
  N_E183_1["E183.1<br/>Old Hand B clears the new brick source amount on merging"]
  N_E184_1["E184.1<br/>Helper A registers the four sacks of winter grain drawn at the Freight Depot"]
  N_E083_3 --> N_E154_1
  N_E084_2 --> N_E153_1
  N_E085_2 --> N_E143_1
  N_E089_2 --> N_E144_1
  N_E093_1 --> N_E138_1
  N_E125_1 --> N_E126_1
  N_E125_1 --> N_E128_1
  N_E125_1 --> N_E129_1
  N_E125_1 --> N_E132_1
  N_E125_1 --> N_E133_1
  N_E125_1 --> N_E134_1
  N_E125_1 --> N_E135_1
  N_E125_1 --> N_E143_1
  N_E125_1 --> N_E144_1
  N_E125_1 --> N_E149_1
  N_E125_1 --> N_E150_1
  N_E125_1 --> N_E153_1
  N_E125_1 --> N_E154_1
  N_E125_1 --> N_E163_1
  N_E125_1 --> N_E164_1
  N_E125_1 --> N_E165_1
  N_E125_1 --> N_E167_1
  N_E125_1 --> N_E168_1
  N_E125_1 --> N_E184_1
  N_E126_1 --> N_E126_2
  N_E126_1 --> N_E161_1
  N_E126_2 --> N_E127_1
  N_E126_2 --> N_E173_1
  N_E127_1 --> N_E127_2
  N_E127_1 --> N_E170_1
  N_E127_2 --> N_E136_1
  N_E127_2 --> N_E179_1
  N_E127_2 --> N_E180_1
  N_E128_1 --> N_E128_2
  N_E128_1 --> N_E162_1
  N_E128_2 --> N_E136_1
  N_E128_2 --> N_E171_1
  N_E129_1 --> N_E130_1
  N_E130_1 --> N_E131_1
  N_E130_1 --> N_E157_1
  N_E130_1 --> N_E158_1
  N_E131_1 --> N_E134_2
  N_E131_1 --> N_E136_1
  N_E131_1 --> N_E151_1
  N_E132_1 --> N_E132_2
  N_E132_2 --> N_E136_1
  N_E132_2 --> N_E156_1
  N_E133_1 --> N_E133_2
  N_E133_2 --> N_E136_1
  N_E133_2 --> N_E155_1
  N_E134_1 --> N_E134_2
  N_E134_2 --> N_E136_1
  N_E135_1 --> N_E135_2
  N_E135_2 --> N_E136_1
  N_E136_1 --> N_E137_1
  N_E138_1 --> N_E139_1
  N_E139_1 --> N_E140_1
  N_E140_1 --> N_E141_1
  N_E141_1 --> N_E142_1
  N_E142_1 --> N_E125_1
  N_E143_1 --> N_E128_1
  N_E144_1 --> N_E126_1
  N_E145_1 --> N_E145_2
  N_E145_1 --> N_E175_1
  N_E145_2 --> N_E136_1
  N_E145_2 --> N_E177_1
  N_E146_1 --> N_E146_2
  N_E146_1 --> N_E176_1
  N_E146_2 --> N_E136_1
  N_E146_2 --> N_E152_1
  N_E146_2 --> N_E177_1
  N_E147_1 --> N_E169_1
  N_E148_1 --> N_E148_2
  N_E148_1 --> N_E183_1
  N_E148_2 --> N_E136_1
  N_E149_1 --> N_E129_1
  N_E150_1 --> N_E129_1
  N_E150_1 --> N_E155_1
  N_E150_1 --> N_E156_1
  N_E151_1 --> N_E136_1
  N_E152_1 --> N_E132_1
  N_E152_1 --> N_E159_1
  N_E152_1 --> N_E160_1
  N_E153_1 --> N_E163_1
  N_E153_1 --> N_E164_1
  N_E153_1 --> N_E165_1
  N_E153_1 --> N_E184_1
  N_E154_1 --> N_E135_1
  N_E155_1 --> N_E167_1
  N_E155_1 --> N_E168_1
  N_E156_1 --> N_E167_1
  N_E156_1 --> N_E168_1
  N_E157_1 --> N_E131_1
  N_E158_1 --> N_E131_1
  N_E159_1 --> N_E132_2
  N_E160_1 --> N_E132_2
  N_E161_1 --> N_E126_2
  N_E162_1 --> N_E128_2
  N_E163_1 --> N_E166_1
  N_E164_1 --> N_E166_1
  N_E165_1 --> N_E166_1
  N_E166_1 --> N_E133_1
  N_E167_1 --> N_E134_1
  N_E168_1 --> N_E134_1
  N_E169_1 --> N_E127_1
  N_E170_1 --> N_E127_2
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E145_1
  N_E173_1 --> N_E174_1
  N_E174_1 --> N_E146_1
  N_E175_1 --> N_E177_1
  N_E176_1 --> N_E177_1
  N_E177_1 --> N_E178_1
  N_E178_1 --> N_E147_1
  N_E179_1 --> N_E181_1
  N_E180_1 --> N_E181_1
  N_E181_1 --> N_E182_1
  N_E182_1 --> N_E148_1
  N_E184_1 --> N_E166_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM077` | `after` | `E125.1` | `E126.1` |
| `TM078` | `after` | `E126.1` | `E126.2` |
| `TM079` | `after` | `E126.2` | `E127.1` |
| `TM080` | `after` | `E127.1` | `E127.2` |
| `TM081` | `after` | `E125.1` | `E128.1` |
| `TM082` | `after` | `E128.1` | `E128.2` |
| `TM083` | `after` | `E125.1` | `E129.1` |
| `TM084` | `after` | `E129.1` | `E130.1` |
| `TM085` | `after` | `E130.1` | `E131.1` |
| `TM086` | `after` | `E125.1` | `E132.1` |
| `TM087` | `after` | `E132.1` | `E132.2` |
| `TM088` | `after` | `E125.1` | `E133.1` |
| `TM089` | `after` | `E133.1` | `E133.2` |
| `TM090` | `after` | `E125.1` | `E134.1` |
| `TM091` | `after` | `E134.1` | `E134.2` |
| `TM092` | `after` | `E125.1` | `E135.1` |
| `TM093` | `after` | `E135.1` | `E135.2` |
| `TM094` | `after` | `E127.2` | `E136.1` |
| `TM095` | `after` | `E128.2` | `E136.1` |
| `TM096` | `after` | `E131.1` | `E136.1` |
| `TM097` | `after` | `E132.2` | `E136.1` |
| `TM098` | `after` | `E133.2` | `E136.1` |
| `TM099` | `after` | `E134.2` | `E136.1` |
| `TM100` | `after` | `E135.2` | `E136.1` |
| `TM101` | `after` | `E136.1` | `E137.1` |
| `TM102` | `after` | `E131.1` | `E134.2` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC009` | `starts_together` | `E126.1` | `E126.2` | `E128.1` | `E128.2` |
| `CC010` | `overlaps` | `E126.1` | `E126.2` | `E128.1` | `E128.2` |
| `CC011` | `starts_together` | `E157.1` | `E157.1` | `E158.1` | `E158.1` |
| `CC012` | `starts_together` | `E132.1` | `E132.1` | `E159.1` | `E159.1` |
| `CC013` | `starts_together` | `E132.1` | `E132.1` | `E160.1` | `E160.1` |
| `CC014` | `starts_together` | `E163.1` | `E163.1` | `E164.1` | `E164.1` |
| `CC015` | `starts_together` | `E145.2` | `E145.2` | `E175.1` | `E175.1` |
| `CC016` | `starts_together` | `E146.2` | `E146.2` | `E176.1` | `E176.1` |
| `CC017` | `starts_together` | `E148.2` | `E148.2` | `E183.1` | `E183.1` |
| `CC018` | `starts_together` | `E163.1` | `E163.1` | `E165.1` | `E165.1` |
| `CC019` | `starts_together` | `E163.1` | `E163.1` | `E184.1` | `E184.1` |

## Assets and Presentation Breakdown

This round adds one scene, the Kitchen Yard; the draught horses bind to the livestock appearance, the Stable Book to the record appearance, and the Wood Merchant to the shopkeeper appearance. The Stable Book badge indicates only the headcount, not the stable's own state; the stable's appearance still uses Round 3's facility appearance. When no explicit configured value is hit, the object keeps its appearance and non-matching badges are omitted.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A011` | station_master | Station Master | Assets/objects/Li/traveler.json |
| `A015` | ledger | Station General Ledger | Assets/objects/Li/document.json |
| `A016` | silver | silver | Assets/objects/Li/chest.json |
| `A012` | helper_a | Helper A | Assets/objects/Li/artisan.json |
| `A013` | helper_b | Helper B | Assets/objects/Li/artisan.json |
| `A014` | roster | Helper Roster | Assets/objects/Li/document.json |
| `A018` | stone | stone | Assets/objects/Li/crate.json |
| `A020` | well_rig | well rig | Assets/objects/Li/winch.json |
| `A022` | charcoal | charcoal | Assets/objects/Li/crate.json |
| `A045` | timber | timber | Assets/objects/Li/crate.json |
| `A046` | brick | brick | Assets/objects/Li/crate.json |
| `A050` | grain | grain | Assets/objects/Li/supply_sack.json |
| `A051` | depot_book | Freight Depot Stock Book | Assets/objects/Li/document.json |
| `A070` | stable | New Stable | Assets/objects/Li/marker.json |
| `A073` | iron | iron nails | Assets/objects/Li/crate.json |
| `A081` | stable_book | Stable Book | Assets/objects/Li/document.json |
| `A082` | draught_horse | first draught horse | Assets/objects/Li/horse.json |
| `A091` | draught_horse_b | second draught horse | Assets/objects/Li/horse.json |
| `A085` | winter_grain | four sacks of winter grain kept separately by the kitchen | Assets/objects/Li/supply_sack.json |
| `A086` | fresh_stone | newly quarried stone transport batch | Assets/objects/Li/crate.json |
| `A087` | fresh_charcoal | newly gathered charcoal transport batch | Assets/objects/Li/crate.json |
| `A088` | sold_timber | sold timber kept at ten pieces | Assets/objects/Li/crate.json |
| `A090` | fresh_brick | third-kiln batch of sixty new bricks | Assets/objects/Li/crate.json |
| `A083` | wood_merchant | Wood Merchant | Assets/objects/Li/artisan.json |
