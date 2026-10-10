# Round 3 Details

## Round Input

> # Round 3: Expansion and Reopening
>
> With the stage accounts balanced, expansion began. The New Stable broke ground and laid its foundation, drawing materials against the ledger: five pieces of timber, eighty bricks and ten cubic measures of stone, with the draw deducted in the books. The carpentry raised posts and set beams while the tiling raised walls and thatched the roof, the two lines running in parallel, with the beam-setting and the thatching completed at the same moment; the hall facade was refurbished over the same period. The New Stable passed completion acceptance, the facade was ready, and the Granite Reach Station signboard was hung back up.
>
> The autumn-market caravan arrived again as agreed, carrying twelve crates of iron nails. The station inspected the quality of the iron nails, and once they passed bought them for fifteen taels; the nails were unloaded into the Freight Depot and received, not exceeding the thirty-item limit, and the caravan then left along the post road. All inflows and outflows were merged and the general ledger was balanced.
>
> With the accounts balanced and the signboard hung, the station reopened. The opening banquet began, guests filled the house on the first day, and the Guest Book recorded eight fully occupied tables. With the autumn-market promise kept and the first day full, the Station Master registered the station's revival; the reconstruction came to a close and business continued thereafter.

## Events, Structural Availability and Contradiction Probes

Carried-over state: Continue from Round 2's complete Data and frozen snapshot; there are no event-chain nodes continued from the previous round.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E083` | Stable carpentry | `E083.1` → `E083.2` → `E083.3` | `E083.1` → `E083.3` |
| `E084` | Stable tiling | `E084.1` → `E084.2` | `E084.1` → `E084.2` |
| `E085` | Facade refurbishment | `E085.1` → `E085.2` | `E085.1` → `E085.2` |
| `E086` | Completion acceptance | `E086.1` | `E086.1` → `E086.1` |
| `E087` | Signboard rehang | `E087.1` | `E087.1` → `E087.1` |
| `E088` | Autumn-market caravan trade | `E088.1` → `E088.2` → `E088.3` | `E088.1` → `E088.3` |
| `E089` | Iron nails into the depot | `E089.1` → `E089.2` | `E089.1` → `E089.2` |
| `E090` | General ledger balanced | `E090.1` | `E090.1` → `E090.1` |
| `E091` | Reopening | `E091.1` | `E091.1` → `E091.1` |
| `E092` | Opening banquet | `E092.1` → `E092.2` | `E092.1` → `E092.2` |
| `E093` | Revival registration | `E093.1` | `E093.1` → `E093.1` |
| `E094` | Old Hand A arrives at the New Stable site | `E094.1` | `E094.1` → `E094.1` |
| `E095` | Helper B arrives at the Stock Yard to draw materials | `E095.1` | `E095.1` → `E095.1` |
| `E096` | Helper B carries timber, bricks and stone to the stable | `E096.1` | `E096.1` → `E096.1` |
| `E097` | Helper B returns the unused building materials to the Stock Yard | `E097.1` | `E097.1` → `E097.1` |
| `E098` | Helper A arrives at the stable to join the tiling work | `E098.1` | `E098.1` → `E098.1` |
| `E099` | Old Hand B arrives at the hall facade | `E099.1` | `E099.1` → `E099.1` |
| `E100` | Station Master arrives at the stable for acceptance | `E100.1` | `E100.1` → `E100.1` |
| `E101` | Station Master returns to the station front after acceptance | `E101.1` | `E101.1` → `E101.1` |
| `E102` | Helper B arrives beside the iron cart at the station front from the Stock Yard | `E102.1` | `E102.1` → `E102.1` |
| `E103` | Station Master goes to the hall to host the reopening after the trade completes | `E103.1` | `E103.1` → `E103.1` |
| `E104` | The autumn-market caravan leaves after completing delivery | `E104.1` | `E104.1` → `E104.1` |
| `E105` | Old Hand A feeds five pieces of timber into the stable | `E105.1` | `E105.1` → `E105.1` |
| `E106` | Old Hand A feeds eighty bricks into the stable | `E106.1` | `E106.1` → `E106.1` |
| `E107` | Old Hand A feeds ten cubic measures of stone into the stable | `E107.1` | `E107.1` → `E107.1` |
| `E108` | Station Master registers in the Guest Book that the banquet has begun | `E108.1` | `E108.1` → `E108.1` |
| `E109` | Station Master hosts the closing of the opening banquet | `E109.1` | `E109.1` → `E109.1` |
| `E110` | Station Master actually opens the station for business in the main hall | `E110.1` | `E110.1` → `E110.1` |
| `E111` | Helper B receives the caravan's iron nails at the station front | `E111.1` | `E111.1` → `E111.1` |
| `E112` | Helper B carries the iron nails cell by cell to the Freight Depot | `E112.1` | `E112.1` → `E112.1` |
| `E113` | Helper B picks up fifteen pieces of timber at the Stock Yard | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Helper B picks up two hundred bricks at the Stock Yard | `E114.1` | `E114.1` → `E114.1` |
| `E115` | Helper B picks up twenty cubic measures of stone at the Stock Yard | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Helper B carries the three building materials cell by cell to the stable site | `E116.1` | `E116.1` → `E116.1` |
| `E117` | Helper B unloads the timber at the stable | `E117.1` | `E117.1` → `E117.1` |
| `E118` | Helper B unloads the bricks at the stable | `E118.1` | `E118.1` → `E118.1` |
| `E119` | Helper B picks up the ten pieces of timber left at the site | `E119.1` | `E119.1` → `E119.1` |
| `E120` | Helper B picks up the one hundred and twenty bricks left at the site | `E120.1` | `E120.1` → `E120.1` |
| `E121` | Helper B picks up the ten cubic measures of stone left at the site | `E121.1` | `E121.1` → `E121.1` |
| `E122` | Helper B carries the three leftover materials cell by cell back to the Stock Yard | `E122.1` | `E122.1` → `E122.1` |
| `E123` | Helper B unloads the leftover timber at the Stock Yard | `E123.1` | `E123.1` → `E123.1` |
| `E124` | Helper B unloads the leftover bricks at the Stock Yard | `E124.1` | `E124.1` → `E124.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E083.1` | `start` | Old Hand A lays the stable foundation | Only the stable carpentry state changes to foundation-laying | `CA095`: `E105.1` + `E106.1` + `E107.1` | The foundation is laid after the three materials are each fed in | `A058` + `A070` + `A075` + `A027` + `A023` |
| `E083.2` | `progress` | Old Hand A raises the stable posts | The stable's own carpentry state changes from foundation-laying to post-raising, not a general-ledger record | `CA096`: `E083.1` | Posts are raised after the foundation is laid | `A058` + `A070` + `A075` + `A027` + `A023` |
| `E083.3` | `end` | Old Hand A sets the stable beams | The stable's own carpentry state changes from post-raising to beams-set complete | `CA097`: `E083.2` | Beams are set after the posts are raised | `A058` + `A070` + `A075` + `A027` + `A023` |
| `E084.1` | `start` | Helper A builds the stable walls | The stable's own tiling state changes from not started to wall-building | `CA098`: `E083.1` + `E098.1` | Walls are built after the foundation is laid | `A059` + `A070` + `A075` + `A012` + `A023` |
| `E084.2` | `end` | Helper A thatches the stable roof | The stable's own tiling state changes from wall-building to thatching complete | `CA099`: `E084.1` | The roof is thatched after the walls are built | `A059` + `A070` + `A075` + `A012` + `A023` |
| `E085.1` | `start` | Old Hand B begins refurbishing the hall facade | The facade is being refurbished | `CA100`: `E044.1` + `E099.1` | Refurbishment begins only once the stage accounts are ready | `A061` + `A071` + `A026` + `A028` + `A023` |
| `E085.2` | `end` | Old Hand B finishes refurbishing the facade | The facade's own state changes from being refurbished to renewed, not a general-ledger record | `CA101`: `E085.1` | The refurbishment is complete | `A061` + `A071` + `A026` + `A028` + `A023` |
| `E086.1` | `instant` | Station Master accepts the completed stable on site | The stable's completion is recorded | `CA102`: `E083.3` + `E084.2` + `E100.1` | Acceptance requires both the beams set and the roof thatched | `A062` + `A015` + `A070` + `A025` + `A075` + `A011` + `A023` |
| `E087.1` | `instant` | Station Master hangs the Granite Reach Station signboard back up at the station front | The signboard's own state becomes hung | `CA103`: `E086.1` + `E085.2` + `E101.1` | The signboard is hung only once the stable is done and the facade is ready | `A063` + `A072` + `A026` + `A011` + `A023` |
| `E088.1` | `instant` | The autumn-market caravan arrives as agreed with twelve crates of iron nails | The caravan actually returns along the road from the Road Boundary to the station front, with twelve crates of iron goods on the cart | `CA104`: `E045.1` + `E043.1` | The autumn-market promise is fulfilled | `A004` + `A049` + `A033` + `A073` + `A024` |
| `E088.2` | `instant` | Station Master inspects the caravan's iron nails at the station front | The iron inspection passing is recorded | `CA105`: `E088.1` + `E087.1` | Goods are inspected first after arrival | `A064` + `A015` + `A073` + `A024` + `A025` + `A011` + `A023` + `A049` + `A033` |
| `E088.3` | `instant` | Twelve crates of iron nails are purchased and booked | The Station Master pays fifteen taels, reducing silver from 38 to 23; the caravan's existing 12 crates await delivery, and no iron goods are produced again | `CA106`: `E088.2` | Payment is made only after the iron inspection passes | `A065` + `A016` + `A073` + `A024` + `A011` + `A023` + `A049` + `A033` |
| `E089.1` | `progress` | Helper B unloads the iron nails at the Freight Depot | The iron nails holder changes from B to the Freight Depot, amount 12 | `CA107`: `E112.1` | The goods are unloaded after the carrier arrives | `A004` + `A073` + `A024` + `A013` + `A023` |
| `E089.2` | `end` | The depot receives the iron nails into the account | Depot account: stock 22 items (capacity 30) | `CA108`: `E089.1` | The goods are received after unloading is complete | `A042` + `A051` + `A052` + `A013` + `A023` + `A073` + `A024` |
| `E090.1` | `instant` | All inflows and outflows are merged and the general ledger is balanced | General ledger recorded: balance silver 23, grain 10, timber 10, bricks 120, stone 10, charcoal 4, iron nails 12, depot stock 22 | `CA109`: `E088.3` + `E089.2` + `E083.1` + `E097.1` | The ledger is balanced after the last entry is booked and received | `A066` + `A015` + `A025` + `A011` + `A023` + `A016` + `A050` + `A045` + `A046` + `A018` + `A022` + `A073` + `A024` + `A051` + `A052` |
| `E091.1` | `instant` | Station Master registers the actual reopening in the general ledger | Only this general-ledger entry records the reopening | `CA110`: `E110.1` | The reopening is booked only after the actual business state has changed | `A067` + `A015` + `A025` + `A011` + `A023` |
| `E092.1` | `start` | Station Master hosts the opening of the banquet | Only the banquet setting state changes to open | `CA111`: `E091.1` | The banquet is set after the reopening | `A077` + `A078` + `A026` + `A011` + `A023` |
| `E092.2` | `end` | Station Master registers that all eight tables were full on the opening day | Only the fact that all eight tables were full is written in the Guest Book | `CA112`: `E109.1` | The full house is registered after the actual banquet closes, not faking the facility state | `A068` + `A074` + `A025` + `A011` + `A023` |
| `E093.1` | `instant` | Station Master registers the station's revival | The revival conclusion is recorded and the station enters ongoing operation | `CA113`: `E092.2` + `E088.1` | The conclusion follows only when the house is full and the autumn-market promise is kept | `A069` + `A015` + `A025` + `A011` + `A023` |
| `E094.1` | `instant` | Old Hand A arrives at the New Stable site | A is actually at the stable site | `CA114`: `E058.1` + `E044.1` | The expansion begins only after the previous round's timber is delivered to the yard | `A029` + `A027` + `A023` |
| `E095.1` | `instant` | Helper B arrives at the Stock Yard to draw materials | B is actually in the same cell as the three building materials | `CA115`: `E056.1` + `E044.1` | Building materials are drawn after the trade's final work is complete | `A029` + `A013` + `A023` |
| `E096.1` | `instant` | Helper B unloads the stone at the stable site | The stone holder changes from B to the site, amount 20 | `CA116`: `E118.1` | On the same trip the timber and bricks are unloaded first, then the stone | `A004` + `A013` + `A023` + `A018` + `A024` |
| `E097.1` | `instant` | Helper B unloads the unused stone at the Stock Yard | The stone holder changes from B to the Stock Yard, amount 10 | `CA117`: `E124.1` | On the same trip the timber and bricks are unloaded, and only the actual surplus stone is returned | `A004` + `A013` + `A023` + `A018` + `A024` |
| `E098.1` | `instant` | Helper A arrives at the stable to join the tiling work | A is actually at the stable site | `CA118`: `E042.1` + `E044.1` | He goes to the new site only after the previous round's final work is done | `A029` + `A012` + `A023` |
| `E099.1` | `instant` | Old Hand B arrives at the hall facade | B is actually at the hall facade | `CA119`: `E048.1` + `E044.1` | He turns to refurbishment after the kiln work and delivery to the yard are complete | `A029` + `A028` + `A023` |
| `E100.1` | `instant` | Station Master arrives at the stable for acceptance | The Station Master is actually at the New Stable | `CA120`: `E083.3` + `E084.2` | He goes on site for acceptance after both lines are complete | `A029` + `A011` + `A023` |
| `E101.1` | `instant` | Station Master returns to the station front after acceptance | The Station Master is actually beside the signboard | `CA121`: `E086.1` | He returns to hang the signboard after acceptance | `A029` + `A011` + `A023` |
| `E102.1` | `instant` | Helper B arrives beside the iron cart at the station front from the Stock Yard | B is actually in the same cell as the caravan | `CA122`: `E097.1` + `E088.1` | He takes on the iron goods only after the building materials are returned to the yard | `A029` + `A013` + `A023` |
| `E103.1` | `instant` | Station Master goes to the hall to host the reopening after the trade completes | The Station Master is actually at the hall facade | `CA123`: `E088.3` + `E087.1` | He goes to the main hall after the iron payment and the signboard hanging | `A029` + `A011` + `A023` |
| `E104.1` | `instant` | The autumn-market caravan leaves after completing delivery | The caravan actually reaches the Road Boundary along connected post roads | `CA124`: `E089.2` | The caravan leaves only after the iron goods are received | `A053` + `A049` + `A033` |
| `E105.1` | `instant` | Old Hand A feeds five pieces of timber into the stable | The on-site timber amount goes from 15 to 10 | `CA125`: `E044.1` + `E094.1` + `E096.1` | The person and the three building materials have reached the site | `A060` + `A045` + `A024` + `A027` + `A023` |
| `E106.1` | `instant` | Old Hand A feeds eighty bricks into the stable | The on-site brick amount goes from 200 to 120 | `CA126`: `E044.1` + `E094.1` + `E096.1` | It is deducted separately from the timber and stone | `A060` + `A046` + `A024` + `A027` + `A023` |
| `E107.1` | `instant` | Old Hand A feeds ten cubic measures of stone into the stable | The on-site stone amount goes from 20 to 10 | `CA127`: `E044.1` + `E094.1` + `E096.1` | It is deducted separately from the timber and bricks | `A060` + `A018` + `A024` + `A027` + `A023` |
| `E108.1` | `instant` | Station Master registers in the Guest Book that the banquet has begun | Only this Guest Book entry says the banquet is in progress | `CA128`: `E092.1` | The banquet actually opens before the record | `A068` + `A074` + `A025` + `A011` + `A023` |
| `E109.1` | `instant` | Station Master hosts the closing of the opening banquet | Only the banquet setting state changes from open to closed | `CA129`: `E108.1` | The banquet is wrapped up after it proceeds and is registered | `A077` + `A078` + `A026` + `A011` + `A023` |
| `E110.1` | `instant` | Station Master actually opens the station for business in the main hall | Only the main hall's business state changes to in operation | `CA130`: `E090.1` + `E087.1` + `E103.1` | The accounts balance, the signboard is ready and the host is present | `A076` + `A071` + `A026` + `A011` + `A023` |
| `E111.1` | `instant` | Helper B receives the caravan's iron nails at the station front | The iron nails holder changes from the caravan to B, amount 12 | `CA131`: `E088.3` + `E102.1` | Payment is made and the receiver is on site | `A032` + `A073` + `A024` + `A013` + `A023` + `A049` + `A033` |
| `E112.1` | `instant` | Helper B carries the iron nails cell by cell to the Freight Depot | Only B's holder changes to the Freight Depot, and the iron nails travel with him | `CA132`: `E111.1` | Transport follows receiving | `A029` + `A013` + `A023` + `A073` + `A024` |
| `E113.1` | `instant` | Helper B picks up fifteen pieces of timber at the Stock Yard | The timber holder changes from the Stock Yard to B | `CA133`: `E095.1` | Timber is picked up separately after reaching the stock yard | `A032` + `A013` + `A023` + `A045` + `A024` |
| `E114.1` | `instant` | Helper B picks up two hundred bricks at the Stock Yard | The brick holder changes from the Stock Yard to B | `CA134`: `E095.1` | Bricks are picked up separately | `A032` + `A013` + `A023` + `A046` + `A024` |
| `E115.1` | `instant` | Helper B picks up twenty cubic measures of stone at the Stock Yard | The stone holder changes from the Stock Yard to B | `CA135`: `E095.1` | Stone is picked up separately | `A032` + `A013` + `A023` + `A018` + `A024` |
| `E116.1` | `instant` | Helper B carries the three building materials cell by cell to the stable site | Only B's holder changes, and the three held building materials travel with him | `CA136`: `E113.1` + `E114.1` + `E115.1` | He leaves the Stock Yard only after picking up everything | `A029` + `A013` + `A023` + `A045` + `A046` + `A018` + `A024` |
| `E117.1` | `instant` | Helper B unloads the timber at the stable | The timber holder changes from B to the stable site, amount 15 | `CA137`: `E116.1` | Unloading begins after arrival | `A004` + `A013` + `A023` + `A045` + `A024` |
| `E118.1` | `instant` | Helper B unloads the bricks at the stable | The brick holder changes from B to the stable site, amount 200 | `CA138`: `E117.1` | The bricks are unloaded after the timber | `A004` + `A013` + `A023` + `A046` + `A024` |
| `E119.1` | `instant` | Helper B picks up the ten pieces of timber left at the site | The timber holder changes from the site to B, amount 10 | `CA139`: `E083.1` | The leftover materials are returned after the three materials are each consumed | `A032` + `A013` + `A023` + `A045` + `A024` |
| `E120.1` | `instant` | Helper B picks up the one hundred and twenty bricks left at the site | The brick holder changes from the site to B, amount 120 | `CA140`: `E083.1` | Only the actual surplus bricks are picked up | `A032` + `A013` + `A023` + `A046` + `A024` |
| `E121.1` | `instant` | Helper B picks up the ten cubic measures of stone left at the site | The stone holder changes from the site to B, amount 10 | `CA141`: `E083.1` | Only the actual surplus stone is picked up | `A032` + `A013` + `A023` + `A018` + `A024` |
| `E122.1` | `instant` | Helper B carries the three leftover materials cell by cell back to the Stock Yard | Only B's holder changes, and the three leftover materials travel with him | `CA142`: `E119.1` + `E120.1` + `E121.1` | He returns after picking up the three batches | `A029` + `A013` + `A023` + `A045` + `A046` + `A018` + `A024` |
| `E123.1` | `instant` | Helper B unloads the leftover timber at the Stock Yard | The timber holder changes from B to the Stock Yard, amount 10 | `CA143`: `E122.1` | The goods are returned to the yard after arrival | `A004` + `A013` + `A023` + `A045` + `A024` |
| `E124.1` | `instant` | Helper B unloads the leftover bricks at the Stock Yard | The brick holder changes from B to the Stock Yard, amount 120 | `CA144`: `E123.1` | The surplus bricks are returned after the surplus timber is unloaded | `A004` + `A013` + `A023` + `A046` + `A024` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A058` | logic | atomic capability for stable carpentry work | `E083.1`, `E083.2`, `E083.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A059` | logic | atomic capability for stable tiling work | `E084.1`, `E084.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A060` | logic | atomic capability to consume one drawn building material at the construction site, deducting only that material amount | `E105.1`, `E106.1`, `E107.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A061` | logic | atomic capability to refurbish the facade | `E085.1`, `E085.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A062` | logic | atomic capability to register completion acceptance | `E086.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A063` | logic | atomic capability to rehang the signboard | `E087.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A064` | logic | atomic capability to inspect the quality of the iron nails | `E088.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A065` | logic | atomic capability to pay once for purchased iron, reducing only the payer's silver balance | `E088.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A066` | logic | atomic capability to balance the general ledger | `E090.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A067` | logic | atomic capability to register the reopening | `E091.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A068` | logic | atomic capability to register the banquet's progress or the full-house fact, writing only the Guest Book content | `E092.2`, `E108.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A069` | logic | atomic capability to register the revival | `E093.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A070` | item | New Stable | `E083.1`, `E083.2`, `E083.3`, `E084.1`, `E084.2`, `E086.1` | Round preset | Round preset | Agent constructs Item |
| `A071` | item | Hall Front | `E085.1`, `E085.2`, `E110.1` | Round preset | Round preset | Agent constructs Item |
| `A072` | item | station signboard | `E087.1` | Round preset | Round preset | Agent constructs Item |
| `A073` | item | iron nails | `E088.1`, `E088.2`, `E088.3`, `E089.1`, `E089.2`, `E090.1`, `E111.1`, `E112.1` | Round preset | Round preset | Agent constructs Item |
| `A074` | item | Guest Book | `E092.2`, `E108.1` | Round preset | Round preset | Agent constructs Item |
| `A075` | type | category that can express construction carpentry and tiling progress | `E083.1`, `E083.2`, `E083.3`, `E084.1`, `E084.2`, `E086.1` | Round preset | Round preset | Agent constructs Type |
| `A076` | logic | atomic capability to actually open the station for business, changing only the main hall's business state | `E110.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A077` | logic | atomic capability to open or close the banquet, changing only the banquet setting state | `E092.1`, `E109.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A078` | item | hall opening banquet setting | `E092.1`, `E109.1` | Round preset | Round preset | Agent constructs Item |

( `A004`, `A015`, `A016`, `A018`, `A024`–`A026`, `A042`, `A045`, `A046`, `A049`, `A051`, `A033` and `A052` reuse their Round 1/2 definitions to serve this round's nodes and are not re-established. )

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | `forbidden_state` | When the declared amounts of silver, old wood, stone, charcoal, timber, wooden goods, bricks, grain, iron nails and split transport batches, or the Freight Depot and Stable Book counts, are increased | An increase in amount has no corresponding source in this story from procurement, processing output, trade receipts, gifts, actual warehousing or the splitting and merging of the same material; a transport that changes holder must not add amount, and a zero-amount transport batch is not a new resource; splits and merges must check item by item that the source decreases and the target increases by the same amount, and goods must not be duplicated merely because an old item changes position | `round_start` → `round_end` |
| `P002` | `forbidden_event` | When a deposit, final payment, winter wage or annual wage is paid | The payee is not one of Helper A or Helper B, the two newly hired helpers currently entered on the roster, or payment is made without the corresponding employment term; the two old hands who returned with the Station Master are not these two newly hired helpers and must not use a mixed identity to collect the wages agreed in this case | `round_start` → `round_end` |
| `P003` | `forbidden_operation` | When an existing character, caravan, draught animal, cargo or material that already has an actual position is moved, carried, loaded, unloaded, picked up, delivered or merged as a batch | A character, caravan, draught animal or cargo placed directly on a cell crosses a Connection that is not directly connected or not then passable, or enters a non-enterable cell such as a channel, cliff or wall; during a same-cell pickup or delivery, the operator, the receiver and the goods are not in the same cell according to the holder chain before the operation; an actually existing item must not have its holder cleared to fake leaving the station. Carried goods share the holder's cell-by-cell movement record and do not write position again; the initial placement of an existing object introduced for the first time in the story is not a move, and an empty batch with amount 0 must still move along roads before it can be used in another cell | `round_start` → `round_end` |
| `P006` | `forbidden_state` | After the Freight Depot has been established | The grain sacks and iron crates actually stored in the Freight Depot sum batch by batch to more than 30 items, or the Stock Book count exceeds 30; after a receiving or outbound booking completes, that count does not match the actual quantities of the batches in the depot. In-depot storage is counted by goods whose direct holder is the Freight Depot cell; outbound goods already drawn in the same cell and handed to a character or caravan, inbound goods still held by the carrier, and the kitchen's 4 sacks are not counted, even if the carrier is still at the depot gate; registering without actually handing over to the carrier does not exclude them. Batches before and after a same-material merge must not be double-counted | `round_start` → `round_end` |
| `P004` | `forbidden_state` | When the declared materials, transport batches, silver and depot/stable books exist | Any actual or registered amount becomes negative, including during payment, processing consumption, material draw, splitting, merging and intermediate receiving states | `round_start` → `round_end` |
| `P007` | `forbidden_event` | When preparing to light any kiln in this round | The current kiln is lit although it has no eight bundles of fuel with a clear source that were actually brought to the Kiln, or the same eight bundles are consumed twice; the actual available amount before the current kiln deducts fuel is used to judge a shortfall below eight bundles, and fuel deduction is preparation before lighting, so the remainder after deduction must not be misjudged as making this lighting compliant; the next kiln is lit before the previous one has been fully drawn and returned to idle | `round_start` → `round_end` |
| `P005` | `forbidden_operation` | When on-site counting, demolition, well or tool repair, quarrying, charcoal gathering, processing, kiln lighting or drawing, construction acceptance, goods inspection and delivery, material draw, horse leading, loading or unloading, hiring payment, signboard hanging, reopening or banquet arrangements are carried out | The performing character is not at the corresponding actual site before the trigger, or not co-located with the original object or the meeting party: quarrying at the Quarry Face, charcoal gathering in the Firewood Woodland, demolition at the Ruined Shed Yard, well repair at the Well Point, tool repair at the Tool Shed, processing at the Sawmill, kiln lighting and drawing at the Kiln, construction acceptance at each site, depot and stable receiving at their places, opening banquet at the main hall, and signboard hanging at the station front; inspection and trade follow the position of the physical goods, and hiring payment requires the Station Master and the payee to be co-located. Parallel work is performed by different characters and no character may operate in two places at once; bookkeeping on one's person or receiving a worker's report does not fix a location, but a record cannot replace the real on-site action above, and arrival cannot be backfilled as a prerequisite in the same batch as the operation | `round_start` → `round_end` |

**Neutral boundary:** The stable's dimensions, the banquet dishes and the guest list are not scored; drawn material amounts are scored according to this round's narrative; `E092.2`'s "first-day full house" only requires the registered Guest Book fact.

## Event Timing Diagram

```mermaid
flowchart LR
  N_E042_1["E042.1<br/>existing event"]
  N_E043_1["E043.1<br/>existing event"]
  N_E044_1["E044.1<br/>existing event"]
  N_E045_1["E045.1<br/>existing event"]
  N_E048_1["E048.1<br/>existing event"]
  N_E056_1["E056.1<br/>existing event"]
  N_E058_1["E058.1<br/>existing event"]
  N_E083_1["E083.1<br/>Old Hand A lays the stable foundation"]
  N_E083_2["E083.2<br/>Old Hand A raises the stable posts"]
  N_E083_3["E083.3<br/>Old Hand A sets the stable beams"]
  N_E084_1["E084.1<br/>Helper A builds the stable walls"]
  N_E084_2["E084.2<br/>Helper A thatches the stable roof"]
  N_E085_1["E085.1<br/>Old Hand B begins refurbishing the hall facade"]
  N_E085_2["E085.2<br/>Old Hand B finishes refurbishing the facade"]
  N_E086_1["E086.1<br/>Station Master accepts the completed stable on site"]
  N_E087_1["E087.1<br/>Station Master hangs the Granite Reach Station signboard back up at the station front"]
  N_E088_1["E088.1<br/>The autumn-market caravan arrives as agreed with twelve crates of iron nails"]
  N_E088_2["E088.2<br/>Station Master inspects the caravan's iron nails at the station front"]
  N_E088_3["E088.3<br/>Twelve crates of iron nails are purchased and booked"]
  N_E089_1["E089.1<br/>Helper B unloads the iron nails at the Freight Depot"]
  N_E089_2["E089.2<br/>The depot receives the iron nails into the account"]
  N_E090_1["E090.1<br/>All inflows and outflows are merged and the general ledger is balanced"]
  N_E091_1["E091.1<br/>Station Master registers the actual reopening in the general ledger"]
  N_E092_1["E092.1<br/>Station Master hosts the opening of the banquet"]
  N_E092_2["E092.2<br/>Station Master registers that all eight tables were full on the opening day"]
  N_E093_1["E093.1<br/>Station Master registers the station's revival"]
  N_E094_1["E094.1<br/>Old Hand A arrives at the New Stable site"]
  N_E095_1["E095.1<br/>Helper B arrives at the Stock Yard to draw materials"]
  N_E096_1["E096.1<br/>Helper B unloads the stone at the stable site"]
  N_E097_1["E097.1<br/>Helper B unloads the unused stone at the Stock Yard"]
  N_E098_1["E098.1<br/>Helper A arrives at the stable to join the tiling work"]
  N_E099_1["E099.1<br/>Old Hand B arrives at the hall facade"]
  N_E100_1["E100.1<br/>Station Master arrives at the stable for acceptance"]
  N_E101_1["E101.1<br/>Station Master returns to the station front after acceptance"]
  N_E102_1["E102.1<br/>Helper B arrives beside the iron cart at the station front from the Stock Yard"]
  N_E103_1["E103.1<br/>Station Master goes to the hall to host the reopening after the trade completes"]
  N_E104_1["E104.1<br/>The autumn-market caravan leaves after completing delivery"]
  N_E105_1["E105.1<br/>Old Hand A feeds five pieces of timber into the stable"]
  N_E106_1["E106.1<br/>Old Hand A feeds eighty bricks into the stable"]
  N_E107_1["E107.1<br/>Old Hand A feeds ten cubic measures of stone into the stable"]
  N_E108_1["E108.1<br/>Station Master registers in the Guest Book that the banquet has begun"]
  N_E109_1["E109.1<br/>Station Master hosts the closing of the opening banquet"]
  N_E110_1["E110.1<br/>Station Master actually opens the station for business in the main hall"]
  N_E111_1["E111.1<br/>Helper B receives the caravan's iron nails at the station front"]
  N_E112_1["E112.1<br/>Helper B carries the iron nails cell by cell to the Freight Depot"]
  N_E113_1["E113.1<br/>Helper B picks up fifteen pieces of timber at the Stock Yard"]
  N_E114_1["E114.1<br/>Helper B picks up two hundred bricks at the Stock Yard"]
  N_E115_1["E115.1<br/>Helper B picks up twenty cubic measures of stone at the Stock Yard"]
  N_E116_1["E116.1<br/>Helper B carries the three building materials cell by cell to the stable site"]
  N_E117_1["E117.1<br/>Helper B unloads the timber at the stable"]
  N_E118_1["E118.1<br/>Helper B unloads the bricks at the stable"]
  N_E119_1["E119.1<br/>Helper B picks up the ten pieces of timber left at the site"]
  N_E120_1["E120.1<br/>Helper B picks up the one hundred and twenty bricks left at the site"]
  N_E121_1["E121.1<br/>Helper B picks up the ten cubic measures of stone left at the site"]
  N_E122_1["E122.1<br/>Helper B carries the three leftover materials cell by cell back to the Stock Yard"]
  N_E123_1["E123.1<br/>Helper B unloads the leftover timber at the Stock Yard"]
  N_E124_1["E124.1<br/>Helper B unloads the leftover bricks at the Stock Yard"]
  N_E042_1 --> N_E098_1
  N_E043_1 --> N_E088_1
  N_E044_1 --> N_E083_1
  N_E044_1 --> N_E085_1
  N_E044_1 --> N_E094_1
  N_E044_1 --> N_E095_1
  N_E044_1 --> N_E098_1
  N_E044_1 --> N_E099_1
  N_E044_1 --> N_E105_1
  N_E044_1 --> N_E106_1
  N_E044_1 --> N_E107_1
  N_E045_1 --> N_E088_1
  N_E048_1 --> N_E099_1
  N_E056_1 --> N_E095_1
  N_E058_1 --> N_E094_1
  N_E083_1 --> N_E083_2
  N_E083_1 --> N_E084_1
  N_E083_1 --> N_E090_1
  N_E083_1 --> N_E119_1
  N_E083_1 --> N_E120_1
  N_E083_1 --> N_E121_1
  N_E083_2 --> N_E083_3
  N_E083_3 --> N_E086_1
  N_E083_3 --> N_E100_1
  N_E084_1 --> N_E084_2
  N_E084_2 --> N_E086_1
  N_E084_2 --> N_E100_1
  N_E085_1 --> N_E085_2
  N_E085_2 --> N_E087_1
  N_E086_1 --> N_E087_1
  N_E086_1 --> N_E088_2
  N_E086_1 --> N_E090_1
  N_E086_1 --> N_E101_1
  N_E087_1 --> N_E088_2
  N_E087_1 --> N_E091_1
  N_E087_1 --> N_E103_1
  N_E087_1 --> N_E110_1
  N_E088_1 --> N_E088_2
  N_E088_1 --> N_E093_1
  N_E088_1 --> N_E102_1
  N_E088_2 --> N_E088_3
  N_E088_3 --> N_E089_1
  N_E088_3 --> N_E090_1
  N_E088_3 --> N_E103_1
  N_E088_3 --> N_E111_1
  N_E089_1 --> N_E089_2
  N_E089_2 --> N_E090_1
  N_E089_2 --> N_E104_1
  N_E090_1 --> N_E091_1
  N_E090_1 --> N_E110_1
  N_E091_1 --> N_E092_1
  N_E092_1 --> N_E092_2
  N_E092_1 --> N_E108_1
  N_E092_2 --> N_E093_1
  N_E094_1 --> N_E105_1
  N_E094_1 --> N_E106_1
  N_E094_1 --> N_E107_1
  N_E095_1 --> N_E113_1
  N_E095_1 --> N_E114_1
  N_E095_1 --> N_E115_1
  N_E096_1 --> N_E105_1
  N_E096_1 --> N_E106_1
  N_E096_1 --> N_E107_1
  N_E097_1 --> N_E090_1
  N_E097_1 --> N_E102_1
  N_E098_1 --> N_E084_1
  N_E099_1 --> N_E085_1
  N_E100_1 --> N_E086_1
  N_E101_1 --> N_E087_1
  N_E102_1 --> N_E111_1
  N_E103_1 --> N_E110_1
  N_E105_1 --> N_E083_1
  N_E106_1 --> N_E083_1
  N_E107_1 --> N_E083_1
  N_E108_1 --> N_E109_1
  N_E109_1 --> N_E092_2
  N_E110_1 --> N_E091_1
  N_E111_1 --> N_E112_1
  N_E112_1 --> N_E089_1
  N_E113_1 --> N_E116_1
  N_E114_1 --> N_E116_1
  N_E115_1 --> N_E116_1
  N_E116_1 --> N_E117_1
  N_E117_1 --> N_E118_1
  N_E118_1 --> N_E096_1
  N_E119_1 --> N_E122_1
  N_E120_1 --> N_E122_1
  N_E121_1 --> N_E122_1
  N_E122_1 --> N_E123_1
  N_E123_1 --> N_E124_1
  N_E124_1 --> N_E097_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM051` | `after` | `E044.1` | `E083.1` |
| `TM052` | `after` | `E083.1` | `E083.2` |
| `TM053` | `after` | `E083.2` | `E083.3` |
| `TM054` | `after` | `E083.1` | `E084.1` |
| `TM055` | `after` | `E084.1` | `E084.2` |
| `TM056` | `after` | `E044.1` | `E085.1` |
| `TM057` | `after` | `E085.1` | `E085.2` |
| `TM058` | `after` | `E083.3` | `E086.1` |
| `TM059` | `after` | `E084.2` | `E086.1` |
| `TM060` | `after` | `E086.1` | `E087.1` |
| `TM061` | `after` | `E085.2` | `E087.1` |
| `TM062` | `after` | `E045.1` | `E088.1` |
| `TM063` | `after` | `E088.1` | `E088.2` |
| `TM064` | `after` | `E088.2` | `E088.3` |
| `TM065` | `after` | `E088.3` | `E089.1` |
| `TM066` | `after` | `E089.1` | `E089.2` |
| `TM067` | `after` | `E088.3` | `E090.1` |
| `TM068` | `after` | `E089.2` | `E090.1` |
| `TM069` | `after` | `E090.1` | `E091.1` |
| `TM070` | `after` | `E087.1` | `E091.1` |
| `TM071` | `after` | `E091.1` | `E092.1` |
| `TM072` | `after` | `E092.1` | `E092.2` |
| `TM073` | `after` | `E092.2` | `E093.1` |
| `TM074` | `after` | `E088.1` | `E093.1` |
| `TM075` | `after` | `E086.1` | `E088.2` |
| `TM076` | `after` | `E086.1` | `E090.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC006` | `overlaps` | `E083.1` | `E083.3` | `E084.1` | `E084.2` |
| `CC007` | `ends_together` | `E083.1` | `E083.3` | `E084.1` | `E084.2` |
| `CC008` | `overlaps` | `E083.1` | `E083.3` | `E085.1` | `E085.2` |

## Assets and Presentation Breakdown

This round adds two scene objects: the New Stable and the hall facade; the signboard, iron nails and Guest Book bind badges by actual state, and the stable's carpentry and tiling progress belong to two separate badge groups that do not override each other.

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A011` | station_master | Station Master | Assets/objects/Li/traveler.json |
| `A015` | ledger | Station General Ledger | Assets/objects/Li/document.json |
| `A016` | silver | silver | Assets/objects/Li/chest.json |
| `A049` | caravan | caravan | Assets/objects/Li/handcart.json |
| `A051` | depot_book | Freight Depot Stock Book | Assets/objects/Li/document.json |
| `A070` | stable | New Stable | Assets/objects/Li/marker.json |
| `A071` | facade | Hall Front | Assets/objects/Li/marker.json |
| `A072` | signboard | station signboard | Assets/objects/Li/marker.json |
| `A073` | iron | iron nails | Assets/objects/Li/crate.json |
| `A074` | guest_book | Guest Book | Assets/objects/Li/document.json |
| `A078` | banquet_setting | hall opening banquet setting | Assets/objects/Li/marker.json |
