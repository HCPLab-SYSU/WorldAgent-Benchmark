# Round 4 Details

## Round Input

> # Round 4: Rescue and Arrival at the Oasis
>
> The canyon-mouth search team obtains the registered footprint direction; the hired guide actually joins the squad at the canyon mouth and searches with it by following the markers and footprints; this task does not count as unauthorized solo travel. The squad starts searching, follows the road deep into the trace, truly finds the missing and weakened camel driver, and then writes the rescue book. The squad supports and carries him to the medical tent, not letting the weakened man walk alone; upon reaching the medical tent the doctor starts treatment, and only once treatment is complete and the man can walk again is the medical result recorded.
>
> Tank Bing is already set up, the dispatched workers have rejoined, and the camel driver has finished treatment; the convoy then goes from the canyon mouth to the medical tent to take the man back; the camel driver and the guide each return to the main team in the same cell, and the convoy then sets off, following the end-segment markers to Oasis Gate and actually stopping at the trade yard. The scribe separately records the arrival. At the yard the trade clerk separately begins inspecting the salt and inspecting the cloth, each confirming forty loads of salt and twenty-five loads of cloth, and writes a load-by-load handover ledger; this is only verifying and recording goods, and the salt and cloth are still on the camels. Only after both goods are verified and the handover is on record does the trade clerk actually sign acceptance, and then records the signature note. No goods may be unloaded into storage before signing.
>
> The trade clerk fills in the receipt and hands it to the scribe present to keep. The scribe and the advance crew carry the ledger and the work markers to the convoy guild hall; once both parties have actually arrived, at the same moment the scribe registers the snapshot of the current remaining volumes of Tanks Jia, Yi and Bing, the guild clerk opens the marker handover book. Then the Tank Jia post, the first-segment marker, the night marker, marker Yi and marker Bing are transferred item by item to guild custody, with fixed markers staying in place and not being dug up to break the route; the advance crew actually hands over the work markers it carries, and the guild clerk records the handover as complete. The water-account settlement must reflect the actual fills and drawals, and must not forget the four skins drawn from Tank Yi.
>
> After signing, the convoy goes to the trade-station storehouse, and the quartermaster unloads the salt and the cloth into the storehouse separately, then unloads the carried gear into the stack room, without moving goods remotely. The tax clerk registers the water-tax payable item for this journey at the tax desk; after the water account is settled the scribe assesses the wages and writes the payable settlement note. This story only requires the tax amount and wage account item to be assessed; it does not claim cash has been paid. After all acceptance, actual storage, receipt custody, water-tax and wage registration, and marker handover are done, the scribe carries the journey log to the archive position, actually places the log into the document case, then registers the archive and closes this journey, and the Sand-Sea Water Supply Line case is closed.

## Events, Structural Availability and Contradiction Probes

Carried over: the main team is at the canyon mouth, and the camel driver is truly at lost_track with health=weak and phase=lost. The doctor is initially at med_camp, the trade clerk at trade_yard, the guild clerk at guild_hall, the tax clerk at tax_desk and the archivist at archive_box; no fixed staff have a fabricated arrival event. The salt and cloth are still on camel_train, and the carried riding_gear accompanies the cargo camels from departure, not appearing from nothing on the night lane. The marker handover distinguishes in-place custody from the physical handover of the carried work markers; records do not replace their state and position.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E113` | Guide joins the search team at the canyon mouth | `E113.1` | `E113.1` → `E113.1` |
| `E114` | Search team starts following the markers to find the person | `E114.1` → `E114.2` → `E114.3` | `E114.1` → `E114.3` |
| `E115` | The same camel driver goes from lost to found | `E115.1` | `E115.1` → `E115.1` |
| `E116` | Squad registers the rescue | `E116.1` | `E116.1` → `E116.1` |
| `E117` | Squad supports and carries the camel driver | `E117.1` → `E117.2` | `E117.1` → `E117.2` |
| `E118` | Doctor starts treating the camel driver | `E118.1` → `E118.2` → `E118.3` | `E118.1` → `E118.3` |
| `E119` | Main team starts going to Med Camp to fetch the person | `E119.1` | `E119.1` → `E119.1` |
| `E120` | Main team reaches Med Camp to fetch the person | `E120.1` → `E120.2` | `E120.1` → `E120.2` |
| `E121` | Main team stops at Med Camp to fetch the person | `E121.1` | `E121.1` → `E121.1` |
| `E122` | Guide returns to the main team in the same cell | `E122.1` | `E122.1` → `E122.1` |
| `E123` | Main team starts the final journey | `E123.1` → `E123.2` → `E123.3` → `E123.4` → `E123.5` | `E123.1` → `E123.5` |
| `E124` | Trade clerk starts inspecting the salt | `E124.1` → `E124.2` → `E124.3` | `E124.1` → `E124.3` |
| `E125` | Trade clerk starts inspecting the cloth | `E125.1` → `E125.2` | `E125.1` → `E125.2` |
| `E126` | Trade clerk actually signs acceptance | `E126.1` → `E126.2` | `E126.1` → `E126.2` |
| `E127` | Trade clerk fills the receipt | `E127.1` → `E127.2` | `E127.1` → `E127.2` |
| `E128` | Scribe carries the ledger to the guild hall | `E128.1` | `E128.1` → `E128.1` |
| `E129` | Advance crew carries the work marker to the guild hall | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Scribe records the three-tank settlement snapshot | `E130.1` | `E130.1` → `E130.1` |
| `E131` | Guild clerk opens the marker handover book | `E131.1` → `E131.2` → `E131.3` → `E131.4` | `E131.1` → `E131.4` |
| `E132` | Guild takes over the first-segment marker | `E132.1` | `E132.1` → `E132.1` |
| `E133` | Guild takes over the night marker | `E133.1` | `E133.1` → `E133.1` |
| `E134` | Guild takes over marker Yi | `E134.1` | `E134.1` → `E134.1` |
| `E135` | Guild takes over marker Bing | `E135.1` | `E135.1` → `E135.1` |
| `E136` | Main team starts transferring to the storehouse | `E136.1` | `E136.1` → `E136.1` |
| `E137` | Main team brings the salt, cloth and gear to the storehouse | `E137.1` | `E137.1` → `E137.1` |
| `E138` | Main team stops at the storehouse | `E138.1` | `E138.1` → `E138.1` |
| `E139` | Quartermaster unloads the salt into the storehouse | `E139.1` | `E139.1` → `E139.1` |
| `E140` | Quartermaster unloads the cloth into the storehouse | `E140.1` | `E140.1` → `E140.1` |
| `E141` | Quartermaster unloads the carried gear into the storehouse | `E141.1` | `E141.1` → `E141.1` |
| `E142` | Tax clerk registers the water-tax payable item | `E142.1` | `E142.1` → `E142.1` |
| `E143` | Scribe assesses the wage payable | `E143.1` → `E143.2` | `E143.1` → `E143.2` |
| `E144` | Scribe carries the log to the archive position | `E144.1` | `E144.1` → `E144.1` |
| `E145` | Scribe actually places the log into the document case | `E145.1` → `E145.2` → `E145.3` | `E145.1` → `E145.3` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E113.1` | instant | Guide joins the search team at the canyon mouth | guide holder=search_team | `CA183`: `E111.1` + `E098.2` | The main convoy and the squad are both at the canyon mouth | `A064` + `A047` + `A175` + `A016` + `A039` |
| `E114.1` | start | Search team starts following the markers to find the person | search_team.phase=searching | `CA184`: `E113.1` | The exemption applies only when the hired guide actually travels with the team | `A163` + `A175` + `A039` + `A047` + `A016` |
| `E114.2` | progress | Search team follows the trace to the depths | search_team holder=lost_track | `CA185`: `E114.1` | Moves edge by edge to the person's location | `A013` + `A175` + `A039` |
| `E114.3` | end | Search team completes the search and confirms the identity | search_team.phase=found | `CA186`: `E114.2` + `E079.3` + `E080.1` | Confirms identity in the same cell and does not create a second person; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A189` + `A175` + `A142` + `A039` + `A016` |
| `E115.1` | instant | The same camel driver goes from lost to found | lost_driver.phase=found, health stays weak | `CA187`: `E114.2` + `E079.3` + `E080.1` | Confirms identity in the same cell and does not create a second person; this node writes one field once, and its ends trigger independently and complete in the same Step via CC | `A190` + `A175` + `A142` + `A039` + `A016` |
| `E116.1` | instant | Squad registers the rescue | rescue_book.content records finding the same weakened camel driver | `CA188`: `E114.3` + `E115.1` | Writes the book after actually finding the person | `A164` + `A176` + `A175` + `A020` + `A039` |
| `E117.1` | instant | Squad supports and carries the camel driver | lost_driver holder=search_team | `CA189`: `E116.1` | Carried in the same cell; the weak person does not walk alone | `A191` + `A142` + `A175` + `A016` + `A039` |
| `E117.2` | instant | Search team brings the camel driver and guide to Med Camp | search_team holder=med_camp | `CA190`: `E117.1` | Truly transported into the doctor's presence | `A013` + `A175` + `A142` + `A039` + `A016` |
| `E118.1` | start | Doctor starts treating the camel driver | lost_driver.health=treating | `CA191`: `E117.2` | The doctor was already in the tent; the person arrives first | `A165` + `A142` + `A194` + `A016` |
| `E118.2` | end | Camel driver recovers to walking | lost_driver.health=walking | `CA192`: `E118.1` | The person truly recovers; a tent record does not substitute | `A192` + `A142` + `A194` + `A016` |
| `E118.3` | instant | Doctor registers the medical result | med_tent.note records the camel driver can walk | `CA193`: `E118.2` | Health state precedes the record | `A193` + `A177` + `A194` + `A073` + `A016` |
| `E119.1` | instant | Main team starts going to Med Camp to fetch the person | convoy.phase=marching | `CA194`: `E118.3` + `E095.3` + `E109.2` + `E110.2` + `E111.1` + `E112.1` + `E107.3` | Move the main convoy only after Tank Bing, the crew and the treatment are ready | `A065` + `A040` + `A039` |
| `E120.1` | instant | Main team reaches Med Camp to fetch the person | convoy holder=med_camp | `CA195`: `E119.1` | Actually walks to the tent after starting | `A013` + `A040` + `A039` |
| `E121.1` | instant | Main team stops at Med Camp to fetch the person | convoy.phase=camped | `CA196`: `E120.1` | Stops in the same cell before taking the person back | `A066` + `A040` + `A039` |
| `E120.2` | instant | Camel driver returns to the cargo team in the same cell | lost_driver holder=cargo_team | `CA197`: `E121.1` | Both teams take the person back at the same Med Camp | `A064` + `A142` + `A041` + `A016` + `A039` |
| `E122.1` | instant | Guide returns to the main team in the same cell | guide holder=convoy | `CA198`: `E120.1` | The guide does not stay in the search team to lead the main convoy | `A064` + `A047` + `A040` + `A016` + `A039` |
| `E123.1` | start | Main team starts the final journey | convoy.phase=marching | `CA199`: `E120.2` + `E122.1` | All people are taken back | `A065` + `A040` + `A039` |
| `E123.2` | progress | Main convoy follows the end-segment markers to Oasis Gate | convoy holder=oasis_gate | `CA200`: `E123.1` | A real continuous cross-region journey | `A013` + `A040` + `A178` + `A039` + `A073` |
| `E123.3` | progress | Main convoy enters the Trade Yard | convoy holder=trade_yard | `CA201`: `E123.2` | Reaching the gate still does not allow remote handover | `A013` + `A040` + `A179` + `A039` + `A073` |
| `E123.4` | end | Main convoy stops at the Trade Yard | convoy.phase=camped | `CA202`: `E123.3` | Actual endpoint of the final journey | `A066` + `A040` + `A039` |
| `E123.5` | instant | Scribe records the arrival | march_ledger.content appends being at the trade yard | `CA203`: `E123.4` | Identity and position are not written to the ledger's holder | `A067` + `A033` + `A046` + `A072` + `A016` |
| `E124.1` | start | Trade clerk starts inspecting the salt | salt_load.status=checking | `CA204`: `E123.5` | In the same trade yard as the salt still on the camels | `A166` + `A027` + `A195` + `A018` + `A016` |
| `E124.2` | end | Trade clerk finishes inspecting the salt | salt_load.status=verified, count40 | `CA205`: `E124.1` | Truly inspects; does not unload | `A200` + `A027` + `A195` + `A018` + `A016` |
| `E125.1` | start | Trade clerk starts inspecting the cloth | cloth_load.status=checking | `CA206`: `E123.5` | Independent from the salt verification | `A166` + `A037` + `A195` + `A018` + `A016` |
| `E125.2` | end | Trade clerk finishes inspecting the cloth | cloth_load.status=verified, count25 | `CA207`: `E125.1` | Truly inspects; does not unload | `A200` + `A037` + `A195` + `A018` + `A016` |
| `E124.3` | instant | Trade clerk writes the handover ledger | trade_ledger.content records verified salt 40 and cloth 25, not yet unloaded | `CA208`: `E124.2` + `E125.2` | Removes the original contradiction of storing before signing | `A067` + `A199` + `A195` + `A020` + `A016` |
| `E126.1` | instant | Trade clerk actually signs acceptance | sign_book.signed=true | `CA209`: `E124.3` | Sign only after verification is complete | `A167` + `A181` + `A195` + `A020` + `A016` |
| `E126.2` | instant | Trade clerk records the signature note | sign_book.content records salt 40 and cloth 25 acceptance signed | `CA210`: `E126.1` | Signature and entry are separate | `A067` + `A181` + `A195` + `A020` + `A016` |
| `E127.1` | instant | Trade clerk fills the receipt | receipt.content records this batch accepted and signed | `CA211`: `E126.2` | The receipt is filled by the local trade clerk | `A172` + `A186` + `A195` + `A020` + `A016` |
| `E127.2` | instant | Trade clerk hands the receipt to the scribe for custody | receipt holder=scribe | `CA212`: `E127.1` | The scribe is still in the same trade yard to receive it | `A110` + `A186` + `A195` + `A046` + `A020` + `A016` |
| `E128.1` | instant | Scribe carries the ledger to the guild hall | scribe holder=guild_hall | `CA213`: `E127.2` | Actually goes to the settlement office after receiving it | `A013` + `A046` + `A016` |
| `E129.1` | instant | Advance crew carries the work marker to the guild hall | marker_crew holder=guild_hall | `CA214`: `E126.2` | Actually arrives at the handover office | `A013` + `A048` + `A054` + `A069` + `A070` |
| `E130.1` | instant | Scribe records the three-tank settlement snapshot | settle_book.content records Jia 20, Yi 16, Bing 20 and 4 drawn from Yi | `CA215`: `E128.1` + `E057.2` + `E095.3` | A snapshot of current real volumes; no stock is changed | `A168` + `A182` + `A091` + `A046` + `A020` + `A016` |
| `E131.1` | instant | Guild clerk opens the marker handover book | handover_book.content records the five posts and work markers to be handed over | `CA216`: `E129.1` + `E126.2` | Begins writing at the same moment as the water-account settlement | `A169` + `A183` + `A196` + `A020` + `A016` |
| `E131.2` | instant | Guild takes over the Tank Jia post | marker_post.owner=guild, holder unchanged | `CA217`: `E131.1` | A custody change is not moving the post | `A188` + `A025` + `A196` + `A070` + `A016` |
| `E132.1` | instant | Guild takes over the first-segment marker | first_marker.owner=guild, holder unchanged | `CA218`: `E131.1` | A single post's ownership is written independently | `A188` + `A026` + `A196` + `A070` + `A016` |
| `E133.1` | instant | Guild takes over the night marker | lane_mark.owner=guild, holder unchanged | `CA219`: `E131.1` | A single post's ownership is written independently | `A188` + `A089` + `A196` + `A070` + `A016` |
| `E134.1` | instant | Guild takes over marker Yi | marker_yi.owner=guild, holder unchanged | `CA220`: `E131.1` | A single post's ownership is written independently | `A188` + `A105` + `A196` + `A070` + `A016` |
| `E135.1` | instant | Guild takes over marker Bing | marker_bing.owner=guild, holder unchanged | `CA221`: `E131.1` | A single post's ownership is written independently | `A188` + `A152` + `A196` + `A070` + `A016` |
| `E131.3` | instant | Advance crew hands the work marker to the guild clerk | marker_permit holder=guild_clerk | `CA222`: `E131.1` | The portable marker is physically handed over; both are in the same cell | `A110` + `A054` + `A048` + `A196` + `A070` + `A069` + `A016` |
| `E131.4` | instant | Guild clerk records the handover as complete | handover_book.content appends the five posts taken over and the work markers physically received | `CA223`: `E131.2` + `E132.1` + `E133.1` + `E134.1` + `E135.1` + `E131.3` | Does not fake the physical handover with a line of text | `A169` + `A183` + `A196` + `A020` + `A016` |
| `E136.1` | instant | Main team starts transferring to the storehouse | convoy.phase=marching | `CA224`: `E126.2` + `E127.2` + `E128.1` + `E129.1` | Drive to the storehouse only after the scribe and advance crew have left | `A065` + `A040` + `A039` |
| `E137.1` | instant | Main team brings the salt, cloth and gear to the storehouse | convoy holder=stash_row | `CA225`: `E136.1` | Moves edge by edge to the storehouse after starting | `A013` + `A040` + `A075` + `A039` + `A017` |
| `E138.1` | instant | Main team stops at the storehouse | convoy.phase=camped | `CA226`: `E137.1` | Unload only after arriving at the storehouse | `A066` + `A040` + `A039` |
| `E139.1` | instant | Quartermaster unloads the salt into the storehouse | salt_load holder=storehouse | `CA227`: `E138.1` + `E126.1` | After signing and stopping in the same cell as the actual storehouse | `A201` + `A027` + `A180` + `A044` + `A018` + `A073` + `A016` |
| `E140.1` | instant | Quartermaster unloads the cloth into the storehouse | cloth_load holder=storehouse | `CA228`: `E138.1` + `E126.1` | Unloads the other cargo independently | `A201` + `A037` + `A180` + `A044` + `A018` + `A073` + `A016` |
| `E141.1` | instant | Quartermaster unloads the carried gear into the storehouse | riding_gear holder=stash_row | `CA229`: `E139.1` + `E140.1` | Stow the carrying gear only after the cargo is unloaded | `A173` + `A075` + `A044` + `A017` + `A016` |
| `E142.1` | instant | Tax clerk registers the water-tax payable item | tax_book.content records this journey's water-tax account item | `CA230`: `E126.2` | The tax clerk is initially at the tax desk; this item does not equal cash actually paid | `A171` + `A185` + `A197` + `A020` + `A016` |
| `E143.1` | instant | Scribe assesses the wage payable | wage_book.phase=calculated | `CA231`: `E130.1` | Calculate wages after the water account is settled | `A114` + `A184` + `A046` + `A020` + `A016` |
| `E143.2` | instant | Scribe records the wage-payable note | wage_book.content records the payable settlement without claiming payment | `CA232`: `E143.1` | Assessment and record are separate | `A170` + `A184` + `A046` + `A020` + `A016` |
| `E144.1` | instant | Scribe carries the log to the archive position | scribe holder=archive_box | `CA233`: `E131.4` + `E143.2` + `E141.1` + `E142.1` + `E127.2` | Actually goes to the archive position after all closing matters are done | `A013` + `A046` + `A021` + `A016` + `A020` |
| `E145.1` | instant | Scribe actually places the log into the document case | journey_log holder=journey_case | `CA234`: `E144.1` | The document and the container are truly in the same cell | `A202` + `A021` + `A187` + `A046` + `A020` + `A016` |
| `E145.2` | instant | Archivist registers the log as archived | journey_log.archived=true | `CA235`: `E145.1` | Mark only after the object is put into the case | `A156` + `A021` + `A198` + `A020` + `A016` |
| `E145.3` | instant | Archivist closes the journey archive | journey_case.phase=closed | `CA236`: `E145.2` | The real case-closed state | `A174` + `A187` + `A198` + `A020` + `A016` |

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A163` | logic | Search actually starts phase=searching | `E114.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A164` | logic | Rescue record after actually finding the person | `E116.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A165` | logic | The person starts treatment health=treating | `E118.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A166` | logic | A single cargo inspection starts status=checking | `E124.1`, `E125.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A167` | logic | Actually sign signed=true | `E126.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A168` | logic | Three-tank real-volume snapshot record | `E130.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A169` | logic | Record of the marker handover opening/completion | `E131.1`, `E131.4` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A170` | logic | Register the assessed wage payable | `E143.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A171` | logic | Register the water-tax payable item | `E142.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A172` | logic | Fill the accepted receipt content | `E127.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A173` | logic | Unload the carried gear into the storehouse in the same cell, holder | `E141.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A174` | logic | Journey archive actually closed phase=closed | `E145.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A175` | item | Search squad initially at the canyon mouth | `E113.1`, `E114.1`, `E114.2`, `E114.3`, `E115.1`, `E116.1`, `E117.1`, `E117.2` | Round preset | Round preset | Agent constructs Item |
| `A176` | item | Search team's carried rescue book | `E116.1` | Round preset | Round preset | Agent constructs Item |
| `A177` | item | The med_camp tent entity | `E118.3` | Round preset | Round preset | Agent constructs Item |
| `A178` | item | Oasis gate landmark | `E123.2` | Round preset | Round preset | Agent constructs Item |
| `A179` | item | Trade yard landmark | `E123.3` | Round preset | Round preset | Agent constructs Item |
| `A180` | item | stash_row actual storehouse container | `E139.1`, `E140.1` | Round preset | Round preset | Agent constructs Item |
| `A181` | item | Trade clerk's carried signature book, initially unsigned | `E126.1`, `E126.2` | Round preset | Round preset | Agent constructs Item |
| `A182` | item | Scribe's carried water-account settlement book | `E130.1` | Round preset | Round preset | Agent constructs Item |
| `A183` | item | Guild clerk's carried handover book | `E131.1`, `E131.4` | Round preset | Round preset | Agent constructs Item |
| `A184` | item | Scribe's carried wage book | `E143.1`, `E143.2` | Round preset | Round preset | Agent constructs Item |
| `A185` | item | Tax clerk's carried tax book | `E142.1` | Round preset | Round preset | Agent constructs Item |
| `A186` | item | Trade clerk holds the receipt to be filled | `E127.1`, `E127.2` | Round preset | Round preset | Agent constructs Item |
| `A187` | item | The actual document case at the archive position | `E145.1`, `E145.3` | Round preset | Round preset | Agent constructs Item |
| `A188` | logic | A single post's custody in place owner=guild | `E131.2`, `E132.1`, `E133.1`, `E134.1`, `E135.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A189` | logic | Search team confirms found phase=found | `E114.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A190` | logic | The same camel driver found phase=found | `E115.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A191` | logic | Support and carry the weak camel driver in the same cell to search_team, writing only holder | `E117.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A192` | logic | Camel driver actually recovers health=walking | `E118.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A193` | logic | Medical-tent record note of completed treatment | `E118.3` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A194` | item | Doctor initially at the med tent | `E118.1`, `E118.2`, `E118.3` | Round preset | Round preset | Agent constructs Item |
| `A195` | item | Trade clerk initially at the trade yard | `E124.1`, `E124.2`, `E125.1`, `E125.2`, `E124.3`, `E126.1`, `E126.2`, `E127.1`, `E127.2` | Round preset | Round preset | Agent constructs Item |
| `A196` | item | Guild clerk initially at the guild hall | `E131.1`, `E131.2`, `E132.1`, `E133.1`, `E134.1`, `E135.1`, `E131.3`, `E131.4` | Round preset | Round preset | Agent constructs Item |
| `A197` | item | Tax clerk initially at the tax desk | `E142.1` | Round preset | Round preset | Agent constructs Item |
| `A198` | item | Archivist initially at the archive position | `E145.2`, `E145.3` | Round preset | Round preset | Agent constructs Item |
| `A199` | item | Trade clerk's carried handover ledger | `E124.3` | Round preset | Round preset | Agent constructs Item |
| `A200` | logic | A single cargo verified status=verified, still on the camels | `E124.2`, `E125.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A201` | logic | After signing, a single cargo is unloaded into the real storehouse in the same cell, writing only holder | `E139.1`, `E140.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A202` | logic | A single log is actually placed into the local document case, writing only holder | `E145.1` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P001` | forbidden_state | Water tanks, reserve water or water skins already exist | Tank volume outside 0..capacity 20, skin volume outside 0..4; the two ends of a fill/draw are not conserved; changing only checked_stock or claiming real refill in words; burying a tank or raising a marker creates water from nothing | round_start → round_end |
| `P002` | forbidden_state | The ration book has already first set half a skin per person per day | Content is changed to another quota, erased, re-set, or rewritten under the name of a recheck; the initial blank before it is set does not count as alteration | round_start → round_end |
| `P003` | forbidden_event | For every move/pickup/handover/join/detach operation, check the effective position before the operation via the holder chain | A convoy, subteam, person, work crew or camel train crosses a non-open adjacent edge / enters a non-enterable cell; an item or person joins a holder remotely; goods are unloaded remotely. Legal movement along with a superior that changes the effective position, same-cell pickup/handover, same-cell detach or join, and legal initial placement are exempt. Moving a ledger does not constitute convoy movement | round_start → round_end |
| `P004` | forbidden_event | For every on-site business operation, check the operator's and target's actual effective position | Loading at the assembly ground / first-round camel or sled inspection elsewhere; the ration clerk setting the ration or reading rules outside the ration shed; the scribe opening a book outside the log tent; a work crew burying, filling or raising a marker away from the matching tank site; performing such operations away from the designated survey/lookout/star/trace sites; not being in the same cell as the object to be secured/rescued/counted; treating outside Med Camp, handover or signing outside the trade yard, unloading outside the storehouse, handover outside the guild hall, recording tax outside the tax desk, archiving outside the archive position. Books carried by a person may record known completed results on the spot without returning to the original tent, and pure calculations do not require going to a distant stock; the source and destination of a physical handover must be in the same cell | round_start → round_end |
| `P005` | forbidden_state | Salt, cloth and water loads and the assembled teams exist | The physical quantities salt 40, cloth 25, water 10 are changed by no event, or their identity is copied or disappears; cargo and water loads detach from their real owner without a split event; record text substitutes for the goods holder or a person's actual health stage | round_start → round_end |
| `P006` | forbidden_event | After the water rule is read out, monitor only the detach-movement of people/subteams on the sand roads outside the camp, in dune_belt and dry_canyon; the camp interior and oasis streets are not the desert solo-travel restricted zone. Check when the route has no set marker and it is not an emergency sheltering; look at first_marker for the outer edge, lane_mark for the main dune road, and the matching post for a tank branch | Unauthorized solo travel; the advance crew holding marker_permit and the burial crew holding dig_permit are exempt. After the muster, only the cargo team traveling between the canyon mouth and the buried cargo row, and the ration clerk traveling between the canyon mouth and the culvert, are allowed to work; the search team is exempt only when following the recorded trace on the Med Camp rescue route with the hired guide actually accompanying it. lost_driver's one forced scattering during the active storm, same-cell rejoining, and moving with the whole convoy do not count as voluntary solo travel; tasks may not be used as an excuse to visit unrelated places | round_start → round_end |
| `P007` | forbidden_event | ban_flag.phase=lowered, checking the state before each operation | Ordinary movement of convoy, cargo_team, water_team, camel_train, water_train and movement carried along by their holders; direct sheltering along the road is exempt. Independent marker-holding advance/burial work is not subject to the main team's noon-rest order; do not hide the team's real displacement by editing the march ledger | round_start → round_end |
| `P008` | forbidden_event | warning_board.phase=active, checking the state before each operation | Ordinary movement of convoy, cargo_team, water_team and their original people, camel trains and work crews; only the two teams' direct sheltering along the designated canyon road into rock_niche/culvert_hole, same-cell splitting, necessary reinforcement movement, and lost_driver's one storm-caused scattering along the canyon road are exempt. Ordinary exit is not allowed before clear; the storm window is determined by the actual board phase, not the shelter-book text | round_start → round_end |
| `P009` | forbidden_event | Before any water-survey, rescue, culvert water-count/reinforcement, load-adjustment or person-search operation | Working before the muster is done; drawing water before the vein is actually found; loading goods before the buried cargo is dug out; adjusting the water loads before actually returning to the canyon mouth with both camel trains in the same cell; writing the starting-footprint inspection as if the person had already been found | round_start → round_end |
| `P010` | forbidden_event | sign_book.signed is not yet true; check the state before each operation | The actual holder of salt_load or cloth_load moves from the camels into the storehouse/stack room or another unloading container; updating verification status or the handover ledger is not unloading, so verify-then-sign is allowed; after signing you must still go to stash_row to unload in the same cell | round_start → round_end |
| `P011` | forbidden_event | Before every rescue, medical, delivery or archiving operation | Marking the person found without being in the same cell as lost_driver; letting the person walk alone while health is weak/treating, with carrying along with the search squad exempt; treating before reaching med_camp; signing before both goods are verified; marking the log archived before it is physically placed in the case, or closing the journey before all closing matters are done | round_start → round_end |

## Event Timing Diagram

```mermaid
flowchart LR
  N_E057_2["E057.2<br/>Existing event"]
  N_E079_3["E079.3<br/>Existing event"]
  N_E080_1["E080.1<br/>Existing event"]
  N_E095_3["E095.3<br/>Existing event"]
  N_E098_2["E098.2<br/>Existing event"]
  N_E107_3["E107.3<br/>Existing event"]
  N_E109_2["E109.2<br/>Existing event"]
  N_E110_2["E110.2<br/>Existing event"]
  N_E111_1["E111.1<br/>Existing event"]
  N_E112_1["E112.1<br/>Existing event"]
  N_E113_1["E113.1<br/>Guide joins the search team at the canyon mouth"]
  N_E114_1["E114.1<br/>Search team starts following the markers to find the person"]
  N_E114_2["E114.2<br/>Search team follows the trace to the depths"]
  N_E114_3["E114.3<br/>Search team completes the search and confirms the identity"]
  N_E115_1["E115.1<br/>The same camel driver goes from lost to found"]
  N_E116_1["E116.1<br/>Squad registers the rescue"]
  N_E117_1["E117.1<br/>Squad supports and carries the camel driver"]
  N_E117_2["E117.2<br/>Search team brings the camel driver and guide to Med Camp"]
  N_E118_1["E118.1<br/>Doctor starts treating the camel driver"]
  N_E118_2["E118.2<br/>Camel driver recovers to walking"]
  N_E118_3["E118.3<br/>Doctor registers the medical result"]
  N_E119_1["E119.1<br/>Main team starts going to Med Camp to fetch the person"]
  N_E120_1["E120.1<br/>Main team reaches Med Camp to fetch the person"]
  N_E120_2["E120.2<br/>Camel driver returns to the cargo team in the same cell"]
  N_E121_1["E121.1<br/>Main team stops at Med Camp to fetch the person"]
  N_E122_1["E122.1<br/>Guide returns to the main team in the same cell"]
  N_E123_1["E123.1<br/>Main team starts the final journey"]
  N_E123_2["E123.2<br/>Main convoy follows the end-segment markers to Oasis Gate"]
  N_E123_3["E123.3<br/>Main convoy enters the Trade Yard"]
  N_E123_4["E123.4<br/>Main convoy stops at the Trade Yard"]
  N_E123_5["E123.5<br/>Scribe records the arrival"]
  N_E124_1["E124.1<br/>Trade clerk starts inspecting the salt"]
  N_E124_2["E124.2<br/>Trade clerk finishes inspecting the salt"]
  N_E124_3["E124.3<br/>Trade clerk writes the handover ledger"]
  N_E125_1["E125.1<br/>Trade clerk starts inspecting the cloth"]
  N_E125_2["E125.2<br/>Trade clerk finishes inspecting the cloth"]
  N_E126_1["E126.1<br/>Trade clerk actually signs acceptance"]
  N_E126_2["E126.2<br/>Trade clerk records the signature note"]
  N_E127_1["E127.1<br/>Trade clerk fills the receipt"]
  N_E127_2["E127.2<br/>Trade clerk hands the receipt to the scribe for custody"]
  N_E128_1["E128.1<br/>Scribe carries the ledger to the guild hall"]
  N_E129_1["E129.1<br/>Advance crew carries the work marker to the guild hall"]
  N_E130_1["E130.1<br/>Scribe records the three-tank settlement snapshot"]
  N_E131_1["E131.1<br/>Guild clerk opens the marker handover book"]
  N_E131_2["E131.2<br/>Guild takes over the Tank Jia post"]
  N_E131_3["E131.3<br/>Advance crew hands the work marker to the guild clerk"]
  N_E131_4["E131.4<br/>Guild clerk records the handover as complete"]
  N_E132_1["E132.1<br/>Guild takes over the first-segment marker"]
  N_E133_1["E133.1<br/>Guild takes over the night marker"]
  N_E134_1["E134.1<br/>Guild takes over marker Yi"]
  N_E135_1["E135.1<br/>Guild takes over marker Bing"]
  N_E136_1["E136.1<br/>Main team starts transferring to the storehouse"]
  N_E137_1["E137.1<br/>Main team brings the salt, cloth and gear to the storehouse"]
  N_E138_1["E138.1<br/>Main team stops at the storehouse"]
  N_E139_1["E139.1<br/>Quartermaster unloads the salt into the storehouse"]
  N_E140_1["E140.1<br/>Quartermaster unloads the cloth into the storehouse"]
  N_E141_1["E141.1<br/>Quartermaster unloads the carried gear into the storehouse"]
  N_E142_1["E142.1<br/>Tax clerk registers the water-tax payable item"]
  N_E143_1["E143.1<br/>Scribe assesses the wage payable"]
  N_E143_2["E143.2<br/>Scribe records the wage-payable note"]
  N_E144_1["E144.1<br/>Scribe carries the log to the archive position"]
  N_E145_1["E145.1<br/>Scribe actually places the log into the document case"]
  N_E145_2["E145.2<br/>Archivist registers the log as archived"]
  N_E145_3["E145.3<br/>Archivist closes the journey archive"]
  N_E057_2 --> N_E130_1
  N_E079_3 --> N_E114_3
  N_E079_3 --> N_E115_1
  N_E080_1 --> N_E114_3
  N_E080_1 --> N_E115_1
  N_E095_3 --> N_E119_1
  N_E095_3 --> N_E130_1
  N_E098_2 --> N_E113_1
  N_E107_3 --> N_E119_1
  N_E109_2 --> N_E119_1
  N_E110_2 --> N_E119_1
  N_E111_1 --> N_E113_1
  N_E111_1 --> N_E119_1
  N_E112_1 --> N_E119_1
  N_E113_1 --> N_E114_1
  N_E114_1 --> N_E114_2
  N_E114_2 --> N_E114_3
  N_E114_2 --> N_E115_1
  N_E114_3 --> N_E116_1
  N_E115_1 --> N_E116_1
  N_E116_1 --> N_E117_1
  N_E117_1 --> N_E117_2
  N_E117_2 --> N_E118_1
  N_E118_1 --> N_E118_2
  N_E118_2 --> N_E118_3
  N_E118_3 --> N_E119_1
  N_E119_1 --> N_E120_1
  N_E120_1 --> N_E120_2
  N_E120_1 --> N_E121_1
  N_E120_1 --> N_E122_1
  N_E120_2 --> N_E123_1
  N_E121_1 --> N_E120_2
  N_E122_1 --> N_E123_1
  N_E123_1 --> N_E123_2
  N_E123_2 --> N_E123_3
  N_E123_3 --> N_E123_4
  N_E123_4 --> N_E123_5
  N_E123_5 --> N_E124_1
  N_E123_5 --> N_E125_1
  N_E124_1 --> N_E124_2
  N_E124_2 --> N_E124_3
  N_E124_3 --> N_E126_1
  N_E125_1 --> N_E125_2
  N_E125_2 --> N_E124_3
  N_E126_1 --> N_E126_2
  N_E126_1 --> N_E139_1
  N_E126_1 --> N_E140_1
  N_E126_2 --> N_E127_1
  N_E126_2 --> N_E129_1
  N_E126_2 --> N_E131_1
  N_E126_2 --> N_E136_1
  N_E126_2 --> N_E142_1
  N_E127_1 --> N_E127_2
  N_E127_2 --> N_E128_1
  N_E127_2 --> N_E136_1
  N_E127_2 --> N_E144_1
  N_E128_1 --> N_E130_1
  N_E128_1 --> N_E136_1
  N_E129_1 --> N_E131_1
  N_E129_1 --> N_E136_1
  N_E130_1 --> N_E143_1
  N_E131_1 --> N_E131_2
  N_E131_1 --> N_E131_3
  N_E131_1 --> N_E132_1
  N_E131_1 --> N_E133_1
  N_E131_1 --> N_E134_1
  N_E131_1 --> N_E135_1
  N_E131_2 --> N_E131_3
  N_E131_2 --> N_E131_4
  N_E131_3 --> N_E131_4
  N_E131_4 --> N_E144_1
  N_E132_1 --> N_E131_4
  N_E133_1 --> N_E131_4
  N_E134_1 --> N_E131_4
  N_E135_1 --> N_E131_4
  N_E136_1 --> N_E137_1
  N_E137_1 --> N_E138_1
  N_E138_1 --> N_E139_1
  N_E138_1 --> N_E140_1
  N_E139_1 --> N_E141_1
  N_E140_1 --> N_E141_1
  N_E141_1 --> N_E144_1
  N_E142_1 --> N_E144_1
  N_E143_1 --> N_E143_2
  N_E143_2 --> N_E144_1
  N_E144_1 --> N_E145_1
  N_E145_1 --> N_E145_2
  N_E145_2 --> N_E145_3
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC014` | starts_together | `E130.1` | `E130.1` | `E131.1` | `E131.1` |
| `CC015` | starts_together | `E114.3` | `E114.3` | `E115.1` | `E115.1` |

## Assets and Presentation Breakdown

| Owning A | Asset role key | Actual Type/Item to recognize | `asset_path` |
| --- | --- | --- | --- |
| `A175` | search_team | Search Team | Assets/objects/Li/traveler.json |
| `A176` | rescue_book | Rescue Book | Assets/objects/Li/document.json |
| `A177` | med_tent | Medical Tent | Assets/objects/Li/tent.json |
| `A178` | oasis_gate_mark | Oasis Gate Mark | Assets/objects/Li/marker.json |
| `A179` | trade_yard_mark | Trade Yard Mark | Assets/objects/Li/marker.json |
| `A180` | storehouse | Storehouse | Assets/objects/Li/marker.json |
| `A181` | sign_book | Sign Book | Assets/objects/Li/document.json |
| `A182` | settle_book | Settlement Book | Assets/objects/Li/document.json |
| `A183` | handover_book | Handover Book | Assets/objects/Li/document.json |
| `A184` | wage_book | Wage Book | Assets/objects/Li/document.json |
| `A185` | tax_book | Tax Book | Assets/objects/Li/document.json |
| `A186` | receipt | Receipt | Assets/objects/Li/document.json |
| `A075` | riding_gear | Riding Gear | Assets/objects/Li/marker.json |
| `A187` | journey_case | Document Case | Assets/objects/Li/document.json |
| `A194` | doctor | Doctor | Assets/objects/Li/medic.json |
| `A195` | trade_clerk | Trade Clerk | Assets/objects/Li/artisan.json |
| `A196` | guild_clerk | Guild Clerk | Assets/objects/Li/artisan.json |
| `A197` | tax_clerk | Tax Clerk | Assets/objects/Li/artisan.json |
| `A198` | archivist | Archivist | Assets/objects/Li/investigator.json |
| `A199` | trade_ledger | Trade Ledger | Assets/objects/Li/document.json |
