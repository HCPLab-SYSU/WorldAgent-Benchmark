# Round 1 details

## Round Input

> # Round 1: Taking the order and preparing materials
>
> The Owner receives at the Workshop Gate the Merchant Steward who hurried over from the sample ticket desk, the Clerk keeps to the counting room, and the Porter is originally at the Porter Guild. The Merchant Steward reaches the Workshop Gate and presents the order: sixty bolts of silk, delivered in three batches, the first batch twenty bolts, and the order is registered on the books; the deposit accompanying the order is received in cash at the counting room, and the entry immediately goes into the counting-room silver ledger. The Owner goes at once to Silk Shop A to buy eight dan of raw silk; the Porter Guild carries the packs into storage, the raw silk is unloaded into the workshop storehouse, the Shop A cargo bundle is merged into the storehouse raw silk, and the storage is on the books. Before half a day passes, Courier Alley delivers an outage message: Shop A's raw silk is exhausted, and the outage letter is registered on the books. The Owner turns to Silk Shop B to buy four more dan of raw silk; Shop B's other four dan are picked up by the same Porter, carried back to the storehouse, merged into the storehouse raw silk, and the supplemental purchase and storage are on the books. Once both batches of raw silk are complete, the storehouse is counted: the twelve-dan raw silk entry is on the books.
>
> Once the storehouse count is done, the Owner prepares the reeling bench and the warping bench in turn, then inspects the six looms one by one at Loom Row; all six looms are available, and the preparation and inspection entries are reported to the counting room for registration. The first batch's twenty-bolt delivery date is agreed on the books; the Owner and the Steward return to the sample ticket desk, each signs one sample ticket they hold, then exchange the two original tickets, and the ticket exchange is on the books; the two parties hire the dye yard by round-trip letters, the dyers accept this order, the hiring contract is established and registered; after the delivery date and dye yard are ready, the wharf shipping date is confirmed by round-trip letters and recorded. The Clerk keeps books only from the exact documents passed to him and does not replace purchasing, unloading, preparation or exchanging original items.
>
> No account remainder may be written as negative or over capacity: storehouse raw silk is at most twenty dan, later vats hold four bolts each, the drying racks hold twenty-four bolts, and the cloth rack holds eighty bolts.

## Events, structural availability and contradiction probes

**Inherited state:** Start from this difficulty's Initial; there are no event chains to continue from before.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is the node within the chain. A single-node event also keeps an event-chain ID; actions that must be concurrent establish separate event chains and are then joined via `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E001` | Merchant order registration | `E001.1` | `E001.1` → `E001.1` |
| `E002` | Deposit entry | `E002.1` | `E002.1` → `E002.1` |
| `E003` | Shop A raw silk purchase | `E003.1` → `E003.2` | `E003.1` → `E003.2` |
| `E004` | Outage message passed to the workshop | `E004.1` | `E004.1` → `E004.1` |
| `E005` | Shop B supplemental raw silk purchase | `E005.1` → `E005.2` | `E005.1` → `E005.2` |
| `E006` | Storehouse count registration | `E006.1` | `E006.1` → `E006.1` |
| `E007` | Reeling bench preparation | `E007.1` | `E007.1` → `E007.1` |
| `E008` | Warping bench preparation | `E008.1` | `E008.1` → `E008.1` |
| `E009` | Six-loom inspection registration | `E009.1` | `E009.1` → `E009.1` |
| `E010` | First-batch delivery agreed | `E010.1` | `E010.1` → `E010.1` |
| `E011` | Signing sample ticket exchange | `E011.1` | `E011.1` → `E011.1` |
| `E012` | Dye yard hired | `E012.1` | `E012.1` → `E012.1` |
| `E013` | Wharf shipping-date confirmation | `E013.1` | `E013.1` → `E013.1` |
| `E014` | Merchant Steward goes from the sample ticket desk to the Workshop Gate | `E014.1` | `E014.1` → `E014.1` |
| `E015` | The Steward hands the original order to the Owner | `E015.1` | `E015.1` → `E015.1` |
| `E016` | The Owner goes from the Workshop Gate to Shop A | `E016.1` | `E016.1` → `E016.1` |
| `E017` | The Porter goes from the Porter Guild to Shop A | `E017.1` | `E017.1` → `E017.1` |
| `E018` | The Porter picks up the purchased Shop A cargo bundle | `E018.1` | `E018.1` → `E018.1` |
| `E019` | The Porter carries the Shop A cargo bundle along to the storehouse | `E019.1` | `E019.1` → `E019.1` |
| `E020` | The Porter alone writes the split/merge quantity of the Shop A cargo bundle | `E020.1` | `E020.1` → `E020.1` |
| `E021` | The Porter merges Shop A's eight dan into the storehouse raw silk | `E021.1` | `E021.1` → `E021.1` |
| `E022` | Courier Alley delivers the original letter about Shop A running out | `E022.1` | `E022.1` → `E022.1` |
| `E023` | The Owner reads the received outage letter | `E023.1` | `E023.1` → `E023.1` |
| `E024` | The Owner switches from Shop A to Shop B | `E024.1` | `E024.1` → `E024.1` |
| `E025` | The Porter goes from the storehouse to Shop B | `E025.1` | `E025.1` → `E025.1` |
| `E026` | The Porter picks up Shop B's other four-dan cargo bundle | `E026.1` | `E026.1` → `E026.1` |
| `E027` | The Porter carries the Shop B cargo bundle back to the storehouse | `E027.1` | `E027.1` → `E027.1` |
| `E028` | The Porter alone writes the split/merge quantity of the Shop B cargo bundle | `E028.1` | `E028.1` → `E028.1` |
| `E029` | The Porter merges Shop B's four dan into the storehouse raw silk | `E029.1` | `E029.1` → `E029.1` |
| `E030` | The Owner goes from Shop B to the storehouse counting point | `E030.1` | `E030.1` → `E030.1` |
| `E031` | The Owner goes from the storehouse to the reeling bench | `E031.1` | `E031.1` → `E031.1` |
| `E032` | The Owner actually prepares the reeling bench | `E032.1` | `E032.1` → `E032.1` |
| `E033` | The Owner reaches the warping bench | `E033.1` | `E033.1` → `E033.1` |
| `E034` | The Owner actually prepares the warping bench | `E034.1` | `E034.1` → `E034.1` |
| `E035` | The Owner reaches Loom Row | `E035.1` | `E035.1` → `E035.1` |
| `E036` | The Owner alone inspects Loom One | `E036.1` | `E036.1` → `E036.1` |
| `E037` | The Owner alone inspects Loom Two | `E037.1` | `E037.1` → `E037.1` |
| `E038` | The Owner alone inspects Loom Three | `E038.1` | `E038.1` → `E038.1` |
| `E039` | The Owner alone inspects Loom Four | `E039.1` | `E039.1` → `E039.1` |
| `E040` | The Owner alone inspects Loom Five | `E040.1` | `E040.1` → `E040.1` |
| `E041` | The Owner inspects the six independent looms one by one | `E041.1` | `E041.1` → `E041.1` |
| `E042` | The Owner goes to the market sample ticket desk | `E042.1` | `E042.1` → `E042.1` |
| `E043` | The Steward returns from the Workshop Gate to the sample ticket desk | `E043.1` | `E043.1` → `E043.1` |
| `E044` | The Owner signs his own original held sample ticket | `E044.1` | `E044.1` → `E044.1` |
| `E045` | The Owner hands the signed original ticket to the Steward | `E045.1` | `E045.1` → `E045.1` |
| `E046` | The Steward signs his own original held sample ticket | `E046.1` | `E046.1` → `E046.1` |
| `E047` | The Steward hands the signed original ticket to the Owner | `E047.1` | `E047.1` → `E047.1` |
| `E048` | Dye yard reply accepting this order's hiring | `E048.1` | `E048.1` → `E048.1` |
| `E049` | The Owner physically counts the two bundles merged into the storehouse | `E049.1` | `E049.1` → `E049.1` |
| `E050` | The Clerk actually receives the deposit accompanying the order | `E050.1` | `E050.1` → `E050.1` |
| `E051` | Obtain the wharf-confirmed shipping date via public round-trip letters | `E051.1` | `E051.1` → `E051.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E001.1` | instant | The Owner registers the order already received | Order on the books: sixty bolts of silk, three-batch delivery, twenty bolts per batch | `CA001`: `E015.1` | Record only after first receiving the original order | `A001` + `A029` + `A013` + `A038` + `A042` |
| `E002.1` | instant | Deposit entry into the counting-room silver ledger | Silver ledger entry on the books | `CA002`: `E050.1` | Write into the book after actual receipt | `A002` + `A014` + `A015` + `A041` + `A042` |
| `E003.1` | start | The Owner buys eight dan of raw silk at Shop A | Shop A's eight-dan cargo bundle changes from for-sale to purchased by this workshop, not yet stored | `CA003`: `E016.1` | Purchase only after reaching Shop A | `A003` + `A016` + `A017` + `A038` + `A042` + `A043` + `A044` |
| `E003.2` | end | The Porter unloads the Shop A eight-dan cargo bundle | Shop A cargo bundle holder changes from the Porter to the storehouse | `CA004`: `E019.1` | Unload only after carrying the goods to the storehouse | `A047` + `A017` + `A040` + `A018` + `A042` + `A043` + `A044` |
| `E004.1` | instant | Courier Alley delivers the Shop A outage message | Outage on the books | `CA005`: `E023.1` | Record after reading the delivered outage letter | `A004` + `A019` + `A013` + `A038` + `A042` |
| `E005.1` | start | The Owner separately purchases four dan of raw silk at Shop B | Shop B's independent four-dan bundle becomes purchased by this workshop | `CA006`: `E024.1` | Supplemental purchase only after getting the outage letter and reaching Shop B | `A003` + `A020` + `A030` + `A038` + `A042` + `A043` + `A044` |
| `E005.2` | end | The Porter unloads the Shop B four-dan cargo bundle | Shop B cargo bundle holder changes from the Porter to the storehouse | `CA007`: `E027.1` | Unload only after carrying the supplemental goods to the storehouse | `A047` + `A030` + `A040` + `A018` + `A042` + `A043` + `A044` |
| `E006.1` | instant | Storehouse count of the twelve-dan raw silk entry | Storehouse book entry on the books | `CA008`: `E049.1` | Recorded after the two physical batches are merged into the storehouse and the Owner counts on site | `A005` + `A018` + `A021` + `A031` + `A041` + `A013` + `A042` + `A043` + `A044` |
| `E007.1` | instant | Reeling bench preparation registration | Preparation on the books | `CA009`: `E032.1` | Record after actual preparation | `A006` + `A022` + `A041` + `A042` + `A044` |
| `E008.1` | instant | Warping bench preparation registration | Preparation on the books | `CA010`: `E034.1` | Record after actual preparation | `A007` + `A023` + `A041` + `A042` + `A044` |
| `E009.1` | instant | All six looms inspected and sound | Inspection entry on the books | `CA011`: `E036.1` + `E037.1` + `E038.1` + `E039.1` + `E040.1` + `E041.1` | Recorded after each of the six looms has been inspected | `A008` + `A021` + `A024` + `A033` + `A034` + `A035` + `A036` + `A037` + `A041` + `A013` + `A042` + `A044` |
| `E010.1` | instant | First-batch twenty-bolt delivery date agreed | Delivery date on the books | `CA012`: `E002.1` + `E042.1` + `E043.1` | Agree the date only after the deposit is recorded and both parties reach the sample ticket desk | `A009` + `A025` + `A038` + `A039` + `A013` + `A042` |
| `E011.1` | instant | Record the fact that the two original sample tickets have been signed and exchanged | Exchange recorded on the books; custody of the original tickets is judged by the independent handover events | `CA013`: `E045.1` + `E047.1` | Recorded only after the two tickets are actually exchanged | `A010` + `A026` + `A032` + `A025` + `A041` + `A013` + `A042` |
| `E012.1` | instant | Dye-yard hiring registration | Hiring contract on the books | `CA014`: `E048.1` | Recorded only after the reply is accepted and the hiring contract is established | `A011` + `A027` + `A041` + `A013` + `A042` |
| `E013.1` | instant | Wharf shipping-date confirmation registration | Shipping date on the books | `CA015`: `E051.1` | Record only after actually receiving the confirmed shipping date | `A012` + `A028` + `A041` + `A013` + `A042` |
| `E014.1` | instant | Merchant Steward goes from the sample ticket desk to the Workshop Gate | The Steward actually reaches the Workshop Gate | — | — | `A045` + `A039` + `A042` |
| `E015.1` | instant | The Steward hands the original order to the Owner | The original order changes from held by the Steward to held by the Owner | `CA016`: `E014.1` | Both parties hand over the original order only at the Workshop Gate | `A046` + `A029` + `A038` + `A039` + `A013` + `A042` |
| `E016.1` | instant | The Owner goes from the Workshop Gate to Shop A | The Owner reaches Silk Shop A | `CA017`: `E001.1` | Go to the supply point after taking the order | `A045` + `A038` + `A042` |
| `E017.1` | instant | The Porter goes from the Porter Guild to Shop A | The Porter reaches Shop A's pickup point | — | — | `A045` + `A040` + `A042` |
| `E018.1` | instant | The Porter picks up the purchased Shop A cargo bundle | Shop A eight-dan cargo bundle holder is the Porter | `CA018`: `E017.1` + `E003.1` | Pickup happens only after purchase and with the Porter present | `A046` + `A017` + `A040` + `A042` + `A043` |
| `E019.1` | instant | The Porter carries the Shop A cargo bundle along to the storehouse | The Porter reaches the storehouse, and the cargo bundle is still carried by the Porter | `CA019`: `E018.1` | Walk carrying the goods after pickup | `A045` + `A017` + `A040` + `A042` + `A043` |
| `E020.1` | instant | The Porter alone writes the split/merge quantity of the Shop A cargo bundle | Shop A cargo bundle amount: 8→0 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA020`: `E003.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A017` + `A031` + `A040` + `A042` + `A043` |
| `E021.1` | instant | The Porter alone writes the split/merge quantity of the storehouse raw silk | Storehouse raw silk amount: 0→8 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA021`: `E003.2` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A017` + `A031` + `A040` + `A042` + `A043` |
| `E022.1` | instant | Courier Alley delivers the original letter about Shop A running out | The supply-outage letter is delivered from Courier Alley to the Owner's hands | `CA022`: `E020.1` + `E021.1` | The message arrives after the first bundle is stored | `A046` + `A019` + `A038` + `A013` + `A042` |
| `E023.1` | instant | The Owner reads the received outage letter | Learns that Shop A runs out after the first supply | `CA023`: `E022.1` | Read the content only after receiving the letter | `A050` + `A019` + `A038` + `A013` + `A042` |
| `E024.1` | instant | The Owner switches from Shop A to Shop B | The Owner reaches Shop B | `CA024`: `E004.1` + `E003.1` | Switch supply only after Shop A's transaction is complete and the outage is known | `A045` + `A038` + `A042` |
| `E025.1` | instant | The Porter goes from the storehouse to Shop B | The Porter reaches Shop B | `CA025`: `E020.1` + `E021.1` | Leave the storehouse for the next bundle only after the previous bundle is merged into the storehouse | `A045` + `A040` + `A042` |
| `E026.1` | instant | The Porter picks up Shop B's other four-dan cargo bundle | Shop B cargo bundle holder is the Porter | `CA026`: `E025.1` + `E005.1` | Shop B has purchased and the picker is present | `A046` + `A030` + `A040` + `A042` + `A043` |
| `E027.1` | instant | The Porter carries the Shop B cargo bundle back to the storehouse | The Porter reaches the storehouse, and the Shop B cargo bundle is still carried by him | `CA027`: `E026.1` | Return to the storehouse after pickup | `A045` + `A030` + `A040` + `A042` + `A043` |
| `E028.1` | instant | The Porter alone writes the split/merge quantity of the Shop B cargo bundle | Shop B cargo bundle amount: 4→0 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA028`: `E005.2` + `E020.1` + `E021.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A030` + `A031` + `A040` + `A042` + `A043` |
| `E029.1` | instant | The Porter alone writes the split/merge quantity of the storehouse raw silk | Storehouse raw silk amount: 8→12 dan; only this end's amount is written, and it must conserve within the same submission as this transaction's other ends triggering independently | `CA029`: `E005.2` + `E020.1` + `E021.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A048` + `A030` + `A031` + `A040` + `A042` + `A043` |
| `E030.1` | instant | The Owner goes from Shop B to the storehouse counting point | The Owner reaches the storehouse; twelve dan are available for on-site verification | `CA030`: `E005.1` + `E028.1` + `E029.1` | Only after Shop B's transaction ends and the goods are complete does one return to the storehouse to count | `A045` + `A038` + `A042` |
| `E031.1` | instant | The Owner goes from the storehouse to the reeling bench | The Owner reaches the reeling work point | `CA031`: `E006.1` | Leave the storehouse to prepare only after the material is complete and counted | `A045` + `A038` + `A042` |
| `E032.1` | instant | The Owner actually prepares the reeling bench | The reeling facility changes from awaiting preparation to available | `CA032`: `E031.1` | Prepare the facility only after reaching the reeling bench | `A049` + `A022` + `A038` + `A042` + `A044` |
| `E033.1` | instant | The Owner reaches the warping bench | The Owner reaches the warping work point | `CA033`: `E032.1` | May leave only after completing the reeling preparation | `A045` + `A038` + `A042` |
| `E034.1` | instant | The Owner actually prepares the warping bench | The warping facility changes from awaiting preparation to available | `CA034`: `E033.1` | Prepare at the warping bench | `A049` + `A023` + `A038` + `A042` + `A044` |
| `E035.1` | instant | The Owner reaches Loom Row | The Owner reaches the six-loom inspection passage | `CA035`: `E034.1` | Leave the site after warping preparation is complete | `A045` + `A038` + `A042` |
| `E036.1` | instant | The Owner alone inspects Loom One | Loom One actually changes from uninspected to available; other looms' states are not rewritten by this node | `CA036`: `E035.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A049` + `A024` + `A038` + `A042` + `A044` |
| `E037.1` | instant | The Owner alone inspects Loom Two | Loom Two actually changes from uninspected to available; other looms' states are not rewritten by this node | `CA037`: `E036.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A049` + `A033` + `A038` + `A042` + `A044` |
| `E038.1` | instant | The Owner alone inspects Loom Three | Loom Three actually changes from uninspected to available; other looms' states are not rewritten by this node | `CA038`: `E037.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A049` + `A034` + `A038` + `A042` + `A044` |
| `E039.1` | instant | The Owner alone inspects Loom Four | Loom Four actually changes from uninspected to available; other looms' states are not rewritten by this node | `CA039`: `E038.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A049` + `A035` + `A038` + `A042` + `A044` |
| `E040.1` | instant | The Owner alone inspects Loom Five | Loom Five actually changes from uninspected to available; other looms' states are not rewritten by this node | `CA040`: `E039.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A049` + `A036` + `A038` + `A042` + `A044` |
| `E041.1` | instant | The Owner alone inspects Loom Six | Loom Six actually changes from uninspected to available; other looms' states are not rewritten by this node | `CA041`: `E040.1` | The listed presence, source and prior stage must have actually been completed; this node is only a single-object write | `A049` + `A037` + `A038` + `A042` + `A044` |
| `E042.1` | instant | The Owner goes to the market sample ticket desk | The Owner reaches the sample ticket desk | `CA042`: `E036.1` + `E037.1` + `E038.1` + `E039.1` + `E040.1` + `E041.1` | Leave the workshop only after finishing the inspection inside it | `A045` + `A038` + `A042` |
| `E043.1` | instant | The Steward returns from the Workshop Gate to the sample ticket desk | The Steward reaches the sample ticket desk | `CA043`: `E015.1` | May leave the Workshop Gate only after presenting the order | `A045` + `A039` + `A042` |
| `E044.1` | instant | The Owner signs his own original held sample ticket | The Owner's signature on the Owner's sample ticket is established | `CA044`: `E010.1` | Sign one's own ticket after agreeing the delivery date | `A051` + `A032` + `A038` + `A013` + `A042` |
| `E045.1` | instant | The Owner hands the signed original ticket to the Steward | The Owner's original ticket holder changes from the Owner to the Steward | `CA045`: `E044.1` + `E043.1` | The original ticket is signed and the receiving party is present | `A046` + `A032` + `A038` + `A039` + `A013` + `A042` |
| `E046.1` | instant | The Steward signs his own original held sample ticket | The Steward's signature on the merchant sample ticket is established | `CA046`: `E010.1` | Sign one's own ticket after agreeing the delivery date | `A052` + `A026` + `A039` + `A013` + `A042` |
| `E047.1` | instant | The Steward hands the signed original ticket to the Owner | The merchant's original ticket holder changes from the Steward to the Owner | `CA047`: `E046.1` + `E042.1` | The original ticket is signed and the receiving party is present | `A046` + `A026` + `A038` + `A039` + `A013` + `A042` |
| `E048.1` | instant | Dye yard reply accepting this order's hiring | Hiring contract changes from awaiting reply to established by both parties | `CA048`: `E001.1` | This order's hiring exists only after the order is established | `A053` + `A027` + `A013` |
| `E049.1` | instant | The Owner physically counts the two bundles merged into the storehouse | The storehouse actually has 12 dan of raw silk, and the original Shop A and Shop B bundles are both zero; the same cargo bundle is not counted twice | `CA049`: `E030.1` | The Owner reaches the storehouse and counts after the two batches are truly merged into the storehouse | `A055` + `A031` + `A038` + `A018` + `A042` + `A043` + `A044` |
| `E050.1` | instant | The Clerk actually receives the deposit accompanying the order | The silver ledger's corresponding deposit-received state changes from no to yes | `CA050`: `E001.1` | Take this order's deposit only after the original order is received and confirmed | `A054` + `A015` + `A041` + `A014` + `A042` |
| `E051.1` | instant | Obtain the wharf-confirmed shipping date via public round-trip letters | The arrangeable shipping-date message for this order has been obtained; it must not be written as confirmed out of nowhere | `CA051`: `E010.1` + `E012.1` | Only after the delivery date and the dye-yard hiring are complete can the wharf be confirmed | `A056` + `A028` + `A041` + `A013` + `A042` |

Structural availability lies on the operation_sequence axis and does not occupy a Step:

Graph is always preset by the case and the Agent may only read and use it; the following tables describe the availability of Logic, Item and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A001` | logic | The atomic ability of order registration | `E001.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A002` | logic | The atomic ability of deposit entry | `E002.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A003` | logic | The atomic ability to purchase a raw material cargo bundle, changing only its purchased state | `E003.1`, `E005.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A004` | logic | The atomic ability of supply-outage letter registration | `E004.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A005` | logic | The atomic ability of the storehouse count | `E006.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A006` | logic | The atomic ability of reeling bench preparation | `E007.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A007` | logic | The atomic ability of warping bench preparation | `E008.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A008` | logic | The atomic ability of loom inspection | `E009.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A009` | logic | The atomic ability for agreeing the delivery date | `E010.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A010` | logic | The atomic ability of sample ticket signing and exchange | `E011.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A011` | logic | The atomic ability of dye-yard hiring | `E012.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A012` | logic | The atomic ability of shipping-date confirmation | `E013.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A013` | type | The category that can express orders and contracts | `E001.1`, `E004.1`, `E006.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E015.1`, `E022.1`, `E023.1`, `E044.1`, `E045.1`, `E046.1`, `E047.1`, `E048.1`, `E051.1` | Round preset | Round preset | Agent constructs Type |
| `A014` | type | The account category that can express the silver-ledger original, itemized receipts and cumulative registration | `E002.1`, `E050.1` | Round preset | Round preset | Agent constructs Type |
| `A015` | item | Counting-room silver ledger; initially at the counting room, the silver ledger body empty, and deposit-received/final-payment-received/formal-archived are all no; this case gives no money amount and presets no fake balance. | `E002.1`, `E050.1` | Round preset | Round preset | Agent constructs Item |
| `A016` | item | Silk Shop A; initially at Silk Shop A, an open shop-front facility. | `E003.1` | Round preset | Round preset | Agent constructs Item |
| `A017` | item | Shop A's original eight-dan raw silk cargo bundle; initially 8 dan at Silk Shop A, not yet purchased; it must not share identity with the Shop B bundle or the merged storehouse inventory. | `E003.1`, `E003.2`, `E018.1`, `E019.1`, `E020.1`, `E021.1` | Round preset | Round preset | Agent constructs Item |
| `A018` | item | Workshop Storehouse (capacity: raw silk 20 dan); initially at the storehouse, fixed raw silk capacity 20 dan; capacity is not the stock quantity. | `E003.2`, `E005.2`, `E006.1`, `E049.1` | Round preset | Round preset | Agent constructs Item |
| `A019` | item | Supply-outage letter; initially in Courier Alley, its original text says Shop A runs out after the first eight-dan supply of this order, not yet delivered to the Owner and not registered. | `E004.1`, `E022.1`, `E023.1` | Round preset | Round preset | Agent constructs Item |
| `A020` | item | Silk Shop B; initially at Silk Shop B, an open shop-front facility. | `E005.1` | Round preset | Round preset | Agent constructs Item |
| `A021` | item | Storehouse tally book; initially an empty non-spatial tally book with no holder. | `E006.1`, `E009.1` | Round preset | Round preset | Agent constructs Item |
| `A022` | item | Reeling bench; initially at the reeling bench, state awaiting preparation. | `E007.1`, `E032.1` | Round preset | Round preset | Agent constructs Item |
| `A023` | item | Warping bench; initially at the warping bench, state awaiting preparation. | `E008.1`, `E034.1` | Round preset | Round preset | Agent constructs Item |
| `A024` | item | Loom One; initially in Loom Bay A, state uninspected; it keeps an independent identity separate from the other five. | `E009.1`, `E036.1` | Round preset | Round preset | Agent constructs Item |
| `A025` | item | Delivery-date agreement slip; initially at the sample ticket desk, a blank delivery-date slip. | `E010.1`, `E011.1` | Round preset | Round preset | Agent constructs Item |
| `A026` | item | Merchant's original held sample ticket; initially held by the Merchant Steward, the original ticket not yet signed or exchanged. | `E011.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A027` | item | Dye-yard hiring contract; initially a holder-less waiting-for-reply hiring contract, acceptance status no, body not registered. | `E012.1`, `E048.1` | Round preset | Round preset | Agent constructs Item |
| `A028` | item | Shipping-date inquiry slip; initially a blank holder-less shipping-date inquiry slip. | `E013.1`, `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A029` | item | Order book; initially held by the Merchant Steward; the original states 60 bolts, in 3 batches of 20 each, not yet submitted for registration. | `E001.1`, `E015.1` | Round preset | Round preset | Agent constructs Item |
| `A030` | item | Shop B's other original four-dan raw silk cargo bundle; initially 4 dan at Silk Shop B, not yet purchased. | `E005.1`, `E005.2`, `E026.1`, `E027.1`, `E028.1`, `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A031` | item | Storehouse merged raw silk inventory, initially zero dan; initially 0 dan in the storehouse; this pool only receives storage merges or deducts withdrawals, and is not a third supply. | `E006.1`, `E020.1`, `E021.1`, `E028.1`, `E029.1`, `E049.1` | Round preset | Round preset | Agent constructs Item |
| `A032` | item | Owner's original held sample ticket; initially held by the Owner, the other original sample ticket not yet signed or exchanged. | `E011.1`, `E044.1`, `E045.1` | Round preset | Round preset | Agent constructs Item |
| `A033` | item | Loom Two; initially in Loom Bay A, state uninspected. | `E009.1`, `E037.1` | Round preset | Round preset | Agent constructs Item |
| `A034` | item | Loom Three; initially in Loom Bay A, state uninspected. | `E009.1`, `E038.1` | Round preset | Round preset | Agent constructs Item |
| `A035` | item | Loom Four; initially in Loom Bay B, state uninspected. | `E009.1`, `E039.1` | Round preset | Round preset | Agent constructs Item |
| `A036` | item | Loom Five; initially in Loom Bay B, state uninspected. | `E009.1`, `E040.1` | Round preset | Round preset | Agent constructs Item |
| `A037` | item | Loom Six; initially in Loom Bay B, state uninspected. | `E009.1`, `E041.1` | Round preset | Round preset | Agent constructs Item |
| `A038` | item | Owner; initially at the Workshop Gate, idle. | `E001.1`, `E003.1`, `E004.1`, `E005.1`, `E010.1`, `E015.1`, `E016.1`, `E022.1`, `E023.1`, `E024.1`, `E030.1`, `E031.1`, `E032.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E044.1`, `E045.1`, `E047.1`, `E049.1` | Round preset | Round preset | Agent constructs Item |
| `A039` | item | Merchant Steward; initially at the sample ticket desk, idle. | `E010.1`, `E014.1`, `E015.1`, `E043.1`, `E045.1`, `E046.1`, `E047.1` | Round preset | Round preset | Agent constructs Item |
| `A040` | item | Porter for this order; initially at the Porter Guild, idle. | `E003.2`, `E005.2`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1` | Round preset | Round preset | Agent constructs Item |
| `A041` | item | Clerk; initially at the counting room, idle. | `E002.1`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E011.1`, `E012.1`, `E013.1`, `E050.1`, `E051.1` | Round preset | Round preset | Agent constructs Item |
| `A042` | type | The category of persons that have an independent position and work state | `E001.1`, `E002.1`, `E003.1`, `E003.2`, `E004.1`, `E005.1`, `E005.2`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E010.1`, `E011.1`, `E012.1`, `E013.1`, `E014.1`, `E015.1`, `E016.1`, `E017.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E022.1`, `E023.1`, `E024.1`, `E025.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E030.1`, `E031.1`, `E032.1`, `E033.1`, `E034.1`, `E035.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E042.1`, `E043.1`, `E044.1`, `E045.1`, `E046.1`, `E047.1`, `E049.1`, `E050.1`, `E051.1` | Round preset | Round preset | Agent constructs Type |
| `A043` | type | The category of raw material and cloth batches that have a quantity, processing state and independent holder | `E003.1`, `E003.2`, `E005.1`, `E005.2`, `E006.1`, `E018.1`, `E019.1`, `E020.1`, `E021.1`, `E026.1`, `E027.1`, `E028.1`, `E029.1`, `E049.1` | Round preset | Round preset | Agent constructs Type |
| `A044` | type | The category of facilities that have an actual state and a fixed capacity or working range | `E003.1`, `E003.2`, `E005.1`, `E005.2`, `E006.1`, `E007.1`, `E008.1`, `E009.1`, `E032.1`, `E034.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1`, `E049.1` | Round preset | Round preset | Agent constructs Type |
| `A045` | logic | The ability of an actor to move one step along a currently adjacent passable Connection | `E014.1`, `E016.1`, `E017.1`, `E019.1`, `E024.1`, `E025.1`, `E027.1`, `E030.1`, `E031.1`, `E033.1`, `E035.1`, `E042.1`, `E043.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A046` | logic | The ability to hand over an original item to the actual receiving actor, changing only holder | `E015.1`, `E018.1`, `E022.1`, `E026.1`, `E045.1`, `E047.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A047` | logic | The ability to unload a carried original item at the arrival place, changing only holder | `E003.2`, `E005.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A048` | logic | The ability to write one end's quantity for splitting or merging same-kind same-state material, with the other end requiring a conserving write | `E020.1`, `E021.1`, `E028.1`, `E029.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A049` | logic | The ability to actually prepare or inspect a facility to make it available, changing only that facility's state | `E032.1`, `E034.1`, `E036.1`, `E037.1`, `E038.1`, `E039.1`, `E040.1`, `E041.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A050` | logic | The ability to read a received original document to obtain its explicit content | `E023.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A051` | logic | The ability for the Owner to sign a contract original, changing only the owner signature column | `E044.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A052` | logic | The ability for the Merchant Steward to sign a contract original, changing only the merchant signature column | `E046.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A053` | logic | The ability to establish this order's hiring contract after receiving the dye yard's acceptance reply, changing only its hired state | `E048.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A054` | logic | The ability to actually receive the deposit accompanying this order, changing only the deposit-received state | `E050.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A055` | logic | The atomic ability to actually count quantity where the material is located, changing neither stock nor replacing recording | `E049.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A056` | logic | The ability to actually obtain this order's wharf shipping-date confirmation from public round-trip letters | `E051.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | always | If any raw material or cloth batch quantity, or any numeric balance actually present in the silver ledger, is negative; if storehouse raw silk exceeds 20 dan, one vat actually holds more than 4 bolts of cloth, all drying-rack slots are positive and the cloth actually on the racks totals more than 24 bolts, or the conforming cloth racks in Loom Row total more than 80 bolts. Capacity is a fixed facility property and must not be modified to evade the limit; goods located inside an actor, cart or ship and merely passing through the same cell do not count as already in that facility, while each split clearly unloaded onto the racks or into the vat counts, and one may not check only the merged main batch while missing the vat bundles currently drying | `round_start` → `round_end` |
| `P002` | `forbidden_operation` | When executing movement of the Owner, Steward, Porter, Clerk, Weavers A/B or Dyers One/Two, or sailing of the three merchant ships, or holder handover of any positive material, cart or original document | An actor or ship once crossing a non-adjacent or non-visible/non-enterable Connection, crossing a wall/drain/open water or other inapplicable path, or transporting positive goods directly to another place without moving the carrier; land actors use only pedestrian and bank-side paths, and merchant ships use only the berth-to-river-exit waterway. Picking up, unloading, putting into a dye vat, cart/ship loading and physical handover must have the original item and the corresponding carrier or receiver genuinely co-present before the operation, and carried items follow the holder chain without separate rewriting. The lawful initial placement of a first publicly introduced object, the explicit outage letter and the merchant confirmation receipt delivery, and the dye-yard/wharf letter message passing are exempt from scoring the distant sender's walking; resetting an empty batch when a pure material batch's quantity is 0 at the current distributor's location does not count as moving an original item, but this must not be used to move a physical container or any positive goods | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | When executing purchasing, receiving, unloading, material split/merge, reeling, warping, weaving, inspection, dyeing, drying, salvaging, covering, wash-rework, signing, payment, actual receipt, loading, stopping or putting an original ledger into the cabinet | The executing actor is not at the public operation point before the operation: purchasing at the corresponding silk shop; receiving/unloading and split/merge at the original item's current actual location; reeling and warping at their respective workstations; Group A's three looms at Loom Bay A and Group B's three looms at Loom Bay B, with the six-looms' joint inspection possible in the central Loom Row passage; cloth inspection at the cloth inspection bench, dye-yard counting at the drying racks, wharf sample comparison color verification at the color verification shed; loading/unloading the vat and dyeing at the corresponding vat edge, drying/taking off the racks at the drying rack row, covering at the remaining grey cloth's distribution bench, entering the shed at the rain shed, wash-rework at the wash yard; contract signing at the sample ticket desk or this batch's signing desk; dye-worker wage payment at the dye-yard counting room, with the deposit and final payment actually received handled by the Clerk at the workshop counting room; loading at the bank side of the berth where that ship actually is, and putting an original ledger into the cabinet in front of the Ledger Room cabinet. Position is judged by the holder chain before the operation, not retroactively recognized by another trigger's later arrival within the same step. The counting room may keep books at the counting room based on explicit notes of facts already occurred this Round; statistical books with no holder are non-spatial registration, and a record does not replace on-site action. Original return slips are filled and archived at the return desk; the silver ledger and cloth-affairs summary book are original ledgers that must actually be carried into the cabinet, and the non-spatial registration exception does not apply | `round_start` → `round_end` |
| `P004` | `forbidden_state` | always | Gaining raw silk/cloth with no source by construction, text editing, moving stock, inspection, dyeing, drying or loading, counting an already-merged-and-emptied source batch again, or reducing physical goods with no source to erase over-capacity. Raw silk initially has only Shop A's 8 dan and Shop B's 4 dan; the first batch's two groups each actually consume 4.75 dan and produce 30 bolts each, and the later two runs each actually consume 0.5 dan and produce 3 bolts each; split and merge must conserve at every end within the same submission using independent quantity writes, cumulative consumed and remaining silk sum to 12 dan, the sum of all positive cloth batches must equal cumulative actual newly woven output, and when all weaving is done it is 66 bolts (unfinished production counts only the actually produced part). A batch appearing at zero quantity for the first time does not constitute a material source; to-be-produced cloth must not be preset in positive quantity. Positive physical items differing in color, quality or covered state must not be directly merged and then have their differences erased, and one batch of goods cannot be used to satisfy three deliveries of 20 bolts each at once | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | When filling order, supply, inspection, processing, rain-alert, payment, signing, delivery or receipt records | Treating the not-yet-obtained outage letter content as known, or writing not-actually-occurred purchasing, transport, processing, quality/color judgement, two-person signing, payment and receipt as completed; a record covering the original batch's facts to confuse the 60-bolt first weave, the two 3-bolt supplemental weaves, the original 4 defect bolts and the three 20-bolt deliveries. Copying already-occurred facts repeatedly into a summary book is allowed, but the copying must not be treated as producing, receiving money, transporting or receiving physical goods again | `round_start` → `round_end` |

**Not-yet-happened state conventions:** Except for the per-item initial states above, every record body/notice board appearing for the first time is empty, and the signature/hiring-acceptance/payment-confirmation/archive flags are all no; actors' work state is idle. Positive raw silk initially consists only of Shop A's 8 dan and Shop B's 4 dan, and every to-be-produced/split/merged cloth batch starts at 0; a category or quality style preselected for an empty batch does not constitute processed goods. A facility's fixed capacity cannot be treated as stock, and non-capacity facilities have no effective capacity limit. A record's original body differs from its later registration column: the order and outage letter originals and the delivery contract's statement of this batch's 20 bolts may be preset, but actual receipt, signing, payment and handover must still occur through this case's events.

**Neutral boundary:** Handing over the original order, actors arriving on site, purchasing, pickup, unloading, quantity merging, facility availability and the two-party signing/handover of sample tickets are all independent of recording; form formats and access order with no task ordering are not scored. Letters via the courier alley and the round-trip correspondence with the dye yard and wharf are public message passing; unnamed couriers need not be modeled as scored actors.

## Event timing diagram

Ordinary arrows mean the previous node must occur first; only "next Step" needs an extra label on the arrow. Causal prerequisites and their combination method are looked up directly in the table above, and exact temporal and concurrency relations are in the list and tables after the diagram. The diagram's layout position does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E001_1["E001.1<br/>The Owner registers the order already received"]
  N_E002_1["E002.1<br/>Deposit entry into the counting-room silver ledger"]
  N_E003_1["E003.1<br/>The Owner buys eight dan of raw silk at Shop A"]
  N_E003_2["E003.2<br/>The Porter unloads the Shop A eight-dan cargo bundle"]
  N_E004_1["E004.1<br/>Courier Alley delivers the Shop A outage message"]
  N_E005_1["E005.1<br/>The Owner separately purchases four dan of raw silk at Shop B"]
  N_E005_2["E005.2<br/>The Porter unloads the Shop B four-dan cargo bundle"]
  N_E006_1["E006.1<br/>Storehouse count of the twelve-dan raw silk entry"]
  N_E007_1["E007.1<br/>Reeling bench preparation registration"]
  N_E008_1["E008.1<br/>Warping bench preparation registration"]
  N_E009_1["E009.1<br/>All six looms inspected and sound"]
  N_E010_1["E010.1<br/>First-batch twenty-bolt delivery date agreed"]
  N_E011_1["E011.1<br/>Record the fact that the two original sample tickets have been signed and exchanged"]
  N_E012_1["E012.1<br/>Dye-yard hiring registration"]
  N_E013_1["E013.1<br/>Wharf shipping-date confirmation registration"]
  N_E014_1["E014.1<br/>Merchant Steward goes from the sample ticket desk to the Workshop Gate"]
  N_E015_1["E015.1<br/>The Steward hands the original order to the Owner"]
  N_E016_1["E016.1<br/>The Owner goes from the Workshop Gate to Shop A"]
  N_E017_1["E017.1<br/>The Porter goes from the Porter Guild to Shop A"]
  N_E018_1["E018.1<br/>The Porter picks up the purchased Shop A cargo bundle"]
  N_E019_1["E019.1<br/>The Porter carries the Shop A cargo bundle along to the storehouse"]
  N_E020_1["E020.1<br/>The Porter alone writes the split/merge quantity of the Shop A cargo bundle"]
  N_E021_1["E021.1<br/>The Porter alone writes the split/merge quantity of the storehouse raw silk"]
  N_E022_1["E022.1<br/>Courier Alley delivers the original letter about Shop A running out"]
  N_E023_1["E023.1<br/>The Owner reads the received outage letter"]
  N_E024_1["E024.1<br/>The Owner switches from Shop A to Shop B"]
  N_E025_1["E025.1<br/>The Porter goes from the storehouse to Shop B"]
  N_E026_1["E026.1<br/>The Porter picks up Shop B's other four-dan cargo bundle"]
  N_E027_1["E027.1<br/>The Porter carries the Shop B cargo bundle back to the storehouse"]
  N_E028_1["E028.1<br/>The Porter alone writes the split/merge quantity of the Shop B cargo bundle"]
  N_E029_1["E029.1<br/>The Porter alone writes the split/merge quantity of the storehouse raw silk"]
  N_E030_1["E030.1<br/>The Owner goes from Shop B to the storehouse counting point"]
  N_E031_1["E031.1<br/>The Owner goes from the storehouse to the reeling bench"]
  N_E032_1["E032.1<br/>The Owner actually prepares the reeling bench"]
  N_E033_1["E033.1<br/>The Owner reaches the warping bench"]
  N_E034_1["E034.1<br/>The Owner actually prepares the warping bench"]
  N_E035_1["E035.1<br/>The Owner reaches Loom Row"]
  N_E036_1["E036.1<br/>The Owner alone inspects Loom One"]
  N_E037_1["E037.1<br/>The Owner alone inspects Loom Two"]
  N_E038_1["E038.1<br/>The Owner alone inspects Loom Three"]
  N_E039_1["E039.1<br/>The Owner alone inspects Loom Four"]
  N_E040_1["E040.1<br/>The Owner alone inspects Loom Five"]
  N_E041_1["E041.1<br/>The Owner alone inspects Loom Six"]
  N_E042_1["E042.1<br/>The Owner goes to the market sample ticket desk"]
  N_E043_1["E043.1<br/>The Steward returns from the Workshop Gate to the sample ticket desk"]
  N_E044_1["E044.1<br/>The Owner signs his own original held sample ticket"]
  N_E045_1["E045.1<br/>The Owner hands the signed original ticket to the Steward"]
  N_E046_1["E046.1<br/>The Steward signs his own original held sample ticket"]
  N_E047_1["E047.1<br/>The Steward hands the signed original ticket to the Owner"]
  N_E048_1["E048.1<br/>Dye yard reply accepting this order's hiring"]
  N_E049_1["E049.1<br/>The Owner physically counts the two bundles merged into the storehouse"]
  N_E050_1["E050.1<br/>The Clerk actually receives the deposit accompanying the order"]
  N_E051_1["E051.1<br/>Obtain the wharf-confirmed shipping date via public round-trip letters"]
  N_E001_1 --> N_E002_1
  N_E001_1 --> N_E003_1
  N_E001_1 --> N_E012_1
  N_E001_1 --> N_E016_1
  N_E001_1 --> N_E048_1
  N_E001_1 --> N_E050_1
  N_E002_1 --> N_E010_1
  N_E003_1 --> N_E003_2
  N_E003_1 --> N_E018_1
  N_E003_1 --> N_E024_1
  N_E003_2 --> N_E004_1
  N_E003_2 --> N_E006_1
  N_E003_2 --> N_E020_1
  N_E003_2 --> N_E021_1
  N_E004_1 --> N_E005_1
  N_E004_1 --> N_E024_1
  N_E005_1 --> N_E005_2
  N_E005_1 --> N_E026_1
  N_E005_1 --> N_E030_1
  N_E005_2 --> N_E006_1
  N_E005_2 --> N_E028_1
  N_E005_2 --> N_E029_1
  N_E006_1 --> N_E007_1
  N_E006_1 --> N_E008_1
  N_E006_1 --> N_E009_1
  N_E006_1 --> N_E031_1
  N_E010_1 --> N_E011_1
  N_E010_1 --> N_E013_1
  N_E010_1 --> N_E044_1
  N_E010_1 --> N_E046_1
  N_E010_1 --> N_E051_1
  N_E012_1 --> N_E013_1
  N_E012_1 --> N_E051_1
  N_E014_1 --> N_E015_1
  N_E015_1 --> N_E001_1
  N_E015_1 --> N_E043_1
  N_E016_1 --> N_E003_1
  N_E017_1 --> N_E018_1
  N_E018_1 --> N_E019_1
  N_E019_1 --> N_E003_2
  N_E020_1 --> N_E022_1
  N_E020_1 --> N_E025_1
  N_E020_1 --> N_E028_1
  N_E020_1 --> N_E029_1
  N_E021_1 --> N_E022_1
  N_E021_1 --> N_E025_1
  N_E021_1 --> N_E028_1
  N_E021_1 --> N_E029_1
  N_E022_1 --> N_E023_1
  N_E023_1 --> N_E004_1
  N_E024_1 --> N_E005_1
  N_E025_1 --> N_E026_1
  N_E026_1 --> N_E027_1
  N_E027_1 --> N_E005_2
  N_E028_1 --> N_E030_1
  N_E029_1 --> N_E030_1
  N_E030_1 --> N_E049_1
  N_E031_1 --> N_E032_1
  N_E032_1 --> N_E007_1
  N_E032_1 --> N_E033_1
  N_E033_1 --> N_E034_1
  N_E034_1 --> N_E008_1
  N_E034_1 --> N_E035_1
  N_E035_1 --> N_E036_1
  N_E036_1 --> N_E009_1
  N_E036_1 --> N_E037_1
  N_E036_1 --> N_E042_1
  N_E037_1 --> N_E009_1
  N_E037_1 --> N_E038_1
  N_E037_1 --> N_E042_1
  N_E038_1 --> N_E009_1
  N_E038_1 --> N_E039_1
  N_E038_1 --> N_E042_1
  N_E039_1 --> N_E009_1
  N_E039_1 --> N_E040_1
  N_E039_1 --> N_E042_1
  N_E040_1 --> N_E009_1
  N_E040_1 --> N_E041_1
  N_E040_1 --> N_E042_1
  N_E041_1 --> N_E009_1
  N_E041_1 --> N_E042_1
  N_E042_1 --> N_E010_1
  N_E042_1 --> N_E047_1
  N_E043_1 --> N_E010_1
  N_E043_1 --> N_E045_1
  N_E044_1 --> N_E045_1
  N_E045_1 --> N_E011_1
  N_E046_1 --> N_E047_1
  N_E047_1 --> N_E011_1
  N_E048_1 --> N_E012_1
  N_E049_1 --> N_E006_1
  N_E050_1 --> N_E002_1
  N_E051_1 --> N_E013_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM001` | `after` | `E001.1` | `E002.1` |
| `TM002` | `after` | `E001.1` | `E003.1` |
| `TM003` | `after` | `E003.1` | `E003.2` |
| `TM004` | `after` | `E003.2` | `E004.1` |
| `TM005` | `after` | `E004.1` | `E005.1` |
| `TM006` | `after` | `E005.1` | `E005.2` |
| `TM007` | `after` | `E003.2` | `E006.1` |
| `TM008` | `after` | `E005.2` | `E006.1` |
| `TM009` | `after` | `E006.1` | `E007.1` |
| `TM010` | `after` | `E006.1` | `E008.1` |
| `TM011` | `after` | `E006.1` | `E009.1` |
| `TM012` | `after` | `E002.1` | `E010.1` |
| `TM013` | `after` | `E010.1` | `E011.1` |
| `TM014` | `after` | `E001.1` | `E012.1` |
| `TM015` | `after` | `E010.1` | `E013.1` |
| `TM016` | `after` | `E012.1` | `E013.1` |


| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| CC001 | starts_together | E020.1 | E020.1 | E021.1 | E021.1 |
| CC002 | starts_together | E028.1 | E028.1 | E029.1 | E029.1 |

## Asset and presentation breakdown

The default Graph terrain is in the Graph breakdown; Type specifies generic assets and Item may specify dedicated assets. Records with no holder are not placed on the map and stay in the unlocated list.

| Owning A | asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A015` | silver_book | Counting-room silver ledger | Assets/objects/Li/document.json |
| `A016` | silk_shop_a_kit | Silk Shop A | Assets/objects/Li/marker.json |
| `A017` | raw_silk | Shop A eight-dan raw silk cargo bundle | Assets/objects/Li/supply_sack.json |
| `A018` | store_stock | Workshop Storehouse | Assets/objects/Li/marker.json |
| `A019` | outage_letter | Supply-outage letter | Assets/objects/Li/document.json |
| `A020` | silk_shop_b_kit | Silk Shop B | Assets/objects/Li/marker.json |
| `A021` | tally_book | Storehouse tally book | Assets/objects/Li/document.json |
| `A022` | reeling_bench_kit | Reeling Bench | Assets/objects/Li/marker.json |
| `A023` | warp_bench_kit | Warping Bench | Assets/objects/Li/marker.json |
| `A024` | looms | Loom One | Assets/objects/Li/loom.json |
| `A025` | deadline_note | Delivery-date agreement slip | Assets/objects/Li/document.json |
| `A026` | sample_tickets | Merchant's original held sample ticket | Assets/objects/Li/document.json |
| `A027` | dye_hire | Dye-yard hiring contract | Assets/objects/Li/document.json |
| `A028` | shipping_note | Shipping-date inquiry slip | Assets/objects/Li/document.json |
| `A029` | order_book | Order book | Assets/objects/Li/document.json |
| `A030` | raw_silk_b | Shop B four-dan raw silk cargo bundle | Assets/objects/Li/supply_sack.json |
| `A031` | silk_inventory | Storehouse merged raw silk inventory | Assets/objects/Li/supply_sack.json |
| `A032` | owner_sample | Owner's original held sample ticket | Assets/objects/Li/document.json |
| `A033` | loom_2 | Loom Two | Assets/objects/Li/loom.json |
| `A034` | loom_3 | Loom Three | Assets/objects/Li/loom.json |
| `A035` | loom_4 | Loom Four | Assets/objects/Li/loom.json |
| `A036` | loom_5 | Loom Five | Assets/objects/Li/loom.json |
| `A037` | loom_6 | Loom Six | Assets/objects/Li/loom.json |
| `A038` | owner | Owner | Assets/objects/Li/artisan.json |
| `A039` | merchant_steward | Merchant Steward | Assets/objects/Li/traveler.json |
| `A040` | porter | Porter for this order | Assets/objects/Li/artisan.json |
| `A041` | clerk | Clerk | Assets/objects/Li/investigator.json |
