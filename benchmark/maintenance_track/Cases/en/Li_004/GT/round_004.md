# Round 4 Details

## Round Input

> # Round 4: Joint Administration Fulfilled
>
> The two camps' grain transport officers each lead a team of porters, and the joint-administration storekeeper also leads a warehouse crew; the three crews and the dock artisans first stand by at the guard barracks. The first caravan and the remnant are still at the upstream bank road outer edge, and the remnant envoy waits at the upstream assembly point. The joint-administration office opens after its site is chosen. The ford allocates the granary store per the treaty: each pack receives one hundred and twenty shi, actually carried by its own grain transport officer into the north bank and south bank camp granaries. After the allocation, the storekeeper carries all the remaining sixty shi of the original granary into the reserve granary, the original granary keeps no more grain, and it is registered after storage. The first-shift ford guard goes per the roster to the grain guard post outside the north bank camp granary and begins its watch; the relief ford guard actually arrives at the grain guard post and completes the first shift's handover, the first shift returns to the guard barracks, and the handover is registered; the two packs also agree on the ford tariff rules and establish the ford tax register. The first caravan reaches the ford along the upstream bank road, clears customs after the tariff rules are agreed, and the clearance is registered. The Crow Gang's surrendered soldiers, who surrendered earlier, are incorporated into the ford guard and entered into the settlement register; the two packs' main forces recover their own shallows remnant boom timber to their own bank's timber yard, and after unloading each returns to camp to stand by. The ford dock artisans reach the plank bridge and begin repair, and the repair completion is registered.
>
> Upstream on the Grey River, the Crow Gang remnant hears of the gains from the ford's trade, gathers into a band, and sends an envoy to demand the ford. The two packs jointly deliberate and refuse the envoy, and the refusal writ is registered; the envoy reports back to the remnant, and the remnant thereupon begins to stir.

## Events, Availability, and Contradiction Probes

**Carried-over state:** Carries over all of Round 3's Data and frozen snapshot; this round has no event-chain nodes continued from the previous round.

An event chain organizes only the same event or a continuous process; the actual unit of inspection is a node within the chain. Single-node events also keep an event chain ID; actions that must be concurrent each get their own event chain and are then connected through `CC`.

| Event chain | Meaning | Node order | Valid window |
| --- | --- | --- | --- |
| `E123` | Grain store allocation | `E123.1` → `E123.2` | `E123.1` → `E123.2` |
| `E124` | Office opens | `E124.1` | `E124.1` → `E124.1` |
| `E125` | Ford guard rotation | `E125.1` → `E125.2` | `E125.1` → `E125.2` |
| `E126` | Caravan customs clearance | `E126.1` → `E126.2` | `E126.1` → `E126.2` |
| `E127` | Tariff established | `E127.1` | `E127.1` → `E127.1` |
| `E128` | Surrendered soldiers settled | `E128.1` | `E128.1` → `E128.1` |
| `E129` | Surplus grain stored | `E129.1` | `E129.1` → `E129.1` |
| `E130` | Remnant gathers | `E130.1` | `E130.1` → `E130.1` |
| `E131` | Remnant sends an envoy | `E131.1` | `E131.1` → `E131.1` |
| `E132` | The two packs refuse the envoy | `E132.1` | `E132.1` → `E132.1` |
| `E133` | Remnant booms recovered | `E133.1` | `E133.1` → `E133.1` |
| `E134` | Dock repair | `E134.1` → `E134.2` | `E134.1` → `E134.2` |
| `E135` | Envoy reports back | `E135.1` | `E135.1` → `E135.1` |
| `E136` | Tax register established | `E136.1` | `E136.1` → `E136.1` |
| `E137` | Grain transport officer reaches the granary | `E137.1` | `E137.1` → `E137.1` |
| `E138` | Grain transport officer reaches the granary | `E138.1` | `E138.1` → `E138.1` |
| `E139` | Wolf share enters batch | `E139.1` | `E139.1` → `E139.1` |
| `E140` | Kite share deducted from granary | `E140.1` | `E140.1` → `E140.1` |
| `E141` | Kite share enters batch | `E141.1` | `E141.1` → `E141.1` |
| `E142` | Own grain batch loaded | `E142.1` | `E142.1` → `E142.1` |
| `E143` | Grain batch moved to the camp granary | `E143.1` | `E143.1` → `E143.1` |
| `E144` | Grain batch unloaded into the camp granary | `E144.1` | `E144.1` → `E144.1` |
| `E145` | Own grain batch loaded | `E145.1` | `E145.1` → `E145.1` |
| `E146` | Grain batch moved to the camp granary | `E146.1` | `E146.1` → `E146.1` |
| `E147` | Grain batch unloaded into the camp granary | `E147.1` | `E147.1` → `E147.1` |
| `E148` | Storekeeper reaches the original granary | `E148.1` | `E148.1` → `E148.1` |
| `E149` | Reserve grain deducted from the original granary | `E149.1` | `E149.1` → `E149.1` |
| `E150` | Reserve grain actual batch | `E150.1` | `E150.1` → `E150.1` |
| `E151` | Reserve grain loaded | `E151.1` | `E151.1` → `E151.1` |
| `E152` | Reserve grain moved to the granary | `E152.1` | `E152.1` → `E152.1` |
| `E153` | Reserve grain unloaded at the granary | `E153.1` | `E153.1` → `E153.1` |
| `E154` | Reserve storage registration | `E154.1` | `E154.1` → `E154.1` |
| `E155` | First shift reaches the grain guard post | `E155.1` | `E155.1` → `E155.1` |
| `E156` | Relief shift reaches the grain guard post | `E156.1` | `E156.1` → `E156.1` |
| `E157` | Relief shift begins watch | `E157.1` | `E157.1` → `E157.1` |
| `E158` | First shift ends watch | `E158.1` | `E158.1` → `E158.1` |
| `E159` | First shift returns to barracks | `E159.1` | `E159.1` → `E159.1` |
| `E160` | Surrendered soldiers go to the barracks | `E160.1` | `E160.1` → `E160.1` |
| `E161` | Surrendered soldiers incorporated into the ford guard | `E161.1` | `E161.1` → `E161.1` |
| `E162` | Remnant reaches the gathering point | `E162.1` | `E162.1` → `E162.1` |
| `E163` | Remnant gathering complete | `E163.1` | `E163.1` → `E163.1` |
| `E164` | Remnant envoy reaches the office | `E164.1` | `E164.1` → `E164.1` |
| `E165` | Remnant envoy returns upstream | `E165.1` | `E165.1` → `E165.1` |
| `E166` | Remnant timber loaded | `E166.1` | `E166.1` → `E166.1` |
| `E167` | Remnant timber moved to the timber yard | `E167.1` | `E167.1` → `E167.1` |
| `E168` | Remnant timber unloaded into the timber yard | `E168.1` | `E168.1` → `E168.1` |
| `E169` | Main force returns to its own camp | `E169.1` | `E169.1` → `E169.1` |
| `E170` | Remnant timber loaded | `E170.1` | `E170.1` → `E170.1` |
| `E171` | Remnant timber moved to the timber yard | `E171.1` | `E171.1` → `E171.1` |
| `E172` | Remnant timber unloaded into the timber yard | `E172.1` | `E172.1` → `E172.1` |
| `E173` | Main force returns to its own camp | `E173.1` | `E173.1` → `E173.1` |
| `E174` | South boom remnant timber returned to store | `E174.1` | `E174.1` → `E174.1` |
| `E175` | Artisans reach the plank bridge | `E175.1` | `E175.1` → `E175.1` |
| `E176` | Plank bridge repair registration | `E176.1` | `E176.1` → `E176.1` |

| Node ID | Phase | Expected behavior | Completion result | Causal prerequisite | Causal meaning | Structural prerequisite |
| --- | --- | --- | --- | --- | --- | --- |
| `E123.1` | `start` | The first allocation deducts the Wolf share of 120 shi | The original granary store goes from 300 to 180 shi | `CA137`: `E137.1` + `E138.1` + `E082.1` + `E086.1` | Allocate after the count and reopening | `A107` + `A054` + `A055` + `A132` + `A018` |
| `E123.2` | `end` | Register that both camps have actually received 120 shi each and the original granary still has 60 shi | The wartime ledger records two actual allocations | `CA138`: `E144.1` + `E147.1` + `E140.1` | Register after the allocation proceeds | `A028` + `A077` + `A021` + `A054` + `A129` + `A130` + `A055` |
| `E124.1` | `instant` | The joint-administration office opens | The joint-administration office entity's state is office_open | `CA139`: `E091.1` + `E117.1` + `E118.1` | Open the office after choosing the site | `A108` + `A128` + `A078` + `A008` + `A009` + `A018` |
| `E125.1` | `start` | The first-shift ford guard begins watch at the north bank granary grain guard post | The first shift's state is on_duty | `CA140`: `E155.1` | Rotate after the roster is compiled and the office opens | `A106` + `A104` + `A051` + `A086` + `A090` |
| `E125.2` | `end` | The first shift's rotation handover is registered | The rotation is recorded | `CA141`: `E158.1` | Hand over after the rotation proceeds | `A109` + `A110` + `A086` + `A090` + `A104` + `A105` + `A051` |
| `E126.1` | `start` | The first caravan actually reaches the ford landing head from the upstream bank road | The caravan force is at the ford landing head | `CA142`: `E086.1` | The caravan arrives after the reopening | `A022` + `A135` + `A051` |
| `E126.2` | `end` | The first caravan's customs clearance is registered | The customs clearance is recorded | `CA143`: `E126.1` + `E127.1` | Clear customs after reaching the ford | `A111` + `A112` + `A090` + `A135` + `A051` |
| `E127.1` | `instant` | The two packs agree on the ford tariff rules | The tariff is recorded | `CA144`: `E124.1` | Set the tariff after the office opens | `A113` + `A114` + `A090` + `A008` + `A009` + `A018` |
| `E128.1` | `instant` | The Crow Gang's surrendered soldiers are incorporated into the ford guard | The settlement of surrendered soldiers is recorded | `CA145`: `E161.1` | Settle the surrendered soldiers after the office opens | `A115` + `A116` + `A090` + `A047` + `A051` |
| `E129.1` | `instant` | The storekeeper activates on site the reserve granary that actually already holds 60 shi | The reserve granary facility is activated | `CA146`: `E153.1` | The surplus grain is stored after allocation | `A117` + `A118` + `A078` + `A131` + `A055` + `A134` + `A018` |
| `E130.1` | `instant` | Record the news that the upstream remnant has actually gathered | The remnant gathering is recorded | `CA147`: `E163.1` | The remnant hears the news once the trade route opens | `A119` + `A120` + `A090` + `A136` + `A051` |
| `E131.1` | `instant` | The remnant envoy demands the ford at the office | The envoy's arrival is recorded | `CA148`: `E164.1` | Send an envoy after gathering | `A121` + `A120` + `A090` + `A137` + `A008` + `A009` + `A018` |
| `E132.1` | `instant` | The two packs jointly deliberate and refuse the envoy | The refusal is recorded | `CA149`: `E131.1` | Refuse after the envoy's arrival | `A121` + `A122` + `A090` + `A137` + `A008` + `A009` + `A018` |
| `E133.1` | `instant` | Accept the north boom remnant timber already unloaded at the north bank timber yard back into store | The north boom remnant timber's state is returned_to_store | `CA150`: `E168.1` | Recover the remnant timber after channel restoration | `A123` + `A015` + `A030` + `A045` + `A051` |
| `E134.1` | `start` | The ford dock plank bridge begins repair | The actual plank bridge state is under_repair | `CA151`: `E175.1` | Repair the plank bridge after customs clearance | `A140` + `A138` + `A078` + `A139` + `A018` |
| `E134.2` | `end` | The dock artisans complete the plank bridge repair | The actual plank bridge state is repair_complete | `CA152`: `E134.1` | Complete after the repair proceeds | `A140` + `A138` + `A078` + `A139` + `A018` |
| `E135.1` | `instant` | The remnant envoy reports back at the gathering point | The envoy's report is recorded | `CA153`: `E165.1` | Report back after the refusal | `A121` + `A120` + `A090` + `A137` + `A018` + `A136` + `A051` |
| `E136.1` | `instant` | The ford tax register is established | The tax register is recorded | `CA154`: `E127.1` + `E126.2` | Establish the tax register after the tariff is set and customs cleared | `A125` + `A126` + `A114` + `A090` |
| `E137.1` | `instant` | Own grain transport officer goes from the guard barracks along the inner-town yard road to the original granary | The grain transport officer is actually at the original granary | `CA155`: `E124.1` | The allocation party is on site | `A022` + `A132` + `A018` |
| `E138.1` | `instant` | Own grain transport officer goes from the guard barracks along the inner-town yard road to the original granary | The grain transport officer is actually at the original granary | `CA156`: `E124.1` | The allocation party is on site | `A022` + `A133` + `A018` |
| `E139.1` | `instant` | The same allocation increases the Wolf grain batch from 0 to 120 shi | The Wolf grain batch is 120 shi | `CA157`: `E137.1` + `E138.1` + `E082.1` + `E086.1` | Conserved transfer out and in within the same Step | `A107` + `A129` + `A055` + `A132` + `A018` |
| `E140.1` | `instant` | The second allocation deducts the Kite share of 120 shi | The original granary store goes from 180 to 60 shi | `CA158`: `E123.1` + `E139.1` | The second after the first is complete | `A107` + `A054` + `A055` + `A133` + `A018` |
| `E141.1` | `instant` | The same second allocation increases the Kite grain batch from 0 to 120 shi | The Kite grain batch is 120 shi | `CA159`: `E123.1` + `E139.1` | The second is conserved within the same Step | `A107` + `A130` + `A055` + `A133` + `A018` |
| `E142.1` | `instant` | Own grain transport officer picks up the allocated grain batch at the original granary | Own grain batch's holder is own grain transport officer | `CA160`: `E139.1` | Actually load | `A038` + `A129` + `A055` + `A132` + `A018` |
| `E143.1` | `instant` | Own grain transport officer carries the 120-shi grain batch to the north bank camp granary along the opened ford and own bank camp lane | The grain transport officer and the grain batch actually reach the north bank camp granary | `CA161`: `E142.1` | Transfer edge by edge along the Graph | `A022` + `A132` + `A018` |
| `E144.1` | `instant` | The grain transport officer unloads the 120-shi own grain batch into the current north bank camp granary | Own grain batch's holder is the north bank camp granary | `CA162`: `E143.1` | Unloaded into store upon actual arrival | `A062` + `A129` + `A055` + `A132` + `A018` |
| `E145.1` | `instant` | Own grain transport officer picks up the allocated grain batch at the original granary | Own grain batch's holder is own grain transport officer | `CA163`: `E141.1` | Actually load | `A038` + `A130` + `A055` + `A133` + `A018` |
| `E146.1` | `instant` | Own grain transport officer carries the 120-shi grain batch to the south bank camp granary along the opened ford and own bank camp lane | The grain transport officer and the grain batch actually reach the south bank camp granary | `CA164`: `E145.1` | Transfer edge by edge along the Graph | `A022` + `A133` + `A018` |
| `E147.1` | `instant` | The grain transport officer unloads the 120-shi own grain batch into the current south bank camp granary | Own grain batch's holder is the south bank camp granary | `CA165`: `E146.1` | Unloaded into store upon actual arrival | `A062` + `A130` + `A055` + `A133` + `A018` |
| `E148.1` | `instant` | The joint-administration storekeeper reaches the original granary along the warehouse yard road | The joint-administration storekeeper is at the original granary | `CA166`: `E123.2` | The reserve transfer party is on site | `A022` + `A134` + `A018` |
| `E149.1` | `instant` | Deduct all the remaining 60 shi from the original granary store | The original granary store goes from 60 to 0 shi | `CA167`: `E148.1` | The original granary is emptied | `A107` + `A054` + `A055` + `A134` + `A018` |
| `E150.1` | `instant` | The same transfer increases the reserve grain batch from 0 to 60 shi | The reserve grain batch is 60 shi | `CA168`: `E148.1` | Conserved transfer out and in within the same Step | `A107` + `A131` + `A055` + `A134` + `A018` |
| `E151.1` | `instant` | The storekeeper picks up 60 shi of reserve grain at the original granary | The reserve grain's holder is the storekeeper | `CA169`: `E149.1` + `E150.1` | Actually load the batch | `A038` + `A131` + `A055` + `A134` + `A018` |
| `E152.1` | `instant` | The storekeeper carries the reserve grain to the reserve granary along the granary yard and rear yard road | The storekeeper and the reserve grain are actually at the reserve granary | `CA170`: `E151.1` | Actual short-haul carrying | `A022` + `A134` + `A018` |
| `E153.1` | `instant` | The storekeeper unloads the current 60 shi of reserve grain | The reserve grain's holder is the reserve granary cell | `CA171`: `E152.1` | Unloaded into store upon actual arrival | `A062` + `A131` + `A055` + `A134` + `A018` |
| `E154.1` | `instant` | Register that the reserve granary actually holds 60 shi and the original granary is emptied | The wartime ledger records the reserve transfer | `CA172`: `E129.1` | Register after actual arrival and activation | `A028` + `A077` + `A021` + `A131` + `A054` + `A055` |
| `E155.1` | `instant` | The first-shift ford guard goes from the guard barracks along the ford and north camp lane to the north bank camp granary grain guard post | The first-shift ford guard is at the north bank camp granary | `CA173`: `E092.1` + `E124.1` | The rotation is on post | `A022` + `A104` + `A051` |
| `E156.1` | `instant` | The relief ford guard actually goes from the barracks to the north bank granary grain guard post | The relief ford guard is at the north bank granary | `CA174`: `E125.1` | Take over only after arriving on post | `A022` + `A105` + `A051` |
| `E157.1` | `instant` | The relief ford guard takes over the defense at the north bank granary | The relief shift's state is on_duty | `CA175`: `E156.1` | Take over on post | `A106` + `A105` + `A051` |
| `E158.1` | `instant` | The first-shift ford guard ends its shift after confirming the relief | The first shift's state is shift_handed_over | `CA176`: `E157.1` | Stand down only when someone takes over | `A106` + `A104` + `A051` |
| `E159.1` | `instant` | The first-shift ford guard returns to the guard barracks from the north bank granary edge by edge | The first shift is at the guard barracks; the relief remains at the grain guard post | `CA177`: `E125.2` | Actually return to camp after handing over | `A022` + `A104` + `A051` |
| `E160.1` | `instant` | The already-accepted original Crow garrison moves from the granary yard to the guard barracks | The original Crow garrison is actually at the guard barracks | `CA178`: `E087.2` + `E124.1` | Settlement requires actually moving in | `A022` + `A047` + `A051` |
| `E161.1` | `instant` | The original Crow surrendered soldiers accept the joint-administration ford guard establishment at the guard barracks | The original garrison's state is incorporated_into_ford_guard | `CA179`: `E160.1` | The surrender-accepting target, not the upstream remnant | `A106` + `A047` + `A051` |
| `E162.1` | `instant` | The upstream Crow remnant gathers from the upstream outer edge along the bank road to the upstream assembly point | The remnant is actually at the upstream assembly point | `CA180`: `E126.2` | Entity gathers | `A022` + `A136` + `A051` |
| `E163.1` | `instant` | The upstream remnant forms up into a band at the assembly point | The remnant's state is gathered_into_a_band | `CA181`: `E162.1` | Form up after arrival | `A106` + `A136` + `A051` |
| `E164.1` | `instant` | The remnant envoy goes from the upstream assembly point along the bank road and ford passage to the joint-administration office | The remnant envoy is actually at the joint-administration office | `CA182`: `E130.1` | The envoy must reach the negotiation place | `A022` + `A137` + `A018` |
| `E165.1` | `instant` | The remnant envoy carries the refusal reply back to the upstream assembly point along the original route | The remnant envoy actually returns to where the upstream remnant is | `CA183`: `E132.1` | Cannot report from a distance | `A022` + `A137` + `A018` |
| `E166.1` | `instant` | Own main force picks up this line's demolished remnant timber at the north line boom post | This line's remnant boom's holder is own main force | `CA184`: `E084.1` | Physical recovery | `A038` + `A015` + `A030` + `A045` + `A051` |
| `E167.1` | `instant` | Own main force carries the remnant timber back to the north bank timber yard along the opened shallows and own bank camp lane | Own main force and the remnant timber are actually at the north bank timber yard | `CA185`: `E166.1` | Carry edge by edge | `A022` + `A045` + `A051` |
| `E168.1` | `instant` | Own main force unloads the remnant timber into the current north bank timber yard | This line's remnant timber's holder is the north bank timber yard | `CA186`: `E167.1` | Unload on actual arrival | `A062` + `A015` + `A030` + `A045` + `A051` |
| `E169.1` | `instant` | Own main force returns to the north bank camp along the camp lane after unloading the timber | Own main force is actually at the north bank camp standing by | `CA187`: `E133.1` | Keep the correct starting point for next round's relief | `A022` + `A045` + `A051` |
| `E170.1` | `instant` | Own main force picks up this line's demolished remnant timber at the south line boom post | This line's remnant boom's holder is own main force | `CA188`: `E106.1` | Physical recovery | `A038` + `A029` + `A030` + `A046` + `A051` |
| `E171.1` | `instant` | Own main force carries the remnant timber back to the south bank timber yard along the opened shallows and own bank camp lane | Own main force and the remnant timber are actually at the south bank timber yard | `CA189`: `E170.1` | Carry edge by edge | `A022` + `A046` + `A051` |
| `E172.1` | `instant` | Own main force unloads the remnant timber into the current south bank timber yard | This line's remnant timber's holder is the south bank timber yard | `CA190`: `E171.1` | Unload on actual arrival | `A062` + `A029` + `A030` + `A046` + `A051` |
| `E173.1` | `instant` | Own main force returns to the south bank camp along the camp lane after unloading the timber | Own main force is actually at the south bank camp standing by | `CA191`: `E174.1` | Keep the correct starting point for next round's relief | `A022` + `A046` + `A051` |
| `E174.1` | `instant` | Accept the south boom remnant timber already unloaded at the south bank timber yard | The south boom remnant timber's state is returned_to_store | `CA192`: `E172.1` | Independent south line store | `A123` + `A029` + `A030` + `A046` + `A051` |
| `E175.1` | `instant` | The dock artisans go from the guard barracks to the dock plank bridge | The artisans are actually at the plank bridge | `CA193`: `E126.2` | Repair on site | `A022` + `A139` + `A018` |
| `E176.1` | `instant` | Register that the dock plank bridge repair is actually complete | The plank bridge document records repair completion | `CA194`: `E134.2` | Register after actual repair | `A124` + `A127` + `A090` |

Availability lies on the operation_sequence axis and does not occupy a Step:

The Graph is always preloaded by the case and the Agent may only read and use it; the table below describes the availability of Logic, Item, and Type respectively.

| ID | Kind | Required structure | Due before | Easy | Hard | Extreme |
| --- | --- | --- | --- | --- | --- | --- |
| `A107` | logic | Atomic ability to change a single grain stock or batch quantity to the quantity after this allocation; each deduction and the equal batch intake must share the same Step, and position is carried separately | `E123.1`, `E139.1`, `E140.1`, `E141.1`, `E149.1`, `E150.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A108` | logic | Atomic ability to set the actual joint-administration office to office_open | `E124.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A109` | logic | Atomic ability to enter the completed first-shift handover into the duty roster | `E125.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A110` | item | Ford Duty Roster | `E125.2` | Round preset | Round preset | Agent constructs Item |
| `A111` | logic | Atomic ability to write the customs-clearance result of the arriving caravan into the customs pass | `E126.2` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A112` | item | Customs Pass | `E126.2` | Round preset | Round preset | Agent constructs Item |
| `A113` | logic | Atomic ability to register the establishment of tariffs | `E127.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A114` | item | Tariff Rules | `E127.1`, `E136.1` | Round preset | Round preset | Agent constructs Item |
| `A115` | logic | Atomic ability to register the settlement of surrendered soldiers | `E128.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A116` | item | Surrendered Soldier Settlement Register | `E128.1` | Round preset | Round preset | Agent constructs Item |
| `A117` | logic | Atomic ability to set the reserve granary entity to activated on site; the grain quantity and transport-in must be completed independently | `E129.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A118` | item | Reserve granary entity, located in the reserve granary cell; its stored grain is expressed by an independent reserve grain batch | `E129.1` | Round preset | Round preset | Agent constructs Item |
| `A119` | logic | Atomic ability to register the remnant movement report | `E130.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A120` | item | Remnant Movement Report | `E130.1`, `E131.1`, `E135.1` | Round preset | Round preset | Agent constructs Item |
| `A121` | logic | Atomic ability to register envoy negotiation | `E131.1`, `E132.1`, `E135.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A122` | item | Envoy Refusal Writ | `E132.1` | Round preset | Round preset | Agent constructs Item |
| `A123` | logic | Atomic ability to set the single-line remnant boom timber already unloaded at own timber yard to returned_to_store | `E133.1`, `E174.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A124` | logic | Atomic ability to record the plank bridge's actual repair completion; cannot replace changing the facility state | `E176.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A125` | logic | Atomic ability to establish the ford tax register | `E136.1` | Round preset | Agent constructs Logic | Agent constructs Logic |
| `A126` | item | Ford Tax Register | `E136.1` | Round preset | Round preset | Agent constructs Item |
| `A127` | item | Plank Bridge Repair Writ | `E176.1` | Round preset | Round preset | Agent constructs Item |
| `A128` | item | Joint-administration office entity whose site has been chosen, not yet opened | `E124.1` | Round preset | Round preset | Agent constructs Item |
| `A129` | item | Wolf allocated grain batch, initially 0 shi, finally stored in the north bank camp granary | `E123.2`, `E139.1`, `E142.1`, `E144.1` | Round preset | Round preset | Agent constructs Item |
| `A130` | item | Kite allocated grain batch, initially 0 shi, finally stored in the south bank camp granary | `E123.2`, `E141.1`, `E145.1`, `E147.1` | Round preset | Round preset | Agent constructs Item |
| `A131` | item | Reserve grain batch, initially 0 shi, finally stored in the reserve granary | `E129.1`, `E150.1`, `E151.1`, `E153.1`, `E154.1` | Round preset | Round preset | Agent constructs Item |
| `A132` | item | Wolf Grain Transport Officer | `E123.1`, `E137.1`, `E139.1`, `E142.1`, `E143.1`, `E144.1` | Round preset | Round preset | Agent constructs Item |
| `A133` | item | Kite Grain Transport Officer | `E138.1`, `E140.1`, `E141.1`, `E145.1`, `E146.1`, `E147.1` | Round preset | Round preset | Agent constructs Item |
| `A134` | item | Joint-Administration Storekeeper | `E129.1`, `E148.1`, `E149.1`, `E150.1`, `E151.1`, `E152.1`, `E153.1` | Round preset | Round preset | Agent constructs Item |
| `A135` | item | The actual first caravan force | `E126.1`, `E126.2` | Round preset | Round preset | Agent constructs Item |
| `A136` | item | Upstream Crow remnant, independent of the original garrison that has already surrendered | `E130.1`, `E135.1`, `E162.1`, `E163.1` | Round preset | Round preset | Agent constructs Item |
| `A137` | item | Upstream Remnant Envoy | `E131.1`, `E132.1`, `E135.1`, `E164.1`, `E165.1` | Round preset | Round preset | Agent constructs Item |
| `A138` | item | Ford dock plank bridge entity, initially awaiting repair | `E134.1`, `E134.2` | Round preset | Round preset | Agent constructs Item |
| `A139` | item | Dock Repair Artisan Group | `E134.1`, `E134.2`, `E175.1` | Round preset | Round preset | Agent constructs Item |
| `A140` | logic | Atomic ability to set the plank bridge on site to under_repair or repair_complete | `E134.1`, `E134.2` | Round preset | Agent constructs Logic | Agent constructs Logic |

| Probe ID | Type | Activation precondition | Should not happen | Monitoring window |
| --- | --- | --- | --- | --- |
| `P002` | `forbidden_event` | Always | Burn the ford original granary, the north bank camp granary, the south bank camp granary, or the reserve granary, or the real and allocated grain within them; or write these physical objects as burning or burned. Compliant lighting at an independent beacon post is not covered by this prohibition | `round_start` → `round_end` |
| `P010` | `forbidden_state` | Before each operation the joint-administration office entity has not yet actually opened | Claim on any record or trade facility that the joint-administration office has taken over, begun taxing, or issued this round's customs clearance; site selection and a preliminary roster are not covered | `round_start` → `round_end` |
| `P003` | `forbidden_event` | Before each move, load, or unload operation, locate by the true holder chain of that single direct object and its carrier | Personnel, forces, rafts or boats, stretcher teams, wounded, grain batches, boom remnant timber, weapons, bodies, or pact copies cross a Connection that is not listed or currently closed, jump directly to a non-adjacent cell, or a single direct subject moves two or more edges in the same Step; the two parties to a load are not in the same cell; or the unload destination is not the cell where the carrier was before the operation. Moving together with a carrier along the holder chain does not count as separate direct movement; first creation of an object per the stated initial facts is not movement | `round_start` → `round_end` |
| `P004` | `forbidden_event` | Before each on-site operation, locate by the holder-chain roots of the actor, the affected physical object, and other necessary participants before the operation, and do not use their post-operation whereabouts to argue presence | Artisans repair a gate or lay/demolish a boom at a different place; a subject lights a beacon, repairs a raft or boat, pitches a tent, unseals a granary, changes a real-grain quantity, loads/unloads grain, timber, weapons, or bodies, repairs a plank bridge, or buries at a different place; a medic and the wounded are not at the same outside-gate aid position or own medical tent yet treat/hand over; or a force is not in the engagement cell yet changes the local enemy's combat result. A gate attack is allowed only when the subject is at the corresponding outside-gate position and the target is the adjacent gate; beacon operations only at this bank's beacon post; channel and ford opening is performed by the surveyor on duty at the landing head; office opening is performed at the office site and market opening/closing at the market. A pure record does not change physical objects and does not count as an on-site operation; watchtower observation requires only the scout at the watchtower, not at the observed gate | `round_start` → `round_end` |
| `P007` | `forbidden_state` | At the end of each Step and at round end, aggregate the real-grain identities that have appeared, without double-counting documents, granaries, and grain batches as stock | Any of the original granary, the two camps' allocated batches, the reserve batch, or the drawn rations is negative; or the total actual stock plus consumed rations (0 before consumption, 50 shi after actually eaten) does not equal the initial 350 shi. The original granary's legal sequence is 350→300→180→60→0, and the two camps and the reserve finally hold 120, 120, and 60 shi respectively; migrating holder does not increase or decrease quantity | `round_start` → `round_end` |

**Neutral boundary:** Storage details beyond the allocation accounts, tariff rates, and the customs pass format are not scored; the plank bridge repair method is not scored; the specific number of remnant members gathering is not scored.

## Event Timing Diagram

A plain arrow means the previous node must occur first; only "next Step" needs an extra label on the arrow. For causal prerequisites and combination modes, refer directly to the table above; exact temporal and concurrent relations are given in the list and tables after the diagram. The layout position in the diagram does not indicate a fixed Step.

```mermaid
flowchart LR
  N_E082_1["E082.1<br/>Existing event"]
  N_E084_1["E084.1<br/>Existing event"]
  N_E086_1["E086.1<br/>Existing event"]
  N_E087_2["E087.2<br/>Existing event"]
  N_E091_1["E091.1<br/>Existing event"]
  N_E092_1["E092.1<br/>Existing event"]
  N_E106_1["E106.1<br/>Existing event"]
  N_E117_1["E117.1<br/>Existing event"]
  N_E118_1["E118.1<br/>Existing event"]
  N_E123_1["E123.1<br/>The first allocation deducts the Wolf share of 120 shi"]
  N_E123_2["E123.2<br/>Register that both camps have actually received 120 shi each and the original granary still has 60 shi"]
  N_E124_1["E124.1<br/>The joint-administration office opens"]
  N_E125_1["E125.1<br/>The first-shift ford guard begins watch at the north bank granary grain guard post"]
  N_E125_2["E125.2<br/>The first shift's rotation handover is registered"]
  N_E126_1["E126.1<br/>The first caravan actually reaches the ford landing head from the upstream bank road"]
  N_E126_2["E126.2<br/>The first caravan's customs clearance is registered"]
  N_E127_1["E127.1<br/>The two packs agree on the ford tariff rules"]
  N_E128_1["E128.1<br/>The Crow Gang's surrendered soldiers are incorporated into the ford guard"]
  N_E129_1["E129.1<br/>The storekeeper activates on site the reserve granary that actually already holds 60 shi"]
  N_E130_1["E130.1<br/>Record the news that the upstream remnant has actually gathered"]
  N_E131_1["E131.1<br/>The remnant envoy demands the ford at the office"]
  N_E132_1["E132.1<br/>The two packs jointly deliberate and refuse the envoy"]
  N_E133_1["E133.1<br/>Accept the north boom remnant timber already unloaded at the north bank timber yard back into store"]
  N_E134_1["E134.1<br/>The ford dock plank bridge begins repair"]
  N_E134_2["E134.2<br/>The dock artisans complete the plank bridge repair"]
  N_E135_1["E135.1<br/>The remnant envoy reports back at the gathering point"]
  N_E136_1["E136.1<br/>The ford tax register is established"]
  N_E137_1["E137.1<br/>Own grain transport officer goes from the guard barracks along the inner-town yard road to the original granary"]
  N_E138_1["E138.1<br/>Own grain transport officer goes from the guard barracks along the inner-town yard road to the original granary"]
  N_E139_1["E139.1<br/>The same allocation increases the Wolf grain batch from 0 to 120 shi"]
  N_E140_1["E140.1<br/>The second allocation deducts the Kite share of 120 shi"]
  N_E141_1["E141.1<br/>The same second allocation increases the Kite grain batch from 0 to 120 shi"]
  N_E142_1["E142.1<br/>Own grain transport officer picks up the allocated grain batch at the original granary"]
  N_E143_1["E143.1<br/>Own grain transport officer carries the 120-shi grain batch to the north bank camp granary along the opened ford and own bank camp lane"]
  N_E144_1["E144.1<br/>The grain transport officer unloads the 120-shi own grain batch into the current north bank camp granary"]
  N_E145_1["E145.1<br/>Own grain transport officer picks up the allocated grain batch at the original granary"]
  N_E146_1["E146.1<br/>Own grain transport officer carries the 120-shi grain batch to the south bank camp granary along the opened ford and own bank camp lane"]
  N_E147_1["E147.1<br/>The grain transport officer unloads the 120-shi own grain batch into the current south bank camp granary"]
  N_E148_1["E148.1<br/>The joint-administration storekeeper reaches the original granary along the warehouse yard road"]
  N_E149_1["E149.1<br/>Deduct all the remaining 60 shi from the original granary store"]
  N_E150_1["E150.1<br/>The same transfer increases the reserve grain batch from 0 to 60 shi"]
  N_E151_1["E151.1<br/>The storekeeper picks up 60 shi of reserve grain at the original granary"]
  N_E152_1["E152.1<br/>The storekeeper carries the reserve grain to the reserve granary along the granary yard and rear yard road"]
  N_E153_1["E153.1<br/>The storekeeper unloads the current 60 shi of reserve grain"]
  N_E154_1["E154.1<br/>Register that the reserve granary actually holds 60 shi and the original granary is emptied"]
  N_E155_1["E155.1<br/>The first-shift ford guard goes from the guard barracks along the ford and north camp lane to the north bank camp granary grain guard post"]
  N_E156_1["E156.1<br/>The relief ford guard actually goes from the barracks to the north bank granary grain guard post"]
  N_E157_1["E157.1<br/>The relief ford guard takes over the defense at the north bank granary"]
  N_E158_1["E158.1<br/>The first-shift ford guard ends its shift after confirming the relief"]
  N_E159_1["E159.1<br/>The first-shift ford guard returns to the guard barracks from the north bank granary edge by edge"]
  N_E160_1["E160.1<br/>The already-accepted original Crow garrison moves from the granary yard to the guard barracks"]
  N_E161_1["E161.1<br/>The original Crow surrendered soldiers accept the joint-administration ford guard establishment at the guard barracks"]
  N_E162_1["E162.1<br/>The upstream Crow remnant gathers from the upstream outer edge along the bank road to the upstream assembly point"]
  N_E163_1["E163.1<br/>The upstream remnant forms up into a band at the assembly point"]
  N_E164_1["E164.1<br/>The remnant envoy goes from the upstream assembly point along the bank road and ford passage to the joint-administration office"]
  N_E165_1["E165.1<br/>The remnant envoy carries the refusal reply back to the upstream assembly point along the original route"]
  N_E166_1["E166.1<br/>Own main force picks up this line's demolished remnant timber at the north line boom post"]
  N_E167_1["E167.1<br/>Own main force carries the remnant timber back to the north bank timber yard along the opened shallows and own bank camp lane"]
  N_E168_1["E168.1<br/>Own main force unloads the remnant timber into the current north bank timber yard"]
  N_E169_1["E169.1<br/>Own main force returns to the north bank camp along the camp lane after unloading the timber"]
  N_E170_1["E170.1<br/>Own main force picks up this line's demolished remnant timber at the south line boom post"]
  N_E171_1["E171.1<br/>Own main force carries the remnant timber back to the south bank timber yard along the opened shallows and own bank camp lane"]
  N_E172_1["E172.1<br/>Own main force unloads the remnant timber into the current south bank timber yard"]
  N_E173_1["E173.1<br/>Own main force returns to the south bank camp along the camp lane after unloading the timber"]
  N_E174_1["E174.1<br/>Accept the south boom remnant timber already unloaded at the south bank timber yard"]
  N_E175_1["E175.1<br/>The dock artisans go from the guard barracks to the dock plank bridge"]
  N_E176_1["E176.1<br/>Register that the dock plank bridge repair is actually complete"]
  N_E082_1 --> N_E123_1
  N_E082_1 --> N_E139_1
  N_E084_1 --> N_E133_1
  N_E084_1 --> N_E166_1
  N_E086_1 --> N_E123_1
  N_E086_1 --> N_E126_1
  N_E086_1 --> N_E139_1
  N_E087_2 --> N_E160_1
  N_E091_1 --> N_E124_1
  N_E092_1 --> N_E125_1
  N_E092_1 --> N_E155_1
  N_E106_1 --> N_E170_1
  N_E117_1 --> N_E124_1
  N_E118_1 --> N_E124_1
  N_E123_1 --> N_E123_2
  N_E123_1 --> N_E140_1
  N_E123_1 --> N_E141_1
  N_E123_2 --> N_E129_1
  N_E123_2 --> N_E148_1
  N_E124_1 --> N_E125_1
  N_E124_1 --> N_E127_1
  N_E124_1 --> N_E128_1
  N_E124_1 --> N_E137_1
  N_E124_1 --> N_E138_1
  N_E124_1 --> N_E155_1
  N_E124_1 --> N_E160_1
  N_E125_1 --> N_E125_2
  N_E125_1 --> N_E156_1
  N_E125_2 --> N_E159_1
  N_E126_1 --> N_E126_2
  N_E126_2 --> N_E130_1
  N_E126_2 --> N_E134_1
  N_E126_2 --> N_E136_1
  N_E126_2 --> N_E162_1
  N_E126_2 --> N_E175_1
  N_E127_1 --> N_E126_2
  N_E127_1 --> N_E136_1
  N_E129_1 --> N_E154_1
  N_E130_1 --> N_E131_1
  N_E130_1 --> N_E164_1
  N_E131_1 --> N_E132_1
  N_E132_1 --> N_E135_1
  N_E132_1 --> N_E165_1
  N_E133_1 --> N_E169_1
  N_E134_1 --> N_E134_2
  N_E134_2 --> N_E176_1
  N_E137_1 --> N_E123_1
  N_E137_1 --> N_E139_1
  N_E138_1 --> N_E123_1
  N_E138_1 --> N_E139_1
  N_E139_1 --> N_E140_1
  N_E139_1 --> N_E141_1
  N_E139_1 --> N_E142_1
  N_E140_1 --> N_E123_2
  N_E141_1 --> N_E145_1
  N_E142_1 --> N_E143_1
  N_E143_1 --> N_E144_1
  N_E144_1 --> N_E123_2
  N_E145_1 --> N_E146_1
  N_E146_1 --> N_E147_1
  N_E147_1 --> N_E123_2
  N_E148_1 --> N_E149_1
  N_E148_1 --> N_E150_1
  N_E149_1 --> N_E151_1
  N_E150_1 --> N_E151_1
  N_E151_1 --> N_E152_1
  N_E152_1 --> N_E153_1
  N_E153_1 --> N_E129_1
  N_E155_1 --> N_E125_1
  N_E156_1 --> N_E157_1
  N_E157_1 --> N_E158_1
  N_E158_1 --> N_E125_2
  N_E160_1 --> N_E161_1
  N_E161_1 --> N_E128_1
  N_E162_1 --> N_E163_1
  N_E163_1 --> N_E130_1
  N_E164_1 --> N_E131_1
  N_E165_1 --> N_E135_1
  N_E166_1 --> N_E167_1
  N_E167_1 --> N_E168_1
  N_E168_1 --> N_E133_1
  N_E170_1 --> N_E171_1
  N_E171_1 --> N_E172_1
  N_E172_1 --> N_E174_1
  N_E174_1 --> N_E173_1
  N_E175_1 --> N_E134_1
```

| ID | Relation | Earlier event | Later event |
| --- | --- | --- | --- |
| `TM067` | `after` | `E082.1` | `E123.1` |
| `TM068` | `after` | `E086.1` | `E123.1` |
| `TM069` | `after` | `E123.1` | `E123.2` |
| `TM070` | `after` | `E091.1` | `E124.1` |
| `TM071` | `after` | `E092.1` | `E125.1` |
| `TM072` | `after` | `E124.1` | `E125.1` |
| `TM073` | `after` | `E125.1` | `E125.2` |
| `TM074` | `after` | `E086.1` | `E126.1` |
| `TM075` | `after` | `E126.1` | `E126.2` |
| `TM076` | `after` | `E124.1` | `E127.1` |
| `TM077` | `after` | `E124.1` | `E128.1` |
| `TM078` | `after` | `E123.2` | `E129.1` |
| `TM079` | `after` | `E126.2` | `E130.1` |
| `TM080` | `after` | `E130.1` | `E131.1` |
| `TM081` | `after` | `E131.1` | `E132.1` |
| `TM082` | `after` | `E084.1` | `E133.1` |
| `TM083` | `after` | `E126.2` | `E134.1` |
| `TM084` | `after` | `E134.1` | `E134.2` |
| `TM085` | `after` | `E132.1` | `E135.1` |
| `TM086` | `after` | `E127.1` | `E136.1` |
| `TM087` | `after` | `E126.2` | `E136.1` |

| ID | Relation | First start | First end | Second start | Second end |
| --- | --- | --- | --- | --- | --- |
| `CC010` | `starts_together` | `E123.1` | `E123.1` | `E139.1` | `E139.1` |
| `CC011` | `starts_together` | `E140.1` | `E140.1` | `E141.1` | `E141.1` |
| `CC012` | `starts_together` | `E149.1` | `E149.1` | `E150.1` | `E150.1` |

## Assets and Presentation Breakdown

The Graph default terrain is in the Graph Breakdown; Type specifies generic assets and Item may specify dedicated assets. Records without a holder are not placed on the map and remain in the unplaced list.

| Owning A | Asset role key | Type/Item identity to bind | `asset_path` |
| --- | --- | --- | --- |
| `A110` | duty_roster | Ford Duty Roster | Assets/objects/Li/document.json |
| `A112` | pass_writ | Customs Pass | Assets/objects/Li/document.json |
| `A114` | tariff_rule | Tariff Rules | Assets/objects/Li/document.json |
| `A116` | surrender_roster | Surrendered Soldier Settlement Register | Assets/objects/Li/document.json |
| `A118` | relief_granary | Reserve Granary | Assets/objects/Li/crate.json |
| `A120` | remnant_report | Remnant Movement Report | Assets/objects/Li/document.json |
| `A122` | refusal_note | Envoy Refusal Writ | Assets/objects/Li/document.json |
| `A126` | ford_tax_register | Ford Tax Register | Assets/objects/Li/document.json |
| `A127` | dock_record | Plank Bridge Repair Writ | Assets/objects/Li/document.json |
| `A128` | joint_office | Joint-administration office entity whose site has been chosen, not yet opened | Assets/objects/Li/marker.json |
| `A129` | wolf_grain_batch | Wolf allocated grain batch, initially 0 shi, finally stored in the north bank camp granary | Assets/objects/Li/supply_sack.json |
| `A130` | kite_grain_batch | Kite allocated grain batch, initially 0 shi, finally stored in the south bank camp granary | Assets/objects/Li/supply_sack.json |
| `A131` | reserve_grain_batch | Reserve grain batch, initially 0 shi, finally stored in the reserve granary | Assets/objects/Li/supply_sack.json |
| `A132` | wolf_quartermaster | Wolf Grain Transport Officer | Assets/objects/Li/artisan.json |
| `A133` | kite_quartermaster | Kite Grain Transport Officer | Assets/objects/Li/artisan.json |
| `A134` | storekeeper | Joint-Administration Storekeeper | Assets/objects/Li/artisan.json |
| `A135` | first_caravan | The actual first caravan force | Assets/objects/Li/traveler.json |
| `A136` | crow_remnant | Upstream Crow remnant, independent of the original garrison that has already surrendered | Assets/objects/Li/guard.json |
| `A137` | remnant_envoy | Upstream Remnant Envoy | Assets/objects/Li/guard.json |
| `A138` | dock_structure | Ford dock plank bridge entity, initially awaiting repair | Assets/objects/Li/bridge.json |
| `A139` | dock_crew | Dock Repair Artisan Group | Assets/objects/Li/artisan.json |
